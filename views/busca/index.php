<?php
use App\Helpers\FileDisplay;
use App\Helpers\Lang;
use App\Helpers\Url;
require dirname(__DIR__) . '/layouts/header.php';
$q = (string) ($query ?? '');
$defaults = [
    'files' => [],
    'folders' => [],
    'disciplines' => [],
    'notes' => [],
    'tasks' => [],
    'tags' => [],
    'categories' => [],
];
$res = array_merge($defaults, is_array($results ?? null) ? $results : []);
$total = count($res['files'])
    + count($res['folders'])
    + count($res['disciplines'])
    + count($res['notes'])
    + count($res['tasks'])
    + count($res['tags'])
    + count($res['categories']);
?>
<div class="app-shell">
    <?php require dirname(__DIR__) . '/layouts/sidebar.php'; ?>
    <div class="app-content">
        <?php require dirname(__DIR__) . '/layouts/navbar.php'; ?>
        <main class="page-content">
            <section class="page-heading">
                <div>
                    <p class="eyebrow">Pesquisa geral</p>
                    <h1>Busca</h1>
                    <p>Pesquise por nome, disciplina, categoria ou etiqueta em arquivos, pastas, notas e tarefas.</p>
                </div>
            </section>

            <form class="card border-0 shadow-sm mb-4" method="get" action="<?= Url::to('/busca') ?>">
                <div class="card-body p-3">
                    <div class="input-group">
                        <span class="input-group-text bg-white"><i class="bi bi-search" aria-hidden="true"></i></span>
                        <label class="visually-hidden" for="busca-page-input"><?= htmlspecialchars(Lang::get('topbar.search_aria'), ENT_QUOTES, 'UTF-8') ?></label>
                        <input id="busca-page-input" class="form-control" type="search" name="q"
                               value="<?= htmlspecialchars($q, ENT_QUOTES, 'UTF-8') ?>"
                               placeholder="<?= htmlspecialchars(Lang::get('topbar.search_placeholder'), ENT_QUOTES, 'UTF-8') ?>"
                               autocomplete="off">
                        <button class="btn btn-primary" type="submit"><?= htmlspecialchars(Lang::get('topbar.search_submit'), ENT_QUOTES, 'UTF-8') ?></button>
                    </div>
                </div>
            </form>

            <?php if ($q === ''): ?>
                <div class="text-muted">Digite um termo para começar.</div>
            <?php elseif ($total === 0): ?>
                <div class="alert alert-info border-0 shadow-sm" role="status">
                    Nenhum resultado encontrado para &quot;<?= htmlspecialchars($q, ENT_QUOTES, 'UTF-8') ?>&quot;.
                </div>
            <?php else: ?>
                <p class="text-muted small mb-3" role="status">
                    <?= $total ?> resultado(s) para &quot;<?= htmlspecialchars($q, ENT_QUOTES, 'UTF-8') ?>&quot;.
                </p>

                <?php if ($res['files'] !== []): ?>
                    <h2 class="h5 fw-bold mt-3">Arquivos</h2>
                    <ul class="list-group list-group-flush mb-3">
                        <?php foreach ($res['files'] as $f): ?>
                            <li class="list-group-item d-flex flex-wrap justify-content-between align-items-center gap-2">
                                <a href="<?= Url::to('/arquivos/visualizar/' . rawurlencode((string) $f['id'])) ?>" class="text-decoration-none">
                                    <i class="bi bi-file-earmark me-2" aria-hidden="true"></i><?= htmlspecialchars(FileDisplay::name($f['nome_original'] ?? null, $f['extensao'] ?? null), ENT_QUOTES, 'UTF-8') ?>
                                </a>
                                <span class="d-flex flex-wrap align-items-center gap-2 small text-muted">
                                    <?php if (!empty($f['disciplina_nome'])): ?>
                                        <span class="badge badge-discipline rounded-pill" style="--tag-color: <?= htmlspecialchars((string) ($f['disciplina_cor'] ?? '#6c757d'), ENT_QUOTES, 'UTF-8') ?>">
                                            <?= htmlspecialchars((string) $f['disciplina_nome'], ENT_QUOTES, 'UTF-8') ?>
                                        </span>
                                    <?php else: ?>
                                        <span>Sem disciplina</span>
                                    <?php endif; ?>
                                    <?php if (!empty($f['pasta_nome'])): ?>
                                        <span><i class="bi bi-folder2 me-1" aria-hidden="true"></i><?= htmlspecialchars((string) $f['pasta_nome'], ENT_QUOTES, 'UTF-8') ?></span>
                                    <?php endif; ?>
                                    <?php if (!empty($f['etiquetas'])): ?>
                                        <span><i class="bi bi-tags me-1" aria-hidden="true"></i><?= htmlspecialchars((string) $f['etiquetas'], ENT_QUOTES, 'UTF-8') ?></span>
                                    <?php endif; ?>
                                </span>
                            </li>
                        <?php endforeach; ?>
                    </ul>
                <?php endif; ?>

                <?php if ($res['folders'] !== []): ?>
                    <h2 class="h5 fw-bold mt-3">Pastas</h2>
                    <ul class="list-group list-group-flush mb-3">
                        <?php foreach ($res['folders'] as $folder): ?>
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <a href="<?= Url::to('/arquivos?pasta=' . rawurlencode((string) $folder['id'])) ?>" class="text-decoration-none">
                                    <i class="bi bi-folder2-open me-2" aria-hidden="true"></i><?= htmlspecialchars((string) $folder['nome'], ENT_QUOTES, 'UTF-8') ?>
                                </a>
                                <small class="text-muted"><?= htmlspecialchars((string) ($folder['disciplina_nome'] ?? 'Sem disciplina'), ENT_QUOTES, 'UTF-8') ?></small>
                            </li>
                        <?php endforeach; ?>
                    </ul>
                <?php endif; ?>

                <?php if ($res['disciplines'] !== []): ?>
                    <h2 class="h5 fw-bold mt-3">Disciplinas</h2>
                    <ul class="list-group list-group-flush mb-3">
                        <?php foreach ($res['disciplines'] as $d): ?>
                            <li class="list-group-item">
                                <a href="<?= Url::to('/disciplinas/' . rawurlencode((string) $d['id'])) ?>" class="text-decoration-none">
                                    <span class="d-inline-block rounded-circle me-2" style="width:10px;height:10px;background:<?= htmlspecialchars((string) ($d['cor'] ?? '#6c757d'), ENT_QUOTES, 'UTF-8') ?>"></span>
                                    <?= htmlspecialchars((string) $d['nome'], ENT_QUOTES, 'UTF-8') ?>
                                </a>
                            </li>
                        <?php endforeach; ?>
                    </ul>
                <?php endif; ?>

                <?php if ($res['notes'] !== []): ?>
                    <h2 class="h5 fw-bold mt-3">Notas</h2>
                    <ul class="list-group list-group-flush mb-3">
                        <?php foreach ($res['notes'] as $n): ?>
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <a href="<?= Url::to('/notas/' . rawurlencode((string) $n['id']) . '/editar') ?>" class="text-decoration-none">
                                    <i class="bi bi-journal-text me-2" aria-hidden="true"></i><?= htmlspecialchars((string) $n['titulo'], ENT_QUOTES, 'UTF-8') ?>
                                </a>
                                <?php if (!empty($n['disciplina_nome'])): ?>
                                    <small class="text-muted"><?= htmlspecialchars((string) $n['disciplina_nome'], ENT_QUOTES, 'UTF-8') ?></small>
                                <?php endif; ?>
                            </li>
                        <?php endforeach; ?>
                    </ul>
                <?php endif; ?>

                <?php if ($res['tasks'] !== []): ?>
                    <h2 class="h5 fw-bold mt-3">Tarefas</h2>
                    <ul class="list-group list-group-flush mb-3">
                        <?php foreach ($res['tasks'] as $t): ?>
                            <li class="list-group-item d-flex flex-wrap justify-content-between align-items-center gap-2">
                                <a href="<?= Url::to('/planner') ?>?tarefa=<?= rawurlencode((string) $t['id']) ?>" class="text-decoration-none">
                                    <i class="bi bi-check2-square me-2" aria-hidden="true"></i><?= htmlspecialchars((string) $t['titulo'], ENT_QUOTES, 'UTF-8') ?>
                                </a>
                                <small class="text-muted">
                                    <?php if (!empty($t['disciplina_nome'])): ?>
                                        <?= htmlspecialchars((string) $t['disciplina_nome'], ENT_QUOTES, 'UTF-8') ?> ·
                                    <?php endif; ?>
                                    <?= htmlspecialchars((string) ($t['status'] ?? ''), ENT_QUOTES, 'UTF-8') ?>
                                </small>
                            </li>
                        <?php endforeach; ?>
                    </ul>
                <?php endif; ?>

                <?php if ($res['tags'] !== []): ?>
                    <h2 class="h5 fw-bold mt-3">Etiquetas</h2>
                    <ul class="list-group list-group-flush mb-3">
                        <?php foreach ($res['tags'] as $tag): ?>
                            <li class="list-group-item">
                                <a href="<?= Url::to('/arquivos?busca=' . rawurlencode((string) $tag['nome'])) ?>" class="text-decoration-none">
                                    <span class="d-inline-block rounded-circle me-2" style="width:10px;height:10px;background:<?= htmlspecialchars((string) ($tag['cor'] ?? '#2563eb'), ENT_QUOTES, 'UTF-8') ?>"></span>
                                    <?= htmlspecialchars((string) $tag['nome'], ENT_QUOTES, 'UTF-8') ?>
                                </a>
                            </li>
                        <?php endforeach; ?>
                    </ul>
                <?php endif; ?>

                <?php if ($res['categories'] !== []): ?>
                    <h2 class="h5 fw-bold mt-3">Categorias</h2>
                    <ul class="list-group list-group-flush mb-3">
                        <?php foreach ($res['categories'] as $category): ?>
                            <li class="list-group-item">
                                <span class="d-inline-block rounded-circle me-2" style="width:10px;height:10px;background:<?= htmlspecialchars((string) ($category['cor'] ?? '#6c757d'), ENT_QUOTES, 'UTF-8') ?>"></span>
                                <?= htmlspecialchars((string) $category['nome'], ENT_QUOTES, 'UTF-8') ?>
                            </li>
                        <?php endforeach; ?>
                    </ul>
                <?php endif; ?>
            <?php endif; ?>
        </main>
    </div>
</div>
<?php require dirname(__DIR__) . '/layouts/mobile-navigation.php'; ?>
<?php require dirname(__DIR__) . '/layouts/footer.php'; ?>
