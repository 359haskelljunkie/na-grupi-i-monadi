// Тъмна тема като в оригиналния Learn You a Haskell
(function() {
    'use strict';
    var KEY = 'lyah-bg-theme';
    function saved() { try { return localStorage.getItem(KEY); } catch (e) { return null; } }
    if (saved() === 'dark') { document.body.classList.add('dark-mode'); }
    function updateButtonIcon(button) {
        if (document.body.classList.contains('dark-mode')) {
            button.textContent = '\u2600\uFE0F Светла';
            button.setAttribute('title', 'Превключи към светла тема');
            button.setAttribute('aria-label', 'Превключи към светла тема');
        } else {
            button.textContent = '\uD83C\uDF19 Тъмна';
            button.setAttribute('title', 'Превключи към тъмна тема');
            button.setAttribute('aria-label', 'Превключи към тъмна тема');
        }
    }
    function createToggleButton() {
        var toggleButton = document.querySelector('.dark-mode-toggle');
        if (!toggleButton) {
            toggleButton = document.createElement('button');
            toggleButton.className = 'dark-mode-toggle';
            document.body.appendChild(toggleButton);
        }
        updateButtonIcon(toggleButton);
        toggleButton.addEventListener('click', function() {
            document.body.classList.toggle('dark-mode');
            try {
                localStorage.setItem(KEY,
                    document.body.classList.contains('dark-mode') ? 'dark' : 'light');
            } catch (e) {}
            updateButtonIcon(toggleButton);
        });
    }
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', createToggleButton);
    } else {
        createToggleButton();
    }
})();
