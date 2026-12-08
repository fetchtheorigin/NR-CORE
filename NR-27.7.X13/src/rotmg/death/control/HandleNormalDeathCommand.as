package rotmg.death.control {
import com.company.assembleegameclient.parameters.Parameters;

import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.lib.tasks.TaskSequence;
import rotmg.account.core.services.GetCharListTask;
import rotmg.core.model.PlayerModel;
import rotmg.fame.control.ShowFameViewSignal;
import rotmg.fame.model.FameVO;
import rotmg.fame.model.SimpleFameVO;
import rotmg.messaging.impl.incoming.Death;

public class HandleNormalDeathCommand {

    [Inject]
    public var death:Death;
    [Inject]
    public var player:PlayerModel;
    [Inject]
    public var task:GetCharListTask;
    [Inject]
    public var showFame:ShowFameViewSignal;
    [Inject]
    public var monitor:TaskMonitor;
    private var fameVO:FameVO;


    public function execute():void {
        this.fameVO = new SimpleFameVO(this.death.accountId_, this.death.charId_);
        this.updateParameters();
        this.gotoFameView();
    }

    private function updateParameters():void {
        Parameters.data_.needsRandomRealm = false;
        Parameters.save();
    }

    private function gotoFameView():void {
        if (this.player.getAccountId() == "") {
            this.gotoFameViewOnceDataIsLoaded();
        }
        else {
            this.showFame.dispatch(this.fameVO);
        }
    }

    private function gotoFameViewOnceDataIsLoaded():void {
        var _local1:TaskSequence = new TaskSequence();
        _local1.add(this.task);
        _local1.add(new DispatchSignalTask(this.showFame, this.fameVO));
        this.monitor.add(_local1);
        _local1.start();
    }


}
}
