package rotmg.language {
import flash.text.TextField;

import rotmg.language.model.DebugStringMap;
import rotmg.language.model.StringMap;
import rotmg.text.model.TextAndMapProvider;
import rotmg.text.view.DebugTextField;

public class DebugTextAndMapProvider implements TextAndMapProvider {

    [Inject]
    public var debugStringMap:DebugStringMap;


    public function getTextField():TextField {
        var _local1:DebugTextField = new DebugTextField();
        _local1.debugStringMap = this.debugStringMap;
        return (_local1);
    }

    public function getStringMap():StringMap {
        return (this.debugStringMap);
    }


}
}
