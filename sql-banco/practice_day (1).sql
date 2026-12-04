-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 04/12/2026 às 19:46
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `practice_day`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `anexos_tarefa`
--

CREATE TABLE `anexos_tarefa` (
  `id` char(36) NOT NULL,
  `tarefa_id` char(36) NOT NULL,
  `arquivo_id` char(36) NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `anexos_tarefa`
--

INSERT INTO `anexos_tarefa` (`id`, `tarefa_id`, `arquivo_id`, `criado_em`) VALUES
('d28af298-da80-4c3f-b3df-4064779c0b4a', '30feae62-7f45-49ca-9337-a1ba110b24d0', '42f8c33a-cd36-4de5-a5d5-e1f899983d21', '2026-12-04 14:09:07');

-- --------------------------------------------------------

--
-- Estrutura para tabela `anotacoes_leitura`
--

CREATE TABLE `anotacoes_leitura` (
  `id` char(36) NOT NULL,
  `destaque_id` char(36) NOT NULL,
  `conteudo` text NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `arquivos`
--

CREATE TABLE `arquivos` (
  `id` char(36) NOT NULL,
  `pasta_id` char(36) DEFAULT NULL,
  `disciplina_id` char(36) DEFAULT NULL,
  `usuario_id` char(36) NOT NULL,
  `nome_arquivo` varchar(255) NOT NULL,
  `nome_original` varchar(255) NOT NULL,
  `extensao` varchar(15) DEFAULT NULL,
  `tipo_mime` varchar(120) DEFAULT NULL,
  `tamanho_bytes` bigint(20) DEFAULT NULL,
  `caminho_armazenamento` text NOT NULL,
  `favorito` tinyint(1) DEFAULT 0,
  `excluido` tinyint(1) DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `versao_sincronizacao` int(11) DEFAULT 1,
  `status_sincronizacao` enum('pendente','sincronizado','conflito') DEFAULT 'pendente',
  `origem` varchar(20) NOT NULL DEFAULT 'upload'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `arquivos`
--

INSERT INTO `arquivos` (`id`, `pasta_id`, `disciplina_id`, `usuario_id`, `nome_arquivo`, `nome_original`, `extensao`, `tipo_mime`, `tamanho_bytes`, `caminho_armazenamento`, `favorito`, `excluido`, `criado_em`, `atualizado_em`, `versao_sincronizacao`, `status_sincronizacao`, `origem`) VALUES
('093e3a7e-4a52-4a25-b5d1-32e5123151ef', NULL, 'df63fc45-2019-461e-94d9-07b26b31d300', '2da46502-537e-4968-bcda-fa31131d6292', '093e3a7e-4a52-4a25-b5d1-32e5123151ef.pdf', 'Aula01.pdf', 'pdf', 'application/pdf', 7278, 'uploads/2da46502-537e-4968-bcda-fa31131d6292/093e3a7e-4a52-4a25-b5d1-32e5123151ef.pdf', 0, 0, '2026-12-04 13:59:29', '2026-12-04 13:59:30', 1, 'pendente', 'upload'),
('1d31c60a-8b78-475c-97f3-2abb3baf39e1', NULL, 'f902e1ab-627d-41fe-a0ca-5751186fbdd3', '2da46502-537e-4968-bcda-fa31131d6292', '1d31c60a-8b78-475c-97f3-2abb3baf39e1.docx', 'Documento_Teste.docx', 'docx', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', 1506, 'uploads/2da46502-537e-4968-bcda-fa31131d6292/1d31c60a-8b78-475c-97f3-2abb3baf39e1.docx', 0, 0, '2026-12-04 13:59:25', '2026-12-04 13:59:25', 1, 'pendente', 'upload'),
('2392cd52-cf70-43e2-b05c-d8537d8eab2f', NULL, '5dd28118-f1e9-42cb-ba62-65bde76c25c1', '2da46502-537e-4968-bcda-fa31131d6292', '2470d131-e0c6-42ce-89fb-0bdfd42b4da4.jpg', 'Quadro_Aula02.jpg', 'jpg', 'image/jpeg', 53876, 'scanner/20dcd088-aa6e-468d-a62a-7f7689e9738c/2470d131-e0c6-42ce-89fb-0bdfd42b4da4.jpg', 0, 0, '2026-12-04 14:08:52', '2026-12-04 14:08:52', 1, 'pendente', 'camera'),
('239c4bf1-9187-4f2f-87ef-d8ebf4dd14f0', NULL, '34bb35eb-48f3-4154-ab63-4f92a63c546d', '030910a7-739c-496a-b827-d4488096b5ea', '239c4bf1-9187-4f2f-87ef-d8ebf4dd14f0.pdf', 'Resumo.pdf', 'pdf', 'application/pdf', 7278, 'uploads/030910a7-739c-496a-b827-d4488096b5ea/239c4bf1-9187-4f2f-87ef-d8ebf4dd14f0.pdf', 1, 0, '2026-12-04 13:57:19', '2026-12-04 13:57:22', 1, 'pendente', 'upload'),
('23df646e-3107-4334-a8a7-2a1e8c9d9ab5', NULL, NULL, 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'c34a46e9-ac54-4f89-aaca-64d7538fcae0.jpg', 'a.jpg', 'jpg', 'image/jpeg', 84643, 'scanner/734b8396-7766-4994-8bd1-33a701f1779c/c34a46e9-ac54-4f89-aaca-64d7538fcae0.jpg', 0, 0, '2026-11-27 12:01:13', '2026-11-27 12:01:13', 1, 'pendente', 'camera'),
('291e244a-42c7-4d05-921b-28ecb5968797', NULL, 'f902e1ab-627d-41fe-a0ca-5751186fbdd3', '2da46502-537e-4968-bcda-fa31131d6292', '291e244a-42c7-4d05-921b-28ecb5968797.png', 'Imagem_Teste.png', 'png', 'image/png', 39563, 'uploads/2da46502-537e-4968-bcda-fa31131d6292/291e244a-42c7-4d05-921b-28ecb5968797.png', 0, 0, '2026-12-04 13:59:25', '2026-12-04 13:59:25', 1, 'pendente', 'upload'),
('2d742732-fd80-4a23-b96c-ac0637a9f35e', NULL, '34bb35eb-48f3-4154-ab63-4f92a63c546d', '030910a7-739c-496a-b827-d4488096b5ea', '2d742732-fd80-4a23-b96c-ac0637a9f35e.docx', 'Documento_Teste.docx', 'docx', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', 1506, 'uploads/030910a7-739c-496a-b827-d4488096b5ea/2d742732-fd80-4a23-b96c-ac0637a9f35e.docx', 0, 0, '2026-12-04 13:57:19', '2026-12-04 13:57:19', 1, 'pendente', 'upload'),
('35ac2c57-7fc0-40ff-85cd-fc12aaed9473', NULL, NULL, '2da46502-537e-4968-bcda-fa31131d6292', '35ac2c57-7fc0-40ff-85cd-fc12aaed9473.pdf', 'SemDisciplina_CT007.pdf', 'pdf', 'application/pdf', 7278, 'uploads/2da46502-537e-4968-bcda-fa31131d6292/35ac2c57-7fc0-40ff-85cd-fc12aaed9473.pdf', 0, 0, '2026-12-04 13:59:18', '2026-12-04 13:59:18', 1, 'pendente', 'upload'),
('42f8c33a-cd36-4de5-a5d5-e1f899983d21', NULL, 'f902e1ab-627d-41fe-a0ca-5751186fbdd3', '2da46502-537e-4968-bcda-fa31131d6292', '42f8c33a-cd36-4de5-a5d5-e1f899983d21.pdf', 'Resumo.pdf', 'pdf', 'application/pdf', 7278, 'uploads/2da46502-537e-4968-bcda-fa31131d6292/42f8c33a-cd36-4de5-a5d5-e1f899983d21.pdf', 1, 0, '2026-12-04 13:59:25', '2026-12-04 13:59:28', 1, 'pendente', 'upload'),
('49982798-6617-4f77-8d2b-4a08c730ee3f', NULL, 'f902e1ab-627d-41fe-a0ca-5751186fbdd3', '2da46502-537e-4968-bcda-fa31131d6292', '49982798-6617-4f77-8d2b-4a08c730ee3f.epub', 'Livro_Teste.epub', 'epub', 'application/epub+zip', 11560, 'uploads/2da46502-537e-4968-bcda-fa31131d6292/49982798-6617-4f77-8d2b-4a08c730ee3f.epub', 0, 0, '2026-12-04 13:59:25', '2026-12-04 13:59:25', 1, 'pendente', 'upload'),
('4f07cb05-264c-4d91-945a-e0fb8682f5ac', NULL, '34bb35eb-48f3-4154-ab63-4f92a63c546d', '030910a7-739c-496a-b827-d4488096b5ea', '4f07cb05-264c-4d91-945a-e0fb8682f5ac.png', 'Imagem_Teste.png', 'png', 'image/png', 39563, 'uploads/030910a7-739c-496a-b827-d4488096b5ea/4f07cb05-264c-4d91-945a-e0fb8682f5ac.png', 0, 0, '2026-12-04 13:57:20', '2026-12-04 13:57:20', 1, 'pendente', 'upload'),
('5143a4ca-2412-4b42-8241-a02cd76f5bb1', 'cc51a531-91d9-404a-bda6-d8c3dc06e0ce', 'c4e9d041-074b-43cb-adae-849064ff7e14', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', '5143a4ca-2412-4b42-8241-a02cd76f5bb1.pdf', 'Projeto integrador final- Yasmin Gabrielli.pdf', 'pdf', 'application/pdf', 27640, 'uploads/d3de82d5-ac8c-4d12-b351-5fe32e770a10/5143a4ca-2412-4b42-8241-a02cd76f5bb1.pdf', 0, 0, '2026-10-21 18:23:50', '2026-10-21 18:23:50', 1, 'pendente', 'upload'),
('58c952fb-46a8-4667-a084-5bf2dc09ac66', NULL, NULL, '2da46502-537e-4968-bcda-fa31131d6292', '58c952fb-46a8-4667-a084-5bf2dc09ac66.pdf', 'Historia_Arquivo1.pdf', 'pdf', 'application/pdf', 7278, 'uploads/2da46502-537e-4968-bcda-fa31131d6292/58c952fb-46a8-4667-a084-5bf2dc09ac66.pdf', 0, 0, '2026-12-04 13:59:20', '2026-12-04 13:59:20', 1, 'pendente', 'upload'),
('67c1af72-9a2a-44bc-a347-e4b4c72fe47c', NULL, '8c716418-cd3f-457f-a5ba-8f7653f569da', '7fcd10f0-22a7-403b-98bd-aeb448064f41', '67c1af72-9a2a-44bc-a347-e4b4c72fe47c.pdf', 'Privado_B.pdf', 'pdf', 'application/pdf', 7278, 'uploads/7fcd10f0-22a7-403b-98bd-aeb448064f41/67c1af72-9a2a-44bc-a347-e4b4c72fe47c.pdf', 0, 0, '2026-12-04 14:01:13', '2026-12-04 14:01:13', 1, 'pendente', 'upload'),
('6bd6e84a-fdf6-420f-a260-e7c4d978ed69', NULL, '34bb35eb-48f3-4154-ab63-4f92a63c546d', '030910a7-739c-496a-b827-d4488096b5ea', '6bd6e84a-fdf6-420f-a260-e7c4d978ed69.txt', 'Anotacoes.txt', 'txt', 'text/plain', 59, 'uploads/030910a7-739c-496a-b827-d4488096b5ea/6bd6e84a-fdf6-420f-a260-e7c4d978ed69.txt', 0, 0, '2026-12-04 13:57:20', '2026-12-04 13:57:20', 1, 'pendente', 'upload'),
('6dfcf7e3-d6a1-4080-9088-15009a0c0298', NULL, NULL, '030910a7-739c-496a-b827-d4488096b5ea', '6dfcf7e3-d6a1-4080-9088-15009a0c0298.txt', 'Historia_Arquivo2.txt', 'txt', 'text/plain', 59, 'uploads/030910a7-739c-496a-b827-d4488096b5ea/6dfcf7e3-d6a1-4080-9088-15009a0c0298.txt', 0, 0, '2026-12-04 13:57:15', '2026-12-04 13:57:15', 1, 'pendente', 'upload'),
('8cc5587b-2e49-4d35-b223-d62e7a1c0cbc', 'c2f614c4-afbc-4142-a959-f46b05988320', 'e0468669-f80a-4635-a6fc-dcf2de924849', '837d2a76-7029-46d7-aea9-0885621d04d8', '8cc5587b-2e49-4d35-b223-d62e7a1c0cbc.jpg', 'dante.jpg', 'jpg', 'image/jpeg', 152100, 'uploads/837d2a76-7029-46d7-aea9-0885621d04d8/8cc5587b-2e49-4d35-b223-d62e7a1c0cbc.jpg', 1, 0, '2026-10-16 16:27:18', '2026-10-16 16:28:08', 1, 'pendente', 'upload'),
('8eb39b6c-ecf9-4ce7-8f38-fb46f2c9be6d', NULL, 'f902e1ab-627d-41fe-a0ca-5751186fbdd3', '2da46502-537e-4968-bcda-fa31131d6292', '8eb39b6c-ecf9-4ce7-8f38-fb46f2c9be6d.txt', 'Anotacoes.txt', 'txt', 'text/plain', 59, 'uploads/2da46502-537e-4968-bcda-fa31131d6292/8eb39b6c-ecf9-4ce7-8f38-fb46f2c9be6d.txt', 0, 0, '2026-12-04 13:59:25', '2026-12-04 13:59:25', 1, 'pendente', 'upload'),
('96fcc3f9-1586-49cf-a1a5-d5af8f27416f', NULL, NULL, '2da46502-537e-4968-bcda-fa31131d6292', '96fcc3f9-1586-49cf-a1a5-d5af8f27416f.txt', 'Historia_Arquivo2.txt', 'txt', 'text/plain', 59, 'uploads/2da46502-537e-4968-bcda-fa31131d6292/96fcc3f9-1586-49cf-a1a5-d5af8f27416f.txt', 0, 0, '2026-12-04 13:59:21', '2026-12-04 13:59:21', 1, 'pendente', 'upload'),
('a4bbb59e-2dd6-4a10-8a66-4e70cb295fba', NULL, '34bb35eb-48f3-4154-ab63-4f92a63c546d', '030910a7-739c-496a-b827-d4488096b5ea', 'a4bbb59e-2dd6-4a10-8a66-4e70cb295fba.epub', 'Livro_Teste.epub', 'epub', 'application/epub+zip', 11560, 'uploads/030910a7-739c-496a-b827-d4488096b5ea/a4bbb59e-2dd6-4a10-8a66-4e70cb295fba.epub', 0, 0, '2026-12-04 13:57:19', '2026-12-04 13:57:19', 1, 'pendente', 'upload'),
('aa79da72-c28c-4f69-9445-ec1223e2d6bd', NULL, 'c4e9d041-074b-43cb-adae-849064ff7e14', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'aa79da72-c28c-4f69-9445-ec1223e2d6bd.png', 'print-pwa-instalado.png', 'png', 'image/png', 48042, 'uploads/d3de82d5-ac8c-4d12-b351-5fe32e770a10/aa79da72-c28c-4f69-9445-ec1223e2d6bd.png', 0, 0, '2026-10-23 13:08:48', '2026-10-23 13:08:48', 1, 'pendente', 'upload'),
('b2fe3940-926e-410a-9242-162575172e83', 'f512904e-b9f6-4eb4-89a4-d275d5e3a1f9', NULL, 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'b2fe3940-926e-410a-9242-162575172e83.epub', 'O principe cruel.epub', 'epub', 'application/zip', 6276181, 'uploads/b20f781a-a576-4b91-8f8e-bf9a1446131e/b2fe3940-926e-410a-9242-162575172e83.epub', 0, 0, '2026-11-18 11:59:04', '2026-11-18 11:59:21', 1, 'pendente', 'upload'),
('bd40163b-2c06-4b78-bf5b-edc39108f951', NULL, NULL, 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'bd40163b-2c06-4b78-bf5b-edc39108f951.jpg', '1428234.jpg', 'jpg', 'image/jpeg', 80330, 'uploads/d3de82d5-ac8c-4d12-b351-5fe32e770a10/bd40163b-2c06-4b78-bf5b-edc39108f951.jpg', 0, 0, '2026-10-23 16:52:44', '2026-10-23 16:52:44', 1, 'pendente', 'upload'),
('c54bb1e2-6c75-44a5-b12f-7d085bfd8cb2', 'bd394006-b365-433d-8545-b03e7c6c5177', NULL, 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'c54bb1e2-6c75-44a5-b12f-7d085bfd8cb2.epub', 'Livro.epub', 'epub', 'application/zip', 6276181, 'uploads/d3de82d5-ac8c-4d12-b351-5fe32e770a10/c54bb1e2-6c75-44a5-b12f-7d085bfd8cb2.epub', 0, 0, '2026-10-23 13:36:50', '2026-10-23 13:37:08', 1, 'pendente', 'upload'),
('caca672e-cfa5-4e85-abe3-34bf5f0ac048', NULL, NULL, 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '1e46fd3c-099d-40b6-bd6b-2d063c830f5d.jpg', 'Breno.jpg', 'jpg', 'image/jpeg', 136008, 'scanner/5bd45be4-1378-42e2-9afd-b4be569a16d3/1e46fd3c-099d-40b6-bd6b-2d063c830f5d.jpg', 0, 0, '2026-11-27 10:43:11', '2026-11-27 10:43:43', 1, 'pendente', 'camera'),
('da364e39-6024-4475-8f84-296e08bd1a58', NULL, NULL, '030910a7-739c-496a-b827-d4488096b5ea', 'da364e39-6024-4475-8f84-296e08bd1a58.pdf', 'SemDisciplina_CT007.pdf', 'pdf', 'application/pdf', 7278, 'uploads/030910a7-739c-496a-b827-d4488096b5ea/da364e39-6024-4475-8f84-296e08bd1a58.pdf', 0, 0, '2026-12-04 13:57:13', '2026-12-04 13:57:13', 1, 'pendente', 'upload'),
('dba059cc-d01a-433e-80b3-1c99cb890488', NULL, '34bb35eb-48f3-4154-ab63-4f92a63c546d', '030910a7-739c-496a-b827-d4488096b5ea', 'dba059cc-d01a-433e-80b3-1c99cb890488.jpg', 'Foto_Teste.jpg', 'jpg', 'image/jpeg', 4426, 'uploads/030910a7-739c-496a-b827-d4488096b5ea/dba059cc-d01a-433e-80b3-1c99cb890488.jpg', 0, 0, '2026-12-04 13:57:20', '2026-12-04 13:57:20', 1, 'pendente', 'upload'),
('dd766835-4aca-4ddf-8df9-936ae0f20420', 'f512904e-b9f6-4eb4-89a4-d275d5e3a1f9', NULL, 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'dd766835-4aca-4ddf-8df9-936ae0f20420.epub', 'Desenfreados.epub', 'epub', 'application/epub+zip', 5573996, 'uploads/b20f781a-a576-4b91-8f8e-bf9a1446131e/dd766835-4aca-4ddf-8df9-936ae0f20420.epub', 1, 0, '2026-11-06 17:05:40', '2026-12-02 11:49:02', 1, 'pendente', 'upload'),
('e2680375-bd4b-4f21-8060-c47c825c401e', 'f512904e-b9f6-4eb4-89a4-d275d5e3a1f9', NULL, 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'e2680375-bd4b-4f21-8060-c47c825c401e.epub', 'Shadow Hunters livro.epub', 'epub', 'application/epub+zip', 363082, 'uploads/b20f781a-a576-4b91-8f8e-bf9a1446131e/e2680375-bd4b-4f21-8060-c47c825c401e.epub', 0, 0, '2026-11-18 11:09:52', '2026-11-18 11:53:20', 1, 'pendente', 'upload'),
('e4f73990-25f2-4af8-bbbb-fd93e75e7a80', NULL, NULL, 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'f4ab4c3d-a52f-4b5c-9a25-dd300e38ffc2.jpg', 'Digitalização Foto Huguin - página 1.jpg', 'jpg', 'image/jpeg', 103926, 'scanner/ec2bf951-3b07-4033-b9e8-fa306136b49b/f4ab4c3d-a52f-4b5c-9a25-dd300e38ffc2.jpg', 0, 0, '2026-11-04 11:10:55', '2026-11-04 11:10:55', 1, 'pendente', 'camera'),
('ed672431-cae1-4dd5-851b-e81bce302ae3', NULL, NULL, '030910a7-739c-496a-b827-d4488096b5ea', 'ed672431-cae1-4dd5-851b-e81bce302ae3.txt', 'debug_upload.txt', 'txt', 'text/plain', 59, 'uploads/030910a7-739c-496a-b827-d4488096b5ea/ed672431-cae1-4dd5-851b-e81bce302ae3.txt', 0, 0, '2026-12-04 13:56:53', '2026-12-04 13:56:53', 1, 'pendente', 'upload'),
('f6bf1eeb-e99e-4479-b6d8-9ed204841e6f', NULL, NULL, '030910a7-739c-496a-b827-d4488096b5ea', 'f6bf1eeb-e99e-4479-b6d8-9ed204841e6f.pdf', 'Historia_Arquivo1.pdf', 'pdf', 'application/pdf', 7278, 'uploads/030910a7-739c-496a-b827-d4488096b5ea/f6bf1eeb-e99e-4479-b6d8-9ed204841e6f.pdf', 0, 0, '2026-12-04 13:57:15', '2026-12-04 13:57:15', 1, 'pendente', 'upload'),
('fc9301d7-6673-4fd7-85fb-57b7f93bebb3', NULL, 'f60f7357-f272-4847-ada8-2c30f83192ce', '030910a7-739c-496a-b827-d4488096b5ea', 'fc9301d7-6673-4fd7-85fb-57b7f93bebb3.pdf', 'Aula01.pdf', 'pdf', 'application/pdf', 7278, 'uploads/030910a7-739c-496a-b827-d4488096b5ea/fc9301d7-6673-4fd7-85fb-57b7f93bebb3.pdf', 0, 0, '2026-12-04 13:57:24', '2026-12-04 13:57:24', 1, 'pendente', 'upload'),
('ffaff3e1-a1ac-4ac4-88af-578eb8dc6516', NULL, 'f902e1ab-627d-41fe-a0ca-5751186fbdd3', '2da46502-537e-4968-bcda-fa31131d6292', 'ffaff3e1-a1ac-4ac4-88af-578eb8dc6516.jpg', 'Foto_Teste.jpg', 'jpg', 'image/jpeg', 4426, 'uploads/2da46502-537e-4968-bcda-fa31131d6292/ffaff3e1-a1ac-4ac4-88af-578eb8dc6516.jpg', 0, 0, '2026-12-04 13:59:25', '2026-12-04 13:59:25', 1, 'pendente', 'upload');

-- --------------------------------------------------------

--
-- Estrutura para tabela `arquivos_favoritos`
--

CREATE TABLE `arquivos_favoritos` (
  `usuario_id` char(36) NOT NULL,
  `arquivo_id` char(36) NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `arquivos_favoritos`
--

INSERT INTO `arquivos_favoritos` (`usuario_id`, `arquivo_id`, `criado_em`) VALUES
('030910a7-739c-496a-b827-d4488096b5ea', '239c4bf1-9187-4f2f-87ef-d8ebf4dd14f0', '2026-12-04 13:57:22'),
('2da46502-537e-4968-bcda-fa31131d6292', '42f8c33a-cd36-4de5-a5d5-e1f899983d21', '2026-12-04 13:59:28'),
('837d2a76-7029-46d7-aea9-0885621d04d8', '8cc5587b-2e49-4d35-b223-d62e7a1c0cbc', '2026-10-16 16:28:08'),
('b20f781a-a576-4b91-8f8e-bf9a1446131e', 'dd766835-4aca-4ddf-8df9-936ae0f20420', '2026-12-02 11:49:02');

-- --------------------------------------------------------

--
-- Estrutura para tabela `biblioteca`
--

CREATE TABLE `biblioteca` (
  `id` char(36) NOT NULL,
  `arquivo_id` char(36) NOT NULL,
  `pagina_atual` int(11) DEFAULT 1,
  `total_paginas` int(11) NOT NULL,
  `progresso_porcentagem` decimal(5,2) DEFAULT 0.00,
  `cfi` text DEFAULT NULL,
  `posicao_scroll` int(11) NOT NULL DEFAULT 0,
  `zoom` decimal(5,2) NOT NULL DEFAULT 1.00,
  `ultimo_acesso` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `biblioteca`
--

INSERT INTO `biblioteca` (`id`, `arquivo_id`, `pagina_atual`, `total_paginas`, `progresso_porcentagem`, `cfi`, `posicao_scroll`, `zoom`, `ultimo_acesso`) VALUES
('16c7c433-4f55-4dd6-bbd7-f914e702e87e', 'e2680375-bd4b-4f21-8060-c47c825c401e', 1, 845, 1.10, 'epubcfi(/6/2!/4/1:0)', 0, 1.00, '2026-11-27 13:14:46'),
('1caeede2-86bc-48e8-8f94-2b2058a5251b', '49982798-6617-4f77-8d2b-4a08c730ee3f', 74, 20, 73.70, 'epubcfi(/6/30!/4/2/1:0)', 0, 1.00, '2026-12-04 17:23:34'),
('6df9b34e-4fad-484f-8a5b-ed7593bc0976', 'b2fe3940-926e-410a-9242-162575172e83', 1, 741, 0.40, 'epubcfi(/6/14!/4/8/2/1:0)', 0, 1.00, '2026-11-25 11:28:31'),
('b892980b-1cca-4c49-8620-6c2823a5f812', 'dd766835-4aca-4ddf-8df9-936ae0f20420', 31, 2023, 31.40, 'epubcfi(/6/58!/4/4[id__798_170_]/1:0)', 0, 1.00, '2026-12-02 11:48:42'),
('c590d325-670f-4e86-a10e-3d68adf53084', 'c54bb1e2-6c75-44a5-b12f-7d085bfd8cb2', 1, 741, 0.40, 'epubcfi(/6/14!/4/8/2/1:0)', 0, 1.00, '2026-11-25 11:28:31'),
('e120e6ac-22be-427c-ac95-12a05429df03', '5143a4ca-2412-4b42-8241-a02cd76f5bb1', 1, 1, 100.00, NULL, 0, 1.00, '2026-11-04 11:03:24');

-- --------------------------------------------------------

--
-- Estrutura para tabela `blocos_nota`
--

CREATE TABLE `blocos_nota` (
  `id` char(36) NOT NULL,
  `nota_id` char(36) NOT NULL,
  `tipo_bloco` enum('texto','codigo','imagem','lista','equacao') NOT NULL,
  `conteudo` longtext NOT NULL,
  `ordem` int(11) NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `blocos_nota`
--

INSERT INTO `blocos_nota` (`id`, `nota_id`, `tipo_bloco`, `conteudo`, `ordem`, `criado_em`) VALUES
('1ad246d0-b6e8-4d9c-871a-57f2fff02533', 'cba3a34d-e323-4962-a634-9e544df4a48d', 'lista', 'Eita\r\nPode não\r\nOxe', 1, '2026-10-23 13:47:55'),
('2ddc6d17-014a-42d9-8444-45f5afc430ea', '60e4166d-4517-4ca5-891b-b85d5147ee33', 'lista', 'Requisitos funcionais\r\nRequisitos não funcionais\r\nRegras de negocio', 1, '2026-11-04 18:10:48');

-- --------------------------------------------------------

--
-- Estrutura para tabela `categorias`
--

CREATE TABLE `categorias` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `nome` varchar(80) NOT NULL,
  `cor` varchar(20) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `configuracoes_usuario`
--

CREATE TABLE `configuracoes_usuario` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `modo_escuro` tinyint(1) DEFAULT 0,
  `cor_primaria` varchar(20) DEFAULT '#000000',
  `cor_secundaria` varchar(20) DEFAULT '#FFFFFF',
  `papel_parede` text DEFAULT NULL,
  `tamanho_fonte` varchar(20) DEFAULT 'médio',
  `animacoes_ativas` tinyint(1) DEFAULT 1,
  `idioma` varchar(20) DEFAULT 'pt-BR'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `configuracoes_usuario`
--

INSERT INTO `configuracoes_usuario` (`id`, `usuario_id`, `modo_escuro`, `cor_primaria`, `cor_secundaria`, `papel_parede`, `tamanho_fonte`, `animacoes_ativas`, `idioma`) VALUES
('114cffbf-85a8-44a4-a11b-069b47661d09', 'af90ddc4-217f-4556-87b9-aec1bad3fcbc', 0, '#2563eb', '#ffffff', NULL, 'médio', 1, 'pt-BR'),
('2114899c-10f9-42f0-beb0-a56f58634eb6', 'b7d6feaa-3562-41b4-86c4-840aaef3eb6e', 0, '#2563eb', '#ffffff', NULL, 'médio', 1, 'pt-BR'),
('3c0cc1d5-5891-4ad8-9e4d-b07a27d6ca59', '030910a7-739c-496a-b827-d4488096b5ea', 0, '#2563eb', '#ffffff', NULL, 'médio', 1, 'pt-BR'),
('50655df4-3d86-467c-a7ba-7ec66693321b', '2da46502-537e-4968-bcda-fa31131d6292', 0, '#2563eb', '#ffffff', NULL, 'médio', 1, 'pt-BR'),
('6064b548-7c8c-4f1d-a681-7b6e60a35c83', '7adbec25-ca85-4746-8b49-e5bf17d612a8', 0, '#2563eb', '#ffffff', NULL, 'médio', 1, 'pt-BR'),
('6c906e1e-58c0-424f-a9b5-fe8bcd8e7799', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 1, '#ee778f', '#f8cfdc', '/2025/practice-day/public/perfil/wallpaper', 'médio', 1, 'pt-BR'),
('9b3a49f8-3d77-4f6a-a6fb-1537f7c222c9', 'f8cd37a6-4264-40d6-9d0f-1da84c257c65', 0, '#2563eb', '#ffffff', NULL, 'médio', 1, 'pt-BR'),
('9eabc6a1-7ba5-4fbc-bef2-cf7dcab2facb', '837d2a76-7029-46d7-aea9-0885621d04d8', 0, '#486093', '#c4acdc', NULL, 'grande', 1, 'pt-BR'),
('aae3df05-d044-4d7f-ba4c-73aa8b3f39ae', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 0, '#f28197', '#f8cfdc', '/practice-day/public/perfil/wallpaper', 'grande', 1, 'pt-BR'),
('b297dad2-ada4-47cb-b930-ec34063c6b94', 'ac8ac2e9-6615-4bc0-916d-bb72beeda6ac', 0, '#2563eb', '#ffffff', NULL, 'médio', 1, 'pt-BR'),
('b90aabef-10f1-487d-b97b-b247daabade7', '7fcd10f0-22a7-403b-98bd-aeb448064f41', 0, '#2563eb', '#ffffff', NULL, 'médio', 1, 'pt-BR'),
('d0e63c9b-7ea0-4697-97d5-4b80771138fa', '32b4f6dd-f0f2-4f1c-b382-1329bd659244', 0, '#2563eb', '#ffffff', NULL, 'médio', 1, 'pt-BR');

-- --------------------------------------------------------

--
-- Estrutura para tabela `conteudos_ocr`
--

CREATE TABLE `conteudos_ocr` (
  `id` char(36) NOT NULL,
  `arquivo_id` char(36) DEFAULT NULL,
  `pagina_digitalizacao_id` char(36) DEFAULT NULL,
  `texto_extraido` longtext DEFAULT NULL,
  `idioma` varchar(20) DEFAULT NULL,
  `precisao` decimal(5,2) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `destaques_leitura`
--

CREATE TABLE `destaques_leitura` (
  `id` char(36) NOT NULL,
  `biblioteca_id` char(36) NOT NULL,
  `numero_pagina` int(11) NOT NULL,
  `texto_selecionado` text NOT NULL,
  `cor` varchar(20) DEFAULT '#FFFF00',
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `digitalizacoes`
--

CREATE TABLE `digitalizacoes` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `disciplina_id` char(36) DEFAULT NULL,
  `titulo` varchar(255) NOT NULL,
  `total_paginas` int(11) DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `digitalizacoes`
--

INSERT INTO `digitalizacoes` (`id`, `usuario_id`, `disciplina_id`, `titulo`, `total_paginas`, `criado_em`) VALUES
('20dcd088-aa6e-468d-a62a-7f7689e9738c', '2da46502-537e-4968-bcda-fa31131d6292', '5dd28118-f1e9-42cb-ba62-65bde76c25c1', 'Quadro_Aula02', 1, '2026-12-04 14:08:52'),
('5bd45be4-1378-42e2-9afd-b4be569a16d3', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', NULL, 'Breno', 1, '2026-11-27 10:43:11'),
('734b8396-7766-4994-8bd1-33a701f1779c', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', NULL, 'a', 1, '2026-11-27 12:01:13'),
('867eb00d-ca7d-4fc3-abf0-1fd90efd02ac', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '8618dbbb-106e-4366-a8f3-b093ae8bbd88', 'teste-imagem', 1, '2026-11-27 11:04:56'),
('e6639395-a4d2-4853-9863-7e6f8c8fec82', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', NULL, 'eita', 1, '2026-11-18 11:55:37'),
('ec2bf951-3b07-4033-b9e8-fa306136b49b', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', NULL, 'Foto Huguin', 1, '2026-11-04 11:10:55'),
('faccc05a-abd7-4514-8b11-fc0ce7833b48', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '8618dbbb-106e-4366-a8f3-b093ae8bbd88', 'Hugo & Yas', 1, '2026-11-06 17:10:46');

-- --------------------------------------------------------

--
-- Estrutura para tabela `disciplinas`
--

CREATE TABLE `disciplinas` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `cor` varchar(20) DEFAULT NULL,
  `icone` varchar(100) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `disciplinas`
--

INSERT INTO `disciplinas` (`id`, `usuario_id`, `nome`, `cor`, `icone`, `criado_em`, `atualizado_em`) VALUES
('0cd4b7e9-ca1e-49ff-a039-eaa660acf956', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'Matematica', '#6650b4', 'bi-calculator', '2026-10-21 18:17:07', '2026-10-21 18:17:07'),
('22886c78-bacf-4f31-a95f-657757c3d850', '2da46502-537e-4968-bcda-fa31131d6292', 'Algoritmos', '#2563eb', 'bi-cpu', '2026-12-04 14:09:07', '2026-12-04 14:09:07'),
('34bb35eb-48f3-4154-ab63-4f92a63c546d', '030910a7-739c-496a-b827-d4488096b5ea', 'Física', '#0891b2', 'bi-book', '2026-12-04 13:57:17', '2026-12-04 13:57:17'),
('5dd28118-f1e9-42cb-ba62-65bde76c25c1', '2da46502-537e-4968-bcda-fa31131d6292', 'Química', '#0891b2', 'bi-droplet', '2026-12-04 14:08:50', '2026-12-04 14:08:50'),
('6828e59f-8448-4429-a9ed-e1ccff7a885d', '32b4f6dd-f0f2-4f1c-b382-1329bd659244', 'Teste B Debug', '#123456', 'bi-book', '2026-12-04 13:57:57', '2026-12-04 13:57:57'),
('6f1c4a19-5060-458f-897d-2ef0bd7bf7b1', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'Matemática', '#e100ff', 'bi-calculator', '2026-11-27 10:52:24', '2026-11-27 10:52:52'),
('762734a7-5db1-4d92-a849-ce4381c464e7', '837d2a76-7029-46d7-aea9-0885621d04d8', 'Matemática', '#7c4d89', 'bi-calculator', '2026-10-16 14:24:48', '2026-10-16 14:24:48'),
('7ce2fd63-7005-4cdd-9101-2265965545ba', '837d2a76-7029-46d7-aea9-0885621d04d8', 'Física', '#4077a0', 'bi-lightning-charge', '2026-10-16 14:25:57', '2026-10-16 14:25:57'),
('83b5f7b4-bbea-488f-a3a3-e3178a6fb16e', '030910a7-739c-496a-b827-d4488096b5ea', 'Matemática', '#2563eb', 'bi-book', '2026-12-04 13:54:41', '2026-12-04 13:54:41'),
('8618dbbb-106e-4366-a8f3-b093ae8bbd88', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'DS', '#8396be', 'bi-code-slash', '2026-11-06 16:56:29', '2026-11-06 16:56:29'),
('8b7bc2b7-f666-4e22-96eb-0c4e73c9a403', '030910a7-739c-496a-b827-d4488096b5ea', 'Cálculo I', '#2563eb', 'bi-calculator', '2026-12-04 13:57:11', '2026-12-04 13:57:11'),
('8c716418-cd3f-457f-a5ba-8f7653f569da', '7fcd10f0-22a7-403b-98bd-aeb448064f41', 'Disciplina Privada B', '#7c3aed', 'bi-book', '2026-12-04 14:01:13', '2026-12-04 14:01:13'),
('b62bd800-77bd-4ca4-ad17-86b626e5c105', '2da46502-537e-4968-bcda-fa31131d6292', 'Cálculo I', '#2563eb', 'bi-calculator', '2026-12-04 13:59:17', '2026-12-04 13:59:17'),
('c4e9d041-074b-43cb-adae-849064ff7e14', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'DS', '#43464c', 'bi-code-slash', '2026-10-21 18:22:07', '2026-10-21 18:22:07'),
('c7bc20a3-9bb8-43eb-8197-80723e1bbc2c', '030910a7-739c-496a-b827-d4488096b5ea', 'Debug Upload', '#123456', 'bi-book', '2026-12-04 13:56:53', '2026-12-04 13:56:53'),
('df63fc45-2019-461e-94d9-07b26b31d300', '2da46502-537e-4968-bcda-fa31131d6292', 'Biologia', '#15803d', 'bi-book', '2026-12-04 13:59:29', '2026-12-04 13:59:29'),
('e0468669-f80a-4635-a6fc-dcf2de924849', '837d2a76-7029-46d7-aea9-0885621d04d8', 'DS', '#747881', 'bi-code-slash', '2026-10-16 14:24:00', '2026-10-16 14:24:14'),
('f60f7357-f272-4847-ada8-2c30f83192ce', '030910a7-739c-496a-b827-d4488096b5ea', 'Biologia', '#15803d', 'bi-book', '2026-12-04 13:57:23', '2026-12-04 13:57:23'),
('f902e1ab-627d-41fe-a0ca-5751186fbdd3', '2da46502-537e-4968-bcda-fa31131d6292', 'Física', '#0891b2', 'bi-book', '2026-12-04 13:59:23', '2026-12-04 13:59:23');

-- --------------------------------------------------------

--
-- Estrutura para tabela `eventos_calendario`
--

CREATE TABLE `eventos_calendario` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `disciplina_id` char(36) DEFAULT NULL,
  `titulo` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `data_inicio` datetime NOT NULL,
  `data_fim` datetime NOT NULL,
  `tipo` enum('prova','trabalho','evento','lembrete') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `eventos_calendario`
--

INSERT INTO `eventos_calendario` (`id`, `usuario_id`, `disciplina_id`, `titulo`, `descricao`, `data_inicio`, `data_fim`, `tipo`) VALUES
('06c170b2-92ce-4f5e-8994-ac26c734358a', '837d2a76-7029-46d7-aea9-0885621d04d8', NULL, 'Vestibular UNOESTE', 'Vestibular UNOESTE, ADS', '2026-10-18 09:00:00', '2026-10-18 12:00:00', 'evento'),
('0efa332a-a2d3-4b4f-8e32-4eb01b0399e9', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '8618dbbb-106e-4366-a8f3-b093ae8bbd88', 'Demissão', NULL, '2026-12-18 14:00:00', '2026-12-18 16:00:00', 'evento'),
('1f3f17e7-7b79-493d-90f5-275f30ab32ab', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'c4e9d041-074b-43cb-adae-849064ff7e14', 'Enem', 'Prova do Enem', '2026-11-08 13:30:00', '2026-11-08 19:00:00', 'prova'),
('4f964167-8664-4068-926c-8930d3bb37da', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', NULL, 'Natal', NULL, '2026-12-25 00:00:00', '2026-12-26 00:00:00', 'evento'),
('6503fe19-c457-4c83-821a-2b90daa4b466', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', NULL, 'Enem', 'Exame Nacional do Ensino Médio', '2026-11-08 13:30:00', '2026-11-08 19:00:00', 'evento'),
('6741580f-1a13-4e4e-a5d5-58965bbc97d7', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', NULL, 'Formatura', NULL, '2026-12-16 19:00:00', '2026-12-16 21:00:00', 'evento'),
('fa8cc2d8-3dcf-42ad-8d2f-764680533c4c', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '8618dbbb-106e-4366-a8f3-b093ae8bbd88', 'Ultimo dia de aula', NULL, '2026-12-18 07:00:00', '2026-12-18 12:20:00', 'evento');

-- --------------------------------------------------------

--
-- Estrutura para tabela `fila_sincronizacao`
--

CREATE TABLE `fila_sincronizacao` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `entidade` varchar(100) NOT NULL,
  `entidade_id` char(36) NOT NULL,
  `operacao` enum('insercao','atualizacao','exclusao') NOT NULL,
  `dados_json` longtext DEFAULT NULL,
  `processado` tinyint(1) DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `historico_arquivo`
--

CREATE TABLE `historico_arquivo` (
  `id` char(36) NOT NULL,
  `arquivo_id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `acao` enum('criado','modificado','renomeado','movido','restaurado') NOT NULL,
  `detalhes` text DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `historico_arquivo`
--

INSERT INTO `historico_arquivo` (`id`, `arquivo_id`, `usuario_id`, `acao`, `detalhes`, `criado_em`) VALUES
('08ec9263-0038-49bb-a93b-570f1058e6ce', '35ac2c57-7fc0-40ff-85cd-fc12aaed9473', '2da46502-537e-4968-bcda-fa31131d6292', 'criado', 'Upload inicial do arquivo (SemDisciplina_CT007.pdf · 7,1 KB)', '2026-12-04 13:59:18'),
('0f56a050-ee68-4145-9783-0e8c19e6139d', 'f6bf1eeb-e99e-4479-b6d8-9ed204841e6f', '030910a7-739c-496a-b827-d4488096b5ea', 'criado', 'Upload inicial do arquivo (Historia_Arquivo1.pdf · 7,1 KB)', '2026-12-04 13:57:15'),
('12881900-70e2-4a75-a059-07257bb4d13d', 'c54bb1e2-6c75-44a5-b12f-7d085bfd8cb2', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'renomeado', 'Nome alterado de \"6a7bcf8b37995-1786498955.epub\" para \"Livro.epub\"', '2026-10-23 13:37:08'),
('169c0adb-a3c0-41be-9df6-c9bfc7237983', '67c1af72-9a2a-44bc-a347-e4b4c72fe47c', '7fcd10f0-22a7-403b-98bd-aeb448064f41', 'criado', 'Upload inicial do arquivo (Privado_B.pdf · 7,1 KB)', '2026-12-04 14:01:13'),
('1e15f86d-47e3-4c4d-acea-79679bccbbd8', 'fc9301d7-6673-4fd7-85fb-57b7f93bebb3', '030910a7-739c-496a-b827-d4488096b5ea', 'criado', 'Upload inicial do arquivo (Aula01.pdf · 7,1 KB)', '2026-12-04 13:57:24'),
('235786f5-71e1-46e6-a7b7-775f5437eef7', '8eb39b6c-ecf9-4ce7-8f38-fb46f2c9be6d', '2da46502-537e-4968-bcda-fa31131d6292', 'criado', 'Upload inicial do arquivo (Anotacoes.txt · 0,1 KB)', '2026-12-04 13:59:25'),
('2f55d2c7-d87a-43a5-9287-7fd65459c228', '58c952fb-46a8-4667-a084-5bf2dc09ac66', '2da46502-537e-4968-bcda-fa31131d6292', 'criado', 'Upload inicial do arquivo (Historia_Arquivo1.pdf · 7,1 KB)', '2026-12-04 13:59:20'),
('3347b852-fcac-477b-8e7f-0796ae70bfdf', 'c54bb1e2-6c75-44a5-b12f-7d085bfd8cb2', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'criado', 'Upload inicial do arquivo (6a7bcf8b37995-1786498955.epub · 6.129,1 KB)', '2026-10-23 13:36:50'),
('3e0fe9e4-2496-4fd1-9f08-d62213824eb2', 'bd40163b-2c06-4b78-bf5b-edc39108f951', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'criado', 'Upload inicial do arquivo (1428234.jpg · 78,4 KB)', '2026-10-23 16:52:44'),
('3ebb16fe-b3fa-46dc-a2e1-037808248a1e', 'dba059cc-d01a-433e-80b3-1c99cb890488', '030910a7-739c-496a-b827-d4488096b5ea', 'criado', 'Upload inicial do arquivo (Foto_Teste.jpg · 4,3 KB)', '2026-12-04 13:57:20'),
('42eeefa9-b044-4dbc-b783-788fd963eff8', '291e244a-42c7-4d05-921b-28ecb5968797', '2da46502-537e-4968-bcda-fa31131d6292', 'criado', 'Upload inicial do arquivo (Imagem_Teste.png · 38,6 KB)', '2026-12-04 13:59:25'),
('49ff1c43-2c68-461b-982c-d262790e81be', 'ed672431-cae1-4dd5-851b-e81bce302ae3', '030910a7-739c-496a-b827-d4488096b5ea', 'criado', 'Upload inicial do arquivo (debug_upload.txt · 0,1 KB)', '2026-12-04 13:56:53'),
('4b0d208f-8217-43ac-b59d-777509c09350', 'dd766835-4aca-4ddf-8df9-936ae0f20420', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'renomeado', 'Nome alterado de \"6a7a641ee6578-1786405918.epub\" para \"Desenfreados.epub\"', '2026-11-06 17:06:12'),
('4ed617fc-e689-4078-9d0c-61c5ea9cd4ab', '6dfcf7e3-d6a1-4080-9088-15009a0c0298', '030910a7-739c-496a-b827-d4488096b5ea', 'criado', 'Upload inicial do arquivo (Historia_Arquivo2.txt · 0,1 KB)', '2026-12-04 13:57:15'),
('50eb6565-7d6e-4e67-8c14-7897054b37eb', '1d31c60a-8b78-475c-97f3-2abb3baf39e1', '2da46502-537e-4968-bcda-fa31131d6292', 'criado', 'Upload inicial do arquivo (Documento_Teste.docx · 1,5 KB)', '2026-12-04 13:59:25'),
('52a9e601-e087-45d2-8f4b-87583b17cd1a', 'b2fe3940-926e-410a-9242-162575172e83', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'criado', 'Upload inicial do arquivo (6a7bcf8b37995-1786498955.epub · 6.129,1 KB)', '2026-11-18 11:59:04'),
('538497f6-2bcb-4c8f-9ec7-b8b3d323e181', 'dd766835-4aca-4ddf-8df9-936ae0f20420', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'criado', 'Upload inicial do arquivo (6a7a641ee6578-1786405918.epub · 5.443,4 KB)', '2026-11-06 17:05:40'),
('5bdbf75a-931d-4d96-b260-0661f1ba212b', '49982798-6617-4f77-8d2b-4a08c730ee3f', '2da46502-537e-4968-bcda-fa31131d6292', 'criado', 'Upload inicial do arquivo (Livro_Teste.epub · 11,3 KB)', '2026-12-04 13:59:25'),
('664421eb-4977-4c86-bd1d-cff6dc8c0cba', 'fc9301d7-6673-4fd7-85fb-57b7f93bebb3', '030910a7-739c-496a-b827-d4488096b5ea', 'restaurado', 'Arquivo restaurado da lixeira para a área ativa', '2026-12-04 13:57:24'),
('6a7ec267-57fd-4cbd-b4e9-17eaa141c407', '4f07cb05-264c-4d91-945a-e0fb8682f5ac', '030910a7-739c-496a-b827-d4488096b5ea', 'criado', 'Upload inicial do arquivo (Imagem_Teste.png · 38,6 KB)', '2026-12-04 13:57:20'),
('72310572-eab0-4639-8a40-3dc868acd655', '2d742732-fd80-4a23-b96c-ac0637a9f35e', '030910a7-739c-496a-b827-d4488096b5ea', 'criado', 'Upload inicial do arquivo (Documento_Teste.docx · 1,5 KB)', '2026-12-04 13:57:19'),
('905c8fd6-6232-4aa2-a339-48010afa1588', 'e2680375-bd4b-4f21-8060-c47c825c401e', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'renomeado', 'Nome alterado de \"69deda76a1e6d-1776212598.epub\" para \"Shadow Hunters livro.epub\"', '2026-11-18 11:53:20'),
('929b5556-f3e8-43c8-80e7-1ff55ea78723', '42f8c33a-cd36-4de5-a5d5-e1f899983d21', '2da46502-537e-4968-bcda-fa31131d6292', 'modificado', 'Tags do arquivo atualizadas (1 tags selecionadas)', '2026-12-04 14:09:12'),
('932b307b-c7e3-4e99-bd95-69c749063bb4', '5143a4ca-2412-4b42-8241-a02cd76f5bb1', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'criado', 'Upload inicial do arquivo (Projeto integrador final- Yasmin Gabrielli.pdf · 27,0 KB)', '2026-10-21 18:23:50'),
('aa0be73b-d85b-4eb7-89e5-82aab2b40f2b', 'caca672e-cfa5-4e85-abe3-34bf5f0ac048', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'renomeado', 'Nome alterado de \"Digitalização Breno - página 1.jpg\" para \"Breno.jpg\"', '2026-11-27 10:43:43'),
('abb69ec6-3ad3-4480-9001-028bb514de23', 'aa79da72-c28c-4f69-9445-ec1223e2d6bd', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'criado', 'Upload inicial do arquivo (print-pwa-instalado.png · 46,9 KB)', '2026-10-23 13:08:48'),
('b4704994-57b4-488a-bd67-09908966d9b2', 'b2fe3940-926e-410a-9242-162575172e83', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'renomeado', 'Nome alterado de \"6a7bcf8b37995-1786498955.epub\" para \"O principe cruel.epub\"', '2026-11-18 11:59:21'),
('b6707688-e75b-4f67-bcc8-962e5bf30b45', '42f8c33a-cd36-4de5-a5d5-e1f899983d21', '2da46502-537e-4968-bcda-fa31131d6292', 'criado', 'Upload inicial do arquivo (Resumo.pdf · 7,1 KB)', '2026-12-04 13:59:25'),
('c0d0f758-d892-4607-9dea-f11c0e9b9e00', 'dd766835-4aca-4ddf-8df9-936ae0f20420', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'movido', 'Arquivo movido para a pasta: Livros', '2026-11-18 11:08:47'),
('c1530101-dd3d-4d50-85fc-33eb2903f2f8', '96fcc3f9-1586-49cf-a1a5-d5af8f27416f', '2da46502-537e-4968-bcda-fa31131d6292', 'criado', 'Upload inicial do arquivo (Historia_Arquivo2.txt · 0,1 KB)', '2026-12-04 13:59:21'),
('c577b46f-e43c-4600-a73f-c90b0c1a2387', '239c4bf1-9187-4f2f-87ef-d8ebf4dd14f0', '030910a7-739c-496a-b827-d4488096b5ea', 'criado', 'Upload inicial do arquivo (Resumo.pdf · 7,1 KB)', '2026-12-04 13:57:19'),
('cff5960e-7092-40f0-a85d-48ecf8d42ae4', 'e2680375-bd4b-4f21-8060-c47c825c401e', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'criado', 'Upload inicial do arquivo (69deda76a1e6d-1776212598.epub · 354,6 KB)', '2026-11-18 11:09:52'),
('d228cb3f-8717-497f-ab5c-b800206312a7', '093e3a7e-4a52-4a25-b5d1-32e5123151ef', '2da46502-537e-4968-bcda-fa31131d6292', 'restaurado', 'Arquivo restaurado da lixeira para a área ativa', '2026-12-04 13:59:30'),
('e4df6ab8-069c-4f9c-bfba-0111585b3d0b', '6bd6e84a-fdf6-420f-a260-e7c4d978ed69', '030910a7-739c-496a-b827-d4488096b5ea', 'criado', 'Upload inicial do arquivo (Anotacoes.txt · 0,1 KB)', '2026-12-04 13:57:20'),
('e6055c39-d187-42ac-ab2b-470ef59cd06e', 'da364e39-6024-4475-8f84-296e08bd1a58', '030910a7-739c-496a-b827-d4488096b5ea', 'criado', 'Upload inicial do arquivo (SemDisciplina_CT007.pdf · 7,1 KB)', '2026-12-04 13:57:13'),
('ed8288fd-5d01-4bcc-9a49-ca03c49b9ebf', '8cc5587b-2e49-4d35-b223-d62e7a1c0cbc', '837d2a76-7029-46d7-aea9-0885621d04d8', 'criado', 'Upload inicial do arquivo (dante.jpg · 148,5 KB)', '2026-10-16 16:27:18'),
('f00a161a-e430-4059-8659-edf153d1ef44', '093e3a7e-4a52-4a25-b5d1-32e5123151ef', '2da46502-537e-4968-bcda-fa31131d6292', 'criado', 'Upload inicial do arquivo (Aula01.pdf · 7,1 KB)', '2026-12-04 13:59:29'),
('f079d368-a70b-4420-881f-f68abccb92ce', 'a4bbb59e-2dd6-4a10-8a66-4e70cb295fba', '030910a7-739c-496a-b827-d4488096b5ea', 'criado', 'Upload inicial do arquivo (Livro_Teste.epub · 11,3 KB)', '2026-12-04 13:57:19'),
('f9cda7a1-fb57-4ec7-86be-5d1615985d7e', 'ffaff3e1-a1ac-4ac4-88af-578eb8dc6516', '2da46502-537e-4968-bcda-fa31131d6292', 'criado', 'Upload inicial do arquivo (Foto_Teste.jpg · 4,3 KB)', '2026-12-04 13:59:25');

-- --------------------------------------------------------

--
-- Estrutura para tabela `historico_sincronizacao`
--

CREATE TABLE `historico_sincronizacao` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `sincronizado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('sucesso','falha','conflito_resolvido') NOT NULL,
  `detalhes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `lembretes`
--

CREATE TABLE `lembretes` (
  `id` char(36) NOT NULL,
  `evento_id` char(36) DEFAULT NULL,
  `tarefa_id` char(36) DEFAULT NULL,
  `data_hora_lembrete` datetime NOT NULL,
  `disparado` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `lembretes`
--

INSERT INTO `lembretes` (`id`, `evento_id`, `tarefa_id`, `data_hora_lembrete`, `disparado`) VALUES
('15caf627-4eea-4b17-8bc9-0ec2eb589556', '06c170b2-92ce-4f5e-8994-ac26c734358a', NULL, '2026-10-16 11:34:00', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `listas_checagem_tarefa`
--

CREATE TABLE `listas_checagem_tarefa` (
  `id` char(36) NOT NULL,
  `tarefa_id` char(36) NOT NULL,
  `descricao` varchar(255) NOT NULL,
  `concluido` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `listas_checagem_tarefa`
--

INSERT INTO `listas_checagem_tarefa` (`id`, `tarefa_id`, `descricao`, `concluido`) VALUES
('0dc94fd5-2117-4149-8941-7bfac2af6d21', 'cfa41649-a669-49e3-9cec-c505cef9248d', 'Som no Pomodoro', 0),
('0fec2ab8-bcf4-487c-b636-2d1d83c84bee', '5aa2f58b-4845-41b6-bcc1-b60ecd88b223', 'Montar leds', 1),
('5e4b1b72-2311-43a3-bf3c-06cd12c033d8', '5aa2f58b-4845-41b6-bcc1-b60ecd88b223', 'Montar LCD', 0),
('6a1cf9b8-c6fc-4a23-8c9d-b5364a16284f', 'cfa41649-a669-49e3-9cec-c505cef9248d', 'Arrumar reponsividade', 0),
('8dd68c23-ede2-4cf3-bcf9-8562e168f560', '5aa2f58b-4845-41b6-bcc1-b60ecd88b223', 'Testar Projeto', 0),
('a24f4d0b-002e-4ac8-8213-5924c2b83904', '30feae62-7f45-49ca-9337-a1ba110b24d0', 'Revisar introdução', 1),
('b4ebb7f5-cd13-4e7d-803b-68444bff1cfe', 'cfa41649-a669-49e3-9cec-c505cef9248d', 'Mexer no nav', 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `lixeira_arquivos`
--

CREATE TABLE `lixeira_arquivos` (
  `id` char(36) NOT NULL,
  `arquivo_id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `excluido_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `expira_em` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `marcadores_livro`
--

CREATE TABLE `marcadores_livro` (
  `id` char(36) NOT NULL,
  `biblioteca_id` char(36) NOT NULL,
  `numero_pagina` int(11) NOT NULL,
  `titulo` varchar(150) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `notas`
--

CREATE TABLE `notas` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `disciplina_id` char(36) DEFAULT NULL,
  `titulo` varchar(255) NOT NULL,
  `conteudo` longtext DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `notas`
--

INSERT INTO `notas` (`id`, `usuario_id`, `disciplina_id`, `titulo`, `conteudo`, `criado_em`, `atualizado_em`) VALUES
('30ae59b7-409f-4c30-9873-5fdc0260d29e', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', NULL, 'Prompt para melhorar o site', 'Quero que você melhore completamente as paginas de leitura de qualquer arquivo, deve ser completamente acessivel, facil de ler os arquivos, quando for epub ou pdf, deve dar para ler em tela cheia, de deslizar ou de passar as paginas com as setas do teclado, ou pelo celular, passando com o dedo para o lado ou para os lados dependendo do modo . deixe o modo de leitura o mais moderno e acessivel possivel, de modo que torne até a leitura de arquivos confortavel dentro do site e quero que detecte uma capa do livro automaticamente, seja ele pdf ou epub, quero sempre pré-vizualizações . quero que melhore tambem a experiencia da camera, faça com que a camera tenha melhor qualidade nas fotos, melhore a hora da captura e arrume o lado da camera, estamos no brasil, estado de são paulo, na pagina da camera, deve aparecer uma pré-vizualização das imagens tiradas antes ao invés de um card escrito.', '2026-11-06 18:40:18', '2026-11-06 18:40:18'),
('5697cba5-57cd-488e-80a6-5c7fa107f343', '2da46502-537e-4968-bcda-fa31131d6292', 'f902e1ab-627d-41fe-a0ca-5751186fbdd3', 'Nota Termodinâmica CT-019', 'A primeira lei da termodinâmica trata da conservação de energia.', '2026-12-04 14:09:12', '2026-12-04 14:09:12'),
('60e4166d-4517-4ca5-891b-b85d5147ee33', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', NULL, 'Resumo do dia', 'Hoje tivemos que fazer revisões do projeto, fazer uma atividade pratica de levantamento de requisitos.', '2026-11-04 18:10:48', '2026-11-04 18:10:48'),
('6d2e29d4-cbea-4479-ad2d-71586a4e9799', '2da46502-537e-4968-bcda-fa31131d6292', NULL, 'Nota sem disciplina CT-007', 'Nota criada sem disciplina durante o teste.', '2026-12-04 13:59:19', '2026-12-04 13:59:19'),
('727d4711-c483-47e3-a1bb-f4168869310c', '2da46502-537e-4968-bcda-fa31131d6292', NULL, 'Nota Sync CT-023', 'Criada para teste multi-dispositivo.', '2026-12-04 14:12:23', '2026-12-04 14:12:23'),
('a0ac63c5-643c-472d-93b1-424dcea06bc0', '030910a7-739c-496a-b827-d4488096b5ea', NULL, 'Nota sem disciplina CT-007', 'Nota criada sem disciplina durante o teste.', '2026-12-04 13:57:13', '2026-12-04 13:57:13'),
('cba3a34d-e323-4962-a634-9e544df4a48d', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', NULL, 'Resumo do dia', 'Hoje foi feito ajustes no projeto da feira de ciencias para que amanha seja apresentado', '2026-10-21 18:44:15', '2026-10-21 18:44:15');

-- --------------------------------------------------------

--
-- Estrutura para tabela `paginas_digitalizacao`
--

CREATE TABLE `paginas_digitalizacao` (
  `id` char(36) NOT NULL,
  `digitalizacao_id` char(36) NOT NULL,
  `numero_pagina` int(11) NOT NULL,
  `caminho_imagem` text NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `paginas_digitalizacao`
--

INSERT INTO `paginas_digitalizacao` (`id`, `digitalizacao_id`, `numero_pagina`, `caminho_imagem`, `criado_em`) VALUES
('177a97b1-069a-4afe-b894-228f1465b9f9', 'e6639395-a4d2-4853-9863-7e6f8c8fec82', 1, 'scanner/e6639395-a4d2-4853-9863-7e6f8c8fec82/177a97b1-069a-4afe-b894-228f1465b9f9.jpg', '2026-11-18 11:55:37'),
('1e46fd3c-099d-40b6-bd6b-2d063c830f5d', '5bd45be4-1378-42e2-9afd-b4be569a16d3', 1, 'scanner/5bd45be4-1378-42e2-9afd-b4be569a16d3/1e46fd3c-099d-40b6-bd6b-2d063c830f5d.jpg', '2026-11-27 10:43:11'),
('2470d131-e0c6-42ce-89fb-0bdfd42b4da4', '20dcd088-aa6e-468d-a62a-7f7689e9738c', 1, 'scanner/20dcd088-aa6e-468d-a62a-7f7689e9738c/2470d131-e0c6-42ce-89fb-0bdfd42b4da4.jpg', '2026-12-04 14:08:52'),
('816d2aa6-6cd8-4607-bcd2-0cb1d55c2295', '867eb00d-ca7d-4fc3-abf0-1fd90efd02ac', 1, 'scanner/867eb00d-ca7d-4fc3-abf0-1fd90efd02ac/816d2aa6-6cd8-4607-bcd2-0cb1d55c2295.jpg', '2026-11-27 11:04:56'),
('a14686fd-2d42-4adf-bce5-0f440ad8d910', 'faccc05a-abd7-4514-8b11-fc0ce7833b48', 1, 'scanner/faccc05a-abd7-4514-8b11-fc0ce7833b48/a14686fd-2d42-4adf-bce5-0f440ad8d910.jpg', '2026-11-06 17:10:46'),
('c34a46e9-ac54-4f89-aaca-64d7538fcae0', '734b8396-7766-4994-8bd1-33a701f1779c', 1, 'scanner/734b8396-7766-4994-8bd1-33a701f1779c/c34a46e9-ac54-4f89-aaca-64d7538fcae0.jpg', '2026-11-27 12:01:13'),
('f4ab4c3d-a52f-4b5c-9a25-dd300e38ffc2', 'ec2bf951-3b07-4033-b9e8-fa306136b49b', 1, 'scanner/ec2bf951-3b07-4033-b9e8-fa306136b49b/f4ab4c3d-a52f-4b5c-9a25-dd300e38ffc2.jpg', '2026-11-04 11:10:55');

-- --------------------------------------------------------

--
-- Estrutura para tabela `pastas`
--

CREATE TABLE `pastas` (
  `id` char(36) NOT NULL,
  `disciplina_id` char(36) DEFAULT NULL,
  `pasta_pai_id` char(36) DEFAULT NULL,
  `nome` varchar(150) NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `pastas`
--

INSERT INTO `pastas` (`id`, `disciplina_id`, `pasta_pai_id`, `nome`, `criado_em`) VALUES
('02a6e77c-89f5-4d5c-a3eb-f0526bd1c9ee', 'f902e1ab-627d-41fe-a0ca-5751186fbdd3', 'cea64267-43ea-42db-a078-645aa975907b', 'Listas', '2026-12-04 13:59:23'),
('40a08887-9bf0-4923-9431-166c469442ad', '34bb35eb-48f3-4154-ab63-4f92a63c546d', NULL, '1º Semestre', '2026-12-04 13:57:17'),
('8fb17b89-d6c9-4b03-bac7-3ef3e09b131f', '34bb35eb-48f3-4154-ab63-4f92a63c546d', '40a08887-9bf0-4923-9431-166c469442ad', 'Listas', '2026-12-04 13:57:18'),
('bd394006-b365-433d-8545-b03e7c6c5177', NULL, NULL, 'Epub\'s', '2026-10-23 11:36:00'),
('c2f614c4-afbc-4142-a959-f46b05988320', 'e0468669-f80a-4635-a6fc-dcf2de924849', NULL, 'batata', '2026-10-16 16:27:00'),
('cc51a531-91d9-404a-bda6-d8c3dc06e0ce', NULL, NULL, 'Pdf\'s', '2026-10-21 18:22:58'),
('cea64267-43ea-42db-a078-645aa975907b', 'f902e1ab-627d-41fe-a0ca-5751186fbdd3', NULL, '1º Semestre', '2026-12-04 13:59:23'),
('ec13cd10-4bed-4240-95ec-601da273544f', '8618dbbb-106e-4366-a8f3-b093ae8bbd88', NULL, 'Arquivos PDF', '2026-11-27 10:58:36'),
('f512904e-b9f6-4eb4-89a4-d275d5e3a1f9', NULL, NULL, 'Livros', '2026-11-18 11:08:28');

-- --------------------------------------------------------

--
-- Estrutura para tabela `permissoes_pasta`
--

CREATE TABLE `permissoes_pasta` (
  `id` char(36) NOT NULL,
  `pasta_id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `tipo_permissao` enum('leitura','escrita','administrador') DEFAULT 'leitura',
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `permissoes_pasta`
--

INSERT INTO `permissoes_pasta` (`id`, `pasta_id`, `usuario_id`, `tipo_permissao`, `criado_em`) VALUES
('5dca31e6-58dd-40ea-a07f-df8c016dcf9a', 'c2f614c4-afbc-4142-a959-f46b05988320', '837d2a76-7029-46d7-aea9-0885621d04d8', 'administrador', '2026-10-16 16:27:00'),
('605fd0aa-783a-4f4b-a236-be629303488b', 'cea64267-43ea-42db-a078-645aa975907b', '2da46502-537e-4968-bcda-fa31131d6292', 'administrador', '2026-12-04 13:59:23'),
('61ebf70d-b2ff-4b25-8663-0e76c46b06c3', '8fb17b89-d6c9-4b03-bac7-3ef3e09b131f', '030910a7-739c-496a-b827-d4488096b5ea', 'administrador', '2026-12-04 13:57:18'),
('65129fc4-931c-4b3a-886d-9ed2e60f2649', 'cc51a531-91d9-404a-bda6-d8c3dc06e0ce', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'administrador', '2026-10-21 18:22:58'),
('6721ab38-6264-42ea-87b9-a7e7511a49fe', 'f512904e-b9f6-4eb4-89a4-d275d5e3a1f9', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'administrador', '2026-11-18 11:08:28'),
('77007856-13f8-4281-8603-94a7eea740d9', 'ec13cd10-4bed-4240-95ec-601da273544f', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'administrador', '2026-11-27 10:58:36'),
('89bee632-7ba2-4a7d-89fd-b99ade0d3f82', 'bd394006-b365-433d-8545-b03e7c6c5177', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'administrador', '2026-10-23 11:36:00'),
('9c823081-97cd-4f41-a42d-7579fc536414', '40a08887-9bf0-4923-9431-166c469442ad', '030910a7-739c-496a-b827-d4488096b5ea', 'administrador', '2026-12-04 13:57:17'),
('ded25e16-d991-43a2-9d05-e2d9f5576262', '02a6e77c-89f5-4d5c-a3eb-f0526bd1c9ee', '2da46502-537e-4968-bcda-fa31131d6292', 'administrador', '2026-12-04 13:59:23');

-- --------------------------------------------------------

--
-- Estrutura para tabela `posicoes_widget`
--

CREATE TABLE `posicoes_widget` (
  `id` char(36) NOT NULL,
  `widget_id` char(36) NOT NULL,
  `posicao_x` int(11) NOT NULL,
  `posicao_y` int(11) NOT NULL,
  `largura` int(11) NOT NULL,
  `altura` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `progresso_leitura`
--

CREATE TABLE `progresso_leitura` (
  `id` char(36) NOT NULL,
  `biblioteca_id` char(36) NOT NULL,
  `tempo_leitura_segundos` int(11) DEFAULT 0,
  `paginas_lidas_sessao` int(11) DEFAULT 0,
  `registrado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `progresso_leitura`
--

INSERT INTO `progresso_leitura` (`id`, `biblioteca_id`, `tempo_leitura_segundos`, `paginas_lidas_sessao`, `registrado_em`) VALUES
('0014e8ab-6f6e-477f-b604-9c4c979916a3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:57:49'),
('002184e4-8b1b-47ca-8eb5-eaf816c5eedf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:26:04'),
('002fc0ef-6d72-4c63-b18d-d1163d0b8603', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:53:20'),
('004797dc-669b-4f7f-8608-8288d3e86845', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:08:41'),
('0061a994-cb5a-4a94-8062-140dd62814c0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:26:09'),
('0077bf94-8a82-4802-ab4e-928f16207391', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:20:40'),
('00814401-3c36-4510-b5b6-e399472950c5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:58:00'),
('009e6b7b-5419-48d5-be85-4d068071c048', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:31:13'),
('00a742fb-edde-445b-be2a-c440b3ee8907', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:46:25'),
('00c35ac8-a326-4d70-8cb7-b5f66d399f21', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:39:53'),
('00dbf0dc-a4e0-4401-96d4-94f556243fd0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:14:37'),
('011a529c-eec2-48e7-97b2-74d43d0b3a01', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:06:01'),
('017b7470-44ca-43d1-b367-2eea50c77b92', 'e120e6ac-22be-427c-ac95-12a05429df03', 4, 0, '2026-11-04 11:03:24'),
('017fcd0d-648c-4a64-ae4e-e05a5d939c35', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:07:36'),
('0180ffc6-d66a-4d56-a36a-8281ce0231ba', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:39:33'),
('018a7b96-d378-4ac2-aa7d-3c04c63c32d3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 18:47:24'),
('0195674e-c53d-442f-830d-3a31f83b212b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:17:37'),
('019b2788-ac10-4fa2-97ca-b9e21f71b6f0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:42:25'),
('019fa5f2-fbd3-4647-984b-8a7e47bf721b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:36:20'),
('01a9bff8-3585-4aef-82d5-79d47dcd61be', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:40:24'),
('01c0834d-fecc-438d-b7c9-76fd0d553a15', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:10:57'),
('020ec956-465d-4a92-a2b6-f9b1da63ce48', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:31:20'),
('0212445b-deb5-46cf-ade0-fc54859c4faf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:10:40'),
('02161eef-7446-4d6c-84d0-a99508227a9b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:30:00'),
('023c3c83-e02c-4730-95f5-a3dcb0daca5d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:03:00'),
('024cb108-52b5-4259-b6b4-3b7f7e4865db', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:04:57'),
('0285bd55-7fa7-48b1-98bd-63a7d1f78fae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:56:13'),
('0286694f-9575-48c1-8d8a-2150694a39f4', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:08:18'),
('02874dc5-d964-4ac6-9958-14e22d2187dc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 18:21:56'),
('028a7855-0666-46b2-bc9f-8a6c09c3c57d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:35:41'),
('02908e3b-aea2-4535-9377-98cf72f0ae66', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:58:37'),
('029986e9-708f-44d4-9f8c-699411cc667f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:46:18'),
('02af8963-3bea-47e9-8272-c4d2686def82', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:14:37'),
('03078ea7-9d40-4987-9376-70610f29491a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:37:37'),
('030b94c6-a500-4dec-baf2-593c0c1b7340', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:06'),
('0312e8c2-f1be-44c8-9ce7-f73db4f60784', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:14:01'),
('034dd65f-4c6e-4d9e-8a86-d6a9493d1877', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:10:57'),
('0351adad-702a-4a70-ad49-563a592d2054', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:47:43'),
('035853cd-1ed0-4517-ad3b-222ce294b343', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:46:57'),
('035c1186-7bb9-4fa9-9a61-6653f79b3018', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:20:00'),
('036a4a8e-bdb7-4540-9b23-674371739058', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 12:15:14'),
('0387684b-eef7-4308-986f-6263597bba69', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:57'),
('03936836-1fb8-4748-9351-89b1d55374b9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:29:15'),
('0398fb11-f888-4da6-b228-d081c24e28aa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:34:05'),
('03a7d751-0e92-467c-bdc4-cd8350afcb03', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:26:36'),
('03ba595e-ca5e-4359-9c63-e4da7df520fa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 6, 0, '2026-11-27 10:56:05'),
('03cb69f9-f962-484f-a28c-21876ce6aac8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:20:00'),
('03e2ab1f-d230-4b1f-92ff-e526d37a1331', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:54:09'),
('040cf603-cd5c-4c6f-9b41-3f90bcb920df', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:33:30'),
('04222ca0-a77c-4744-b05f-d344f400167e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:36:25'),
('042ba6bb-c03e-43f8-b61e-157cfc3be372', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:16:57'),
('04382ea1-d03e-45d1-9110-fadc983a8edf', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:10:09'),
('043e7e5f-c81c-41ba-ade7-ddfb59bedc9e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:45:54'),
('04707395-e078-4c17-93d3-9dd422545c9f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:24:25'),
('049b6ebe-6313-47cb-9796-879a87ac8a62', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:55:53'),
('04ad761c-1e72-43a3-8c40-862e77aec750', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:40:00'),
('04b0c4b3-ac18-4ad4-a0ce-6e0f0a248a4e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:43:52'),
('04bb371b-35e6-46cc-9b55-e7056a638126', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:22'),
('04db85bb-a8c4-49b7-a79b-e6ce1e47a300', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:54:06'),
('04faad88-8cc7-4682-93a8-72bf952152ce', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:03:37'),
('050181ff-0659-48b6-b25f-f0dd45819f78', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:43'),
('0516f957-12fd-475a-951f-12c6d589ff9f', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:28'),
('05179fa6-98c3-4d87-9363-cb895ae72925', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:29:00'),
('052078ca-e346-44c9-8371-7f6118f8c945', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:46:20'),
('05679bbb-ce10-4b9a-bdba-8b78fb5fa4ef', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:05:36'),
('056dbbe7-7773-4873-b59c-0ac0ce8210c9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:07:45'),
('05c81472-cea5-4879-bcb4-5e4b54f80282', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:56:57'),
('05da1112-1dc6-4fcb-9a4c-f05a5eb9bdb3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:10:05'),
('05df92f9-931e-464d-ab04-be1e72db379f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:44:49'),
('05eb82b0-755e-4035-ae98-d9133d546d54', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:13:01'),
('05fabac4-008f-41b4-ba5f-562cdde4e230', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:24:02'),
('0606cd1c-ebc8-4044-a5ea-c97f21c0f804', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:56:05'),
('063022bc-0d8d-4f26-9167-75c556530fde', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:18:37'),
('0636bee1-1300-45b7-a5c5-520b52a46c76', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:37:43'),
('06516567-f46d-4fd7-bdd1-ed29b0d3c386', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:53:36'),
('065b3832-bee7-4452-9d1b-27546437d917', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:21:40'),
('065c4b1b-6fdb-4f2f-9c4e-843cdf5e930e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:35:40'),
('0680b883-9c8b-4a95-b5cd-ba20b3e03e68', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:36:40'),
('0686ef1f-24d4-413b-9963-baecec635931', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:06:57'),
('0691e3d3-ed8c-4a1f-a30c-7d617b3cd3d3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:00:03'),
('06be23bf-1fba-415f-ab85-6a5696e94a60', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:04:32'),
('06cdfacd-eef4-463f-8f61-d1cb3a21c114', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:13:33'),
('06d15193-6eb3-4023-9d33-2fd132a35d4e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:14:52'),
('06d482d4-0291-46b8-bc08-60c81232aa19', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:11:00'),
('06dd5925-a2a9-4e2f-93cb-bb7e2cbb7207', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 15:16:34'),
('06f4dd36-1ec6-4aae-8686-889ad5787c86', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:59:20'),
('070bdfed-2846-44aa-a6b6-94720494bc08', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:10:25'),
('078fd43a-648a-4def-8ac7-e11b220aec29', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:40:13'),
('07d44ffa-cd4c-4968-93d7-a30db046c1a1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:50'),
('07ecbfbf-06bd-43b7-90a0-25e88d9a0e09', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:46:00'),
('07f070e4-81cf-49c0-afc3-eab2f37b276a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:23:36'),
('0812797a-727d-4d9d-b8c4-9ee955e87b94', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:40:00'),
('081af7e8-8344-423b-995a-d8539fadaa56', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:55:15'),
('08316149-b721-41bf-ad05-e6b2dbe840f2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:37:20'),
('0834387d-c04b-4ae9-8ed1-86abdc2c941f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:15:40'),
('08489fbe-6f52-4f56-b72c-52d763577b0f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:52:55'),
('084cbca9-8c74-4645-8482-3847eecac903', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:35:40'),
('0851fba2-6c35-4a19-adc0-f220effd6c08', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:21:57'),
('08523b61-5c6c-43d1-8e8e-130df7a7e81b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:58:37'),
('08881737-04e8-4c20-af4c-1180f14250c8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:40:49'),
('08890ed3-c813-4cec-b914-4f1f67bad1d5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:38:17'),
('0892f8ef-a906-4720-8eed-aa9de74b41b8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:55:05'),
('0894e62e-6f6f-4e36-a6e1-33a1f31a8c94', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 15:10:20'),
('08d74bdd-0d0f-4996-881d-d12c2c8e8342', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:53:20'),
('08d970d9-a337-4a14-bcc8-3839d714e736', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:34:37'),
('08ed5707-0eb4-4b9a-b0a4-fa4843206b45', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:40:00'),
('090157bc-b58f-42d1-adf4-138f39e8074c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:32:35'),
('0914ff56-d9e7-43d2-96d1-9d2edc5c7c7a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:46:41'),
('09205476-ab11-4ced-bd81-f598d0517e28', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:12:20'),
('0935da75-b4cc-4671-a284-312704067bd2', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 164, 0, '2026-11-27 12:14:45'),
('0951dfe3-f354-498b-a3d0-5ff8775dc7c0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:37:02'),
('09666789-05e9-40db-9147-d346dad6f41c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:58:36'),
('0982c9f5-c62a-4368-9e6d-1f1382bc0d07', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:16:47'),
('09a773a7-fec1-42a7-9474-2138e0f2514e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:26:37'),
('09c34124-02f4-496e-a0c9-1ab0f196b9c7', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:48:49'),
('09d0b705-fbd9-4d9b-a643-8eaaa61ea211', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:56'),
('09d2ec0a-7326-4a8f-bf61-e970fd63bfcd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:37:17'),
('09e1d77d-4289-4032-83ae-bc296f3adad7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:42:05'),
('0a079618-7518-4dd3-91a2-ff7de389342e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:57:17'),
('0a17c792-6be3-45f2-a00b-9b423d02b6a6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:11:20'),
('0a278df5-3833-4dea-8592-d23885300298', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:51:36'),
('0a3331c5-1cfe-45c0-be20-f138beeeb031', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:21:00'),
('0a353d61-d204-4fa2-89a0-fadf158852f7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:15:17'),
('0a3db441-4e8d-4078-a473-c39f48c37849', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:37:20'),
('0a455655-71d0-42c1-b2af-b3231d37f2a5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:18:15'),
('0a64b089-7873-4562-aa55-9fdca6e352db', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:17:55'),
('0a65c53c-514e-4543-8013-b5899418f15a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:52:35'),
('0a90cfe9-a758-41e2-8854-8de0b186784f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:11:32'),
('0a9d75bf-1743-4269-96af-afb3eef855aa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:26:43'),
('0aa06314-f781-423f-9264-245e904ca1b3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:39:20'),
('0aa6ea5d-c110-4cbe-a136-0a2d0844996d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:09:17'),
('0acddc7c-a373-4d93-8cdf-b3ef870feda1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 15:02:04'),
('0b0dbd2a-5da0-48fa-b81e-f84047c3d422', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:09:41'),
('0b1439bf-0a58-4c2b-88f6-6a24b8dc5c4f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:38:42'),
('0b3c6878-2194-4917-bdaf-34d7ab7f89e7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:33:11'),
('0b445e14-1ae3-4d4f-8ec9-90936a8ce2fc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:28:00'),
('0b7a34ea-2f30-4616-8554-4ba1b73062d6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:51:43'),
('0b97371f-5a86-405f-b3b4-728772b3a661', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:12:37'),
('0bb00864-6725-4df6-8b89-a0d8f1458cc8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:48:03'),
('0bb3ef9f-be1c-4c76-960b-3643b736287c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:14:40'),
('0be9b51e-239c-439f-a1e2-b6d418c1765f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:25:56'),
('0bfe0038-86ba-4d63-865e-64821805361e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:29:36'),
('0bfe9de8-5b31-4dfd-a4a1-38e8e4b29561', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:36:36'),
('0c24ac6d-d158-49d2-9928-0a2ddf4ac0e4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:20:05'),
('0c32deeb-f9bc-4781-9dfd-a584ad8bfab6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:56:34'),
('0c418169-e579-4e5b-8750-caabc4b94281', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:17:00'),
('0c4ee3a0-7bf0-4711-9c8a-748dd0a89601', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:24:05'),
('0c5215f8-85c0-48ee-add8-eaef503571fa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:13:45'),
('0c53453a-c143-447a-b6c4-ecaa6f12a8ff', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:36:41'),
('0c56edbb-0fa5-485b-bba7-4b08992fe4a6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:41:49'),
('0c58a544-5631-4230-960f-5cefeb74de05', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 15:19:59'),
('0c6c2987-f765-4a9f-8098-042165ceddfe', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:41:40'),
('0ca734c4-4ebf-483d-b618-12443f5916c1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:16:17'),
('0ca9b018-afe2-4b1e-a3ee-e4b912038773', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:53:37'),
('0cd458ca-047a-4f36-9114-ece07b7cd3e5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:05:40'),
('0cd8961d-f12f-4449-9fed-b9f42d2394b8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:07:20'),
('0ce75c77-a568-4e49-bbd5-93067ad53147', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:54:05'),
('0ced3a11-e9de-4211-b498-86db3df79bb0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:34:36'),
('0cf43872-d764-4fe8-a914-74205db77230', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:04:36'),
('0cf81edd-765c-4f0e-b7a8-23f27d8da58f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:45:49'),
('0cfc12a6-ac23-458b-b493-b6ca5902b4b2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:18:36'),
('0d0c9f1b-4803-4db3-a5c8-80d0a622f0fe', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:50:00'),
('0d5aabdf-b2fc-409e-ba97-24be417dbbd4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:46:20'),
('0d6495a4-5f3d-4281-aa86-e991f4a25282', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:27:00'),
('0d76a528-fcaf-4998-9175-f4469f9ca468', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:42:32'),
('0d9ad570-bada-4b19-8235-62a5a689aa2a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:18:17'),
('0da2b23d-0dda-47e6-a010-e7c4882af8e8', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:17:37'),
('0dae5856-c7e2-4419-a691-d105b78f5baa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:39:20'),
('0daf1727-baeb-42af-b1b8-06f70f2e20ec', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:41:40'),
('0de4a382-284f-4c3a-ada4-6daa7886acf0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:11:20'),
('0de7b715-1872-4d1b-a795-a38458cf1ee2', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:53:51'),
('0dec790b-58c5-4624-9d2d-16964920c615', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:29:12'),
('0df4ea43-ebe9-4358-b211-d3fe8f8eecb0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:01:34'),
('0df85f61-fadf-4520-83cc-c60717018993', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:04:51'),
('0e1c5565-662f-4103-a155-03eddc73fc1d', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:40:37'),
('0e585392-dca1-418e-8883-15496c365ebc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:21:13'),
('0e6624a3-858f-49bf-877e-0b0b35b30518', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:34:13'),
('0e99d9d0-2a2f-47e6-b480-2a3839577ce8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:33:34'),
('0ed135de-729e-41b2-8fc8-b1aaf384faa7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 180, 0, '2026-11-25 13:18:56'),
('0f012ab2-8610-4bfd-b24a-5ef0389d5665', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:33:10'),
('0f0d3fd8-fadb-4d64-82f1-3b37afec6081', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:05:52'),
('0f18bd9a-9ef2-4dec-8d77-5c1960832860', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:46:20'),
('0f2d349d-15ae-4faf-b375-9f086edc9b92', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:01:00'),
('0f2f5d74-89ec-4200-bb5f-b3595140ff9a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:51:04'),
('0f4b7caf-d4c9-4335-b1f5-9dcbfa964bd0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 75, 0, '2026-11-18 11:52:50'),
('0f55563c-dbc4-46c4-8ecf-7bb48bbe6dd3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:19:57'),
('0f63ed07-f8a5-4e09-8ec1-8840f69948c2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:07:36'),
('0f8bfed8-2f11-472d-a59f-81bd3a974d08', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:19:36'),
('0f9454c0-255c-4eff-a6d4-f02d7caa126c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:50:15'),
('0fb09680-eb80-4fc2-97c4-998df592c6ce', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:36:36'),
('0fb0e07f-6988-4096-8107-f0efe111e284', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:50:17'),
('0fd41b7b-7844-4256-98a2-d91a173bf2f8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:37:40'),
('0ff457b3-7335-405b-a90b-6106069e5b2a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:52:20'),
('100ba724-b929-42a2-b42a-b2d2bcad1664', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:36:37'),
('101cf1b1-88c9-4034-963a-04aecbff5792', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:58'),
('101e7534-0afc-4e0c-ae64-bb16f0c9f2dd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:10:00'),
('1094472e-f25d-4b3b-b7c3-9aa9708087f0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:06:20'),
('10d6d3d7-49cf-42c1-aa7a-1bcc57407122', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:28:20'),
('10ec40a3-9e07-4c12-bb62-9cd32b524463', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:08:21'),
('10fe5ec6-3092-4d86-a547-0d498eaed803', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:44:05'),
('110a03a9-3a5f-4981-86c5-44664ae0aa73', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:56:57'),
('113f8ddb-673e-44ec-971c-f9db20c074f4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:58:33'),
('114c5146-c981-4225-9aab-5e04447ce8a5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:36:38'),
('1151852b-cb1b-4892-8b9c-20949c7ace83', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:43:37'),
('11712a0b-b188-4c70-96cc-7bdd5fc4aa22', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:39:25'),
('11954cae-10e4-4c9e-a88e-d4950c721fc0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:03:00'),
('119ccaf3-fa86-46af-8dbf-de9f92fbe2cf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:13:00'),
('11aa4e3d-6206-49c1-bb9c-9cba06aa0dd3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:51:37'),
('11c75ebc-0066-4f9a-abbb-b329d10081d0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:47:15'),
('11ecfe99-d54b-411c-a7a9-d6e0e3d91579', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:16:20'),
('1237e9f7-9291-4e49-a6ef-d4b64cc8db14', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:52:25'),
('123f98f0-b36b-4be1-b362-d12e6bdd93dd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:52:05'),
('1251e921-f1a2-411d-a460-10d0e4dc564b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:18:51'),
('126af0f1-5ac0-41cf-9506-5839ac2a3c73', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:10:20'),
('12728f95-4677-4bb2-a221-febae2c05435', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:47:17'),
('127c2299-7a92-44e8-b7fa-7076542b71db', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:16:21'),
('127ffd0d-4f64-4b3d-b44b-28b596ab54d9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:28:45'),
('129e955e-8b9f-41a9-9476-7cb12fbf6826', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:47:58'),
('12c38d3d-3615-4d78-bc58-070f79fc1b51', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:41:03'),
('130e86be-318c-4971-8195-06d975a95d44', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:02:00'),
('130ee2a7-a0d3-44e7-88ef-116e651a7941', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:05:37'),
('1322f40d-389b-4fdc-a95c-c41b9ee7cee6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:40:25'),
('132d6709-eaf6-4f28-b8e7-0376ac2b9bb8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:49:17'),
('13503e7c-2c25-4e2a-a73e-5d80f1222994', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:28:53'),
('13c40207-2732-4900-9233-9580764b60ab', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:57:57'),
('13cfe9a8-13a2-4da9-a685-0acf8bbf0a5e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 15:17:08'),
('13d787b6-8ff5-45f3-ad23-2ea97a301de5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:07:40'),
('14013e2e-09e0-440a-8883-ca7ce9e9ee14', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:51:37'),
('141b68ed-4796-44ea-9fc5-42ebfad48586', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:51:36'),
('1422eb7d-bc4a-4aa9-b4d1-4f46d9300b97', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:02:37'),
('1448d1c5-e7ea-445f-908b-3839adc421fc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:15:37'),
('1457372f-d315-4b81-895b-69af77e2784a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:08:12'),
('146671ca-e175-4ba6-9274-7ac3defe7450', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:32:20'),
('14914eb9-5b5c-444b-b84c-254c20dbab58', 'b892980b-1cca-4c49-8620-6c2823a5f812', 180, 0, '2026-11-25 12:15:35'),
('14c20a14-92dd-4f0f-bdd3-c4cdcaa0ef81', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:47:25'),
('14c66c7e-16f5-4e39-b758-205e68541e7a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:23:15'),
('14da0628-126e-453b-ab54-53629d50e5e4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:48:00'),
('14e4870c-e01b-4419-bc3b-56af6c9917ff', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 15:08:40'),
('14e6eb5c-bacb-43d6-8ea5-1260522c7a66', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:38:43'),
('154658ac-77ea-461e-919e-911b19126972', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:43:00'),
('15515f71-b15b-4ebd-bfef-b7f4c8a4adc7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:01:52'),
('15573f32-80ee-4877-86b7-fc8dcd2e369e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:28:36'),
('156b6481-29c1-419e-b489-2e31cf3ece07', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:41:25'),
('15818a42-05f7-4d29-b771-cfd1f32c1edb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:54:17'),
('1585bfc9-2ed9-401c-bb64-8d5d075a54df', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:25:40'),
('15abf1d8-a41e-4ac0-9c4a-d32cc20399fd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:39:12'),
('15b267d5-6693-4e10-80ff-bf851cb7c43c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:32'),
('15b49ab1-cfd0-4e8e-ae45-b6e5c00067d4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 120, 1, '2026-11-18 11:29:57'),
('15ce5edf-c183-42c5-8eab-2b2550f8bd13', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:02:40'),
('15dc3f49-c830-4f5c-8f98-19273ff6c6a7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:22:20'),
('15ed81e8-9f6d-4e6e-9c5d-6f6fe1acf542', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:51:28'),
('15f813ab-6e72-47e6-8dba-f397e2595179', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:41:25'),
('160bc345-1fd0-494e-a5a0-e3ef2175c33d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:31:37'),
('162a9bf4-a85c-4ed6-90d7-c2a1423a5d43', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 16:46:26'),
('1635b461-a736-48ca-b208-ae8d7838034c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:15:45'),
('164745df-6cd8-4684-a326-1b07bfbb9336', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:05:20'),
('164a94d4-230e-4327-af1d-2c984134c3c2', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:15'),
('1670fe0b-6bc9-4f3f-85d4-9a137e14ed64', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:24:00'),
('167233ba-ae43-4d09-8f5b-90ac31a77069', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:48:40'),
('1675157d-cfa0-4cb5-9dbc-17a75978f9e9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:36:08'),
('16793aa1-b2c6-415a-a22c-904622e120a4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:14:57'),
('16a1e7ba-4ab0-4956-9372-d6f4758abba6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:10:17'),
('16bacf6e-02c4-40fa-b371-9f8f47c7e63f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:52:40'),
('16d3c729-a72c-4867-affb-c89e2a717abf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 60, 0, '2026-11-25 13:21:30'),
('16d472c9-825f-40ff-add0-f02e7eca8e66', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:47:37'),
('16db5019-1241-4117-8c37-13a20e5e5da1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:10:21'),
('16e6bedc-4c20-4982-bee9-98d70f6b9685', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:33:52'),
('16f7dbbc-1ee1-4a51-aa5f-608bf539c1de', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:53:40'),
('16fafe24-7d11-4ed4-a808-5e195d4fd4d2', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:40'),
('172fdfb2-27b3-472f-a75e-0ba65859a4d2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 10:38:18'),
('174282df-8307-4012-a438-b5a17d001be6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:36:18'),
('1746d039-d379-4f46-849a-3db5527ced34', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:35:21'),
('174ffd93-1875-4c21-9e43-adb5f159c188', 'b892980b-1cca-4c49-8620-6c2823a5f812', 47, 1, '2026-11-06 18:13:05'),
('17a9dd3d-1534-4a37-a21a-177a2179c88f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:56:37'),
('17b4e4e2-a33d-49aa-b98f-10fb82fa9bc4', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:52:37'),
('17bd86f1-e75c-4d77-beff-32e78fda9b18', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:02:17'),
('17bdc49e-7fb3-402f-acd9-dfb41a2f9efc', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:46:21'),
('17d8e1fe-c448-4672-83a0-a071d6d7f0e2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:13:05'),
('17f48ff4-b371-4513-9760-6583b511c534', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:57:57'),
('17feac4e-ed22-4a52-bd81-41fedee4d51a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:55:29'),
('182dc2fe-d22a-47fe-8158-c14e1dc21192', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:26:29'),
('184c7b35-beaa-4a16-b459-d5501359f9ee', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:40'),
('1870fc6a-e91a-43f5-954e-ad9aade1f1f9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:05:43'),
('18731c53-3f01-44b2-85a7-63979c21310a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:13:36'),
('18aa7b00-1045-437a-a163-0739b1ed0027', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:10:45'),
('18bc059e-90b8-4c2d-980a-6dd706951a63', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:32:29'),
('18bcf3cb-bd47-4709-b700-06aa551d54f5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:29:09'),
('18c159f6-78f6-411a-a9aa-9718c1c6ce5d', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:26'),
('18cb4881-56e9-4134-8f10-b0c0830704b4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:21:37'),
('18d02f62-4edb-4d15-8f2a-028d47742932', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:32:40'),
('18e0ef8b-3d18-4c4f-aa8c-6c3f33a05be7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 13, 0, '2026-11-27 12:00:18'),
('18ed16e3-ae30-4954-a502-cbba46544e4c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:39:40'),
('18fc8f79-fe5a-4acd-9254-5791ba1112ae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:29:55'),
('190139da-66b2-42b6-a3fa-bbab9a7ee471', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:56:40'),
('190a0cf4-fdfa-47f6-9284-80d27d9eceb6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:40:57'),
('190dbf7f-da66-41c4-bd65-193718c72b5a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:24:40'),
('190e8dda-a6ef-4072-9710-b1241d6034e3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:16:41'),
('1910a1a4-f602-49dc-a705-b1727c382fa5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:41:00'),
('19128705-143c-4022-b1ed-a37b11103779', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:47:53'),
('193a5901-c216-47ba-b6f1-5650148a2afa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:13:00'),
('194051d8-b2c4-4ddd-b9c6-f11fb7524287', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:01:20'),
('196621d5-8848-41a2-b61e-030fb2266f95', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:41:53'),
('19adbb97-310a-41ce-ac8d-84061269374f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:36:12'),
('19d4e336-1bb6-4db9-967a-bdab4ebe517e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:27:36'),
('19d79a67-a368-45cd-b479-6e99eb79d99b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:04:22'),
('19dcdd6e-833e-4830-b408-2a564a623cc4', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:24'),
('19fdb297-fc5f-408d-83ce-a5106e329af1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:04:36'),
('1a0c4d4b-ecbd-4342-ab7a-f68228c7fd58', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:25:20'),
('1a146f04-8f90-4613-8920-a8247e8984b4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:42:20'),
('1a1735e8-0d09-4e51-a539-ba1cf0fbcac0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:32:36'),
('1a410cb9-5d34-45cb-9b48-7817601672c0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:43:37'),
('1a4710cd-b240-4134-bd93-d80a2384c985', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:50:40'),
('1a5aca8e-62a8-498d-a18b-394c656b4dd8', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:32'),
('1a6dda11-bb2a-436e-9c83-47703f2c9f55', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:38:36'),
('1a8046ba-270b-4c68-807e-6df71cb728c1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 23, 0, '2026-11-25 11:47:43'),
('1a8cbc6d-8cd1-43ce-8613-377584fea8f3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:08:52'),
('1a9ec3cf-7ccf-4ad5-b0e1-11a19809a02c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:34:32'),
('1aa198ab-880a-4121-8cb9-d99afbd8843e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:16:57'),
('1ad64d9f-48c5-4bd4-95d5-2c2211f1e665', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 12:01:49'),
('1ae1bd64-9a9e-4c61-b158-a5124e0cf31a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:01:29'),
('1aeac8fb-ef01-48b1-8bca-f1edf606548e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:23:57'),
('1b0600ba-2b38-48ec-bf83-dfd6885987c3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:34:46'),
('1b3c1976-ee65-4f4d-9dee-2f63067278f9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:04:57'),
('1b52a490-fc0b-4fce-8ab8-425406cc97fa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:36:32'),
('1bc8d777-3109-4237-a5a3-250bb5dd41ad', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:51:36'),
('1bd26684-f3e4-46b0-9bde-f3e546dafd31', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:58:37'),
('1bd7c786-b27e-49d9-acbe-65d88122156f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:54:33'),
('1bd8ded2-968e-43b4-b5bb-9199800825e1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:11:45'),
('1bde2e61-dc78-456a-beb5-6448ba5b45c5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:35:05'),
('1c19787d-8845-4bb7-be74-5da5a069a74d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:31:35'),
('1c2f2ec4-e201-4f9f-931b-9bc6abc57374', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:39:50'),
('1c30d884-bafd-4ebc-9543-c481257140d4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:52:36'),
('1c75dbf7-40e5-4592-8da6-26a10f638a9a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:56:13'),
('1ca8702b-896e-4026-8493-aef73489df36', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 18:22:24'),
('1cbd915a-9622-4973-97f4-36f045e477e2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:51:35'),
('1cc15a22-b5a9-4193-b6ee-f12aa48a4de4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:10:37'),
('1ce1bd28-c7c3-44ab-a83d-6086f1b3a122', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:59:17'),
('1ce61712-01b2-48ed-ac7b-886cbd2e53a6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:37:05'),
('1cebb744-4f98-4b93-8972-01274cd72957', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:42:36'),
('1cfb554a-d297-4418-8109-2798c2cbb98c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:51:09'),
('1cfc5bb6-bc5a-4532-bbc9-c9ce502fafba', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:14:25'),
('1d02369e-8749-46a2-912a-d035ce5c5fb2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:50:05'),
('1d1ed577-eb82-43cd-80d3-df1799f6b3b6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:09:57'),
('1d33da99-f1b8-48cf-a4f8-d81c46f5e936', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:47'),
('1d439305-0774-405b-b29c-0ffeee0dd55c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:31:20'),
('1d511c04-0699-42be-be18-d7b4aba8a5ec', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:20:40'),
('1d5564b2-0e4e-4eeb-8ed6-c674f12dad59', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:10:08'),
('1d592d32-3634-4bbc-b8a6-4e6e13324cc9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:43:20'),
('1d5ccbea-6f43-4058-967a-132ff102cd7d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:54:51'),
('1d62f6a2-19ab-46f8-90b1-cb0b4f2b0b32', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:03:36'),
('1d6fa28d-4114-412a-84a1-493e53b07f2b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:45:40'),
('1d72182d-bff3-4301-acce-39461dd72e72', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:53:00'),
('1d76dc3b-2aa6-4254-b0f2-a5fb580ae0a4', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:01:07'),
('1d7a8165-cc7f-400f-a0c7-f9eafc521827', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:32:55'),
('1daaf5fe-ffbb-45f3-836b-1d84361dd64c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:16:47'),
('1db7d4d6-5abf-48a0-a452-dadb38353d3e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:29:00'),
('1dbd0ac5-27ef-4ec3-86f6-e9af77d92009', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:14:45'),
('1dc3e8c0-846d-47b0-9278-96d2ffba88dd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:14:20'),
('1dc4afae-ccb8-482e-96c9-fab2de5ae927', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:51:49'),
('1e2722c9-4303-4ace-93c4-fcc5f479243d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:50:15'),
('1e33555b-48ce-4676-ac87-2c8f53edd911', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:20:48'),
('1e3f4bcd-90e6-47df-a9f9-3c00f5521ca2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:40:22'),
('1e615023-c284-41d4-a2ee-f84390397826', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:05:11'),
('1eba8a1d-ba76-4aa1-ace7-a116638bec51', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:14:43'),
('1ef0bb8f-06d1-4915-aacf-9b28f761b94f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:57:37'),
('1ef5748f-3941-4004-acc2-11f3e360de13', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:11:17'),
('1f047382-0a7e-4bc9-bb9f-3002c70001af', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:56:40'),
('1f0a6596-fe01-4495-acfd-cd6c74c3051f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:27:29'),
('1f0da987-3c3e-429e-b9ae-41531b6a10e8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:59:31'),
('1f43de05-4b71-47bf-ab41-dc7f276eaa8c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:12:00'),
('1f49b811-b6f2-4006-8074-415cdf152d5b', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:34:37'),
('1f4ed72b-05da-4255-9c21-e7158d536c24', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:53:48'),
('1f52c1c5-a8a4-4fe7-847e-1a7f587448a3', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:15'),
('1f71a708-528e-40e2-9877-428a63097c19', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:46'),
('1f97a3e2-d252-42ed-9f68-bb1d5afc2805', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:39:02'),
('1fa0849e-05da-4b62-8478-296ae9a175ee', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:33:20'),
('1faabe43-0353-48dc-8ea0-668f3d7aa3e3', 'c590d325-670f-4e86-a10e-3d68adf53084', 7, 1, '2026-11-04 11:03:11'),
('1fc6a102-04fa-48e6-ade5-755fdfdfa678', 'b892980b-1cca-4c49-8620-6c2823a5f812', 30, 0, '2026-11-27 12:15:14'),
('1fcf81c8-f67c-45ad-87db-0544e99d2014', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:03:40'),
('1fd33311-1744-4e7e-bcb2-808b126131ed', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:52:49'),
('1fea403a-b5a5-4012-95bb-f9025579296b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:38:57'),
('1fef3c81-a813-45d7-86da-d593dba57de9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:51:20'),
('200c71c9-3cde-428f-b513-7e7bd93b7b8e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:18:36'),
('201b7ee6-7b1c-4c44-b8d6-24e8f55d970b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:08:37'),
('20550b8c-b7d4-4317-8003-2ffe9cef35e5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:48:00'),
('2071384a-b5b2-4b6c-914d-42ce673e7e09', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:02:36'),
('208f2461-4d9b-486b-ae15-52a8aa16a949', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:06:37'),
('20c5b4c4-47f9-4852-b52c-3acfb259fe39', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:47:40'),
('210cdf8d-1594-48b1-ab47-48e104e45bb1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:14:40'),
('2114f5b5-2b0c-4148-bde8-1fd49e4ca507', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-27 12:12:06'),
('21286189-1b7d-4c41-bbff-b9571cd78c5f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:51:05'),
('213d340e-6c1e-4caa-ac28-94bd21ef6f4e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:48:02'),
('213f16de-7d00-4121-b2fc-6715687c98f4', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:40'),
('213fce1f-903b-411c-98f6-a87e0ce8dcb3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:53:36'),
('2147a87f-2681-4f18-b0b7-fdb4feb23aba', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:29:36'),
('218dd369-44c0-4b86-8f7f-cd91de05ff6e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:11:00'),
('219f3007-2710-4b00-b38c-0095832d04ea', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:01:40'),
('21cdbc28-5e0a-4678-a106-698dbce4eea3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:36:09'),
('21e27558-79c0-4831-8791-d49e1137dab5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:31:36'),
('22082f67-eebd-4060-8058-72a02c9250e8', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 16:27:51'),
('2235f325-379d-42be-9c19-ba4853bafa77', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:29'),
('223e647b-caaf-4a5f-9178-bf5de8385a69', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:36'),
('2259bf4f-4c0b-4305-a9fb-c5c2fa938b21', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:31:57'),
('2277d3ee-9127-47ff-8f9d-a542681cffab', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:32:39'),
('229e3773-fe97-4029-9425-3703d172cc7f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:41:12'),
('22b70bea-97e5-404e-b201-415f4a5c4793', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:30'),
('22b8fae1-c439-4d55-a7c1-e4ecb8f9f085', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:40:13'),
('22bc5cbe-3780-427f-9466-4936e8a6ee09', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:50:37'),
('22c2d7e3-9571-4946-8914-049e6f01fcf3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 180, 0, '2026-11-25 12:33:35'),
('22c8a127-ae0a-494a-a9ed-64b3e7f9077c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:55:20'),
('22da0868-4d7a-447d-81d4-aff6b4ed22bc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:47:34'),
('22e03180-825c-4922-a06f-2966a36b506f', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:43'),
('230be4a4-6499-40e5-b402-b9efa749a0b8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:19:28'),
('2315cedf-3823-40ec-b2c7-969b9d6d9379', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:42:40'),
('2326abe4-b1eb-41e8-a94c-cd90cea42ce5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:03:36'),
('23304736-80a1-4e76-9fbf-44490b390140', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:47:05'),
('23444998-75ec-4e12-8958-64c196d91f3f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:39:00'),
('2399f35f-465a-44f0-a854-da4a90ccb0b1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:01:31'),
('23cc2b41-b8ae-4d2a-9a7e-c5f42c213050', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:22:36'),
('23d74085-c425-4c4a-bb16-e121be4f0a8b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:20:29'),
('23f17483-6457-470a-9c12-c9acf64b8caf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:51:33'),
('241cb506-c4ec-4bf8-855e-7babce3682d4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:55:40'),
('242d6cf8-3bf8-40f7-8b0d-50549fe6ad99', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 15, 0, '2026-11-27 12:10:21'),
('24513b78-82e8-40f2-8f5a-755e7449086b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:46:05'),
('245f7765-07d0-4ed7-9790-cc664b7aa89b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:14:44'),
('2490b829-48b4-4f64-b6b9-1296b48c2a28', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:52:00'),
('25065908-7a74-414b-8030-1513c4ea1a67', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:09:40'),
('2516ad80-4a03-4d37-9c51-776f2d951d2a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:58:04'),
('25225917-424a-4827-a4b3-4a3919a61f57', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:04'),
('2535062c-214f-4cf9-88d4-eb688dfd3164', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:56:40'),
('25415e67-03e6-44b9-9f4b-87a554ea4393', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:03:05'),
('25746b9b-62fa-4fe2-9002-9942b2197c5a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:35:32'),
('260fbfdc-bda3-4c2e-8b77-43f7497093e7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:22:37'),
('261696dc-243e-455a-bfe0-3931406d1c6e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:19:17'),
('261d1059-201e-4452-ba02-98e02dcae26e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:45:40'),
('26322b8c-e816-4eba-ae3b-6a3b886faf47', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:16:20'),
('263b2190-9ecd-4aea-942c-2d7e5f6a7098', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:02:25'),
('263dfd94-93d7-4abb-ba76-4d9b9fb674cd', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:31'),
('267cf640-eac9-4dac-8853-f7303698f707', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:33:57'),
('2682fec7-f434-4946-8743-b80b3c17c69a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:45:53'),
('26ce636c-8261-4eca-a185-ae8457b7ae42', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:40:55'),
('26d63281-a005-4aa6-8107-0c1aa2ec6b1c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:13:09'),
('26d86718-ebc0-4091-9d16-f32e7c6e687f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:39:57'),
('2704e538-bb69-4b9a-ae64-e477c448929e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:11:34'),
('27069ef0-723c-4325-9842-afa30fd294d5', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:38'),
('271fa39e-1dd7-48c2-b26b-217d8d6bda62', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:03:20'),
('2725e577-e879-4ee8-8608-e81215b3f96a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:30:28'),
('274a77c4-f7d6-462c-b69e-850b571857c1', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:27'),
('275c3f27-982d-4227-a851-62cecac825af', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:28:59'),
('2766fc34-ca0d-4857-995d-1933f3ecc118', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:36:40'),
('276a8c06-4074-4199-9a91-e5ff7f92d87c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:57:40'),
('2775db1b-3708-4686-b1d0-3c6906caa363', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:06'),
('2793e597-054e-48d1-9103-307361a5555e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:44:20'),
('27948f4c-5d84-48f8-b811-04b9b1b154b6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:38:40');
INSERT INTO `progresso_leitura` (`id`, `biblioteca_id`, `tempo_leitura_segundos`, `paginas_lidas_sessao`, `registrado_em`) VALUES
('27d170f2-e58e-4bea-8b7f-ed1e1bab572a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:45:45'),
('27e1f7f3-29a8-4886-8b6b-b0b062ba7888', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 17:04:46'),
('27fb8115-4791-4268-b662-fb10c9d5efab', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 10:53:36'),
('27fedefa-1bb5-4002-87c1-73a89cacd29f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:31:56'),
('2805e2b8-2512-4698-ae47-fd2f7859ee38', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:30:13'),
('2807afb3-2ce3-4d71-98c5-a8980da0a601', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:20:44'),
('283009dc-9bc2-4e2f-b6e9-9431745b73da', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:27:37'),
('2839e657-130d-49b1-93a5-032287097212', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:34:01'),
('283cc6a1-b162-4256-9dcd-219fc2f5ffa5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 59, 1, '2026-11-06 17:07:22'),
('28485603-6d6e-41a5-9c42-1f8d3cdf3250', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:55:09'),
('28549278-5114-42e6-8e42-8453b99f8124', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:30:00'),
('2855e568-8937-4d3f-aaf5-9aefa482e851', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:44:08'),
('2856fb30-649f-40b2-8d3f-9f130c074921', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:59:36'),
('286f8191-1689-4129-9c64-54dac37672b9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:02:52'),
('287071ad-8d20-444a-a27e-08d50f73a089', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:39:00'),
('28898ee8-a260-4246-8874-dbb11ca88bdd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:33:15'),
('289551e1-3d58-482d-b4e4-4cc4861a90b4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:23:36'),
('289ba40c-3cfa-48ba-95fe-f7da11066491', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:52:29'),
('28a904eb-7c70-4f7d-a7eb-4a2335339983', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:02:12'),
('28bdba8a-e340-45fb-a9c4-bb2bc5b4cfa0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:04:36'),
('28ec8c04-f518-4a06-8e80-d957119d3a15', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:25:15'),
('28f7dd8d-cbc0-4dd1-9882-987525449d40', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:30:37'),
('28fa560d-22d8-4803-b824-a83433151250', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:41:33'),
('2905c6d7-2904-48d7-adea-c58c6a7dcd9e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:54:00'),
('292aeebd-cebc-4cfa-8692-397c1f70868e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:32:20'),
('2931f65d-eef2-4708-b08a-4d656e5b8feb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:53:37'),
('29597349-0595-4c07-9b2d-f99d44da41f4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:00:40'),
('29773b7d-e578-452c-ab5b-de023290df64', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:16:41'),
('29b55dd1-9b70-41f6-97ce-eacd22b6a524', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:34:00'),
('2a0da6f7-b5d5-4c4e-800c-0cefb504bc9e', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-18 11:54:28'),
('2a31849f-9490-4b67-8ca6-0c9fbcf5bfd5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:45:29'),
('2a4129f4-aff1-4461-aa63-e72857a7a20a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:18:57'),
('2a74aa84-838c-471c-9546-46cf26485d34', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:10:37'),
('2a8d2672-4ca4-4979-b340-73cfceed004a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:40:20'),
('2ae11503-ec0f-4148-b032-d7ab8577cf13', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:25:55'),
('2aeff6ff-2743-4a7f-aad4-b80f67f52e51', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:47:40'),
('2afc8794-b204-4ba8-9b3a-da9709c3d8ec', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:50:36'),
('2b00364e-09d3-4b53-a178-15b9d78df3c6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:11:49'),
('2b338ecc-6c64-4b4d-b4e2-a383183e50ba', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:11:12'),
('2b6cb251-703a-41ce-ac41-a16e7f46b32f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:00:36'),
('2b79fb2a-fee7-42b9-84aa-bd4e7b60dee4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:52:13'),
('2b7d04f5-0fb4-41b0-a168-fb69e47c8031', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:09:25'),
('2bd403f6-13a7-403f-a568-c3a68cf049e1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:33:55'),
('2c24067a-e453-4b19-b587-d18689f4804d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:37:00'),
('2c5ab31e-027a-455f-a5f7-4a01ebd85bbe', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:36:12'),
('2c8485b7-3930-4c12-b0b6-84999cc2badb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:03:29'),
('2c99bbaa-d573-476c-8283-5b254f7b61ef', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:40:24'),
('2c9ac192-b9e3-4548-a3f5-ed6c12ef8c4c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:38:00'),
('2c9d68fd-a0f5-4959-8204-d26e111a20ac', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:20:37'),
('2cb618da-ba78-44e6-a7ee-3971b14fc8eb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:40:17'),
('2ccf8c47-ad5d-4cc0-86a7-4631a98aa615', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:49:13'),
('2cf66d71-24ee-4cbe-a3fc-3c3be6577a92', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:07:01'),
('2d03f7dc-6444-4334-8e3f-d4263ba6368c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:16:00'),
('2d1382f8-d1e4-4381-a9e6-7a9fadcfc945', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:41:01'),
('2d25d1f9-8b63-45d8-806e-754616587228', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:26:15'),
('2d2dd49b-f229-442a-9fe4-5964373b348f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:35:00'),
('2d665d5c-5f6c-4e2d-9b04-34e88b5b407e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:52:20'),
('2d9838a2-7772-48b1-86d1-c52f804413d6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:28:36'),
('2dc4fb7e-ef72-44d5-ad4b-2fb42c3e62f5', 'c590d325-670f-4e86-a10e-3d68adf53084', 27, 1, '2026-10-23 13:48:56'),
('2dc849d1-f356-410e-9f42-29c4e54d1888', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:12:41'),
('2dcb4bfa-e630-4a8d-9e50-1288d6914048', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:25:00'),
('2ddc5c3c-cc34-4c0b-bcee-3a3c63856c88', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:40:21'),
('2de564c9-2f08-4c75-b2ea-87af27afca5b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:30:04'),
('2e28967b-e2b1-4e9a-8d26-9af2aea8c554', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:30:05'),
('2e2ef321-3f38-4723-a858-d1c475f456b8', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:19:37'),
('2e3ae1e1-a156-4987-a14e-00b86cdece0a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:17:25'),
('2e423109-5945-4bf8-800c-8fbec30044be', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:24:15'),
('2e5cba82-43fc-4dc1-980f-faada7845b4c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:35:37'),
('2e7173cd-3e5f-4003-ad8c-e56bed2cb1bd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:53:55'),
('2e750bf5-ab08-4611-a150-433aef651292', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:54:00'),
('2e896cf7-0e25-44cc-8049-0f2af6f7db76', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:26:49'),
('2e95aef8-cb2f-4d57-9214-eb69cd94689c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:06:36'),
('2ea26180-12b2-4f90-8b4e-4c3c6967c83f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:38:25'),
('2eca68ab-5c57-40db-9dec-64c697e4cb87', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:15:45'),
('2ee3c6e0-c0de-40e4-bce5-d12c2f267293', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:48:29'),
('2f3006ab-1784-486d-8b5c-af88036eb5a2', 'e120e6ac-22be-427c-ac95-12a05429df03', 0, 1, '2026-10-21 18:23:53'),
('2f4c32b4-73c4-4e1b-9e93-0c1af5be8756', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:50:05'),
('2f670d91-7349-44b6-9650-19f6b7eb4955', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:09:50'),
('2f969050-5e19-4353-9d12-905c0c3d9f6f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:48:28'),
('2fa655b5-9d0c-4aec-afac-ab4151c3c048', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:45:00'),
('2fefd2c8-7712-4040-8122-936371edba15', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:38:37'),
('2ff7b79b-8bc0-42f5-8513-55ff652fc4ba', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:16:23'),
('3011cb57-5d5c-4c8c-a54f-326fd55e5517', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:56'),
('301f4339-6383-4d28-8a61-fff397ee0a50', 'b892980b-1cca-4c49-8620-6c2823a5f812', 22, 0, '2026-11-18 18:01:36'),
('30378aee-d27f-4c2e-8d40-2f92700f8de1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:15:24'),
('3062ab21-d3ba-401a-ba82-453871e26f95', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:04:40'),
('30b93a3f-d307-4068-b4c1-1aca6e226a80', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:13:37'),
('30f06cd6-b5b1-4075-9df5-7e54d86904c7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 14, 1, '2026-11-18 11:45:49'),
('31021400-99e0-468b-9d25-f90246374621', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:52:37'),
('311366da-e8b0-49a9-89e8-ffe905d724a3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:18:35'),
('312f8319-22ca-4019-85dc-0ddc1d89c57c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:18:20'),
('3134a5eb-1fec-4693-88ea-f3efc07227bc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:06:32'),
('31362af1-373e-42fe-97db-441c4dfed213', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:49:09'),
('314b576d-f7e7-4daf-b067-6109be9b0ace', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:58:13'),
('31643d1a-89b2-41de-8560-99bad7c83076', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:17:21'),
('317d9787-b957-48a5-9bc7-1110e3d58f89', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 30, 0, '2026-11-27 12:12:27'),
('3196533e-b79d-4bba-8ee0-1c0d21e10da7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:27:20'),
('31990099-4ea5-450b-b5a2-511369896715', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:12:37'),
('31c7dda2-29da-4750-9718-53892d1d74c7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:21:37'),
('31ec23b1-7021-4a5d-974a-019a495451f2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:27:09'),
('3204768e-4d84-472c-9617-718dfa93b0f9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:45:44'),
('3204f82e-7cc1-479e-8b51-aaee7bf54a03', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:36:20'),
('3219c7e2-0aef-42bb-925e-cae188640b38', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:26:22'),
('32275fa3-851f-42e4-a9cc-fcec5025ea68', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:31:06'),
('322ac4b8-1238-4c49-b770-ee3b38cce59c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 17:04:52'),
('323b9c24-cb96-4318-b9b1-5b082e741f40', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:26:45'),
('3242e82f-0fe2-4215-b1d9-eb266455ddbd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:32:36'),
('326a6507-6459-4039-828c-15cf8e58d281', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:33:12'),
('3274bb93-8983-4e75-b3af-f8bbe44f57af', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:04:52'),
('3280e76b-9242-4e82-9dd7-abded67f1a4f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:53:45'),
('32d41cb3-2909-4a0f-a9c4-9973a041c85e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:52'),
('32ff4fd3-dacd-4af0-8fa4-f829d9883c56', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:42:20'),
('33134b60-e3ff-47af-be74-73c4198b7675', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:15:00'),
('334f0cc9-439d-4866-9389-552a16dfda33', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:13:42'),
('33c56dfd-61d4-4de5-b6a3-a2f73c9afd99', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:01:46'),
('33cbb822-6f5e-4fe5-a492-1f299f52c886', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:39:28'),
('33e8f8ed-6ded-40a3-a875-c2966094174c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:08:37'),
('342c8dd5-7005-4e40-b011-22442668d59f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:47:49'),
('3431d6c3-b149-4d23-9eb0-608aa5ddac03', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:33:35'),
('34387fe5-af98-4abe-87b2-3ce3fa7b5f6b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:28:17'),
('34407dc7-bfa8-4501-ae4d-8dba0298f6c5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:32:55'),
('344ebc3e-b678-4f6a-9a2c-156c3afd42b3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:54:53'),
('345cb35d-4ef8-4e2c-b38a-3c95749c2d5d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:22:42'),
('347f405b-db3a-4839-8631-427b2dfc18e4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:56:17'),
('34b027de-3911-449d-a3a4-735b6665bf53', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:47'),
('34c7545f-5d83-413c-b11b-582bbd2df387', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:40:20'),
('34e76267-5c3c-4ce5-b57f-6fdcedad650a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:40:36'),
('34f85bf6-0a2a-4902-8e35-ff261772cb03', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:10:00'),
('34feb629-7dc2-42c2-a59b-a7ed7fb6b1fe', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:50:36'),
('3503bb5a-4dc1-4b90-91e5-83ae83963000', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:39:42'),
('35243e05-cc33-44bd-aa35-119c3b0241fc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:09:37'),
('3527a5c5-2072-465f-ba77-cfe7718ed42b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:46:20'),
('357c8585-ff9e-4660-b6b5-d0337a9a4339', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:25:25'),
('3586c0e9-9ffd-4510-b8e5-fba908c6c279', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:41:09'),
('35ba11a4-b4b5-4ba2-b670-8770ebdf681b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:33:50'),
('35d93fe7-477c-4e83-8ef1-dd815b7e12ee', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:49:45'),
('35dc4b94-e0b2-440b-a550-e91f72839835', 'b892980b-1cca-4c49-8620-6c2823a5f812', 3, 0, '2026-11-25 11:37:49'),
('35e05fce-185f-4d58-94fb-e06bfa2275a3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:55:49'),
('35f048e9-2a8f-4c83-bd63-a98a3f70a596', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:30:43'),
('362bb963-08eb-43c2-8158-8a27944f0a11', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:00:36'),
('3644d708-feea-4246-8988-991d9273777f', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:39:37'),
('36629ea0-b329-4d2c-979f-3742163032ec', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:14:17'),
('3664744d-1c46-4bc7-a5f9-e1124b376863', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:59:40'),
('36785151-ea76-4ffe-af85-71a31bc2831e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:19:25'),
('367e2ffa-e86f-40d1-8f84-acf2c7528083', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:07'),
('36a28d07-85d9-446a-970c-0104c95bb99c', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:48:46'),
('36afacb8-955e-461f-9c2d-4aacf03a9da7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:34:00'),
('36b5dfa3-7434-48d0-888d-05892aa275ee', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:59:48'),
('36c18cbe-d164-452a-8efc-3f3b64255ddb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:24:20'),
('3708e901-1bf3-4847-bbda-0cdab43f4020', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:24:40'),
('376224f5-204f-4bcf-83f4-77dbf92e8c6c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:01:36'),
('379f6139-f4d8-4e31-bc41-825e4ff94273', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:50:29'),
('37b42452-ab9e-41b5-97d3-2c293f2e8932', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:19:20'),
('37c4182f-3251-4f35-a85e-2773d1f12fd0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:19:00'),
('37c56854-85e4-494b-adde-27781b4700b0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:30:37'),
('37cbd30d-2f09-4f25-9d9a-625b50bfc6cf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:19:40'),
('37cbff09-a6cb-44cf-8843-bca05c46b00f', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:40:05'),
('3814a866-9d69-4143-96b3-2846f22486fc', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-18 11:54:08'),
('382bfe95-08ef-46f3-b233-4dafe89cefb1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:54:27'),
('3841439d-bb5b-4357-92af-44fdb8da1739', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:50:29'),
('384ae74a-ed73-4757-9e86-78d79df1b70f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:28:00'),
('385c4b53-7359-42e1-860b-6e4a536e3d95', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:48:36'),
('387398ec-29d3-49cd-a1e0-bb162b44f824', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:45:00'),
('387e467f-70e3-4aa8-a3b9-ba826640cb67', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:09:45'),
('38902ba2-f23c-4beb-b817-84b5f15cc0d6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:02:37'),
('38a6d1fe-23aa-434b-ab38-91beaac98cf8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:21:35'),
('38ac1ad4-fcfa-42bf-b67c-534884ec26cb', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:10:03'),
('38c8826e-35d4-470e-842b-89b99092b0fe', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:19:13'),
('38d18e9d-46c7-4e97-b870-1aee478011ae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:08:41'),
('38e52816-b47c-45e5-92fd-dced4f598c01', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:34:58'),
('38f6ed8a-1873-4b96-8cb5-c52e37cc95f5', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 30, 0, '2026-11-27 12:11:12'),
('38fcb18a-8d51-463f-bdab-f906f3c537e5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:50:09'),
('391128c9-0f3e-47f5-8d4c-577ee1d10783', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:15:20'),
('392afe72-5eee-4c89-aa3c-3acdfb9c8806', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:43:29'),
('3936862c-11ea-4639-adf3-859d3078c5d6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:35:46'),
('393a90f8-038e-4f9b-b33a-ea7f63a29282', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:37:37'),
('3949956a-0e5a-476c-8b15-f5f0276a4104', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:02:36'),
('394b0969-e236-48a4-a297-706b60b38233', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:48:37'),
('399c260a-8b74-4d63-90aa-9bade7aea78c', 'c590d325-670f-4e86-a10e-3d68adf53084', 34, 1, '2026-10-23 14:07:37'),
('39a24319-df48-4627-b4de-74ee3ed3c065', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:36:13'),
('39b4b8f5-4991-4c80-bf19-5273ca26d8ea', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:26:20'),
('39cabe4e-b91a-4888-a20e-f7659d1eff89', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:24'),
('39f4f4a2-e262-4154-aa55-f10b39393a6a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:53:33'),
('3a141217-8779-442b-93ef-d3257f412a26', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:14:37'),
('3a1a08e5-588c-4a40-945a-ceacf8ba5fb4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:46:37'),
('3a20e617-c5d9-4803-9903-fdcab20582a4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:50:35'),
('3a3af5f8-e64d-4cfe-846d-8e4bb26a45e5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:06:36'),
('3a408bb1-1020-40f2-a8d9-3bf0ccdb56c4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:33:40'),
('3a41f0ed-e33c-44f6-9449-dab3a45ab8a2', 'e120e6ac-22be-427c-ac95-12a05429df03', 5, 0, '2026-10-23 11:07:01'),
('3a4734c4-2da6-4ba0-af15-d691b4d8e3cc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:35:17'),
('3a67f3a8-2a22-41fc-be4a-775b6dd6b94f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:19:00'),
('3a6b9bc0-4762-44da-bc28-9b4fc887a1a2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:59:40'),
('3a85b361-e42d-4570-98a6-e84f57d0d9b7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:52:15'),
('3a8dcda2-7506-4d6e-a77b-e9ecc39eacf4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:53:33'),
('3ad806d3-c0b7-46b6-b2c0-2627cfa4d8be', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:17:17'),
('3af338d8-2dfb-4f37-9d70-4028c9f6f1c9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:12:25'),
('3b015b32-357f-45db-b7a1-7fc59f913462', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:33:53'),
('3b371591-3c36-43d3-aa10-f81e080285d7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:07'),
('3b49e23e-aebc-48b3-934c-12d42cffd167', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:51:47'),
('3b524e95-1f65-4f37-97f4-0cbc63533f40', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:39'),
('3b5f7b21-3b99-4920-8077-8899cfe6a229', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:23:36'),
('3b77fe5a-b316-4de5-ae5e-84d0436dc181', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:29:37'),
('3b997ba4-ef1d-4edd-9077-7b7904d81433', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:22:40'),
('3b9a62a0-2594-4ff4-be7b-6651b18a9b6f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:29:37'),
('3baf6290-dd9d-45c8-b6e1-915ba255d1ed', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:35:09'),
('3bb413dd-4473-43ea-a7f0-b279e930e839', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:38:45'),
('3bb5a900-3f9f-4033-b5da-8a8839f7f42e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:47:00'),
('3bc4446c-5fd2-465b-8a82-55881e4aef26', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:55:57'),
('3bd13bd2-3d88-445e-affd-a00e5797dc5f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:46:17'),
('3bf1cc81-5abf-475c-8f80-21094814e79c', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:40:40'),
('3c032e50-7dfe-40d4-ac5d-a8aee7258f11', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:06'),
('3c0cc24b-2253-4a35-8761-4dc22b9827d4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:03:20'),
('3c0eed09-7347-4530-ac78-390dadcc1acc', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:30:37'),
('3c27eabc-b2ee-450d-bf60-d78fb1da5aaf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:40:37'),
('3c2a4ea4-0def-45ac-bbc9-dd7d1c449a59', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:51:39'),
('3c2c374a-af8e-4f21-8073-d8cd37f7b8b5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:20:20'),
('3c3a31e6-d907-43f7-9cf3-d859cfb33ea3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:47'),
('3c565c3b-35d8-4253-8b51-db40a0c7db2e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:05:41'),
('3c585f17-8e94-41fa-a9ae-1a5962b199d3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:01:37'),
('3c5b016d-617d-4de3-a9f4-e5e31d1fc355', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:39'),
('3c6fb07c-1085-49a9-8aa6-e23d51295e5e', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 40, 0, '2026-11-27 13:14:46'),
('3c7ef3b8-4197-44e2-8470-692e489ff8f2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:45:11'),
('3c82ca49-d5f3-457a-b2df-5a4097697466', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:04'),
('3c9781ec-8f93-4d91-9afe-ddd63ee977c5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:51:37'),
('3cb37edc-6fa4-420a-810d-747ca8616856', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:46:40'),
('3cbe16d7-eedd-402f-a99a-bc992dac2c77', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:36:37'),
('3cd72230-b850-4f32-a6b9-60300625e0ae', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:53:33'),
('3d001724-f8c8-40aa-8c31-1757fbee6f9f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:36:49'),
('3d2c9cf5-d1b3-43c8-a6ea-2acf0bc6fbaa', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:14:02'),
('3dd379a2-9208-453a-9816-c1ca51c248c1', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:37'),
('3dd7f784-f9e0-4e99-ba1b-dd484c0d61ab', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:42:37'),
('3de718bc-5441-4079-a5f0-d36af3d3a02c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:57:29'),
('3defab06-c173-4b89-baff-77aabe58741b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:40:17'),
('3e0e0004-31d4-4431-b96c-e34f133bef9a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:13:40'),
('3e19aa48-7410-4062-bbaa-4d39862842ce', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:38:37'),
('3e3e2d39-ed65-4dde-97ab-d941f738c697', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:11:21'),
('3e41366e-c161-40af-9f7d-c879109ed0d4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:22:13'),
('3e675d94-828a-4da7-8706-7ededb25dd09', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:52:36'),
('3e68b653-379b-4b7b-8a6d-d2d50165a4e7', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:22:37'),
('3e8c00cb-c077-458b-9e0a-e491f6becd57', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:11:59'),
('3eb9c4e0-8af8-4051-9c01-4b02d55cf8e3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 11:52:35'),
('3ebd0814-90d5-4e69-b8b6-3832966df341', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:22:09'),
('3ec61c1e-91dd-4daf-b6ad-a91a7920fe60', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:10:52'),
('3edb494c-ff61-4cd9-96e0-d7298575506a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:01:36'),
('3ee707da-61e0-4d0b-afbe-1c13a24aae25', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:52:49'),
('3ef73156-b698-4b20-bc98-4c988cc89627', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:54:35'),
('3f2005b3-42a6-4855-a8f8-991c5e5f9d04', '6df9b34e-4fad-484f-8a5b-ed7593bc0976', 20, 0, '2026-11-18 12:02:15'),
('3f29e325-c1b4-484a-a5bf-09d964826960', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:27:20'),
('3f2cd350-9db8-46eb-91e9-74fb62d00c32', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:35:42'),
('3f33ef01-1872-4d63-9e34-ec9469301c25', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:11:57'),
('3f4cdb06-0745-4f00-8981-4879a987e350', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:54:25'),
('3f5ccf0d-a633-455e-b967-5e328cd6d8f3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:00'),
('3f76191a-31af-439d-af21-905f4d852f0e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:29:12'),
('3f800a53-f8fa-4a8d-808b-4fc3d5e38d6c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:37:49'),
('3fec48e1-fcd8-4cfa-a00f-04557b0c8532', '6df9b34e-4fad-484f-8a5b-ed7593bc0976', 0, 1, '2026-11-18 12:01:34'),
('3ff9dbf3-6eb8-4d65-a41e-26d1675c144c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:02:37'),
('40304a07-d23d-419f-8503-0453a80af9d6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:23:37'),
('4032a06b-6953-463a-9871-754ce2ec6763', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:23:37'),
('40566b44-c53d-4175-8336-bf64e51ba731', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:32:37'),
('408055e5-c699-42fb-9603-a5d3a59a52a8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:05'),
('40805c9f-80dd-4f7f-a201-69a03cf4362f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:16:48'),
('40bd6ccf-5006-4483-b227-f44ea1c03d41', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 12:00:14'),
('40e52090-df53-4883-bbf1-c1877e41f83e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:41:37'),
('4102ef53-fd95-404d-ac97-fe419208b10e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:04'),
('410ff0d0-81f9-4dda-8959-f4002bdd5325', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:31:15'),
('412ca897-735e-437b-b582-b783dbbfb701', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:36:12'),
('414e3ffc-74a3-4d36-9506-f3df14e3a360', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:42:13'),
('4150c265-09a1-4047-981f-77a8f17ba75d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:41:20'),
('4156e038-3b31-4dbc-94f8-4a998505dc31', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:53:00'),
('4166f33d-4ecd-4c0c-8367-926512196973', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:42:11'),
('41739b76-f1d0-46f6-9c49-15e989e7cb01', 'c590d325-670f-4e86-a10e-3d68adf53084', 21, 1, '2026-10-23 16:28:03'),
('41bedbee-ec44-43e9-96d4-323322a3864a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:56:36'),
('41e6d89a-df8b-4d3c-821a-d822c06cdd76', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 10:38:05'),
('41eb70ae-76e8-4c92-8f75-3981d8f4f7bb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:34:37'),
('421405c8-cadf-4b4a-ad19-d731202736af', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:57:42'),
('422cff01-2bb3-42fa-ae52-b3188ca76e68', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:48:09'),
('425c36fc-f5c3-40c7-98cf-143f8cd1ec6c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 11:51:55'),
('426a3103-d7f5-4ba8-ba1f-8c42f8db1c1e', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:17'),
('42725190-784e-4be7-bc3b-2836f60eea36', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:54:00'),
('427f1c03-4d6e-4582-bc55-bdece9f3ed1e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:32:49'),
('4293a4c7-4fb0-47c7-a6ce-afb8ce68c13e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:37:00'),
('42bcd99e-8d6d-4fa0-8cd2-97b74b503064', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:43:57'),
('42de64a6-2a37-48a2-97b1-d40a479c89c4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:51:17'),
('42e125d7-8d71-41bb-a620-809724cb93bc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:31:12'),
('4300dd87-1fe7-4399-8be6-796a82825476', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:10:20'),
('43019898-df2e-4498-8b0d-17f2cfc1f2c4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:39:53'),
('43100841-680d-405d-9de3-570664bed53f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:52:26'),
('432e2f79-8025-4654-8d83-313fb478d217', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:32:15'),
('4335e728-0e7d-46f8-b21e-c436a6b4d782', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:38:42'),
('43419ed8-df65-429c-9d14-4bbe6f6ebeee', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:18:00'),
('4362e74e-3a5d-49ce-86bb-cdd52fa4a833', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:40:23'),
('437cd031-36db-4168-a012-59c26b9539a6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:36:40'),
('437e682d-2ea7-4c2b-ba83-9fde1b28ac54', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:06:25'),
('4392444b-8453-4bf7-99d4-55faf06ccd71', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:03:57'),
('43934203-c310-4583-b70f-1398d02e4a4d', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 60, 0, '2026-11-27 12:10:36'),
('439af67a-be93-4586-ac59-cb85281c4db1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:51'),
('43e45b3d-6076-433f-9cbc-054697f9e6e8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:22:45'),
('44172a93-d3e0-4aa4-a1dd-25d23d38b52b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:35:00'),
('4418c393-2458-470d-845c-c43fa4757df3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:33:50'),
('44258ccd-2f90-429f-a541-e359ce044ad7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:16:39'),
('443ad425-d3f3-4bd3-b106-02a9c8e35e2c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:18:45'),
('44458e30-eda4-48d1-8552-a4d0d2b2b750', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:59:40'),
('445b3334-48a6-42ad-80a9-2d6c0e09776d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:25:05'),
('445dcd9f-e0d1-4a05-9f12-23c4c645cf69', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:46:13'),
('44639f6b-4b80-48e5-93af-0e9aa2c4af27', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:44:40'),
('4466b07d-4b71-4f42-a934-66d0a64590b5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:23:20'),
('446fbc1d-ff64-40c0-8c7d-da25845d9123', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:49:37'),
('448e9453-db31-452e-a975-8fea11ce12f8', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:42:25'),
('44932982-61cd-4cc3-a0ea-79219db2ab8d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:44:57'),
('4494d631-4d71-4381-ab10-5dd5425c8dbe', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:47:35'),
('44ac8b79-f2b5-4b77-91ea-97cc1d8d90f2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:03:40'),
('44acc55e-2fed-4d7a-ae96-e5fe9852a7cb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 15:15:44'),
('44df735e-63df-4724-94e0-5112f9567829', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:10:37'),
('450526eb-1d06-4c72-b725-8ded54c7d5d2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:40:50'),
('45319cdb-975a-4a57-a78b-ee160bdce706', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:48:36'),
('453a6d5d-cd9b-4dd1-ae56-c2f150236223', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:43:17'),
('45567431-2331-4ea7-a256-7cf26c8d87d4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:59:23'),
('455edff5-7377-4074-ae0f-d8c52b8903dc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:45'),
('4564e162-4982-461b-91bc-e80000c86388', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:46:00'),
('45706f43-97b0-4cd5-9c51-337821d5b71b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:00:57'),
('458cc7bd-9aef-4cc2-adf5-bff63acb0f27', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:49:49'),
('458cfa30-0f4a-4e51-a3df-1619c70353c1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:09:12'),
('4599b50b-ac0d-4df1-ac4f-3f62a8581d6a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:06:41'),
('459e1362-be91-49c3-974b-b4c0e7e9b302', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:44:00'),
('463a14a0-5496-4927-a782-07e1b88879e6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:38:17'),
('463c04b5-c512-4f92-9b92-8c3718402c40', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:49:55'),
('4641bd6f-8a18-4205-a343-d4fdcef546b8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:01:20'),
('4656910e-bb23-4da3-a41e-2cfdea6a6df1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:39:20'),
('46777c0b-8bbe-40d7-9b5b-f2a74bb2450c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:32:05'),
('467c6159-bcd7-4865-b7ae-0004a5893a86', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:54:37'),
('46840c67-b102-4e10-b511-3b2c5cee0abc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:34:41'),
('468ff770-c7a9-4416-9972-ec75c5dd3bd8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:56'),
('46a533fb-0952-4886-bcfb-4610b67c04eb', '6df9b34e-4fad-484f-8a5b-ed7593bc0976', 20, 0, '2026-11-18 12:00:35'),
('46c6cd16-018c-4f95-b235-6f066eec5343', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:48:48'),
('46debd43-c606-419d-bcf1-48c236962d13', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:41:45'),
('46e9282a-27ff-4387-81ac-98004abdca80', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:35:53'),
('47221534-50fa-4613-950e-f718386e3544', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:43:37'),
('47221c2d-da7d-4187-ab58-cf5cfb714d89', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:34:20'),
('472ab451-c835-4ba7-80e0-f09bed5a2633', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:37:54'),
('4790bbc0-a17e-4c66-8e36-f309cd3aec11', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:26:55'),
('47a81c75-5cfe-434a-ac62-9058942d28e5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:05:37'),
('47fe02ec-a187-4700-af6a-64db7fdf6be7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:47:00'),
('48438ee8-0074-471c-8258-d9e3a542e010', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:58:57'),
('4846fc3b-ea68-47ff-bc74-7b3578834d4d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:48:37'),
('484bebbe-c31c-4e2f-abb3-7889be3204ab', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:54:20'),
('4851ea8a-14ed-4d66-a70c-83117cff8b83', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:17:17'),
('485d7ba5-7d62-458e-972b-b3d02948d858', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:53:17'),
('4874cc47-e622-44c7-82a9-8da1acad842c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:54:15'),
('4876f749-fc20-47b8-ae9a-7074e2f900a0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:15:12'),
('487b6980-488e-49f3-b7f7-045dd1d8aa4b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:53:36'),
('488b68a6-fb67-4466-bbb5-aa07b8893527', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:04:15'),
('48b1fc90-f1d6-4ec3-b883-f96a73fe94ba', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:26:37'),
('48bb85c1-34ab-4519-a3af-8b3064a21cc4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:32:36'),
('48cc208d-7c81-43ed-996a-7d3126828ee9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:56:00'),
('48e0049a-39d9-4e13-a068-e53f4378acae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:11:37'),
('492eee72-c3e3-4cb0-8ccd-e0ca6584ff17', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:21:36'),
('494e2498-3d44-45a7-b7a5-b4788ad10453', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:09:40'),
('49568d78-6c5f-4a3d-8ec1-28b147267e12', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:13:41'),
('495e1a55-d6a9-457d-b476-93d019d7d5e1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:33:17'),
('49a8b632-f4f7-49cf-ad3a-13c6ca1027c7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:59:58'),
('49c58e71-12dc-44d6-a62f-26bfd8741049', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:48:17'),
('49ce80c5-f7cc-4f8b-b025-89ae8afb3f7f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:01:32'),
('49f8d4b4-9f5c-432b-a416-0160bf8d2756', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:12:01'),
('49fb05c1-8f54-40e4-9efd-d741db5526d3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:09:00'),
('4a067672-b250-4c8d-901b-6a78f42f8ed5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:48:00'),
('4a4c9473-f9d3-4cff-950f-cd2f33fd12f3', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:39'),
('4a4d37ff-666a-4a45-b1c3-35b1808982ac', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:04'),
('4a546bbf-83f7-40ce-a41a-d21b932d3ef1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:39:01'),
('4a565f11-cf17-4f52-94c8-010f14991cd4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:16'),
('4a807586-cb5f-4bf5-b65a-a243e8f4bb4d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:23:05'),
('4a89dcff-edc5-48be-b5b1-f00abb1c3b2a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:46:00'),
('4aa2d1d6-eac7-444d-a522-3cda9dfcb2e2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:07:17'),
('4ab7252f-3ae9-43b0-a36e-ac5915334e0b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:42:40'),
('4b0bee9d-6749-4ef9-8812-b12e427727f3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:42:53'),
('4b39bcc6-2a8f-4838-9cba-6dd4cde55ebf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:55:07'),
('4b444c78-9fc8-456e-8d8e-fc93e5b0ce12', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:42:28'),
('4b51960c-b480-481d-9dc2-defe507d6a9a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:11:12'),
('4b5d3e99-6464-48e4-8824-6c81884e3475', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:58:43'),
('4b627ea7-4b4d-4471-b88f-418aa995bc87', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:44:00'),
('4b6479c7-9efb-45c3-99d8-3f89bc87f34d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:23:35'),
('4b73f50b-fe78-441e-b9ec-1f32747303d3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:46:33'),
('4bb8fac9-68ee-4d02-81c5-d1abcc775299', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:41:00'),
('4bbb8488-10db-426b-9a08-823bb8157581', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:52:53'),
('4bc9254a-3864-4b9a-9aa0-b66881e003ce', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:34:54'),
('4bef8609-7d64-4939-a8d3-155534bfe707', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:03:17'),
('4bfed5eb-5545-4fd3-854e-e795644bbf75', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:24:37'),
('4c05659e-da5c-49eb-a39f-1dc3346aefb4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:00:23'),
('4c08a879-18dc-43fe-a6cd-428d1f3bd153', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:40:36'),
('4c29ce7d-6d13-4e38-8fd4-fadd336f7bbf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:41:58'),
('4c2c895a-fddf-448f-9e85-f46ca0dd0eb4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:36:32'),
('4c31c017-ae2c-4bca-bfec-603e8bfea9c8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:39:17'),
('4c5af3aa-5cf9-48a9-8437-32a5e837b6f0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:33:37'),
('4c912b17-73d5-44c8-9bff-89325967b73d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:19:05'),
('4ca55337-03fa-43f9-b88a-63af5d0290d8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:43:40'),
('4cb95955-c221-4af7-8978-b0a0e615d590', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:58:49'),
('4cde7a02-26f8-4a93-806b-d74634e7915d', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:26:37'),
('4d0ff29b-d9a5-4994-b1f0-3c348a3fe25a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:16:45'),
('4d1214a0-e614-4a62-81fe-ab9da5e7cd75', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:43:33'),
('4d2616fb-1e21-4594-a5e9-264e8d2c293c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:34:15'),
('4d2f7c04-35c3-4d6d-858c-4571bd204810', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:52:36'),
('4d54c810-d9fe-4d0b-a1b3-41db90c28163', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:48:57'),
('4d6de744-a47c-4bcb-9087-d6305438852f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:34:25'),
('4d7a2c95-0b21-4b1d-bdaf-b89ed12260fa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:35:33'),
('4d9cef6a-8197-446d-b1f1-957f9c0f748d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:47:40'),
('4d9fe9a2-2062-4579-b74e-757cb98f277d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:55:37'),
('4dc4095a-78b3-41ce-93ad-c7528cfc0aaf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:53:38'),
('4dd8509b-d8c9-4070-bc4e-66996d1fc45b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:57:27'),
('4df108bb-a906-4efd-9b15-a236c1888a6a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:06'),
('4e2ebea4-8c98-403e-92d1-9265caac5c88', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:00:00'),
('4e9eeb12-6861-4b95-8730-c2503f8516bb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:45:37'),
('4e9f8bca-df34-4643-a96e-9745c3a50eee', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:40:48'),
('4ebfb457-acea-4655-b7ce-7f741049009b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:33:35'),
('4ec3d163-d8bd-4c21-be15-3b371300a298', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:46:36'),
('4ecaa7ab-9a9e-43a0-b7c6-6b7f850c00db', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:33:40'),
('4ee17808-3010-461c-8fc2-b125372b220e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:25:37'),
('4eec0870-3623-4269-a060-2ce4b5b70525', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:16:17'),
('4eeeb876-25f8-4eb9-9c09-e157469e5a9a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:15:05'),
('4f03a5a9-9e4f-4504-8d7c-9bd52b36c0ae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:40:12'),
('4f4b0bee-80ae-4021-baab-16becad26a51', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:38:20'),
('4f6a0b53-d545-4c4b-8c1f-49562e33ecda', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:24:36'),
('4f7ae145-2d72-4c3a-87dd-0a00c1156369', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:56'),
('4f91ca0c-a786-4e06-b583-60ace701e123', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:33:13'),
('4f98c138-b3be-4fea-af5e-b0be7395466a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:38:53'),
('4fd9cc09-fca5-46df-8395-52eecce4dc51', 'b892980b-1cca-4c49-8620-6c2823a5f812', 180, 0, '2026-12-02 11:48:42'),
('4fe7df69-994f-4d99-8bda-85cb4d875eaa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:51:45'),
('500a027f-ee95-4926-84b6-74067c95e21c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:26:20'),
('5014ceef-1158-4f6e-8423-6afd2761b88c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:44:12'),
('50194d88-1291-4996-ab7d-c4e1981d6dc5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:02:00'),
('50275b41-f2c5-4794-9181-b9e24c2ada43', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:36:36'),
('50330261-fea2-4689-88ee-0944c32bc687', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:17:45'),
('503a3610-3857-4c3d-90c5-cef06533dcd5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:38:45'),
('503db94e-85ef-480f-8220-253631a559df', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:30:36'),
('504513e9-8d50-4185-b186-54d2cc135c6b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:22:05'),
('5046ea80-dee3-48c9-a598-6a8c40fabb97', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:07:34'),
('504d6e02-93f6-41c9-a527-06071e772014', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:52:51'),
('505f5292-6b9d-489d-860f-b423b39941a3', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:49'),
('507a3834-9243-44fd-bbee-a0f9dbf96f61', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:18:40'),
('50b9bba5-819e-453f-ba7d-b051d45c452f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:03:12'),
('50ba144a-cc83-4f51-8197-75a7036fdaa4', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:41:10'),
('50ba7c11-71ae-485c-a2d8-fdb0e555e538', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:08:17'),
('50c34c94-2132-4601-b96c-0720a9230a53', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:42:00'),
('50f79c9a-bcdc-47ec-834f-7960daddeb0b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:48:36'),
('5112435c-8ec7-4f9f-b584-450962a71e74', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:45:31'),
('511625f0-0913-40d7-9928-6a64ac86b32a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:01:37'),
('512a7418-5632-46bf-834e-2c6eab0300a3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:37:37'),
('5139e1dc-0e50-4c1e-827f-2b21c37d8cc9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:49:25'),
('513d215f-cd1b-4d78-bfe9-111813e0a879', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:52:37'),
('514d2e53-a176-40a7-bfb1-37ef3683db93', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:29:00'),
('5158a02e-0102-4e33-acd7-75b83f9a7c64', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:50:46'),
('5167562b-bffe-4408-b93d-08cec85bf092', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:35:15'),
('516df035-f735-4efa-a370-f7ae54dc9fa2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:20:51'),
('51741bb9-84d1-452e-b84a-10ca35126d62', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:26:00'),
('5174bba8-51ca-44bf-99e8-0e8dd2a3b983', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:07:40'),
('517e15d4-e435-4933-b92e-db584082cd6e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:30:37');
INSERT INTO `progresso_leitura` (`id`, `biblioteca_id`, `tempo_leitura_segundos`, `paginas_lidas_sessao`, `registrado_em`) VALUES
('518273c1-248f-4d35-8446-b565cf70db01', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:15:00'),
('5188e47d-c7f8-4a78-8e8d-7a7d62c1c1ca', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:42:33'),
('51a6bf5d-9aa9-4266-ad8e-68adbd5065f2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:14:00'),
('51a8f03c-48a3-473c-bdd8-fe4daf52193c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:40:44'),
('51f922c3-6903-4f60-bf1a-49736c849f8b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:40:53'),
('51ff49da-c907-4ce5-9fbd-520b1df39931', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:13:12'),
('520323e5-ca2d-4472-93bc-57d0fadf7b19', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:27:40'),
('5216443c-b745-4152-ac19-5923bcb81de6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:22:50'),
('524687ca-c650-412f-b590-b3ba3536c114', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:25:05'),
('526817ec-e0cd-4c62-8358-c6ed31e810e3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:07:52'),
('528682db-032a-4e77-a0cb-49c0cdb92e3e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:44:40'),
('529b3675-1e47-4f04-89c8-8a778a0a0850', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:41:00'),
('52c65f0c-0dc8-472d-8bf3-f487007420c9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:39:13'),
('52dc9467-00be-4511-9fdc-8fd0d9587069', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:42:57'),
('52e0d414-ce6f-41b6-92ff-c12865b1ff07', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:09:36'),
('52ea474e-3d7e-48a1-848b-4662210133ae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:43:36'),
('52eb06b7-ccbf-44ca-ba64-4a933e3a607f', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:16:25'),
('52ed6866-8ed9-44a6-b09a-1f8c8a15c76c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:44:25'),
('52f97372-7cdd-429f-9fe0-ece0587c7bb0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:07:00'),
('5315e13d-39c1-4cc8-8cce-1adba09bb2e2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:42:57'),
('5342f1c4-3c3f-43e5-a311-a04c5f0200df', '6df9b34e-4fad-484f-8a5b-ed7593bc0976', 0, 1, '2026-11-18 12:00:21'),
('536b2f19-9fcc-4b62-bdf5-9c90f5cc2b0e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:53:36'),
('5379fde6-5e0d-43e0-a5e2-9855c1c52763', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:43:00'),
('5385d2be-24a3-4cb5-bc56-8fceff7c9146', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:19:35'),
('53a2381c-882b-4a97-bcf5-54a63629f24d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:12:03'),
('53ab6695-783a-4186-b73d-c009f7e87c0e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:37:37'),
('53ae989a-4276-4465-bf6c-f908bea5b56d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:56:21'),
('53cb0436-a328-4f5d-99d4-d41dbbe2b48a', 'c590d325-670f-4e86-a10e-3d68adf53084', 10, 1, '2026-10-23 13:37:23'),
('53e7f731-2ef6-471d-b229-74112e6a8207', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:17:43'),
('5431853c-0e77-44d5-b93e-787dd1b2846d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:25:00'),
('5445b8d6-034a-42fc-839c-d0e0c863c346', 'b892980b-1cca-4c49-8620-6c2823a5f812', 120, 1, '2026-11-18 11:45:32'),
('54483042-529b-4d99-a134-394790abc0c9', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:07'),
('544b92d4-6f2a-4d26-9bc1-4f9c61535eaf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:09:36'),
('544f0d09-5393-4acc-b93e-ed02a680027c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:36:29'),
('545186ff-1efc-46a6-b608-225c7fbc3ffa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:16:57'),
('545fcefd-9519-493b-a1b3-9ad4b920fa53', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:53'),
('5476b687-6224-47a9-8a93-4e09f44ea1c0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:54:34'),
('54998706-eede-4bce-87fb-882c3dc97d7e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:30:20'),
('549cf206-c9d7-473d-be7d-e2d741089f43', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:14:12'),
('54a506e4-9faf-46e5-8ecd-43230b8bfeed', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:23'),
('54ac548c-a43b-461f-b891-f17b60c570d6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:31:05'),
('54b52054-f71a-4940-b114-c503f242b15b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:39:00'),
('54c44b5d-9b6f-4e82-9ee6-1edf1b3f2938', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:09:00'),
('54eaf889-acf8-4e95-8dc1-892680674527', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:54:17'),
('54ff967f-8f88-42d0-a526-0414d9eb6876', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:44:09'),
('550b22b8-251a-42f6-9b17-00867d3d8b2d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:06:54'),
('5513f874-1078-43a8-85a4-f1a84ed67cad', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:12:42'),
('551815fd-ec1b-4662-95d2-f314c5c31725', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:17:41'),
('55368cc0-9100-41de-bfaa-67965cf15431', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:55:36'),
('5539dffb-81bc-421e-b963-339d44efd5ee', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:37:01'),
('55594d39-feda-4b61-a39f-7b39947272ba', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:35:56'),
('555fb661-8c55-43bd-a224-a932bca7bd3f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:51:59'),
('5574ff84-0359-4d1b-87ff-14d2a0066cfb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:28:35'),
('55baaba6-84f1-4bc8-8ad7-6baacefb09e8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:44:37'),
('55cda90a-1f4a-48cb-a35d-f84984a85a67', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:09:42'),
('55ed1582-8b28-4613-b370-906998cc2ac7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:42:52'),
('55fbc4c3-0639-40cc-8eb0-f9dafc745228', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:46:00'),
('5625d3df-bd41-40f0-add0-9432136085d6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:37:52'),
('562a289e-714c-48cd-b78a-19bdb4a8d30f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:21:03'),
('56534463-9918-46d9-923e-13c6f97aed30', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:39:36'),
('5657f35e-8b93-4964-90d6-e7c2809e591f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:47:40'),
('56606ff4-1aa3-447e-9de8-0aa89d80ad04', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-18 11:54:48'),
('5669fa97-0f1a-480e-aac4-9ccecbdb0169', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:50:40'),
('568ae755-dd53-4538-a0ad-260735a0b5c1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:35:40'),
('569971fb-1cad-46ce-a4fb-89111ac79c64', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:25:56'),
('56a6917d-e089-4317-a393-e0b263b803b4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:20:58'),
('56aa99b1-58e7-41ff-ac88-9464b8dd504a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:13:00'),
('56abb499-eca0-4a53-b968-b740fb8bc97a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:10:40'),
('56b0af7f-ee2b-45a8-b389-c1c953678b7d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:44:36'),
('56b336d4-b04f-4fed-8956-986ab2d432e1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:41:29'),
('56c1da1c-a27d-4a7a-9eb7-925ccabc465a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:22:09'),
('56dfd4b8-a731-45e3-b22d-fbea3b5f17dc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:38:00'),
('571e068a-8c57-4256-bb9d-118408bc25b8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:22:20'),
('5787780d-f6af-4f34-bf69-c790a4c55655', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:53:13'),
('57979080-d1fb-49af-a239-1e07c9e149e5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:53:51'),
('57ae1bee-56a5-4fbf-bf61-c23e8033c013', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:39:39'),
('57b803cb-03d8-4ce9-ba88-89ae32ba8f45', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:54:55'),
('57fdb09f-8bcb-4090-82bb-9a95789f5bd3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:52:36'),
('580e66e0-84f8-480e-9ef0-e9a9f33590e1', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:01:37'),
('580eed8e-4dd6-4839-8899-fbce885fbab0', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:44'),
('582d5ce9-35c4-4c25-a03c-e067a5e05c31', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:40:23'),
('584e2771-68c5-4e84-815b-0ac70e6ee73e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:49:49'),
('586eeb49-75a3-438c-864d-7aaccc42506f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:26:17'),
('587bb6c5-8a60-44cf-9c8e-df7bf6791a18', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:05:40'),
('58885651-ab3c-47f1-bc06-589916f95356', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:47:20'),
('58a14cda-005c-4f0e-8fd4-a9f0762102ad', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:39:00'),
('58ae2945-454b-4d52-a953-bf8ba3926d55', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:37:41'),
('58ceb3ad-02b9-4218-aeec-31702d141712', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:39:05'),
('58df23cc-cc6b-4808-9baa-62d6fbd2921a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:43:45'),
('58ec053e-b6d8-4ae2-9681-565ba5f4adc8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:46:31'),
('5909a447-0c70-4ea4-8ab1-426f24705ebe', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:54:20'),
('592300ac-d8b7-494e-a437-8e81c877c9fb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:48:36'),
('592a6c7d-3bb6-438e-8df8-61cda4012d96', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:21:36'),
('5939491a-cfea-4564-980d-c677141165d6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:12:45'),
('5942e334-1f19-4721-97fb-4a8f2f945eb4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:42:37'),
('5944c342-4015-46b8-80cf-5999609bbc95', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:18:00'),
('595eff66-c7af-41ae-b5f6-c95cc2c44bf5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:30:35'),
('596a9c0e-513b-456d-8482-6e691a056509', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:00:37'),
('598e0db5-65e3-4d46-aaff-2f060216a692', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 2, 0, '2026-11-27 11:28:14'),
('59a4f1a3-7ef4-4b60-8b3e-1c2071f74bba', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-27 10:42:36'),
('59a53ac2-bc7e-44bb-8010-3299f220afa6', 'c590d325-670f-4e86-a10e-3d68adf53084', 72, 1, '2026-10-23 13:39:49'),
('59bcf362-5bd1-4b20-bcd0-63b63ff5b45e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:48:49'),
('59c7e0f2-f943-4929-988b-aa79a9fded67', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:25:37'),
('59d1761b-973c-455d-83fc-dc3045fdbd7c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:47:13'),
('59e07fa4-919e-4364-8a48-dee928bab853', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:19:20'),
('59f49da8-210d-4bf8-ab67-77fce4f6197f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:29:53'),
('5a01139f-cdbb-4db4-adb5-4b5a4a65eade', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:07'),
('5a0138bd-9f70-4c04-b34f-2f91791c1369', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:37:37'),
('5a966b00-dbb8-4fb8-b5aa-887d3c291152', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:52:09'),
('5aab9a35-085f-4dcc-a6f1-2705e25e2c4a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:39:26'),
('5ac593f4-f594-4426-9770-204d9eb8962a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:12:52'),
('5af7cead-6c7f-4e04-8e7d-979ad021872d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:51:36'),
('5b0ced53-7030-446e-a338-94c73debd5ce', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:33:40'),
('5b285e63-555e-44d5-a164-eb570084f9bb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:09:20'),
('5b29a81f-db1e-417e-a0c5-054c486d845e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:11:37'),
('5b4a7a84-1df5-49df-99e5-3cc5425f3405', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:56:06'),
('5b62b230-4ff2-4182-baa6-049fe4de8f95', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:01:24'),
('5b793766-bdd1-4705-8de3-8a0fc24f33e7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:42:20'),
('5b95a090-e5d7-4c8b-b9a9-668555052c9a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:50:57'),
('5b9b0f79-33a4-4632-a2f7-d376934fb0fd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:15:40'),
('5bd73b30-dd96-47c0-952f-3c9818043235', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:31:32'),
('5beffba5-1cec-427f-8450-41249b346a4e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:10:37'),
('5bf68171-cda2-47e6-99b0-a50cd3a4e0b5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:20:53'),
('5c38d730-7b4f-4bb5-b8ad-4698cd671603', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:33:20'),
('5c40ac1c-eeb7-43b6-ab41-77c0035f30c0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:51:13'),
('5c42a23c-55f0-4812-a2f2-0c466363ca45', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 15:12:18'),
('5c488579-e68f-4cef-a334-beb04ef16b79', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:27:17'),
('5c5055a9-9f21-47d2-81dd-518f6baa4c7e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:11:37'),
('5c68b1cb-f804-4045-9b4f-8da2ef2d6bf9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:54:13'),
('5c7010d4-efdb-4b89-bf5c-631fc146e352', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:27:49'),
('5c73418e-c245-40ac-9026-4d3dd89f0286', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:33:20'),
('5c8050fd-2581-4777-981e-cba169c734f4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:03:20'),
('5c87f6fc-63ef-463a-ac91-a8b2e8984e1f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 180, 0, '2026-11-18 16:35:27'),
('5c8967f5-e66b-4ef1-8c63-9ddfea4c75da', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:39:00'),
('5c9e8c4e-6fe8-4f62-bacd-13837b903b77', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:52:00'),
('5cb7de9a-6a39-4bfa-951c-97c79e7d6320', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:56:37'),
('5cdcd175-eb69-48b7-9b0a-fcd8f5921f1f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:30:20'),
('5cebcfb1-92b7-42f7-ac8d-5ed07af2fdef', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:18:45'),
('5d20ebeb-a245-4628-8f1c-539390db141e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:07:21'),
('5d3fe2d0-5796-4433-9407-5a5fac700165', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:00:36'),
('5d4e5eb9-a81b-41a3-8b2b-1ac4f682f249', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:12'),
('5d533caf-c2e9-4874-9291-86907bc81cba', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:41:32'),
('5d5630bb-8795-43e6-b895-4977e787dc2a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:57'),
('5d8c8357-6ea1-4241-8151-7f807356474c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:09:57'),
('5d95c1bf-77c7-4e93-b5a4-a830bb224a7c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:20:57'),
('5dbf67ce-81ee-45f3-8f73-1322a01051a0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:44:36'),
('5dd15425-c3a6-4e36-92bf-e78d9ccfd0aa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:55:38'),
('5dded326-9f13-45d6-8898-f50c1f5b9d96', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 25, 0, '2026-11-27 13:10:59'),
('5df00ad9-3e75-4436-b895-6befb2c203ce', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 18:47:32'),
('5e0bea1d-e7e6-4197-bec0-b1c0bc76cd0c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:14:00'),
('5e1194d2-c70f-486a-b904-8729e7c9b6e8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:43:20'),
('5e275405-9375-4805-8488-6aa82adc574d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:57:40'),
('5e6000f7-b8e3-47a9-98a6-ed5e56dfcab6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:38:20'),
('5e66d73b-7674-40aa-b3eb-2631da592262', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:47:20'),
('5e7c7392-059d-4a08-a785-694a033756cb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:42:50'),
('5e7df251-7240-4e18-a44a-51d590582815', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:15:24'),
('5e869aee-25a4-49a5-9792-2a83217e7376', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:55:17'),
('5e8724d6-65af-42c3-b6d3-82acbf88a810', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:36:32'),
('5edd106d-d31b-4c84-aa52-4142af6572c0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:14:21'),
('5ef9caad-5809-46d0-9d29-1078d53f1574', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:48:00'),
('5eff3b34-2439-475e-b120-5f55de3df5cf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:33:36'),
('5f592a8c-06b2-4d21-b81c-02ce2bb91499', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:36:17'),
('5f5b8bc5-d9b3-4101-9c79-d312c8ad563e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:02:05'),
('5f64c4d1-ae4b-4c31-a866-ad5fed8f80e3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:17:36'),
('5f6a094e-a493-451b-b40e-cdfbd58ad56a', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 18, 1, '2026-11-18 11:10:13'),
('5f6ed489-a38a-4dc7-948c-bc75397bf343', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:16:00'),
('5fa19593-db24-463b-bda9-3e0a0e61b8ca', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:40:57'),
('5faadfb8-e0c1-4d8b-ada6-dd8f5a318e90', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:47:00'),
('5fc0a212-f7b8-4bc2-8e72-70cb8e53a732', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:43:13'),
('5fcc0568-95ab-4d07-ad23-c58a42530fae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:38:29'),
('5fdffbb9-8c79-4744-b448-57041052425f', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:54'),
('5fe74f8b-8bb1-4c84-b2ce-10fc1a1b4215', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:40:54'),
('5ff6b811-54f3-4287-911e-7c7f04fe8db4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:26:25'),
('6022a59a-00bd-4e21-b8bf-d153ed091a10', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:11:41'),
('60b4c4d3-140d-46fb-a453-ed6f635d070f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:41:00'),
('60d32b8a-e695-49c5-bab8-4843cdd4e46a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:49:05'),
('60e1efe8-8501-4a10-9728-905969b0d8eb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:11:01'),
('60e4595b-1af5-42c2-828d-0fed75f965f4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:32:31'),
('60fe6782-da52-4b45-8fa1-097ea5550dd4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:02:20'),
('61001e45-d4ca-4ce0-8411-e595c4a97f01', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:09:17'),
('612eae38-4b00-4b23-8077-d32b2a1afbf3', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 13, 1, '2026-11-18 11:46:27'),
('61768cb6-aa65-4543-aebd-87fff5613434', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:34'),
('6190674d-fcb2-4c63-8d60-65628a901d9c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 18:55:16'),
('61b671c2-f723-4f91-8435-d14e8ea724e1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:22:37'),
('61ba8df3-de52-4f99-9e0c-aba5e26c9b5c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:05:11'),
('61ee305f-dfa1-4256-b4c7-1880bfd36f8e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:56:36'),
('6204d978-4d37-41f7-9ccd-316f9ae007f0', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 25, 0, '2026-11-27 13:11:30'),
('620aba4b-03bf-4b15-a433-cbb888d5d54d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:18:53'),
('6211ede1-59cc-449e-9151-a97eee387f13', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:18:37'),
('621309ac-4a7a-4318-a68c-4e38c945f8b4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:59:51'),
('6232034e-4e2d-46cd-a307-762a0a8250aa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:27:35'),
('625e3711-fec0-4420-8c1d-c96f0605c791', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 15:17:45'),
('6261eaa7-06dd-42c6-aa2f-d1cd0638de45', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:02:45'),
('62a84a84-c892-4689-8154-6f61b85a7d99', '6df9b34e-4fad-484f-8a5b-ed7593bc0976', 0, 1, '2026-11-18 12:01:21'),
('62cb729c-fe35-431f-9d6e-d5f5f20bdd3e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:10:38'),
('62d7d006-1055-4e73-bb74-693e957afed3', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:53:37'),
('62fc9a8e-8e5e-4e57-9a96-914b59b42f2d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:28:20'),
('636daa86-67e0-4378-bd10-b2d8fd010ce2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:42:29'),
('63a14b29-f7a6-4683-beae-aaef75c9895a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:02:36'),
('63a29988-a08b-49c7-ac59-1b9d3cf8eeb3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:15:37'),
('63a93f47-bcb0-4f3c-a102-e2d8315c1538', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:28:36'),
('63c45314-b2ef-4e49-960e-9b765c339f4c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:28:33'),
('63d3d38f-8871-4ffe-a64e-f17e95e46b57', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:33:53'),
('63ea232c-bbb4-4f25-b5a3-f8de1eb167ec', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:32:50'),
('63ec847e-ab58-4591-9069-c2f908a322c2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:14:37'),
('63f75453-2d96-4f09-8f03-03a07a90946d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:43:54'),
('64378e64-cd3c-4bda-ab18-f2e15b5b8e37', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:44:33'),
('643e91e5-e343-443c-a213-09061bea4bf2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:27:15'),
('6457fcc5-1d6b-4884-945a-65ccdbbd63e4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:14:48'),
('64594236-fc2b-4eb9-a57f-d4b8841c8a43', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:43:09'),
('647d78cb-32de-419e-8f13-62daaaec39b5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:33:03'),
('647f4ff2-e13a-4be3-b020-594922b22870', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:29:20'),
('64857b02-846b-41f0-9c23-f30a80f25aee', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:49:15'),
('648a6eaf-83f6-4e90-bdc6-6b1266255297', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:35:37'),
('64971049-e263-46f7-bc3c-f0631e4bca27', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:07:36'),
('64ac4711-9efd-4980-9eab-49ca889076cf', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:13:02'),
('64c4b463-d885-4470-be30-ac4c899db2ed', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:48:37'),
('64d42a93-9012-4c45-a1e2-7ac39f2b764a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:53:44'),
('65184f07-2f44-4055-9a72-95156e523391', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:00:17'),
('65338273-1840-4544-9623-54425004411d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:39:20'),
('654d767b-d0ac-4637-9490-a0465bc15a28', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:56:00'),
('654d9d4c-bde2-44f9-abad-1d984c777c67', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:49:20'),
('655a96c9-efe3-47f2-833b-227fa5d0aeef', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:45:17'),
('65662ce4-033d-4b2f-9cea-cd70ee0748e9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:55:25'),
('65665b38-c9e4-4cde-a5db-8f89f8968894', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:07:20'),
('6582ce52-ea25-4f63-b026-6771c80b54d5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:53:41'),
('65a52155-4ad7-4687-919d-7b9e5367a732', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:12:40'),
('65dccd7f-741a-4e84-8237-a14e18657742', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:46:26'),
('6613a740-81cd-4177-938b-2f339044c38a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:45:51'),
('6620f44e-64ea-45e8-abbd-299b0b6dfa72', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:10:01'),
('662d9c37-6ef4-4c80-b914-6483c71711b0', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:23'),
('6643881d-72e7-49b2-a973-763a6679c8a1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:53:25'),
('66573da6-51d8-4705-9bcb-41d4b4fb5a50', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:59:27'),
('666dbd86-9b4c-479c-a82e-175756d3db24', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:38:47'),
('66755715-e8ab-46e6-8c08-9453a981897b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:52:36'),
('66a438de-65a4-479c-b28e-0f3b099ecc24', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:13:57'),
('66b3f270-7a1f-4d25-b729-40298634d8aa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:35:57'),
('66cd1ca6-9ad9-4ab4-87b0-a14c5deb73ae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 15:01:16'),
('66de1e14-dda0-4487-aa7b-af3b7000c9f9', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:43:25'),
('66e9ea41-c9e2-417b-9a98-12f1ba2ae355', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:30:24'),
('6707523d-1548-41ca-b109-ff72c5f8883e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:36:05'),
('671f02bb-9a86-4103-b3f1-e6cf21e145d8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:33:49'),
('6730d3df-d253-4c49-b7ae-e90a31f25b02', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:25:40'),
('673ff277-cbf2-421b-ab77-01b4da982b7c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:59:51'),
('67479581-3248-482c-aa05-f1b0d33ccfe8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:42:29'),
('67619958-00c8-446e-acb7-8d049b900390', 'b892980b-1cca-4c49-8620-6c2823a5f812', 180, 0, '2026-11-25 10:37:53'),
('6768d362-6080-43ce-8393-c6340dd0ba68', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:53:13'),
('67c2f4ba-b7cf-4e41-8c4a-90b9f921dc4b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:15:20'),
('67d5e61b-0a34-4830-b3b2-059f170daa33', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:11:37'),
('67ef1c32-a305-4349-9036-ec4e5bd25567', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:11:05'),
('6827c3b5-2836-4b7d-99d3-a0922345f9ad', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:53:42'),
('683d17ca-2b96-4706-98ce-973e56a390ff', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:47:38'),
('684aa054-1f08-4127-a353-df7c498aeac3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:04:37'),
('6854f973-7d67-470a-ae78-d9384903d71d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:46:29'),
('6867ce61-a8f9-40f0-ad75-d6384542a24e', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:09:03'),
('6883ae8b-6910-4288-a399-34e99d4432ae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:54:36'),
('68af993f-7464-465d-87d4-c6befde0c4f2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 180, 0, '2026-11-25 11:37:47'),
('68b80919-d775-4c9a-8f58-cff9c2edd330', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:54:14'),
('68e8dff3-debd-4b95-8d88-cc0e8ba2c87c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:20:20'),
('68fd069c-1f13-45a5-8ac1-85353ead6f1e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:42:49'),
('68fd9552-1a26-4913-8708-76ab6814a486', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:30:55'),
('6924f737-feef-4368-a1af-265cf7969928', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:14:40'),
('69510b9e-64cc-441b-92c3-fcd721c5f942', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:04:40'),
('6961bdcf-1b50-43f7-94b9-b141e2525390', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:53:00'),
('696285b9-9093-4435-84fd-5aaf7935dd03', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:45:00'),
('69678cf1-1125-41ab-b65d-3dfd5ad5d133', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:00:20'),
('696a6179-6a5e-41f6-85a2-58be65a6b1ce', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:12:20'),
('697f30b0-fdd5-4fb5-bb77-80e83ba03215', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:40'),
('698abef6-472a-430d-8832-c3bb2665f60c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:12:40'),
('69a03139-13bb-448e-a62e-bff3b7c90076', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:27:00'),
('69b42694-da41-422f-a8c1-d50c9475e739', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:03:32'),
('69d94923-3136-4722-9f6f-e7bf6f0b635e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:20:17'),
('69f4dc96-cb79-4ee4-bb7f-fc144c967591', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:02:36'),
('6a0b03ca-3a71-404d-bb8f-096c979d48fd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:46:40'),
('6a226216-594f-40ce-917f-fe863c538f4e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:32:48'),
('6a32217b-d211-4652-8b1b-4b6cc9a00808', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:43:05'),
('6a8f1367-6095-40e0-ae33-d9c51de63ee8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:53:35'),
('6aac1fad-93b1-4b95-a045-69100ad6d411', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:53:05'),
('6ac44108-5c1f-4c77-a8bd-c0db9fdfdc54', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:50:37'),
('6ade0484-fdd1-4205-86d7-4acdc33b6f2c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:04:20'),
('6b1d2311-8762-48a3-a0ba-c7ed632bfb4b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:22:00'),
('6b20774d-4383-4d03-88a4-eaeb15cc8675', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:47:37'),
('6b2dd5cf-9fb1-4e2f-873c-2518b3b6e115', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:52:37'),
('6b3a8947-d3b9-4685-aa1f-12abd26809a8', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 10:42:26'),
('6b5d7410-9e9b-4acd-9202-319a0d74550a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:04'),
('6b6b1c20-0bdf-45ce-862a-71d769483b43', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:37:41'),
('6b7ac20f-2d4c-421a-bad2-5d5347c931b0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:09:00'),
('6b8334e0-c017-4493-8092-4898fe470119', 'b892980b-1cca-4c49-8620-6c2823a5f812', 180, 0, '2026-11-25 11:59:28'),
('6b914140-914a-43e8-b215-abca66232480', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:47'),
('6bd7245c-8174-4ff7-af3f-03ccd3bf04f0', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:46'),
('6bda3d25-e534-4511-918b-088486735068', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:14:20'),
('6c22e3f4-62fd-4f85-8e4c-c9cfb8df314b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:35:53'),
('6c2a45ef-cd58-4891-998b-2ddcf10e6246', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:05:05'),
('6c538515-5e4e-4abc-b257-a05d809aa41d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:27:00'),
('6c67aeea-5952-488d-a7f9-3285e75f47d2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:34:37'),
('6ca38841-8875-4f60-ba00-67a5e76c14cc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:40:22'),
('6cb900ac-b74e-4182-b5ab-8962c835011e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:35:52'),
('6cbbe666-101f-465f-9b4a-2c54ff00dc41', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:54:36'),
('6cbfa262-db89-4cff-a709-5e7d71c3f5da', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:13:19'),
('6cc15d18-94ba-464c-bb32-bb088778ebb9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:33:11'),
('6ccb0e35-dda0-42d4-b6cb-07dc8cb69741', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:32:44'),
('6ceb1803-a406-4578-a3a8-d8234ec33dfc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:26:20'),
('6cfe9261-6af9-4ed3-9554-d24ded81ac28', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:30:36'),
('6d102ae7-08ae-414d-8231-5ecf6b5d9b8c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:54'),
('6d330a87-df66-46e6-9ea2-01abdbfd9b21', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:08:25'),
('6d610b97-0718-411b-852d-a8796f679f2b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:30'),
('6d7f67a7-7c75-47d6-96e7-28e2c9135792', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:19:40'),
('6d883f22-dc9a-4fda-855b-457e8d043375', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:33:15'),
('6d8eed64-2ea3-4e32-b87f-c0e28b6bad5b', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:34'),
('6dde36d5-d4de-471b-9211-c20c21806c2f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:45:17'),
('6e31fdbd-807c-431d-b995-34d19ba0842e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:43:53'),
('6e324507-5201-441a-b5f6-eba8e172dfd6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:59:20'),
('6e3f7f7a-7be2-4d63-b68e-686265ea1ac2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:44:20'),
('6e6f42b2-c174-4378-bde3-1ac80df92a78', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:55:37'),
('6e7b5320-0170-4abc-8d09-bafd7f0badb0', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:50:37'),
('6e8bf090-f63d-4b96-8dcd-fcb8cff56dfb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:50:00'),
('6ec9f358-8168-420f-b20b-660b9e54fdc8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:04:40'),
('6ecb6afc-925e-4db0-907f-382fea2d50ab', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:12:05'),
('6ecf1cf0-dfef-44b1-8fe7-72f3ced03267', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:05:37'),
('6efadf90-0cd6-4e2d-89ba-14f38c6923ad', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:55:13'),
('6f16ca60-7a0c-4dfa-8c2e-29d57a11ec3c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:49:40'),
('6f237ca6-21b5-4d3c-a74b-208dd769f453', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:44:00'),
('6f297ad0-74c3-4995-85db-44b3daa88a9a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:53:29'),
('6f42e233-ab82-4793-914b-6b933c0ea960', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:27:38'),
('6f543df3-c7aa-4429-83be-06f4ae81e202', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:06:40'),
('6fb17f97-de46-436e-91d3-35ee9a95c161', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:52:48'),
('6fb6fdd7-48a2-4556-9f1f-32dbabb2a7d9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:31:35'),
('6fe05bb5-6e79-454f-85ee-1512c256caff', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:22:31'),
('7003054d-727e-4185-ae6d-bbd24f4d5b1a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:53:37'),
('70034cc1-7cb7-43f9-b32d-81db1ca4fa45', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:24:36'),
('7010897f-c3a0-4631-8f79-85ab7d7b24e3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:36:50'),
('70458680-2640-4207-b10e-d107a65660f9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:25:49'),
('704f404a-86fb-4e82-9a32-5839c316e158', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:29:29'),
('705a92c5-4179-4f0c-9508-ab0f9206d66b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:50:37'),
('705f534a-c404-4517-aa33-5cafedf579b7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:34:20'),
('70662e71-d922-496a-8b6f-9b4920804835', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:29:52'),
('707000ec-d59c-4db8-adb1-1c0d885347c4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:58:17'),
('7090806d-b77e-4e06-8eb8-284de7ca5f5d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:34:00'),
('7091e59d-62d8-45f8-b7c8-65f5fcc99720', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:57:00'),
('70ca8b7b-3919-45f3-8eca-9b5f21c8d714', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:27:20'),
('70d16930-f083-479c-afb1-52cd6e644890', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:12:20'),
('7103522d-ceba-4e8a-9c05-b26d0470a1b0', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-27 12:14:50'),
('710516b7-1257-4926-9858-a959a1df6414', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:14:20'),
('7120f2c1-0c5f-429e-8585-1d3410cd6072', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:12:32'),
('712597b4-ba76-4e86-bde1-0c2dbcbd2a75', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:31:40'),
('712b5d09-7ea3-491f-8814-331e32ba2e22', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:36:52'),
('712c7783-4953-4959-a7b6-db88a9aeb713', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:13:37'),
('7148336a-5a55-42b3-8178-2a766941de1b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:41:20'),
('714c5f5d-f341-4cb8-a4be-e983c6dfdf78', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:48:40'),
('71a0f3d8-01f3-4a58-88ba-2233a3f8033f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:57:09'),
('71a8644b-1dd9-49da-9028-99158c98b0ec', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:13:37'),
('71b96b1d-742f-462e-b50b-edc078c407cb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:34:00'),
('71ba2ab8-138c-4db8-bc67-a1d8d43f6eeb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:53:28'),
('71bcacdd-da13-433a-8cea-3510a6a5caf6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:18:17'),
('71d18f38-16ba-4634-9cf9-307799f71d93', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:24:17'),
('71e2722b-5bd1-476d-be72-54eec11abd15', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:32:37'),
('71f368b6-e161-4663-be7d-5734590367fb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:49:12'),
('71fa356c-81fe-4508-9663-0d426f02f2e2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:04:45'),
('72329f06-1102-40ff-87bf-d45f89801e41', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 18:47:38'),
('72661364-26c6-411f-9ef2-b4b7c94867e4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:56:21'),
('7274660e-144a-44bc-8e78-b8aa52559c99', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:07:41'),
('72884bc1-4f88-4928-b154-602afb8aa748', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:42:20'),
('728dac3d-fd96-40ed-a0d3-77695dfe917c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:51:29'),
('72959db2-f836-4fee-a532-2b46f78ad457', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:21:52'),
('72ca7af9-6f57-4f7c-b8ac-70d341747658', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:28:25'),
('73300c1f-67cb-4d17-8605-1c69a87c5d7a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:24:47'),
('73358fb5-68c1-4925-bbae-065d8d693394', 'b892980b-1cca-4c49-8620-6c2823a5f812', 180, 0, '2026-11-25 11:02:24'),
('736643fd-b51b-41c1-a840-5ff73b77c774', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:08:01'),
('736bbee3-dc8b-41da-8db4-8446c2b52ea8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:44:39'),
('739ef024-300f-43a9-af9d-838eda0b283e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:12:37'),
('73a71268-d3d1-41a2-ae95-a5e1c9caf049', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:04:37'),
('73b2e91b-dd4d-475e-9c81-9ecd6a305ae5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:26:00'),
('73e3ade8-f827-4f70-a8c5-0b6941b54869', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:21:20'),
('73f468ff-7cd9-4b53-97a4-69bd39ba1b70', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:01:40'),
('740c6300-5846-4818-86cc-026463d7b735', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:06:20'),
('742142b0-0e50-4b2f-bbbc-de69b56b9ac0', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:09:23'),
('742c11af-1861-4a77-902f-2a1ce106e820', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:48:05'),
('743661be-078e-44b4-9925-67c03648573c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:38:37'),
('743ae6af-d18c-4ada-a118-7e7757baf5ee', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:41:33'),
('746b64ea-335d-4bab-9a63-085469d7b4f7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:58:26'),
('74896d38-11a3-4722-8df0-9101379f2307', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:17:35'),
('749e4d8e-ac05-40a0-82a5-b71e07732633', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:06:00'),
('74b43c5c-eea4-4b12-9cb0-8245dba9097f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:13:20'),
('74bda01a-7679-4dd7-afb7-84d6695de2f7', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:13:22'),
('74f00eb5-f702-414c-937c-7491c6eaf487', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:41:20'),
('75162b05-696a-4416-a76a-87bff8b8dbca', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:15:37'),
('752aff85-8720-4f5a-bc45-bd119e9f1632', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:05:32'),
('75483ddc-9485-4a5a-abb3-28c4f9362bc6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:33:00'),
('755bb89c-6fa2-489c-a4ff-146d361e51d5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:04:17'),
('756095f9-6240-4d79-b599-3463821a92d3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:20:29'),
('75893a10-1ddc-40db-be38-cc36bcf2b563', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:40:40'),
('75c77d95-e581-44e8-8504-b614978be6f6', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:46:20'),
('75e0466b-68a1-42b6-b989-a1d33c7655c0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:22:51'),
('76038039-08a9-4ed9-8c1a-7b9015e50b47', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:38:41'),
('76082293-4870-401d-9b13-81f24c902a1b', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-27 10:42:11'),
('760aa853-6e41-4f0d-bf7b-414470c11522', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:24:00'),
('7614aed5-75db-40f0-bb7c-d1a1279222f8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:33:45'),
('7620f7b6-08f0-4dd8-87fd-5fbc75e16f20', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:10:40'),
('7621bf47-d0c8-4261-82b6-0c625609f5ff', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:06:46'),
('7626b7ef-4c8b-42cc-9f94-b01708a95f30', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:56:37'),
('7627f17f-8011-4e76-9b6e-5a17f0f2e6e5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:21:20'),
('7634cd92-b3c5-4af8-9ec2-8de93ff50659', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:54:37'),
('768a3858-b82c-42d3-a0b8-f32c39dd1868', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:34:17'),
('76939d75-2874-494d-acb3-b0d303e18853', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:43:32'),
('76c19f42-2c83-4f3c-8882-efef51cfa63b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:30:55'),
('76d8926b-59c5-435e-aa58-a141c96b1883', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:42:13'),
('76f2cae5-eaaf-4efa-9d22-d2899bc91431', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:19:13'),
('76f853bd-820a-4ce0-bd17-8a3eba9e8a92', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:04:25'),
('770b4f1c-a15e-4238-98eb-ffd35ae87f10', 'e120e6ac-22be-427c-ac95-12a05429df03', 0, 1, '2026-10-23 11:06:56'),
('7720c678-b77a-495b-8080-5d61b9c4cf44', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:33:37'),
('77312685-44b4-44f9-82b7-4c8388e45656', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:48:45'),
('7736d1cb-0b7e-4b86-a887-72de5fe30f55', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:03:35'),
('77434c63-796c-4ee5-aa64-0e5ab4801358', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:01:05'),
('7755c025-f82b-4ef9-ac56-a15d2655fc40', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:04'),
('776ccd19-d893-4c97-882e-7965e0772edc', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:33:37'),
('7780d407-649f-40fc-8dd1-27353313c94c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:40:32'),
('77ae8d6f-cc20-46ba-bdcb-5420ff990f93', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:06:12'),
('77c67311-b027-488d-9937-c8f00768b6b3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:38:47'),
('77d51864-b221-4dfb-8118-947b63364e39', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:53:29'),
('77df406f-1c34-4c0a-9c0f-c70ec28eed62', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:15:36'),
('77eb4899-44d1-435c-8845-d3a0bd24bc36', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:17:37'),
('77f97216-b03f-4b1d-b036-dbff5ae33643', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:21:36'),
('78042d4c-3bdd-45bb-a6e6-eaa7f073e560', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:24:57'),
('780a8504-d882-48e0-a30d-0b7fe3284ebf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:49:17'),
('78144cb6-8e4e-4855-9e6f-1703f640886d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:54:21'),
('781ed4cf-84bd-4304-a8eb-47b6124179b2', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:43:55'),
('7843931b-23b2-4610-98da-72679ffb1301', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:34:40'),
('7851820a-b77d-44a9-8229-fd31bd460b1f', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:29:37'),
('787c0c7b-0868-4b05-bad3-ed71e6f5bb70', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:04'),
('787f79d1-5c77-4ec6-9991-bf93f37781d4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 15:09:38'),
('78802ddb-10cc-477a-af73-21508936c70f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:06:20'),
('789176a6-e374-4c18-ae8f-6b5de124b788', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:43:57'),
('78985e0c-2ea4-4819-96a1-79d7a494ca99', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:06:37'),
('78db8a85-7fd6-41b3-a105-8172d649ca41', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:44:44'),
('78e1e167-af5a-4c55-bff0-f356d1275b6c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:46'),
('78e5a9ce-96c4-48fb-b097-66a99b02ea4e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:27:17'),
('791524b1-fc61-46a6-bb46-2ca16a34781e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:43'),
('7959d459-3092-4e9d-ac7e-e5344b3ff96d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:36:05'),
('796d3672-7421-4473-be98-4c7a468f47af', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:57:37'),
('798f3ec1-d1e2-45a7-a2e9-163797669e04', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:38:37'),
('799342ce-2b8b-405e-8e4d-2c28411496da', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:08:20'),
('79c60d15-41f4-46be-ae0c-8036b3965be3', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:45:37'),
('79e0f2f5-116c-4264-8659-da898b9349a6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:34:20'),
('79e75b81-7b62-4eaf-9cc9-6236c8b91190', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:08:36'),
('7a287ab2-8594-4c75-8c7f-3d5f5fe99e1e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:50'),
('7a31a9cd-629d-4584-b177-d6fb6c624cae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:06:17'),
('7a58eda6-cdab-4fd5-a321-ba2d946d3500', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 15:09:55'),
('7a6b39cb-9bdf-4e54-9d24-493c8ff1ef78', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:43:00'),
('7a80ccf9-f489-4740-b524-fe22e7e4af42', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:48:57'),
('7a83cf09-8322-485b-9448-e1d8cc0930d1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:41:36'),
('7b07b9a6-a7a3-4a2f-8c7c-0fb56c66ef0f', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:39'),
('7b0d2868-f9b0-41a3-a48c-ae53848ebd23', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:56:37'),
('7b106bcd-001c-4e73-932c-2435aef2a6db', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:52:00'),
('7b23a7f3-e2c8-485b-9269-be5731161e56', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:03:36');
INSERT INTO `progresso_leitura` (`id`, `biblioteca_id`, `tempo_leitura_segundos`, `paginas_lidas_sessao`, `registrado_em`) VALUES
('7b255253-5ec8-4415-99e9-d0b576370a03', 'b892980b-1cca-4c49-8620-6c2823a5f812', 26, 0, '2026-11-27 11:38:53'),
('7b2e2da7-6135-4e0e-828f-1876c47c2f5b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:07:05'),
('7b35e7f9-0053-49ca-a5d7-d4df66e3c74a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:48'),
('7b46a2e9-c996-4e93-8e0c-b4bcf194c071', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:02:20'),
('7b4f0697-5248-4ccd-a1b3-34baea78de12', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:20:33'),
('7b5784a0-5074-49e2-83b7-415333e3c4e3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 10:45:36'),
('7b698986-848a-45a7-8e44-4df582b732af', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:38:52'),
('7b883063-f2d9-4021-a247-ecb24f1a72d2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:21:49'),
('7bb23d71-7ae5-45e7-8152-41584f8bbfd8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:45:37'),
('7bd1ae9c-6a13-4dac-8be8-c02869160e38', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:52:45'),
('7bf159f6-67e9-4e25-a134-55408c963dbf', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:19'),
('7c1056ff-2089-4e6d-89b1-01871aa6d220', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:54:33'),
('7c3ddbaa-7447-4665-b738-1b278247eae4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:09:28'),
('7c418535-eeca-4b8d-b707-339ea93f9077', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:56:29'),
('7c493cab-1161-4e36-8318-2b88363529e2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:34:20'),
('7c753a82-aa09-4452-bc4a-b94864de78c6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:54:03'),
('7c814e98-7389-4b4a-8ac8-56d6be286f2f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:30:52'),
('7c913a36-8eb5-417c-a2ce-adca88f47123', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:10:36'),
('7c9c49f5-432f-47ad-9726-bc55bb01322e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:36:01'),
('7cb9e0ba-81f8-426e-ae9b-f7869e2ee800', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:29:33'),
('7cc5131b-2246-4d5a-9da8-79ec3c62b3df', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:33:33'),
('7ccb7a4e-7824-453a-86ef-b4c8c8d1bb8b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:18:37'),
('7cd86fec-5cbe-4ddd-ae4e-3c01bd6fd128', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:01:20'),
('7cf2f40b-3081-416f-9fb6-7f6006569b4c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:07'),
('7cf73edc-9ab0-4240-81f0-153e1262b8df', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:52:17'),
('7d357462-cfc9-400f-a06c-de91510a901d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:43:49'),
('7d445d35-510a-47d2-b8f8-4ee27588f52f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:48:49'),
('7d4f3694-160b-4039-a8ce-b18296f4a36d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:32:09'),
('7d5d365e-97a2-4bb2-a2e3-86e6f44af787', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:50:53'),
('7d68ac8b-87ae-4af0-ab06-3ff0a95040ac', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:48:36'),
('7d7c592e-8ad7-4b6d-82fb-8bd825463393', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:56:26'),
('7d9827ae-0598-40e9-a29a-6ea3b82e3ad1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:27:25'),
('7da669ca-e065-42bd-8066-f45a97326e03', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:09:59'),
('7dda3fa0-5d5a-446f-b2f0-6c958ac33619', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:45:37'),
('7df23015-cefd-4bb5-9348-99aff6776983', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:05:37'),
('7e03fa4d-ccfc-4208-90d6-2cd60ff27a69', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:44:37'),
('7e1ec5a6-5edc-406f-a9c7-e95a0ce4d257', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:54:52'),
('7e29df94-01ac-40cf-8102-34b7f6eb30f7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:05:25'),
('7e4bd5ba-2311-4ae1-b85b-5a35e74dcf5c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:35'),
('7e4f10b4-a3d9-4a1a-ba02-09b51d307d40', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:40:33'),
('7e6a9cf0-5137-46b8-8b44-88feaaa677ee', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:34:50'),
('7e774370-7890-49e0-9951-734224dbead4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:18:40'),
('7e9e7b76-4e47-4b7d-9501-fb49d7ccc4f4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:31:36'),
('7ea785d3-0946-4192-9991-2619c41eef8f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 33, 1, '2026-11-18 11:51:34'),
('7eac0089-ee24-4554-a689-371766b35a28', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:12:12'),
('7ec204a8-f432-4fc7-a1e3-97976e27822f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:31:17'),
('7eda7537-c64a-4776-86e8-23fa671e13e6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:37:29'),
('7ef872a9-6e86-4d40-8fd9-cc4e26f2800a', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:46:18'),
('7f0203d4-8987-4b80-9352-30e26d576d9e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:24:35'),
('7f1e21ab-2866-45c9-b6d7-3681e7719df4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:23:00'),
('7f2882f0-1cad-4a06-a02e-06a1628bd878', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:18:41'),
('7f2c2659-a2d2-41f1-bb26-85dd5d45a426', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:39'),
('7f2d7f4a-3b39-4cb3-b0bd-88e79fdf5bcf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:16:17'),
('7f404faf-5ad3-4353-9e75-60106c759e99', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:45:40'),
('7f4051be-6f10-42b4-aa75-b46aa49718bf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:47:55'),
('7f76ca93-a9c1-4ae2-be5c-010638eee76c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:41:41'),
('7f7b09f7-b2e3-43db-852c-c4b83c86d121', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:07:25'),
('7f8a8ad3-4360-4db1-bb8d-f7143a934106', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:16:12'),
('7fb5078f-1823-4666-ae91-a6704ad4d3f8', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-27 12:08:13'),
('800fcbb9-da6a-4a6c-99c4-e4b2319d8f8b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:39:40'),
('80366da6-2007-4104-ae64-4a6493054bad', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:06:36'),
('8051a0b3-cbc2-4036-99f1-ba67717ed560', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:16:21'),
('80623bfe-c89f-4294-80a0-f793a9115d9d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:57'),
('806a9262-f58a-4f04-bdcb-66de70eddb6c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:05:20'),
('80832376-d06f-4fd1-ad7b-3d4d0c9a2225', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 16:28:01'),
('8089819f-c185-4358-94b2-5b4cb6f9c804', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:48:33'),
('80b127ad-99ff-443e-b0bc-f8b6ec960000', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:39:52'),
('80cadc8c-4508-4edf-8638-4176f43adab1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:38:40'),
('80d00a1f-6904-4f78-b863-e9883f4e4fca', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:23:45'),
('80f0e9c3-855c-4658-818d-907dade17191', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:45:09'),
('80f1b051-1c49-4602-a6f0-8118cd00147e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:36:09'),
('80f59330-316f-4a69-89a7-d8b13452dd15', 'b892980b-1cca-4c49-8620-6c2823a5f812', 180, 0, '2026-11-27 12:00:04'),
('8105b27e-f32e-4ab1-93ba-9b83dd303f0e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:57:37'),
('8106c8ce-8879-41d1-815b-7935148d289f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:19:17'),
('810dc67f-729c-48f6-8aaa-d0eb027cbb57', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:30:17'),
('81199536-c059-4f48-ac53-8d56d0eb011f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:25:00'),
('813cbd9f-b7f1-48a2-99d3-b3458b1fe1a5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:37:20'),
('814aa15f-9736-45d2-b4a2-1b7de71ffdc6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:22:11'),
('815e4d01-766c-4513-b1d3-f7cb89c58397', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:04'),
('816e56b2-64f0-4bb4-84bf-2e8b22410913', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:07:35'),
('81a424f9-d052-4eca-be2e-9e23188e63bb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:32:52'),
('8208229d-2e2a-434f-8ccb-a215fad580b2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:53:15'),
('824ff7a2-7ca7-4494-bbc1-ad0dcc24ff6d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:23:40'),
('824ff87a-f8c7-4768-8b8c-e54787264aea', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:27:29'),
('82803309-3312-4829-bbc3-8fbe57bb6700', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:27:36'),
('8285876f-bf80-40fe-b329-bf64e726844f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:02:20'),
('82a28e5d-2124-444c-bfeb-074b754481b0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:51:09'),
('82e47bf2-67bf-4ee7-b235-0f538512edd8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:53:20'),
('82e549bd-1efc-41ef-88cb-a0cd906594d0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:52:29'),
('82e6f559-6487-4889-947f-e3077a12546f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:39:33'),
('830463e3-081a-4a98-bc5a-7878e818f850', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:25:36'),
('831231d9-33a8-4758-9a29-bcd0f58c5b85', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:47:36'),
('83222270-d67e-4473-bd38-dde45380305c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:51:20'),
('83385196-b676-4cec-ad1b-ca89a017ec99', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:25:28'),
('835640df-c04a-4d1c-b7be-ed0fc061c84d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:14:41'),
('8375943c-d3f1-403f-80bd-f209e8e7ee8b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:18:01'),
('83773635-3b09-4ca7-b376-07e4f3878876', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:02:00'),
('837b6be4-2e00-41c2-95ee-e8d49ceb561a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:08:20'),
('83b1233e-9b6b-4daa-8ce6-b3d0e599367b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:07'),
('83d42083-8803-48a9-b74f-d089726ab0df', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:45:05'),
('84160f76-41cd-49cb-8d1f-624a3a4b14de', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:55:33'),
('8429aff4-d506-4d89-825e-4d5995d12179', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:46:36'),
('842b247f-093c-46be-a6b1-e5c24f6c81a8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:13:57'),
('842e17fb-58c5-4616-b79f-88fac4a9ba88', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:38:42'),
('842e5b0c-3699-4152-82ef-2f066e86e09b', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:37:42'),
('844c2b0f-ab88-4a2e-b365-c418e9213bc1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:11:36'),
('8471db70-4309-49a3-9223-78cf87290088', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:08:17'),
('848c126d-23ec-4a4c-b319-a7809444b7a2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:24:45'),
('849b6535-5c34-4be1-a62d-346860cbbf62', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:29:05'),
('84a2bd95-d5d1-4294-bc89-8f6c1df32470', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:31:29'),
('84ad6968-a76f-4068-b834-fd32aa4d97f7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:00:37'),
('84b00c00-7ff6-47f0-aa6f-802297dee7f4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 12:02:29'),
('84bd07ab-3915-44b7-b84a-ebf8c6d4483f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:15:27'),
('8517a976-c918-4d26-8dd6-43aa5e31d56d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:46:53'),
('8518b96c-e66f-47e9-8904-2d7e924d1810', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:31:45'),
('8542c0aa-ff84-42d5-b9bd-e62e17118cb3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:54:40'),
('854614e6-84fd-4179-9e05-b1e63f1c5676', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:57:53'),
('8578256e-ed4c-49cc-bf3f-c3438482ba8e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:52:00'),
('857ba958-203a-49b2-9c42-dbc5bf9c49ad', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:34:00'),
('857fb1fe-72a4-40a6-902e-e32341f74f86', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:36'),
('8583e0aa-9182-4fa4-8610-3e5fc6e489bb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:41:37'),
('85872500-95a2-4d77-832c-05a055e118ea', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:07:57'),
('858e684f-ddc7-4f4d-8469-d607224feaf6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:43:40'),
('85a041aa-702a-49f7-8e12-07741c5030f4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:43:20'),
('85a6678b-5183-474f-8921-bce09caaa25d', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 31, 0, '2026-11-27 10:42:36'),
('85b4bfb1-aa92-40eb-b408-9c3371e7bb4d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:28:40'),
('85b935d3-8b21-4cc7-a264-7bb13e98afbe', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:54:57'),
('85cc5f35-ffa0-47f2-a9b4-4b573444b29e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:42:59'),
('85fa02ec-6241-4eec-bf79-76fcd5679826', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:01:35'),
('860b4bbb-fe49-4156-bfcc-11a3d4c90737', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:15:01'),
('86254300-f128-4e47-af95-f746fe444554', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:22:55'),
('862bf438-bee5-41f3-9238-ba301dacf0f9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:44:20'),
('8654ad59-4bd9-4918-8fa9-e5f72c011c0c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:05:40'),
('865bd4a7-8a7e-4dcc-99c3-f7dd500911e5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:22:17'),
('8660ec11-23f0-47da-a6a6-056823fca7c6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:04:20'),
('8688b875-ad5e-4bd8-ad23-394aee19aadd', '6df9b34e-4fad-484f-8a5b-ed7593bc0976', 20, 0, '2026-11-18 12:01:35'),
('86a08f4a-2741-480e-ad1b-dbfd15187a15', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:51:00'),
('86a288a6-a71d-4072-8284-31024eb95bd2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:53:53'),
('86bc63ef-828e-4f05-850f-5bc75360d0e0', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:38'),
('86c21d25-0615-4e28-9857-de0eebd7621a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:31:49'),
('86f5e0f0-2675-40c8-970a-a25bdb90045e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:55:40'),
('8710b7b2-2608-4608-8afd-6de2ad6cfded', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:38:17'),
('8714f2bd-b6b3-4f99-b9c7-bfc6ce104548', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 18:47:34'),
('87178e4e-e59a-4e30-9bf3-90bb9563c749', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 18:12:55'),
('873dd830-d87f-4e28-9ba1-c228c52a2409', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:42:00'),
('8748ec6b-7174-4659-b76f-d3b7ea55a4ce', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:11:17'),
('874bcabb-e6c4-4cab-8f33-d826d992d21b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 15:10:04'),
('874e4872-3479-4cbd-a4b5-6e2ea70dd64e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:59:00'),
('87590061-e40a-4905-8fba-2a2635b634fc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:29:17'),
('876c30ae-464f-4a86-b39b-b33af4627502', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:33'),
('877d0ac1-f2ba-4461-8157-fcb9537c10fe', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:51:53'),
('87c3fa0e-913b-4116-8274-39e0025333e7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:13:21'),
('884535cf-af37-40e3-8a96-54a68899dc11', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:06'),
('88498b0b-07f4-4193-8387-702d14be5cdc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:30:33'),
('884e166a-88c2-4921-9b52-73460068d700', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:42:12'),
('88837b2f-0e0a-4a70-b71b-c4938897f8d8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:43:37'),
('88b17be9-7cbe-4b25-a9ea-7246b63a48f6', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:15:45'),
('88fb0b24-fb98-41d5-a99f-fbe6b79abcfb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:42:20'),
('89122eb4-0e85-4aa6-84f0-70d1f149d4df', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:13:40'),
('8932dff7-4a57-44e6-8683-72f58c1e7f26', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:35:43'),
('893eaa4a-6cde-41f5-8da7-b7a018fcb0ce', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:42:37'),
('89412553-40c6-4554-a99e-54e7370d58e1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:40:05'),
('8944d619-c5d0-4185-904d-66ead94fac92', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:37:40'),
('895e323b-1f81-4805-bef8-3e4bd0fc2e80', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:42:37'),
('896567ca-0dfd-4c94-bad6-7001d8f55e74', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:15:21'),
('89882631-9a4e-40ed-86f0-5feb746fff41', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:31:00'),
('8988bc8a-e1b9-479b-ae1e-b66974259d95', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:42'),
('8994bdbf-47e5-4937-ab87-51b59d31a28d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:25:36'),
('89a97041-c95c-4bba-98ae-a953d909b663', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:10:17'),
('89baf52d-bae2-4c73-8270-3f4601f00c7a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:20:53'),
('89bb7127-d9f3-44ba-a007-c1cf7596de23', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:01:07'),
('89ccc258-07a9-4da2-b4ab-cfd6a59cb032', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:37:21'),
('89ce7ee5-5988-498f-a3c1-9f273189d283', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:10:41'),
('89d569fc-5b17-4920-94ae-6ad3aa6ba79a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:20:37'),
('8a0611c4-faed-462d-925c-2690e2ffbbc5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:32:15'),
('8a0c67c4-f240-4ba8-a1fb-dc8c6d4b2480', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:59:03'),
('8a14e108-e20f-4044-9059-442391062e8a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:01:35'),
('8a47f68c-1641-4d93-9c5f-b37149f2e207', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:37:20'),
('8a48d4bf-8dae-459e-ad00-890a423dfa34', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:37:17'),
('8a5a05a8-8ffe-48d0-b191-736215740ba1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:18:17'),
('8a5c0641-9487-44dc-a24b-cf830560311c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:30:12'),
('8a5fb424-f88a-4948-adc1-72693a238e79', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:12:57'),
('8a92b30e-1d9e-4b95-b707-e1496b92b7ab', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:41:57'),
('8a975577-b18a-4e49-aa9c-295261500a05', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:31:40'),
('8ae6996f-42f8-4640-92e1-a9e6c9ab4ae2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:05:17'),
('8b013cb8-2ca9-4201-8267-7d7418cf0ea1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:13:20'),
('8b42ca77-343d-42cd-a247-8c0f31a623b6', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 16:27:58'),
('8b7574fb-25f3-4f63-b040-c237c1e1fa3e', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:38:58'),
('8bab705e-226a-4cea-bac2-87082a491048', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:53:37'),
('8bb1d3a2-1925-4e07-9710-9c88f3a53caa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:39:37'),
('8bf02dd3-eee7-4561-9111-52489d0839c9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:49:37'),
('8bf61a39-f028-4347-ba80-5295a02e864e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:58'),
('8c2566d1-be24-4a22-8d24-2118394efc02', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:56:09'),
('8c37aec8-0b53-424a-b9e6-323345e90740', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:17:57'),
('8c489882-7a2c-4c7d-881c-5ac0158684ac', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:52:33'),
('8c57b8ea-61f4-472d-b557-7976dde173d6', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:38'),
('8c6bdecd-4cec-41a1-9268-fe748859eebc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:39:17'),
('8c7a87f1-8a50-4a61-aba0-0a1eed06a12d', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:40:24'),
('8c8bbac0-e36f-4d47-8738-b01a128638b2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:59:43'),
('8cb05b0f-2a2c-4c07-af5e-bbf10ac39b09', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:53:36'),
('8ce864ab-1761-48c7-9cd3-35687a2a5f44', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:35:36'),
('8ce9367f-16f0-4c00-a9f5-a2a2ccb4f357', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:41:17'),
('8ced4f36-278a-4951-8547-d2a8904a1407', '6df9b34e-4fad-484f-8a5b-ed7593bc0976', 0, 1, '2026-11-18 12:00:29'),
('8cfd0b23-e937-459e-a79b-8ad61db64d98', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:40:52'),
('8d2548fd-445b-4c1f-8195-1ceaf9003eed', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:45:20'),
('8d34bf5b-6466-4324-8b5a-53ea635a0172', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:56:20'),
('8d519f86-37b7-4988-938e-f5ccbb25c4b3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:21:25'),
('8d600488-460e-4017-8e16-29c841051d36', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:41:21'),
('8d656fb7-224b-453a-9945-6fe5a81b4b2b', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:34'),
('8d79a6aa-561a-458a-a5ca-508c98928e72', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:59:36'),
('8d85d848-df68-4e69-952e-41ddefd162c6', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:12:27'),
('8da0966b-d988-4a4e-a33a-e194383a44b5', '1caeede2-86bc-48e8-8f94-2b2058a5251b', 9, 0, '2026-12-04 14:09:05'),
('8db97cc7-8cde-46c2-8eb3-c8b089a225cd', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:37:20'),
('8dbecd0f-a0bb-4e4f-bf26-f9cffcdc7a9c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:49:22'),
('8defdb33-b9e3-4ad7-8e3c-0eac0124283e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:16:00'),
('8df5d782-2e93-4dad-af1a-97534b489e59', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:12:17'),
('8e0dd95c-4d89-45f0-9506-6bb53eeae8ae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:59:47'),
('8e4529f0-7209-4ac9-8240-4cd6c6f9abe8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:53:00'),
('8e674446-ff4c-4488-b4a9-5639dc45f81b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:46:36'),
('8e6977ba-6c72-4d7b-89b0-fdb3690dd25c', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:37'),
('8e9f2373-ff5d-44a0-809b-d1e83a6f5b93', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 10:41:13'),
('8ea22933-7004-404a-a913-6839575da23a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:19:53'),
('8eda1e5a-e2c1-4a7a-bf2d-85e39c307cff', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:56:53'),
('8edd4ff5-53c5-4714-b377-4cb8022268b1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:12:37'),
('8ee65630-b512-401e-90db-2f0936ce64be', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:42:00'),
('8ef7ac8d-017b-4e22-8fcd-6e3bc9ca8a7c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:39:40'),
('8ef8d39d-4740-4614-94d0-565f1d0b635b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:05:56'),
('8f128323-0fee-45d2-ac61-e3ffea3893e7', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:42:37'),
('8f25a18e-99aa-4be7-8f18-de2177bd7f75', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:41:59'),
('8f61133d-e59e-4296-b4b8-87ac3c210127', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:07'),
('8f6803ae-4135-4671-ae5b-e2e9a58d227f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:47:37'),
('8f7fef3c-131e-4976-b544-92ac4e95c22d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:55:36'),
('8fda285d-9405-401b-b5c7-145446c8993f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:21:15'),
('8fe7f96d-ee25-4fa1-9d6c-c2fa16228d39', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:09:21'),
('90347a15-29dc-4a10-a74e-a00993d03afe', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:22:25'),
('90a014b7-8499-4590-bdc9-9f07b59623ed', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:01:57'),
('90b98737-8e46-4f84-9cc3-a494c3ccd00e', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:23'),
('90c5cdf2-dd93-4191-b9ec-65479100914e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:52:57'),
('90cc7bad-e2cb-4072-9b35-e11c3f99919c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:20:53'),
('90ea053d-ca7f-407f-8eb0-32ff9915f9d4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:53:35'),
('90f313eb-9c88-4106-bbbc-cce513f3bed6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:43:28'),
('90f5989b-0cda-44e6-a93c-bec0eb60eb0a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:40:53'),
('9101ac20-dc0a-431e-a4d7-65925e3748b4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 10:38:14'),
('9125e1a9-87cf-4731-8b18-e5686ccad3e8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:14:37'),
('91544f54-1b11-4f7b-b113-ae0a8ca43c34', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:38'),
('915d7dd1-ba41-4a73-81c7-a292ec6e95fb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:01:56'),
('9177f7e6-a491-444e-91a9-b448c70ba967', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:17:43'),
('918b9231-923d-46c8-8230-a7e4331ea809', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:08:36'),
('91d3640c-658f-4812-bc21-bcecb7d0be55', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:07:37'),
('91e865a1-86cf-471e-b5b4-6e5069814d1b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:36:53'),
('924ba564-f2ef-4a68-9d17-6cbbb9f929ab', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:42:17'),
('927fa432-bf2e-46ee-8e87-c5ff829ece13', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:42:23'),
('92cf32ed-a844-477e-8347-d703fdc1907d', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:43:46'),
('92d419a6-1802-4ef6-a8c0-b4886a185086', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:58:36'),
('930bdc03-f14a-4fa1-a781-b2091a7fbd5b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:33:09'),
('9317e5e3-0e15-4a5f-ae0b-abbcc31885da', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:49:53'),
('933c4fa1-1b5e-465f-9b1b-a1964f19aa32', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:20:25'),
('933ec8d0-13d4-4645-a07b-a05988369248', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:32:23'),
('934d7370-6993-4923-a6cb-8b09e3aa8262', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:53:57'),
('9356c65a-8a8d-4657-8625-0791fddeb487', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:40:41'),
('9363e071-5993-4761-a633-f2b54644c253', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:55:20'),
('936cf243-8ec4-46c5-9f79-f299b42d49e5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:02:32'),
('93830942-4ca7-4924-9822-0e13337fc649', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:31:40'),
('93c486e6-d919-4672-947b-09ace4a991aa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:51:53'),
('93cd204f-7092-4751-a2e2-18dd8e597f12', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:52:33'),
('93deac7a-509f-4b9c-a315-4ef49a0ac672', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:20:40'),
('93fba107-d34e-468f-93ff-69363da5f72b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:22:36'),
('9400a960-daee-406b-a42b-50359adebf7b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:07:37'),
('9404d68d-b77d-4ac9-ac53-9f66a4ce7231', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:36:37'),
('940b8adc-5745-45bd-ba77-fcc1ecd73b8c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:54:40'),
('94279cce-565d-4ed9-94f8-d22ae11a184e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:09:44'),
('943dd22c-2b68-4582-b34c-0907bfc0b257', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 15:13:05'),
('946b7bd5-03f0-47ab-8729-038f24546e2a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:48:53'),
('9482b992-f466-4384-9786-d3e2b0a6bc23', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:44:36'),
('95036e4b-6441-41b1-bc80-fc66a0ed81e1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:30:40'),
('950bed43-4243-4fc1-aadb-9ae0bc259986', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:38:47'),
('952e6a04-bf96-4901-85b1-fd8e230e003a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:17:37'),
('95535117-3472-4ee2-972f-96a60eb61b09', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:31:44'),
('95734f49-bee4-4ba6-8aa8-87fc68709183', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:15:40'),
('9574ae93-c1b0-4c09-945a-92428caa1934', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:37:18'),
('95781656-9fcf-46b9-a148-404d45aaff77', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:03:17'),
('957c48bf-1460-4391-ac07-425cf48da110', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:04:00'),
('9591929e-9e41-4ec0-b077-ad4474b8ddc9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:13:32'),
('959c6e64-1c17-4c42-a02a-1700f1b2c16a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:32:53'),
('95b7966f-5930-4d28-8595-2b32bbdc9ee0', 'e120e6ac-22be-427c-ac95-12a05429df03', 0, 1, '2026-11-04 11:03:20'),
('95bae7bc-e408-4705-b51b-07049b75d77e', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:03:37'),
('95e0f1a2-0f6a-4f11-8e4a-d9964bf624d2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:35:45'),
('95e9c321-387f-44d8-a684-c0a3f2706b7d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:47:13'),
('95fd822e-760e-4a0c-a453-91b16f1345b1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:17:20'),
('96082c8a-b3c4-4abc-9791-d30757b64268', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:40:40'),
('96084e7a-17cb-402d-8db7-396e90946da2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:49:57'),
('960fc1ae-c082-48fc-82ac-f2eb1ee6cbb5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:49:37'),
('961e3f56-90e7-474d-8868-f8d5467242de', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:18:57'),
('9622dc26-c0a8-42ff-a716-9ead49ac50a0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:19:45'),
('9633ccfa-6fd3-43d1-941a-c996e0c3a22e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:08:33'),
('9642bc15-caa2-4d0a-a774-a4ee125f0ba2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:59:36'),
('96431feb-84a4-45d6-83d1-5279187816e7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:17:37'),
('9656e94e-1de1-4cdf-bf56-efa90c7810c7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:31:20'),
('966e29a5-4d0e-42e2-b763-2daa077dfbc1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:05:57'),
('96980317-b814-4c56-b5a8-ad2f70ed1e0b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:46:40'),
('96d0dd38-7f30-4ed3-976e-7ec5ab0e5770', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:12:22'),
('96ff70ce-3e98-4b80-9f24-598fa43947ef', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:15:37'),
('970451c6-dc12-48ca-b586-1c6f6b40881c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:28:40'),
('9717023c-53cd-44c0-b180-bde9dd8abc88', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:31:25'),
('971aad5a-9542-4325-ac7e-3d6200fcb353', 'b892980b-1cca-4c49-8620-6c2823a5f812', 10, 1, '2026-11-06 17:05:59'),
('971bc5b8-99c5-4486-b1c4-742bf2222ff5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:33:17'),
('97252977-42d2-48b8-8c8d-dbcb83d1fe42', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:51:40'),
('97577c23-437c-44a0-b5ae-d42100e08749', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 10:45:31'),
('97584613-9002-4e73-992d-709d407f3f30', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:56:13'),
('975b0c2e-79c0-4540-a3f6-db995f8b19c0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:51'),
('979c019a-68cc-4175-9755-ba813f490eae', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 180, 0, '2026-11-27 13:08:24'),
('979d670b-754b-4aae-9ea6-e5a6e838a090', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:48:36'),
('979ee241-1342-4732-a713-b7205a873300', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:53:09'),
('97a65d60-9a22-4570-8358-b8659831d009', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:36:00'),
('97ab0146-1a24-4e5a-ac28-e3bd5e68aff1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:34:40'),
('97b9df5e-84b2-4af1-a992-cd941f9067cd', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:31:37'),
('97c40c6b-16cc-4600-90c6-dfbcf641eeeb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:42:00'),
('97c6b9db-fb3d-4363-82ed-999de559947f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:04:20'),
('97dc1171-5fad-4156-80aa-6bab36cb7e63', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:37:36'),
('97e0ee1e-df79-400f-814a-bc4e5106724c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:59:36'),
('97ea05eb-06cf-430d-8cda-b7c2ae0d9c7b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:04:00'),
('980849cc-0462-4de0-9592-7a89a2e36456', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:50:09'),
('98131e8d-6579-40f4-bb7d-73aa0b22251c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:49:10'),
('982b3fed-2b46-439b-95e8-f2e53ecd3bf7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:52'),
('982e1fda-f083-46d2-b05c-eb1b02a7db16', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:40:09'),
('983fd452-ab56-4b4c-947b-38a4dbe85404', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:09:37'),
('985ff314-d5ee-4469-97b2-b8ceafbf26f1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:35:52'),
('98b36c00-815d-4899-a02a-d0bfc8fcad3a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:08:57'),
('98d0ab95-0f30-4e49-91ac-cddffdb9f025', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:50'),
('98d3de0c-056a-437f-8a62-8ab3ec6c904f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:58:27'),
('98d5c3b5-9569-4808-b81e-0f7cb21f37fa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:25:20'),
('98ffc85c-75a2-42cd-9b04-2cc78988640d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:11:57'),
('990ee95b-0c07-42f4-9603-25df5dd07286', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:05:14'),
('991496ca-2b5f-40f7-b4b4-79537d3bea31', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:47:33'),
('991a9725-174a-427d-8ae7-680245342319', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:03:57'),
('991fa8e1-0bda-4f8a-8a36-39528141c3a4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:49:36'),
('99436cd8-dc54-4675-8d6d-0a9e5f3ddd2a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:08:00'),
('994adbcf-47e1-483a-b014-0a99b8033ec7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:18:37'),
('99565150-2323-4544-8312-17a349bfca54', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:33:05'),
('9978b284-944d-4e1d-8853-df1d42128ae1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:33:57'),
('99836a13-7dbd-4769-98d9-593f0306ccb0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:27:37'),
('9997563f-b26f-412f-aa5f-e476eedd2b53', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:38:41'),
('99a91541-28a5-4a14-8601-8eaf0641235f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:51:36'),
('99b1a3a9-64a9-40de-aac0-b52fc66f5038', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:24:00'),
('99b5f3fe-92bc-4ab3-8597-5cdec8d17142', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:08:40'),
('99c2d39f-953d-4436-838c-07dc1842d650', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:51:40'),
('99f5e4f6-4646-46bb-854a-4d5a499f0e7c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:57:00'),
('99f79ea6-ffbc-4549-a8dd-78a8e7823b4f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:10:36'),
('99f9f462-af1e-4f77-8f1a-d3af09ce54b6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:47:53'),
('9a10622e-364b-4071-be8b-eb447d8cd639', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:53:44'),
('9a3e87e5-29d5-4656-80bb-7e84eb46645a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:21:18'),
('9a445d17-4ed1-45dd-aa04-417ed3ca2656', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:37:40'),
('9a6520ac-8321-4cfa-817d-0c7e6302ad4d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:49:36'),
('9a7fd6e7-ca17-4d3d-a547-717a6f237a8c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:11:05'),
('9aa45d92-3f0b-4ef5-b64c-2b03797443e4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:31:52'),
('9abbea95-6aae-4e75-9e06-3ac693ad47f7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:07:32'),
('9aee783b-d452-4b89-8c57-814fdc73812f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:12:37'),
('9b330a64-87b8-4a8c-a67a-35d3251452f9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:14:17'),
('9b88d849-79af-45bf-9ad0-2d08c62669e9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:11:36'),
('9b8c15d9-b530-4455-ab1d-c49776e6b2a5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:23:55'),
('9b994001-3f74-4fbe-8683-5c70119fe4c5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:53:33'),
('9ba56edb-6720-4e14-ab52-c712df1550c0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:34:55'),
('9bb68d2c-0d22-4f8c-9252-2afe88e824e4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:52'),
('9bcef168-124d-4fb3-b076-744bafb7b759', 'c590d325-670f-4e86-a10e-3d68adf53084', 30, 1, '2026-10-23 14:01:30'),
('9bda7bc6-66b2-4454-8b18-1d21d35aa234', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:57:20'),
('9be7689b-e5bb-42aa-8d28-7223e9fb7bb0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:22:51'),
('9bf790c8-dc37-42ac-b041-f7831a0dc35b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:49'),
('9c0a3301-f230-42f2-8081-6eac20d78a55', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:47:00'),
('9c0c75d9-11e2-481a-a20f-54f87ec41ab8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:20:57'),
('9c0e0434-ac7c-458c-9728-72f3200c0077', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:03:00'),
('9c33d334-ff85-42f7-842d-6402ea2b350f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:01:17'),
('9c349948-d665-46a9-9741-2153a414bc75', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:49'),
('9c4bcf52-08d1-4a80-b003-1219b93efdc1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:36:57'),
('9c84efe7-e7c2-425e-a27d-9df898716191', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 10:53:32'),
('9c9201f8-7e17-40d9-9898-13ea928f2694', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:56:49'),
('9cab21c3-7ff9-4467-9e8b-86878f7c75f6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:39:04'),
('9cbd1315-910d-4e12-81a5-86b785f2574d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:29:32'),
('9cd0240e-3224-4f31-a39b-fcf4f56083ac', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:54:35'),
('9d145b02-5d99-4857-8fc4-924abb98c258', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:48:35'),
('9d4ef0c2-91c4-41cb-b2f7-3aa7056ad382', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:23:36'),
('9d5fcff8-6b4c-4ea1-b5c3-01c891599ed3', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 25, 0, '2026-11-27 13:10:23'),
('9d65f6d8-dc22-4d09-ab5a-c1b4feb806ec', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:58:53'),
('9df3794d-4546-4e1d-94cc-fc5b92db52da', 'b892980b-1cca-4c49-8620-6c2823a5f812', 120, 1, '2026-11-06 17:59:57'),
('9e0282f1-65aa-458d-9455-3bae686c1fde', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:45:57'),
('9e02943b-3a02-4618-b1ab-5ca85e14b67f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:01:37'),
('9e039668-9065-4e8c-8aa4-20047e6d388b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:13:05'),
('9e0b685b-2e41-47cc-aa57-4db1be27db9f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:28:15'),
('9e17cf81-ff79-4c32-a910-b1c359e1e668', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:11:30'),
('9e19c416-86de-4137-b9fb-59a11a650de7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:19:20'),
('9e5b4c90-a6d4-4f19-aa05-a0573154dbcc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:11:37'),
('9e70f53e-ef68-4318-8e16-4ca30bdb2d02', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:00:36'),
('9e970fd2-e133-4658-a12e-d9b6c476857a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:21:53'),
('9ea3c09e-9fe6-44c4-bd43-f2ce7396117f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:07:12'),
('9ea6bd3c-7b7d-476a-8964-54d806041c63', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:25:40'),
('9ea8c1dc-adca-483b-992c-46b77091f050', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:32:13'),
('9eb24573-e502-437a-a689-076607fa9953', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:44:37'),
('9ecbeb81-a896-4cae-956e-bccf71297445', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:54:15'),
('9ed0a99c-7a14-46a3-b2d2-24fb2cb23aa7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:08:57'),
('9ed86361-dd6e-4331-8179-5ffffdb2315e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:35:20'),
('9edbef6e-8d90-4ecb-a91e-c427ad5d448d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 11:52:15'),
('9ee9e842-1174-49d3-acf7-6dd076d1568c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:20:15'),
('9ef8c02a-4ead-476c-8433-c181b33b2c26', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:28:37'),
('9f122449-7895-4501-86f6-62f534d2c8d0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:36:01'),
('9f4bbdb0-e057-477f-9855-136992a8099f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:35:09'),
('9f6bc0a4-9776-47df-9cd8-204b70773298', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:46:51'),
('9f6db47f-42cd-4a8e-9fca-4fe5d4b252dc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:27:45'),
('9f7d1f55-9944-4f0a-ac59-f33d35dadabf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:05:12'),
('9f7dc57a-7b46-4c02-8267-82803f463056', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:43:20'),
('9f81c368-c0f2-4de7-a3c4-4c1cd112d103', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:47:29'),
('9fdbffd5-71f3-4e71-b93f-0228298849c3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:46:53'),
('a004c169-bc9a-4130-bc00-99a953b3dc36', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:43:12'),
('a00de292-ee4c-4e30-80ee-ce9a5cdd64cd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:41:40'),
('a00e25ac-7702-41ba-a4cc-ce1affa03c61', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:32:20'),
('a04381fc-d3a9-438c-8bc5-e5d85856b847', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:27:40'),
('a04a864c-b32c-4e5e-800e-285cc9ae8a38', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:10:20'),
('a052a69b-c327-497d-8a24-a9ae50ceda3e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:16:05'),
('a0540ab5-c7de-4f28-9846-a25c77af2c92', '1caeede2-86bc-48e8-8f94-2b2058a5251b', 0, 1, '2026-12-04 14:09:04'),
('a07c1d0f-d0f3-47b7-82bd-2e220ea55392', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:34:53'),
('a09d9cf6-ef49-44db-9293-a4a3652f74b5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:50:36'),
('a0a07f1a-d2ca-46c4-9577-b25ab790d1b2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:04'),
('a0c666b4-3c00-4c84-9bb0-f0aa03c732c0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:30:20'),
('a0cd8817-1b3a-4b99-bebd-64379c32db1f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:26:40'),
('a0d2fb9b-efaa-419e-9111-d81011e8c0b4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:52:20'),
('a0fbec76-b5f0-48d2-bb44-b92a1ed7634f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:09:20'),
('a0fd4e81-a3d3-431a-9742-7cf2516f1fc8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:21:55'),
('a1022e07-04bd-45eb-a46a-725d48860484', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:40:03'),
('a112d40c-2120-4857-957a-b3676f1fffea', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:56:37'),
('a11bbdd0-450e-440e-8a44-e50f22b66107', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:29:13'),
('a11bdbad-d5d6-4260-a6f7-9c7fe57e60c6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:19:37'),
('a1220ced-0e22-4ce8-8b9f-d9f203eee79f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:50:20'),
('a1589863-445c-44c2-9953-81c1c70e5932', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:50:53'),
('a173141f-db04-498e-a66a-98a694eadce0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:41:36'),
('a17e96ed-6e7b-40a1-8133-651de7a53519', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:30:32'),
('a1835897-f988-448e-b1e0-91b1762029c1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:28:49'),
('a1a15f62-3cad-4953-b9cc-848d1dd7c193', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:32:57'),
('a1b32b54-1d5e-463c-aec3-ac35857d2866', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:01:06'),
('a1c83dfd-49a9-479c-82b9-f241b6d003c1', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:36'),
('a1c9fc71-d1bb-4f9f-8bb0-96b2198d8512', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:48:40'),
('a1caf265-5299-41b1-a736-82230efb83f5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:41:40'),
('a21db20c-6b23-4aa1-81cf-3b2cc78e50c6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:06'),
('a23433a0-4a7c-477b-ba0d-0e1131d884c9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:40:29'),
('a2557735-853e-4854-959e-ff00c8bd3ce6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:49:49'),
('a255d859-0001-40fa-8d96-2245803ced76', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:08:00'),
('a25f9b85-4d10-4ebc-8831-d23e5a6b336b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:44:17'),
('a2d00c53-0266-4234-a3cf-a6d455abd5de', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:39:02'),
('a2f353d2-73aa-4dbd-9598-7db03bfc1a4c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:13:36'),
('a2ffbe36-aeac-4c4e-80b2-de8623efd249', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:55:00'),
('a306f6f0-f0e2-4b29-ae05-6ee23d8ea1ac', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:39:49'),
('a30ceefe-a52d-4737-847b-c5d6ea493e6c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:51:20'),
('a321a0d1-498f-4e11-87df-add4071e0a82', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:01:13'),
('a323daa8-d4ab-4095-a154-229ccfdcd141', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:17:57'),
('a329c7c2-0615-4401-854c-1fb6ca806e0a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:09:00'),
('a32d381e-8c42-4213-a1a6-dd8575d903b4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:08:45'),
('a357d58d-a59c-4479-93f3-b116a48f9cc7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:07');
INSERT INTO `progresso_leitura` (`id`, `biblioteca_id`, `tempo_leitura_segundos`, `paginas_lidas_sessao`, `registrado_em`) VALUES
('a35f2a85-8cb4-48c8-8885-8f69e97e4985', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:41'),
('a37c206a-f0a8-438d-8eac-ae2e3ff3b3d9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:57:33'),
('a3a619ea-90fa-41ba-9303-8390c03071db', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:13:20'),
('a3b25fb2-994d-4c0a-9994-be0a530220d6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:49:39'),
('a3dc512c-3ab3-425b-96d7-000ea9938aa6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:09:05'),
('a4124472-a4bb-4c1b-8dba-86dd028bc3ae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:55:37'),
('a4137bc7-53c9-4b59-842b-dff9fbe0a46b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:59:55'),
('a414a06f-5fb6-486b-9070-ab846d907d64', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:58:09'),
('a4315bd6-fe46-4116-9935-84e2b0c11106', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:41:53'),
('a445965e-67c6-43df-9eab-453efe9ef525', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:38:44'),
('a44e5beb-c998-4e03-b354-4674c6c23cc2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:39:09'),
('a471badd-21ed-485d-ab9d-712ad04a24de', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:48:29'),
('a47f8d5e-c85c-44a2-a230-a7100417d820', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:59:35'),
('a49e4183-eb88-47bd-abdb-89f2ce49933e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:54:47'),
('a4a5edb3-7332-4648-93a1-c8a9c2230a9a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:43:17'),
('a4d2dfd1-2efc-439d-a588-28186bd925ad', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:27:36'),
('a4dd3b0a-9aed-4262-99a3-03ba8259a874', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:15:25'),
('a4f84d52-9b49-4b2e-8dca-0fc663c219ad', 'b892980b-1cca-4c49-8620-6c2823a5f812', 30, 0, '2026-11-27 12:14:47'),
('a5090c35-0916-4fbe-bd08-059e4fddfdee', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:16:30'),
('a54eb842-a9dd-4d7f-8f4c-fb3571595916', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:15:00'),
('a55f7117-0ffa-4999-b121-491463eb5718', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 12:02:49'),
('a5746c2c-821e-410e-9d6d-fddbc5e8a6fd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:45:17'),
('a5755bd9-f3d2-40ab-b665-fefe72ecf52c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:44:20'),
('a5876c79-1e5a-4d91-a8b7-7d5e2664d537', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:29:45'),
('a58877ce-caa6-412b-8773-ac41c9ecfbd9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:49:37'),
('a596ebdb-5b91-4457-bc04-395a9255aa3a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:36:45'),
('a598c888-10f9-4466-898f-4d9306b98c09', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:05:51'),
('a5a41213-5eb4-4b8f-a069-39255f67eb64', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:07:20'),
('a5aadaf2-19b9-4cbb-a21f-86d2ee58727d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:49:36'),
('a5efe104-6242-4d8c-b4e5-d6ebc27328fe', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:21:45'),
('a5f73cbc-3c7d-4c4a-b261-15a8d786569f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:25:17'),
('a614971a-b720-4d5f-a843-16d2436482f6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:39:37'),
('a6272d97-a77c-43b0-a154-d33a380616c4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:44:20'),
('a62a3b3e-e1ad-4249-a46e-581590d593d5', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:37'),
('a64e9571-4278-44c9-b426-7b42187847a1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:26:00'),
('a65e71ec-1dcf-468a-9171-684ecba20609', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:18:55'),
('a68f4bc1-ca52-43fe-8063-2f013c15882e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:20:44'),
('a6c31ac0-4121-4c4f-b73d-9cc1b8c5751a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:16:20'),
('a6e18022-115d-4938-9cbe-2b9d3ffdb737', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:41:00'),
('a6fc3ee8-12c6-4f25-852a-145f4afddae8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:59:27'),
('a70438a7-90b7-4e89-8aea-4a281e7c5b72', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:41:17'),
('a719e637-fd2f-4c28-9e66-e26879e9b7d3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:29:20'),
('a738e5e9-fef7-4fd5-a40e-4c536eb7bfad', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:59:13'),
('a78e1fa0-4823-44b7-abf2-3252f5e5cfa6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:30:09'),
('a79bdf6f-9119-43fb-aa2e-820526b23bfd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:46:45'),
('a7ee04d8-3168-4a5a-bcf2-d5543c4a7c8e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:46:23'),
('a7ef684b-54d1-44af-9d08-a6a356422872', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:17:40'),
('a7fd903c-7cd2-4a94-960d-f3d4dc35cae4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:20:45'),
('a8052802-15c9-4f95-9c73-fc41c92561bb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:09:52'),
('a8062e92-5d8a-4394-b22e-6036384a8565', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:57:49'),
('a8157a0f-0f48-4574-87b1-c2436d03df9c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:31:32'),
('a81bb883-34e0-481c-a9ce-194ef5a732fa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:30:17'),
('a8695be9-63f2-4c0b-b9b8-6c09e19160d4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:40:32'),
('a877182c-93f0-47d7-a7f1-63e0a89fd7ea', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:40:31'),
('a8927b4a-c9d4-4ae8-86d5-db8ed15be677', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:52:46'),
('a897087d-2dc8-4e02-8ddb-fdda663094c0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:11:52'),
('a8b34816-486c-4989-a8c6-763178c4d805', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:06:37'),
('a944e1f7-b702-40a0-9a81-cb65aaf92d63', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:06:40'),
('a9469380-8d0e-46ac-bc8d-e24ac4bc0ba8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:42:37'),
('a94af330-a91d-42ec-9b6c-c2763ef6ff48', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:02:37'),
('a9501989-da55-4e4c-8aaa-2811ed5e3825', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:31:05'),
('a954b71e-bb59-4bde-a3d2-1b152d35d327', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:32:33'),
('a95e8030-823c-44d4-ab7d-d379431268df', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:46:49'),
('a96693c7-d7e8-4589-a56a-12eda3cad591', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:19:38'),
('a968dbe1-8acd-41d7-96b0-94b92f490530', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:51:45'),
('a972e68c-4441-46f6-a986-51474289a881', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:43:36'),
('a976c0ba-53a8-4c03-b458-51d1ca21d4c7', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:33'),
('a9a3f59c-d492-487f-9bc5-c048cc0b82f6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:47:36'),
('a9ae6f72-d6c5-41f6-907d-e9c9a2053485', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:32:25'),
('a9c1dced-5a3b-4cdb-955d-7a15319ba6c9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:08:40'),
('a9f16a1a-ee81-49b1-872b-24ead8ab12b8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:35:20'),
('aa066dba-44e3-4b86-90c9-4a553a9d54ba', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:34:36'),
('aa18c164-e5f8-48e9-89aa-ae92bc0817c8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:38:50'),
('aa48f726-86ad-4519-87b8-d0bf36a2dfe6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:25'),
('aa5ee2a0-4256-4b49-9ef6-fcc51f60b23b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 37, 0, '2026-11-27 13:16:56'),
('aa5ffa6c-cb5b-4a73-8b00-0fe8856be1c5', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:48:50'),
('aa686c5c-0aab-4088-80e9-d5d8efc8c455', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:04'),
('aa797aa9-cad1-45bf-8435-f1ed7b1fa226', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:51:29'),
('aaa8282f-a4ef-4fc5-ac55-85a06f5a5f46', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:36:37'),
('aabda5b1-24e9-441a-a4fa-e652e5bee192', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:38'),
('aad4410f-5c2f-4f84-9fdf-f9a8cfbbda9e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:13:36'),
('aaeb3f1a-9620-40f6-834a-7afed75bf19f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:54:36'),
('aaecdc93-a7b8-46eb-88a4-47355f0914e0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:08:20'),
('aaf5afb3-7889-4679-ad9e-1b1bc4de9883', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:44:36'),
('ab24c4dd-4ca1-46b8-bc06-7e7222b746c7', '6df9b34e-4fad-484f-8a5b-ed7593bc0976', 0, 1, '2026-11-18 12:01:25'),
('ab257b31-2d27-43c0-9c83-40db690bdd65', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:24:33'),
('ab41a490-7555-48ea-a14a-ca0de3372ac4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:45:20'),
('ab441679-debc-438c-94e1-56d436c54ae1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:39:12'),
('ab578d54-e6c8-4515-9b4f-9b6c220111cd', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-18 11:53:48'),
('ab5958ff-d6dd-4cec-9a59-9338f8fe7aba', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:50:18'),
('ab65299f-2d0d-4869-9629-dba98d39e0f5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:49:00'),
('ab6958ad-7d8e-4b47-821b-3658e7c25bce', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:28:05'),
('ab699f19-d9dd-41ce-9231-a89abb2d9e67', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:08:37'),
('ab82dcab-c99c-4fcf-9cdc-67c51512f2b4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:32:12'),
('ab901c74-24cc-4684-a10c-d603ea40335e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:17:00'),
('aba01f80-482b-48ab-b65f-fbfcc9006f0f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:30:00'),
('abdb847d-10e2-4a18-b752-db982a355f7b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:32:46'),
('abe7f023-a6ee-4548-b20f-63f0cb7eb2bb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:53:37'),
('abed5931-a514-4f85-b19e-d31baea11d40', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:15'),
('abf0cf13-931f-4438-b871-fdbdc2ce512f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:24:17'),
('ac0060f2-dcdb-46ff-b596-49e8561fcd3d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:49:29'),
('ac00fb61-d041-4b04-918f-252d3f19707d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:45:20'),
('ac0febb3-1d72-4f14-b011-2581809d8699', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:32:17'),
('ac1229f2-6c02-4266-b2f7-24b1cb8c2146', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:02:40'),
('ac3a9952-df3b-4c3a-8afd-ff56d2e23585', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:58:17'),
('ac428178-8fe0-4c11-99f0-3b287347f7b4', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:43:37'),
('ac496325-eae9-43fe-bb98-6b1f90b76528', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:02:40'),
('ac782eb8-e56f-4bc5-a17c-a52c4b72c235', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:47:39'),
('ac9abd88-6c1d-4e8e-aa3d-68028e682bce', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:31:03'),
('aca33b01-2f4d-47e5-b768-59db95743fdd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:21:05'),
('acc36982-e413-469b-9789-af44f88683e2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:35:06'),
('acc7055f-8396-4637-99f0-e34cd1fb4a3e', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:39'),
('acc991ba-b5bd-4bc6-9bf9-de3ffa94cafd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:51:57'),
('accaffee-7ee9-43f4-8692-3437ea606b9d', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:41'),
('acdad0e2-e838-41fd-9e56-dd56607c2328', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:21:37'),
('ace787c6-9fd1-4b7f-adfe-63787b975df9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:35:40'),
('aceccb78-e5a6-481b-83dc-64d2b1acc0ff', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:58:37'),
('acf59bda-07b6-497d-8c95-00b2c926bcd7', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:23'),
('acf7d3cc-d4d9-43a9-9721-fd7d6b8074f2', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-11-04 11:03:08'),
('ad1f5ab3-7946-44e2-8fee-a147a553aac5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:41:37'),
('ad274a86-163e-428e-a7a5-ddbe26c349ae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:31:53'),
('ad48cb2d-f48e-4fbc-8ac4-8dd0340ad9fe', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:37:28'),
('ad4cd982-3486-451f-800b-4436203bfeea', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:17:17'),
('ad4e12e4-af4a-4305-ad25-766a05f9f64e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:52:40'),
('ad5cbef9-7d96-4f58-9b28-a513be5a431c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:05:00'),
('ad77f63a-7d1e-40f9-af21-f480707741ae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:49:40'),
('add0d7c4-edef-4983-b25c-b1d100e17627', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:11:00'),
('add26737-bb97-45b7-af6f-e8c69b510f31', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:01:36'),
('adfdfa5a-2b62-4e3a-a4e1-a6cdb47ad21d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:59:37'),
('ae04dc02-2d8c-438c-b2cb-36083b47a0e2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:01:00'),
('ae14b4fb-19c1-42c1-af0d-e53ca6c3ac31', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:37'),
('ae1cf191-852d-48e8-b53e-226868fc0590', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:32:35'),
('ae2270bc-cf61-4fc0-8023-a044471cd12c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:12:36'),
('ae41eef0-502b-42fe-b50e-9675674b623c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:22:37'),
('ae575946-adc1-48e1-8000-1c0c727c3551', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:26'),
('ae6fc7f2-4ee3-4342-b13a-49ea92e4dc88', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:48:14'),
('ae8d56d9-7ffc-4444-bd51-c341936adcf5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:33:37'),
('ae8ecdb0-d7c6-48d2-9696-1aedc45e1f50', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:33:40'),
('aec1951b-c0fb-48bb-b57a-bad636351a30', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:19:37'),
('aec77f5b-cc92-409b-b532-71293130b451', 'b892980b-1cca-4c49-8620-6c2823a5f812', 180, 0, '2026-11-18 18:56:35'),
('aeefd187-ebf5-4c18-80b4-1dbff7ee6f97', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:54:37'),
('af03942d-0cd9-4431-9149-1394cd0a7b11', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:59:57'),
('af178a17-901e-4066-bafa-d03d200cf9a9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:56:36'),
('af3ce6f7-52c4-4c15-abdd-0e85d43ab766', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:11:17'),
('af76f475-2fa2-4211-b26f-1c289c011a00', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:05:39'),
('afa210ff-56fc-415b-bd24-b05f22a56107', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:07'),
('afd0e4b3-cea7-4b16-aebb-0451bf3cb96f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:20:51'),
('afd58a7b-114e-4cd7-8fb9-f48feb35c6ad', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:31:00'),
('aff80601-6182-4c1b-8fb0-16904c0caf19', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:05:45'),
('b02716db-a215-401f-bb1a-7c04597785e9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:39:32'),
('b02f5f0b-ea6d-4ccb-8144-ab612bc824cd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:59:29'),
('b04080d3-ae66-4277-8274-846bbe96130e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:50:49'),
('b07b755f-4007-4fc5-8050-75703bd592bf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:48:37'),
('b0907336-67ea-4fe7-a80e-9dffd6962405', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:40:24'),
('b09eb5bb-6399-4508-87de-e063d4b52625', 'b892980b-1cca-4c49-8620-6c2823a5f812', 40, 0, '2026-11-27 13:15:24'),
('b0a9a7c1-37b1-4bd3-a573-d6d20ec66e5f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:55:20'),
('b0cea4f5-ea43-4cf4-8e01-1586bf193f22', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:35:01'),
('b0e05617-efc7-4ac5-bbcd-40ab72f1ace9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:07:37'),
('b0e9964e-6aa4-42bd-bd1d-0cee5bd00cd6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:57:13'),
('b0f4252c-f8ba-46dd-a9e3-79b2e9f4727e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:25:20'),
('b0f8c502-ed5a-4160-ab07-3ad5e14c1d75', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:24:55'),
('b10b5b3b-3115-4251-8658-17a6ef64593b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:25:57'),
('b11c8098-0fd5-4cd2-9eaf-bad18689c7cd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:36:30'),
('b1361b48-5ced-40a3-993d-5f0b7973c59d', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:39'),
('b13babe7-953c-4425-a304-a6b38aad2d2f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:05:57'),
('b153785a-5ff6-4cb0-8497-6d311e648687', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:35:00'),
('b16cbfbe-a25d-463c-9c56-d53939306795', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:51:44'),
('b170805f-acc6-4639-9ac9-23de3945aa75', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:47:20'),
('b174db3e-37f8-42b6-b3fb-09bf62ee2ccf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:33:00'),
('b17da47b-e086-495c-93d8-27bcbffabca4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:35:20'),
('b183e9bf-293f-467a-8d91-d119a5546c8a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:50:20'),
('b1b5fab0-35e0-4c86-b9d5-8a8a1bc903f8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:57:00'),
('b1bc57d3-9bc1-4653-8d8c-fef77ad9c10c', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:16:45'),
('b1c16323-f689-466f-adf8-643b0e1eb984', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:01:34'),
('b2019547-f7ea-4176-8666-ec9baba3630b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:40:45'),
('b2192f30-ec10-4680-8d58-d59c8894465d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:48:25'),
('b240bd13-4368-4e6a-b4ae-533b384d2131', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:09:32'),
('b25ef4da-92d4-4a89-ad14-dbe44da9b29f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:03:37'),
('b264b6e8-439c-4390-86b3-c79b1a81d1f4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:28:37'),
('b26f1590-4e7f-4aee-9e87-60a0d3f415eb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:40:47'),
('b27624b3-f796-43aa-b323-b94903558c39', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:45'),
('b27f891e-4e9b-4339-821a-d3739f22c641', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:14:25'),
('b284a9f8-3041-4341-9c3e-7edb49e0e43e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:52:09'),
('b2a8a272-c56d-4f36-9346-105c391278a4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:37:32'),
('b2a9d0d2-8ee7-43b5-ad40-705d697520c8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:27:37'),
('b2afc8e9-8d80-4212-9239-888e9b553b0b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:28:09'),
('b2b4a4f6-e3b7-4b20-99e8-ad4b1342625a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:29:40'),
('b2eb6c7c-8458-408c-975e-90eb22e4aa11', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:44:00'),
('b2eecae7-cc19-4656-b154-123ca21968ca', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:38:37'),
('b2f10829-4ed8-4d31-ba74-2ca6e118ae8e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:52:07'),
('b2f12daa-4188-4507-971a-ecfc0a37cbf5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:51:55'),
('b2f4f310-9eff-4a8d-ae5a-d916de84be85', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:17'),
('b2f9afe6-e29e-438a-9442-22c93721340c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:56:15'),
('b2fb9a0f-33bb-45c1-81da-f02f039a7c9b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:47:36'),
('b32b06a4-61b5-4459-af1f-8895bb50716c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:31:20'),
('b33f496c-159c-4852-aaff-597b232c9909', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:26:40'),
('b34df5e8-66cb-42e2-9c35-97bba4588bd1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:58:00'),
('b3788478-fd54-4c20-922a-002d6516e9de', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:09:43'),
('b3865063-1f9f-466b-9838-86e5c1a7c378', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:31:55'),
('b39bda78-fff5-4998-8a04-346244866309', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:06:37'),
('b39c99f5-6eac-40db-b0ee-eca0eeab4dcb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:48:20'),
('b3de1b6a-fbdb-438d-9a7c-a692350b68ab', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:17:40'),
('b4007114-1230-4d0e-bca6-9bc316cb6285', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:20:52'),
('b4013601-ff4c-4a29-9eab-6728f96698c7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:34:40'),
('b4196841-6d6a-49a7-8d51-24f1e927be56', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:25:45'),
('b460c743-4f78-4d99-ab56-2acf6d69e090', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:29:36'),
('b4a55d60-e9a4-402e-8325-d85d3661db5b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:29:35'),
('b4bbd35b-18f6-4724-9e79-c79b0f6074d4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:01:54'),
('b4d88d53-77b7-41f4-9e08-2824980b97a3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:58:20'),
('b506be6b-78ac-41af-a875-f31e1f6dfb27', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:32:00'),
('b50c75af-744d-4069-95d9-1a3caec89435', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:35:36'),
('b520afde-4895-41eb-9848-9498ad71a4b6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:44:00'),
('b53a4bfe-3587-4bbd-849a-4511532b7e99', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:15:37'),
('b53f0105-fa4a-48f9-bdd8-f7c5ebf48eb7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:45:35'),
('b586044a-e43f-4e10-987b-9fb43082ddb9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:21:33'),
('b58bad49-9fe9-4d0f-a65a-05f80efe36a6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:33:20'),
('b596c985-ecac-4127-8785-090f603b80b2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:29:20'),
('b597c1b6-2ebd-450a-a332-92f579ce3c96', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:06:00'),
('b5a3fbc4-e33c-4d23-ba18-2a93ba463c21', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:36:20'),
('b5ad407a-6f0c-41ac-a416-a855924d9417', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:37:57'),
('b5adcd72-cfb8-48b3-8014-f4ff24111ea7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:39:44'),
('b5c26168-5e82-442f-b32a-3ee044be6fd3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:57:20'),
('b5d69786-f6f8-4af0-b3a8-d48f98eb7e10', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 18:22:09'),
('b5f2751e-913b-4783-96c0-8efc523283a8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:48'),
('b6091c4c-4992-4aac-aa68-9e3136be6326', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:38:09'),
('b6340acc-c0f0-416a-821d-162764fdc72d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:14:32'),
('b639b0d7-ec13-4dc9-9cf1-4a6022b9583e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:21:39'),
('b658765e-ee70-4c91-ac98-d92b93fbb805', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:35:00'),
('b665b3a3-abe2-4e5b-a9dc-647c359c9c08', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-27 12:08:07'),
('b6bfa8a1-449d-43d9-8e42-be386e7ee6c7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:54:13'),
('b6d7f6a0-57c8-4812-9cd6-def907b9049f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:58'),
('b6e93ef4-f60c-4525-95b5-403844df56ca', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:59:37'),
('b6efde49-d10d-4d4b-8e3d-5f9766e6e6e2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:48:20'),
('b6f1b266-a4f0-465a-b920-371877a1fd70', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:17:37'),
('b6f9db4e-a62f-4868-b6aa-77eda162f402', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:20:46'),
('b6fe25f5-8bce-4fbd-9bea-cfcf899fd294', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:00:18'),
('b703de63-cc56-457f-b747-baef67900068', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:16:36'),
('b7079279-55ef-4715-aed1-dbc97c928942', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:45:40'),
('b716d18c-46b6-4f16-8bb1-626e4adf8ad1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:37:20'),
('b757ff4f-dbea-4184-b08f-b98b345b0590', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:26:37'),
('b7679737-87d3-4ce2-a767-67b0ea21ba68', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:57:36'),
('b7698403-2d17-4a28-a7e0-4185b6311383', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:47:20'),
('b777cd9e-00ae-4fb9-a416-c5c8585962b0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:39:41'),
('b78bef2c-3569-4296-9609-6853fb9abd49', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:43:00'),
('b793efdb-e83c-4ab4-b6b2-ec1661f4c463', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:10:00'),
('b7b4d3e5-56e4-400c-ba16-da295e064c45', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:48:49'),
('b7baae4b-ecd6-4c8c-9cc9-94e45a677c3b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:03'),
('b7c1e377-1e9f-454f-b20b-5efe7a3212fd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:28:55'),
('b7d1e31b-b305-4e54-bc15-3a9e79efdf24', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:59:09'),
('b7dc1ace-7a4a-407d-8322-b03a2f5a5a20', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:22:36'),
('b7e49715-f2ac-4b35-9075-219fa5bb8b69', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:07'),
('b7f762bb-29e7-4a51-92f1-3009b7f7f860', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:31:37'),
('b8396c16-4858-4785-9637-e88f77ae1025', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:42:17'),
('b83e836e-49ac-4b38-b831-6328b6df91a5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:15:57'),
('b8479b82-4c26-4b48-af0e-65b5ff2fa92f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:30:50'),
('b872314c-5f40-41fe-aed3-80d9b8b01e8e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:20:35'),
('b8795716-8aec-433f-a805-15a0c03f1cc9', 'c590d325-670f-4e86-a10e-3d68adf53084', 120, 1, '2026-10-23 13:44:42'),
('b8808f57-a2bb-48d9-8008-b7a6857eba4b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:03:52'),
('b8b29359-020c-4c56-becb-b6bf9c2ec841', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:45:13'),
('b8c9e851-66b6-4334-a2e4-f79a131b940a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:47:57'),
('b8d2aabd-96cd-4a09-ae21-1c0805a41325', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:59:40'),
('b91f9b12-8b97-433c-9722-df23e1fcfd88', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:51:24'),
('b93a6893-93fa-49be-b091-8943b46a7b08', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:29:52'),
('b98c14f7-4c49-4833-a682-b336d897f901', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:31:35'),
('b98e6e07-7c87-4335-9297-9d4e168912e6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:23:00'),
('b9b4dd93-4c0b-4a04-b8d1-e060295cdd06', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:35:27'),
('b9c21809-cd8c-4d08-bcdd-267ac6e0284b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:04:17'),
('b9d5ef99-2ebf-4063-a794-7ac6b1d6155d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:30:40'),
('b9d9fded-6c67-49a7-aba5-1a1d2bcf8224', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:34:49'),
('b9dffb46-685f-446e-905b-93c850d6752f', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 25, 0, '2026-11-27 13:14:25'),
('b9e8c54a-4e32-47b5-aaad-337a80f5c569', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:31:50'),
('ba0e1dc6-8f83-42e9-8152-02bdae7d6a5a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:29:11'),
('ba0f26b7-18cb-4ba1-8fc6-7ef49d904fa8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:11:36'),
('bab4a70c-5c51-4099-ad84-6da72f17b8cd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:13:25'),
('bad4fbd4-ba6c-4584-a9c2-6b262fff1894', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:48:37'),
('bae17e8f-ffe1-485c-8bff-e388e6496d24', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:23:40'),
('bae47834-f910-4eea-a52a-c032962fa08d', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:39:13'),
('bb0e13f2-b619-4312-a5f7-c95d5d456d1b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:07:17'),
('bb12c1a5-4cf5-486d-9ed5-ace7494369c8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:36:57'),
('bb425f07-9099-4055-a39a-893582a3f467', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:30:32'),
('bb525cdc-106e-489f-925c-a890c716f997', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:37:40'),
('bb63018e-4cbd-4359-a7e1-382bfaba7a34', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:40:20'),
('bb64615a-92ef-4dd3-ac39-2f062e7f5349', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:22:36'),
('bb64e098-ed68-4549-beb8-2b9c2035ff49', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:08:43'),
('bb74372a-d02a-4841-8937-04a39fca6e6e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:49:20'),
('bb908825-a1c5-47b6-8f99-44fb147ccb7e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:09:01'),
('bb91910d-c538-409d-885b-1172eae854c8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:24:20'),
('bbab80b6-194c-474f-96bf-d0071766c65a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:08:20'),
('bbbcbbf9-833c-4482-93c8-dd1d4052b188', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:09:20'),
('bbf1ac4f-6044-4c99-b6c4-a10fb8e8791d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:45:36'),
('bc24c5e5-2396-4930-a04a-2e323fed77ca', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:10'),
('bc359111-bfe3-435f-a810-1679d634f919', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:33:00'),
('bc448ed5-a273-43fd-9b0b-b33e9cf752c9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:01:21'),
('bc45f5a8-bd9e-4e56-892b-4933df419bb5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:43:21'),
('bc78b0bc-b526-4d42-b38f-b29b1feab34d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:32:37'),
('bc937a88-a14b-4477-916b-f76fc682386d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:50:55'),
('bca046bf-29da-4aa8-a7bb-5f57666ee6fa', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:16:05'),
('bcce4852-81ab-404a-8015-95ec8f82c85a', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 88, 0, '2026-11-18 11:54:56'),
('bcd1f17c-113e-409f-842d-953566385863', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 16:27:46'),
('bcd5991f-eca6-4f87-b9d1-ae1fd62cf9e9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:14:43'),
('bce6efa5-5b6a-4be0-a5fa-2073442a03ed', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:01:29'),
('bcf31c70-fae4-4d09-8712-9df8276a814d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:35:50'),
('bcf9078c-9fbe-4c66-9c4f-503874c5fb75', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:09:40'),
('bd04ecbc-04b3-4161-833a-3fd58713885c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:26:57'),
('bd11808c-2665-41d3-a128-1765b9e87e90', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:22:40'),
('bd22e6ee-7f4b-4f01-9925-705074b38e10', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:51:49'),
('bd24e674-dedc-4cf0-afc7-f37604aa290a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:34:45'),
('bd4da6cc-fceb-4691-aa2b-5038fb4de96d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:06:37'),
('bd50b711-e5ea-4fdc-8a2e-a5376e2a44f1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:23:20'),
('bd54c434-a632-4369-8bd8-ef85f1fe063e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:51:45'),
('bd6b0e6a-9e3b-4995-bd13-7d1be74d8f7a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:40:01'),
('bd799672-fa47-409f-9eba-312e2f533e7a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:16:37'),
('bd803ad8-d4f8-425c-aa40-53b1fcf45496', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:25:37'),
('bdbad678-f745-43d2-9437-bf032011d931', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:08:15'),
('bdce4422-8367-4ce7-8db0-084088696027', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:11:40'),
('bdfabcb6-18c8-407f-bfc6-ba66b96e3146', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:05:37'),
('be23ece1-2bce-4984-b95e-f29445e78281', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:28:00'),
('be3a4f62-1e55-4bc2-ab03-9324c7a6b8a8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:41:13'),
('be3e1284-a237-4649-9a22-226aba131d21', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:23:25'),
('be3fd8f3-66be-45f3-ae09-ad7859bdf9b6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:29:25'),
('be4e5119-fd83-4a51-8656-8d4c2b539ddb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 180, 0, '2026-11-25 16:44:29'),
('be70bf2d-fd80-4247-a2ae-dad832c07bd3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:41:17'),
('be8c25de-f11f-4057-8556-18565ba149a0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:55:36'),
('bec33ee1-5d1f-4758-818f-1e81d028c52c', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:02:37'),
('becfbc81-3ebb-4b30-867f-ca71626d8eaf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:48:40'),
('bf4c99b0-fb8c-42a5-ab59-a55e9eaada24', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:58:07'),
('bf6a137b-4458-4ce4-a291-5aaffd72d03e', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 14:07:23'),
('bf7680f4-4bf8-42b4-97c8-3eb39e3d07e2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:15:48'),
('bf937174-619f-4758-9fe2-84bd0bafd589', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:22:40'),
('bf9cfd22-e784-4182-9199-bb9cc430440d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:37:00'),
('bfaed0f0-cd4b-4bd9-9c40-a809a0bc5e25', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:05:21'),
('bfc05cae-51b7-4a81-82c6-0437e4963a4c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:38:20'),
('bfc4b6b7-9450-4ecd-af50-3f7330cce26b', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:24:37'),
('bfd15829-52fe-4b0c-9a60-5d1cc2f32cc2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:24:36'),
('c00dbdac-fa96-4bf0-ae76-9676d66e2d61', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:34:35'),
('c01837d5-9c26-460b-a67b-8b96e00fb18b', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:29'),
('c024087f-a89c-47f8-99ee-995903205a1a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:49:40'),
('c04d5111-5362-4596-bc42-2e165b3b6113', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:07:16'),
('c0526f60-ee89-4927-9781-ccb52b51a7bc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:23:20'),
('c05d8821-65af-446b-a9aa-e85e8a352305', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:16:15'),
('c060dc8d-8023-4580-8331-d57e7942c10a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:17:20'),
('c07f864d-53cb-42d1-9783-045c8aa2e27d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:16:20'),
('c0a57cc6-e3e0-411a-acad-c89c21128335', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:34:21'),
('c0afc229-2984-466e-ba89-bf9b7d9c3872', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:07:57'),
('c0b38382-ea97-4a0e-b280-fa3d7f905489', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:01:57'),
('c0e3021a-4977-4de2-8ec2-2269a8d4a6fa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:46:17'),
('c0f93be0-62ca-47a8-93b2-f2d1c2fd8f4b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:38:57'),
('c0fecd52-4cff-451d-8602-9dca5ed46183', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:29:37'),
('c0ff1a53-541b-4b43-bb5f-0c774c543291', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:37:36'),
('c139ab80-9640-4f16-bea6-a3f7c3fafe22', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:12:36'),
('c13cf53a-f1b0-4b84-831b-376b1c301de2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:49:36'),
('c1461e45-2a78-4438-9a11-5dfe9e939698', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:54:37'),
('c17cbbf7-b9ee-418e-a8ba-1d98bd946f4d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:56:20'),
('c183386f-7cef-4c2b-b7ee-b436b53c877c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:34:40'),
('c191cd82-5fdc-4277-a6ae-1ee1eb8a0437', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:28:20'),
('c1aa4d40-6f90-4cd4-a44f-37291a8b11b0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:53:40'),
('c1d8d360-bb1a-4499-936d-87f6fd94591a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:43:40'),
('c206a330-1194-4f9f-aaad-e46f251849b7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:40:33'),
('c220f4d6-3666-4cdc-8550-650ade47a991', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 2, 0, '2026-11-27 13:08:26'),
('c22c5d28-ea4d-4292-a58a-5f89c674a6cd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:53:36'),
('c25a038f-7a44-487b-9af3-91760737d7c4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:58:57'),
('c26855a4-c730-400b-b900-d76247775dd5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:02:11'),
('c279f039-aae3-4b6d-a6aa-efec3650d88c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:56:18'),
('c291f48e-5cd4-46f7-aac7-12ca69cad1a7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:42:40'),
('c2aabddd-bc3f-4215-b1bd-244d30d2d489', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:09:40'),
('c2ad411c-a11b-434c-93aa-552a837deba9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:55:36'),
('c2c8b7bd-f100-40cf-9e50-dd160ae7c711', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:49:36'),
('c2f36e3a-1107-4336-add7-201a5113bfe8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 18:49:24'),
('c35d46cc-9f43-45b0-8ab8-1554ef8f8efb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:07:00'),
('c36d105e-c2fc-4b0e-a12f-c867f952b2df', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:38:20'),
('c36f70cd-303a-4d43-a24e-0ba1d9ddf476', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:54:36'),
('c380462c-80cb-4ceb-a090-2be0a749c4d5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:16:40'),
('c3a0391c-e4b4-425d-bb38-0e2211c21c84', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:49:20'),
('c3b7f90f-64b3-4588-90dc-ce2c6c22ff10', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:20:36'),
('c3cc3e1b-39e8-4e3e-9e0a-d8feac22768d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 10:45:22'),
('c3d576d9-048f-4af0-9f00-f17597ef606a', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:10:11'),
('c3f234ec-20b2-4c6a-9b4f-1d9183230125', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:35:25'),
('c40009a3-711c-46b2-af21-3d1e0f24f9c7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:49:00'),
('c4120cb5-3e8a-4808-907c-7b84a5e220ed', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:34:38'),
('c4142ca6-ef35-49f2-afd8-d4cada1a4b17', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:53'),
('c416cba0-6b05-40b2-8f2f-703216e6d7d4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:31:15'),
('c41e53e2-e67f-496b-9150-cd0c3ad6973c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:07'),
('c43947d2-1939-476f-bba5-43309e89f400', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:54:20'),
('c4457e5c-92d4-4591-bf7c-e643a2df22be', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:17:00'),
('c47b9001-687d-4295-b6ee-ed39d6c0272c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:25:35'),
('c482fed0-d291-4017-a513-b0a6c70b4a69', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:07:00'),
('c4c09572-f127-46ca-acdc-1428cca5ea62', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:12:40'),
('c4ca5fb8-9cf2-451e-be03-e100efbc2397', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:06:57'),
('c4e06bd4-39ed-47f6-8113-533c020e8999', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:13:17'),
('c4eaa098-1ae9-4b71-a2f6-a2b8921d7572', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:01:36'),
('c50bb903-d844-422c-906e-bee058f88950', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:32:45'),
('c513ac11-4815-4e62-8305-f7059c5bf3a1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:39:06'),
('c530e900-6317-464c-854a-72484250a315', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:34:40'),
('c565fdeb-425a-44fa-ac29-2adcad498db7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:50:00'),
('c56bbe03-e39a-49d7-82d2-27d74746ccda', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:37:00'),
('c582a251-cbec-448d-b9e5-1aff4e9ff02e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:51:37'),
('c5953f7a-237e-4c4e-8985-0355e7e9b9fa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:00:40'),
('c5959aa1-f743-42a8-a949-fa02be1b23f4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:34:29'),
('c59d22a9-3abe-4f95-8b4a-e1c43d2d413d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:18:05'),
('c5a7f058-b5a4-443a-9b81-b608a9b8b677', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:54:45'),
('c5cf6b2a-cf18-43ab-9d21-182e0b2b9111', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:55:37'),
('c5dad2de-cf7b-432f-a417-8c249c86340a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:16:01'),
('c60e8e13-eac2-4c78-a55d-ea04a9b51be6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:41:40'),
('c615f702-0312-4359-994d-146551db006d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:15:40'),
('c62e3c38-fc73-4298-bd8d-4e3c72210b1b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:28:37'),
('c63ea56e-7d63-4a6f-8c43-7b9b0aa2a46c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:26:00'),
('c683bc44-3b9c-438b-a171-c1deb7851ebd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:30:35'),
('c69a0b76-89b9-47c2-a419-54b593f00605', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:45:36'),
('c6a24794-1681-4229-8d39-d471c6c8d3cc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:20:55'),
('c6a677b6-b061-4615-8988-5d9b9fd2519b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:01:37'),
('c6cb5c58-89c6-4b53-a596-9f3837e909ab', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:55:51'),
('c6d46265-0852-42d4-9ec5-35aa46217cfb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:43:50'),
('c78a0e10-bb33-4a62-9882-1ec5ecf28905', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:58:36'),
('c78d3f39-b503-4e21-9f28-3c1752791bdf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:38:00'),
('c794f353-891b-4a5f-89b2-941553bca251', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:42:40'),
('c7d65624-7aac-47f6-8bd7-aa099ce47182', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:34:17'),
('c7ed8968-f5f3-4be7-8b87-305c20d66662', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:44:50'),
('c7f448f2-3ab6-4583-89ce-a3525a60ca0e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:46:30'),
('c80727ad-d354-4175-aaec-2f8a508ea5e4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:44:40'),
('c8411cde-7b44-4aec-8f76-4c39c767369c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:44:29'),
('c841231b-1d24-4e85-994e-fe98084ca951', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:20:20'),
('c85ed927-dd25-47d7-8da6-071c7a0adcff', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:56:00'),
('c87318be-6440-412a-9cf6-aa1352a8d08e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:40:40'),
('c88004c2-fe81-4f42-9183-eb8698b13125', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:56:31'),
('c8858e66-0947-46eb-acf9-c55a079621bd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:51:33'),
('c8ae2425-1244-4b9d-8380-82a4d62a0cdf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:52:37'),
('c8b23516-af5a-4d2f-b283-ebc282bc63c1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:07:40'),
('c8c1a0a2-f1ce-4f92-ad3c-81c1dca1b7ce', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:25:36'),
('c8e8c854-82d3-460e-8576-234f468f0601', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:17:05'),
('c903f63e-4d81-4a98-a132-d776e66a49fc', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:00:37'),
('c90e8bdc-4c7f-428d-8e74-7513cc7cf235', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:01:04'),
('c91331ff-a193-4aa3-8aa8-dd7049f6555b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:02:06'),
('c91d84e1-e0ee-4843-bb3f-e32b13986f60', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:29:40'),
('c92be121-d83c-43df-ada2-bdb9f9577cd0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:01:00'),
('c9484532-ffb0-410b-b6ec-eb2a8077c532', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:21:11'),
('c95623c4-4dac-4b19-a9c6-4e429d2ebc2b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:31:36'),
('c9744b1e-ae50-46c4-8551-46e36e898f19', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:37:12'),
('c9b4d374-5878-44be-a008-279aa368e51e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:30:25'),
('c9bdf5ab-a384-440d-931b-7f2d5540afc9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:22:35'),
('c9c2c575-a40d-43d2-9d42-f6918a41a2ef', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:45:36'),
('c9d2193c-7d0a-4155-a617-e7eda2107605', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:19:00'),
('ca18b13b-f57b-4963-8516-ac4f7b05217a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:33:29'),
('ca23ffc4-1bea-4c5b-bda9-1738931d9368', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:44'),
('ca5787e5-254c-4b9b-96fe-f7292c5090af', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:37:36'),
('ca5a04d7-3b38-4f4b-bf09-dbf72d1e9a70', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:11:40'),
('ca6998d1-f1e6-4cc2-bc4c-10115ef8b28a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:22:20'),
('ca6e9d08-9481-4c0e-8582-3b916707132e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:39:13'),
('ca8923fb-31dc-4473-8a41-12cbdf75b780', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:18'),
('cac38f8a-6b39-410d-9edd-8fabae5269bd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:34:18'),
('cac47d87-7b5e-48fc-a040-534c42fc0d23', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:21:40'),
('cad43538-ccb9-4543-a133-a3e9bd0bef60', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:23:37'),
('caf447a4-67f9-48d3-a849-25d8cdaa0101', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:59:37'),
('cb12f99d-7ff7-40f5-b24f-f5a69790aa13', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:53'),
('cb13cfe1-081b-4c86-bb91-9104a83e74b6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:44:40');
INSERT INTO `progresso_leitura` (`id`, `biblioteca_id`, `tempo_leitura_segundos`, `paginas_lidas_sessao`, `registrado_em`) VALUES
('cb2e9e6c-cc92-4eaa-9b1c-045fcb606d98', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:13:37'),
('cb437a3d-f59b-4d97-9808-baa23c4597d6', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:40:22'),
('cb5d8878-d74d-487f-a46a-43c6b4554260', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:53:17'),
('cb7158c8-1842-4d5d-9ae7-36f30536f005', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:21:09'),
('cb939521-e719-43cc-976f-ea87593407d4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:27:05'),
('cb94d741-64d8-4535-9015-bdf65cef2ad5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:38:21'),
('cb964cca-7aaf-4480-9a98-f4bb42a91ecf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:10:12'),
('cbac9c07-731a-44f8-b55c-d9acd19120c2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:30:40'),
('cbaf27ff-955d-42f6-8d6a-41e753c63ca7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:53:21'),
('cbb89d3e-3d4c-4e6e-90ed-fb0739cd587c', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:44:25'),
('cbd1b118-3c92-4d58-9295-840a50d80e45', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 10:38:02'),
('cbd79af4-4914-4711-9bae-39f2dc47db8b', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:29'),
('cbeb0641-e195-460f-8c4b-d4ab636f2b32', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:48:15'),
('cbfd6844-213d-4981-af1d-01d545af2419', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:51:40'),
('cc2b1472-d21c-4309-bb60-2044a3291ff0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:18:40'),
('cc5767ed-8893-41e2-91cb-f50f7525cf69', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:43:40'),
('cc62014d-ec44-4cf7-9613-bc14680e22c9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:06:45'),
('cc74b1b0-61f4-4467-b221-70aac2591d57', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:10:07'),
('cc990752-314a-46e1-b720-630bc0e642db', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:36:40'),
('ccb17beb-e507-40d3-8f34-87e136c882f5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:49:29'),
('cce80902-c10e-450a-a64d-c073f633b5ca', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:16:40'),
('cd2870a8-346c-4d0d-bea3-f82177509a57', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:41:20'),
('cd2acba1-eada-40cb-963e-793afa2606ce', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:49:35'),
('cd533885-6d7d-4d39-8b93-5056e10febb3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:10:32'),
('cd65253b-1a62-4ede-9fc1-252f01813758', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:29:49'),
('cd8ac425-e0f7-4c8b-8267-628ce166a4cb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:59:00'),
('cd90f4f7-abd6-408d-9372-69c983f0bc21', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:38'),
('cd9e1786-9375-4b5b-8dd0-220282197a3c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:39:37'),
('cdb42a4c-8511-4e22-ba66-c2b662e46a6c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:15:57'),
('cdc0e248-1093-46be-8c57-7aaa6d3b3437', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:22:00'),
('cdd9138b-46ce-46d5-a408-b94e30df75ac', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:28:52'),
('cdf0d3fa-a4a4-4c79-8f5b-c4355938af1f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:57:37'),
('ce05f7c6-718d-4ac7-a2b9-4557a13f4289', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:50:33'),
('ce254835-29ad-43cf-9771-f6073a92a9e7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:46:37'),
('ce4112ff-12f2-4003-8b5d-2c3367c313f9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:13:40'),
('ce460017-3298-4fb0-a45f-2d96049dd34c', '1caeede2-86bc-48e8-8f94-2b2058a5251b', 0, 1, '2026-12-04 17:23:32'),
('ce50ea64-7786-498d-9c06-96c31a2376c3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:22:15'),
('ce5b577e-ab40-4fef-9348-63e2d974689c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:41:05'),
('ce74b36b-854f-4102-a8d0-3e9479450e30', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:20:36'),
('ce947310-7a3b-475b-ae49-7a4e9230d6d5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:50:13'),
('cea415ab-69a8-4fd7-951f-d53400514f4e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:51:37'),
('ceb7ef20-0012-435a-a4fb-53d7f7668c04', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:08:05'),
('ced09318-d08c-43a6-9e77-bfb83547e456', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:12:40'),
('cee37ece-c65b-4ff8-b9a2-837cedf936d8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:59:57'),
('cee3bce4-b9a2-4703-bb1f-8e4276006e4a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:56:06'),
('cefa0d6d-d72f-450c-8448-163cf948815a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:10:00'),
('cf01dcca-392d-4a79-96b8-a3ff976ef5b6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:38:40'),
('cf0b6c8e-4ce1-47c3-a85b-04387108c297', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:30:57'),
('cf1ecae5-8551-4bd2-b0ce-5a53f84ee44f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:58:00'),
('cf222e16-d997-461e-95d8-fefb66d1fd4d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:53:27'),
('cf37820a-b8f2-48de-b0c8-07744e3c04a9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:59:33'),
('cfb710c8-6857-4392-9021-88f5e0fad714', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 14:01:20'),
('cfcbe4f3-00ba-4142-a940-bf6b86bff416', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:52:06'),
('cfdbe350-deea-4a51-b2a5-318b3c5f5637', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:47:00'),
('d01eee67-e28b-45ef-b694-d08f71e45770', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:08'),
('d02ec020-6f0e-4955-8396-727b4995fca3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:46:40'),
('d07b7e42-b094-4b15-ac89-97e8e020b24d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:32:53'),
('d083763c-c6f9-416d-8377-899246e9585a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:52:36'),
('d0b51684-8118-4866-af18-5f6b1535a33a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:21:17'),
('d0f94395-f88c-4a8d-a963-5176ae91f205', 'b892980b-1cca-4c49-8620-6c2823a5f812', 91, 0, '2026-11-27 12:02:59'),
('d124ce2c-c5bb-4d59-8e7f-f3dbe75a2f39', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:55:00'),
('d12cc84a-1fe0-46ef-b7b3-5291c76e001b', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:12'),
('d12db609-ff1d-42f0-9a0a-0eaa40bdf2cd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:02:20'),
('d1950d52-f6a2-4593-8f74-07a0bb166e52', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:35:00'),
('d1c3e0b8-ce76-4826-bddc-808b65bb11ba', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:37:57'),
('d1cdbfca-b13a-4cb4-b95b-74f9f48affbd', '6df9b34e-4fad-484f-8a5b-ed7593bc0976', 20, 0, '2026-11-18 12:01:55'),
('d1e511b1-a6f9-41c3-af7a-39e84de88087', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:20:00'),
('d1eabafa-0409-4c6f-b9d9-20f75bb35b4d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:23:00'),
('d252d09d-b926-48a9-8ca4-4b53113adabd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:56'),
('d25caae6-ac3f-4411-bbc2-f2ab146ba0d8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:54:29'),
('d25f1eb8-978b-462a-a0f8-d0e9706e3028', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:53:40'),
('d2740a93-be6e-424a-9bdc-3d8e52a84a46', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:45:11'),
('d278e4ca-24c3-4e4e-857d-b6413e017434', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:12:26'),
('d28d5fc0-16ec-44fb-80b3-d03590041557', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:46:11'),
('d2aab4d7-6ff8-4554-9808-0b210139d51a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:48:20'),
('d2b6ee6b-e721-424e-aeb4-0c99ae55c841', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:59:37'),
('d2bece67-ef84-425f-841d-3d0f9bd09c89', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:55:36'),
('d2c16aad-4693-472f-83e5-d847043cd60e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:12:36'),
('d2c538e0-da5b-4913-8cbd-9e48583517b1', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:10:10'),
('d2c5f343-e5be-468f-ab67-1c36ab11034d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:27:40'),
('d2cb34bf-e196-404a-836c-7a4e72d23cc3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:30:35'),
('d2e5fb24-f83a-4b5c-81e1-b6c12149b03a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:17:40'),
('d2ed3c9c-fe79-4aa3-847a-75a8ea43555a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:35:11'),
('d309d54c-d145-4f3e-a911-60387fe1a6cf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:05:31'),
('d3270bc5-452a-4584-a0f8-a8a8867b0145', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:12:21'),
('d33be6bd-68f3-4090-ab6f-877f008dbb71', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:34'),
('d3468a2a-35ab-446c-8081-cfab84ce0811', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:45:38'),
('d375ad85-14b7-461a-a995-79172efea05d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 18:04:37'),
('d37c0417-c5bb-4aef-a0ec-7b944b714a43', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-27 13:11:30'),
('d383687a-e4ec-463e-98c3-0d4f0aedf5f0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:48:28'),
('d3921c37-f2d2-44f8-9cec-425763104dd3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:10:20'),
('d3c05a0e-037c-48ba-905e-1688452fafda', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:02:17'),
('d3f40393-582f-4c0d-b104-1e10809f838d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 18:47:51'),
('d42b8093-cb89-4be7-ba06-4e65816422d4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:51:00'),
('d45eb141-dee8-4e25-8357-42c1ffa5639e', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:10:36'),
('d477b5d0-49cb-416f-b1fe-41041786d70c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:42:09'),
('d47a465e-ba49-417d-b3b7-da2608b91b10', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:06:52'),
('d4ae9d2f-18b6-457a-8c19-f251f3e1862d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:58:40'),
('d4b5f8a6-f9f4-425a-ac30-3a757d24a77e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:03:40'),
('d4d7179f-65ee-4e98-bdd4-ae0d77df7f21', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:17:36'),
('d4e2d5e3-538a-481a-9c35-be021e5c0c81', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:44:37'),
('d4e91d55-fb64-444b-a1fe-fcc368d8928c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:02:57'),
('d5231654-461e-4451-a6f7-ba1e2c3c85e7', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:35:37'),
('d5292f35-daf0-4e3c-8191-79c9d6ee94a1', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:01:08'),
('d52ebaaa-885b-4908-abf7-504341c76fac', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:24:37'),
('d55235ce-b4f5-465d-9d91-794cb86e5d34', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:44'),
('d5656f76-c304-463c-adc4-b5e677133495', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:32:32'),
('d5731d35-6f38-4323-84c8-04cfc1233a1e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 18:22:39'),
('d5904e30-a1e7-40a4-92d1-0554bed91317', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:14:46'),
('d59abda1-75b1-42fb-89ec-e941df2d5157', 'b892980b-1cca-4c49-8620-6c2823a5f812', 92, 1, '2026-11-06 18:23:03'),
('d5af1e63-74ab-4442-bf89-dd05b338941b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:22:36'),
('d5b5e8bf-f826-456a-bf29-bf296748d503', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:20:40'),
('d5c461b9-4d20-422f-b984-f96a521dbd6d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:14:40'),
('d5d41b71-ae50-484f-869a-33b20ca19558', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:40:37'),
('d5e3f6b6-6dd4-43bf-ab59-8bbdbfa233ac', '1caeede2-86bc-48e8-8f94-2b2058a5251b', 3, 0, '2026-12-04 17:23:34'),
('d5e52e79-879c-4a5e-89b3-3c9f91d87afc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:12:13'),
('d5e58d2f-bf8c-4b62-a9d0-88357adb9a62', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:31:31'),
('d602c271-4360-48fb-929b-2e92ffb4aa80', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:43:40'),
('d643c919-513c-46d6-b1d1-0ee7e3ad934f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:42:00'),
('d65097c7-015a-4d13-bcb9-e2fd20775d91', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:26:05'),
('d657e307-d126-47e8-8b29-a44377f4c051', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:39:40'),
('d65e33a5-b395-4453-a206-c4eb092c6c82', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:41:50'),
('d6668402-fd24-4715-8c84-ebe6c07a205a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:47:09'),
('d66959f3-f6f1-4f71-8b38-356539d13203', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:59:03'),
('d66ca940-3b5a-4dc9-a305-a290c0e4fd49', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:31:33'),
('d6871419-59d3-4ffa-a349-e0562a6a96b3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:34:12'),
('d6cba725-54ce-498f-8c19-25a209038702', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:06'),
('d6dccfa8-9ce6-40b5-aa43-0cb93e162630', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:00'),
('d73389c5-275b-4d1c-9f5d-ff7363d25987', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:32:40'),
('d772c96e-33ab-42bc-a763-d5f0f8ec8b2e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:31:09'),
('d7848d9c-aba2-4dbb-ac68-039c3b994687', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:33:32'),
('d7ba3703-a665-4006-a235-e445f4ed496a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:50:20'),
('d7d26a5c-d033-45c3-bbd1-a5e5d5f692bc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:47:37'),
('d7e71b03-81ff-4d75-bcec-23fd82aaefaf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:22:45'),
('d7f12b65-f8e0-4a5d-9a77-c6e06770914d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:21:09'),
('d85f7715-8a82-4df1-a929-5e4ebaac922f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:00:40'),
('d8846e08-3902-443c-8235-8b5399b93b72', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:50:36'),
('d89ce5ff-b862-425a-8ab9-ea25605ebe30', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:13:52'),
('d8ad6064-733d-4513-9b44-aca9bee0360b', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:28:37'),
('d8af85bf-d92f-440d-87fc-969e83639364', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:09:37'),
('d8b978f6-3244-4cdc-94a1-cf01826c7953', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:14:00'),
('d8c35b0b-409d-44b6-8e14-fe87d9802757', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:29:53'),
('d8e8fc31-a07e-4c56-a7df-2a8e6d741aa3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:44:53'),
('d8edba4a-095e-4139-83c3-ed83659de1eb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:19:15'),
('d90e2882-54a8-4381-9fce-261f1701f7b8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:44:52'),
('d9231b4b-8bc8-4c31-bb09-e7d88b7078e2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:54:37'),
('d92abd69-6c3d-41be-a318-8ab06756df14', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:56:37'),
('d97d4a13-c9bc-465d-a78f-90c5c49451b6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:41:37'),
('d9826f2f-b413-45a6-aef9-9331af8e15e5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:10:41'),
('d988dc2b-ff42-48ac-92b6-64ce8debcdb9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:28:40'),
('d9a451c7-77ad-4516-9ca0-6ed4b50061b1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:47'),
('d9e63625-b3bb-4afd-b4ae-70b21daccfd6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:00:17'),
('d9f6092b-d473-4cb0-9f68-e1f8c8a4f37c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:36:00'),
('d9f910ff-f735-493a-a5bc-28560a518a86', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:58:20'),
('da038762-dc38-4dc5-9196-e86b84686e71', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:44:13'),
('da151676-9d68-4ac2-86b3-4de2e78a2251', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:51:25'),
('da3daeaf-f3e8-4978-a926-3560437531df', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:46:09'),
('da6079d4-ae2f-4f18-9505-0a7ff2ac93bd', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 25, 0, '2026-11-27 13:12:22'),
('da60f8b2-f147-49ca-b71b-9d3b3ecc55eb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:42:37'),
('da62783d-f718-429d-bda6-a8954095c6a2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:19:57'),
('da66086b-a960-42fc-ae1f-ba615b7b9e55', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:46:37'),
('da75b395-268c-4da7-84ec-df151ac7becc', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:21'),
('daabd0da-b9b5-463f-99e1-5bb0467313ea', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:08:00'),
('daad6c6c-277a-4e0a-8b0c-e89d04596362', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:46:03'),
('dabb1f2f-5bce-4e17-92f5-79d15ed771fc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:08:32'),
('dad7430f-fce3-4666-aa8d-cc120119aa55', 'b892980b-1cca-4c49-8620-6c2823a5f812', 30, 0, '2026-11-27 12:14:15'),
('daea02e2-2231-4232-acfb-31e6c8a5df96', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:00:20'),
('daf2111a-a234-4360-9185-d9a563bd2d26', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:46:38'),
('db17c25d-1a4f-4ea9-9611-64935375519b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:06:00'),
('db42353a-b044-4d81-a0b1-7bbb22d418e3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:10:36'),
('db483cdf-ae9d-43e0-bb61-518e76a1b7b0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:48:13'),
('db51259a-09df-40c7-9243-c7394e518c7f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:40:40'),
('dbbf2bc3-0978-41b9-8448-34b1a364086c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:35:29'),
('dc5018cf-2532-4636-ab4b-a8e19181f735', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:40:09'),
('dc531f1a-c3af-44e3-a206-41bb1875e421', '6df9b34e-4fad-484f-8a5b-ed7593bc0976', 20, 0, '2026-11-18 12:01:15'),
('dc5a804c-6d2b-4d17-afbe-0cde621b5870', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:38:05'),
('dcbfb330-d96d-4b9e-bba0-53a387809731', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 18:22:54'),
('dcc184c3-b488-4978-a7f9-e351aaf15506', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:31:34'),
('dcef35ae-f1ba-47f5-a5da-c18bf2d928f4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:55:37'),
('dd014304-4c6f-4bd9-b5c1-50aef8055b58', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:13:37'),
('dd08a3bd-2fd2-4d2f-8bff-48a9dc86a7e8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:37:23'),
('dd0b6db5-c574-4af8-902d-8c0dea28ceb5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:33:36'),
('dd20125f-c0d5-4440-93d0-d133ead89f47', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:08:22'),
('dd3055af-240c-4f79-bc03-4b6a7b759f81', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:07:37'),
('dd7842e1-8d7a-42de-b5a8-f4a903760411', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:06:17'),
('ddb2a850-db5b-4306-9463-82b436eec7e4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:39:29'),
('ddba832b-ae4c-4d84-8d0f-4f761b2c1b65', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:08:37'),
('ddc09fb3-94d0-4d4b-954f-d194eed28bbc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:45:36'),
('ddc218c7-5309-44e4-aed1-8a438b3194bb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:21:29'),
('ddd93f58-b7ad-4f60-aa7d-5e83c4d69851', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:41'),
('dddc02a7-dffd-4196-a944-b5ea5e55b960', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:58:05'),
('de3f9fc7-7da3-402c-987e-737800b07481', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:08:40'),
('de595158-ffe1-460c-bd7b-3aa086b39443', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:09:20'),
('de5a6595-f919-40b1-9afe-dedf638b0d24', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:29:40'),
('de5eaff1-e48e-484b-88de-46a32385a01c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:12:57'),
('de7690e6-2bd2-4222-9d94-5d03be09cd40', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:38:50'),
('de787fe6-b8af-4652-ae5a-271c0dc893fe', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:35:37'),
('de7c43e2-c785-4744-87ac-fc9cffe24443', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:41:57'),
('de87c2de-4080-4232-bc61-7c7d3c6c7605', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:29:57'),
('de9ea873-3477-4bab-ba2b-e5ae71e06fd8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:38:13'),
('dec4f2c2-71c7-4010-9b64-f9f81ed5f830', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:44:45'),
('defca002-b13a-4d69-81bb-dcf0c56f7ce6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:32:00'),
('df03c78f-9fcd-44a3-b05a-a71f5f20c830', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:10:09'),
('df048cc2-3723-4f32-bd16-3107096e9a7b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:38:00'),
('df0a75d6-b700-4c5e-95d7-3994ac53163d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:47:45'),
('df2b64bc-4656-4aa1-9d71-d52593288f6d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:40:20'),
('df300cc5-5d23-4a27-8e1f-e4868e39ef73', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:53:49'),
('df3f8e6f-f16f-4ccf-8f9b-0be729b3ee26', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:26:35'),
('df41218b-1331-42dd-8bd7-b79b89e79043', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:00:57'),
('df41495b-61d1-4c31-935c-a5cd16570780', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:14:58'),
('df4bce97-dad8-4acf-8a63-062f3d97e5c7', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:39'),
('df5490f2-b9ee-438d-8899-55863cc5f0f9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:51:00'),
('df7bb7e7-5063-42b9-a443-5e999b73e1fb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:44:37'),
('dfcece05-0a32-4b98-9ae5-362cb449b843', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:04:12'),
('dfdc0518-5f93-44ee-b722-ebed92dc8383', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:37:19'),
('dfde87e6-eb4d-4610-92c2-d8049f526eff', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:24:40'),
('dfecbd6b-0e75-4a27-b3fc-46bb7049a78b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 18:12:40'),
('dffabba0-d21e-4d9b-a808-b8032782ddfb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:35:03'),
('e006a63f-03a5-41ff-83ee-73d8deeea8c7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:58:37'),
('e01a81d4-ea29-4c52-95ce-9e1702d831da', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:49:00'),
('e03c6ad5-54d5-40ca-afff-d8d1b1a894e2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:40:00'),
('e0538687-a350-40fa-a7f8-a7854fc4dc0b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:06:37'),
('e05c56d0-3297-4734-861b-a3d5569b8cfe', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:05:37'),
('e06a6775-faca-4a98-8c61-5c9481c6dd6e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:30:36'),
('e0a09ea6-4a03-420c-aac5-8d67403574a3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:34:14'),
('e0e35c59-cf5f-4180-aa84-34d692bd3406', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:01:36'),
('e147a750-aa59-41a4-b1e0-f52ebb597b7f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:12:17'),
('e14d4cc7-404b-43ad-a54c-319a0346536c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:36:01'),
('e150e9e2-cdba-43cc-8523-d081ffa1a05e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:58:40'),
('e15b8926-367e-4667-b351-bf878658e2f9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:26:42'),
('e19f5d1b-8ebd-42c4-87f4-30bc00eece18', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:01:17'),
('e1b261cb-a6a1-41f3-8be0-60ffd67c542d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:28:57'),
('e1c302ae-40d1-418d-b7df-5d922e296e6f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:20:13'),
('e1d6bcba-a113-4af7-934b-8627dae3bc12', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:17:16'),
('e1eb7107-2ae1-4ea6-854a-b19835a66a05', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:11:25'),
('e1f000a0-0d2a-431a-85d5-476a6866caf5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:00:00'),
('e224d5df-9b7c-4085-bc52-f43f38d74966', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:49:37'),
('e248d6ec-7325-47cc-99e0-10b325e27ced', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:44:57'),
('e249956f-4f53-4ed7-a445-44c07c0f9fb4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:37'),
('e254331c-7b74-411f-a2dc-059a39d94288', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:41:13'),
('e2bf4533-a019-4305-aae6-c7acb77b3b67', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:04:00'),
('e2caa3f3-7e59-4b7f-b4b9-426d3e353141', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:38:36'),
('e2d08e6b-5aa9-4217-98f6-0224f55bc22f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:26:36'),
('e325849b-2e8f-4358-9223-81893fdf1585', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:10:37'),
('e35fc272-986b-421b-97eb-796b50783cf2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 10:45:37'),
('e3652ccf-8322-42c5-bd72-2d0d0a9420cc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:20:17'),
('e3bed4a0-5817-443e-8123-53afb88cf0f5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:15:36'),
('e3c97f2a-ecb7-49c0-a131-291363d0676d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:11:20'),
('e3ce18f6-d6da-4e8b-88ff-0ca3800c628a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:00:00'),
('e3d437a1-ba3d-4689-b273-0bb15b215bae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:33:37'),
('e3ef07c3-eda8-456e-ad9f-15f7045ac7f6', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:38'),
('e3f8de74-2d16-474f-9167-79b087b0b981', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:57:36'),
('e3fbce6d-438d-4230-b2bf-6533213447f7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:39:57'),
('e44661a0-91b7-43f2-98b6-78d465a401f8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:28:53'),
('e4749aad-fe65-4ddc-93a8-d8444cd9c6f6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:36:20'),
('e4950fc4-f904-4af6-bfe7-b17eafbb3046', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:38:12'),
('e4a0c4e3-d448-4f03-947f-7ba3e19cafdb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:08:36'),
('e4b0c791-a780-4773-9ea7-9b1fc23ebe40', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:32:58'),
('e4cbbe5a-0310-4a1e-958c-163526a8649b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:48:55'),
('e4ce9792-75f4-4168-9dd4-9caf474a3f96', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:59:00'),
('e4d6af7d-0e61-420d-abf2-94b77b59eaed', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:47'),
('e4ea144d-8de5-457c-a512-80ba26a5c49a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:23:17'),
('e51c18e2-df5f-4141-b776-03f35bb12b08', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:12:19'),
('e5424789-a018-4c18-a08d-7ac9a8f08e8e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:39:45'),
('e55a6a98-4690-4600-a3b9-eeb1ab580627', 'b892980b-1cca-4c49-8620-6c2823a5f812', 180, 0, '2026-11-25 10:53:36'),
('e57c74f3-2a05-42b5-9c5d-e2e4695fd398', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:40:37'),
('e594a510-bae8-447a-9d0e-b6c53464b356', 'b892980b-1cca-4c49-8620-6c2823a5f812', 32, 1, '2026-11-18 10:45:47'),
('e59d4738-a465-4391-8e38-06e75b9f7931', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:41:37'),
('e5a37fcc-b5f3-4fc4-a3e3-715c688f9310', 'b892980b-1cca-4c49-8620-6c2823a5f812', 180, 0, '2026-11-27 13:16:19'),
('e5be1351-9c45-4613-a283-a5251ed6a0ad', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:47:33'),
('e5c13abb-14ee-4422-9a39-58f674c709bb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:20:59'),
('e5c85993-c979-4880-969b-f9827a3c0e32', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:16:35'),
('e5d17e09-9a74-4873-847c-4cd6644fb750', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:40:05'),
('e5d5fee8-e9ee-400d-bbdc-1ba99299728b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:18:20'),
('e5dbdd09-ed44-4215-9386-5c0592484502', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:55:45'),
('e5e4b096-f6f8-46f4-923f-4b6446af1be5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:45:53'),
('e5ec1f9b-d0d5-4b43-89b6-6daf8de5549e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:17:20'),
('e61386d8-fef9-4004-a18a-acf071e7f2bc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:31:37'),
('e651e568-d030-4934-bc43-b13689f8c49c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:05:00'),
('e67551ba-3753-41aa-a933-1db2c5fdd4a9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:56:31'),
('e67625b2-10a0-46b7-a81c-9683c9318e65', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:45:25'),
('e6802b96-12af-4243-9c8a-e73d26a01870', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:40:06'),
('e699dbf7-0e61-4b6d-a7e2-0fd626bd5fdc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:13:17'),
('e69ea74e-28ff-4827-8529-6c90930be55b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:47:40'),
('e6a66114-bae4-412d-9e07-2bf2a463ec2c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:43:36'),
('e704d413-5dbb-4326-bbac-6825f5699da7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:16:40'),
('e71c24a2-cebc-4bf9-b886-ec6fc45039e8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:03:45'),
('e739926c-d940-4a75-8ffd-faee1c5b37e6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:10:40'),
('e749a884-199e-4e64-8ed8-1e555c51167f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:59:53'),
('e74b8169-a9d9-4725-999f-4241cb190927', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:36'),
('e77720bd-1f83-4aee-8fbc-84072d3132ca', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:50:49'),
('e7980efe-373e-4ad5-9bcf-f60591afb0f0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:04:37'),
('e7d06390-a853-42f1-b76c-86c819ca38ae', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:04:05'),
('e7e5d562-dad7-479c-8d52-a516a6be7053', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:57:36'),
('e7f1b9e0-d73e-4988-9c8a-29f9103232bc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:38:49'),
('e8145ad3-1e0a-408d-bc3a-ef382e3ab158', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:42:36'),
('e8364dea-6d9d-422d-99db-d116dc545738', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:59:37'),
('e84dcfe4-acfb-4d27-990d-8605b4113297', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:01:40'),
('e8743054-e09f-4824-b8e0-a73195dd6cda', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:07:37'),
('e87a4c51-d199-4c83-bcd9-5b67a2ca7e99', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:31:00'),
('e895e3eb-49ef-4e4e-b089-02589ae2c8e3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:16:16'),
('e8ac9849-9027-449a-8dee-71b8042efead', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:07:02'),
('e8c13f5a-6e1c-4209-bc53-f8396e196970', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:18:21'),
('e8dafb53-b3f8-4ac8-a54d-3780bfafd812', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:55:00'),
('e8f89930-b7ea-49db-9cb8-2255fb927bb6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 15:15:39'),
('e8fc6465-0a85-4ae3-bd60-48adadc39b26', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:36:21'),
('e959904c-0be5-4e7a-883a-37c02dc5db35', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:56:33'),
('e99e65ab-fbd3-4d74-b4a2-135c712e3311', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:21:00'),
('e9a8d8a7-cd57-45fa-8237-b1714c76c136', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:09:36'),
('e9cde736-efc7-47a3-8e47-87bba14a22b0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:37:25'),
('e9d7cd5b-1197-43bc-b0ab-90c64add93fc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:51:04'),
('e9d86dd1-2123-41b0-a7e6-0b47db08c51b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:36:00'),
('e9e8e6f9-4707-431f-8590-cb5315b03bea', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:49:05'),
('e9ebe1d2-bd52-4409-9b7c-366e2a825ef5', '6df9b34e-4fad-484f-8a5b-ed7593bc0976', 0, 1, '2026-11-18 12:00:34'),
('e9f46d63-d1dc-4fc2-aff6-1244e48cb2f7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:44:17'),
('ea1793c3-6bed-432f-b341-202ade353e55', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:34:57'),
('ea2326ba-680b-4d10-9a2d-7585a7cb4e13', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:50:36'),
('ea2fdf6d-7f8e-4666-ab56-e222c30f1f95', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:50:40'),
('ea5fe69f-94e3-4ad1-9dc0-1b17b7b8c523', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:03:36'),
('ea6e604e-3311-4945-9dc6-5d36e2ac4506', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:49:55'),
('ea743a5d-9e1a-4716-9a53-603cc7a6eb30', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:37:09'),
('ea7c433c-b19c-4da9-a3d9-855d23141561', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:49:36'),
('ea90b0dd-db96-4310-a0c6-000a73fdc380', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:40:23'),
('eaa23198-e7da-4476-b2f8-a8731636641a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:43:36'),
('eac6db30-2569-4231-9562-120ae2c7983a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:18:37'),
('ead63efb-e921-424c-af8d-f39f49273242', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:43:25'),
('ead8e4cc-55ca-488c-b10e-7d2dce21dc3b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:16:37'),
('eaf0069d-8ac4-433d-9eec-3956e8b29138', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:16'),
('eaf48265-0f65-4bae-a896-f285bb107536', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:48:04'),
('eb0c1844-f18c-45fa-b033-4d2e897e60a0', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:10:23'),
('eb45e253-e489-4fb5-8cc0-3b3a3229bf05', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:24:36'),
('eb90fb49-06c7-4378-b779-635068d66625', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:18:00'),
('eba7812a-68c4-4cc0-b0f2-a58b74eb42d9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 15:05:58'),
('ebc242ba-dbb1-41c3-862d-818854f868e2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:38:01'),
('ebe1f545-92b2-47b3-bf28-c8cb6793829f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:14:36'),
('ebe664c9-5810-4741-96f7-f06022e1b42d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:02:57'),
('ebe6c5d2-cbff-46ac-a5bc-33cce3e7258d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:53:22'),
('ebe84fb5-c49a-4cbb-a4e0-bf67734a6c64', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 12:01:38'),
('ebf2eab0-23a7-486f-87a6-1579ff78be17', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:56:25'),
('ebfc24ce-1f19-4880-9463-31ef6aa92734', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:39:46'),
('ec0b7cee-d7e2-484e-a40e-cef864c4833b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:37:54'),
('ec2700c8-5aff-4128-a6a0-0e17c7981935', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:51:37'),
('ec28983f-0e44-4259-9ec7-8f6bdff97de1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:57:17'),
('ec2930ed-ec1b-4be4-8507-3ce8af828048', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 10:38:33'),
('ec2961b5-380f-41f4-bc00-90dc44e71beb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:19:33'),
('ec3295c2-8ccc-46d0-b9bd-b3d4a2df0f93', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:58:40'),
('ec5a9ced-2fbe-441d-a392-377eb50422f8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:05:17'),
('ec5ebb25-6862-427f-a54f-6a00fe2b0e14', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:05:00'),
('ec64d803-28d9-42a3-8f27-eb21e20640ec', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:31:55'),
('ec91e66c-9c3f-4770-8613-607cd1cf3245', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:34:36'),
('eca23a0c-5082-473a-9b5c-41433c01077c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:11:37'),
('eca6a538-c068-4d3c-a98d-f69b7d624388', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:30:49'),
('ecaa8550-f8f4-4d53-9a36-6477d2cc3e57', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:43:00'),
('ece43445-97c2-46ab-adf0-197514fc7e7b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:22:57'),
('ecec7161-c6e7-4abc-98a4-aa9d6f86e4c2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:06:21'),
('ecf37fc3-947c-4dc0-a2c1-a4b2c16f75bc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:36:00'),
('ed0b2bcd-bb63-4cb2-8eaf-ec3d62608430', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:55:40'),
('ed4d8350-129c-44bb-827d-4db4da923c33', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:39:55'),
('ed5fcf6b-5166-4f4f-bc25-12325bedf5ca', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:14:57'),
('ed768774-66e5-4085-aba6-705b16143644', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 12:00:27'),
('eda56b69-fc4e-4a89-8ec5-446e7871a10b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:50:45'),
('edb8f2ae-538f-402b-a239-c36d9f74c1ff', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:42:45'),
('edc47f4d-81c3-4d90-9383-7b57b7f6093c', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:37'),
('edd2709c-0ec9-40b1-8113-7c6cb7ee44f0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:16:25'),
('edd9556a-6c85-4942-b514-ae4460eb26f8', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:25:37'),
('edeb0948-4f4c-4b18-b712-5b477dbd5b2f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:08'),
('ee5bae60-eff2-4fa7-8ea1-b898faddbb67', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:39:21'),
('ee6f1f80-d4fb-45a8-a8c9-83f78c43a9bb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:51:15'),
('ee84660c-5663-4ab1-9142-bec9208820a7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:39:36'),
('ee9ea0ba-501b-4ad8-aa05-20da9669638f', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:29'),
('eea4eee3-fc92-4674-9d61-6ff8812a31c3', '6df9b34e-4fad-484f-8a5b-ed7593bc0976', 0, 1, '2026-11-18 12:00:37'),
('eea7d9d3-add0-418b-9ebb-c37bd7b64ab1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:13:44'),
('eeb1bd3c-f981-4e49-8104-bf7c73c3f6c5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:57:40'),
('eeba084b-755a-4593-b1f3-a6b4382a876c', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 4, 0, '2026-11-27 13:08:32'),
('eebf6b8c-41ae-4867-be47-75fa09b51de4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:18:20'),
('eec251ab-5a3d-4acb-8f5b-14a916486e86', 'b892980b-1cca-4c49-8620-6c2823a5f812', 11, 0, '2026-11-27 12:00:29'),
('eedd27ba-c5c7-4111-aa9a-c4da539b9c56', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:17:57'),
('eef66105-2d91-449c-abdf-476795a35226', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-27 13:08:30'),
('ef022392-c287-4851-bfb6-ec74a375db2b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:50:37'),
('ef14b755-cc9f-414a-b452-6f0e7221edd0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:59:17'),
('ef17e004-3196-4196-935d-acaac2ab5169', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:30:29'),
('ef27f464-ad93-496f-9385-b8028ef79261', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:15:05'),
('ef765b4f-d85d-49df-a967-7b7d1c59619a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:47:18'),
('ef91eea1-c751-43a1-b408-a02097e9db16', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:06:40'),
('efb1279e-6695-4d57-adf3-cb14876830f1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:37:33'),
('efb37c90-8f01-4cc4-a244-f5f8e863d552', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:52:37'),
('efc25dd7-4a53-40aa-ad64-a91e1891d15a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:19:40'),
('efd67af5-00af-40d6-aae9-f3985a588729', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:34:58'),
('f01e5b93-0638-40d5-b15f-c9b8e97932ed', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:30:20'),
('f02aec78-9ba6-4f62-adc1-b248a96c216b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:23:40'),
('f0310d08-0dfe-4130-8bff-57b953a3b33c', 'e120e6ac-22be-427c-ac95-12a05429df03', 9, 0, '2026-10-21 18:24:02'),
('f04117c6-64b6-45f6-b3b1-e7514e9a10e9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:57'),
('f0418d68-d10e-431a-85b4-d7056da9737b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:00:37'),
('f049eb8a-d197-4420-ac1e-ecdd533e19e2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:44:32'),
('f05cb87e-4749-472c-b6af-1f6513e47694', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:46:11'),
('f0931dea-d22b-4ca0-89b1-17541fec0f3b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:48'),
('f09849c4-9de6-43e3-bd95-e73a2b0c229f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:06'),
('f09b06fb-9938-457d-93fe-30de26a8cb93', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:54:43'),
('f0a50849-81a9-4d79-8422-820941a128f1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:57'),
('f0bffff0-1dfa-4a19-a618-84832c8132ce', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:32:00'),
('f0c1628d-8a40-49b4-ad64-ba60d3ccdce0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:40:36'),
('f0ca1797-1145-4573-9c77-fa9390ae71ed', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:49:39'),
('f0f3d11c-eb40-43fb-8575-a99442ae9eaf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 13:53:15'),
('f0f5d7ae-7a3a-4e98-9a42-928c6c59ae0b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:43:20'),
('f0f6e1a6-9a28-4518-8189-93d96df1944b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:16:55'),
('f11a72f0-1498-43b1-9ad3-1b16df763318', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:12:22'),
('f11cf0af-954e-4b96-91e3-a2ffe263fd38', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:38'),
('f1229969-8375-4e45-8405-3a8ea0615830', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:45:33'),
('f1253e95-8616-4d9b-8287-8a22bf1d7aa0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:49:09'),
('f142164c-f912-4cc7-8d25-f9e82f5536ad', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 18:12:47'),
('f14d2bb9-1fc1-4f1a-9a94-ee39715d81fb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:40:40'),
('f155e705-5a1b-40eb-8786-4852df3dcc89', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:41:20'),
('f174ecf2-73fc-4e80-a68c-d6af617a323a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:47:36'),
('f176ac5c-45f9-47ae-b57a-f48c7127028d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 11:48:33'),
('f18698c5-6e9b-4c0e-9f69-0a490cf8f768', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:42:40'),
('f190c768-eefb-4779-9351-76bf38019fd9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:45:31'),
('f1a67ee6-765a-41f5-a330-643e4013841c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:45'),
('f1b5c5ef-f897-4fa7-929d-ac33751ee49c', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:20:37'),
('f1eb448e-c594-41d8-b1c9-bc41d769fdb6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:49:33'),
('f1f8aff7-72d4-41df-b262-e69840c0f6ee', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:53:25'),
('f22cce2c-3c79-4c79-8334-206f486dbd1d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:44:15'),
('f26cf9b8-c3d5-4589-ba65-aa94707a098b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:46:13'),
('f26db402-98a0-47f9-8ff4-dbf67e675ee1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:40:27'),
('f2728df4-f26e-45ee-a957-bb946de2dfdd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:33:46'),
('f27ddf7b-a43b-4662-b4f3-34d316baaf6b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:09:37'),
('f28d330c-ab10-4c92-bd5f-0043423ada60', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:35:49'),
('f2e91117-a374-4ebc-a14d-7ddd93f9466d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 13:59:57'),
('f2ee84ec-4448-4265-ad3a-407d7de2006c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:18:25'),
('f2f80965-bcef-486c-858b-3249ce575cdb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:51:26'),
('f30e5f86-98c5-4190-8ca1-21e7a4030e32', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 11:46:33'),
('f34f2e6a-32b1-43a5-b950-a1339b31280f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:14:05'),
('f3544e4c-bad4-4e76-8c96-56ce2f19ed8d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:45:00'),
('f36348fd-8b46-49bf-a192-f5771fe21597', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:35:41'),
('f3664146-bf5a-495c-90ec-52bbfd92ddd7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:38:40'),
('f36e82d3-6b1d-434d-bb8f-4ec0bb15bb7f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:35:20'),
('f387a374-d3be-4e98-98bd-ce4318f44010', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:39:31'),
('f3951a99-42d1-430c-8123-9e2a2b19155b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:19:55'),
('f3986011-5885-4851-80c1-f07d2b2250c2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:41:52'),
('f3ad0cd9-5414-46cf-9203-5841eaaf7cfa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:07:00'),
('f3c43185-cd4e-4972-a8b0-2518fa3e5f20', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:34:35'),
('f3ce1641-855d-40fb-82bf-beea7a49a597', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:16:36'),
('f3db73c2-f135-439c-84f3-0db709023c63', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:07:01'),
('f3df6253-7e33-4a85-bba8-6fb2dffcfb6d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:04:37'),
('f40c39a1-6d17-4106-9bc5-fccdbd5809a7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:54:20'),
('f4141477-5409-4f43-ae29-8688569130e3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:54:40'),
('f42a6b8e-96d3-4b83-bdba-65f5b1469c28', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 10:45:46'),
('f45db681-ad5e-4b6f-afbd-3e4c5a2b29dc', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 13:14:46'),
('f4787992-7986-4193-8b98-036eabf1e1bd', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:50:25'),
('f4a80640-f605-4c57-8474-9bcc6ac88ffb', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:38:45'),
('f4aea61d-9fdf-4718-bd2b-8b39267af004', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 11:38:37'),
('f4b5cf3c-5b68-4338-bddd-1315c18d5c80', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:10:36'),
('f568fb41-41b0-4954-bc98-7e7c096469af', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:06:05'),
('f5779df6-f44c-48e0-b093-ac641b64fd75', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:48:20'),
('f5864fc4-5a83-447e-934e-b638cb6b91e0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:45:20');
INSERT INTO `progresso_leitura` (`id`, `biblioteca_id`, `tempo_leitura_segundos`, `paginas_lidas_sessao`, `registrado_em`) VALUES
('f5972799-f632-4125-8c43-34855873a59c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:00:20'),
('f5d47809-b489-4794-8621-a2871d457601', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:45:58'),
('f5e1da6d-8e93-477e-8d06-702d1e5f66bb', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:05'),
('f5e28b08-86ee-4c84-b3d0-6f1ef25b3605', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:46:58'),
('f5e96390-570b-4a4c-98ec-4a40f3c2a4e5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:34:37'),
('f5f3efee-d1f3-472d-b89d-8fa294a8026f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:56:20'),
('f5f43529-6fae-4342-88a4-ea96c19f28d7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:21:33'),
('f5fbfd4d-1b1c-4f34-9af0-fe2ed78fdb0e', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:23'),
('f60b9548-00e4-472d-8702-b28b5ad0a16a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:36:36'),
('f6245224-c7a7-4ab1-84f5-d839c27a3331', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-18 11:37:50'),
('f624a42b-5990-41ff-91f0-98287d9139aa', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 0, 1, '2026-11-18 11:53:58'),
('f63b33cc-a506-4884-b8c3-e381e6cc3cc7', '6df9b34e-4fad-484f-8a5b-ed7593bc0976', 20, 0, '2026-11-18 12:00:55'),
('f6409eaa-9dc6-489e-8f4f-a1beabfd1aaa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 18:04:36'),
('f6477001-2715-4aae-9bd0-728f5e26dcba', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:03:37'),
('f6671456-8b33-4980-90cb-c81e7a137197', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:57:36'),
('f67574b0-1a24-426b-abeb-3a0c11449615', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:55:37'),
('f6825362-8305-406e-8e87-808de7a60440', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:44:39'),
('f683b1b8-a1e6-472a-a4f3-e7ddebbd4b2d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:48:09'),
('f6de03d0-72d7-44db-a779-61d14ad6838a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:39:37'),
('f6ea1217-b230-446b-ab2c-4ee11c60b3a2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:40:37'),
('f7096d1b-7705-41ed-8827-8ca2eb75b1e3', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:10:36'),
('f71a7435-7c16-46cc-b38e-faac71dadd01', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:35:15'),
('f7383e3f-defc-4c6f-ae3c-8db0ab1d70e1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:14:36'),
('f7537297-a79d-4a92-a043-8c6cdc873582', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 14:07:23'),
('f7600543-c277-47f2-b8e7-0166ddd4bd50', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:37:45'),
('f785c615-31f4-4ccd-88cf-3ce700ca5df0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:23:37'),
('f7874b62-3897-456f-a18b-b32a79bb8d2d', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:15:25'),
('f7961abe-8840-422d-ae1b-30fb43518b53', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:58:36'),
('f79faedb-0fd9-41f8-acce-7cc5a73fb981', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 10:46:56'),
('f811a9be-0bc6-44f8-98c5-b7ad0fa7e4a4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:15:32'),
('f8319996-2008-4403-91f7-5f30bc368e14', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:04:37'),
('f859c727-36f1-402d-b495-766684155d1b', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:41'),
('f863740d-f288-47a5-abd8-95c0a97b6636', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 180, 0, '2026-11-27 12:12:01'),
('f889913c-ed6a-4d81-a118-ec22bba1634f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:56:17'),
('f8c95a76-05e2-4e6b-ac05-8e5b8fbbbd09', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:52:40'),
('f90569bc-04b1-4fbd-abe4-ee717af1c045', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:40:50'),
('f912de10-b2e5-4cf6-a642-f0f6eb36ed3e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:59:36'),
('f92454b0-061e-49d3-af0e-f6ec104822aa', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:27:55'),
('f92ae670-212f-4b32-93f8-cc10f2c93521', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:57:37'),
('f934b572-00f9-4062-94ff-f99298fd1b12', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:26:36'),
('f94ab7bd-db76-4e61-a857-12116252a7af', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:58:20'),
('f9897e4e-0774-4903-ba1f-1ce6966a5c71', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:24:20'),
('f9981d66-85ca-4dbf-b7a4-b9cf29e265dc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:15:55'),
('f9b24d62-ca42-4b53-a0a4-61e6731097d3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:56:36'),
('f9d77bba-c530-47e2-827e-a98c2a57934d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:35:37'),
('f9d8bc3a-c25f-4b7c-831c-050f293ff5a3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:05:20'),
('f9e7d33e-fcd1-4d61-9e45-19088b5ba2e5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:33:25'),
('f9f0635d-c10b-4009-9353-7da9273c6ebf', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:16:37'),
('f9f16ac6-a176-4548-9774-8b06a65a4b5c', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:19:37'),
('fa4341e1-784c-4fce-b98d-860ae1f9ea5a', 'c590d325-670f-4e86-a10e-3d68adf53084', 15, 0, '2026-10-23 13:44:09'),
('fa706d95-aba9-4d59-8612-bb251ea3e8c9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:30:45'),
('fa7558f6-0ec8-4798-bc39-d4adb287b490', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:00:37'),
('fab117a8-d47d-43b0-a72c-b8ed058c3a24', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:47:36'),
('fabf096a-1125-4181-a819-c06097e53c18', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:44:33'),
('facd52c7-8e3e-4017-88dd-b1f5d20967f3', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 12:30:15'),
('fadc5ec2-6f64-4a20-861e-989f70cc8b08', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 12:24:25'),
('faf23977-b211-49d6-8b41-a46d171df41b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:03:59'),
('fb1ef0e6-7bad-403d-8e4a-654dffcbb588', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 11:01:00'),
('fb5c76a8-c552-496c-a2db-d90e26becf15', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:15:20'),
('fb802791-5808-445f-b50b-3ff6a6c4e1bc', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 20, 0, '2026-11-27 12:14:37'),
('fb9677a4-c7c5-4406-b621-9c13c80795f5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 10:40:50'),
('fbb740e6-ac02-4f4e-9007-9d19c63bf68b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:55:00'),
('fbbe6eff-9dd5-48ca-a161-18247ae25ea7', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:40:24'),
('fbc0c022-fc3c-479e-91a6-95c70a0dd8c7', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:49'),
('fbe8c935-dd7a-427d-97bd-eeb9b6757155', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:37:39'),
('fbe9fc26-2448-443e-8d79-9d98dde10ee9', '16c7c433-4f55-4dd6-bbd7-f914e702e87e', 1, 0, '2026-11-27 13:08:28'),
('fbedc255-4722-4587-b122-d4b88b86710a', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:17:50'),
('fbffa139-ee10-4b99-92f2-1a31ef25c6b5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 15:13:00'),
('fc0294e9-af63-4564-936c-6b3eaa2cec42', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 11:51:09'),
('fc204554-43fd-4a67-9d02-16f7ba905030', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:54:49'),
('fc88f43e-b372-4f82-a4a1-775327ec99f6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:00:04'),
('fca6470d-e6aa-430e-b1d0-d081ef470e54', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:57:20'),
('fcc5998d-76fa-4f70-beb2-abf64c698eba', 'c590d325-670f-4e86-a10e-3d68adf53084', 24, 1, '2026-10-23 13:37:47'),
('fccc16ed-c46e-4ad6-95bd-aca66c180c5f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:17:01'),
('fcd409c8-fb49-49eb-a22b-514d0cb8e7ed', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-25 14:38:14'),
('fcd98882-a3db-495d-895a-d56438562d2d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 16:37:13'),
('fd0ab2b7-ae0b-41d0-88e3-d6dffb21ddd4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:44:20'),
('fd0c41d4-3c3a-457d-b6e8-8bbde2104076', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:54:45'),
('fd10b08a-44f3-4abe-8b0d-d93e3ea85f50', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 12:02:09'),
('fd1e278f-6d69-4b86-92ed-83215b707302', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:58:29'),
('fd880e99-d526-49fc-9796-d4c1e0177e70', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 16:32:37'),
('fda50f85-bf81-42ae-baa5-2ab8fbf68cd5', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:16:37'),
('fda7a90f-ab5c-4516-9dfb-b6c4d2c3a48f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 11:30:53'),
('fdb552cb-71a3-4856-bca6-dc3a95b62ae9', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:15:17'),
('fdbb9c70-21f4-4c9f-8b37-da0f3ef8faa2', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:03:37'),
('fdebe3b9-b6bf-4cc7-9b7f-293511e90404', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:28:29'),
('fe13e5cb-aa3c-49d2-8af1-b9663b1b4b73', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:07:08'),
('fe5b0d4a-5952-469a-8297-428e8b791210', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-12-02 11:48:36'),
('fe5c08fa-44f2-4d40-8895-782d4d6d0d8e', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-06 17:06:31'),
('fe813fa9-6e99-4891-b19b-682c92518228', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 16:34:55'),
('fe8265ea-10e5-4f94-abf9-353d23dcf1cc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 17:34:09'),
('fea5632b-eba5-42de-9ae5-d07e71817fc4', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 13:26:40'),
('fedd8a1d-70e0-4b86-93dc-70e63160d49d', 'c590d325-670f-4e86-a10e-3d68adf53084', 0, 1, '2026-10-23 13:39:45'),
('ff128a7a-9c31-468e-a963-b2a02e6f1201', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 17:51:21'),
('ff23ec68-f1e8-454a-b358-9daff9fc570b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 17:56:36'),
('ff3bb59a-448f-4407-9b00-9723246d4b56', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-18 18:27:17'),
('ff561286-1479-4e7e-bd3a-4336cf24b11d', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:12:00'),
('ff669024-ef3a-4f47-80f1-175bda843361', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-18 18:03:25'),
('ffa3cd5e-ab67-4094-818b-7f94d4fd53a1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 0, 1, '2026-11-27 14:44:42'),
('ffb5355c-5842-4d31-aa78-39801b4319fc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 13:52:17'),
('ffbac890-0597-4a8b-be74-5fa851d8977f', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:55:06'),
('ffbae937-a05c-4d58-a5fb-622113e3a4d6', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:24:37'),
('ffbf370e-4e5f-4946-8b31-30176e3163b1', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 14:27:57'),
('ffd75ae7-6d52-4409-a40c-08373e292109', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 14:32:40'),
('ffdc105d-1aa6-4083-bba2-c7329c044ddc', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-27 15:20:38'),
('ffdc8083-f8e4-4cfa-a0a1-adc6691edcf0', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-11-25 16:19:36'),
('ffeb0a7f-e891-4b57-95fc-3e35461b824b', 'b892980b-1cca-4c49-8620-6c2823a5f812', 20, 0, '2026-12-02 10:59:20'),
('ffeb2a9e-faf5-4511-83b2-d6560559e4af', 'b892980b-1cca-4c49-8620-6c2823a5f812', 15, 0, '2026-11-06 17:55:21');

-- --------------------------------------------------------

--
-- Estrutura para tabela `redefinicoes_senha`
--

CREATE TABLE `redefinicoes_senha` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `token` varchar(255) NOT NULL,
  `usado` tinyint(1) DEFAULT 0,
  `expira_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `registros_auditoria`
--

CREATE TABLE `registros_auditoria` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) DEFAULT NULL,
  `acao` varchar(255) NOT NULL,
  `entidade` varchar(120) NOT NULL,
  `entidade_id` char(36) DEFAULT NULL,
  `endereco_ip` varchar(100) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `registros_produtividade`
--

CREATE TABLE `registros_produtividade` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `data_registro` date NOT NULL,
  `tarefas_concluidas` int(11) DEFAULT 0,
  `tempo_estudo_minutos` int(11) DEFAULT 0,
  `pontuacao_produtividade` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `registros_produtividade`
--

INSERT INTO `registros_produtividade` (`id`, `usuario_id`, `data_registro`, `tarefas_concluidas`, `tempo_estudo_minutos`, `pontuacao_produtividade`) VALUES
('21a6c5a8-6c7d-4961-ad23-9e873dc9772e', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '2026-11-06', 0, 51, 0),
('408303a6-468f-4f94-aaaf-9c2d6a24fac2', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', '2026-10-23', 0, 100, 0),
('43a3aabe-e68a-4239-b8da-0bd801f34c5f', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '2026-11-18', 0, 25, 0),
('5da4ec81-ca94-4922-9efd-ea32b0a46aba', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', '2026-11-04', 0, 25, 0),
('624b56bb-b262-4fc4-be70-5f25067ec534', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '2026-11-04', 0, 25, 0),
('8d0c54e2-d0e5-411d-8ba7-d6eedc86ea0c', '837d2a76-7029-46d7-aea9-0885621d04d8', '2026-10-16', 0, 51, 0),
('8fbe04bf-828d-472e-be2d-d6cac7e545ef', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '2026-12-04', 0, 51, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `sessoes_estudo`
--

CREATE TABLE `sessoes_estudo` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `disciplina_id` char(36) DEFAULT NULL,
  `inicio_sessao` datetime NOT NULL,
  `fim_sessao` datetime DEFAULT NULL,
  `duracao_minutos` int(11) DEFAULT NULL,
  `tipo_tecnica` enum('pomodoro','livre','cronometro') DEFAULT 'livre'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `sessoes_estudo`
--

INSERT INTO `sessoes_estudo` (`id`, `usuario_id`, `disciplina_id`, `inicio_sessao`, `fim_sessao`, `duracao_minutos`, `tipo_tecnica`) VALUES
('0c9a627d-915b-4f60-a494-f1b2262538bd', '837d2a76-7029-46d7-aea9-0885621d04d8', 'e0468669-f80a-4635-a6fc-dcf2de924849', '2026-10-16 12:05:06', '2026-10-16 12:30:45', 26, 'pomodoro'),
('2cf1d4b9-4a79-4be8-97ff-366295a5c6a8', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '8618dbbb-106e-4366-a8f3-b093ae8bbd88', '2026-12-04 07:46:55', '2026-12-04 08:12:19', 25, 'pomodoro'),
('3e163d85-930a-4882-8b2f-4530fd320606', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', NULL, '2026-10-23 13:48:02', '2026-10-23 14:13:25', 25, 'pomodoro'),
('59cb5262-af25-48c3-adc2-fdc08d057477', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', NULL, '2026-10-23 10:06:32', '2026-10-23 10:31:33', 25, 'pomodoro'),
('8408f32c-8057-4b11-9a08-38c44978db7c', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', NULL, '2026-11-04 14:24:10', '2026-11-04 14:49:11', 25, 'pomodoro'),
('a17fecf7-97ac-4d24-a018-73d219410769', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '8618dbbb-106e-4366-a8f3-b093ae8bbd88', '2026-11-06 14:43:47', '2026-11-06 15:09:27', 26, 'pomodoro'),
('a4f94fb9-2f58-4067-8027-fa34fcda0615', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '8618dbbb-106e-4366-a8f3-b093ae8bbd88', '2026-11-06 14:11:51', '2026-11-06 14:36:52', 25, 'pomodoro'),
('b515e45e-f94b-424e-bae8-2d7f888aef50', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', NULL, '2026-10-23 08:00:56', '2026-10-23 08:26:25', 25, 'pomodoro'),
('ba765a47-3655-49a3-af9b-3052cd4841d3', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '8618dbbb-106e-4366-a8f3-b093ae8bbd88', '2026-12-04 08:12:44', '2026-12-04 08:38:19', 26, 'pomodoro'),
('d3ed3dad-36d3-4751-8404-26dc7095c1de', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', NULL, '2026-11-18 07:48:03', '2026-11-18 08:13:03', 25, 'pomodoro'),
('d60b00e0-2fc4-46de-9e8a-3852c2fc4a4f', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', NULL, '2026-11-04 13:42:25', '2026-11-04 14:07:25', 25, 'pomodoro'),
('e74896f7-a58a-4bb2-84e9-b0b586a66133', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', NULL, '2026-10-23 09:26:27', '2026-10-23 09:51:31', 25, 'pomodoro'),
('fb18934c-e8a8-45cf-a8a0-3eaeb481f474', '837d2a76-7029-46d7-aea9-0885621d04d8', 'e0468669-f80a-4635-a6fc-dcf2de924849', '2026-10-16 13:21:36', '2026-10-16 13:46:45', 25, 'pomodoro');

-- --------------------------------------------------------

--
-- Estrutura para tabela `sessoes_usuario`
--

CREATE TABLE `sessoes_usuario` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `token_sessao` varchar(255) NOT NULL,
  `ip_origem` varchar(100) DEFAULT NULL,
  `agente_usuario` text DEFAULT NULL,
  `expira_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `sessoes_usuario`
--

INSERT INTO `sessoes_usuario` (`id`, `usuario_id`, `token_sessao`, `ip_origem`, `agente_usuario`, `expira_em`, `criado_em`) VALUES
('0cb9adb1-a557-4c87-b510-6af37187af14', '837d2a76-7029-46d7-aea9-0885621d04d8', '9679640a7c8bf7a5705db1d9a52efdda3cc89601005cde4078090fbff1917ec3', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 02:21:01', '2026-10-16 18:21:01'),
('134c10a2-3562-4c7c-92fc-1a86f7591803', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'e2daddc4a7608e721c53c9431a86c8894374c0c6eddddd08c2847e82ecd803f5', '127.0.0.1', 'probe', '2026-11-27 14:10:35', '2026-11-27 12:10:35'),
('13b86e0b-0598-446a-8a53-abcf153dd282', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '5809ab7bebf05c5459fb373f135dac4601b6cc34a51eec67929d23a9769e15d9', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-05 02:32:57', '2026-12-04 18:32:57'),
('143e76e6-be92-4620-9fc2-14f29196b184', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'b53a5f0a853d80789a4a9cdbd2e02edf519da3638dd8cc184913a34845c1e5cd', '127.0.0.1', 'probe', '2026-11-27 15:10:58', '2026-11-27 13:10:58'),
('1895fbe7-9757-4813-a108-decccc80315c', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '688e073573ed0b50d8847334b243209aba6395d018ca5b2cbdddf84f60175f7f', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-25 21:20:25', '2026-11-25 13:20:25'),
('18b29b5e-08a9-4eba-875b-4955d0aae311', '837d2a76-7029-46d7-aea9-0885621d04d8', '194a356a597147dfd656c6219f8b3ee5cb0b6d547ccbca42f5dca26237ca4ae1', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 02:19:11', '2026-10-16 18:19:11'),
('1db5f2f3-11c2-4a95-9699-edece2df22c2', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '76f087db37a7536d6dae538e0f8961016ae75c301d886d73f3aa0eae303f811e', '127.0.0.1', 'probe', '2026-11-27 15:10:17', '2026-11-27 13:10:17'),
('1ea49985-6c62-4db3-95a1-bc4476b6c3c7', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '971d2f49aadadadce388098e6ee2c1868ba8e7b43ac077fcf47f2dd3512aff65', '127.0.0.1', 'probe', '2026-11-27 15:11:30', '2026-11-27 13:11:30'),
('217e7a35-af71-44f4-b8ec-dbae1db5e159', '837d2a76-7029-46d7-aea9-0885621d04d8', '04eff51aa1236209815f6e6b67a810e34c7b8a5ffc4a0b2fac3005bfbd088aa0', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-22 02:46:03', '2026-10-21 18:46:03'),
('24eed949-efae-4607-9860-033a248e47df', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '97ef1ac4ba9778b3983467306f8d4c84df93d6726861779761b7b5df2f6a62a1', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 18:36:02', '2026-12-04 10:36:02'),
('286e7d34-d2ea-4f6f-8daa-4c66f017ca63', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'ef1aca20925b03c566ea99cd8296212ae28718db397e321e851a0e9482e34c1b', '127.0.0.1', 'probe', '2026-11-27 15:10:23', '2026-11-27 13:10:23'),
('28c89f4f-9597-4f12-b4ff-1ec97f6d9c02', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'a42b0757fbdb8a908351633672a45371940aa5af3620209243d996ec2287dcae', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-26 02:47:04', '2026-11-25 18:47:04'),
('2d6c3327-7758-4600-97d1-e6edd72898af', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '2645c0f35dccc19077eaad2cb3e2a5bb4fc030323dc23fbb6538be5672461173', '127.0.0.1', 'probe', '2026-11-27 15:15:23', '2026-11-27 13:15:23'),
('315ca066-88c5-403a-aeb7-a6327c4ba267', '837d2a76-7029-46d7-aea9-0885621d04d8', '0e5e11fa4204d241a0eb22d7314857d30ebf033f29ca710c100ec506bd51ab65', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-22 02:45:48', '2026-10-21 18:45:48'),
('32a7d61e-de20-4961-8148-5fd27b3165cd', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '1d154ff437bf0c398878992924b6e1a259260aca70e8a360bda3ea55f68e1bde', '127.0.0.1', 'probe', '2026-11-27 14:11:12', '2026-11-27 12:11:12'),
('33515d82-cbf2-4f55-97ca-335a43e77652', '837d2a76-7029-46d7-aea9-0885621d04d8', '6b5d686bcb9d22183c5ededa5b885ac0147af0e0ccdd9c46f823fd3b91f575d3', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 02:20:04', '2026-10-16 18:20:04'),
('3b72ff45-6e6b-4583-bfc1-5fcff93cd8cd', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'daa61ebc96bca9bce048bc99e49d5c4e14d95fc3d62752daea133df0135d0f04', '127.0.0.1', 'probe', '2026-11-27 15:12:21', '2026-11-27 13:12:21'),
('3fb699ce-643c-4428-b2f6-b28db6d395af', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '8f0fef57947a227dc8248fb3efafecba30492dac32dff039b2d2605db3fe9852', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-25 21:21:53', '2026-11-25 13:21:53'),
('4115d32f-2849-48ed-8f65-9aed31c50feb', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '6cc56faac1b6d272053529acb283044e5827e959411b48978fb6d71753cb2251', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 18:33:57', '2026-12-04 10:33:57'),
('451fa712-a1bc-4ad3-8f8a-b0f72403d31e', '837d2a76-7029-46d7-aea9-0885621d04d8', '0c968d44633a4e1d4e40e71578ca81684ec2190082711da0313420e8f046c9e9', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 02:19:50', '2026-10-16 18:19:50'),
('4638415e-4af6-4cd6-8bd3-20ea99bb35b0', 'af90ddc4-217f-4556-87b9-aec1bad3fcbc', 'f905078b38be3f59710e4ef1785cfe613849f9a777cdb3658c132417ea904937', '10.141.117.13', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-24 00:36:42', '2026-10-23 16:36:42'),
('47a37e07-c896-4110-adb4-5934a9a71059', '030910a7-739c-496a-b827-d4488096b5ea', 'db03bb96e579172a7fc96f12e8264bb0a1d7f01ae6f20c54ec937c5af1938e2f', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/158.0.0.0 Safari/537.36', '2026-12-04 21:57:06', '2026-12-04 13:57:06'),
('47f930e8-482a-4125-822c-dc04f0a8ccc4', '030910a7-739c-496a-b827-d4488096b5ea', 'dc5b015036bfcfb4e5e0e27c02caa0c69a1130097da35c0d69d02f4235e21004', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/158.0.0.0 Safari/537.36', '2026-12-04 21:54:36', '2026-12-04 13:54:36'),
('48362004-9cd5-4923-8491-43345bb34ebd', '837d2a76-7029-46d7-aea9-0885621d04d8', '1a51e219c48a394f05c7fd7c39354eaef773c861331f834f2c23747c777e8629', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 02:19:23', '2026-10-16 18:19:23'),
('4ed07cb8-9b90-41ee-9bac-ec7fff93e443', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '55b5f03def0186fdba52bf5fcd9a0c085609ad346958806f46b4bbe5395bb44f', '10.141.117.3', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-11-27 21:24:37', '2026-11-27 13:24:37'),
('566a3a88-766c-4dae-9e79-aca292260c6c', '837d2a76-7029-46d7-aea9-0885621d04d8', '46244d786f415a62f9e734ff16b7a1b0a71252016af168dc1e7681a649adc5e0', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 02:20:56', '2026-10-16 18:20:56'),
('59281cb2-2d45-403e-9a65-a8773d5d67c1', '837d2a76-7029-46d7-aea9-0885621d04d8', 'd3ead35db1930763bf23ae72a09faed49ce085fb104934fb245b316a73b54e9a', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 02:19:32', '2026-10-16 18:19:32'),
('6ffa2467-036b-4ec0-ab52-2a47568d7d29', '030910a7-739c-496a-b827-d4488096b5ea', 'b211ea3d678644fb8101b2d49c522315cfb1bd6740e9f61ffbb8b4ff88062759', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/158.0.0.0 Safari/537.36', '2026-12-04 21:56:53', '2026-12-04 13:56:53'),
('7a68d6a2-7204-4b65-a6b7-a758b8fb467f', '837d2a76-7029-46d7-aea9-0885621d04d8', '61b2264eebe467275970fcf26d6d928910289269892d7869994089594a07b264', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 02:20:17', '2026-10-16 18:20:17'),
('7d9298ad-f32a-4816-bcf7-34b009a276a8', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'c2ab621b53fddd494860f18868c5bf513cacd2216a1b72f6948053d331c42b82', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-28 02:46:18', '2026-11-27 18:46:18'),
('81f45ec7-cf30-4955-bad1-48858af4d0b3', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '263d83daf1d4842521975a0869b526487c95e48c95169ed7e13ac659881c9a44', '127.0.0.1', 'probe', '2026-11-27 14:15:14', '2026-11-27 12:15:14'),
('8326dbf5-068a-4bff-b102-2b2fcf80bce0', '837d2a76-7029-46d7-aea9-0885621d04d8', '2827f0733b6c552079c1e11291124323df6c582bec7a36b6c7ef436b22a0f2d0', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 02:19:44', '2026-10-16 18:19:44'),
('8468cb9e-a66a-48a8-8c96-92ac5e465825', '837d2a76-7029-46d7-aea9-0885621d04d8', '71ca162f891cc53803f6fcdad6817ceddde6d437cb6ab69a6c29e043faffad0a', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 02:19:54', '2026-10-16 18:19:54'),
('8578a91b-6b63-4d2c-9d48-3e1d59e727c6', 'b7d6feaa-3562-41b4-86c4-840aaef3eb6e', '0ee9b7027dea3f41b29d9e7f6410fd17f7e375a94be7721e2b6e2fdb459a7521', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/156.0.0.0 Safari/537.36', '2026-11-07 01:14:48', '2026-11-06 17:14:48'),
('8ead68d0-06d7-4533-b607-4db9ef62ebf7', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '8ef47b9a3ebc84f83d04f561ac79db3b221f6d67534e996999f01f6d6b3b6ce5', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 18:31:15', '2026-12-04 10:31:15'),
('90111e14-6584-4d22-b4c8-8e250ad27c03', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'fe09d91a88e7217d5ec6c65deb424bafe13e6940ae5d13e3816dabd174fe2aab', '127.0.0.1', 'probe', '2026-11-27 14:09:44', '2026-11-27 12:09:44'),
('9d44edf8-625f-4be9-94a7-83f78883f29e', '2da46502-537e-4968-bcda-fa31131d6292', 'e86757c4f8c6e8e113f13461b5eb0831f80a4b5c23aa354dfe418c6f16f25c83', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/158.0.0.0 Safari/537.36', '2026-12-04 21:59:12', '2026-12-04 13:59:12'),
('9f7e0647-7846-4474-b45b-5d3a17475e9a', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'f8fb76d1a1829c28d1e49ed4808c1c6e641e8a72ac0f4992013644c2a61ab0f5', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-18 19:50:36', '2026-11-18 11:50:36'),
('b0be15ff-2ac7-4f3f-80a9-f778535bd38f', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '37dd79de49c06b313c9a7c7217b997e8bdd33db884964ff20f0eaee61555afe6', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-25 19:03:50', '2026-11-25 11:03:50'),
('b34fb383-4a88-42d8-a62a-95e16115536a', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'bb9fcafff242b15e59a6cc4d754a08a4fc4e07bbfb1fda7ea2650a1c2c9e652a', '127.0.0.1', 'probe', '2026-11-27 14:14:47', '2026-11-27 12:14:47'),
('ba6f088c-c331-4379-9f3f-6f4c9defb5ee', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '4b8dfb2caf7505630076db28afa9ff8b8a061c4720ec8663eb33a6832f8238c9', '127.0.0.1', 'probe', '2026-11-27 15:14:25', '2026-11-27 13:14:25'),
('bc72cf3d-8a3e-4492-86f8-559187edbae4', '837d2a76-7029-46d7-aea9-0885621d04d8', '9992d80ef03bf366da0bc52df76882263e63db46b77a68a169f5ef39fa6b5684', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 02:19:29', '2026-10-16 18:19:29'),
('d3508e08-0297-4da1-a4a0-1c5ba585d680', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '3642d4c38da970ccbad80c223df7647f2a8a584c781c8f6ad78a391f0631fba3', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-25 18:26:57', '2026-11-25 10:26:57'),
('d43d7a27-34cc-4691-91d2-1b11b0aa904d', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '0890d5b5ce75bcdab1441a391cf22b1b7c62fff8b35f3f6589187cae2e61214a', '127.0.0.1', 'probe', '2026-11-27 14:13:59', '2026-11-27 12:13:59'),
('d983294d-4ae2-4bf0-8be0-fe1899fcd43e', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '6fa146d7bc75f3f2249ec735573c37f7c5db16908e05374c082cc3480a9ec32a', '127.0.0.1', 'probe', '2026-11-27 14:14:15', '2026-11-27 12:14:15'),
('dc38b2f8-2de1-41d6-ba3d-0f753676f45f', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '87ac482067e3492159cd4dac4eeab73db8690facf3fa3eb2d72d24189b5fd8e8', '127.0.0.1', 'probe', '2026-11-27 14:13:07', '2026-11-27 12:13:07'),
('e335af8c-f529-44bd-8df4-6b6fc829098f', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '0476ce7c73a2bd32ec0f373afe91567e616956ee186c168cb326818b7f696ae2', '127.0.0.1', 'probe', '2026-11-27 14:12:26', '2026-11-27 12:12:26'),
('e3d9bb45-3ddb-4eec-8f6b-aab8f48c75b4', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '49e1f8bbf7e88990aeb8664d34b2c7959d2f2fdc9ab79d041ffdeb52cb7208df', '127.0.0.1', 'probe', '2026-11-27 14:12:27', '2026-11-27 12:12:27'),
('e7ec9e58-2f24-4267-bd58-f96def0f0009', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '63bcd5a83cd916baea649d54efc3c745fe67465a6eb93285d71a75292dec2771', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-19 00:29:37', '2026-11-18 16:29:37'),
('e889686b-5d6f-4bec-bb6c-aff4ec8777cd', '32b4f6dd-f0f2-4f1c-b382-1329bd659244', '16eff9e73b8ed24bc22f62a3d2fd125d9202029fe7d2076327a30774bb2c895e', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/158.0.0.0 Safari/537.36', '2026-12-04 21:44:24', '2026-12-04 13:44:24'),
('eaa95e51-ad46-476c-89b3-17634cc00f8f', '2da46502-537e-4968-bcda-fa31131d6292', 'c4d3cbdeb3c03f15af8d589f23c531d697fcbc8277934ebc2ff402090d2418fb', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/158.0.0.0 Safari/537.36', '2026-12-04 21:58:23', '2026-12-04 13:58:23'),
('ed8e70f8-5bba-428f-aab6-e046a3fb504d', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'f1cae1cc92267ecffa571e218959992332847993710c797b6819ffbf48bf06bf', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 23:00:41', '2026-12-04 15:00:41'),
('ef51dc93-7b17-49fb-9980-c925c7f28b07', '030910a7-739c-496a-b827-d4488096b5ea', '24c8d8249ffa7749fac14b5573c2be0879960f34ffd9f67c5db12aaf43baa0f6', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/158.0.0.0 Safari/537.36', '2026-12-04 21:44:20', '2026-12-04 13:44:20'),
('f339b7d3-cffe-4800-80d8-e73b9e815a18', '7fcd10f0-22a7-403b-98bd-aeb448064f41', 'ebce416397f39085744a974411719af9b579bd12c10082f2400e06f07def80d4', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/158.0.0.0 Safari/537.36', '2026-12-04 21:58:27', '2026-12-04 13:58:27'),
('fa8494b5-34ff-4b9b-b940-23121bc3ec3e', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '802a77833c262c41e31c1a997bff48d5ac1541b3e4d562f3cff00632ff3736e8', '127.0.0.1', 'probe', '2026-11-27 15:14:45', '2026-11-27 13:14:45'),
('fcc63c0f-b0de-40ea-bfa3-97be1700bffd', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'a1413c461413db5561cb007bba85d29f360e9d0fdfdf53051b2b5d6172aa02f7', '127.0.0.1', 'probe', '2026-11-27 14:10:21', '2026-11-27 12:10:21'),
('ff1a9e80-6b6d-4c71-b3d4-a52f52c1ecf5', '837d2a76-7029-46d7-aea9-0885621d04d8', 'ede642d7f14ab42b9199d74b563732c5685b8aacd473d854be3c45d79a5bfe2d', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 02:21:33', '2026-10-16 18:21:33');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tags`
--

CREATE TABLE `tags` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `nome` varchar(80) NOT NULL,
  `cor` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `tags`
--

INSERT INTO `tags` (`id`, `usuario_id`, `nome`, `cor`) VALUES
('645a6db2-6a14-4a5f-b494-9e9f4cbec301', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'Importante', '#eb2424'),
('b3045378-c1e8-4e9e-8bf8-c217cfdccb8f', '2da46502-537e-4968-bcda-fa31131d6292', 'prova', '#dc2626'),
('b672146f-0d4c-4318-ad05-f1548fb50a08', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'Livro', '#0d2863');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tags_arquivo`
--

CREATE TABLE `tags_arquivo` (
  `arquivo_id` char(36) NOT NULL,
  `tag_id` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `tags_arquivo`
--

INSERT INTO `tags_arquivo` (`arquivo_id`, `tag_id`) VALUES
('42f8c33a-cd36-4de5-a5d5-e1f899983d21', 'b3045378-c1e8-4e9e-8bf8-c217cfdccb8f'),
('5143a4ca-2412-4b42-8241-a02cd76f5bb1', '645a6db2-6a14-4a5f-b494-9e9f4cbec301'),
('b2fe3940-926e-410a-9242-162575172e83', 'b672146f-0d4c-4318-ad05-f1548fb50a08'),
('dd766835-4aca-4ddf-8df9-936ae0f20420', 'b672146f-0d4c-4318-ad05-f1548fb50a08'),
('e2680375-bd4b-4f21-8060-c47c825c401e', 'b672146f-0d4c-4318-ad05-f1548fb50a08');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tarefas`
--

CREATE TABLE `tarefas` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `disciplina_id` char(36) DEFAULT NULL,
  `titulo` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `prioridade` enum('baixa','media','alta') DEFAULT 'media',
  `status` enum('a_fazer','em_andamento','concluido') DEFAULT 'a_fazer',
  `data_vencimento` datetime DEFAULT NULL,
  `recorrente` tinyint(1) DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `tarefas`
--

INSERT INTO `tarefas` (`id`, `usuario_id`, `disciplina_id`, `titulo`, `descricao`, `prioridade`, `status`, `data_vencimento`, `recorrente`, `criado_em`) VALUES
('0336131b-d5dd-4e9d-8605-80cc09207f3f', '2da46502-537e-4968-bcda-fa31131d6292', NULL, 'Tarefa sem disciplina CT-007', 'Teste de vínculo obrigatório', 'media', 'a_fazer', NULL, 0, '2026-12-04 13:59:19'),
('0e4f6dff-3229-4511-8357-85945a372135', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', NULL, 'Eita', NULL, 'alta', 'concluido', '2026-11-04 16:00:00', 0, '2026-11-04 17:40:02'),
('16ff4aff-579a-42de-86ea-077de1446841', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '8618dbbb-106e-4366-a8f3-b093ae8bbd88', 'Criar maquete 3D da apresentação final', NULL, 'alta', 'a_fazer', '2026-12-04 16:00:00', 0, '2026-12-04 10:45:45'),
('2692e7aa-14dc-4121-81c9-ea1b60aafc6e', '2da46502-537e-4968-bcda-fa31131d6292', NULL, 'Tarefa História CT-008', NULL, 'alta', 'a_fazer', NULL, 0, '2026-12-04 13:59:21'),
('30feae62-7f45-49ca-9337-a1ba110b24d0', '2da46502-537e-4968-bcda-fa31131d6292', '22886c78-bacf-4f31-a95f-657757c3d850', 'Entregar Trabalho', 'Trabalho de algoritmos com entrega semanal.', 'alta', 'a_fazer', '2026-12-10 14:30:00', 1, '2026-12-04 14:09:07'),
('47809e45-3bb8-435d-bca4-665a8801cefa', '030910a7-739c-496a-b827-d4488096b5ea', NULL, 'Tarefa sem disciplina CT-007', 'Teste de vínculo obrigatório', 'media', 'a_fazer', NULL, 0, '2026-12-04 13:57:13'),
('5aa2f58b-4845-41b6-bcc1-b60ecd88b223', '837d2a76-7029-46d7-aea9-0885621d04d8', '7ce2fd63-7005-4cdd-9101-2265965545ba', 'Projeto - Feira de Ciências', 'Projeto da feira de Ciências, Balada Tecnologica, Jogo de Botões, Site.', 'alta', 'em_andamento', '2026-10-22 12:20:00', 0, '2026-10-16 14:28:05'),
('63ef5649-c8fe-44b8-a796-5130c6505173', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', '6f1c4a19-5060-458f-897d-2ef0bd7bf7b1', 'Bom dia', NULL, 'media', 'concluido', NULL, 0, '2026-12-02 11:50:40'),
('c14af73f-ed78-48ba-a399-ed002ba0a8a1', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', NULL, 'Feira de ciencias', NULL, 'alta', 'concluido', '2026-10-22 12:20:00', 0, '2026-10-21 18:42:53'),
('cfa41649-a669-49e3-9cec-c505cef9248d', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'c4e9d041-074b-43cb-adae-849064ff7e14', 'Mexer no site', NULL, 'media', 'concluido', '2026-10-23 08:30:00', 0, '2026-10-23 11:09:46'),
('d348cecc-fd12-4422-988e-ab82eaa2f0fe', '030910a7-739c-496a-b827-d4488096b5ea', NULL, 'Tarefa História CT-008', NULL, 'alta', 'a_fazer', NULL, 0, '2026-12-04 13:57:15'),
('f734d562-2e8f-4231-bb30-7fede2bcf558', '2da46502-537e-4968-bcda-fa31131d6292', 'f902e1ab-627d-41fe-a0ca-5751186fbdd3', 'Lembrete CT-018', 'Tarefa para validar lembrete.', 'media', 'a_fazer', '2026-12-04 11:14:00', 0, '2026-12-04 14:09:09');

-- --------------------------------------------------------

--
-- Estrutura para tabela `temas_usuario`
--

CREATE TABLE `temas_usuario` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `nome_tema` varchar(80) NOT NULL,
  `propriedades_json` longtext NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `temas_usuario`
--

INSERT INTO `temas_usuario` (`id`, `usuario_id`, `nome_tema`, `propriedades_json`, `criado_em`) VALUES
('044184b3-b8de-4463-a397-52ee5571eae0', '837d2a76-7029-46d7-aea9-0885621d04d8', 'preferencias', '{\"notificacoes_lembretes_tarefas\":true,\"notificacoes_eventos_calendario\":true}', '2026-10-16 14:22:26'),
('1897038f-2ad4-4d60-aa03-a83361a3af44', 'ac8ac2e9-6615-4bc0-916d-bb72beeda6ac', 'preferencias', '{\"notificacoes_lembretes_tarefas\":true,\"notificacoes_eventos_calendario\":true}', '2026-12-04 13:59:08'),
('1de71f71-20ef-45dd-bdf3-9ddc3202a99e', 'af90ddc4-217f-4556-87b9-aec1bad3fcbc', 'preferencias', '{\"notificacoes_lembretes_tarefas\":true,\"notificacoes_eventos_calendario\":true}', '2026-10-23 16:36:26'),
('26d99677-b7d7-492d-83e3-0fe90ea17102', 'b7d6feaa-3562-41b4-86c4-840aaef3eb6e', 'preferencias', '{\"notificacoes_lembretes_tarefas\":true,\"notificacoes_eventos_calendario\":true}', '2026-11-06 17:14:44'),
('2b1a4b0f-ad80-4244-b1fe-c4a3656c6fed', 'f8cd37a6-4264-40d6-9d0f-1da84c257c65', 'preferencias', '{\"notificacoes_lembretes_tarefas\":true,\"notificacoes_eventos_calendario\":true}', '2026-12-02 16:44:29'),
('3c51121e-4439-4e39-a9db-0af0d8f3c45e', '7adbec25-ca85-4746-8b49-e5bf17d612a8', 'preferencias', '{\"notificacoes_lembretes_tarefas\":true,\"notificacoes_eventos_calendario\":true}', '2026-12-04 13:54:32'),
('70c7c0c8-0f78-4548-a3c4-7839ca9664f8', '32b4f6dd-f0f2-4f1c-b382-1329bd659244', 'preferencias', '{\"notificacoes_lembretes_tarefas\":true,\"notificacoes_eventos_calendario\":true}', '2026-12-04 13:44:23'),
('77b6bb7e-2b9c-4145-bf04-ff84192c689c', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'notificacoes_visualizadas', '{\"visualizadas\":{\"tarefa_vencida:cfa41649-a669-49e3-9cec-c505cef9248d\":\"2026-10-23 09:25:42\"}}', '2026-10-23 12:25:42'),
('8022c795-b54c-44f7-a463-4b9359f7c3da', '2da46502-537e-4968-bcda-fa31131d6292', 'preferencias', '{\"notificacoes_lembretes_tarefas\":true,\"notificacoes_eventos_calendario\":true}', '2026-12-04 13:58:22'),
('83273230-c105-4d35-abff-8dc9765fe057', '837d2a76-7029-46d7-aea9-0885621d04d8', 'notificacoes_visualizadas', '{\"visualizadas\":{\"lembrete:15caf627-4eea-4b17-8bc9-0ec2eb589556\":\"2026-10-16 13:33:14\",\"evento:06c170b2-92ce-4f5e-8994-ac26c734358a\":\"2026-10-16 13:33:19\",\"tarefa_proxima:5aa2f58b-4845-41b6-bcc1-b60ecd88b223\":\"2026-10-16 13:33:21\"}}', '2026-10-16 16:33:14'),
('9fe10d9b-4233-48b4-9300-8f53bd3edc37', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'preferencias', '{\"notificacoes_lembretes_tarefas\":true,\"notificacoes_eventos_calendario\":true}', '2026-11-04 17:11:37'),
('b1d03d2e-44c1-44f9-b1b9-3bc13dbcb9d5', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'preferencias', '{\"notificacoes_lembretes_tarefas\":true,\"notificacoes_eventos_calendario\":true}', '2026-10-16 18:23:20'),
('b9d93443-3ccd-429d-ba5a-8da5d2003e5f', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'notificacoes_visualizadas', '{\"visualizadas\":{\"tarefa_proxima:0e4f6dff-3229-4511-8357-85945a372135\":\"2026-11-04 15:11:27\",\"tarefa_vencida:0e4f6dff-3229-4511-8357-85945a372135\":\"2026-11-06 13:32:19\",\"evento:6503fe19-c457-4c83-821a-2b90daa4b466\":\"2026-11-06 15:10:37\",\"tarefa_proxima:d224930c-5c36-42f9-85c5-ba9aedd442b6\":\"2026-11-18 07:49:36\",\"evento:4f964167-8664-4068-926c-8930d3bb37da\":\"2026-11-25 07:54:07\",\"evento:0efa332a-a2d3-4b4f-8e32-4eb01b0399e9\":\"2026-12-02 13:33:21\",\"evento:fa8cc2d8-3dcf-42ad-8d2f-764680533c4c\":\"2026-12-02 13:33:23\",\"evento:6741580f-1a13-4e4e-a5d5-58965bbc97d7\":\"2026-12-02 13:33:24\",\"tarefa_proxima:16ff4aff-579a-42de-86ea-077de1446841\":\"2026-12-04 08:12:55\"}}', '2026-11-04 18:11:27'),
('d99f23b6-3595-4ee4-8432-58fef802b3b5', '7fcd10f0-22a7-403b-98bd-aeb448064f41', 'preferencias', '{\"notificacoes_lembretes_tarefas\":true,\"notificacoes_eventos_calendario\":true}', '2026-12-04 13:58:26'),
('eb9bfbd1-4d99-4be2-a5a9-18f138817d76', '030910a7-739c-496a-b827-d4488096b5ea', 'preferencias', '{\"notificacoes_lembretes_tarefas\":true,\"notificacoes_eventos_calendario\":true}', '2026-12-04 13:44:18');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tentativas_login`
--

CREATE TABLE `tentativas_login` (
  `id` char(36) NOT NULL,
  `email` varchar(180) NOT NULL,
  `endereco_ip` varchar(100) NOT NULL,
  `sucesso` tinyint(1) NOT NULL,
  `tentativa_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `tentativas_login`
--

INSERT INTO `tentativas_login` (`id`, `email`, `endereco_ip`, `sucesso`, `tentativa_em`) VALUES
('0090a1e7-d4e5-4bd1-adbf-24f2e73cc471', 'teste.automatico.1792165560@example.com', '::1', 1, '2026-10-16 15:49:36'),
('00cf60ff-0056-46d7-b857-aa2c54c57ba5', 'user2@teste.com', '10.141.117.3', 1, '2026-11-27 13:24:05'),
('0182c294-e58c-4893-8f3b-fd72950ffab8', 'user@teste.com', '::1', 1, '2026-10-21 16:48:04'),
('03bc2f5e-58d0-4929-9e59-7a81ec158b98', 'teste2.d49d95@example.com', '::1', 0, '2026-10-23 13:33:33'),
('03d8ec06-32b5-4bd7-9842-77e1c8d0043f', 'user@gmail.com', '::1', 0, '2026-11-06 16:31:39'),
('04561fda-7413-4536-9b14-6edbb84ac268', 'user@teste.com', '::1', 1, '2026-11-04 16:42:04'),
('05bc82e2-9de7-419f-8dc4-a3cd1790b023', 'user@gmail.com', '::1', 0, '2026-11-18 10:41:14'),
('0849427e-4479-4f6a-8ca8-4c5f8f53e795', 'user2@teste.com', '::1', 1, '2026-11-04 18:53:35'),
('08965c1d-3dca-4eca-9baf-a192678ce16d', 'user2@teste.com', '::1', 1, '2026-11-18 10:43:27'),
('08a1b314-aa18-4808-9060-55e11d7e792c', 'user@teste.com', '::1', 1, '2026-11-04 10:42:57'),
('08e29b83-57bd-4bf7-8c74-e665ffb0e8ec', 'yasmin@gmail.com', '::1', 0, '2026-11-18 10:41:43'),
('0a034ce5-9b91-4ca6-9be0-1e4907a577e3', 'qa.c@practiceday.test', '::1', 1, '2026-12-04 18:06:14'),
('0a52a8c7-8584-4b26-8904-64bd0f33c470', 'user2@teste.com', '::1', 1, '2026-12-04 10:33:57'),
('0cb51ab9-af88-4785-b004-248ca04d8aa9', 'user2@teste.com', '::1', 1, '2026-12-04 10:36:02'),
('0d84b478-f2cd-40e0-ae05-58d8bef496a0', 'yas@gmail.com', '::1', 1, '2026-10-16 18:19:44'),
('0eb57c01-545d-4b9d-9bac-f5dc10ddb49f', 'teste.automatico.1792165997@example.com', '::1', 1, '2026-10-16 15:53:18'),
('10e1f3d8-2eb1-4f70-84eb-4e38a5a187f1', 'user@teste.com', '::1', 1, '2026-11-18 10:41:23'),
('11c7d1f4-2cc3-43a1-99f8-eb1fa63a42b7', 'teste.automatico.1792165525@example.com', '::1', 1, '2026-10-16 15:45:25'),
('12744f8e-9914-4c7e-aa8c-02e574f1396f', 'user2@teste.com', '::1', 1, '2026-12-04 15:00:41'),
('14073b1a-138f-47f4-8f6e-fc5ad72230e5', 'teste7.a32ba8@example.com', '::1', 1, '2026-10-23 14:11:09'),
('14da1a8c-f7a0-4987-abcd-47e8fca8ffd3', 'yas@gmail.com', '::1', 1, '2026-10-16 18:19:11'),
('164a22ae-cc18-4512-bea6-26cd51407241', 'teste18.dda895@example.com', '::1', 1, '2026-10-23 16:30:20'),
('17a78ce7-6f55-4311-8d40-9d7f32aba556', 'teste17.70e0ca@example.com', '::1', 1, '2026-10-23 15:15:23'),
('1932927a-96ed-48a6-adc7-521f82d9059f', 'user@teste.com', '::1', 1, '2026-10-21 18:45:29'),
('1937e0c4-b78e-4041-b34a-e847367f5117', 'user@teste.com', '::1', 1, '2026-11-04 14:15:22'),
('19a5d57a-a8fc-45f2-ae54-7b55f712ee61', 'user2@teste.com', '10.141.98.6', 0, '2026-11-27 17:20:24'),
('1a582bfe-6d22-4d8b-a47a-2d3d5d1c1234', 'user2@teste.com', '::1', 1, '2026-12-04 10:34:12'),
('1c49e093-d574-4890-9255-d9a4abe6abe3', 'user2@teste.com', '::1', 1, '2026-11-25 18:47:04'),
('1dc85761-b7f5-45fc-8ee5-a4dad3da380d', 'teste10.e17b38@example.com', '::1', 1, '2026-10-23 14:47:34'),
('1de8622c-ca46-4dd2-9837-9322fcf1702a', 'teste.automatico.1792165997@example.com', '::1', 1, '2026-10-16 15:53:24'),
('20061b68-d705-4cf1-833b-7f329b5cf40c', 'teste.sync.b1675d@example.com', '::1', 1, '2026-10-23 12:24:08'),
('20b5e4eb-d003-4903-98c9-afe16c2c92ef', 'user2@teste.com', '::1', 1, '2026-12-04 10:34:38'),
('241bc799-6c0f-4443-aae4-15d74d6def79', 'user@teste.com', '::1', 1, '2026-11-04 16:59:08'),
('243a50c0-9794-4dc0-ad0e-4a1a5215933d', 'user2@teste.com', '::1', 0, '2026-11-27 13:31:48'),
('26213b60-6d56-4c8b-a602-f2c6a2a4fa81', 'user@teste.com', '::1', 1, '2026-10-21 18:46:18'),
('28dd5fac-c3c3-436a-a490-1e0aca9e3588', 'qa.c@practiceday.test', '::1', 1, '2026-12-04 13:59:12'),
('29e7e144-d260-4e21-98c4-2a36462902c4', 'user2@teste.com', '::1', 1, '2026-12-02 10:30:46'),
('30f2440d-1cb3-420d-a66c-63ffe033152a', 'user2@teste.com', '::1', 1, '2026-11-27 13:30:45'),
('323de4ab-b021-47d0-9b52-6e085799b1ae', 'user@teste.com', '::1', 1, '2026-10-23 11:00:30'),
('33a5198d-e09a-4c57-9e7d-e999e0d48f37', 'luiz.g.souza27@aluno.senai.br', '10.141.117.13', 1, '2026-10-23 16:36:42'),
('3c2fd7ac-e584-4029-bcc6-1f50be6d0b50', 'user2@teste.com', '::1', 1, '2026-11-25 10:26:57'),
('3ddfb87c-41bf-466d-840b-30f16c9596bd', 'teste13.b5d7c3@example.com', '::1', 1, '2026-10-23 15:03:43'),
('408fbd92-fce2-4cd7-a088-3efce4de35c2', 'user2@teste.com', '::1', 1, '2026-11-04 17:11:42'),
('41e42e95-875e-4188-be2c-966ab9222602', 'user@teste.com', '::1', 1, '2026-11-04 17:09:59'),
('434a93b4-499e-4965-98b2-38e55d6f6874', 'yas@gmail.com', '::1', 1, '2026-10-16 18:20:56'),
('43f53932-5113-46db-b96f-5596d54b98fd', 'user2@teste.com', '::1', 0, '2026-11-27 13:31:50'),
('4554073a-414b-451f-b928-bde52ab626f8', 'yas@gmail.com', '::1', 1, '2026-10-16 18:19:23'),
('48396ac9-b103-468e-893f-3e2cb1c6da5d', 'user2@teste.com', '::1', 0, '2026-11-27 18:46:08'),
('4857f9fb-fb45-40fc-9423-40819a1966d8', 'qa.b@practiceday.test', '::1', 1, '2026-12-04 13:44:24'),
('4919bdb8-40c7-4432-bcbe-919a37cca633', 'user2@teste.com', '::1', 1, '2026-11-25 13:20:25'),
('49fac437-8b74-419a-875c-bd1a6d4bac45', 'teste20.67dbc4@example.com', '::1', 1, '2026-10-23 16:47:12'),
('4cedf94c-62a7-421c-ad15-d6b103f831cd', 'teste19.cacf26@example.com', '::1', 1, '2026-10-23 16:36:03'),
('4d5891ab-69a9-4462-b163-1638f4d4abb1', 'user2@teste.com', '::1', 1, '2026-12-04 15:04:06'),
('51efc780-5c19-4069-89d6-7bed7772f307', 'teste9.ce806c@example.com', '::1', 1, '2026-10-23 14:12:52'),
('55129533-de38-4d0e-bd26-c222e337b531', 'user@teste.com', '::1', 1, '2026-10-23 14:00:37'),
('56a4626a-85f2-43c6-bb68-3fed6803db58', 'user@teste.com', '::1', 1, '2026-10-23 14:14:14'),
('57c1654b-5901-49d1-8ae5-1eb7b3c7d4c0', 'teste22.d9da22@example.com', '::1', 1, '2026-10-23 16:58:35'),
('58ba48e4-e19e-4eb1-9406-3d3674908738', 'qa.d@practiceday.test', '::1', 1, '2026-12-04 13:58:27'),
('59a973ee-f187-4e39-becf-995d340827fc', 'user2@teste.com', '::1', 1, '2026-11-27 10:39:12'),
('5b7b0c2b-3e19-462b-a062-bb38ababfd47', 'user2@teste.com', '::1', 1, '2026-11-25 13:21:53'),
('5d76eabb-55e7-49a8-9725-dcb27e17f617', 'teste14.74a00f@example.com', '::1', 1, '2026-10-23 15:12:34'),
('5ec71950-2f72-4f91-938f-176f471cd3a0', 'teste5.5993e7@example.com', '::1', 1, '2026-10-23 13:34:21'),
('5f5d3256-8b57-4280-beec-d63ea3c64244', 'yas@gmail.com', '::1', 1, '2026-10-16 18:21:01'),
('5f7b5364-062b-43df-9418-7f22d1a4b271', 'teste15.cd367e@example.com', '::1', 1, '2026-10-23 15:14:37'),
('6096437a-a692-41f3-b119-a592c36376e5', 'yas@gmail.com', '::1', 0, '2026-10-23 11:54:33'),
('60ac45cd-6a9c-4923-8080-2501cc644c42', 'user2@teste.com', '::1', 1, '2026-11-06 16:31:57'),
('644a3a8f-b5bc-4a6e-bc39-c8cb2dcf4d15', 'user2@teste.com', '::1', 1, '2026-12-04 15:01:18'),
('69d1c3a2-8381-4700-90ea-022768c1c193', 'qa.a@practiceday.test', '::1', 1, '2026-12-04 13:57:06'),
('6be695e1-e28d-49e5-bc80-99eca1c25694', 'teste2.d49d95@example.com', '::1', 0, '2026-10-23 13:33:44'),
('6e0f0b6a-36ea-4d14-9f6f-b2c0215e825c', 'qa.a@practiceday.test', '::1', 1, '2026-12-04 13:44:20'),
('6f520329-547d-4a30-b0c4-96382e00e53a', 'yasmin@gmail.com', '::1', 0, '2026-11-04 10:42:46'),
('6fbe58ff-c139-42b8-8cc1-299bf29aa0bf', 'naoexiste@example.com', '::1', 0, '2026-11-04 18:48:12'),
('73a69639-bcbd-4588-a63b-4cc30583254a', 'teste.ui.d1dbdaef@example.com', '::1', 1, '2026-10-23 11:45:54'),
('75870f79-0c36-4aea-b8b7-fcbaf564f936', 'yas@gmail.com', '::1', 1, '2026-10-16 18:20:04'),
('76656503-c933-4243-8fad-436f729c7eb6', 'user2@teste.com', '::1', 1, '2026-11-27 10:53:40'),
('79bf7fa7-806b-43d0-a279-ad23cb7de85f', 'qa.a@practiceday.test', '::1', 1, '2026-12-04 13:54:36'),
('7ccb667d-06a7-4689-a44b-d9e7a93783ab', 'yas@gmail.com', '::1', 1, '2026-10-16 18:21:33'),
('7de2a225-816e-41bd-8945-a9bfa06cd4a3', 'teste10.e17b38@example.com', '::1', 1, '2026-10-23 14:47:08'),
('7df24851-f17b-4bdc-bca9-5887a6717b2c', 'user@teste.com', '::1', 1, '2026-11-04 16:58:36'),
('7e09c5c2-2a76-4b67-9a6e-960095658486', 'user2@teste.com', '::1', 0, '2026-11-27 13:31:55'),
('7ee230fc-72be-46b0-8c55-3e2591595dd9', 'user@teste.com', '::1', 0, '2026-10-23 11:00:22'),
('7f32e6ee-0d4d-46f8-a2a1-b44a6630eb65', 'user2@teste.com', '::1', 1, '2026-11-27 13:31:01'),
('816ec5cd-645b-4553-a5bc-bb0d7587bcc1', 'teste.verif.81d2bd@example.com', '::1', 1, '2026-10-23 11:54:47'),
('82ec7649-9c81-4344-99ed-006629c3b918', 'yas@gmail.com', '::1', 1, '2026-10-16 14:22:28'),
('870fc826-cf3d-4bb5-b19f-5e0f69a7f217', 'yas@gmail.com', '::1', 1, '2026-10-16 18:19:54'),
('875a1064-7d20-4b93-b887-270f19594d3c', 'user2@teste.com', '::1', 1, '2026-12-04 10:31:15'),
('8899b2ef-02d8-44f8-b670-a3894cf6ffed', 'teste25.243c77@example.com', '::1', 1, '2026-10-23 16:59:21'),
('895f1828-45ea-4ff1-9df7-11fee212ace2', 'user2@teste.com', '::1', 0, '2026-11-27 18:46:10'),
('8a7a7ec6-c656-4b0d-8046-6c4f5ed45ceb', 'yas@gmail.com', '::1', 1, '2026-10-21 18:46:03'),
('8ac6fb0d-412a-4b82-8b63-ffde15f7bc9d', 'user2@teste.com', '10.141.117.3', 1, '2026-11-27 13:24:37'),
('8b0a66d7-3b0d-40a1-801e-27ffcfcfa6e3', 'user2@teste.com', '::1', 1, '2026-12-04 18:21:43'),
('8e711ac8-cedb-4506-8769-343c6584d877', 'teste.final.1c0967@example.com', '::1', 1, '2026-10-23 12:02:20'),
('92631053-5329-4251-a93a-40bb3978f2ff', 'user2@teste.com', '::1', 0, '2026-11-27 18:44:34'),
('92ba97f6-403b-4e29-af9d-fc7d5956f20f', 'qa.a@practiceday.test', '::1', 1, '2026-12-04 13:56:53'),
('92f52883-e862-4810-aab8-92aa63a8f651', 'user2@teste.com', '::1', 0, '2026-11-25 11:35:35'),
('93e08061-7f8a-4b2d-8400-2849ef5fd6fb', 'yas@gmail.com', '::1', 1, '2026-10-21 18:45:48'),
('948dd918-91a2-4de8-83e9-0378bd69d3e1', 'user2@teste.com', '::1', 1, '2026-11-27 13:23:49'),
('985ec327-114c-4058-bc44-0ae5a0c91452', 'user2@teste.com', '::1', 0, '2026-11-27 18:46:09'),
('a2755797-8715-404a-8ed7-b4814c5d4c02', 'teste.automatico.1792165997@example.com', '::1', 1, '2026-10-16 15:53:25'),
('a306c703-5180-40ad-a7c7-6bb6f94be08f', 'yas@gmail.com', '::1', 1, '2026-10-16 18:19:32'),
('a3418239-1622-47d8-8ebb-a27a4f3f228b', 'user2@teste.com', '::1', 1, '2026-12-04 18:32:57'),
('aac2e6cf-e9b3-45fc-8997-3f622d60b8cb', 'user2@teste.com', '::1', 1, '2026-11-18 10:49:59'),
('af1777fe-6ef1-41a4-b82a-d5871e084cba', 'teste23.adb710@example.com', '::1', 1, '2026-10-23 16:58:44'),
('af9e0d30-5bb5-442e-b3d2-c857d04e9fb6', 'qa.c@practiceday.test', '::1', 1, '2026-12-04 13:58:23'),
('b1c6a988-fe0c-4772-a1db-87788fa8b840', 'yas@gmail.com', '::1', 1, '2026-10-16 18:19:29'),
('b2d43930-8a66-43b5-b64f-b5126da02ff6', 'teste8.dfa11b@example.com', '::1', 1, '2026-10-23 14:12:33'),
('b2f4c037-3c2c-4bea-aef6-cc2ebaea9967', 'teste21.4bb38b@example.com', '::1', 1, '2026-10-23 16:47:57'),
('b4f4f8e7-8796-4d8e-b8c7-83b58e2b73cc', 'user@teste.com', '::1', 1, '2026-10-16 18:23:24'),
('b4f97221-840c-42bf-becd-3d03a32a45f9', 'qa.c@practiceday.test', '::1', 1, '2026-12-04 18:09:52'),
('baf14a51-45ef-4701-9b42-c429007ecc49', 'user@teste.com', '::1', 1, '2026-11-04 13:12:59'),
('bbbb8f98-fdad-4371-8369-7c71b8f18c39', 'yas@gmail.com', '::1', 1, '2026-10-16 18:19:50'),
('c1045556-7b69-47ae-ac39-8a979e898ab7', 'user2@teste.com', '::1', 1, '2026-11-25 11:03:50'),
('c1c5581d-c49e-4dae-a37c-4c0a26fa4524', 'user2@teste.com', '::1', 1, '2026-11-27 18:46:18'),
('c313a93f-c3ff-4b62-835e-f3974cc04868', 'teste4.565899@example.com', '::1', 1, '2026-10-23 13:33:52'),
('c3d53ca7-c029-4b22-aa6e-acec092f5050', 'user2@teste.com', '::1', 1, '2026-11-18 16:29:37'),
('c8d8e44d-7816-4656-b7f3-2c89d2261fcf', 'user2@teste.com', '::1', 1, '2026-11-27 13:31:59'),
('c976df3f-2f84-4435-b30a-1bd65fb2e838', 'luiz.g.souza27@aluno.senai.br', '10.141.117.13', 0, '2026-10-23 16:34:41'),
('d0237a43-4872-4658-b9ce-258505407f37', 'user2@teste.com', '::1', 1, '2026-11-06 16:55:44'),
('d02683f6-3cf8-432d-8ca6-8ca7c9f5938b', 'user2@teste.com', '10.141.98.6', 1, '2026-11-27 17:20:40'),
('d4be71dc-4123-49b8-a0f0-cbb2f2ed8505', 'teste.automatico.1792165560@example.com', '::1', 1, '2026-10-16 15:49:01'),
('d51335a9-0ae8-4d00-819e-0113b52609b3', 'teste10.e17b38@example.com', '::1', 1, '2026-10-23 14:46:46'),
('d6286c75-745f-4c4a-b2d4-4caa9a52c408', 'yas@gmail.com', '::1', 0, '2026-10-16 14:20:15'),
('d9517d1b-2492-40b0-9200-2760d9faffe0', 'teste.ui.85c53a69@example.com', '::1', 1, '2026-10-23 11:47:46'),
('da2aecd2-346d-45a1-a61c-e384bfb30c72', 'yas@gmail.com', '::1', 1, '2026-10-16 18:20:17'),
('da7cd979-19bb-496c-babe-35ef406b1bee', 'user2@teste.com', '::1', 1, '2026-11-18 11:50:36'),
('dc11e9f9-d594-4be4-8268-230f654fccc3', 'user@teste.com', '::1', 1, '2026-11-04 10:38:47'),
('e42778a0-4826-45d2-816c-65e97839037a', 'teste24.024080@example.com', '::1', 1, '2026-10-23 16:59:10'),
('e5244940-43c2-445d-903e-19377c8fa9c2', 'user2@teste.com', '::1', 0, '2026-11-27 18:46:09'),
('e75d4a4c-c343-4464-9e9b-a2c473a2bfae', 'user@teste.com', '::1', 1, '2026-11-18 10:41:32'),
('e92ffe62-ce00-405f-87d4-85bec201077f', 'user@teste.com', '::1', 1, '2026-11-04 17:09:56'),
('ecf14a12-5e2c-43b0-8866-debc127b9212', 'theme-audit-1793985283334@example.com', '::1', 1, '2026-11-06 17:14:48'),
('f1ac0cf6-8088-40d3-bdb2-361f4a2ed0d2', 'user@teste.com', '::1', 1, '2026-11-04 17:05:46'),
('f2e18a1b-6343-445e-8e9c-ae416dc9da59', 'user2@teste.com', '::1', 1, '2026-11-06 18:10:31'),
('f55d0ead-c339-489d-9238-9cae17ff4a81', 'teste6.6d1fe1@example.com', '::1', 1, '2026-10-23 13:57:23'),
('f70fc433-d412-4bd6-b870-c4b46eb835dc', 'teste16.30006e@example.com', '::1', 1, '2026-10-23 15:14:57'),
('f72afee0-1c3a-4048-9fb7-73a3cb39ce9e', 'user@teste.com', '::1', 1, '2026-11-18 10:41:47'),
('f80c2481-6a37-4b8d-9b8c-fe3b01c60e8f', 'user2@teste.com', '::1', 1, '2026-12-02 10:28:04'),
('f8821109-f122-4b38-9447-ec1b942a3e0a', 'user2@teste.com', '::1', 1, '2026-11-04 18:50:45'),
('fa3f970d-c8ab-4f72-8d27-77a2d9fcc7eb', 'teste.automatico.1792165560@example.com', '::1', 1, '2026-10-16 15:46:01'),
('fb6e2dcc-7b79-4795-886a-5c9e37c6c38c', 'user2@teste.com', '::1', 0, '2026-11-27 18:46:06'),
('fb95b553-285b-4769-aa59-5935aaed2ea1', 'user@teste.com', '::1', 1, '2026-11-04 17:09:53'),
('ffb5a0b4-809e-40b9-88a2-29380ec6d8d5', 'user@teste.com', '::1', 1, '2026-11-04 17:09:39');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` char(36) NOT NULL,
  `nome` varchar(120) NOT NULL,
  `email` varchar(180) NOT NULL,
  `senha_hash` varchar(255) NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `autenticacao_dois_fatores_ativa` tinyint(1) DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `versao_sincronizacao` int(11) DEFAULT 1,
  `status_sincronizacao` enum('pendente','sincronizado','conflito') DEFAULT 'pendente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `senha_hash`, `avatar`, `autenticacao_dois_fatores_ativa`, `criado_em`, `atualizado_em`, `versao_sincronizacao`, `status_sincronizacao`) VALUES
('030910a7-739c-496a-b827-d4488096b5ea', 'QA Yasmin A', 'qa.a@practiceday.test', '$2y$10$dcKv88YY0uL0GDs5I9gAdeMTdEVeLMd.mhxk23oqDyWV3i3vXqnuq', NULL, 0, '2026-12-04 13:44:18', '2026-12-04 13:44:18', 1, 'pendente'),
('2da46502-537e-4968-bcda-fa31131d6292', 'QA Yasmin C', 'qa.c@practiceday.test', '$2y$10$CzqxXnoDr/QUI2QnOM.P0OvUTtgkeTGby6o2UKVdT0.0RWN9dSgIy', NULL, 0, '2026-12-04 13:58:22', '2026-12-04 13:58:22', 1, 'pendente'),
('32b4f6dd-f0f2-4f1c-b382-1329bd659244', 'QA Yasmin B', 'qa.b@practiceday.test', '$2y$10$WvVVLLIRVgltwL4elgWRAuIulx2I3KQluzqC9wkuyWX5wGHforPAa', NULL, 0, '2026-12-04 13:44:23', '2026-12-04 13:44:23', 1, 'pendente'),
('7adbec25-ca85-4746-8b49-e5bf17d612a8', 'QA CT001', 'qa.ct001.20261204@practiceday.test', '$2y$10$oofXhGQn9TGUH6vkJa5hY.VwY7.ZbH5QVXXfgycntF5bx0DTA5TqG', NULL, 0, '2026-12-04 13:54:32', '2026-12-04 13:54:32', 1, 'pendente'),
('7fcd10f0-22a7-403b-98bd-aeb448064f41', 'QA Yasmin D', 'qa.d@practiceday.test', '$2y$10$7JcnbK0GI3ZJDXD2uASuxOMwL7C0YjM.4yEN65chke6/88UHKkGHi', NULL, 0, '2026-12-04 13:58:26', '2026-12-04 13:58:26', 1, 'pendente'),
('837d2a76-7029-46d7-aea9-0885621d04d8', 'Yas', 'yas@gmail.com', '$2y$10$Yfq4nVnA258/14qItTTQPeOqIErT/Dqm4wzEYQPnCbKXgxmCm9KOC', '/2025/practice-day/public/perfil/avatar', 0, '2026-10-16 14:22:26', '2026-10-16 14:23:08', 1, 'pendente'),
('ac8ac2e9-6615-4bc0-916d-bb72beeda6ac', 'QA CT001', 'qa.ct001.1796392746613@practiceday.test', '$2y$10$UpSngWaqOXBkuXLHwI1mDeuJz.TnzY5u0GgAxNUlC80PlLRmfeNBq', NULL, 0, '2026-12-04 13:59:08', '2026-12-04 13:59:08', 1, 'pendente'),
('af90ddc4-217f-4556-87b9-aec1bad3fcbc', 'luiz', 'luiz.g.souza27@aluno.senai.br', '$2y$10$/jORSF9CRjS9SGrv.sCoTuh072w3MKrC8kR5dgGDrglr6Zm8Z6hPO', NULL, 0, '2026-10-23 16:36:26', '2026-10-23 16:36:26', 1, 'pendente'),
('b20f781a-a576-4b91-8f8e-bf9a1446131e', 'Yasmin', 'user2@teste.com', '$2y$10$ppQCvv9hQloewh11kb0H7ehXKgPDWIcXKwnHWTpMpKgb4SeJSTPya', '/2025/practice-day/public/perfil/avatar', 0, '2026-11-04 17:11:37', '2026-12-04 10:35:54', 1, 'pendente'),
('b7d6feaa-3562-41b4-86c4-840aaef3eb6e', 'Audit Theme', 'theme-audit-1793985283334@example.com', '$2y$10$BH0EC8F8Z1yIwGIE2o8n/uympb7m3WsrlrRcb97.DxDho25NZlZjm', NULL, 0, '2026-11-06 17:14:44', '2026-11-06 17:14:44', 1, 'pendente'),
('d3de82d5-ac8c-4d12-b351-5fe32e770a10', 'usuarioteste', 'user@teste.com', '$2y$10$PmRS11eEn5cweh6zT0OMAOdUuTN13tvrNBC2LdA/x6x4xijipNCtW', '/practice-day/public/perfil/avatar', 0, '2026-10-16 18:23:20', '2026-10-21 16:50:38', 1, 'pendente'),
('f8cd37a6-4264-40d6-9d0f-1da84c257c65', 'Aluno Novo', 'aluno.novo@practiceday.com', '$2y$10$5ZYOF5qykzAukq4RIYEDre.xOmdAXZCz5mzoUhgH3eJmiS57Dynzm', NULL, 0, '2026-12-02 16:44:29', '2026-12-02 16:44:29', 1, 'pendente');

-- --------------------------------------------------------

--
-- Estrutura para tabela `versoes_arquivo`
--

CREATE TABLE `versoes_arquivo` (
  `id` char(36) NOT NULL,
  `arquivo_id` char(36) NOT NULL,
  `numero_versao` int(11) NOT NULL,
  `caminho_armazenamento` text NOT NULL,
  `tamanho_bytes` bigint(20) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `widgets_dashboard`
--

CREATE TABLE `widgets_dashboard` (
  `id` char(36) NOT NULL,
  `usuario_id` char(36) NOT NULL,
  `tipo_widget` varchar(80) NOT NULL,
  `visivel` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `widgets_dashboard`
--

INSERT INTO `widgets_dashboard` (`id`, `usuario_id`, `tipo_widget`, `visivel`) VALUES
('0460e96a-c894-453f-8563-c5e15f2e7aa2', '7adbec25-ca85-4746-8b49-e5bf17d612a8', 'arquivos', 1),
('04bf539c-0481-4ae2-856b-5da13aef724e', 'f8cd37a6-4264-40d6-9d0f-1da84c257c65', 'tarefas', 1),
('095a2617-9b35-482e-89c6-c3d139299d00', '837d2a76-7029-46d7-aea9-0885621d04d8', 'disciplinas', 1),
('09a4e2ea-cb62-4cb6-a7ee-06ec09b79136', '7adbec25-ca85-4746-8b49-e5bf17d612a8', 'tarefas', 1),
('09e88a19-5d0b-4882-bc8c-16831c2780cd', '7fcd10f0-22a7-403b-98bd-aeb448064f41', 'resumo', 1),
('183294d1-a526-457d-877a-83ae61f989ec', 'af90ddc4-217f-4556-87b9-aec1bad3fcbc', 'tarefas', 1),
('1bfcf4f3-a139-49ba-827a-885dbde74b82', '837d2a76-7029-46d7-aea9-0885621d04d8', 'arquivos', 1),
('1c39f58f-8619-488d-aef2-be833cfc073f', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'tarefas', 1),
('26610fa3-4131-44a7-8a6f-8d19c5c3afdb', '32b4f6dd-f0f2-4f1c-b382-1329bd659244', 'notas', 1),
('36515278-3185-4646-a69f-f9c1bc121a14', '837d2a76-7029-46d7-aea9-0885621d04d8', 'tarefas', 1),
('3e5bf7bc-e0c8-44ce-9c65-5ab7e84b5f5e', '030910a7-739c-496a-b827-d4488096b5ea', 'resumo', 1),
('42097050-b865-4b76-a238-ede3be2921c4', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'resumo', 1),
('45c8f7a6-d1e2-4a56-b65c-0d9ab033ee38', 'ac8ac2e9-6615-4bc0-916d-bb72beeda6ac', 'notas', 1),
('4a74c005-69c2-49cf-bc6a-c05e838bd8da', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'notas', 1),
('4f328eb4-d0f3-4749-a5bc-6ce6f14b0fc1', 'f8cd37a6-4264-40d6-9d0f-1da84c257c65', 'disciplinas', 1),
('503ced54-5d0a-4014-98a9-8ace9e95052c', '7fcd10f0-22a7-403b-98bd-aeb448064f41', 'disciplinas', 1),
('53dc53d1-c696-493b-bee3-5d946a7c7994', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'arquivos', 1),
('5503116d-03cd-4451-bbc4-221fdc1e4128', 'ac8ac2e9-6615-4bc0-916d-bb72beeda6ac', 'arquivos', 1),
('55182de5-b255-46ed-9bd5-73a4a891d133', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'resumo', 1),
('55cca249-49f8-4f30-8dbb-ab3ca18fa540', '2da46502-537e-4968-bcda-fa31131d6292', 'disciplinas', 0),
('5610788a-36e6-4511-97de-af20a76a5f83', '2da46502-537e-4968-bcda-fa31131d6292', 'resumo', 0),
('5a0ecbe1-130b-4878-a11e-6dbec495a413', '7adbec25-ca85-4746-8b49-e5bf17d612a8', 'notas', 1),
('5eecf9bf-031f-4f92-920d-2c0e92774c22', '7adbec25-ca85-4746-8b49-e5bf17d612a8', 'resumo', 1),
('657dcef1-493f-4f20-b8ab-c3bedeb1e617', '32b4f6dd-f0f2-4f1c-b382-1329bd659244', 'arquivos', 1),
('685b29cc-1eaa-4f39-9554-d32b894c8dc4', '32b4f6dd-f0f2-4f1c-b382-1329bd659244', 'disciplinas', 1),
('6af1a0b9-f840-48d4-b68d-0c24601db6ab', 'ac8ac2e9-6615-4bc0-916d-bb72beeda6ac', 'tarefas', 1),
('6e030f81-e73e-43b7-8d0a-ea51a16523c6', 'b7d6feaa-3562-41b4-86c4-840aaef3eb6e', 'resumo', 1),
('7117df42-be28-4636-85c6-b3c206d5eaf0', 'b7d6feaa-3562-41b4-86c4-840aaef3eb6e', 'disciplinas', 1),
('8152877d-8950-4352-8fc1-87a9e4369ca7', '7fcd10f0-22a7-403b-98bd-aeb448064f41', 'arquivos', 1),
('83317b5d-6bd5-4cb7-ad8f-b99212679b0a', 'af90ddc4-217f-4556-87b9-aec1bad3fcbc', 'arquivos', 1),
('866059d5-30b7-4ecd-b88b-ee0a0979be36', 'af90ddc4-217f-4556-87b9-aec1bad3fcbc', 'resumo', 1),
('89ec283e-b230-4d6d-b9fb-20e878354397', '837d2a76-7029-46d7-aea9-0885621d04d8', 'notas', 1),
('8bb90407-4e8b-48fd-90a0-55ea3d11825e', 'f8cd37a6-4264-40d6-9d0f-1da84c257c65', 'resumo', 1),
('90304bf7-e5fe-4fcf-9f57-15587353e528', '32b4f6dd-f0f2-4f1c-b382-1329bd659244', 'resumo', 1),
('93075e02-632b-4583-8e44-a9121e263f8a', '030910a7-739c-496a-b827-d4488096b5ea', 'notas', 1),
('9dd23aab-ca0d-4b98-a19d-62bdd174a5ca', '2da46502-537e-4968-bcda-fa31131d6292', 'notas', 0),
('9e2a31e8-3d90-4b1d-87ff-43405862d872', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'notas', 1),
('9ee28ce0-9e57-4f87-9aff-dfcb257887da', 'ac8ac2e9-6615-4bc0-916d-bb72beeda6ac', 'disciplinas', 1),
('a3bb8fbe-3d07-4fdd-b390-a797ce5e6731', 'af90ddc4-217f-4556-87b9-aec1bad3fcbc', 'disciplinas', 1),
('a80cde2d-50da-4acc-bdb8-0239e1cc1784', 'b7d6feaa-3562-41b4-86c4-840aaef3eb6e', 'arquivos', 1),
('adaa73de-b953-4f9f-9321-8785624a9153', 'af90ddc4-217f-4556-87b9-aec1bad3fcbc', 'notas', 1),
('afbf8cdf-cfa7-4eb6-9f9b-6204e91a143b', '7fcd10f0-22a7-403b-98bd-aeb448064f41', 'tarefas', 1),
('b879fa56-8680-43c2-9fa9-a2d1e6daf540', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'arquivos', 1),
('b93a6857-6ddb-4b37-a49e-cf5f4eec08fc', 'ac8ac2e9-6615-4bc0-916d-bb72beeda6ac', 'resumo', 1),
('bc5f1ee5-3452-4092-a4d8-359397898497', 'f8cd37a6-4264-40d6-9d0f-1da84c257c65', 'arquivos', 1),
('c258246f-4ced-4a5e-b43c-1cddaaa1999f', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'tarefas', 1),
('c4b14b5c-216e-4fc4-b4fc-b02e06027126', 'b7d6feaa-3562-41b4-86c4-840aaef3eb6e', 'notas', 1),
('c6ec5c0a-6b50-497e-856a-666b509e63e5', '030910a7-739c-496a-b827-d4488096b5ea', 'disciplinas', 1),
('c881246c-f36d-428b-8869-a4c0e97916ee', 'd3de82d5-ac8c-4d12-b351-5fe32e770a10', 'disciplinas', 1),
('c93d79fa-bf3f-44bf-a659-728c0477cf17', '7fcd10f0-22a7-403b-98bd-aeb448064f41', 'notas', 1),
('d82caaee-b34c-41b7-b0aa-458d15f5996e', '2da46502-537e-4968-bcda-fa31131d6292', 'tarefas', 0),
('d9fade28-5040-44ba-8742-7277e5d4c9ab', '030910a7-739c-496a-b827-d4488096b5ea', 'arquivos', 1),
('db150d7b-1e07-4930-818f-77c60aa08a75', '2da46502-537e-4968-bcda-fa31131d6292', 'arquivos', 0),
('dd4e7827-9d87-4a6c-9844-4af6f23355fc', 'f8cd37a6-4264-40d6-9d0f-1da84c257c65', 'notas', 1),
('df6b2f0c-78e5-44f3-a90c-87a317294d18', 'b20f781a-a576-4b91-8f8e-bf9a1446131e', 'disciplinas', 1),
('e2231691-5fe9-4f03-954f-802c0959cb7d', 'b7d6feaa-3562-41b4-86c4-840aaef3eb6e', 'tarefas', 1),
('e42de42f-b16f-4583-bc4e-c5392c9a7137', '837d2a76-7029-46d7-aea9-0885621d04d8', 'resumo', 1),
('e7317517-8d5d-426c-813b-a867877f647e', '030910a7-739c-496a-b827-d4488096b5ea', 'tarefas', 1),
('ef6050b3-17fc-44ec-9a8c-a5e31878ac13', '32b4f6dd-f0f2-4f1c-b382-1329bd659244', 'tarefas', 1),
('f1b9c94f-fbd7-42e1-ac42-b0b3b2f171ab', '7adbec25-ca85-4746-8b49-e5bf17d612a8', 'disciplinas', 1);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `anexos_tarefa`
--
ALTER TABLE `anexos_tarefa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tarefa_id` (`tarefa_id`),
  ADD KEY `arquivo_id` (`arquivo_id`);

--
-- Índices de tabela `anotacoes_leitura`
--
ALTER TABLE `anotacoes_leitura`
  ADD PRIMARY KEY (`id`),
  ADD KEY `destaque_id` (`destaque_id`);

--
-- Índices de tabela `arquivos`
--
ALTER TABLE `arquivos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pasta_id` (`pasta_id`),
  ADD KEY `disciplina_id` (`disciplina_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `arquivos_favoritos`
--
ALTER TABLE `arquivos_favoritos`
  ADD PRIMARY KEY (`usuario_id`,`arquivo_id`),
  ADD KEY `arquivo_id` (`arquivo_id`);

--
-- Índices de tabela `biblioteca`
--
ALTER TABLE `biblioteca`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `arquivo_id` (`arquivo_id`);

--
-- Índices de tabela `blocos_nota`
--
ALTER TABLE `blocos_nota`
  ADD PRIMARY KEY (`id`),
  ADD KEY `nota_id` (`nota_id`);

--
-- Índices de tabela `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `configuracoes_usuario`
--
ALTER TABLE `configuracoes_usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `conteudos_ocr`
--
ALTER TABLE `conteudos_ocr`
  ADD PRIMARY KEY (`id`),
  ADD KEY `arquivo_id` (`arquivo_id`),
  ADD KEY `pagina_digitalizacao_id` (`pagina_digitalizacao_id`);

--
-- Índices de tabela `destaques_leitura`
--
ALTER TABLE `destaques_leitura`
  ADD PRIMARY KEY (`id`),
  ADD KEY `biblioteca_id` (`biblioteca_id`);

--
-- Índices de tabela `digitalizacoes`
--
ALTER TABLE `digitalizacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `disciplina_id` (`disciplina_id`);

--
-- Índices de tabela `disciplinas`
--
ALTER TABLE `disciplinas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `eventos_calendario`
--
ALTER TABLE `eventos_calendario`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `disciplina_id` (`disciplina_id`);

--
-- Índices de tabela `fila_sincronizacao`
--
ALTER TABLE `fila_sincronizacao`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `historico_arquivo`
--
ALTER TABLE `historico_arquivo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `arquivo_id` (`arquivo_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `historico_sincronizacao`
--
ALTER TABLE `historico_sincronizacao`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `lembretes`
--
ALTER TABLE `lembretes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `evento_id` (`evento_id`),
  ADD KEY `tarefa_id` (`tarefa_id`);

--
-- Índices de tabela `listas_checagem_tarefa`
--
ALTER TABLE `listas_checagem_tarefa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tarefa_id` (`tarefa_id`);

--
-- Índices de tabela `lixeira_arquivos`
--
ALTER TABLE `lixeira_arquivos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `arquivo_id` (`arquivo_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `marcadores_livro`
--
ALTER TABLE `marcadores_livro`
  ADD PRIMARY KEY (`id`),
  ADD KEY `biblioteca_id` (`biblioteca_id`);

--
-- Índices de tabela `notas`
--
ALTER TABLE `notas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `disciplina_id` (`disciplina_id`);

--
-- Índices de tabela `paginas_digitalizacao`
--
ALTER TABLE `paginas_digitalizacao`
  ADD PRIMARY KEY (`id`),
  ADD KEY `digitalizacao_id` (`digitalizacao_id`);

--
-- Índices de tabela `pastas`
--
ALTER TABLE `pastas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `disciplina_id` (`disciplina_id`),
  ADD KEY `pasta_pai_id` (`pasta_pai_id`);

--
-- Índices de tabela `permissoes_pasta`
--
ALTER TABLE `permissoes_pasta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pasta_id` (`pasta_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `posicoes_widget`
--
ALTER TABLE `posicoes_widget`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `widget_id` (`widget_id`);

--
-- Índices de tabela `progresso_leitura`
--
ALTER TABLE `progresso_leitura`
  ADD PRIMARY KEY (`id`),
  ADD KEY `biblioteca_id` (`biblioteca_id`);

--
-- Índices de tabela `redefinicoes_senha`
--
ALTER TABLE `redefinicoes_senha`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `registros_auditoria`
--
ALTER TABLE `registros_auditoria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `registros_produtividade`
--
ALTER TABLE `registros_produtividade`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `sessoes_estudo`
--
ALTER TABLE `sessoes_estudo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `disciplina_id` (`disciplina_id`);

--
-- Índices de tabela `sessoes_usuario`
--
ALTER TABLE `sessoes_usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_sessao` (`token_sessao`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `tags_arquivo`
--
ALTER TABLE `tags_arquivo`
  ADD PRIMARY KEY (`arquivo_id`,`tag_id`),
  ADD KEY `tag_id` (`tag_id`);

--
-- Índices de tabela `tarefas`
--
ALTER TABLE `tarefas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `disciplina_id` (`disciplina_id`);

--
-- Índices de tabela `temas_usuario`
--
ALTER TABLE `temas_usuario`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `tentativas_login`
--
ALTER TABLE `tentativas_login`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `versoes_arquivo`
--
ALTER TABLE `versoes_arquivo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `arquivo_id` (`arquivo_id`);

--
-- Índices de tabela `widgets_dashboard`
--
ALTER TABLE `widgets_dashboard`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `anexos_tarefa`
--
ALTER TABLE `anexos_tarefa`
  ADD CONSTRAINT `anexos_tarefa_ibfk_1` FOREIGN KEY (`tarefa_id`) REFERENCES `tarefas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `anexos_tarefa_ibfk_2` FOREIGN KEY (`arquivo_id`) REFERENCES `arquivos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `anotacoes_leitura`
--
ALTER TABLE `anotacoes_leitura`
  ADD CONSTRAINT `anotacoes_leitura_ibfk_1` FOREIGN KEY (`destaque_id`) REFERENCES `destaques_leitura` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `arquivos`
--
ALTER TABLE `arquivos`
  ADD CONSTRAINT `arquivos_ibfk_1` FOREIGN KEY (`pasta_id`) REFERENCES `pastas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `arquivos_ibfk_2` FOREIGN KEY (`disciplina_id`) REFERENCES `disciplinas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `arquivos_ibfk_3` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `arquivos_favoritos`
--
ALTER TABLE `arquivos_favoritos`
  ADD CONSTRAINT `arquivos_favoritos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `arquivos_favoritos_ibfk_2` FOREIGN KEY (`arquivo_id`) REFERENCES `arquivos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `biblioteca`
--
ALTER TABLE `biblioteca`
  ADD CONSTRAINT `biblioteca_ibfk_1` FOREIGN KEY (`arquivo_id`) REFERENCES `arquivos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `blocos_nota`
--
ALTER TABLE `blocos_nota`
  ADD CONSTRAINT `blocos_nota_ibfk_1` FOREIGN KEY (`nota_id`) REFERENCES `notas` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `categorias`
--
ALTER TABLE `categorias`
  ADD CONSTRAINT `categorias_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `configuracoes_usuario`
--
ALTER TABLE `configuracoes_usuario`
  ADD CONSTRAINT `configuracoes_usuario_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `conteudos_ocr`
--
ALTER TABLE `conteudos_ocr`
  ADD CONSTRAINT `conteudos_ocr_ibfk_1` FOREIGN KEY (`arquivo_id`) REFERENCES `arquivos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `conteudos_ocr_ibfk_2` FOREIGN KEY (`pagina_digitalizacao_id`) REFERENCES `paginas_digitalizacao` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `destaques_leitura`
--
ALTER TABLE `destaques_leitura`
  ADD CONSTRAINT `destaques_leitura_ibfk_1` FOREIGN KEY (`biblioteca_id`) REFERENCES `biblioteca` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `digitalizacoes`
--
ALTER TABLE `digitalizacoes`
  ADD CONSTRAINT `digitalizacoes_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `digitalizacoes_ibfk_2` FOREIGN KEY (`disciplina_id`) REFERENCES `disciplinas` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `disciplinas`
--
ALTER TABLE `disciplinas`
  ADD CONSTRAINT `disciplinas_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `eventos_calendario`
--
ALTER TABLE `eventos_calendario`
  ADD CONSTRAINT `eventos_calendario_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `eventos_calendario_ibfk_2` FOREIGN KEY (`disciplina_id`) REFERENCES `disciplinas` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `fila_sincronizacao`
--
ALTER TABLE `fila_sincronizacao`
  ADD CONSTRAINT `fila_sincronizacao_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `historico_arquivo`
--
ALTER TABLE `historico_arquivo`
  ADD CONSTRAINT `historico_arquivo_ibfk_1` FOREIGN KEY (`arquivo_id`) REFERENCES `arquivos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `historico_arquivo_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `historico_sincronizacao`
--
ALTER TABLE `historico_sincronizacao`
  ADD CONSTRAINT `historico_sincronizacao_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `lembretes`
--
ALTER TABLE `lembretes`
  ADD CONSTRAINT `lembretes_ibfk_1` FOREIGN KEY (`evento_id`) REFERENCES `eventos_calendario` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `lembretes_ibfk_2` FOREIGN KEY (`tarefa_id`) REFERENCES `tarefas` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `listas_checagem_tarefa`
--
ALTER TABLE `listas_checagem_tarefa`
  ADD CONSTRAINT `listas_checagem_tarefa_ibfk_1` FOREIGN KEY (`tarefa_id`) REFERENCES `tarefas` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `lixeira_arquivos`
--
ALTER TABLE `lixeira_arquivos`
  ADD CONSTRAINT `lixeira_arquivos_ibfk_1` FOREIGN KEY (`arquivo_id`) REFERENCES `arquivos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `lixeira_arquivos_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `marcadores_livro`
--
ALTER TABLE `marcadores_livro`
  ADD CONSTRAINT `marcadores_livro_ibfk_1` FOREIGN KEY (`biblioteca_id`) REFERENCES `biblioteca` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `notas`
--
ALTER TABLE `notas`
  ADD CONSTRAINT `notas_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notas_ibfk_2` FOREIGN KEY (`disciplina_id`) REFERENCES `disciplinas` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `paginas_digitalizacao`
--
ALTER TABLE `paginas_digitalizacao`
  ADD CONSTRAINT `paginas_digitalizacao_ibfk_1` FOREIGN KEY (`digitalizacao_id`) REFERENCES `digitalizacoes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `pastas`
--
ALTER TABLE `pastas`
  ADD CONSTRAINT `pastas_ibfk_1` FOREIGN KEY (`disciplina_id`) REFERENCES `disciplinas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pastas_ibfk_2` FOREIGN KEY (`pasta_pai_id`) REFERENCES `pastas` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `permissoes_pasta`
--
ALTER TABLE `permissoes_pasta`
  ADD CONSTRAINT `permissoes_pasta_ibfk_1` FOREIGN KEY (`pasta_id`) REFERENCES `pastas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `permissoes_pasta_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `posicoes_widget`
--
ALTER TABLE `posicoes_widget`
  ADD CONSTRAINT `posicoes_widget_ibfk_1` FOREIGN KEY (`widget_id`) REFERENCES `widgets_dashboard` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `progresso_leitura`
--
ALTER TABLE `progresso_leitura`
  ADD CONSTRAINT `progresso_leitura_ibfk_1` FOREIGN KEY (`biblioteca_id`) REFERENCES `biblioteca` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `redefinicoes_senha`
--
ALTER TABLE `redefinicoes_senha`
  ADD CONSTRAINT `redefinicoes_senha_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `registros_auditoria`
--
ALTER TABLE `registros_auditoria`
  ADD CONSTRAINT `registros_auditoria_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `registros_produtividade`
--
ALTER TABLE `registros_produtividade`
  ADD CONSTRAINT `registros_produtividade_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `sessoes_estudo`
--
ALTER TABLE `sessoes_estudo`
  ADD CONSTRAINT `sessoes_estudo_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sessoes_estudo_ibfk_2` FOREIGN KEY (`disciplina_id`) REFERENCES `disciplinas` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `sessoes_usuario`
--
ALTER TABLE `sessoes_usuario`
  ADD CONSTRAINT `sessoes_usuario_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `tags`
--
ALTER TABLE `tags`
  ADD CONSTRAINT `tags_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `tags_arquivo`
--
ALTER TABLE `tags_arquivo`
  ADD CONSTRAINT `tags_arquivo_ibfk_1` FOREIGN KEY (`arquivo_id`) REFERENCES `arquivos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tags_arquivo_ibfk_2` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `tarefas`
--
ALTER TABLE `tarefas`
  ADD CONSTRAINT `tarefas_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tarefas_ibfk_2` FOREIGN KEY (`disciplina_id`) REFERENCES `disciplinas` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `temas_usuario`
--
ALTER TABLE `temas_usuario`
  ADD CONSTRAINT `temas_usuario_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `versoes_arquivo`
--
ALTER TABLE `versoes_arquivo`
  ADD CONSTRAINT `versoes_arquivo_ibfk_1` FOREIGN KEY (`arquivo_id`) REFERENCES `arquivos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `widgets_dashboard`
--
ALTER TABLE `widgets_dashboard`
  ADD CONSTRAINT `widgets_dashboard_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
