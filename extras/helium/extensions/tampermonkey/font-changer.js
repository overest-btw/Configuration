// ==UserScript==
// @name         font changer
// @version      1.0
// @description  font changer
// @match        *://*/*
// @grant        GM_addStyle
// @run-at       document-start
// ==/UserScript==

(function() {
    'use strict';

    const myFont = "GoMono Nerd Font";
    GM_addStyle(`* { font-family: "${myFont}", sans-serif !important; }`);
})();
