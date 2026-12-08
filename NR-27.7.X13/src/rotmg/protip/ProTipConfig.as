package rotmg.protip {
import rotmg.protip.commands.ShowProTipCommand;
import rotmg.protip.model.EmbeddedProTipModel;
import rotmg.protip.model.IProTipModel;
import rotmg.protip.signals.ShowProTipSignal;
import rotmg.protip.view.ProTipView;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class ProTipConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var commandMap:ISignalCommandMap;


    public function configure():void {
        this.injector.map(ProTipView).asSingleton();
        this.injector.map(IProTipModel).toSingleton(EmbeddedProTipModel);
        this.commandMap.map(ShowProTipSignal).toCommand(ShowProTipCommand);
    }


}
}
