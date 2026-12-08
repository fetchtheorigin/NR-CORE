package rotmg.game.signals {
import rotmg.game.model.AddSpeechBalloonVO;

import org.osflash.signals.Signal;

public class AddSpeechBalloonSignal extends Signal {

    public function AddSpeechBalloonSignal() {
        super(AddSpeechBalloonVO);
    }

}
}
