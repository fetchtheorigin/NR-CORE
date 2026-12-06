using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using log4net;
using System.IO;
using System.Linq;
using System.Net;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;

namespace common.resources
{
    public class Resources : IDisposable
    {
        static readonly ILog Log = LogManager.GetLogger(typeof(Resources));

        public string ResourcePath { get; private set; }
        public AppSettings Settings { get; private set; }
        public XmlData GameData { get; private set; }
        public WorldData Worlds { get; private set; }
        public ChangePassword ChangePass { get; private set; }
        public MysteryBoxes MysteryBoxes { get; private set; }
        public Packages Packages { get; private set; }
        public Regex[] FilterList { get; private set; }
        public IDictionary<string, byte[]> WebFiles { get; private set; }
        public IDictionary<string, byte[]> ClientAssets { get; private set; }
        public byte[] ClientAssetManifest { get; private set; }
        public IDictionary<string, byte[]> Languages { get; private set; }
        public IDictionary<string, byte[]> Textures { get; private set; }
        public byte[] ZippedTextures { get; private set; }
        public IList<string> MusicNames { get; private set; }
        public Ranks[] RoleRanks { get; private set; }

        public Resources(string resourcePath, bool wServer = false)
        {
            ResourcePath = resourcePath;
            Settings = new AppSettings(resourcePath + "/data/init.xml");
            GameData = new XmlData(resourcePath + "/xmls");
            FilterList = File.ReadAllText(resourcePath + "/data/filterList.txt")
                .Split(new string[] { Environment.NewLine }, StringSplitOptions.None)
                .Select(l => new Regex(l, RegexOptions.IgnoreCase)).ToArray();

            if (!wServer)
            {
                ChangePass = new ChangePassword(resourcePath + "/data/changePassword");

                MysteryBoxes = new MysteryBoxes();
                MysteryBoxes.Load(resourcePath + "/data/mysteryBoxes.xml");

                Packages = new Packages();
                Packages.Load(resourcePath + "/data/packages.xml");

                webFiles(resourcePath + "/web");
                clientAssets(resourcePath);
                languages(resourcePath + "/data/languages");
                textures(resourcePath + "/textures"); // needs to be loaded after GameData

                RoleRanks = Ranks.ReadFile(resourcePath + "/data/roles.json");
            }
            else
                Worlds = new WorldData(resourcePath + "/worlds", GameData);
            
            music(resourcePath);
        }

        private void webFiles(string dir)
        {
            Log.Info("Loading web data...");

            Dictionary<string, byte[]> webFiles;

            WebFiles =
                new ReadOnlyDictionary<string, byte[]>(
                    webFiles = new Dictionary<string, byte[]>());

            var files = Directory.EnumerateFiles(dir, "*", SearchOption.AllDirectories);
            foreach (var file in files)
            {
                var webPath = file.Substring(dir.Length, file.Length - dir.Length)
                    .Replace("\\", "/");

                webFiles[webPath] = File.ReadAllBytes(file);
            }
        }

        // Folders the game client downloads at startup (served at /assets/<path>), so the
        // sprites and XMLs exist only here and are edited in one place:
        //   xmls/client  the game XMLs (also read by the servers as game data)
        //   client       sprite sheets, 3D models and other client-only data
        private static readonly string[] ClientAssetDirs = { "xmls/client", "client" };

        private void clientAssets(string resourcePath)
        {
            Log.Info("Loading client assets...");

            var assets = new SortedDictionary<string, byte[]>(StringComparer.Ordinal);
            foreach (var sub in ClientAssetDirs)
            {
                var dir = Path.Combine(resourcePath, sub);
                if (!Directory.Exists(dir))
                    continue;
                foreach (var file in Directory.EnumerateFiles(dir, "*", SearchOption.AllDirectories))
                {
                    var key = sub + "/" + file.Substring(dir.Length + 1).Replace("\\", "/");
                    assets[key] = File.ReadAllBytes(file);
                }
            }
            ClientAssets = new ReadOnlyDictionary<string, byte[]>(assets);

            // {"files":[{"key":..,"type":"bitmap"|"bytes","hash":..,"size":..}]}; the client
            // requests /assets/<key>?v=<hash>, so a changed file is never served from cache.
            var json = new StringBuilder("{\"files\":[");
            using (var sha1 = SHA1.Create())
            {
                var first = true;
                foreach (var asset in assets)
                {
                    var ext = Path.GetExtension(asset.Key).ToLowerInvariant();
                    var type = ext == ".png" || ext == ".jpg" ? "bitmap" : "bytes";
                    var hash = BitConverter.ToString(sha1.ComputeHash(asset.Value)).Replace("-", "").Substring(0, 10).ToLowerInvariant();
                    if (!first)
                        json.Append(',');
                    first = false;
                    json.Append("{\"key\":\"").Append(asset.Key.Replace("\\", "\\\\").Replace("\"", "\\\""))
                        .Append("\",\"type\":\"").Append(type)
                        .Append("\",\"hash\":\"").Append(hash)
                        .Append("\",\"size\":").Append(asset.Value.Length).Append('}');
                }
            }
            json.Append("]}");
            ClientAssetManifest = Encoding.UTF8.GetBytes(json.ToString());
            Log.InfoFormat("{0} client assets", assets.Count);
        }

        private void languages(string dir)
        {
            Log.Info("Loading language data...");

            Dictionary<string, byte[]> languages;

            Languages =
                new ReadOnlyDictionary<string, byte[]>(
                    languages = new Dictionary<string, byte[]>());

            var basePath = Path.Combine(Utils.GetAssemblyDirectory(), dir);
            foreach (string lang in new String[] { "en" })
            {
                var zipBytes = Utils.Deflate(
                    File.ReadAllBytes(Path.Combine(basePath, lang + ".txt")));

                languages.Add(lang, zipBytes);
            }
        }

        private void music(string baseDir)
        {
            Log.Info("Loading music list...");

            List<string> music;
            
            MusicNames = 
                new ReadOnlyCollection<string>(
                    music = new List<string>());

            music.AddRange(Directory
                .EnumerateFiles(baseDir + "/web/music", "*.mp3", SearchOption.AllDirectories)
                .Select(Path.GetFileNameWithoutExtension));
        }

        private void textures(string dir)
        {
            Log.Info("Loading texture data...");

            Dictionary<string, byte[]> textures;

            Textures = 
                new ReadOnlyDictionary<string, byte[]>(
                    textures = new Dictionary<string, byte[]>());

            // load up used remote textures
            foreach (var tex in GameData.UsedRemoteTextures)
            {
                try
                {
                    var texData = FetchTexture(dir, tex);
                    textures.Add(tex[1], texData);

                    var maskData = FetchMask(dir, tex);
                    if (maskData != null)
                        textures.Add(tex[1] + "_mask", maskData);
                }
                catch (Exception e)
                {
                    Log.WarnFormat("Getting remote texture for '{0}, {1}' failed! {2}",
                            tex[0], tex[1], e.Message);
                }
            }

            // create zipped textures for app/getTextures post
            using (var ms = new MemoryStream())
            {
                var wtr = new NWriter(ms);
                wtr.Write(textures.Count);
                foreach (var tex in textures)
                {
                    wtr.WriteUTF(tex.Key);
                    wtr.Write(tex.Value.Length);
                    wtr.Write(tex.Value);
                }

                ZippedTextures = Utils.Deflate(ms.ToArray());
            }
        }

        private static byte[] FetchTexture(string dir, string[] texType)
        {
            // check for texture locally first
            string fLoc = dir + "/_" + texType[1] + ".png";
            if (File.Exists(fLoc))
                return File.ReadAllBytes(fLoc);

            // check online
            string wLoc;
            if (texType[0].Equals("draw"))
                wLoc = "http://realmofthemadgod.appspot.com/picture/get?id=";
            else if (texType[0].Equals("tdraw"))
                wLoc = "http://rotmgtesting.appspot.com/picture/get?id=";
            else
                throw new FileNotFoundException("Invalid remote texture.");
            wLoc += texType[1];
            var pic = new WebClient().DownloadData(wLoc);

            // save texture locally
            File.WriteAllBytes(fLoc, pic);

            return pic;
        }

        private static byte[] FetchMask(string dir, string[] texType)
        {
            // check for texture locally first
            string fLoc = dir + "/_" + texType[1] + "_mask.png";
            if (File.Exists(fLoc))
                return File.ReadAllBytes(fLoc);

            return null;
        }

        public void Dispose()
        {
            GameData.Dispose();
        }
    }
}
