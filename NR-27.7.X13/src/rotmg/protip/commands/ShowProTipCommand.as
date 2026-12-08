package rotmg.protip.commands {
import rotmg.core.view.Layers;
import rotmg.protip.model.IProTipModel;
import rotmg.protip.view.ProTipView;

public class ShowProTipCommand {

    [Inject]
    public var layers:Layers;
    [Inject]
    public var view:ProTipView;
    [Inject]
    public var model:IProTipModel;


    public function execute():void {
        this.view.setTip(this.model.getTip());
        this.layers.overlay.addChild(this.view);
    }


}
}
