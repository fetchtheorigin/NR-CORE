package rotmg.text.view {
import rotmg.text.model.FontModel;
import rotmg.text.model.TextAndMapProvider;

public class TextDisplay extends TextFieldDisplayConcrete {

    public var text:TextFieldDisplayConcrete;

    public function TextDisplay(_arg1:FontModel, _arg2:TextAndMapProvider) {
        setFont(_arg1.getFont());
        setTextField(_arg2.getTextField());
        setStringMap(_arg2.getStringMap());
    }

}
}
