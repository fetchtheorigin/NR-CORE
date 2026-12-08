package rotmg.account.web.services {
import com.company.assembleegameclient.parameters.Parameters;
import com.company.assembleegameclient.util.PaymentMethod;

import flash.net.URLRequest;
import flash.net.navigateToURL;

import rotmg.lib.tasks.BaseTask;
import rotmg.account.core.PaymentData;
import rotmg.account.core.model.OfferModel;
import rotmg.account.core.services.MakePaymentTask;

public class WebMakePaymentTask extends BaseTask implements MakePaymentTask {

    [Inject]
    public var data:PaymentData;
    [Inject]
    public var model:OfferModel;


    override protected function startTask():void {
        Parameters.data_.paymentMethod = this.data.paymentMethod;
        Parameters.save();
        var _local1:PaymentMethod = PaymentMethod.getPaymentMethodByLabel(this.data.paymentMethod);
        var _local2:String = _local1.getURL(this.model.offers.tok, this.model.offers.exp, this.data.offer);
        navigateToURL(new URLRequest(_local2), "_blank");
        completeTask(true);
    }


}
}
