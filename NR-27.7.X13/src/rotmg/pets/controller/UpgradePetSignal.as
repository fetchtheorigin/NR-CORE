package rotmg.pets.controller {
import rotmg.pets.data.IUpgradePetRequestVO;

import org.osflash.signals.Signal;

public class UpgradePetSignal extends Signal {

    public function UpgradePetSignal() {
        super(IUpgradePetRequestVO);
    }

}
}
