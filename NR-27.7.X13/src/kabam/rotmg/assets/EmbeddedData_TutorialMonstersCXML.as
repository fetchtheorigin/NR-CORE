package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_TutorialMonstersCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_TutorialMonstersCXML extends ByteArrayAsset {
    public function EmbeddedData_TutorialMonstersCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_TutorialMonstersCXML.dat", this);
    }
}
}
