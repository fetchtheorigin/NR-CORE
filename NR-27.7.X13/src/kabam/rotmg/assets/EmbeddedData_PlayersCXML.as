package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_PlayersCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_PlayersCXML extends ByteArrayAsset {
    public function EmbeddedData_PlayersCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_PlayersCXML.dat", this);
    }
}
}
