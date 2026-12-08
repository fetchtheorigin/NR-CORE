package rotmg.tooltips {
import rotmg.core.signals.HideTooltipsSignal;
import rotmg.core.signals.ShowTooltipSignal;

public interface TooltipAble {

    function setShowToolTipSignal(_arg1:ShowTooltipSignal):void;

    function getShowToolTip():ShowTooltipSignal;

    function setHideToolTipsSignal(_arg1:HideTooltipsSignal):void;

    function getHideToolTips():HideTooltipsSignal;

}
}
