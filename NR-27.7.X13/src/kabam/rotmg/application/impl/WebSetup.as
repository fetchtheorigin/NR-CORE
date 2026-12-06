package kabam.rotmg.application.impl {
import com.company.assembleegameclient.parameters.Parameters;

import kabam.rotmg.application.api.ApplicationSetup;

// Used when the client runs in a browser through Ruffle (flashvar env=web).
// The page, the SWF and the account-server proxy all share one origin
// (see web/server.mjs), so account requests go back to wherever the SWF came from.
public class WebSetup implements ApplicationSetup {

    private static const ORIGIN:RegExp = /^(https?:\/\/[^\/?#]+)/i;
    private const BUILD_LABEL:String = "<font color='#66CCFF'>WEB</font> #{VERSION}";

    private var server:String;

    public function WebSetup(swfUrl:String) {
        var match:Array = swfUrl ? swfUrl.match(ORIGIN) : null;
        this.server = match ? match[1] : "http://localhost:8000";
    }

    public function getAppEngineUrl(_arg1:Boolean = false):String {
        return (this.server);
    }

    public function getBuildLabel():String {
        var _local1:String = ((Parameters.BUILD_VERSION + ".") + Parameters.MINOR_VERSION);
        return (this.BUILD_LABEL.replace("{VERSION}", _local1));
    }

    public function useLocalTextures():Boolean {
        return (true);
    }

    public function isToolingEnabled():Boolean {
        return (true);
    }

    public function isServerLocal():Boolean {
        return (true);
    }

    public function isGameLoopMonitored():Boolean {
        return (true);
    }

    public function useProductionDialogs():Boolean {
        return (false);
    }

    public function areErrorsReported():Boolean {
        return (false);
    }

    public function areDeveloperHotkeysEnabled():Boolean {
        return (true);
    }

    public function isDebug():Boolean {
        return (false);
    }


}
}
