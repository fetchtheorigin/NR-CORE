package rotmg.lib.console.controller {
import rotmg.lib.console.model.Console;
import rotmg.lib.console.vo.ConsoleAction;

import org.osflash.signals.Signal;

public class RegisterConsoleActionCommand {

    [Inject]
    public var console:Console;
    [Inject]
    public var action:ConsoleAction;
    [Inject]
    public var trigger:Signal;


    public function execute():void {
        this.console.register(this.action, this.trigger);
    }


}
}
