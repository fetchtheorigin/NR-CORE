package rotmg.text.view {
import flash.text.TextField;

import rotmg.language.model.StringMap;
import rotmg.text.model.FontInfo;

public interface TextFieldDisplay {

    function setTextField(_arg1:TextField):void;

    function setStringMap(_arg1:StringMap):void;

    function setFont(_arg1:FontInfo):void;

}
}
