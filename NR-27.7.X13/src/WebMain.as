package {
import com.company.assembleegameclient.parameters.Parameters;
import com.company.assembleegameclient.util.AssetLoader;
import com.company.assembleegameclient.util.StageProxy;
import com.demonsters.debugger.MonsterDebugger;

import flash.display.LoaderInfo;
import flash.display.Sprite;
import flash.display.Stage;
import flash.display.StageScaleMode;
import flash.events.Event;
import flash.system.Capabilities;
import flash.text.TextField;
import flash.text.TextFieldAutoSize;
import flash.text.TextFormat;

import rotmg.lib.net.NetConfig;
import rotmg.account.AccountConfig;
import rotmg.appengine.AppEngineConfig;
import rotmg.application.ApplicationConfig;
import rotmg.application.ApplicationSpecificConfig;
import rotmg.application.EnvironmentConfig;
import rotmg.application.api.ApplicationSetup;
import rotmg.arena.ArenaConfig;
import rotmg.assets.AssetsConfig;
import rotmg.assets.RemoteAssets;
import rotmg.build.BuildConfig;
import rotmg.characters.CharactersConfig;
import rotmg.classes.ClassesConfig;
import rotmg.core.CoreConfig;
import rotmg.core.StaticInjectorContext;
import rotmg.dailyLogin.config.DailyLoginConfig;
import rotmg.death.DeathConfig;
import rotmg.dialogs.DialogsConfig;
import rotmg.editor.EditorConfig;
import rotmg.errors.ErrorConfig;
import rotmg.external.ExternalConfig;
import rotmg.fame.FameConfig;
import rotmg.fortune.FortuneConfig;
import rotmg.friends.FriendConfig;
import rotmg.game.GameConfig;
import rotmg.language.LanguageConfig;
import rotmg.legends.LegendsConfig;
import rotmg.maploading.MapLoadingConfig;
import rotmg.minimap.MiniMapConfig;
import rotmg.mysterybox.MysteryBoxConfig;
import rotmg.news.NewsConfig;
import rotmg.packages.PackageConfig;
import rotmg.pets.PetsConfig;
import rotmg.promotions.PromotionsConfig;
import rotmg.protip.ProTipConfig;
import rotmg.questrewards.QuestRewardsConfig;
import rotmg.queue.QueueConfig;
import rotmg.servers.ServersConfig;
import rotmg.stage3D.Stage3DConfig;
import rotmg.startup.StartupConfig;
import rotmg.startup.control.StartupSignal;
import rotmg.text.TextConfig;
import rotmg.tooltips.TooltipsConfig;
import rotmg.ui.UIConfig;
import rotmg.ui.UIUtils;

import robotlegs.bender.bundles.mvcs.MVCSBundle;
import robotlegs.bender.extensions.signalCommandMap.SignalCommandMapExtension;
import robotlegs.bender.framework.api.IContext;
import robotlegs.bender.framework.api.LogLevel;

[SWF(frameRate="60", backgroundColor="#000000", width="800", height="600")]
public class WebMain extends Sprite {

    public static var ENV:String;
    public static var STAGE:Stage;

    protected var context:IContext;

    public function WebMain() {
        //MonsterDebugger.initialize(this);
        if (stage) {
            this.setup();
        }
        else {
            addEventListener(Event.ADDED_TO_STAGE, this.onAddedToStage);
        }
    }

    private function onAddedToStage(_arg1:Event):void {
        removeEventListener(Event.ADDED_TO_STAGE, this.onAddedToStage);
        this.setup();
    }

    private function setup():void {
        this.setEnvironment();
        this.hackParameters();
        this.createContext();
        stage.scaleMode = StageScaleMode.EXACT_FIT;
        this.loadRemoteAssets();
    }

    // Images and data files are served by the account server (/assets/) instead of
    // being embedded in the SWF, so they must be fetched before anything uses them.
    private function loadRemoteAssets():void {
        var base:String = this.context.injector.getInstance(ApplicationSetup).getAppEngineUrl(true);
        var status:TextField = new TextField();
        status.defaultTextFormat = new TextFormat("_sans", 16, 0xB3B3B3);
        status.autoSize = TextFieldAutoSize.CENTER;
        status.selectable = false;
        status.x = 400;
        status.y = 290;
        status.text = "Loading assets...";
        addChild(status);
        RemoteAssets.preload(base, function (done:int, total:int):void {
            status.text = "Loading assets... " + int(done * 100 / total) + "%";
        }, function (failed:Array):void {
            if (failed.length > 0) {
                trace("RemoteAssets: " + failed.length + " failed:\n" + failed.join("\n"));
            }
            if (failed.length > 0 && failed[0].indexOf("manifest.json") == 0) {
                status.text = "Could not load game assets from " + base + "\n" + failed[0];
                return;
            }
            removeChild(status);
            startGame();
        });
    }

    private function startGame():void {
        new AssetLoader().load();
        this.context.injector.getInstance(StartupSignal).dispatch();
        this.configureForAirIfDesktopPlayer();
        STAGE = stage;
        UIUtils.toggleQuality(Parameters.data_.uiQuality);
    }
    
    private function setEnvironment():void {
        ENV = stage.loaderInfo.parameters["env"];
        if (ENV == null)
            ENV = "localhost";
        
        //ENV = "nrtest";
    }

    private function hackParameters():void {
        Parameters.root = stage.root;
    }

    private function createContext():void {
        this.context = new StaticInjectorContext();
        this.context.injector.map(LoaderInfo).toValue(root.stage.root.loaderInfo);
        var _local1:StageProxy = new StageProxy(this);
        this.context.injector.map(StageProxy).toValue(_local1);
        this.context
                .extend(MVCSBundle)
                .extend(SignalCommandMapExtension)
                .configure(BuildConfig)
                .configure(StartupConfig)
                .configure(NetConfig)
                .configure(DialogsConfig)
                .configure(EnvironmentConfig)
                .configure(ApplicationConfig)
                .configure(LanguageConfig)
                .configure(TextConfig)
                .configure(AppEngineConfig)
                .configure(AccountConfig)
                .configure(ErrorConfig)
                .configure(CoreConfig)
                .configure(ApplicationSpecificConfig)
                .configure(AssetsConfig)
                .configure(DeathConfig)
                .configure(CharactersConfig)
                .configure(ServersConfig)
                .configure(GameConfig)
                .configure(EditorConfig)
                .configure(UIConfig)
                .configure(MiniMapConfig)
                .configure(LegendsConfig)
                .configure(NewsConfig)
                .configure(FameConfig)
                .configure(TooltipsConfig)
                .configure(PromotionsConfig)
                .configure(ProTipConfig)
                .configure(MapLoadingConfig)
                .configure(ClassesConfig)
                .configure(PackageConfig)
                .configure(PetsConfig)
                .configure(QuestRewardsConfig)
                .configure(DailyLoginConfig)
                .configure(Stage3DConfig)
                .configure(ArenaConfig)
                .configure(ExternalConfig)
                .configure(MysteryBoxConfig)
                .configure(FortuneConfig)
                .configure(FriendConfig)
                .configure(QueueConfig)
                .configure(this);
        this.context.logLevel = LogLevel.DEBUG;
    }

    private function configureForAirIfDesktopPlayer():void {
        if (Capabilities.playerType == "Desktop") {
            Parameters.data_.fullscreenMode = false;
            Parameters.save();
        }
    }


}
}
