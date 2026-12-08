package rotmg.dialogs {
import rotmg.lib.console.signals.RegisterConsoleActionSignal;
import rotmg.lib.console.vo.ConsoleAction;
import rotmg.dailyLogin.model.DailyLoginModel;
import rotmg.dialogs.control.AddPopupToStartupQueueSignal;
import rotmg.dialogs.control.CloseDialogsSignal;
import rotmg.dialogs.control.FlushPopupStartupQueueSignal;
import rotmg.dialogs.control.OpenDialogNoModalSignal;
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.dialogs.control.PopDialogSignal;
import rotmg.dialogs.control.PushDialogSignal;
import rotmg.dialogs.control.ShowDialogBackgroundSignal;
import rotmg.dialogs.view.DialogsMediator;
import rotmg.dialogs.view.DialogsView;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.framework.api.IConfig;

public class DialogsConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var register:RegisterConsoleActionSignal;


    public function configure():void {
        var _local1:ConsoleAction;
        this.injector.map(ShowDialogBackgroundSignal).asSingleton();
        this.injector.map(OpenDialogSignal).asSingleton();
        this.injector.map(OpenDialogNoModalSignal).asSingleton();
        this.injector.map(CloseDialogsSignal).asSingleton();
        this.injector.map(FlushPopupStartupQueueSignal).asSingleton();
        this.injector.map(AddPopupToStartupQueueSignal).asSingleton();
        this.injector.map(DailyLoginModel).asSingleton();
        this.injector.map(PushDialogSignal).asSingleton();
        this.injector.map(PopDialogSignal).asSingleton();
        this.mediatorMap.map(DialogsView).toMediator(DialogsMediator);
        _local1 = new ConsoleAction();
        _local1.name = "closeDialogs";
        _local1.description = "closes all open dialogs";
        this.register.dispatch(_local1, this.injector.getInstance(CloseDialogsSignal));
    }


}
}
