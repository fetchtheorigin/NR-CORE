package rotmg.account.web.commands {
import rotmg.account.core.Account;
import rotmg.account.web.WebAccount;

public class WebSetPaymentDataCommand {

    [Inject]
    public var characterListData:XML;
    [Inject]
    public var account:Account;


    public function execute():void {
        var _local2:XML;
        var _local1:WebAccount = (this.account as WebAccount);
        if (this.characterListData.hasOwnProperty("PaymentInfo")) {
            _local2 = XML(this.characterListData.PaymentInfo);
            _local1.signedRequest = _local2.signedRequest;
            _local1.paymentId = _local2.naid;
        }
    }


}
}
