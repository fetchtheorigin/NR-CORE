package rotmg.startup.model.api {
import rotmg.lib.tasks.Task;

public interface StartupDelegate {

    function getPriority():int;

    function make():Task;

}
}
