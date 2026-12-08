package rotmg.pets.view.dialogs {
import rotmg.pets.data.PetVO;

import org.osflash.signals.Signal;

public class PetVOSignal extends Signal {

    public function PetVOSignal() {
        super(PetVO);
    }

}
}
