package rotmg.account.web.model {
import com.company.assembleegameclient.util.offer.Offer;

import rotmg.account.core.model.MoneyConfig;
import rotmg.text.model.TextKey;
import rotmg.text.view.stringBuilder.LineBuilder;
import rotmg.text.view.stringBuilder.StringBuilder;

public class WebMoneyConfig implements MoneyConfig {


    public function showPaymentMethods():Boolean {
        return (true);
    }

    public function showBonuses():Boolean {
        return (true);
    }

    public function parseOfferPrice(_arg1:Offer):StringBuilder {
        return (new LineBuilder().setParams(TextKey.PAYMENTS_WEB_COST, {"cost": _arg1.price_}));
    }

    public function jsInitializeFunction():String {
        return ("rotmg.Payment.setupRotmgAccount");
    }


}
}
