package rotmg.characters.reskin.control {
import rotmg.lib.console.signals.RegisterConsoleActionSignal;
import rotmg.lib.console.vo.ConsoleAction;

public class AddReskinConsoleActionCommand {

    [Inject]
    public var register:RegisterConsoleActionSignal;
    [Inject]
    public var openReskinDialogSignal:OpenReskinDialogSignal;


    public function execute():void {
        var _local1:ConsoleAction;
        _local1 = new ConsoleAction();
        _local1.name = "reskin";
        _local1.description = "opens the reskin UI";
        this.register.dispatch(_local1, this.openReskinDialogSignal);
    }


}
}
