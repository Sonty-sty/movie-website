-- ============================================
-- 示例数据插入脚本（可选）
-- 用于测试网站功能
-- ============================================

-- 1. 插入电影类型
INSERT INTO genres (name) VALUES 
    ('动作'),
    ('喜剧'),
    ('悬疑'),
    ('爱情'),
    ('科幻'),
    ('恐怖')
ON CONFLICT (name) DO NOTHING;

-- 2. 插入示例电影（需要先有类型数据）
-- 注意：poster_url 使用占位图片，你可以替换为真实的海报链接
INSERT INTO movies (title, release_year, description, poster_url, genre_id) VALUES 
    ('肖申克的救赎', 1994, '一部关于希望和友谊的经典电影，讲述银行家安迪在监狱中的故事。', 'https://via.placeholder.com/300x450/007bff/ffffff?text=肖申克的救赎', 
     (SELECT id FROM genres WHERE name = '悬疑' LIMIT 1)),
    
    ('阿甘正传', 1994, '讲述智商只有75的阿甘，却拥有着善良和坚持的品质，最终创造了奇迹。', 'https://via.placeholder.com/300x450/28a745/ffffff?text=阿甘正传',
     (SELECT id FROM genres WHERE name = '爱情' LIMIT 1)),
    
    ('盗梦空间', 2010, '一部关于梦境和现实的科幻悬疑片，由克里斯托弗·诺兰执导。', 'https://via.placeholder.com/300x450/dc3545/ffffff?text=盗梦空间',
     (SELECT id FROM genres WHERE name = '科幻' LIMIT 1)),
    
    ('泰坦尼克号', 1997, '经典爱情电影，讲述在泰坦尼克号上发生的浪漫爱情故事。', 'https://via.placeholder.com/300x450/ffc107/000000?text=泰坦尼克号',
     (SELECT id FROM genres WHERE name = '爱情' LIMIT 1)),
    
    ('复仇者联盟', 2012, '漫威超级英雄集结，共同对抗外星入侵者。', 'https://via.placeholder.com/300x450/17a2b8/ffffff?text=复仇者联盟',
     (SELECT id FROM genres WHERE name = '动作' LIMIT 1))
ON CONFLICT DO NOTHING;

-- 3. 插入示例评论
INSERT INTO reviews (movie_id, rating, comment) VALUES 
    ((SELECT id FROM movies WHERE title = '肖申克的救赎' LIMIT 1), 5, '这是一部真正的经典之作，每次看都有新的感悟。'),
    ((SELECT id FROM movies WHERE title = '肖申克的救赎' LIMIT 1), 5, '希望是美好的，也许是人间至善。'),
    ((SELECT id FROM movies WHERE title = '阿甘正传' LIMIT 1), 5, '人生就像一盒巧克力，你永远不知道下一颗是什么味道。'),
    ((SELECT id FROM movies WHERE title = '盗梦空间' LIMIT 1), 4, '剧情复杂但非常精彩，需要多看几遍才能完全理解。'),
    ((SELECT id FROM movies WHERE title = '泰坦尼克号' LIMIT 1), 5, '永恒的经典，每次看都会感动落泪。')
ON CONFLICT DO NOTHING;

-- 完成提示
SELECT '示例数据插入成功！' AS message;



