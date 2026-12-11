<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
window.APP_CONFIG = window.APP_CONFIG || {};
window.APP_CONFIG.pomodoroUrl = <?= json_encode(\App\Helpers\Url::to('/pomodoro'), JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) ?>;
<?php
$pwaWarmRoutes = [];
if (!empty($_SESSION['user_id'])) {
    $pwaWarmRoutes = array_map(
        static fn (string $path): string => \App\Helpers\Url::to($path),
        ['/', '/pomodoro', '/arquivos', '/disciplinas', '/notas', '/planner', '/calendario', '/biblioteca', '/estatisticas', '/notificacoes', '/configuracoes', '/favoritos']
    );
}
?>
window.APP_CONFIG.pwa = {
    swUrl: <?= json_encode(\App\Helpers\Url::to('/sw.js'), JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) ?>,
    scope: <?= json_encode(\App\Helpers\Url::to('/'), JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) ?>,
    iconUrl: <?= json_encode(\App\Helpers\Url::to('/icons/icon-192.png'), JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) ?>,
    warmRoutes: <?= json_encode($pwaWarmRoutes, JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT) ?>
};
</script>
<script src="<?= \App\Helpers\Url::asset('assets/js/app.js') ?>"></script>
<script src="<?= \App\Helpers\Url::asset('assets/js/global-search.js') ?>"></script>
<script src="<?= \App\Helpers\Url::asset('assets/js/book-covers.js') ?>" defer></script>
<script src="<?= \App\Helpers\Url::asset('assets/js/pomodoro-timer.js') ?>"></script>
<script src="<?= \App\Helpers\Url::asset('assets/js/pwa.js') ?>" defer></script>
</body>
</html>
