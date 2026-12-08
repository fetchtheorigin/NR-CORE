package rotmg.friends.controller {
import rotmg.friends.model.FriendRequestVO;

import org.osflash.signals.Signal;

public class FriendActionSignal extends Signal {

    public function FriendActionSignal() {
        super(FriendRequestVO);
    }

}
}
