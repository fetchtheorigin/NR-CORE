package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_ManorOfTheImmortalsCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_ManorOfTheImmortalsCXML extends ByteArrayAsset {
    public function EmbeddedData_ManorOfTheImmortalsCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_ManorOfTheImmortalsCXML.dat", this);
    }
}
}
