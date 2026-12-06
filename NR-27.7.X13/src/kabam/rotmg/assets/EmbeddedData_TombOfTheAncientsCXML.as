package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_TombOfTheAncientsCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_TombOfTheAncientsCXML extends ByteArrayAsset {
    public function EmbeddedData_TombOfTheAncientsCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_TombOfTheAncientsCXML.dat", this);
    }
}
}
