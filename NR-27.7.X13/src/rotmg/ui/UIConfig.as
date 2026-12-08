package rotmg.ui {
import com.company.assembleegameclient.account.ui.ChooseNameFrame;
import com.company.assembleegameclient.account.ui.ChooseNameFrameMediator;
import com.company.assembleegameclient.account.ui.CreateGuildFrame;
import com.company.assembleegameclient.account.ui.NewChooseNameFrame;
import com.company.assembleegameclient.account.ui.NewChooseNameFrameMediator;
import com.company.assembleegameclient.account.ui.components.CreateGuildFrameMediator;
import com.company.assembleegameclient.map.partyoverlay.GameObjectArrow;
import com.company.assembleegameclient.mapeditor.MapEditor;
import com.company.assembleegameclient.objects.ImageFactory;
import com.company.assembleegameclient.screens.AccountScreen;
import com.company.assembleegameclient.screens.CharacterSelectionAndNewsScreen;
import com.company.assembleegameclient.screens.CreditsScreen;
import com.company.assembleegameclient.screens.GraveyardLine;
import com.company.assembleegameclient.screens.LoadingScreen;
import com.company.assembleegameclient.screens.NewCharacterScreen;
import com.company.assembleegameclient.screens.ServersScreen;
import com.company.assembleegameclient.screens.charrects.CharacterRectList;
import com.company.assembleegameclient.screens.charrects.CurrentCharacterRect;
import com.company.assembleegameclient.ui.dialogs.ErrorDialog;
import com.company.assembleegameclient.ui.icons.IconButtonFactory;
import com.company.assembleegameclient.ui.language.LanguageOptionOverlay;
import com.company.assembleegameclient.ui.language.LanguageOptionOverlayMediator;
import com.company.assembleegameclient.ui.menu.PlayerGroupMenu;
import com.company.assembleegameclient.ui.panels.ArenaPortalPanel;
import com.company.assembleegameclient.ui.panels.GuildRegisterPanel;
import com.company.assembleegameclient.ui.panels.InteractPanel;
import com.company.assembleegameclient.ui.panels.itemgrids.ItemGrid;
import com.company.assembleegameclient.ui.panels.mediators.ArenaPortalPanelMediator;
import com.company.assembleegameclient.ui.panels.mediators.GuildRegisterPanelMediator;
import com.company.assembleegameclient.ui.panels.mediators.InteractPanelMediator;
import com.company.assembleegameclient.ui.panels.mediators.ItemGridMediator;

import rotmg.account.core.services.GetCharListTask;
import rotmg.account.core.services.LoadAccountTask;
import rotmg.account.core.view.AccountInfoMediator;
import rotmg.account.core.view.AccountInfoView;
import rotmg.account.core.view.RegisterPromptDialog;
import rotmg.account.core.view.RegisterPromptDialogMediator;
import rotmg.application.api.ApplicationSetup;
import rotmg.dailyLogin.tasks.FetchPlayerCalendarTask;
import rotmg.death.view.ResurrectionView;
import rotmg.death.view.ResurrectionViewMediator;
import rotmg.game.model.PotionInventoryModel;
import rotmg.game.view.NameChangerPanel;
import rotmg.game.view.NameChangerPanelMediator;
import rotmg.game.view.TextPanel;
import rotmg.game.view.TextPanelMediator;
import rotmg.game.view.components.StatsTabHotKeyInputSignal;
import rotmg.game.view.components.StatsUndockedSignal;
import rotmg.news.services.GetInGameNewsTask;
import rotmg.startup.control.StartupSequence;
import rotmg.ui.commands.ChooseNameCommand;
import rotmg.ui.commands.EnterGameCommand;
import rotmg.ui.commands.HUDInitCommand;
import rotmg.ui.commands.RefreshScreenAfterLoginCommand;
import rotmg.ui.commands.ShowHideKeyUICommand;
import rotmg.ui.commands.ShowLoadingUICommand;
import rotmg.ui.commands.ShowTitleUICommand;
import rotmg.ui.controller.GameObjectArrowMediator;
import rotmg.ui.controller.UnFocusAbleMediator;
import rotmg.ui.model.HUDModel;
import rotmg.ui.noservers.NoServersDialogFactory;
import rotmg.ui.noservers.ProductionNoServersDialogFactory;
import rotmg.ui.noservers.TestingNoServersDialogFactory;
import rotmg.ui.signals.ChooseNameSignal;
import rotmg.ui.signals.EnterGameSignal;
import rotmg.ui.signals.HUDModelInitialized;
import rotmg.ui.signals.HUDSetupStarted;
import rotmg.ui.signals.HideKeySignal;
import rotmg.ui.signals.NameChangedSignal;
import rotmg.ui.signals.RefreshScreenAfterLoginSignal;
import rotmg.ui.signals.ShowHideKeyUISignal;
import rotmg.ui.signals.ShowKeySignal;
import rotmg.ui.signals.ShowLoadingUISignal;
import rotmg.ui.signals.ShowTitleUISignal;
import rotmg.ui.signals.UpdateBackpackTabSignal;
import rotmg.ui.signals.UpdateHUDSignal;
import rotmg.ui.signals.UpdatePotionInventorySignal;
import rotmg.ui.view.AccountScreenMediator;
import rotmg.ui.view.AgeVerificationDialog;
import rotmg.ui.view.AgeVerificationMediator;
import rotmg.ui.view.CharacterDetailsMediator;
import rotmg.ui.view.CharacterDetailsView;
import rotmg.ui.view.CharacterRectListMediator;
import rotmg.ui.view.CharacterSlotNeedGoldDialog;
import rotmg.ui.view.CharacterSlotNeedGoldMediator;
import rotmg.ui.view.CharacterSlotRegisterDialog;
import rotmg.ui.view.CharacterSlotRegisterMediator;
import rotmg.ui.view.ChooseNameRegisterDialog;
import rotmg.ui.view.ChooseNameRegisterMediator;
import rotmg.ui.view.CreditsMediator;
import rotmg.ui.view.CurrentCharacterMediator;
import rotmg.ui.view.CurrentCharacterRectMediator;
import rotmg.ui.view.ErrorDialogMediator;
import rotmg.ui.view.HUDMediator;
import rotmg.ui.view.HUDView;
import rotmg.ui.view.KeysMediator;
import rotmg.ui.view.KeysView;
import rotmg.ui.view.LoadingMediator;
import rotmg.ui.view.MapEditorMediator;
import rotmg.ui.view.NewCharacterMediator;
import rotmg.ui.view.NewsLineMediator;
import rotmg.ui.view.NotEnoughGoldDialog;
import rotmg.ui.view.NotEnoughGoldMediator;
import rotmg.ui.view.ServersMediator;
import rotmg.ui.view.StatMetersMediator;
import rotmg.ui.view.StatMetersView;
import rotmg.ui.view.StatsDockedSignal;
import rotmg.ui.view.TitleMediator;
import rotmg.ui.view.TitleView;
import rotmg.ui.view.UnFocusAble;
import rotmg.ui.view.components.PotionSlotMediator;
import rotmg.ui.view.components.PotionSlotView;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class UIConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var commandMap:ISignalCommandMap;
    [Inject]
    public var setup:ApplicationSetup;
    [Inject]
    public var startup:StartupSequence;


    public function configure():void {
        this.injector.map(NameChangedSignal).asSingleton();
        this.injector.map(PotionInventoryModel).asSingleton();
        this.injector.map(UpdatePotionInventorySignal).asSingleton();
        this.injector.map(UpdateBackpackTabSignal).asSingleton();
        this.injector.map(StatsUndockedSignal).asSingleton();
        this.injector.map(StatsDockedSignal).asSingleton();
        this.injector.map(StatsTabHotKeyInputSignal).asSingleton();
        this.injector.map(IconButtonFactory).asSingleton();
        this.injector.map(ImageFactory).asSingleton();
        this.commandMap.map(ShowLoadingUISignal).toCommand(ShowLoadingUICommand);
        this.commandMap.map(ShowTitleUISignal).toCommand(ShowTitleUICommand);
        this.commandMap.map(ChooseNameSignal).toCommand(ChooseNameCommand);
        this.commandMap.map(EnterGameSignal).toCommand(EnterGameCommand);
        this.mediatorMap.map(LoadingScreen).toMediator(LoadingMediator);
        this.mediatorMap.map(ServersScreen).toMediator(ServersMediator);
        this.mediatorMap.map(CreditsScreen).toMediator(CreditsMediator);
        this.mediatorMap.map(CharacterSelectionAndNewsScreen).toMediator(CurrentCharacterMediator);
        this.mediatorMap.map(AccountInfoView).toMediator(AccountInfoMediator);
        this.mediatorMap.map(AccountScreen).toMediator(AccountScreenMediator);
        this.mediatorMap.map(TitleView).toMediator(TitleMediator);
        this.mediatorMap.map(NewCharacterScreen).toMediator(NewCharacterMediator);
        this.mediatorMap.map(MapEditor).toMediator(MapEditorMediator);
        this.mediatorMap.map(CurrentCharacterRect).toMediator(CurrentCharacterRectMediator);
        this.mediatorMap.map(CharacterRectList).toMediator(CharacterRectListMediator);
        this.mediatorMap.map(ErrorDialog).toMediator(ErrorDialogMediator);
        this.mediatorMap.map(GraveyardLine).toMediator(NewsLineMediator);
        this.mediatorMap.map(NotEnoughGoldDialog).toMediator(NotEnoughGoldMediator);
        this.mediatorMap.map(InteractPanel).toMediator(InteractPanelMediator);
        this.mediatorMap.map(TextPanel).toMediator(TextPanelMediator);
        this.mediatorMap.map(ItemGrid).toMediator(ItemGridMediator);
        this.mediatorMap.map(ChooseNameRegisterDialog).toMediator(ChooseNameRegisterMediator);
        this.mediatorMap.map(CharacterSlotRegisterDialog).toMediator(CharacterSlotRegisterMediator);
        this.mediatorMap.map(RegisterPromptDialog).toMediator(RegisterPromptDialogMediator);
        this.mediatorMap.map(CharacterSlotNeedGoldDialog).toMediator(CharacterSlotNeedGoldMediator);
        this.mediatorMap.map(NameChangerPanel).toMediator(NameChangerPanelMediator);
        this.mediatorMap.map(GuildRegisterPanel).toMediator(GuildRegisterPanelMediator);
        this.mediatorMap.map(ChooseNameFrame).toMediator(ChooseNameFrameMediator);
        this.mediatorMap.map(CreateGuildFrame).toMediator(CreateGuildFrameMediator);
        this.mediatorMap.map(NewChooseNameFrame).toMediator(NewChooseNameFrameMediator);
        this.mediatorMap.map(PlayerGroupMenu).toMediator(PlayerGroupMenuMediator);
        this.mediatorMap.map(AgeVerificationDialog).toMediator(AgeVerificationMediator);
        this.mediatorMap.map(LanguageOptionOverlay).toMediator(LanguageOptionOverlayMediator);
        this.mediatorMap.map(ArenaPortalPanel).toMediator(ArenaPortalPanelMediator);
        this.mediatorMap.map(StatMetersView).toMediator(StatMetersMediator);
        this.mediatorMap.map(HUDView).toMediator(HUDMediator);
        this.mediatorMap.map(PotionSlotView).toMediator(PotionSlotMediator);
        this.mediatorMap.map(ResurrectionView).toMediator(ResurrectionViewMediator);
        this.mediatorMap.map(GameObjectArrow).toMediator(GameObjectArrowMediator);
        this.mediatorMap.map(UnFocusAble).toMediator(UnFocusAbleMediator);
        this.setupKeyUI();
        this.mapNoServersDialogFactory();
        this.setupCharacterWindow();
        this.startup.addSignal(ShowLoadingUISignal, -1);
        this.startup.addTask(LoadAccountTask);
        this.startup.addTask(GetCharListTask);
        this.startup.addTask(FetchPlayerCalendarTask);
        this.startup.addTask(GetInGameNewsTask);
        this.startup.addSignal(ShowTitleUISignal, StartupSequence.LAST);
    }

    private function setupKeyUI():void {
        this.injector.map(ShowKeySignal).toValue(new ShowKeySignal());
        this.injector.map(HideKeySignal).toValue(new HideKeySignal());
        this.commandMap.map(ShowHideKeyUISignal).toCommand(ShowHideKeyUICommand);
        this.commandMap.map(RefreshScreenAfterLoginSignal).toCommand(RefreshScreenAfterLoginCommand);
        this.mediatorMap.map(KeysView).toMediator(KeysMediator);
    }

    private function mapNoServersDialogFactory():void {
        if (this.setup.useProductionDialogs()) {
            this.injector.map(NoServersDialogFactory).toSingleton(ProductionNoServersDialogFactory);
        }
        else {
            this.injector.map(NoServersDialogFactory).toSingleton(TestingNoServersDialogFactory);
        }
    }

    private function setupCharacterWindow():void {
        this.injector.map(HUDModel).asSingleton();
        this.injector.map(UpdateHUDSignal).asSingleton();
        this.injector.map(HUDModelInitialized).asSingleton();
        this.commandMap.map(HUDSetupStarted).toCommand(HUDInitCommand);
        this.mediatorMap.map(CharacterDetailsView).toMediator(CharacterDetailsMediator);
    }


}
}
