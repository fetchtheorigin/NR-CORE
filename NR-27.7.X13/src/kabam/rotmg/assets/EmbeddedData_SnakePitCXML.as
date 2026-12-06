package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_SnakePitCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_SnakePitCXML extends ByteArrayAsset {
    public function EmbeddedData_SnakePitCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_SnakePitCXML.dat", this);
    }
}
}
