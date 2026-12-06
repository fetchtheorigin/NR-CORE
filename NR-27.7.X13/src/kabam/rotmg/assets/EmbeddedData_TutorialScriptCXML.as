package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_TutorialScriptCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_TutorialScriptCXML extends ByteArrayAsset {
    public function EmbeddedData_TutorialScriptCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_TutorialScriptCXML.dat", this);
    }
}
}
