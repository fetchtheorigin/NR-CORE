package rotmg.account.core.signals {
import rotmg.account.web.model.AccountData;

import org.osflash.signals.Signal;

public class LoginSignal extends Signal {

    public function LoginSignal() {
        super(AccountData);
    }

}
}
