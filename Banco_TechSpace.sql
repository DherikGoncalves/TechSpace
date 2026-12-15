-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 15/12/2026 às 06:00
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
-- Banco de dados: `techspace`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `alunos_curso`
--

CREATE TABLE `alunos_curso` (
  `id_aluno` int(11) NOT NULL,
  `id_curso` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `alunos_curso`
--

INSERT INTO `alunos_curso` (`id_aluno`, `id_curso`) VALUES
(104, 6),
(104, 20),
(104, 21),
(114, 6),
(119, 6),
(119, 19),
(121, 6),
(123, 6),
(123, 18),
(123, 19);

-- --------------------------------------------------------

--
-- Estrutura para tabela `atividades`
--

CREATE TABLE `atividades` (
  `id_atividade` int(11) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `descricao` text DEFAULT NULL,
  `id_curso` int(11) NOT NULL,
  `id_professor` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `atividades`
--

INSERT INTO `atividades` (`id_atividade`, `titulo`, `descricao`, `id_curso`, `id_professor`) VALUES
(4, 'teste atividade', 'descrição teste atividade', 7, 104),
(11, '23', '1', 9, 104),
(14, '2', '2', 9, 104),
(16, 'nova atividade titulo', 'descrição opcional', 9, 104),
(17, 'Ceu estrelado', 'Estrelinhas do ceu', 8, 104),
(20, 'atividade', 'descriçao', 12, 104),
(22, 'nova atividade', 'primeira atividade', 13, 104),
(24, 'atividade 1', 'descrição 1', 11, 104),
(25, 'Qual o pokemon que tem o ataque mais forte', 'Descrição atividade', 11, 104),
(26, 'Titulo 1', 'Alternativa 1', 11, 104),
(29, 'Primeira atividade sobre C#', 'Verificando resultados do aprendisado dos documentos iniciais.', 6, 104),
(30, 'Segunda atividade de C#', 'Se baseie no segundo conteudo fixado.', 6, 104),
(31, 'Conceito basico de UX Design', '', 20, 104);

-- --------------------------------------------------------

--
-- Estrutura para tabela `categorias_curso`
--

CREATE TABLE `categorias_curso` (
  `id_categoria` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `categorias_curso`
--

INSERT INTO `categorias_curso` (`id_categoria`, `nome`) VALUES
(1, 'Programação'),
(2, 'Banco de Dados'),
(3, 'Redes de Computadores'),
(4, 'Desenvolvimento Web'),
(5, 'Desenvolvimento Mobile'),
(6, 'Inteligência Artificial'),
(7, 'Banco de Dados'),
(8, 'Engenharia de Software'),
(9, 'Redes de Computadores'),
(10, 'Cibersegurança'),
(11, 'Sistemas Embarcados'),
(12, 'Ciência de Dados'),
(13, 'Programação Orientada a Objetos'),
(14, 'Arquitetura de Sistemas'),
(15, 'Computação em Nuvem'),
(16, 'UI/UX Design'),
(17, 'DevOps'),
(18, 'Automação e IoT');

-- --------------------------------------------------------

--
-- Estrutura para tabela `certificados`
--

CREATE TABLE `certificados` (
  `id_certificado` int(11) NOT NULL,
  `id_aluno` int(11) NOT NULL,
  `id_curso` int(11) NOT NULL,
  `versao_curso` int(11) NOT NULL DEFAULT 1,
  `data_conclusao` datetime DEFAULT current_timestamp(),
  `codigo_validacao` char(36) NOT NULL,
  `link_pdf` varchar(255) DEFAULT NULL,
  `carga_horaria` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `certificados`
--

INSERT INTO `certificados` (`id_certificado`, `id_aluno`, `id_curso`, `versao_curso`, `data_conclusao`, `codigo_validacao`, `link_pdf`, `carga_horaria`) VALUES
(1, 104, 6, 0, '2026-07-13 14:17:34', '56edad6dd669f847e33b3c7210e923b0', NULL, 140),
(11, 104, 6, 1, '2026-09-24 21:12:20', 'c65a5b44-b875-11f1-bc2c-f4b5200dfd82', NULL, 140),
(19, 104, 6, 9, '2026-11-03 23:36:10', '7ed866f7-d7f8-11f1-ba30-f4b5200dfd82', NULL, 330),
(21, 104, 6, 10, '2026-11-06 13:52:46', '7e591363-da02-11f1-bbaa-f4b5200dfd82', NULL, 330),
(23, 116, 6, 10, '2026-11-10 23:43:43', 'b5eef1d8-dd79-11f1-ace7-f4b5200dfd82', NULL, 330),
(24, 121, 6, 29, '2026-11-12 02:32:48', '7ef61bbc-de5a-11f1-804b-f4b5200dfd82', NULL, 340),
(25, 104, 21, 7, '2026-11-12 02:39:20', '68d8e48f-de5b-11f1-804b-f4b5200dfd82', NULL, 70),
(26, 123, 6, 29, '2026-11-15 18:45:21', 'db951df8-e13d-11f1-847a-f4b5200dfd82', NULL, 340),
(27, 104, 6, 29, '2026-11-20 18:41:39', '2b027411-e52b-11f1-8fc9-f4b5200dfd82', NULL, 340),
(28, 104, 20, 3, '2026-12-03 23:49:44', '5c4c9035-ef8d-11f1-bacd-f4b5200dfd82', NULL, 10),
(29, 104, 21, 12, '2026-12-04 01:42:22', '18ac0c3f-ef9d-11f1-bacd-f4b5200dfd82', NULL, 70);

-- --------------------------------------------------------

--
-- Estrutura para tabela `conteudos`
--

CREATE TABLE `conteudos` (
  `id_conteudo` int(11) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `link` text NOT NULL,
  `tipo` enum('video','pdf','documento','apresentacao','outro') DEFAULT 'outro',
  `id_curso` int(11) NOT NULL,
  `data_postagem` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `conteudos`
--

INSERT INTO `conteudos` (`id_conteudo`, `titulo`, `link`, `tipo`, `id_curso`, `data_postagem`) VALUES
(24, 'Início de C#', 'https://learn.microsoft.com/pt-br/dotnet/csharp/tour-of-csharp/tips-for-java-developers', 'documento', 6, '2026-11-12 04:11:10'),
(25, 'C# em 21 Minutos: Guia Completo do Zero para Iniciantes', 'https://youtu.be/K_3Bq_ZfJmo?si=ChZ7myG5o3Q7OtX7', 'video', 6, '2026-11-12 04:12:02'),
(26, 'PDF arquivo C# E .NET – GUIA DO DESENVOLVEDOR', 'http://www.etelg.com.br/paginaete/downloads/informatica/apostila2.pdf', 'pdf', 6, '2026-11-12 04:17:49'),
(27, 'Apresentação do Curso de C#', 'https://www.youtube.com/watch?v=PI__DD-dQXg', 'apresentacao', 6, '2026-11-12 04:19:29'),
(28, '“Hello World” PDF Example:', 'https://dev.to/allen_yang_f905170c5a197b/complete-guide-to-pdf-generation-in-c-3nl7', 'outro', 6, '2026-11-12 04:20:42'),
(29, 'Oque é CSS?', 'https://youtu.be/fbgWJLFlAJA?si=6lQ76p463wVnP-iD', 'video', 19, '2026-11-12 05:08:10'),
(30, 'Aula 02 - CSS Interno', 'Aula 02 - CSS Interno', 'video', 19, '2026-11-12 05:09:17'),
(31, 'Novo conteúdo 2', 'link do material 2', 'pdf', 21, '2026-11-12 05:37:21');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cursos`
--

CREATE TABLE `cursos` (
  `id_curso` int(11) NOT NULL,
  `nome` varchar(150) NOT NULL,
  `descricao` text DEFAULT NULL,
  `imagem_url` varchar(255) DEFAULT NULL,
  `num_alunos` int(11) DEFAULT 0,
  `id_professor` int(11) NOT NULL,
  `versao_curso` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `cursos`
--

INSERT INTO `cursos` (`id_curso`, `nome`, `descricao`, `imagem_url`, `num_alunos`, `id_professor`, `versao_curso`) VALUES
(6, 'Inicio de C#', 'Curso inicial de C#', 'uploads/cursos/curso_6af53bd5c283f2.24737599.png', 6, 104, 29),
(18, 'Introdução a programação', 'Início básico de programação', NULL, 1, 104, 1),
(19, 'Curso de CSS', 'Inicio de padronização visual.', 'uploads/cursos/curso_6af5494d17ee64.06833890.png', 2, 104, 3),
(20, 'UX design\'', 'Um curso basico de UX design', 'uploads/cursos/curso_6af54ba9c56f45.55219208.jpg', 1, 104, 3),
(21, 'Novo curso de MYSQL', 'Inicio Rápido', 'uploads/cursos/curso_6af55071b23536.75815257.png', 1, 104, 13);

-- --------------------------------------------------------

--
-- Estrutura para tabela `curso_categorias`
--

CREATE TABLE `curso_categorias` (
  `id_curso` int(11) NOT NULL,
  `id_categoria` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `curso_categorias`
--

INSERT INTO `curso_categorias` (`id_curso`, `id_categoria`) VALUES
(6, 1),
(6, 8),
(6, 13),
(6, 14),
(18, 1),
(19, 1),
(19, 14),
(20, 16),
(21, 1),
(21, 4);

-- --------------------------------------------------------

--
-- Estrutura para tabela `links_professor`
--

CREATE TABLE `links_professor` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `titulo` varchar(255) DEFAULT NULL,
  `url` text NOT NULL,
  `tipo` varchar(50) DEFAULT 'certificado',
  `data_adicionado` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `links_professor`
--

INSERT INTO `links_professor` (`id`, `id_usuario`, `titulo`, `url`, `tipo`, `data_adicionado`) VALUES
(10, 117, NULL, 'https://youtube.com/shorts/TTaapVDGwpI?si=SAgpKvbRMyzUEXlF', 'Currículo', '2026-11-12 02:03:52'),
(11, 117, NULL, 'https://youtu.be/vKg3PG0B5Rw?si=hfONZkfnxAcuVw5w', 'Currículo', '2026-11-12 02:03:52'),
(12, 104, NULL, 'https://guia.dev/pt/pillars/software-architecture/technical-documentation.html', 'Certificado', '2026-11-12 04:05:45'),
(13, 104, NULL, 'https://docs.ufpr.br/~marianakleina/Apostila_R.pdf', 'Outros', '2026-11-12 04:06:07'),
(14, 104, NULL, 'https://docs.ufpr.br/~marianakleina/Apostila_R.pdf', 'Currículo', '2026-11-12 04:07:13');

-- --------------------------------------------------------

--
-- Estrutura para tabela `progresso_conteudo`
--

CREATE TABLE `progresso_conteudo` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_conteudo` int(11) NOT NULL,
  `concluido` tinyint(1) DEFAULT 1,
  `data_conclusao` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `progresso_conteudo`
--

INSERT INTO `progresso_conteudo` (`id`, `id_usuario`, `id_conteudo`, `concluido`, `data_conclusao`) VALUES
(1, 104, 2, 1, '2026-05-31 17:04:26'),
(2, 104, 3, 1, '2026-05-31 18:14:48'),
(5, 104, 4, 1, '2026-07-13 14:18:13'),
(7, 104, 6, 1, '2026-08-19 15:28:26'),
(8, 104, 7, 1, '2026-08-20 16:40:08'),
(9, 104, 9, 1, '2026-08-24 15:02:48'),
(10, 104, 10, 1, '2026-08-31 17:14:29'),
(11, 104, 12, 1, '2026-09-09 12:34:22'),
(12, 112, 12, 1, '2026-09-10 23:31:06'),
(13, 113, 4, 1, '2026-09-30 21:20:38'),
(14, 113, 6, 1, '2026-09-30 21:20:44'),
(17, 104, 22, 1, '2026-11-02 18:35:05'),
(18, 104, 15, 1, '2026-11-02 18:39:36'),
(19, 104, 16, 1, '2026-11-02 18:39:37'),
(20, 104, 17, 1, '2026-11-02 18:39:38'),
(21, 104, 18, 1, '2026-11-02 18:39:39'),
(22, 104, 19, 1, '2026-11-02 18:39:40'),
(24, 104, 14, 1, '2026-11-03 23:36:08'),
(25, 104, 20, 1, '2026-11-03 23:36:09'),
(26, 104, 21, 1, '2026-11-03 23:36:10'),
(27, 104, 23, 1, '2026-11-03 23:36:26'),
(42, 116, 2, 1, '2026-11-10 23:41:56'),
(43, 116, 3, 1, '2026-11-10 23:42:01'),
(44, 116, 14, 1, '2026-11-10 23:42:03'),
(45, 116, 21, 1, '2026-11-10 23:42:06'),
(46, 116, 20, 1, '2026-11-10 23:42:06'),
(47, 121, 24, 1, '2026-11-12 02:31:22'),
(48, 121, 25, 1, '2026-11-12 02:31:27'),
(49, 121, 26, 1, '2026-11-12 02:31:34'),
(50, 121, 27, 1, '2026-11-12 02:31:44'),
(51, 121, 28, 1, '2026-11-12 02:31:50'),
(52, 104, 31, 1, '2026-11-12 02:39:20'),
(53, 123, 24, 1, '2026-11-12 23:28:23'),
(54, 123, 25, 1, '2026-11-12 23:28:27'),
(55, 123, 26, 1, '2026-11-12 23:28:28'),
(56, 123, 27, 1, '2026-11-12 23:28:31'),
(57, 123, 28, 1, '2026-11-12 23:28:32'),
(58, 104, 24, 1, '2026-11-15 21:05:50'),
(59, 104, 25, 1, '2026-11-20 18:40:59'),
(60, 104, 26, 1, '2026-11-20 18:41:00'),
(61, 104, 27, 1, '2026-11-20 18:41:02'),
(62, 104, 28, 1, '2026-11-20 18:41:03'),
(63, 104, 32, 1, '2026-12-04 00:05:04');

-- --------------------------------------------------------

--
-- Estrutura para tabela `questoes`
--

CREATE TABLE `questoes` (
  `id_questao` int(11) NOT NULL,
  `enunciado` text NOT NULL,
  `alternativa_a` varchar(255) NOT NULL,
  `alternativa_b` varchar(255) NOT NULL,
  `alternativa_c` varchar(255) NOT NULL,
  `alternativa_d` varchar(255) NOT NULL,
  `resposta_correta` enum('a','b','c','d') NOT NULL,
  `id_atividade` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `questoes`
--

INSERT INTO `questoes` (`id_questao`, `enunciado`, `alternativa_a`, `alternativa_b`, `alternativa_c`, `alternativa_d`, `resposta_correta`, `id_atividade`) VALUES
(5, 'teste enunciado questão', 'a', 'b', 'c', 'd cu', 'd', 4),
(6, 'teste enunciado 2', 'A', 'b', 'c', 'd penis', 'd', 4),
(17, '22', 'a', 'b', 'c', 'd', 'a', 11),
(18, '3', 'a', 'b', 'c', 'd', 'c', 11),
(21, '2', '2', '2', '2', '2', 'd', 14),
(23, 'enunciado', 'a', 'b', 'c', 'd alternativa', 'd', 16),
(24, 'Qual constelaçao as 3 marias fazem parte', 'cruzeiro do sul', 'virginia', 'cinturao de orion', 'sol', 'c', 17),
(27, 'a', 'a', 'a', 'a', 'a', 'a', 20),
(29, 'primeira questão', 'a', 'b', 'c', 'd correta', 'd', 22),
(31, 'enunciado 1', 'a', 'b', 'c', 'd', 'a', 24),
(32, 'Qual o pokemon que tem o ataque mais forte', 'lucario', 'pikachu', 'raykuaza', 'ratata', 'c', 25),
(33, 'Nova atividade', 'alternativa 1', 'alternativa 2', 'alternativa 3', 'alternativa 4', 'a', 26),
(37, '1. Qual é a forma correta de declarar uma variável inteira em C#?', 'A) int numero = \"10\";', 'B) int numero = 10;', 'C) integer numero = 10;', 'D) var numero = \"dez\";', 'b', 29),
(38, '2. Qual comando é usado para exibir texto no console em C#?', 'Console.WriteLine(\"Olá\");', 'print(\"Olá\");', 'System.out.println(\"Olá\");', 'echo(\"Olá\");', 'a', 29),
(39, '1. Qual será a saída do código abaixo?\n\nint a = 5;\nint b = 3;\nint c = a++ + ++b;\nConsole.WriteLine(c);', '8', '9', '10', '11', 'c', 30),
(40, '2. Qual opção representa corretamente um método que retorna a soma de dois números?', 'void Soma(int x, int y) {\n    return x + y;\n}', 'int Soma(int x, int y) {\n    return x + y;\n}', 'string Soma(int x, int y) {\n    return x + y;\n}', 'string Soma(int x, int y) {\n    return x + y;\n}', 'b', 30),
(41, 'Qual princípio de UX Design está diretamente relacionado a reduzir o esforço mental do usuário ao interagir com uma interface?', 'Consistência – manter padrões visuais e funcionais iguais em toda a interface.', 'Carga Cognitiva – minimizar a quantidade de informações e ações necessárias para completar uma tarefa.', 'Feedback – fornecer respostas claras e imediatas às ações do usuário.', 'Todas as anteriores.', 'b', 31);

-- --------------------------------------------------------

--
-- Estrutura para tabela `reset_tokens`
--

CREATE TABLE `reset_tokens` (
  `id` int(11) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `token` varchar(255) DEFAULT NULL,
  `expiracao` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `reset_tokens`
--

INSERT INTO `reset_tokens` (`id`, `email`, `token`, `expiracao`) VALUES
(1, 'dherikeduardo@gmail.com', '17a22e1c2ca3c796c1f77d1fc458063c', '2026-04-06 21:48:09'),
(2, 'dherikeduardo@gmail.com', 'e5d298b415f8cfdf5c9f41ef4cdd7361', '2026-04-06 21:48:47'),
(3, 'dherikeduardo@gmail.com', 'e1df29e88fb954ecb458a6f3f8ef82a2', '2026-04-06 22:23:23'),
(4, 'dherikeduardo@gmail.com', 'b0a6afd0e9b91fd8ef94b51690a1a408', '2026-04-10 20:52:43'),
(5, 'dherikeduardo@gmail.com', 'e1ae5463f77eae2efc98bc5443559a3b', '2026-04-10 20:58:20'),
(7, 'dherikeduardo@gmail.com', '1efd2167fc34cece3b1a15423f628656', '2026-07-08 23:33:01'),
(8, 'dherikeduardo@gmail.com', 'ad94fc1dbbd5aa79b5c250962e7dd51c', '2026-07-08 23:34:20'),
(9, 'dherikeduardo@gmail.com', '378da3de4ea9982e1f6dd539080e04b0', '2026-11-12 07:28:58'),
(10, 'eduardo2005luciano@gmail.com', '34de70ceb466066a11a3b309c309de02', '2026-11-13 01:20:17'),
(12, 'dherikeduardo@gmail.com', 'a17b44428129997eafe9e81d588dfa08', '2026-12-04 04:47:47');

-- --------------------------------------------------------

--
-- Estrutura para tabela `respostas_aluno`
--

CREATE TABLE `respostas_aluno` (
  `id_resposta` int(11) NOT NULL,
  `id_aluno` int(11) NOT NULL,
  `id_atividade` int(11) NOT NULL,
  `id_questao` int(11) NOT NULL,
  `resposta_marcada` text DEFAULT NULL,
  `correta` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `respostas_aluno`
--

INSERT INTO `respostas_aluno` (`id_resposta`, `id_aluno`, `id_atividade`, `id_questao`, `resposta_marcada`, `correta`) VALUES
(32, 104, 0, 9, 'b', 1),
(48, 104, 0, 6, 'd', 1),
(49, 104, 0, 5, 'd', 1),
(54, 104, 0, 21, 'd', 1),
(55, 104, 0, 23, 'd', 1),
(67, 104, 0, 22, 'c', 1),
(70, 104, 0, 24, 'c', 1),
(87, 104, 0, 20, 'a', 1),
(89, 104, 0, 25, 'd', 1),
(108, 104, 0, 17, 'a', 1),
(109, 104, 0, 18, 'c', 1),
(110, 104, 0, 26, 'd', 1),
(111, 104, 20, 27, 'a', 1),
(113, 104, 22, 29, 'd', 1),
(114, 112, 22, 29, 'd', 1),
(115, 104, 21, 28, 'b', 1),
(116, 104, 23, 30, 'a', 1),
(118, 113, 13, 20, 'a', 1),
(120, 113, 18, 25, 'd', 1),
(121, 113, 19, 26, 'd', 1),
(122, 113, 16, 23, 'd', 1),
(127, 113, 14, 21, 'd', 1),
(128, 113, 11, 18, 'c', 1),
(129, 113, 11, 17, 'a', 1),
(132, 104, 15, 22, 'c', 1),
(142, 104, 17, 24, 'c', 1),
(146, 104, 24, 31, 'a', 1),
(148, 104, 25, 32, 'c', 1),
(150, 104, 26, 33, 'a', 1),
(157, 104, 14, 21, 'd', 1),
(160, 104, 16, 23, 'd', 1),
(161, 104, 27, 34, 'a', 1),
(162, 104, 27, 35, 'd', 0),
(173, 104, 11, 17, 'a', 1),
(174, 104, 11, 18, 'b', 0),
(175, 104, 28, 36, 'a', 1),
(178, 116, 7, 9, 'b', 1),
(179, 116, 28, 36, 'a', 1),
(180, 116, 15, 22, 'c', 1),
(189, 121, 29, 37, 'b', 1),
(190, 121, 29, 38, 'a', 1),
(199, 121, 30, 39, 'b', 0),
(200, 121, 30, 40, 'b', 1),
(204, 123, 30, 39, 'c', 1),
(205, 123, 30, 40, 'b', 1),
(210, 123, 29, 37, 'b', 1),
(211, 123, 29, 38, 'a', 1),
(215, 104, 32, 42, 'c', 1),
(220, 104, 30, 39, 'c', 1),
(221, 104, 30, 40, 'b', 1),
(222, 104, 29, 37, 'a', 0),
(223, 104, 29, 38, 'a', 1),
(225, 104, 31, 41, 'b', 1),
(226, 104, 34, 44, 'a', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `resultados_atividade`
--

CREATE TABLE `resultados_atividade` (
  `id_resultado` int(11) NOT NULL,
  `id_aluno` int(11) NOT NULL,
  `id_atividade` int(11) NOT NULL,
  `acertos` int(11) DEFAULT 0,
  `total_questoes` int(11) DEFAULT 0,
  `nota` decimal(5,2) DEFAULT 0.00,
  `concluida` tinyint(1) DEFAULT 1,
  `data_realizacao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `resultados_atividade`
--

INSERT INTO `resultados_atividade` (`id_resultado`, `id_aluno`, `id_atividade`, `acertos`, `total_questoes`, `nota`, `concluida`, `data_realizacao`) VALUES
(29, 104, 7, 1, 1, 10.00, 1, '2026-05-26 21:46:27'),
(41, 104, 4, 2, 2, 10.00, 1, '2026-05-27 20:19:14'),
(79, 104, 13, 1, 1, 10.00, 1, '2026-08-19 19:25:40'),
(81, 104, 18, 1, 1, 10.00, 1, '2026-08-19 19:25:59'),
(92, 104, 19, 1, 1, 10.00, 1, '2026-08-20 19:40:22'),
(93, 104, 20, 1, 1, 10.00, 1, '2026-08-31 20:14:36'),
(95, 104, 22, 1, 1, 10.00, 1, '2026-09-09 15:34:40'),
(96, 112, 22, 1, 1, 10.00, 1, '2026-09-11 02:31:11'),
(97, 104, 21, 1, 1, 10.00, 1, '2026-09-24 23:37:18'),
(98, 104, 23, 1, 1, 10.00, 1, '2026-09-25 00:13:16'),
(100, 113, 13, 1, 1, 10.00, 1, '2026-10-01 00:20:16'),
(102, 113, 18, 1, 1, 10.00, 1, '2026-10-01 00:20:22'),
(103, 113, 19, 1, 1, 10.00, 1, '2026-10-01 00:20:26'),
(104, 113, 16, 1, 1, 10.00, 1, '2026-10-01 00:21:41'),
(108, 113, 14, 1, 1, 10.00, 1, '2026-10-01 00:22:00'),
(109, 113, 11, 2, 2, 10.00, 1, '2026-10-01 00:22:08'),
(112, 104, 15, 1, 1, 10.00, 1, '2026-10-27 01:02:04'),
(119, 104, 17, 1, 1, 10.00, 1, '2026-10-29 18:35:11'),
(123, 104, 24, 1, 1, 10.00, 1, '2026-11-02 21:39:47'),
(125, 104, 25, 1, 1, 10.00, 1, '2026-11-03 00:05:37'),
(127, 104, 26, 1, 1, 10.00, 1, '2026-11-03 17:53:25'),
(134, 104, 14, 1, 1, 10.00, 1, '2026-11-03 21:46:20'),
(137, 104, 16, 1, 1, 10.00, 1, '2026-11-03 21:46:27'),
(138, 104, 27, 1, 2, 5.00, 1, '2026-11-03 21:47:52'),
(145, 104, 11, 1, 2, 5.00, 1, '2026-11-04 02:37:55'),
(146, 104, 28, 1, 1, 10.00, 1, '2026-11-08 00:28:33'),
(149, 116, 7, 1, 1, 10.00, 1, '2026-11-11 02:42:27'),
(150, 116, 28, 1, 1, 10.00, 1, '2026-11-11 02:42:43'),
(151, 116, 15, 1, 1, 10.00, 1, '2026-11-11 02:43:43'),
(156, 121, 29, 2, 2, 10.00, 1, '2026-11-12 05:32:40'),
(161, 121, 30, 1, 2, 5.00, 1, '2026-11-12 05:33:25'),
(164, 123, 30, 2, 2, 10.00, 1, '2026-11-15 21:45:09'),
(167, 123, 29, 2, 2, 10.00, 1, '2026-11-15 21:45:34'),
(171, 104, 32, 1, 1, 10.00, 1, '2026-11-15 23:13:20'),
(174, 104, 30, 2, 2, 10.00, 1, '2026-11-20 21:41:26'),
(175, 104, 29, 1, 2, 5.00, 1, '2026-11-20 21:41:39'),
(177, 104, 31, 1, 1, 10.00, 1, '2026-12-04 02:49:44'),
(178, 104, 34, 1, 1, 10.00, 1, '2026-12-04 04:42:22');

-- --------------------------------------------------------

--
-- Estrutura para tabela `resultados_gerais`
--

CREATE TABLE `resultados_gerais` (
  `id_resultado` int(11) NOT NULL,
  `id_aluno` int(11) NOT NULL,
  `id_curso` int(11) NOT NULL,
  `media_final` decimal(5,2) NOT NULL,
  `ultima_atualizacao` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `cpf` char(11) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `tipo_usuario` enum('aluno','professor','admin') NOT NULL,
  `aprovado` tinyint(1) DEFAULT 0,
  `data_cadastro` datetime DEFAULT current_timestamp(),
  `foto_perfil` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nome`, `cpf`, `telefone`, `email`, `senha`, `tipo_usuario`, `aprovado`, `data_cadastro`, `foto_perfil`) VALUES
(104, 'Dherik Eduardo de Souza Gonçalves', '45781236856', '18996927333', 'Dherikeduardo@gmail.com', '$2y$10$BQE1EBtxbEhphFl7EElLYevptO9X7t3.Lad9.RPKy9lZ2lcri0eGy', 'professor', 1, '2025-10-27 15:25:00', 'uploads/professores/6b122e3a41ea0_foto_perfil_1796353692571.jpg'),
(113, 'Dherik Eduardo de Souza Gonçalves', '45781236857', '18996927333', 'dherikgoncalves207@gmail.com', '$2y$10$5WmKMT.x7oMmUmWT7bPRSOLlrGa4h2KvypJC6AOOPBjVcJdimj96.', 'professor', 1, '2026-09-30 20:19:21', NULL),
(114, 'aluno 1', '11111111111', '18996927333', 'aluno1@techspace.com', '$2y$10$0fLINyeq5z.h9zSVaBaTluDqqOr62ouGohbvDqWAWSru5Jt6aLb9W', 'aluno', 0, '2026-11-08 21:51:02', NULL),
(115, 'Administrador 01', '00000000000', '00000000000', 'Admin@techspace.com', '$2y$10$5VwYLvC0NYjJsP0bt8HzIeswAxHCsIl3IMcR3tOIksuFIzbtEvh2K', 'admin', 0, '2026-11-10 21:21:31', NULL),
(116, 'Raíssa Enita Dias', '48638349858', '18991483107', 'RaissaEnitaDias@gmail.com', '$2y$10$2NAgCpWqDUUoaapnemAylebsQbnLSqLck9uTnB6kDyDVJhCMOLZVu', 'aluno', 0, '2026-11-10 23:39:58', 'uploads/professores/6af3d5cbe2771_foto_perfil_1794364934683.jpg'),
(117, 'Rafael Fernandes da Silva', '18181818181', '18181818181', 'RafaelF@gmail.com', '$2y$10$SMLeKCnsZ07OVCNV6.CLveY/LcXnYsyNehTRZj98TSqMu7MRkfPh2', 'professor', 0, '2026-11-11 22:16:20', 'uploads/professores/6af51e324192b_9c996ca92a001d6b570727cc12727c4d.jpg'),
(119, 'Aluno 2', '22222222222', '22222222222', 'Aluno2@techspace.com', '$2y$10$zhnz3qcxu4WypVgtNEzjnOjuchTtrR8MOVBZ1epTyhdkBEwR1ocZe', 'aluno', 0, '2026-11-12 02:24:31', 'uploads/professores/6af54de317990_foto_perfil_1794461216678.jpg'),
(120, 'Professor 3', '33333333333', '33333333333', 'Professor3@gmail.com', '$2y$10$JS/m9Qgh2o9GrRkVGlCEoOnh0joNISqGy3Se99j1Y2bkHe9vyc8He', 'professor', 0, '2026-11-12 02:25:40', NULL),
(121, 'Aluno 4', '44444444444', '44444444444', 'Aluno4@gmail.com', '$2y$10$9gLbXkQNVSp4Xgf.NtoJduCbtwMCGAXd1T5oragbFAS1TCuAAzd.a', 'aluno', 0, '2026-11-12 02:28:43', 'uploads/professores/6af5500c4b0a1_foto_perfil_1794461769878.jpg'),
(122, 'Eduardo Luciano', '56176936801', '18996403917', 'eduardo2005luciano@gmail.com', '$2y$10$UoEllweYCL32z3G3XAI.DeBAMXg2D.4YLR7XLZFOPJqrnjn.PHESq', 'professor', 0, '2026-11-12 20:20:08', NULL),
(123, '1', '96868646464', '49768686860', '1@gmail.com', '$2y$10$AquT5UtpnNiIgR5KuiFpFO0Z2dzV8PRb9xt/iA0AmO3UWQwqzwjDi', 'aluno', 0, '2026-11-12 22:53:57', NULL);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `alunos_curso`
--
ALTER TABLE `alunos_curso`
  ADD PRIMARY KEY (`id_aluno`,`id_curso`),
  ADD KEY `id_curso` (`id_curso`);

--
-- Índices de tabela `atividades`
--
ALTER TABLE `atividades`
  ADD PRIMARY KEY (`id_atividade`),
  ADD KEY `id_professor` (`id_professor`);

--
-- Índices de tabela `categorias_curso`
--
ALTER TABLE `categorias_curso`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Índices de tabela `certificados`
--
ALTER TABLE `certificados`
  ADD PRIMARY KEY (`id_certificado`),
  ADD UNIQUE KEY `codigo_validacao` (`codigo_validacao`),
  ADD KEY `id_aluno` (`id_aluno`),
  ADD KEY `id_curso` (`id_curso`),
  ADD KEY `idx_certificado_aluno_curso` (`id_aluno`,`id_curso`);

--
-- Índices de tabela `conteudos`
--
ALTER TABLE `conteudos`
  ADD PRIMARY KEY (`id_conteudo`),
  ADD KEY `id_curso` (`id_curso`);

--
-- Índices de tabela `cursos`
--
ALTER TABLE `cursos`
  ADD PRIMARY KEY (`id_curso`),
  ADD KEY `id_professor` (`id_professor`);

--
-- Índices de tabela `curso_categorias`
--
ALTER TABLE `curso_categorias`
  ADD PRIMARY KEY (`id_curso`,`id_categoria`),
  ADD KEY `id_categoria` (`id_categoria`);

--
-- Índices de tabela `links_professor`
--
ALTER TABLE `links_professor`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_links_professor_usuario` (`id_usuario`);

--
-- Índices de tabela `progresso_conteudo`
--
ALTER TABLE `progresso_conteudo`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_usuario_conteudo` (`id_usuario`,`id_conteudo`),
  ADD UNIQUE KEY `uq_usuario_conteudo` (`id_usuario`,`id_conteudo`);

--
-- Índices de tabela `questoes`
--
ALTER TABLE `questoes`
  ADD PRIMARY KEY (`id_questao`),
  ADD KEY `id_atividade` (`id_atividade`);

--
-- Índices de tabela `reset_tokens`
--
ALTER TABLE `reset_tokens`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `respostas_aluno`
--
ALTER TABLE `respostas_aluno`
  ADD PRIMARY KEY (`id_resposta`);

--
-- Índices de tabela `resultados_atividade`
--
ALTER TABLE `resultados_atividade`
  ADD PRIMARY KEY (`id_resultado`);

--
-- Índices de tabela `resultados_gerais`
--
ALTER TABLE `resultados_gerais`
  ADD PRIMARY KEY (`id_resultado`),
  ADD KEY `id_aluno` (`id_aluno`),
  ADD KEY `fk_resultados_curso` (`id_curso`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `cpf` (`cpf`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `atividades`
--
ALTER TABLE `atividades`
  MODIFY `id_atividade` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT de tabela `categorias_curso`
--
ALTER TABLE `categorias_curso`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de tabela `certificados`
--
ALTER TABLE `certificados`
  MODIFY `id_certificado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT de tabela `conteudos`
--
ALTER TABLE `conteudos`
  MODIFY `id_conteudo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de tabela `cursos`
--
ALTER TABLE `cursos`
  MODIFY `id_curso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de tabela `links_professor`
--
ALTER TABLE `links_professor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de tabela `progresso_conteudo`
--
ALTER TABLE `progresso_conteudo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT de tabela `questoes`
--
ALTER TABLE `questoes`
  MODIFY `id_questao` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT de tabela `reset_tokens`
--
ALTER TABLE `reset_tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de tabela `respostas_aluno`
--
ALTER TABLE `respostas_aluno`
  MODIFY `id_resposta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=227;

--
-- AUTO_INCREMENT de tabela `resultados_atividade`
--
ALTER TABLE `resultados_atividade`
  MODIFY `id_resultado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=179;

--
-- AUTO_INCREMENT de tabela `resultados_gerais`
--
ALTER TABLE `resultados_gerais`
  MODIFY `id_resultado` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=124;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `alunos_curso`
--
ALTER TABLE `alunos_curso`
  ADD CONSTRAINT `alunos_curso_ibfk_1` FOREIGN KEY (`id_aluno`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `alunos_curso_ibfk_2` FOREIGN KEY (`id_curso`) REFERENCES `cursos` (`id_curso`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `atividades`
--
ALTER TABLE `atividades`
  ADD CONSTRAINT `atividades_ibfk_1` FOREIGN KEY (`id_professor`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `certificados`
--
ALTER TABLE `certificados`
  ADD CONSTRAINT `certificados_ibfk_1` FOREIGN KEY (`id_aluno`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `certificados_ibfk_2` FOREIGN KEY (`id_curso`) REFERENCES `cursos` (`id_curso`) ON DELETE CASCADE;

--
-- Restrições para tabelas `conteudos`
--
ALTER TABLE `conteudos`
  ADD CONSTRAINT `conteudos_ibfk_1` FOREIGN KEY (`id_curso`) REFERENCES `cursos` (`id_curso`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `cursos`
--
ALTER TABLE `cursos`
  ADD CONSTRAINT `cursos_ibfk_2` FOREIGN KEY (`id_professor`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `curso_categorias`
--
ALTER TABLE `curso_categorias`
  ADD CONSTRAINT `curso_categorias_ibfk_1` FOREIGN KEY (`id_curso`) REFERENCES `cursos` (`id_curso`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `curso_categorias_ibfk_2` FOREIGN KEY (`id_categoria`) REFERENCES `categorias_curso` (`id_categoria`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `links_professor`
--
ALTER TABLE `links_professor`
  ADD CONSTRAINT `fk_links_professor_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `questoes`
--
ALTER TABLE `questoes`
  ADD CONSTRAINT `questoes_ibfk_1` FOREIGN KEY (`id_atividade`) REFERENCES `atividades` (`id_atividade`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `resultados_gerais`
--
ALTER TABLE `resultados_gerais`
  ADD CONSTRAINT `fk_resultados_curso` FOREIGN KEY (`id_curso`) REFERENCES `cursos` (`id_curso`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `resultados_gerais_ibfk_1` FOREIGN KEY (`id_aluno`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
