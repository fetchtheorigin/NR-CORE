package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_LairOfShaitanCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_LairOfShaitanCXML extends ByteArrayAsset {
    public function EmbeddedData_LairOfShaitanCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_LairOfShaitanCXML.dat", this);
    }
}
}
