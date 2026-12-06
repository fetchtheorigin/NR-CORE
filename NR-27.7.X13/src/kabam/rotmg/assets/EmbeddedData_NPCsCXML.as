package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_NPCsCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_NPCsCXML extends ByteArrayAsset {
    public function EmbeddedData_NPCsCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_NPCsCXML.dat", this);
    }
}
}
