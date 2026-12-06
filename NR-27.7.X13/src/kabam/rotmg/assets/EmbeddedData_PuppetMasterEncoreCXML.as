package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_PuppetMasterEncoreCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_PuppetMasterEncoreCXML extends ByteArrayAsset {
    public function EmbeddedData_PuppetMasterEncoreCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_PuppetMasterEncoreCXML.dat", this);
    }
}
}
