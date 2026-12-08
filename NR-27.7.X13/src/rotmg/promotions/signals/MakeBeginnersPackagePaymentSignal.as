package rotmg.promotions.signals {
import rotmg.account.core.PaymentData;

import org.osflash.signals.Signal;

public class MakeBeginnersPackagePaymentSignal extends Signal {

    public function MakeBeginnersPackagePaymentSignal() {
        super(PaymentData);
    }

}
}
