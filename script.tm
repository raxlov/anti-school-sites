// ==UserScript==
// @name         Fuck School
// @namespace    http://tampermonkey.net/
// @version      1
// @description  hate numo then try this
// @author       raxlov

// @match        https://*.numo.nl/*
// @match        https://*.malmberg.nl/*
// @match        https://som.today/*
// @match        https://*.somtoday.nl/*

// @match        https://*.cloud.microsoft/*
// @match        https://word.cloud.microsoft/*
// @match        https://excel.cloud.microsoft/*

// @match        file:///*

// @icon         data:image/gif;base64,R0lGODlhAQABAAAAACH5BAEKAAEALAAAAAABAAEAAAICTAEAOw==
// @grant        none
// @run-at       document-start
// ==/UserScript==

(function() {
    'use strict';

    // The custom HTML you provided
    // use the actual blockedHTML to get them fr
    const blockedHTML = `
<html lang="en"><head><title>Blocked by administrator</title><meta name="viewport" content="width=device-width, initial-scale=1"><style>body{background:#eee;width:60vw;margin:15vh auto;font-family:system-ui,sans-serif}h1{font-size:1.5em}div{opacity:0.8}a:link,a:visited{color:#348}</style></head><body><div><h1>This site has been blocked by your administrator</h1><p>Contact your administrator for more information.</p></div>
</body></html>`;

    // Replace the document content
    document.documentElement.innerHTML = blockedHTML;

    // Optional: Stop further execution of scripts on the original page
    window.stop();
})();
