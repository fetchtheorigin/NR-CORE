package rotmg.packages {
import rotmg.account.core.control.IsAccountRegisteredGuard;

public class IsAccountRegisteredToBuyPackageGuard extends IsAccountRegisteredGuard {


    override protected function getString():String {
        return ("Dialog.registerToBuyPackage");
    }


}
}
