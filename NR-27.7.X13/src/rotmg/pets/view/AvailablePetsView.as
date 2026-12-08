package rotmg.pets.view {
import flash.display.Sprite;

import rotmg.pets.data.PetVO;
import rotmg.pets.util.PetsConstants;
import rotmg.pets.util.PetsViewAssetFactory;
import rotmg.pets.view.components.DialogCloseButton;
import rotmg.pets.view.components.PetsButtonBar;
import rotmg.pets.view.components.PopupWindowBackground;
import rotmg.text.view.TextFieldDisplayConcrete;
import rotmg.text.view.stringBuilder.LineBuilder;
import rotmg.ui.view.SignalWaiter;

import org.osflash.signals.Signal;

public class AvailablePetsView extends Sprite {

    private const background:PopupWindowBackground = PetsViewAssetFactory.returnWindowBackground(PetsConstants.WINDOW_BACKGROUND_WIDTH, PetsConstants.WINDOW_BACKGROUND_HEIGHT);
    private const titleTextfield:TextFieldDisplayConcrete = PetsViewAssetFactory.returnTextfield(0xFFFFFF, 18, true);
    private const buttonBar:PetsButtonBar = PetsViewAssetFactory.returnButtonBar();
    private const closeButton:DialogCloseButton = PetsViewAssetFactory.returnCloseButton(PetsConstants.WINDOW_BACKGROUND_WIDTH);

    public var petSelected:Signal;

    public function AvailablePetsView() {
        this.petSelected = new Signal(PetVO);
        super();
    }

    public function init():void {
        this.waitForTextChanged();
        this.addChildren();
        this.titleTextfield.setStringBuilder(new LineBuilder().setParams("Available Pets"));
        this.buttonBar.buttonOne.setText("Select");
        this.positionThis();
    }

    private function addChildren():void {
        addChild(this.background);
        addChild(this.titleTextfield);
        addChild(this.buttonBar);
        addChild(this.closeButton);
    }

    private function positionThis():void {
        this.x = ((stage.width - this.width) / 2);
        this.y = ((stage.height - this.height) / 2);
    }

    private function waitForTextChanged():void {
        var _local1:SignalWaiter = new SignalWaiter();
        _local1.push(this.titleTextfield.textChanged);
        _local1.complete.addOnce(this.positionTextField);
    }

    private function positionTextField():void {
        this.titleTextfield.x = ((PetsConstants.WINDOW_BACKGROUND_WIDTH - this.titleTextfield.width) / 2);
    }


}
}
