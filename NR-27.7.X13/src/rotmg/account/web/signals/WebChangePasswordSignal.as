package rotmg.account.web.signals {
import rotmg.account.web.model.ChangePasswordData;

import org.osflash.signals.Signal;

public class WebChangePasswordSignal extends Signal {

    public function WebChangePasswordSignal() {
        super(ChangePasswordData);
    }

}
}
