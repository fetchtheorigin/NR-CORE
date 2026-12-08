package rotmg.account.web.services {
import com.company.assembleegameclient.util.GUID;

import flash.net.SharedObject;

import rotmg.lib.tasks.BaseTask;
import rotmg.account.core.Account;
import rotmg.account.core.services.LoadAccountTask;
import rotmg.account.web.model.AccountData;
import rotmg.appengine.api.AppEngineClient;

public class WebLoadAccountTask extends BaseTask implements LoadAccountTask {

    [Inject]
    public var account:Account;
    [Inject]
    public var client:AppEngineClient;
    private var data:AccountData;


    override protected function startTask():void {
        this.getAccountData();
        if (this.data.username) {
            this.setAccountDataThenComplete();
        }
        else {
            this.setGuestPasswordAndComplete();
        }
    }

    private function getAccountData():void {
        var saved:SharedObject;
        this.data = new AccountData();
        try {
            saved = SharedObject.getLocal("RotMG", "/");
            ((saved.data["GUID"]) && ((this.data.username = saved.data["GUID"])));
            ((saved.data["Password"]) && ((this.data.password = saved.data["Password"])));
            ((saved.data["Token"]) && ((this.data.token = saved.data["Token"])));
            if (saved.data.hasOwnProperty("Name")) {
                this.data.name = saved.data["Name"];
            }
        }
        catch (error:Error) {
            data.username = null;
            data.password = null;
        }
    }

    private function setAccountDataThenComplete():void {
        this.account.updateUser(this.data.username, this.data.password, this.data.token);
        this.account.verify(false);
        completeTask(true);
    }

    private function setGuestPasswordAndComplete():void {
        this.account.updateUser(GUID.create(), null, "");
        completeTask(true);
    }


}
}
