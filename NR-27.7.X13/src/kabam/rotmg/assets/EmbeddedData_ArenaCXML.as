package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_ArenaCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_ArenaCXML extends ByteArrayAsset {
    public function EmbeddedData_ArenaCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_ArenaCXML.dat", this);
    }
}
}
