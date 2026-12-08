package rotmg.appengine {
import rotmg.appengine.api.AppEngineClient;
import rotmg.appengine.api.RetryLoader;
import rotmg.appengine.impl.AppEngineRequestStats;
import rotmg.appengine.impl.AppEngineRetryLoader;
import rotmg.appengine.impl.SimpleAppEngineClient;
import rotmg.appengine.impl.StatsRecorderAppEngineClient;
import rotmg.application.api.ApplicationSetup;

import org.swiftsuspenders.Injector;

import robotlegs.bender.framework.api.IConfig;
import robotlegs.bender.framework.api.IContext;

public class AppEngineConfig implements IConfig {

    private const TRACK_APP_ENGINE_CALLS:Boolean = true;

    [Inject]
    public var context:IContext;
    [Inject]
    public var setup:ApplicationSetup;
    [Inject]
    public var injector:Injector;


    public function configure():void {
        this.configureCoreDependencies();
        if (this.setup.isToolingEnabled()) {
            this.configureForTesting();
        }
        else {
            this.configureForSimplicity();
        }
    }

    private function configureCoreDependencies():void {
        this.injector.map(RetryLoader).toType(AppEngineRetryLoader);
    }

    private function configureForTesting():void {
        this.injector.map(AppEngineRequestStats).asSingleton();
        this.injector.map(SimpleAppEngineClient);
        this.injector.map(AppEngineClient).toType(StatsRecorderAppEngineClient);
    }

    private function configureForSimplicity():void {
        this.injector.map(AppEngineClient).toType(SimpleAppEngineClient);
    }


}
}
