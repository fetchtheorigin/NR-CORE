package rotmg.application {
import flash.display.DisplayObjectContainer;
import flash.display.LoaderInfo;

import rotmg.application.api.ApplicationSetup;
import rotmg.application.api.DebugSetup;
import rotmg.application.impl.FixedIPSetup;
import rotmg.application.impl.LocalhostSetup;
import rotmg.application.impl.NillysRealmSetup;
import rotmg.application.impl.NillysRealmTestSetup;
import rotmg.application.impl.PrivateSetup;
import rotmg.application.impl.ProductionSetup;
import rotmg.application.impl.Testing2Setup;
import rotmg.application.impl.TestingSetup;
import rotmg.application.impl.WebSetup;
import rotmg.application.model.DomainModel;
import rotmg.application.model.PlatformModel;
import rotmg.build.api.BuildData;
import rotmg.build.api.BuildEnvironment;

import org.swiftsuspenders.Injector;

import robotlegs.bender.framework.api.IConfig;

public class ApplicationConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var root:DisplayObjectContainer;
    [Inject]
    public var data:BuildData;
    [Inject]
    public var loaderInfo:LoaderInfo;
    [Inject]
    public var domainModel:DomainModel;


    public function configure():void {
        var _local1:ApplicationSetup = this.makeTestingSetup();
        this.injector.map(DebugSetup).toValue(_local1);
        this.injector.map(ApplicationSetup).toValue(_local1);
        this.injector.map(PlatformModel).asSingleton();
    }

    private function makeTestingSetup():ApplicationSetup {
        var _local1:BuildEnvironment = this.data.getEnvironment();
        switch (_local1) {
            case BuildEnvironment.LOCALHOST:
                return (new LocalhostSetup());
            case BuildEnvironment.FIXED_IP:
                return (this.makeFixedIPSetup());
            case BuildEnvironment.PRIVATE:
                return (new PrivateSetup());
            case BuildEnvironment.TESTING:
                return (new TestingSetup());
            case BuildEnvironment.TESTING2:
                return (new Testing2Setup());
            case BuildEnvironment.NILLYSREALM:
                return new NillysRealmSetup();
            case BuildEnvironment.NILLYSREALMTEST:
                return new NillysRealmTestSetup();
            case BuildEnvironment.WEB:
                return new WebSetup(this.loaderInfo.url);
            default:
                return (new ProductionSetup());
        }
    }

    private function makeFixedIPSetup():FixedIPSetup {
        return (new FixedIPSetup().setAddress(this.data.getEnvironmentString()));
    }


}
}
