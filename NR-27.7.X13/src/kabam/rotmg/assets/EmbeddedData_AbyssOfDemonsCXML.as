package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_AbyssOfDemonsCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_AbyssOfDemonsCXML extends ByteArrayAsset {
    public function EmbeddedData_AbyssOfDemonsCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_AbyssOfDemonsCXML.dat", this);
    }
}
}
