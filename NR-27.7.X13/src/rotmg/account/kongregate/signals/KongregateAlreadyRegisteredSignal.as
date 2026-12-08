package rotmg.account.kongregate.signals {
import rotmg.account.web.model.AccountData;

import org.osflash.signals.Signal;

public class KongregateAlreadyRegisteredSignal extends Signal {

    public function KongregateAlreadyRegisteredSignal() {
        super(AccountData);
    }

}
}
