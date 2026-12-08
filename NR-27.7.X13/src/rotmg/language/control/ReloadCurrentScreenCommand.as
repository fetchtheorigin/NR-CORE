package rotmg.language.control {
import rotmg.core.model.ScreenModel;
import rotmg.core.signals.InvalidateDataSignal;
import rotmg.core.signals.SetScreenWithValidDataSignal;
import rotmg.dialogs.control.CloseDialogsSignal;
import rotmg.ui.view.TitleView;

public class ReloadCurrentScreenCommand {

    [Inject]
    public var invalidate:InvalidateDataSignal;
    [Inject]
    public var setScreen:SetScreenWithValidDataSignal;
    [Inject]
    public var closeDialogs:CloseDialogsSignal;
    [Inject]
    public var screensModel:ScreenModel;


    public function execute():void {
        var _local1:Class = ((this.screensModel.getCurrentScreenType()) || (TitleView));
        this.invalidate.dispatch();
        this.closeDialogs.dispatch();
        this.setScreen.dispatch(new (_local1)());
    }


}
}
