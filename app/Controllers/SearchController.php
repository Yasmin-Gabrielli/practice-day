<?php
declare(strict_types=1);

namespace App\Controllers;

use App\Exceptions\AuthenticationException;
use App\Helpers\Csrf;
use App\Helpers\FileDisplay;
use App\Helpers\Url;
use App\Middleware\AuthenticationMiddleware;
use App\Services\SearchService;

final class SearchController extends Controller
{
    public function __construct(private readonly array $config) {}

    private function auth(): void
    {
        try {
            (new AuthenticationMiddleware($this->config))->handle();
        } catch (AuthenticationException) {
            $this->redirect('/login');
        }
    }

    public function index(): void
    {
        $this->auth();
        $query = trim((string) ($_GET['q'] ?? ''));
        $results = (new SearchService($this->config))->search((string) ($_SESSION['user_id'] ?? ''), $query);
        $this->view('busca/index', [
            'title' => 'Busca | PracticeDay',
            'csrfToken' => Csrf::token(),
            'userName' => $_SESSION['user_name'] ?? '',
            'userAvatar' => $_SESSION['user_avatar'] ?? null,
            'activePage' => 'dashboard',
            'query' => $query,
            'results' => $results,
        ]);
    }

    /**
     * Sugestões exibidas em tempo real enquanto o usuário digita na barra
     * de pesquisa global do topo.
     */
    public function suggestions(): never
    {
        header('Content-Type: application/json; charset=utf-8');
        header('Cache-Control: no-store, max-age=0');

        if (empty($_SESSION['user_id'])) {
            http_response_code(401);
            echo json_encode(['query' => '', 'total' => 0, 'moreUrl' => null, 'groups' => []], JSON_UNESCAPED_UNICODE);
            exit;
        }

        $query = trim((string) ($_GET['q'] ?? ''));
        $moreUrl = Url::to('/busca?q=' . rawurlencode($query));

        if ($query === '') {
            echo json_encode(['query' => '', 'total' => 0, 'moreUrl' => $moreUrl, 'groups' => []], JSON_UNESCAPED_UNICODE);
            exit;
        }

        $results = (new SearchService($this->config))->search((string) $_SESSION['user_id'], $query);
        $limit = 4;
        $groups = [];

        $formatMeta = static function (array $parts): ?string {
            $parts = array_values(array_filter(array_map(
                static fn ($value): string => trim((string) $value),
                $parts
            ), static fn (string $value): bool => $value !== ''));

            return $parts === [] ? null : implode(' · ', $parts);
        };

        $push = static function (string $key, string $label, array $rows, callable $mapper) use (&$groups, $limit): void {
            $items = [];
            foreach (array_slice($rows, 0, $limit) as $row) {
                $item = $mapper($row);
                if (is_array($item)) {
                    $items[] = $item;
                }
            }

            if ($items !== []) {
                $groups[] = ['key' => $key, 'label' => $label, 'items' => $items];
            }
        };

        $push('files', 'Arquivos', $results['files'], static function (array $file) use ($formatMeta): array {
            return [
                'label' => FileDisplay::name($file['nome_original'] ?? null, $file['extensao'] ?? null),
                'meta' => $formatMeta([
                    $file['disciplina_nome'] ?? '',
                    $file['pasta_nome'] ?? '',
                    $file['etiquetas'] ?? '',
                ]),
                'url' => Url::to('/arquivos/visualizar/' . rawurlencode((string) ($file['id'] ?? ''))),
                'icon' => 'file-earmark',
            ];
        });

        $push('folders', 'Pastas', $results['folders'], static function (array $folder) use ($formatMeta): array {
            return [
                'label' => (string) ($folder['nome'] ?? ''),
                'meta' => $formatMeta([$folder['disciplina_nome'] ?? '']),
                'url' => Url::to('/arquivos?pasta=' . rawurlencode((string) ($folder['id'] ?? ''))),
                'icon' => 'folder2-open',
            ];
        });

        $push('disciplines', 'Disciplinas', $results['disciplines'], static function (array $discipline): array {
            return [
                'label' => (string) ($discipline['nome'] ?? ''),
                'meta' => null,
                'url' => Url::to('/disciplinas/' . rawurlencode((string) ($discipline['id'] ?? ''))),
                'icon' => 'book',
                'color' => (string) ($discipline['cor'] ?? ''),
            ];
        });

        $push('notes', 'Notas', $results['notes'], static function (array $note) use ($formatMeta): array {
            return [
                'label' => (string) ($note['titulo'] ?? ''),
                'meta' => $formatMeta([$note['disciplina_nome'] ?? '']),
                'url' => Url::to('/notas/' . rawurlencode((string) ($note['id'] ?? '')) . '/ver'),
                'icon' => 'journal-text',
            ];
        });

        $push('tasks', 'Tarefas', $results['tasks'], static function (array $task) use ($formatMeta): array {
            return [
                'label' => (string) ($task['titulo'] ?? ''),
                'meta' => $formatMeta([$task['disciplina_nome'] ?? '', $task['status'] ?? '']),
                'url' => Url::to('/planner?tarefa=' . rawurlencode((string) ($task['id'] ?? ''))),
                'icon' => 'check2-square',
            ];
        });

        $push('tags', 'Etiquetas', $results['tags'], static function (array $tag): array {
            return [
                'label' => (string) ($tag['nome'] ?? ''),
                'meta' => null,
                'url' => Url::to('/arquivos?busca=' . rawurlencode((string) ($tag['nome'] ?? ''))),
                'icon' => 'tag',
                'color' => (string) ($tag['cor'] ?? ''),
            ];
        });

        $push('categories', 'Categorias', $results['categories'], static function (array $category): array {
            return [
                'label' => (string) ($category['nome'] ?? ''),
                'meta' => 'Categoria',
                'url' => Url::to('/busca?q=' . rawurlencode((string) ($category['nome'] ?? ''))),
                'icon' => 'collection',
                'color' => (string) ($category['cor'] ?? ''),
            ];
        });

        $total = count($results['files'])
            + count($results['folders'])
            + count($results['disciplines'])
            + count($results['notes'])
            + count($results['tasks'])
            + count($results['tags'])
            + count($results['categories']);

        echo json_encode([
            'query' => $query,
            'total' => $total,
            'moreUrl' => $moreUrl,
            'groups' => $groups,
        ], JSON_UNESCAPED_UNICODE);
        exit;
    }
}
