package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_PuppetMasterCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_PuppetMasterCXML extends ByteArrayAsset {
    public function EmbeddedData_PuppetMasterCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_PuppetMasterCXML.dat", this);
    }
}
}
