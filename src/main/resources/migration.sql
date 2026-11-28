-- Migration script for ASMJava4 project
-- ------------------------------------------------------------
-- 1. Channel follow relationship
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS channel_follow (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    channel_id INT NOT NULL,
    UNIQUE KEY uq_user_channel (user_id, channel_id),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (channel_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ------------------------------------------------------------
-- 2. Add new columns to video table (poster, views, active)
-- ------------------------------------------------------------
ALTER TABLE video
    ADD COLUMN poster VARCHAR(255) NOT NULL DEFAULT '' AFTER thumbnail_url,
    ADD COLUMN views INT NOT NULL DEFAULT 0 AFTER poster,
    ADD COLUMN active BIT NOT NULL DEFAULT 1 AFTER views;
