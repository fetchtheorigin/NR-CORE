package kabam.rotmg.editor.view {
import kabam.rotmg.text.view.stringBuilder.StaticStringBuilder;
import com.company.assembleegameclient.ui.TextButtonBase;

import kabam.rotmg.text.view.StaticTextDisplay;
import kabam.rotmg.text.view.TextFieldDisplayConcrete;

public class StaticTextButton extends TextButtonBase {

    public function StaticTextButton(_arg_1:int, _arg_2:String, _arg_3:int = 0) {
        super(_arg_3);
        addText(_arg_1);
        text_.setStringBuilder(new StaticStringBuilder(_arg_2));
        initText();
    }

    override protected function makeText():TextFieldDisplayConcrete {
        return (new StaticTextDisplay());
    }


}
}
