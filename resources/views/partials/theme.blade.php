<script>
    (() => {
        const storageKey = 'baout-theme';
        const root = document.documentElement;

        const applyTheme = (theme) => {
            const dark = theme === 'dark';
            root.dataset.theme = dark ? 'dark' : 'light';
            document.querySelectorAll('[data-theme-toggle]').forEach((button) => {
                const label = dark ? 'Chuyển sang giao diện sáng' : 'Chuyển sang giao diện tối';
                button.setAttribute('aria-label', label);
                button.setAttribute('title', label);
                button.setAttribute('aria-pressed', String(dark));
            });
        };

        // Restore before styles load to avoid flashing the light theme.
        let initialTheme = 'light';
        try {
            initialTheme = localStorage.getItem(storageKey) === 'dark' ? 'dark' : 'light';
        } catch {
            // Switching still works when browser storage is unavailable.
        }
        applyTheme(initialTheme);

        document.addEventListener('DOMContentLoaded', () => {
            applyTheme(root.dataset.theme);
            document.querySelectorAll('[data-theme-toggle]').forEach((button) => {
                button.addEventListener('click', () => {
                    const theme = root.dataset.theme === 'dark' ? 'light' : 'dark';
                    applyTheme(theme);
                    try {
                        localStorage.setItem(storageKey, theme);
                    } catch {
                        // Keep the current page usable without persistent storage.
                    }
                });
            });
        });

        window.addEventListener('storage', (event) => {
            if (event.key === storageKey || event.key === null) {
                applyTheme(event.newValue === 'dark' ? 'dark' : 'light');
            }
        });
    })();
</script>
