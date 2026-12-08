package rotmg.ui.commands {
import com.company.assembleegameclient.screens.CharacterSelectionAndNewsScreen;

import rotmg.account.core.Account;
import rotmg.core.model.PlayerModel;
import rotmg.core.signals.SetScreenWithValidDataSignal;
import rotmg.dialogs.control.OpenDialogSignal;
import rotmg.game.model.GameInitData;
import rotmg.game.signals.PlayGameSignal;
import rotmg.servers.api.ServerModel;
import rotmg.ui.noservers.NoServersDialogFactory;
import rotmg.ui.view.AgeVerificationDialog;

public class EnterGameCommand {

    private const DEFAULT_CHARACTER:int = 782;

    [Inject]
    public var account:Account;
    [Inject]
    public var model:PlayerModel;
    [Inject]
    public var setScreenWithValidData:SetScreenWithValidDataSignal;
    [Inject]
    public var playGame:PlayGameSignal;
    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var servers:ServerModel;
    [Inject]
    public var noServersDialogFactory:NoServersDialogFactory;


    public function execute():void {
        if (!this.servers.isServerAvailable()) {
            this.showNoServersDialog();
        }
        else {
            //if (!this.account.isRegistered()) {
            //    this.launchGame();
            //}
            //else {
                if (!this.model.getIsAgeVerified()) {
                    this.showAgeVerificationDialog();
                }
                else {
                    this.showCurrentCharacterScreen();
                }
            //}
        }
    }

    private function showCurrentCharacterScreen():void {
        this.setScreenWithValidData.dispatch(new CharacterSelectionAndNewsScreen());
    }

    private function launchGame():void {
        this.playGame.dispatch(this.makeGameInitData());
    }

    private function makeGameInitData():GameInitData {
        var _local1:GameInitData = new GameInitData();
        _local1.createCharacter = true;
        _local1.charId = this.model.getNextCharId();
        _local1.keyTime = -1;
        _local1.isNewGame = true;
        return (_local1);
    }

    private function showAgeVerificationDialog():void {
        this.openDialog.dispatch(new AgeVerificationDialog());
    }

    private function showNoServersDialog():void {
        this.openDialog.dispatch(this.noServersDialogFactory.makeDialog());
    }


}
}
