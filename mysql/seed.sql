USE `kinshelf`;

/* =========================
   PUBLISHERS
   ========================= */

INSERT INTO `publishers` (`name`, `slug`, `is_deleted`) VALUES
-- Romans
('Gallimard', 'gallimard', FALSE),
('Hachette Livre', 'hachette-livre', FALSE),
('Albin Michel', 'albin-michel', FALSE),
('Flammarion', 'flammarion', FALSE),
('Robert Laffont', 'robert-laffont', FALSE),

-- Bande dessinée
('Dupuis', 'dupuis', FALSE),
('Dargaud', 'dargaud', FALSE),
('Le Lombard', 'le-lombard', FALSE),
('Casterman', 'casterman', FALSE),
('Glénat', 'glenat', FALSE),

-- Manga
('Kana', 'kana', FALSE),
('Pika édition', 'pika-edition', FALSE),
('Ki-oon', 'ki-oon', FALSE),
('Kurokawa', 'kurokawa', FALSE),
('Crunchyroll Manga', 'crunchyroll-manga', FALSE);

/* =========================
   CATEGORIES
   ========================= */

INSERT INTO `categories` (`name`, `slug`, `is_deleted`) VALUES
('Roman', 'roman', FALSE),
('Bande dessinée', 'bande-dessinee', FALSE),
('Manga', 'manga', FALSE),
('Comics', 'comics', FALSE),
('Light novel', 'light-novel', FALSE),
('Webtoon', 'webtoon', FALSE),
('Livre jeunesse', 'livre-jeunesse', FALSE),
('Essai', 'essai', FALSE),
('Beau livre', 'beau-livre', FALSE),
('Artbook', 'artbook', FALSE);

/* =========================
   GENRES
   ========================= */

INSERT INTO `genres` (`name`, `slug`, `is_deleted`) VALUES
('Fantasy', 'fantasy', FALSE),
('Science-fiction', 'science-fiction', FALSE),
('Thriller', 'thriller', FALSE),
('Romance', 'romance', FALSE),
('Horreur', 'horreur', FALSE),
('Policier', 'policier', FALSE),
('Historique', 'historique', FALSE),
('Aventure', 'aventure', FALSE),
('Humour', 'humour', FALSE),
('Drame', 'drame', FALSE),
('Slice of life', 'slice-of-life', FALSE),
('Cyberpunk', 'cyberpunk', FALSE),
('Post-apocalyptique', 'post-apocalyptique', FALSE);