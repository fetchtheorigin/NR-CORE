package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_ForestMazeCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_ForestMazeCXML extends ByteArrayAsset {
    public function EmbeddedData_ForestMazeCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_ForestMazeCXML.dat", this);
    }
}
}
