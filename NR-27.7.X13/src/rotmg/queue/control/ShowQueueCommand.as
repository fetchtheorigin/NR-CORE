package rotmg.queue.control {
import rotmg.core.view.Layers;
import rotmg.queue.view.QueueView;

public class ShowQueueCommand {
    
    [Inject]
    public var layers:Layers;
    [Inject]
    public var view:QueueView;
    
    
    public function execute():void {
        this.layers.top.addChild(this.view);
    }
    
    
}
}