-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 07-Fev-2026 às 10:36
-- Versão do servidor: 10.4.32-MariaDB
-- versão do PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `templatemkt`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `template_count` int(11) DEFAULT 0,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `icon`, `template_count`, `status`, `created_at`) VALUES
(1, 'Portfólio', 'portfolio', 'Templates para mostrar seu trabalho', '💼', 1, 'active', '2026-02-06 03:10:46'),
(2, 'Landing Pages', 'landing', 'Páginas de conversão e captura', '🚀', 0, 'active', '2026-02-06 03:10:46'),
(3, 'SaaS', 'saas', 'Templates para aplicações SaaS', '⚡', 1, 'active', '2026-02-06 03:10:46'),
(4, 'E-commerce', 'ecommerce', 'Lojas online e catálogos', '🛒', 0, 'active', '2026-02-06 03:10:46'),
(5, 'Dashboard', 'dashboard', 'Painéis administrativos', '📊', 1, 'active', '2026-02-06 03:10:46'),
(6, 'Blog', 'blog', 'Templates para blogs e conteúdo', '📝', 0, 'active', '2026-02-06 03:10:46');

-- --------------------------------------------------------

--
-- Estrutura da tabela `downloads`
--

CREATE TABLE `downloads` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `template_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `downloaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `downloads`
--

INSERT INTO `downloads` (`id`, `user_id`, `template_id`, `order_id`, `downloaded_at`) VALUES
(1, 3, 4, NULL, '2026-02-07 02:19:00'),
(2, 3, 5, NULL, '2026-02-07 03:03:35'),
(3, 4, 5, NULL, '2026-02-07 08:06:41'),
(4, 4, 2, NULL, '2026-02-07 08:56:09');

-- --------------------------------------------------------

--
-- Estrutura da tabela `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `order_number` varchar(50) NOT NULL,
  `user_id` int(11) NOT NULL,
  `template_id` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `tax` decimal(10,2) NOT NULL,
  `processing_fee` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_status` enum('pending','confirmed','failed') DEFAULT 'pending',
  `status` enum('processing','confirmed','delivered') DEFAULT 'processing',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `orders`
--

INSERT INTO `orders` (`id`, `order_number`, `user_id`, `template_id`, `subtotal`, `tax`, `processing_fee`, `total`, `payment_method`, `payment_status`, `status`, `created_at`) VALUES
(7, 'TMKT-2026-10620', 5, 2, 4000.00, 560.00, 500.00, 5060.00, 'card', 'confirmed', 'confirmed', '2026-02-07 07:57:40'),
(8, 'TMKT-2026-47473', 4, 2, 4000.00, 560.00, 500.00, 5060.00, 'card', 'confirmed', 'confirmed', '2026-02-07 08:17:30'),
(9, 'TMKT-2026-90877', 4, 2, 4000.00, 560.00, 500.00, 5060.00, 'card', 'confirmed', 'confirmed', '2026-02-07 08:23:07'),
(10, 'TMKT-2026-72707', 4, 2, 4000.00, 560.00, 500.00, 5060.00, 'card', 'confirmed', 'confirmed', '2026-02-07 08:36:10'),
(11, 'TMKT-2026-63710', 4, 2, 4000.00, 560.00, 500.00, 5060.00, 'card', 'confirmed', 'confirmed', '2026-02-07 08:54:39');

-- --------------------------------------------------------

--
-- Estrutura da tabela `support_tickets`
--

CREATE TABLE `support_tickets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` enum('open','responded','closed') DEFAULT 'open',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `templates`
--

CREATE TABLE `templates` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `full_description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `category_id` int(11) DEFAULT NULL,
  `technologies` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`technologies`)),
  `badges` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`badges`)),
  `file_path` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `image_large` varchar(255) DEFAULT NULL,
  `gallery` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`gallery`)),
  `features` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`features`)),
  `highlights` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`highlights`)),
  `status` enum('draft','active','archived') DEFAULT 'active',
  `downloads` int(11) DEFAULT 0,
  `rating` decimal(3,2) DEFAULT 0.00,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `templates`
--

INSERT INTO `templates` (`id`, `title`, `description`, `full_description`, `price`, `category_id`, `technologies`, `badges`, `file_path`, `image`, `image_large`, `gallery`, `features`, `highlights`, `status`, `downloads`, `rating`, `created_by`, `created_at`, `updated_at`) VALUES
(2, 'SaaS Launch', 'Landing page completa para SaaS', 'O SaaS Launch é a solução perfeita para startups e empresas de software que precisam de uma landing page poderosa e conversiva. Projetado especificamente para produtos SaaS, este template inclui todas as seções essenciais para converter visitantes em clientes.', 4000.00, 3, '[\"React\", \"Tailwind CSS\"]', '[\"popular\"]', 'saas-launch.zip', 'https://via.placeholder.com/400x300/8b5cf6/ffffff?text=SaaS+Launch', 'https://via.placeholder.com/1200x600/8b5cf6/ffffff?text=SaaS+Launch', '[\"https://via.placeholder.com/400x300/8b5cf6/ffffff?text=Preview+1\"]', '[{\"icon\": \"fas fa-rocket\", \"title\": \"Conversão Alta\", \"desc\": \"Otimizado para converter visitantes em clientes\"}]', '[{\"title\": \"Analytics Integrado\", \"text\": \"Rastreie todas as métricas importantes\"}]', 'active', 92, 4.70, 1, '2026-02-06 03:10:46', '2026-02-07 08:56:09'),
(3, 'Dashboard Pro', 'Painel administrativo moderno e responsivo', 'Dashboard Pro é um template completo de painel administrativo com todos os componentes necessários para criar aplicações web profissionais.', 0.00, 5, '[\"Next.js\",\"TypeScript\",\"Tailwind CSS\"]', '[\"free\"]', 'dashboard-pro.zip', 'https://via.placeholder.com/400x300/06b6d4/ffffff?text=Dashboard+Pro', 'https://via.placeholder.com/1200x600/06b6d4/ffffff?text=Dashboard+Pro', '[]', '[{\"icon\": \"fas fa-chart-bar\", \"title\": \"Gráficos Inclusos\", \"desc\": \"Componentes de visualização de dados prontos\"}]', '[]', 'active', 320, 4.90, 1, '2026-02-06 03:10:46', '2026-02-07 00:18:05'),
(4, 'Template Teste Manual - 07/02/2026 02:31:25', 'Template criado via script de teste para depuração', 'Detalhes completos aqui.\nFuncionalidades:\n- Teste 1\n- Teste 2\n- Responsivo', 0.00, 1, '[\"HTML5\",\"CSS3\",\"JavaScript\",\"Bootstrap 5\"]', '[\"novo\",\"gratuito\",\"2025\"]', 'manual_test_1770427885.zip', NULL, NULL, '[]', '[\"Layout moderno\",\"F\\u00e1cil personaliza\\u00e7\\u00e3o\",\"Mobile first\"]', '[\"Alta performance\",\"C\\u00f3digo limpo\"]', 'active', 1, 0.00, 3, '2026-02-07 01:31:25', '2026-02-07 02:19:00'),
(5, 'web', 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa', 'dsfghdhghgldfhgldfhgdggsdlghsdjhgldghlsdhlgsdflghdflhgldfhgkldfgd', 0.00, 5, '[]', '[]', 'template_6986964116986_1770427969.zip', NULL, NULL, '[]', '[]', '[]', 'active', 9, 0.00, 3, '2026-02-07 01:32:49', '2026-02-07 08:06:41');

-- --------------------------------------------------------

--
-- Estrutura da tabela `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Extraindo dados da tabela `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `phone`, `role`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@template-shop.com', 'sacalumboadmin', NULL, 'admin', 'active', '2026-02-06 03:10:46', '2026-02-06 13:28:58'),
(2, 'João Silva', 'joao@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '+244 900 000 000', 'user', 'active', '2026-02-06 03:10:46', '2026-02-06 03:10:46'),
(3, 'admin', 'sacalumbo@gmail.com', '$2y$10$sM55PFXBMmebCIqaVH.aN.28eudeVBoPVFqNWf306BRo37ao0792G', '', 'admin', 'active', '2026-02-06 13:32:25', '2026-02-06 16:19:59'),
(4, 'mario', 'mario@gmail.com', '$2y$10$hzQ7o5kYClRmAVEqpqGNcOX8ds4qr41v3WtVRUkCuwsmGyultagCu', '', 'user', 'active', '2026-02-07 03:06:08', '2026-02-07 03:06:08'),
(5, 'suelzio', 'suelzio@gmail.com', '$2y$10$OQTc293edveoegXuxUy7I.K8OsRVG9c27.RF6pZS1U0oy9s/gqrwy', '', 'user', 'active', '2026-02-07 07:57:03', '2026-02-07 07:57:03');

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_slug` (`slug`),
  ADD KEY `idx_status` (`status`);

--
-- Índices para tabela `downloads`
--
ALTER TABLE `downloads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_template` (`template_id`);

--
-- Índices para tabela `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `template_id` (`template_id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_order_number` (`order_number`);

--
-- Índices para tabela `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_status` (`status`);

--
-- Índices para tabela `templates`
--
ALTER TABLE `templates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_category` (`category_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_price` (`price`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Índices para tabela `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_role` (`role`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `downloads`
--
ALTER TABLE `downloads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de tabela `support_tickets`
--
ALTER TABLE `support_tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `templates`
--
ALTER TABLE `templates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `downloads`
--
ALTER TABLE `downloads`
  ADD CONSTRAINT `downloads_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `downloads_ibfk_2` FOREIGN KEY (`template_id`) REFERENCES `templates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `downloads_ibfk_3` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL;

--
-- Limitadores para a tabela `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`template_id`) REFERENCES `templates` (`id`) ON DELETE CASCADE;

--
-- Limitadores para a tabela `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD CONSTRAINT `support_tickets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Limitadores para a tabela `templates`
--
ALTER TABLE `templates`
  ADD CONSTRAINT `templates_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `templates_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
