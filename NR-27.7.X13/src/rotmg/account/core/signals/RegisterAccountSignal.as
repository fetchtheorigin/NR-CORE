package rotmg.account.core.signals {
import rotmg.account.web.model.AccountData;

import org.osflash.signals.Signal;

public class RegisterAccountSignal extends Signal {

    public function RegisterAccountSignal() {
        super(AccountData);
    }

}
}
