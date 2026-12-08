package rotmg.account.core.view {
import com.company.assembleegameclient.ui.dialogs.Dialog;

import rotmg.text.model.TextKey;

public class BuyingDialog extends Dialog {

    public function BuyingDialog() {
        super(null, TextKey.BUYING_CHARACTER_SLOT, null, null, "/buyingCharSlot");
    }

}
}
