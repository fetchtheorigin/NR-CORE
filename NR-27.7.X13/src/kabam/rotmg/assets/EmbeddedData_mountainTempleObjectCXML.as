package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_mountainTempleObjectCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_mountainTempleObjectCXML extends ByteArrayAsset {
    public function EmbeddedData_mountainTempleObjectCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_mountainTempleObjectCXML.dat", this);
    }
}
}
