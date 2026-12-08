package rotmg.language {
import rotmg.application.api.ApplicationSetup;
import rotmg.language.control.RegisterChangeLanguageViaConsoleCommand;
import rotmg.language.control.RegisterChangeLanguageViaConsoleSignal;
import rotmg.language.control.ReloadCurrentScreenCommand;
import rotmg.language.control.ReloadCurrentScreenSignal;
import rotmg.language.control.SetLanguageCommand;
import rotmg.language.control.SetLanguageSignal;
import rotmg.language.model.CookieLanguageModel;
import rotmg.language.model.LanguageModel;
import rotmg.language.model.StringMap;
import rotmg.language.model.StringMapConcrete;
import rotmg.language.service.GetLanguageService;
import rotmg.startup.control.StartupSequence;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class LanguageConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var commandMap:ISignalCommandMap;
    [Inject]
    public var startup:StartupSequence;
    [Inject]
    public var applicationSetup:ApplicationSetup;


    public function configure():void {
        this.injector.map(LanguageModel).toValue(new CookieLanguageModel());
        this.injector.map(StringMap).toSingleton(StringMapConcrete);
        this.injector.map(GetLanguageService);
        this.startup.addTask(GetLanguageService, -999);
        this.commandMap.map(ReloadCurrentScreenSignal).toCommand(ReloadCurrentScreenCommand);
        this.commandMap.map(SetLanguageSignal).toCommand(SetLanguageCommand);
        this.commandMap.map(RegisterChangeLanguageViaConsoleSignal).toCommand(RegisterChangeLanguageViaConsoleCommand);
        this.registerChangeViaConsole();
    }

    private function registerChangeViaConsole():void {
        this.injector.getInstance(RegisterChangeLanguageViaConsoleSignal).dispatch();
    }


}
}
