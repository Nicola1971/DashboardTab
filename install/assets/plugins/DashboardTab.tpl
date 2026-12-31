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
// Run the main code
include(MODX_BASE_PATH . 'assets/plugins/dashboardtab/dashboardtab.php');
