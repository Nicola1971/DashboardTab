//<?php
/**
 * DashboardTab
 *
 * Show or hide the Dashboard tab (home icon) in the global tabs of the manager
 *
 * @category    plugin
 * @version     1.0.0
 * @author      Nicola Lambathakis http://www.tattoocms.it/
 * @license     http://www.gnu.org/copyleft/gpl.html GNU Public License (GPL)
 * @internal    @properties &tabMode=Dashboard tab;list;show,hide;show &emptyBar=Bar without tabs (when the Dashboard tab is hidden);list;hide,show;hide
 * @internal    @events OnManagerTopPrerender
 * @internal    @modx_category Manager and Admin
 * @internal    @installset base
 * @lastupdate  31/12/2026
 * @documentation Requirements: Evolution CMS 1.4.x, 3.x or 3.5.x with the global tabs active
 * @documentation https://github.com/Nicola1971/DashboardTab/
 * @reportissues https://github.com/Nicola1971/DashboardTab/issues
 */

if ($modx->event->name !== 'OnManagerTopPrerender') {
    return;
}
// EvoFLAT has its own option for this tab
if ($modx->getConfig('manager_theme') === 'EvoFLAT') {
    return;
}

$tabMode = isset($tabMode) ? $tabMode : 'show';
$emptyBar = isset($emptyBar) ? $emptyBar : 'hide';

if ($tabMode === 'hide') {
    // the page of the dashboard stays: it is opened from the main menu
    $css = '#main #evo-tab-home { display: none !important; }';
    if ($emptyBar !== 'show') {
        $css .= '
#main .evo-tab-row:not(:has(.tab:not(#evo-tab-home))) { display: none; }
#main .evo-tab-row:not(:has(.tab:not(#evo-tab-home))) ~ .evo-tab-page { top: 0; }';
    }
    $modx->event->output("\n<!-- DashboardTab -->\n<style>\n" . $css . "\n</style>\n");
    return;
}

// Evo 3.5 hides the tab with a style in the element, which only a script can remove
$modx->event->output('
<!-- DashboardTab -->
<script>
document.addEventListener("DOMContentLoaded", function () {
    var tab = document.getElementById("evo-tab-home");
    if (tab) { tab.style.removeProperty("display"); }
});
</script>
');
