package rotmg.minimap.control {
import rotmg.minimap.model.UpdateGroundTileVO;

import org.osflash.signals.Signal;

public class UpdateGroundTileSignal extends Signal {

    public function UpdateGroundTileSignal() {
        super(UpdateGroundTileVO);
    }

}
}
