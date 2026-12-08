package rotmg.account.web.commands {
import com.company.assembleegameclient.game.GameSprite;
import com.company.assembleegameclient.screens.CharacterSelectionAndNewsScreen;

import flash.display.Sprite;

import rotmg.lib.tasks.BranchingTask;
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.lib.tasks.TaskSequence;
import rotmg.account.core.services.LoginTask;
import rotmg.account.core.signals.UpdateAccountInfoSignal;
import rotmg.account.web.model.AccountData;
import rotmg.core.model.ScreenModel;
import rotmg.core.signals.InvalidateDataSignal;
import rotmg.core.signals.SetScreenWithValidDataSignal;
import rotmg.core.signals.TaskErrorSignal;
import rotmg.dialogs.control.CloseDialogsSignal;
import rotmg.mysterybox.services.GetMysteryBoxesTask;
import rotmg.packages.services.GetPackagesTask;

public class WebLoginCommand {

    [Inject]
    public var data:AccountData;
    [Inject]
    public var loginTask:LoginTask;
    [Inject]
    public var monitor:TaskMonitor;
    [Inject]
    public var closeDialogs:CloseDialogsSignal;
    [Inject]
    public var loginError:TaskErrorSignal;
    [Inject]
    public var updateLogin:UpdateAccountInfoSignal;
    [Inject]
    public var invalidate:InvalidateDataSignal;
    [Inject]
    public var setScreenWithValidData:SetScreenWithValidDataSignal;
    [Inject]
    public var screenModel:ScreenModel;
    [Inject]
    public var getPackageTask:GetPackagesTask;
    [Inject]
    public var mysteryBoxTask:GetMysteryBoxesTask;
    private var setScreenTask:DispatchSignalTask;


    public function execute():void {
        this.setScreenTask = new DispatchSignalTask(this.setScreenWithValidData, this.getTargetScreen());
        var _local1:BranchingTask = new BranchingTask(this.loginTask, this.makeSuccessTask(), this.makeFailureTask());
        this.monitor.add(_local1);
        _local1.start();
    }

    private function makeSuccessTask():TaskSequence {
        var _local1:TaskSequence;
        _local1 = new TaskSequence();
        _local1.add(new DispatchSignalTask(this.closeDialogs));
        _local1.add(new DispatchSignalTask(this.updateLogin));
        _local1.add(new DispatchSignalTask(this.invalidate));
        _local1.add(this.getPackageTask);
        this.mysteryBoxTask.lastRan = 0;
        _local1.add(this.mysteryBoxTask);
        _local1.add(this.setScreenTask);
        return (_local1);
    }

    private function makeFailureTask():TaskSequence {
        var _local1:TaskSequence = new TaskSequence();
        _local1.add(new DispatchSignalTask(this.loginError, this.loginTask));
        _local1.add(this.setScreenTask);
        return (_local1);
    }

    private function getTargetScreen():Sprite {
        var _local1:Class = this.screenModel.getCurrentScreenType();
        if ((((_local1 == null)) || ((_local1 == GameSprite)))) {
            _local1 = CharacterSelectionAndNewsScreen;
        }
        return (new (_local1)());
    }


}
}
