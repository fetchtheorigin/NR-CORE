package rotmg.news {
import rotmg.game.view.NewsModalButton;
import rotmg.news.controller.NewsButtonRefreshSignal;
import rotmg.news.controller.NewsDataUpdatedSignal;
import rotmg.news.controller.OpenSkinSignal;
import rotmg.news.model.NewsModel;
import rotmg.news.services.GetAppEngineNewsTask;
import rotmg.news.services.GetInGameNewsTask;
import rotmg.news.view.NewsCell;
import rotmg.news.view.NewsCellMediator;
import rotmg.news.view.NewsMediator;
import rotmg.news.view.NewsModalMediator;
import rotmg.news.view.NewsTicker;
import rotmg.news.view.NewsTickerMediator;
import rotmg.news.view.NewsView;
import rotmg.startup.control.StartupSequence;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;
import robotlegs.bender.framework.api.IContext;

public class NewsConfig implements IConfig {

    [Inject]
    public var context:IContext;
    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var commandMap:ISignalCommandMap;
    [Inject]
    public var startupSequence:StartupSequence;


    public function configure():void {
        this.injector.map(OpenSkinSignal).asSingleton();
        this.injector.map(NewsDataUpdatedSignal).asSingleton();
        this.injector.map(NewsButtonRefreshSignal).asSingleton();
        this.injector.map(NewsModel).asSingleton();
        this.injector.map(GetAppEngineNewsTask).asSingleton();
        this.injector.map(GetInGameNewsTask);
        this.mediatorMap.map(NewsView).toMediator(NewsMediator);
        this.mediatorMap.map(NewsCell).toMediator(NewsCellMediator);
        this.mediatorMap.map(NewsModalButton).toMediator(NewsModalMediator);
        this.mediatorMap.map(NewsTicker).toMediator(NewsTickerMediator);
        this.startupSequence.addTask(GetAppEngineNewsTask);
    }


}
}
