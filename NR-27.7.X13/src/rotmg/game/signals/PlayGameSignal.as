package rotmg.game.signals {
import rotmg.game.model.GameInitData;

import org.osflash.signals.Signal;

public class PlayGameSignal extends Signal {

    public function PlayGameSignal() {
        super(GameInitData);
    }

}
}
