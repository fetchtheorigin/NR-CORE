package rotmg.language.control {
import rotmg.lib.console.signals.HideConsoleSignal;
import rotmg.lib.tasks.DispatchSignalTask;
import rotmg.lib.tasks.TaskMonitor;
import rotmg.lib.tasks.TaskSequence;
import rotmg.language.model.LanguageModel;
import rotmg.language.service.GetLanguageService;
import rotmg.ui.signals.ShowLoadingUISignal;

import org.swiftsuspenders.Injector;

public class SetLanguageCommand {

    [Inject]
    public var language:String;
    [Inject]
    public var model:LanguageModel;
    [Inject]
    public var loading:ShowLoadingUISignal;
    [Inject]
    public var injector:Injector;
    [Inject]
    public var task:GetLanguageService;
    [Inject]
    public var reload:ReloadCurrentScreenSignal;
    [Inject]
    public var hideConsole:HideConsoleSignal;
    [Inject]
    public var monitor:TaskMonitor;


    public function execute():void {
        this.model.setLanguage(this.language);
        this.loading.dispatch();
        var _local1:TaskSequence = new TaskSequence();
        _local1.add(this.task);
        _local1.add(new DispatchSignalTask(this.reload));
        _local1.add(new DispatchSignalTask(this.hideConsole));
        this.monitor.add(_local1);
        _local1.start();
    }


}
}
