package rotmg.news.controller {
import rotmg.news.model.NewsCellVO;

import org.osflash.signals.Signal;

public class NewsDataUpdatedSignal extends Signal {

    public function NewsDataUpdatedSignal() {
        super(Vector.<NewsCellVO>);
    }

}
}
