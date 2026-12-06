package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_EpicSpiderDenCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_EpicSpiderDenCXML extends ByteArrayAsset {
    public function EmbeddedData_EpicSpiderDenCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_EpicSpiderDenCXML.dat", this);
    }
}
}
