package rotmg.editor.signals {
import rotmg.editor.model.TextureData;

import org.osflash.signals.Signal;

public class SetTextureSignal extends Signal {

    public function SetTextureSignal() {
        super(TextureData);
    }

}
}
