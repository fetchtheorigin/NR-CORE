package rotmg.core.commands {
import rotmg.account.core.model.JSInitializedModel;
import rotmg.core.model.PlayerModel;

public class InvalidateDataCommand {

    [Inject]
    public var model:PlayerModel;
    [Inject]
    public var jsInitialized:JSInitializedModel;


    public function execute():void {
        this.model.isInvalidated = true;
        this.jsInitialized.isInitialized = false;
    }


}
}
