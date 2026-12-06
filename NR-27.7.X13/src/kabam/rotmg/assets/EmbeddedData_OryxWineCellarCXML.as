package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_OryxWineCellarCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_OryxWineCellarCXML extends ByteArrayAsset {
    public function EmbeddedData_OryxWineCellarCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_OryxWineCellarCXML.dat", this);
    }
}
}
