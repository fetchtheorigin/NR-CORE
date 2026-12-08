package rotmg.fame.control {
import rotmg.core.signals.SetScreenSignal;
import rotmg.fame.model.FameModel;
import rotmg.fame.model.FameVO;
import rotmg.fame.view.FameView;

public class ShowFameViewCommand {

    [Inject]
    public var vo:FameVO;
    [Inject]
    public var model:FameModel;
    [Inject]
    public var setScreen:SetScreenSignal;


    public function execute():void {
        this.model.accountId = this.vo.getAccountId();
        this.model.characterId = this.vo.getCharacterId();
        this.setScreen.dispatch(new FameView());
    }


}
}
