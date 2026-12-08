package rotmg.maploading.signals {
import rotmg.messaging.impl.incoming.MapInfo;

import org.osflash.signals.Signal;

public class MapLoadedSignal extends Signal {

    public function MapLoadedSignal() {
        super(MapInfo);
    }

}
}
