package rotmg.minimap.control {
import rotmg.ui.model.UpdateGameObjectTileVO;

import org.osflash.signals.Signal;

public class UpdateGameObjectTileSignal extends Signal {

    public function UpdateGameObjectTileSignal() {
        super(UpdateGameObjectTileVO);
    }

}
}
