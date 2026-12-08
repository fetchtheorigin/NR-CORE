package rotmg.arena {
import rotmg.arena.control.ArenaDeathCommand;
import rotmg.arena.control.ArenaDeathSignal;
import rotmg.arena.control.ClearCurrentRunCommand;
import rotmg.arena.control.ImminentArenaWaveCommand;
import rotmg.arena.control.ImminentArenaWaveSignal;
import rotmg.arena.control.ReloadLeaderboard;
import rotmg.arena.model.ArenaLeaderboardModel;
import rotmg.arena.model.BestArenaRunModel;
import rotmg.arena.model.CurrentArenaRunModel;
import rotmg.arena.service.GetArenaLeaderboardTask;
import rotmg.arena.service.GetBestArenaRunTask;
import rotmg.arena.view.ArenaLeaderboard;
import rotmg.arena.view.ArenaLeaderboardListItem;
import rotmg.arena.view.ArenaLeaderboardListItemMediator;
import rotmg.arena.view.ArenaLeaderboardMediator;
import rotmg.arena.view.ArenaQueryPanel;
import rotmg.arena.view.ArenaQueryPanelMediator;
import rotmg.arena.view.ArenaTimer;
import rotmg.arena.view.ArenaTimerMediator;
import rotmg.arena.view.ArenaWaveCounter;
import rotmg.arena.view.ArenaWaveCounterMediator;
import rotmg.arena.view.BattleSummaryDialog;
import rotmg.arena.view.BattleSummaryDialogMediator;
import rotmg.arena.view.ContinueOrQuitDialog;
import rotmg.arena.view.ContinueOrQuitMediator;
import rotmg.arena.view.HostQueryDialog;
import rotmg.arena.view.HostQueryDialogMediator;
import rotmg.arena.view.ImminentWaveCountdownClock;
import rotmg.arena.view.ImminentWaveCountdownClockMediator;
import rotmg.game.signals.GameClosedSignal;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.commandCenter.api.ICommandCenter;
import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class ArenaConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var commandMap:ISignalCommandMap;
    [Inject]
    public var commandCenter:ICommandCenter;


    public function configure():void {
        this.injector.map(GetArenaLeaderboardTask);
        this.injector.map(GetBestArenaRunTask);
        this.injector.map(CurrentArenaRunModel).asSingleton();
        this.injector.map(BestArenaRunModel).asSingleton();
        this.injector.map(ReloadLeaderboard).asSingleton();
        this.injector.map(ArenaLeaderboardModel).asSingleton();
        this.commandMap.map(ArenaDeathSignal).toCommand(ArenaDeathCommand);
        this.commandMap.map(ImminentArenaWaveSignal).toCommand(ImminentArenaWaveCommand);
        this.commandMap.map(GameClosedSignal).toCommand(ClearCurrentRunCommand);
        this.mediatorMap.map(ContinueOrQuitDialog).toMediator(ContinueOrQuitMediator);
        this.mediatorMap.map(HostQueryDialog).toMediator(HostQueryDialogMediator);
        this.mediatorMap.map(ArenaQueryPanel).toMediator(ArenaQueryPanelMediator);
        this.mediatorMap.map(ArenaLeaderboard).toMediator(ArenaLeaderboardMediator);
        this.mediatorMap.map(ArenaLeaderboardListItem).toMediator(ArenaLeaderboardListItemMediator);
        this.mediatorMap.map(ImminentWaveCountdownClock).toMediator(ImminentWaveCountdownClockMediator);
        this.mediatorMap.map(ArenaTimer).toMediator(ArenaTimerMediator);
        this.mediatorMap.map(BattleSummaryDialog).toMediator(BattleSummaryDialogMediator);
        this.mediatorMap.map(ArenaWaveCounter).toMediator(ArenaWaveCounterMediator);
    }


}
}
