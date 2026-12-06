package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_hanaminexusObjectCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_hanaminexusObjectCXML extends ByteArrayAsset {
    public function EmbeddedData_hanaminexusObjectCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_hanaminexusObjectCXML.dat", this);
    }
}
}
