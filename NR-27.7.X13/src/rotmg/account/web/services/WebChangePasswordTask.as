package rotmg.account.web.services {
import rotmg.lib.tasks.BaseTask;
import rotmg.account.core.Account;
import rotmg.account.core.services.ChangePasswordTask;
import rotmg.account.web.model.ChangePasswordData;
import rotmg.appengine.api.AppEngineClient;

public class WebChangePasswordTask extends BaseTask implements ChangePasswordTask {

    [Inject]
    public var account:Account;
    [Inject]
    public var data:ChangePasswordData;
    [Inject]
    public var client:AppEngineClient;


    override protected function startTask():void {
        this.client.complete.addOnce(this.onComplete);
        this.client.sendRequest("/account/changePassword", this.makeDataPacket());
    }

    private function onComplete(_arg1:Boolean, _arg2:*):void {
        ((_arg1) && (this.onChangeDone()));
        completeTask(_arg1, _arg2);
    }

    private function makeDataPacket():Object {
        var _local1:Object = {};
        _local1.guid = this.account.getUserId();
        _local1.password = this.data.currentPassword;
        _local1.newPassword = this.data.newPassword;
        return (_local1);
    }

    private function onChangeDone():void {
        this.account.updateUser(this.account.getUserId(), this.data.newPassword, this.account.getToken());
        completeTask(true);
    }


}
}
