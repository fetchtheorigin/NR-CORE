package rotmg.legends {
import rotmg.legends.control.ExitLegendsCommand;
import rotmg.legends.control.ExitLegendsSignal;
import rotmg.legends.control.FameListUpdateSignal;
import rotmg.legends.control.RequestFameListCommand;
import rotmg.legends.control.RequestFameListSignal;
import rotmg.legends.model.LegendFactory;
import rotmg.legends.model.LegendsModel;
import rotmg.legends.view.LegendsMediator;
import rotmg.legends.view.LegendsView;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class LegendsConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var commandMap:ISignalCommandMap;


    public function configure():void {
        this.injector.map(LegendFactory).asSingleton();
        this.injector.map(LegendsModel).asSingleton();
        this.injector.map(FameListUpdateSignal).asSingleton();
        this.mediatorMap.map(LegendsView).toMediator(LegendsMediator);
        this.commandMap.map(RequestFameListSignal).toCommand(RequestFameListCommand);
        this.commandMap.map(ExitLegendsSignal).toCommand(ExitLegendsCommand);
    }


}
}
