package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_MidCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_MidCXML extends ByteArrayAsset {
    public function EmbeddedData_MidCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_MidCXML.dat", this);
    }
}
}
