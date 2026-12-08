package rotmg.account.web.services {
import rotmg.lib.tasks.BaseTask;
import rotmg.account.core.Account;
import rotmg.account.core.services.SendConfirmEmailAddressTask;
import rotmg.appengine.api.AppEngineClient;

public class WebSendVerificationEmailTask extends BaseTask implements SendConfirmEmailAddressTask {

    [Inject]
    public var account:Account;
    [Inject]
    public var client:AppEngineClient;


    override protected function startTask():void {
        this.client.complete.addOnce(this.onComplete);
        this.client.sendRequest("/account/sendVerifyEmail", this.account.getCredentials());
    }

    private function onComplete(_arg1:Boolean, _arg2:*):void {
        if (_arg1) {
            this.onSent();
        }
        else {
            this.onError(_arg2);
        }
    }

    private function onSent():void {
        completeTask(true);
    }

    private function onError(_arg1:String):void {
        this.account.clear();
        completeTask(false);
    }


}
}
