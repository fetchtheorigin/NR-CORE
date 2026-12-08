package rotmg.pets {
import com.company.assembleegameclient.ui.dialogs.DialogCloser;
import com.company.assembleegameclient.ui.dialogs.DialogCloserMediator;

import rotmg.pets.controller.ActivatePet;
import rotmg.pets.controller.ActivatePetCommand;
import rotmg.pets.controller.AddPetsConsoleActionsCommand;
import rotmg.pets.controller.AddPetsConsoleActionsSignal;
import rotmg.pets.controller.DeactivatePet;
import rotmg.pets.controller.DeactivatePetCommand;
import rotmg.pets.controller.DeletePetCommand;
import rotmg.pets.controller.DeletePetSignal;
import rotmg.pets.controller.EvolvePetCommand;
import rotmg.pets.controller.EvolvePetSignal;
import rotmg.pets.controller.HatchPetCommand;
import rotmg.pets.controller.HatchPetSignal;
import rotmg.pets.controller.NewAbilityCommand;
import rotmg.pets.controller.NewAbilitySignal;
import rotmg.pets.controller.NotifyActivePetUpdated;
import rotmg.pets.controller.OpenCaretakerQueryDialogCommand;
import rotmg.pets.controller.OpenCaretakerQueryDialogSignal;
import rotmg.pets.controller.PetFeedResultSignal;
import rotmg.pets.controller.ReleasePetCommand;
import rotmg.pets.controller.ShowPetTooltip;
import rotmg.pets.controller.UpdateActivePet;
import rotmg.pets.controller.UpdateActivePetCommand;
import rotmg.pets.controller.UpdatePetYardCommand;
import rotmg.pets.controller.UpdatePetYardSignal;
import rotmg.pets.controller.UpgradePetCommand;
import rotmg.pets.controller.UpgradePetSignal;
import rotmg.pets.controller.reskin.ReskinPetFlowStartCommand;
import rotmg.pets.controller.reskin.ReskinPetFlowStartSignal;
import rotmg.pets.controller.reskin.ReskinPetRequestCommand;
import rotmg.pets.controller.reskin.ReskinPetRequestSignal;
import rotmg.pets.controller.reskin.UpdateSelectedPetForm;
import rotmg.pets.data.PetFormModel;
import rotmg.pets.data.PetSlotsState;
import rotmg.pets.data.PetsModel;
import rotmg.pets.util.FeedFuseCostModel;
import rotmg.pets.util.PetsViewAssetFactory;
import rotmg.pets.view.AvailablePetsMediator;
import rotmg.pets.view.AvailablePetsView;
import rotmg.pets.view.CaretakerQueryDialogMediator;
import rotmg.pets.view.ClearsPetSlotsMediator;
import rotmg.pets.view.FeedPetMediator;
import rotmg.pets.view.FeedPetView;
import rotmg.pets.view.FusePetMediator;
import rotmg.pets.view.FusePetView;
import rotmg.pets.view.PetFormMediator;
import rotmg.pets.view.PetFormView;
import rotmg.pets.view.PetSkinGroup;
import rotmg.pets.view.PetSkinGroupMediator;
import rotmg.pets.view.YardUpgraderMediator;
import rotmg.pets.view.YardUpgraderView;
import rotmg.pets.view.components.DialogCloseButton;
import rotmg.pets.view.components.DialogCloseButtonMediator;
import rotmg.pets.view.components.FusionStrength;
import rotmg.pets.view.components.FusionStrengthMediator;
import rotmg.pets.view.components.PetAbilityDisplay;
import rotmg.pets.view.components.PetAbilityDisplayMediator;
import rotmg.pets.view.components.PetFeeder;
import rotmg.pets.view.components.PetFeederMediator;
import rotmg.pets.view.components.PetFuser;
import rotmg.pets.view.components.PetFuserMediator;
import rotmg.pets.view.components.PetInteractionPanel;
import rotmg.pets.view.components.PetInteractionPanelMediator;
import rotmg.pets.view.components.PetPanelMediator;
import rotmg.pets.view.components.PetTooltip;
import rotmg.pets.view.components.PetTooltipMediator;
import rotmg.pets.view.components.PetsTabContentMediator;
import rotmg.pets.view.components.PetsTabContentView;
import rotmg.pets.view.components.YardUpgraderPanel;
import rotmg.pets.view.components.YardUpgraderPanelMediator;
import rotmg.pets.view.dialogs.CaretakerQueryDialog;
import rotmg.pets.view.dialogs.ClearsPetSlots;
import rotmg.pets.view.dialogs.EggHatchedDialog;
import rotmg.pets.view.dialogs.EggHatchedDialogMediator;
import rotmg.pets.view.dialogs.PetPicker;
import rotmg.pets.view.dialogs.PetPickerDialog;
import rotmg.pets.view.dialogs.PetPickerDialogMediator;
import rotmg.pets.view.dialogs.PetPickerMediator;
import rotmg.pets.view.petPanel.PetPanel;
import rotmg.pets.view.petPanel.ReleasePetSignal;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.commandCenter.api.ICommandCenter;
import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class PetsConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var commandMap:ISignalCommandMap;
    [Inject]
    public var commandCenter:ICommandCenter;


    public function configure():void {
        this.injector.map(ShowPetTooltip).asSingleton();
        this.injector.map(PetsModel).asSingleton();
        this.injector.map(NotifyActivePetUpdated).asSingleton();
        this.injector.map(PetsViewAssetFactory).asSingleton();
        this.injector.map(PetSlotsState).asSingleton();
        this.injector.map(PetFeedResultSignal).asSingleton();
        this.injector.map(FeedFuseCostModel).asSingleton();
        this.injector.map(PetFormModel).asSingleton();
        this.injector.map(UpdateSelectedPetForm).asSingleton();
        this.mediatorMap.map(PetSkinGroup).toMediator(PetSkinGroupMediator);
        this.mediatorMap.map(AvailablePetsView).toMediator(AvailablePetsMediator);
        this.mediatorMap.map(FeedPetView).toMediator(FeedPetMediator);
        this.mediatorMap.map(FusePetView).toMediator(FusePetMediator);
        this.mediatorMap.map(PetsTabContentView).toMediator(PetsTabContentMediator);
        this.mediatorMap.map(PetPanel).toMediator(PetPanelMediator);
        this.mediatorMap.map(PetInteractionPanel).toMediator(PetInteractionPanelMediator);
        this.mediatorMap.map(YardUpgraderPanel).toMediator(YardUpgraderPanelMediator);
        this.mediatorMap.map(PetPicker).toMediator(PetPickerMediator);
        this.mediatorMap.map(PetFeeder).toMediator(PetFeederMediator);
        this.mediatorMap.map(PetFuser).toMediator(PetFuserMediator);
        this.mediatorMap.map(DialogCloseButton).toMediator(DialogCloseButtonMediator);
        this.mediatorMap.map(PetTooltip).toMediator(PetTooltipMediator);
        this.mediatorMap.map(PetAbilityDisplay).toMediator(PetAbilityDisplayMediator);
        this.mediatorMap.map(YardUpgraderView).toMediator(YardUpgraderMediator);
        this.mediatorMap.map(CaretakerQueryDialog).toMediator(CaretakerQueryDialogMediator);
        this.mediatorMap.map(FusionStrength).toMediator(FusionStrengthMediator);
        this.mediatorMap.map(PetPickerDialog).toMediator(PetPickerDialogMediator);
        this.mediatorMap.map(EggHatchedDialog).toMediator(EggHatchedDialogMediator);
        this.mediatorMap.map(DialogCloser).toMediator(DialogCloserMediator);
        this.mediatorMap.map(ClearsPetSlots).toMediator(ClearsPetSlotsMediator);
        this.mediatorMap.map(PetFormView).toMediator(PetFormMediator);
        this.commandMap.map(ReskinPetRequestSignal).toCommand(ReskinPetRequestCommand);
        this.commandMap.map(UpdateActivePet).toCommand(UpdateActivePetCommand);
        this.commandMap.map(UpdatePetYardSignal).toCommand(UpdatePetYardCommand);
        this.commandMap.map(UpgradePetSignal).toCommand(UpgradePetCommand);
        this.commandMap.map(DeactivatePet).toCommand(DeactivatePetCommand);
        this.commandMap.map(ActivatePet).toCommand(ActivatePetCommand);
        this.commandMap.map(AddPetsConsoleActionsSignal).toCommand(AddPetsConsoleActionsCommand);
        this.commandMap.map(OpenCaretakerQueryDialogSignal).toCommand(OpenCaretakerQueryDialogCommand);
        this.commandMap.map(EvolvePetSignal).toCommand(EvolvePetCommand);
        this.commandMap.map(NewAbilitySignal).toCommand(NewAbilityCommand);
        this.commandMap.map(DeletePetSignal).toCommand(DeletePetCommand);
        this.commandMap.map(HatchPetSignal).toCommand(HatchPetCommand);
        this.commandMap.map(ReleasePetSignal).toCommand(ReleasePetCommand);
        this.commandMap.map(ReskinPetFlowStartSignal).toCommand(ReskinPetFlowStartCommand);
        this.injector.getInstance(AddPetsConsoleActionsSignal).dispatch();
    }


}
}
