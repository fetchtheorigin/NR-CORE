package rotmg.lib.console {
import rotmg.lib.console.controller.AddDefaultConsoleActionsCommand;
import rotmg.lib.console.controller.ListActionsCommand;
import rotmg.lib.console.controller.RegisterConsoleActionCommand;
import rotmg.lib.console.model.Console;
import rotmg.lib.console.services.ConsoleLogTarget;
import rotmg.lib.console.signals.AddDefaultConsoleActionsSignal;
import rotmg.lib.console.signals.ClearConsoleSignal;
import rotmg.lib.console.signals.ConsoleLogSignal;
import rotmg.lib.console.signals.ConsoleUnwatchSignal;
import rotmg.lib.console.signals.ConsoleWatchSignal;
import rotmg.lib.console.signals.CopyConsoleTextSignal;
import rotmg.lib.console.signals.HideConsoleSignal;
import rotmg.lib.console.signals.ListActionsSignal;
import rotmg.lib.console.signals.RegisterConsoleActionSignal;
import rotmg.lib.console.signals.RemoveConsoleSignal;
import rotmg.lib.console.signals.ShowConsoleSignal;
import rotmg.lib.console.signals.ToggleConsoleSignal;
import rotmg.lib.console.view.ConsoleInputMediator;
import rotmg.lib.console.view.ConsoleInputView;
import rotmg.lib.console.view.ConsoleKeyMediator;
import rotmg.lib.console.view.ConsoleMediator;
import rotmg.lib.console.view.ConsoleOutputMediator;
import rotmg.lib.console.view.ConsoleOutputView;
import rotmg.lib.console.view.ConsoleView;
import rotmg.core.view.Layers;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IContext;

public class ConsoleConfig {

    [Inject]
    public var context:IContext;
    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var commandMap:ISignalCommandMap;


    [PostConstruct]
    public function setup():void {
        this.mapModel();
        this.mapCommands();
        this.mapViewSignals();
        this.mapMediators();
        this.context.lifecycle.afterInitializing(this.init);
    }

    private function mapModel():void {
        this.injector.map(Console).asSingleton();
        this.injector.map(ConsoleLogSignal).asSingleton();
        this.injector.map(ConsoleWatchSignal).asSingleton();
        this.injector.map(ConsoleUnwatchSignal).asSingleton();
        this.injector.map(RemoveConsoleSignal).asSingleton();
    }

    private function mapCommands():void {
        this.commandMap.map(RegisterConsoleActionSignal).toCommand(RegisterConsoleActionCommand);
        this.commandMap.map(ListActionsSignal).toCommand(ListActionsCommand);
        this.commandMap.map(AddDefaultConsoleActionsSignal).toCommand(AddDefaultConsoleActionsCommand);
    }

    private function mapViewSignals():void {
        this.injector.map(ClearConsoleSignal).asSingleton();
        this.injector.map(CopyConsoleTextSignal).asSingleton();
        this.injector.map(ToggleConsoleSignal).asSingleton();
        this.injector.map(ShowConsoleSignal).asSingleton();
        this.injector.map(HideConsoleSignal).asSingleton();
    }

    private function mapMediators():void {
        this.mediatorMap.map(ConsoleInputView).toMediator(ConsoleInputMediator);
        this.mediatorMap.map(ConsoleOutputView).toMediator(ConsoleOutputMediator);
        this.mediatorMap.map(ConsoleView).toMediator(ConsoleMediator);
        this.mediatorMap.map(ConsoleView).toMediator(ConsoleKeyMediator);
    }

    private function init():void {
        this.context.addLogTarget(new ConsoleLogTarget(this.context));
        this.injector.getInstance(AddDefaultConsoleActionsSignal).dispatch();
        var _local1:Layers = this.context.injector.getInstance(Layers);
        _local1.console.addChild(new ConsoleView());
    }


}
}
