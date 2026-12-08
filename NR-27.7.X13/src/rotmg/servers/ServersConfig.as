package rotmg.servers {
import rotmg.account.core.signals.CharListDataSignal;
import rotmg.build.api.BuildData;
import rotmg.build.api.BuildEnvironment;
import rotmg.servers.api.ServerModel;
import rotmg.servers.control.ParseServerDataCommand;
import rotmg.servers.model.FixedIPServerModel;
import rotmg.servers.model.LiveServerModel;
import rotmg.servers.model.LocalhostServerModel;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class ServersConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var data:BuildData;
    [Inject]
    public var commandMap:ISignalCommandMap;


    public function configure():void {
        var _local1:BuildEnvironment = this.data.getEnvironment();
        switch (_local1) {
            case BuildEnvironment.FIXED_IP:
                this.configureFixedIP();
                return;
            case BuildEnvironment.LOCALHOST:
            case BuildEnvironment.PRIVATE:
                this.configureLocalhost();
                return;
            default:
                this.configureLiveServers();
        }
    }

    private function configureLocalhost():void {
        this.injector.map(ServerModel).toSingleton(LocalhostServerModel);
    }

    private function configureFixedIP():void {
        this.injector.map(ServerModel).toValue(this.makeFixedIPServerModel());
    }

    private function makeFixedIPServerModel():FixedIPServerModel {
        return (new FixedIPServerModel().setIP(this.data.getEnvironmentString()));
    }

    private function configureLiveServers():void {
        this.injector.map(ServerModel).toSingleton(LiveServerModel);
        this.commandMap.map(CharListDataSignal).toCommand(ParseServerDataCommand);
    }


}
}
