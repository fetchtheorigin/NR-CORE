package rotmg.text.model {
import flash.text.TextField;

import rotmg.language.model.StringMap;

public interface TextAndMapProvider {

    function getTextField():TextField;

    function getStringMap():StringMap;

}
}
