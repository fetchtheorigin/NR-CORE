package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_EpicForestMazeCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_EpicForestMazeCXML extends ByteArrayAsset {
    public function EmbeddedData_EpicForestMazeCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_EpicForestMazeCXML.dat", this);
    }
}
}
