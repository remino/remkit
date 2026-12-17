// @title Allow Context Menu
(function allowContextMenu() {
	'use strict'

	document.addEventListener('contextmenu', event => {
		event.stopImmediatePropagation()
	}, true)
}())
