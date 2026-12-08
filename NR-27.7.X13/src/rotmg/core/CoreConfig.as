package rotmg.core {
import flash.display.DisplayObjectContainer;

import rotmg.lib.json.JsonParser;
import rotmg.lib.json.SoftwareJsonParser;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.account.core.signals.CharListDataSignal;
import rotmg.application.api.ApplicationSetup;
import rotmg.chat.control.SpamFilter;
import rotmg.core.commands.ConfigurePaymentsWindowCommand;
import rotmg.core.commands.ConfigureSpamFilterCommand;
import rotmg.core.commands.InvalidateDataCommand;
import rotmg.core.commands.PurchaseCharacterCommand;
import rotmg.core.commands.SetScreenWithValidDataCommand;
import rotmg.core.commands.SetupDomainSecurityCommand;
import rotmg.core.commands.UpdatePetsModelCommand;
import rotmg.core.commands.UpdatePlayerModelCommand;
import rotmg.core.model.MapModel;
import rotmg.core.model.PlayerModel;
import rotmg.core.model.ScreenModel;
import rotmg.core.service.PurchaseCharacterClassTask;
import rotmg.core.service.PurchaseCharacterErrorTask;
import rotmg.core.service.RequestAppInitTask;
import rotmg.core.signals.AppInitDataReceivedSignal;
import rotmg.core.signals.BuyCharacterPendingSignal;
import rotmg.core.signals.GotoPreviousScreenSignal;
import rotmg.core.signals.HideTooltipsSignal;
import rotmg.core.signals.InvalidateDataSignal;
import rotmg.core.signals.LaunchGameSignal;
import rotmg.core.signals.PurchaseCharacterSignal;
import rotmg.core.signals.SetLoadingMessageSignal;
import rotmg.core.signals.SetScreenSignal;
import rotmg.core.signals.SetScreenWithValidDataSignal;
import rotmg.core.signals.SetupDomainSecuritySignal;
import rotmg.core.signals.ShowTooltipSignal;
import rotmg.core.signals.UpdateNewCharacterScreenSignal;
import rotmg.core.view.Layers;
import rotmg.core.view.ScreensMediator;
import rotmg.core.view.ScreensView;
import rotmg.startup.control.StartupSequence;
import rotmg.tooltips.TooltipAble;
import rotmg.tooltips.controller.TooltipAbleMediator;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;
import robotlegs.bender.framework.api.IContext;

public class CoreConfig implements IConfig {

    [Inject]
    public var context:IContext;
    [Inject]
    public var setup:ApplicationSetup;
    [Inject]
    public var contextView:DisplayObjectContainer;
    [Inject]
    public var injector:Injector;
    [Inject]
    public var commandMap:ISignalCommandMap;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var startup:StartupSequence;
    private var layers:Layers;


    public function configure():void {
        this.configureModel();
        this.configureCommands();
        this.configureServices();
        this.configureSignals();
        this.configureViews();
        this.startup.addSignal(SetupDomainSecuritySignal, -1000);
        this.startup.addTask(RequestAppInitTask);
        this.context.lifecycle.afterInitializing(this.init);
    }

    private function configureModel():void {
        this.injector.map(PlayerModel).asSingleton();
        this.injector.map(MapModel).asSingleton();
        this.injector.map(ScreenModel).asSingleton();
        this.injector.map(SpamFilter).asSingleton();
    }

    private function configureCommands():void {
        this.commandMap.map(SetupDomainSecuritySignal).toCommand(SetupDomainSecurityCommand);
        this.commandMap.map(InvalidateDataSignal).toCommand(InvalidateDataCommand);
        this.commandMap.map(SetScreenWithValidDataSignal).toCommand(SetScreenWithValidDataCommand);
        this.commandMap.map(PurchaseCharacterSignal).toCommand(PurchaseCharacterCommand);
        this.commandMap.map(AppInitDataReceivedSignal).toCommand(ConfigurePaymentsWindowCommand);
        this.commandMap.map(AppInitDataReceivedSignal).toCommand(ConfigureSpamFilterCommand);
        this.commandMap.map(CharListDataSignal).toCommand(UpdatePlayerModelCommand);
        this.commandMap.map(CharListDataSignal).toCommand(UpdatePetsModelCommand);
    }

    private function configureServices():void {
        this.injector.map(JsonParser).toSingleton(SoftwareJsonParser);
        this.injector.map(TaskMonitor).asSingleton();
        this.injector.map(PurchaseCharacterClassTask);
        this.injector.map(PurchaseCharacterErrorTask);
        this.injector.map(RequestAppInitTask);
    }

    private function configureSignals():void {
        this.injector.map(SetScreenSignal).asSingleton();
        this.injector.map(GotoPreviousScreenSignal).asSingleton();
        this.injector.map(LaunchGameSignal).asSingleton();
        this.injector.map(ShowTooltipSignal).asSingleton();
        this.injector.map(HideTooltipsSignal).asSingleton();
        this.injector.map(SetLoadingMessageSignal).asSingleton();
        this.injector.map(UpdateNewCharacterScreenSignal).asSingleton();
        this.injector.map(BuyCharacterPendingSignal).asSingleton();
    }

    private function configureViews():void {
        this.mediatorMap.map(ScreensView).toMediator(ScreensMediator);
        this.mediatorMap.map(TooltipAble).toMediator(TooltipAbleMediator);
    }

    private function init():void {
        this.mediatorMap.mediate(this.contextView);
        this.layers = new Layers();
        this.injector.map(Layers).toValue(this.layers);
        this.contextView.addChild(this.layers);
    }


}
}
