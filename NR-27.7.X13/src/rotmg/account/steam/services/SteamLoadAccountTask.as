package rotmg.account.steam.services {
import rotmg.lib.tasks.TaskSequence;
import rotmg.account.core.services.LoadAccountTask;

public class SteamLoadAccountTask extends TaskSequence implements LoadAccountTask {

    [Inject]
    public var loadAPI:SteamLoadApiTask;
    [Inject]
    public var getCredentials:SteamGetCredentialsTask;


    [PostConstruct]
    public function setup():void {
        add(this.loadAPI);
        add(this.getCredentials);
    }

    override protected function startTask():void {
        super.startTask();
    }


}
}
