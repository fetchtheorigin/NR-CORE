package rotmg.application {
import rotmg.lib.console.ConsoleExtension;
import rotmg.application.api.ApplicationSetup;

import robotlegs.bender.framework.api.IConfig;
import robotlegs.bender.framework.api.IContext;

public class ApplicationSpecificConfig implements IConfig {

    [Inject]
    public var context:IContext;
    [Inject]
    public var applicationSetup:ApplicationSetup;


    public function configure():void {
        if (this.applicationSetup.isDebug()) {
            this.context.extend(ConsoleExtension);
        }
    }


}
}
