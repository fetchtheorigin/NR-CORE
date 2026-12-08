package rotmg.packages.control {
import rotmg.packages.model.PackageInfo;

import org.osflash.signals.Signal;

public class BuyPackageSignal extends Signal {

    public function BuyPackageSignal() {
        super(PackageInfo);
    }

}
}
