package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_CaveOfAThousandTreasuresCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_CaveOfAThousandTreasuresCXML extends ByteArrayAsset {
    public function EmbeddedData_CaveOfAThousandTreasuresCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_CaveOfAThousandTreasuresCXML.dat", this);
    }
}
}
