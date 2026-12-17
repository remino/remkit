// @title Allow Text Selection
(function allowTextSelection() {
	'use strict'

	const style = document.createElement('style')
	style.textContent = '* { -webkit-user-select: text !important; user-select: text !important; }'
	document.documentElement.append(style)

	document.addEventListener('selectstart', event => {
		event.stopImmediatePropagation()
	}, true)
}())
