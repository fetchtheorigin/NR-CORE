package rotmg.maploading.commands {
import rotmg.core.view.Layers;
import rotmg.maploading.view.MapLoadingView;

public class ShowLoadingViewCommand {

    [Inject]
    public var layers:Layers;
    [Inject]
    public var view:MapLoadingView;


    public function execute():void {
        this.layers.top.addChild(this.view);
    }


}
}
