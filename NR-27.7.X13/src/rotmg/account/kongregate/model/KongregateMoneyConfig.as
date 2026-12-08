package rotmg.account.kongregate.model {
import com.company.assembleegameclient.util.offer.Offer;

import rotmg.account.core.model.MoneyConfig;
import rotmg.text.model.TextKey;
import rotmg.text.view.stringBuilder.LineBuilder;
import rotmg.text.view.stringBuilder.StringBuilder;

public class KongregateMoneyConfig implements MoneyConfig {


    public function showPaymentMethods():Boolean {
        return (false);
    }

    public function showBonuses():Boolean {
        return (false);
    }

    public function parseOfferPrice(_arg1:Offer):StringBuilder {
        return (new LineBuilder().setParams(TextKey.PAYMENTS_KONGREGATE_COST, {"cost": _arg1.price_}));
    }

    public function jsInitializeFunction():String {
        throw (new Error("No current support for new offer wall on Kongregate."));
    }


}
}
