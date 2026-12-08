package rotmg.dailyLogin.commands {
import rotmg.dailyLogin.model.DailyLoginModel;
import rotmg.dailyLogin.view.DailyLoginModal;
import rotmg.dialogs.control.FlushPopupStartupQueueSignal;
import rotmg.dialogs.control.OpenDialogSignal;

public class ShowDailyCalendarPopupCommand {

    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var flushStartupQueue:FlushPopupStartupQueueSignal;
    [Inject]
    public var dailyLoginModel:DailyLoginModel;


    public function execute():void {
        if (((this.dailyLoginModel.shouldDisplayCalendarAtStartup) && (this.dailyLoginModel.initialized))) {
            this.openDialog.dispatch(new DailyLoginModal());
        }
        else {
            this.flushStartupQueue.dispatch();
        }
    }


}
}
