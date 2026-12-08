package rotmg.lib.console.controller {
import rotmg.lib.console.signals.ClearConsoleSignal;
import rotmg.lib.console.signals.CopyConsoleTextSignal;
import rotmg.lib.console.signals.ListActionsSignal;
import rotmg.lib.console.signals.RegisterConsoleActionSignal;
import rotmg.lib.console.signals.RemoveConsoleSignal;
import rotmg.lib.console.vo.ConsoleAction;

public class AddDefaultConsoleActionsCommand {

    [Inject]
    public var register:RegisterConsoleActionSignal;
    [Inject]
    public var listActions:ListActionsSignal;
    [Inject]
    public var clearConsole:ClearConsoleSignal;
    [Inject]
    public var removeConsole:RemoveConsoleSignal;
    [Inject]
    public var copyConsoleText:CopyConsoleTextSignal;


    public function execute():void {
        var _local1:ConsoleAction;
        _local1 = new ConsoleAction();
        _local1.name = "list";
        _local1.description = "lists available console commands";
        var _local2:ConsoleAction = new ConsoleAction();
        _local2.name = "clear";
        _local2.description = "clears the console";
        var _local3:ConsoleAction = new ConsoleAction();
        _local3.name = "exit";
        _local3.description = "closes the console";
        var _local4:ConsoleAction = new ConsoleAction();
        _local4.name = "copy";
        _local4.description = "copies the contents of the console to the clipboard";
        this.register.dispatch(_local1, this.listActions);
        this.register.dispatch(_local2, this.clearConsole);
        this.register.dispatch(_local3, this.removeConsole);
        this.register.dispatch(_local4, this.copyConsoleText);
    }


}
}
