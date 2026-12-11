<?php
declare(strict_types=1);

namespace App\Services;

use App\Helpers\Database;
use PDO;

final class SearchService extends Service
{
    private PDO $db;

    public function __construct(private readonly array $config)
    {
        $this->db = Database::connect($config['database']);
    }

    /**
     * Pesquisa global por nome, disciplina, categoria (pastas/categorias) e etiquetas.
     *
     * @return array{
     *     files: list<array>,
     *     folders: list<array>,
     *     disciplines: list<array>,
     *     notes: list<array>,
     *     tasks: list<array>,
     *     tags: list<array>,
     *     categories: list<array>
     * }
     */
    public function search(string $userId, string $query): array
    {
        $query = trim($query);
        $empty = [
            'files' => [],
            'folders' => [],
            'disciplines' => [],
            'notes' => [],
            'tasks' => [],
            'tags' => [],
            'categories' => [],
        ];

        if ($query === '') {
            return $empty;
        }

        // Escapa curingas do LIKE para que o termo digitado seja tratado como
        // texto literal (ex.: "50%" nao vira uma busca por qualquer coisa).
        $escaped = str_replace(['\\', '%', '_'], ['\\\\', '\\%', '\\_'], $query);
        $term = '%' . $escaped . '%';

        $files = $this->db->prepare(
            "SELECT a.id, a.nome_original, a.extensao, a.criado_em, a.pasta_id,
                    d.nome AS disciplina_nome, d.cor AS disciplina_cor,
                    p.nome AS pasta_nome,
                    (SELECT GROUP_CONCAT(t.nome ORDER BY t.nome SEPARATOR ', ')
                       FROM tags_arquivo ta
                       JOIN tags t ON t.id = ta.tag_id
                      WHERE ta.arquivo_id = a.id) AS etiquetas
             FROM arquivos a
             LEFT JOIN disciplinas d ON d.id = a.disciplina_id
             LEFT JOIN pastas p ON p.id = a.pasta_id
             WHERE a.usuario_id = :usuario AND a.excluido = 0
               AND (
                    a.nome_original LIKE :nome
                    OR a.extensao LIKE :extensao
                    OR d.nome LIKE :disciplina
                    OR p.nome LIKE :pasta
                    OR EXISTS (
                        SELECT 1
                        FROM tags_arquivo ta2
                        JOIN tags t2 ON t2.id = ta2.tag_id
                        WHERE ta2.arquivo_id = a.id AND t2.nome LIKE :etiqueta
                    )
               )
             ORDER BY a.criado_em DESC
             LIMIT 30"
        );
        $files->execute([
            'usuario' => $userId,
            'nome' => $term,
            'extensao' => $term,
            'disciplina' => $term,
            'pasta' => $term,
            'etiqueta' => $term,
        ]);
        $files = $files->fetchAll(PDO::FETCH_ASSOC);

        $folders = $this->db->prepare(
            "SELECT p.id, p.nome, p.disciplina_id,
                    d.nome AS disciplina_nome, d.cor AS disciplina_cor
             FROM pastas p
             LEFT JOIN disciplinas d ON d.id = p.disciplina_id
             LEFT JOIN permissoes_pasta pp ON pp.pasta_id = p.id AND pp.usuario_id = :permissao
             WHERE (d.usuario_id = :dono OR pp.usuario_id = :membro)
               AND (p.nome LIKE :nome OR d.nome LIKE :disciplina)
             GROUP BY p.id, p.nome, p.disciplina_id, d.nome, d.cor
             ORDER BY p.nome ASC
             LIMIT 20"
        );
        $folders->execute([
            'permissao' => $userId,
            'dono' => $userId,
            'membro' => $userId,
            'nome' => $term,
            'disciplina' => $term,
        ]);
        $folders = $folders->fetchAll(PDO::FETCH_ASSOC);

        $disciplines = $this->db->prepare(
            "SELECT id, nome, cor
             FROM disciplinas
             WHERE usuario_id = :usuario AND nome LIKE :nome
             ORDER BY nome ASC
             LIMIT 20"
        );
        $disciplines->execute(['usuario' => $userId, 'nome' => $term]);
        $disciplines = $disciplines->fetchAll(PDO::FETCH_ASSOC);

        $notes = $this->db->prepare(
            "SELECT n.id, n.titulo, n.atualizado_em, d.nome AS disciplina_nome
             FROM notas n
             LEFT JOIN disciplinas d ON d.id = n.disciplina_id
             WHERE n.usuario_id = :usuario
               AND (
                    n.titulo LIKE :titulo
                    OR n.conteudo LIKE :conteudo
                    OR d.nome LIKE :disciplina
                    OR EXISTS (
                        SELECT 1 FROM blocos_nota b
                        WHERE b.nota_id = n.id AND b.conteudo LIKE :bloco
                    )
               )
             ORDER BY n.atualizado_em DESC
             LIMIT 30"
        );
        $notes->execute([
            'usuario' => $userId,
            'titulo' => $term,
            'conteudo' => $term,
            'disciplina' => $term,
            'bloco' => $term,
        ]);
        $notes = $notes->fetchAll(PDO::FETCH_ASSOC);

        $tasks = $this->db->prepare(
            "SELECT t.id, t.titulo, t.status, t.prioridade, t.data_vencimento,
                    d.nome AS disciplina_nome
             FROM tarefas t
             LEFT JOIN disciplinas d ON d.id = t.disciplina_id
             WHERE t.usuario_id = :usuario
               AND (t.titulo LIKE :titulo OR t.descricao LIKE :descricao OR d.nome LIKE :disciplina)
             ORDER BY t.criado_em DESC
             LIMIT 30"
        );
        $tasks->execute([
            'usuario' => $userId,
            'titulo' => $term,
            'descricao' => $term,
            'disciplina' => $term,
        ]);
        $tasks = $tasks->fetchAll(PDO::FETCH_ASSOC);

        $tags = $this->db->prepare(
            "SELECT id, nome, cor
             FROM tags
             WHERE usuario_id = :usuario AND nome LIKE :nome
             ORDER BY nome ASC
             LIMIT 20"
        );
        $tags->execute(['usuario' => $userId, 'nome' => $term]);
        $tags = $tags->fetchAll(PDO::FETCH_ASSOC);

        $categories = $this->db->prepare(
            "SELECT id, nome, cor
             FROM categorias
             WHERE usuario_id = :usuario AND nome LIKE :nome
             ORDER BY nome ASC
             LIMIT 20"
        );
        $categories->execute(['usuario' => $userId, 'nome' => $term]);
        $categories = $categories->fetchAll(PDO::FETCH_ASSOC);

        return [
            'files' => $files,
            'folders' => $folders,
            'disciplines' => $disciplines,
            'notes' => $notes,
            'tasks' => $tasks,
            'tags' => $tags,
            'categories' => $categories,
        ];
    }
}
