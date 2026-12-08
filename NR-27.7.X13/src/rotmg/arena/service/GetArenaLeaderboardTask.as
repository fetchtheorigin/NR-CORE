package rotmg.arena.service {
import com.company.util.MoreObjectUtil;

import rotmg.lib.tasks.BaseTask;
import rotmg.account.core.Account;
import rotmg.appengine.api.AppEngineClient;
import rotmg.arena.control.ReloadLeaderboard;
import rotmg.arena.model.ArenaLeaderboardEntry;
import rotmg.arena.model.ArenaLeaderboardFilter;

public class GetArenaLeaderboardTask extends BaseTask {

    private static const REQUEST:String = "arena/getRecords";

    [Inject]
    public var account:Account;
    [Inject]
    public var client:AppEngineClient;
    [Inject]
    public var factory:ArenaLeaderboardFactory;
    [Inject]
    public var reloadLeaderboard:ReloadLeaderboard;
    public var filter:ArenaLeaderboardFilter;


    override protected function startTask():void {
        this.client.complete.addOnce(this.onComplete);
        this.client.sendRequest(REQUEST, this.makeRequestObject());
    }

    private function onComplete(_arg1:Boolean, _arg2:*):void {
        ((_arg1) && (this.updateLeaderboard(_arg2)));
        completeTask(_arg1, _arg2);
    }

    private function updateLeaderboard(_arg1:String):void {
        var _local2:Vector.<ArenaLeaderboardEntry> = this.factory.makeEntries(XML(_arg1).Record);
        this.filter.setEntries(_local2);
        this.reloadLeaderboard.dispatch();
    }

    private function makeRequestObject():Object {
        var _local1:Object = {"type": this.filter.getKey()};
        MoreObjectUtil.addToObject(_local1, this.account.getCredentials());
        return (_local1);
    }


}
}
