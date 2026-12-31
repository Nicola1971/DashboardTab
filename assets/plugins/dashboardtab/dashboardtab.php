<?php
/**
 * DashboardTab plugin
 * Show or hide the Dashboard tab (home icon) in the global tabs of the manager
 * version    1.0.0
 * Events: OnManagerTopPrerender
 * Compatible with Evolution CMS 1.4.x, 3.x, 3.5.x - PHP 7.4 / 8.x
 */

if (!defined('MODX_BASE_PATH')) {
    die('What are you doing? Get out of here!');
}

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
