package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_PlayersZombiesCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_PlayersZombiesCXML extends ByteArrayAsset {
    public function EmbeddedData_PlayersZombiesCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_PlayersZombiesCXML.dat", this);
    }
}
}
