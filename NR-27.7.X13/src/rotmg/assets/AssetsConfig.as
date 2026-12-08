package rotmg.assets {
import rotmg.assets.services.CharacterFactory;
import rotmg.assets.services.IconFactory;
import rotmg.assets.services.RequestEmbeddedAssetsTask;
import rotmg.assets.services.RequestEmbeddedDataTask;
import rotmg.startup.control.StartupSequence;

import org.swiftsuspenders.Injector;

import robotlegs.bender.framework.api.IConfig;

public class AssetsConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var startup:StartupSequence;


    public function configure():void {
        this.injector.map(CharacterFactory).asSingleton();
        this.injector.map(IconFactory).asSingleton();
        this.startup.addTask(RequestEmbeddedDataTask);
        this.startup.addTask(RequestEmbeddedAssetsTask);
    }


}
}
