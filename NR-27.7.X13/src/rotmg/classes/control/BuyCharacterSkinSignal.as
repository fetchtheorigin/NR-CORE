package rotmg.classes.control {
import rotmg.classes.model.CharacterSkin;

import org.osflash.signals.Signal;

public class BuyCharacterSkinSignal extends Signal {

    public function BuyCharacterSkinSignal() {
        super(CharacterSkin);
    }

}
}
