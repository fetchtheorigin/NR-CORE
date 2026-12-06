package kabam.rotmg.assets {
import flash.display.Bitmap;
import flash.display.BitmapData;
import flash.display.Loader;
import flash.events.ErrorEvent;
import flash.events.Event;
import flash.events.IOErrorEvent;
import flash.events.SecurityErrorEvent;
import flash.net.URLLoader;
import flash.net.URLLoaderDataFormat;
import flash.net.URLRequest;
import flash.utils.ByteArray;

// Sprites, XMLs and other data that used to be embedded in the SWF. They live only on the
// server, in resources/xmls/client and resources/client, and server.exe serves them at
// /assets/<key> with a manifest.json listing every file and its content hash (built at
// startup, see Resources.clientAssets). preload() fetches them all before the game starts;
// the former [Embed] classes then read from here in their constructors.
public class RemoteAssets {

    private static const PARALLEL:int = 8;
    private static const RETRIES:int = 2;

    private static var bitmaps_:Object = {};
    private static var bytes_:Object = {};
    private static var loaded_:Boolean = false;
    private static var waiting_:Array = [];

    // Runs callback once preload() has finished (at once if it already has). For code that
    // runs while the robotlegs context is being set up, before the assets have arrived.
    public static function whenLoaded(callback:Function):void {
        if (loaded_) {
            callback();
        } else {
            waiting_.push(callback);
        }
    }

    private static function markLoaded():void {
        loaded_ = true;
        var callbacks:Array = waiting_;
        waiting_ = [];
        for each (var callback:Function in callbacks) {
            callback();
        }
    }

    // A fresh copy each time, as an [Embed] class gave: callers may draw on or dispose it.
    public static function bitmap(key:String):BitmapData {
        var bd:BitmapData = bitmaps_[key];
        if (bd == null) {
            trace("RemoteAssets: missing image " + key);
            return new BitmapData(1, 1, true, 0);
        }
        return bd.clone();
    }

    public static function copyBytes(key:String, target:ByteArray):void {
        var src:ByteArray = bytes_[key];
        if (src == null) {
            trace("RemoteAssets: missing data " + key);
            return;
        }
        target.writeBytes(src);
        target.position = 0;
    }

    // base: server origin, e.g. http://127.0.0.1:8080.
    // onProgress(done:int, total:int) is optional; onComplete(failed:Array) gets one
    // "key: reason" string per file that could not be loaded (empty on success).
    public static function preload(base:String, onProgress:Function, onComplete:Function):void {
        var req:URLRequest = new URLRequest(base + "/assets/manifest.json?t=" + new Date().time);
        var loader:URLLoader = new URLLoader();
        var fail:Function = function (e:ErrorEvent):void {
            onComplete(["manifest.json: " + e.text]);
        };
        loader.addEventListener(IOErrorEvent.IO_ERROR, fail);
        loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, fail);
        loader.addEventListener(Event.COMPLETE, function (e:Event):void {
            var files:Array;
            try {
                files = JSON.parse(String(loader.data)).files as Array;
            } catch (err:Error) {
                onComplete(["manifest.json: " + err.message]);
                return;
            }
            loadAll(base, files || [], onProgress, onComplete);
        });
        loader.load(req);
    }

    private static function loadAll(base:String, files:Array, onProgress:Function, onComplete:Function):void {
        var total:int = files.length;
        var next:int = 0;
        var done:int = 0;
        var failed:Array = [];
        if (total == 0) {
            markLoaded();
            onComplete(failed);
            return;
        }
        var startNext:Function;
        var finished:Function = function (entry:Object, error:String):void {
            if (error != null) {
                failed.push(entry.key + ": " + error);
            }
            done++;
            if (onProgress != null) {
                onProgress(done, total);
            }
            if (done == total) {
                markLoaded();
                onComplete(failed);
            } else {
                startNext();
            }
        };
        startNext = function ():void {
            if (next < total) {
                fetch(base, files[next++], RETRIES, finished);
            }
        };
        for (var i:int = 0; i < PARALLEL; i++) {
            startNext();
        }
    }

    private static function fetch(base:String, entry:Object, retries:int, finished:Function):void {
        var loader:URLLoader = new URLLoader();
        loader.dataFormat = URLLoaderDataFormat.BINARY;
        var fail:Function = function (e:ErrorEvent):void {
            if (retries > 0) {
                fetch(base, entry, retries - 1, finished);
            } else {
                finished(entry, e.text);
            }
        };
        loader.addEventListener(IOErrorEvent.IO_ERROR, fail);
        loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR, fail);
        loader.addEventListener(Event.COMPLETE, function (e:Event):void {
            var data:ByteArray = loader.data as ByteArray;
            if (entry.type == "bytes") {
                bytes_[entry.key] = data;
                finished(entry, null);
            } else {
                decode(entry, data, finished);
            }
        });
        loader.load(new URLRequest(base + "/assets/" + entry.key + "?v=" + entry.hash));
    }

    private static function decode(entry:Object, data:ByteArray, finished:Function):void {
        var loader:Loader = new Loader();
        loader.contentLoaderInfo.addEventListener(Event.COMPLETE, function (e:Event):void {
            var bmp:Bitmap = loader.content as Bitmap;
            if (bmp == null) {
                finished(entry, "not an image");
                return;
            }
            bitmaps_[entry.key] = bmp.bitmapData;
            finished(entry, null);
        });
        loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, function (e:IOErrorEvent):void {
            finished(entry, e.text);
        });
        loader.loadBytes(data);
    }
}
}
