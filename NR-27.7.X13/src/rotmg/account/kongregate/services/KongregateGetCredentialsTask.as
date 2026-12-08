package rotmg.account.kongregate.services {
import rotmg.lib.tasks.BaseTask;
import rotmg.lib.tasks.Task;
import rotmg.account.core.Account;
import rotmg.account.core.services.LoginTask;
import rotmg.account.kongregate.view.KongregateApi;

public class KongregateGetCredentialsTask extends BaseTask {

    [Inject]
    public var login:LoginTask;
    [Inject]
    public var api:KongregateApi;
    [Inject]
    public var account:Account;
    [Inject]
    public var local:KongregateSharedObject;


    override protected function startTask():void {
        if (this.api.isGuest()) {
            this.updateGuestAccount();
        }
        else {
            this.verifyCredentials();
        }
    }

    private function verifyCredentials():void {
        this.login.finished.addOnce(this.onLogin);
        this.login.start();
    }

    private function onLogin(_arg1:Task, _arg2:Boolean, _arg3:String = ""):void {
        completeTask(true);
    }

    private function updateGuestAccount():void {
        this.account.updateUser(this.local.getGuestGUID(), "", "");
        completeTask(true);
    }


}
}
