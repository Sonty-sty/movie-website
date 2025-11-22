// app.js - Supabase 客户端初始化
// 注意：请将下面的 URL 和 Key 替换为你自己的 Supabase 项目信息

// ============================================
// ⚠️ 重要：请替换为你的 Supabase 项目信息
// 在 Supabase Dashboard > Settings > API 中可以找到
// ============================================
const supabaseUrl = 'https://ulzmxrddiganuuxjpyfe.supabase.co';  // 例如：https://xxxxx.supabase.co
const supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVsem14cmRkaWdhbnV1eGpweWZlIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjM2ODI5MTcsImV4cCI6MjA3OTI1ODkxN30.rMnLGkqNIy29-ctnrynvdjXZ0NKOWkJeUV5n7OwFLqU';  // 你的 anon public key

// 初始化尝试计数器
let initAttempts = 0;
const maxInitAttempts = 100; // 最多尝试 100 次（约 10 秒）
let isInitializing = false; // 防止重复初始化

// 初始化函数
function initSupabase() {
    // 如果已经初始化成功，直接返回
    if (window.supabase && typeof window.supabase.from === 'function') {
        console.log('✅ Supabase 客户端已存在，跳过重复初始化');
        return true;
    }
    
    // 如果正在初始化，等待完成
    if (isInitializing) {
        console.log('⏳ Supabase 正在初始化中，请稍候...');
        return false;
    }
    // 检查是否已配置（只检查是否为空，不检查具体值）
    if (!supabaseUrl || !supabaseAnonKey || 
        supabaseUrl.trim() === '' || supabaseAnonKey.trim() === '' ||
        supabaseUrl.includes('xxxxx') || supabaseAnonKey.includes('your-anon-key')) {
        console.error('请先在 app.js 中配置你的 Supabase URL 和 Key！');
        console.log('获取方式：Supabase Dashboard > Settings > API');
        return false;
    }
    
    // 等待 Supabase 库加载完成
    if (typeof supabase === 'undefined') {
        initAttempts++;
        if (initAttempts >= maxInitAttempts) {
            console.error('等待 Supabase 库加载超时（已尝试 ' + initAttempts + ' 次）');
            console.error('可能原因：浏览器的跟踪防护阻止了 CDN 加载');
            isInitializing = false;
            return false;
        }
        console.warn('Supabase 库尚未加载，等待加载... (尝试 ' + initAttempts + '/' + maxInitAttempts + ')');
        // 如果库还没加载，等待一段时间后重试
        setTimeout(initSupabase, 100);
        return false;
    }
    
    // 标记正在初始化
    isInitializing = true;
    
    try {
        // 检查 localStorage 是否可用（跟踪防护可能会阻止）
        let storageAvailable = true;
        try {
            const test = '__storage_test__';
            localStorage.setItem(test, test);
            localStorage.removeItem(test);
        } catch (e) {
            storageAvailable = false;
            console.warn('⚠️ localStorage 不可用（可能被跟踪防护阻止），将使用内存存储');
        }
        
        // 初始化 Supabase 客户端
        // 如果存储不可用，使用内存存储
        const supabaseClient = supabase.createClient(supabaseUrl, supabaseAnonKey, {
            auth: {
                storage: storageAvailable ? window.localStorage : {
                    getItem: () => null,
                    setItem: () => {},
                    removeItem: () => {}
                },
                persistSession: storageAvailable
            }
        });
        window.supabase = supabaseClient;
        isInitializing = false;
        console.log('✅ Supabase 初始化成功');
        return true;
    } catch (error) {
        console.error('❌ Supabase 初始化失败:', error);
        // 如果初始化失败，尝试使用默认配置（不自定义存储）
        try {
            console.log('尝试使用默认配置重新初始化...');
            const supabaseClient = supabase.createClient(supabaseUrl, supabaseAnonKey);
            window.supabase = supabaseClient;
            isInitializing = false;
            console.log('✅ Supabase 使用默认配置初始化成功');
            return true;
        } catch (retryError) {
            console.error('❌ 使用默认配置也失败:', retryError);
            isInitializing = false;
            return false;
        }
    }
}

// 页面加载完成后开始初始化
document.addEventListener('DOMContentLoaded', function() {
    console.log('app.js: 开始初始化 Supabase...');
    // 立即尝试初始化，如果库还没加载，会在 initSupabase 中重试
    initSupabase();
});