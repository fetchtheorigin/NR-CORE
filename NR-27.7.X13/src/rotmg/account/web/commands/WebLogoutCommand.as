package rotmg.account.web.commands {
import com.company.assembleegameclient.screens.CharacterSelectionAndNewsScreen;

import flash.display.Sprite;

import rotmg.lib.tasks.BaseTask;
import rotmg.account.core.Account;
import rotmg.core.model.ScreenModel;
import rotmg.core.signals.InvalidateDataSignal;
import rotmg.core.signals.SetScreenWithValidDataSignal;
import rotmg.fame.view.FameView;
import rotmg.packages.services.GetPackagesTask;
import rotmg.pets.data.PetsModel;

public class WebLogoutCommand {

    [Inject]
    public var account:Account;
    [Inject]
    public var invalidate:InvalidateDataSignal;
    [Inject]
    public var setScreenWithValidData:SetScreenWithValidDataSignal;
    [Inject]
    public var screenModel:ScreenModel;
    [Inject]
    public var getPackageTask:GetPackagesTask;
    [Inject]
    public var petsModel:PetsModel;


    public function execute():void {
        this.account.clear();
        this.invalidate.dispatch();
        this.petsModel.clearPets();
        this.getPackageTask.finished.addOnce(this.onFinished);
        this.getPackageTask.start();
    }

    private function onFinished(_arg1:BaseTask, _arg2:Boolean, _arg3:String):void {
        this.setScreenWithValidData.dispatch(this.makeScreen());
    }

    private function makeScreen():Sprite {
        if (this.screenModel.getCurrentScreenType() == FameView) {
            return (new CharacterSelectionAndNewsScreen());
        }
        return (new (((this.screenModel.getCurrentScreenType()) || (CharacterSelectionAndNewsScreen)))());
    }


}
}
