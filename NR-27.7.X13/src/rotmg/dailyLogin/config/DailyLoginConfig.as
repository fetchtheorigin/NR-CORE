package rotmg.dailyLogin.config {
import rotmg.dailyLogin.commands.ShowDailyCalendarPopupCommand;
import rotmg.dailyLogin.controller.CalendarDayBoxMediator;
import rotmg.dailyLogin.controller.CalendarTabsViewMediator;
import rotmg.dailyLogin.controller.CalendarViewMediator;
import rotmg.dailyLogin.controller.DailyLoginModalMediator;
import rotmg.dailyLogin.controller.DailyLoginPanelMediator;
import rotmg.dailyLogin.model.DailyLoginModel;
import rotmg.dailyLogin.signal.ClaimDailyRewardResponseSignal;
import rotmg.dailyLogin.signal.ShowDailyCalendarPopupSignal;
import rotmg.dailyLogin.tasks.FetchPlayerCalendarTask;
import rotmg.dailyLogin.view.CalendarDayBox;
import rotmg.dailyLogin.view.CalendarTabsView;
import rotmg.dailyLogin.view.CalendarView;
import rotmg.dailyLogin.view.DailyLoginModal;
import rotmg.dailyLogin.view.DailyLoginPanel;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class DailyLoginConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var commandMap:ISignalCommandMap;


    public function configure():void {
        this.mediatorMap.map(DailyLoginPanel).toMediator(DailyLoginPanelMediator);
        this.mediatorMap.map(DailyLoginModal).toMediator(DailyLoginModalMediator);
        this.mediatorMap.map(CalendarView).toMediator(CalendarViewMediator);
        this.mediatorMap.map(CalendarDayBox).toMediator(CalendarDayBoxMediator);
        this.mediatorMap.map(CalendarTabsView).toMediator(CalendarTabsViewMediator);
        this.injector.map(FetchPlayerCalendarTask);
        this.injector.map(DailyLoginModel).asSingleton();
        this.injector.map(ClaimDailyRewardResponseSignal).asSingleton();
        this.commandMap.map(ShowDailyCalendarPopupSignal).toCommand(ShowDailyCalendarPopupCommand);
    }


}
}
