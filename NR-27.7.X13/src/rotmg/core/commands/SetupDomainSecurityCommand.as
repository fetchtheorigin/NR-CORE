package rotmg.core.commands {
import rotmg.application.model.DomainModel;
import rotmg.application.model.PlatformModel;

public class SetupDomainSecurityCommand {

    [Inject]
    public var client:PlatformModel;
    [Inject]
    public var domains:DomainModel;


    public function execute():void {
        if (this.client.isWeb()) {
            this.domains.applyDomainSecurity();
        }
    }


}
}
