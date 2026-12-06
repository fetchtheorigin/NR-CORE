package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_MiniDungeonHubCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_MiniDungeonHubCXML extends ByteArrayAsset {
    public function EmbeddedData_MiniDungeonHubCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_MiniDungeonHubCXML.dat", this);
    }
}
}
