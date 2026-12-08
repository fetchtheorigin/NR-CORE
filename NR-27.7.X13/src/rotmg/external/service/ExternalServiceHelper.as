package rotmg.external.service {
import flash.external.ExternalInterface;

import rotmg.external.command.RequestPlayerCreditsSignal;

public class ExternalServiceHelper {

    [Inject]
    public var requestPlayerCredits:RequestPlayerCreditsSignal;


    public function mapExternalCallbacks():void {
        if (ExternalInterface.available) {
            ExternalInterface.addCallback("updatePlayerCredits", this.updatePlayerCredits);
        }
    }

    private function updatePlayerCredits():void {
        this.requestPlayerCredits.dispatch();
    }


}
}
