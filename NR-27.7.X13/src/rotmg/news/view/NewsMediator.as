package rotmg.news.view {
import rotmg.news.controller.NewsDataUpdatedSignal;
import rotmg.news.model.NewsCellVO;
import rotmg.news.model.NewsModel;

import robotlegs.bender.bundles.mvcs.Mediator;

public class NewsMediator extends Mediator {

    [Inject]
    public var view:NewsView;
    [Inject]
    public var update:NewsDataUpdatedSignal;
    [Inject]
    public var model:NewsModel;


    override public function initialize():void {
        this.view.update(this.model.news);
        this.update.add(this.onUpdate);
    }

    override public function destroy():void {
        this.update.remove(this.onUpdate);
    }

    private function onUpdate(_arg1:Vector.<NewsCellVO>):void {
        this.view.update(_arg1);
    }


}
}
