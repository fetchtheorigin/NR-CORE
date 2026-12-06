package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_mountainTempleGroundCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_mountainTempleGroundCXML extends ByteArrayAsset {
    public function EmbeddedData_mountainTempleGroundCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_mountainTempleGroundCXML.dat", this);
    }
}
}
