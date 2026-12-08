package rotmg.text {
import com.company.ui.BaseSimpleText;

import rotmg.application.api.ApplicationSetup;
import rotmg.language.DebugTextAndMapProvider;
import rotmg.text.controller.TextFieldDisplayMediator;
import rotmg.text.model.FontModel;
import rotmg.text.model.TextAndMapProvider;
import rotmg.text.view.BaseSimpleTextMediator;
import rotmg.text.view.BitmapTextFactory;
import rotmg.text.view.TextFieldDisplay;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.framework.api.IConfig;

public class TextConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var applicationSetup:ApplicationSetup;


    public function configure():void {
        this.injector.map(FontModel).asSingleton();
        this.mapTextFieldProvider();
        this.mediatorMap.map(TextFieldDisplay).toMediator(TextFieldDisplayMediator);
        this.mediatorMap.map(BaseSimpleText).toMediator(BaseSimpleTextMediator);
        this.injector.map(BitmapTextFactory);
    }

    private function mapTextFieldProvider():void {
        this.injector.map(TextAndMapProvider).toType(DebugTextAndMapProvider);
    }


}
}
