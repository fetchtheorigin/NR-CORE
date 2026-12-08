package rotmg.external.command {
import rotmg.external.service.ExternalServiceHelper;

import robotlegs.bender.bundles.mvcs.Command;

public class MapExternalCallbacksCommand extends Command {

    [Inject]
    public var externalServiceHelper:ExternalServiceHelper;


    override public function execute():void {
        this.externalServiceHelper.mapExternalCallbacks();
    }


}
}
