package rotmg.pets.controller.reskin {
import rotmg.pets.data.ReskinPetVO;

import org.osflash.signals.Signal;

public class ReskinPetRequestSignal extends Signal {

    public function ReskinPetRequestSignal() {
        super(ReskinPetVO);
    }

}
}
