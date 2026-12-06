package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_ContainersCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_ContainersCXML extends ByteArrayAsset {
    public function EmbeddedData_ContainersCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_ContainersCXML.dat", this);
    }
}
}
