package rotmg.lib.resizing {
import rotmg.lib.resizing.signals.Resize;
import rotmg.lib.resizing.view.Resizable;
import rotmg.lib.resizing.view.ResizableMediator;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;

public class ResizeConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;


    [PostConstruct]
    public function setup():void {
        this.injector.map(Resize).asSingleton();
        this.mediatorMap.map(Resizable).toMediator(ResizableMediator);
    }


}
}
