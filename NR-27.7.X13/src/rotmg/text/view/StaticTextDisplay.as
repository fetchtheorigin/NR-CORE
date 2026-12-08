package rotmg.text.view {
import rotmg.core.StaticInjectorContext;
import rotmg.text.model.FontModel;
import rotmg.text.model.TextAndMapProvider;

import org.swiftsuspenders.Injector;

public class StaticTextDisplay extends TextDisplay {

    public function StaticTextDisplay() {
        var _local1:Injector = StaticInjectorContext.getInjector();
        super(_local1.getInstance(FontModel), _local1.getInstance(TextAndMapProvider));
    }

}
}
