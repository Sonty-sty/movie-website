-- ============================================
-- Supabase 数据库表创建脚本
-- 电影收藏网站 - 3张数据表
-- ============================================

-- 1. 创建电影类型表 (genres)
CREATE TABLE IF NOT EXISTS genres (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 2. 创建电影表 (movies)
CREATE TABLE IF NOT EXISTS movies (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    release_year INTEGER,
    description TEXT,
    poster_url TEXT,
    genre_id BIGINT REFERENCES genres(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3. 创建评论表 (reviews)
CREATE TABLE IF NOT EXISTS reviews (
    id BIGSERIAL PRIMARY KEY,
    movie_id BIGINT NOT NULL REFERENCES movies(id) ON DELETE CASCADE,
    rating INTEGER NOT NULL CHECK (rating >= 1 AND rating <= 5),
    comment TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 创建索引以提高查询性能
CREATE INDEX IF NOT EXISTS idx_movies_genre_id ON movies(genre_id);
CREATE INDEX IF NOT EXISTS idx_reviews_movie_id ON reviews(movie_id);
CREATE INDEX IF NOT EXISTS idx_movies_created_at ON movies(created_at);
CREATE INDEX IF NOT EXISTS idx_reviews_created_at ON reviews(created_at);

-- 设置表权限（允许公开访问）
ALTER TABLE genres ENABLE ROW LEVEL SECURITY;
ALTER TABLE movies ENABLE ROW LEVEL SECURITY;
ALTER TABLE reviews ENABLE ROW LEVEL SECURITY;

-- 创建允许所有操作的策略（用于作业演示，生产环境需要更严格的权限控制）
DROP POLICY IF EXISTS "Allow all operations" ON genres;
DROP POLICY IF EXISTS "Allow all operations" ON movies;
DROP POLICY IF EXISTS "Allow all operations" ON reviews;

CREATE POLICY "Allow all operations" ON genres 
    FOR ALL 
    USING (true) 
    WITH CHECK (true);

CREATE POLICY "Allow all operations" ON movies 
    FOR ALL 
    USING (true) 
    WITH CHECK (true);

CREATE POLICY "Allow all operations" ON reviews 
    FOR ALL 
    USING (true) 
    WITH CHECK (true);

-- 完成提示
SELECT '数据库表创建成功！' AS message;

