<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>购买成功 - 动物世界</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css" rel="stylesheet">
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: '#1E88E5',
                        secondary: '#43A047',
                        accent: '#FF9800',
                        dark: '#1A202C',
                        light: '#F7FAFC'
                    },
                    fontFamily: {
                        inter: ['Inter', 'sans-serif'],
                    },
                }
            }
        }
    </script>
    <style type="text/tailwindcss">
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap');

        .content-auto {
            content-visibility: auto;
        }
        .btn-hover {
            transition: all 0.3s ease;
        }
        .btn-hover:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }
    </style>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
</head>
<body class="font-inter bg-light text-dark antialiased min-h-screen flex flex-col">
<!-- 导航栏（与购物车页面保持一致） -->
<header class="fixed top-0 left-0 w-full z-50 transition-all duration-300" id="navbar">
    <div class="container mx-auto px-4 py-3 flex items-center justify-between">
        <a href="${pageContext.request.contextPath}/" class="flex items-center space-x-2">
            <i class="fa fa-paw text-accent text-2xl"></i>
            <span class="text-xl font-bold text-primary">动物世界</span>
        </a>
        <nav class="hidden md:flex items-center space-x-8">
            <a href="${pageContext.request.contextPath}/common/home.jsp" class="text-dark hover:text-primary transition-colors duration-200 py-1">首页</a>
            <a href="${pageContext.request.contextPath}/ticket" class="text-dark hover:text-primary transition-colors duration-200 py-1">动物园购票页面</a>
            <a href="${pageContext.request.contextPath}/views/cart.jsp" class="text-primary font-medium border-b-2 border-primary py-1">我的购物车</a>
        </nav>
        <a href="${pageContext.request.contextPath}/views/cart.jsp" class="relative text-dark hover:text-primary transition-colors duration-200 mr-2">
            <i class="fa fa-shopping-cart text-xl"></i>
        </a>
        <button class="md:hidden text-dark focus:outline-none" id="menuBtn">
            <i class="fa fa-bars text-xl"></i>
        </button>
    </div>
    <div class="md:hidden bg-white shadow-lg absolute w-full left-0 top-full transform -translate-y-full opacity-0 transition-all duration-300 pointer-events-none" id="mobileMenu">
        <div class="container mx-auto px-4 py-3">
            <nav class="flex flex-col space-y-4">
                <a href="${pageContext.request.contextPath}/" class="text-dark hover:text-primary transition-colors duration-200 py-2 border-b border-gray-100">首页</a>
                <a href="${pageContext.request.contextPath}/ticket" class="text-dark hover:text-primary transition-colors duration-200 py-2 border-b border-gray-100">动物园购票页面</a>
                <a href="${pageContext.request.contextPath}/views/cart.jsp" class="text-primary font-medium py-2 flex items-center">
                    <i class="fa fa-shopping-cart mr-2"></i>
                    我的购物车
                </a>
            </nav>
        </div>
    </div>
</header>

<main class="flex-grow pt-24 md:pt-32 pb-16 px-4">
    <div class="container mx-auto max-w-5xl">
        <div class="text-center mb-12">
            <div class="w-24 h-24 mx-auto mb-6 bg-green-100 rounded-full flex items-center justify-center">
                <i class="fa fa-check text-green-500 text-4xl"></i>
            </div>
            <h1 class="text-[clamp(1.8rem,4vw,2.5rem)] font-bold text-dark mb-3">购买成功</h1>
            <p class="text-gray-600 mb-8">您的订单已提交成功，祝您游玩愉快！</p>
            <a href="${pageContext.request.contextPath}/common/home.jsp" class="inline-block bg-primary hover:bg-primary/90 text-white font-medium py-3 px-8 rounded-full btn-hover shadow-lg">
                返回首页
            </a>
        </div>
    </div>
</main>

<!-- 页脚（与购物车页面保持一致） -->
<footer class="bg-dark text-white pt-16 pb-8">
    <div class="container mx-auto px-4">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-8 mb-12">
            <div>
                <div class="flex items-center space-x-2 mb-6">
                    <i class="fa fa-paw text-accent text-2xl"></i>
                    <span class="text-xl font-bold">动物世界</span>
                </div>
                <p class="text-gray-400 mb-6">探索自然的奇迹，保护野生动物的家园。</p>
                <div class="flex space-x-4">
                    <a href="#" class="text-gray-400 hover:text-white transition-colors"><i class="fa fa-weixin text-xl"></i></a>
                    <a href="#" class="text-gray-400 hover:text-white transition-colors"><i class="fa fa-weibo text-xl"></i></a>
                    <a href="#" class="text-gray-400 hover:text-white transition-colors"><i class="fa fa-instagram text-xl"></i></a>
                    <a href="#" class="text-gray-400 hover:text-white transition-colors"><i class="fa fa-youtube-play text-xl"></i></a>
                </div>
            </div>
            <div>
                <h4 class="text-lg font-semibold mb-6">快速链接</h4>
                <ul class="space-y-3">
                    <li><a href="${pageContext.request.contextPath}/common/home.jsp" class="text-gray-400 hover:text-white transition-colors">首页</a></li>
                    <li><a href="${pageContext.request.contextPath}/ticket" class="text-gray-400 hover:text-white transition-colors">动物园购票页面</a></li>
                    <li><a href="${pageContext.request.contextPath}/views/cart.jsp" class="text-gray-400 hover:text-white transition-colors">我的购物车</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">个人中心</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">帮助中心</a></li>
                </ul>
            </div>
            <div>
                <h4 class="text-lg font-semibold mb-6">联系我们</h4>
                <ul class="space-y-3">
                    <li class="flex items-start"><i class="fa fa-map-marker text-accent mt-1 mr-3"></i><span class="text-gray-400">大连市开发区辽河西路18号</span></li>
                    <li class="flex items-center"><i class="fa fa-phone text-accent mr-3"></i><span class="text-gray-400">010-12345678</span></li>
                    <li class="flex items-center"><i class="fa fa-envelope text-accent mr-3"></i><span class="text-gray-400">info@zooexample.com</span></li>
                    <li class="flex items-center"><i class="fa fa-clock-o text-accent mr-3"></i><span class="text-gray-400">9:00 - 17:00 (全年无休)</span></li>
                </ul>
            </div>
            <div>
                <h4 class="text-lg font-semibold mb-6">订阅最新资讯</h4>
                <p class="text-gray-400 mb-4">订阅我们的电子报，获取最新的动物信息和活动通知。</p>
                <form class="flex">
                    <input type="email" placeholder="您的邮箱地址" class="bg-gray-800 text-white px-4 py-2 rounded-l-lg focus:outline-none focus:ring-2 focus:ring-primary w-full">
                    <button type="submit" class="bg-primary hover:bg-primary/90 text-white px-4 py-2 rounded-r-lg transition-colors">
                        <i class="fa fa-paper-plane"></i>
                    </button>
                </form>
            </div>
        </div>
        <div class="border-t border-gray-800 pt-8 text-center">
            <p class="text-gray-500">© 2025 动物世界动物园. 保留所有权利.</p>
        </div>
    </div>
</footer>

<script>
    // 导航栏滚动效果
    const navbar = document.getElementById('navbar');
    window.addEventListener('scroll', () => {
        if (window.scrollY > 50) {
            navbar.classList.add('bg-white', 'shadow-md');
            navbar.classList.remove('py-3');
            navbar.classList.add('py-2');
        } else {
            navbar.classList.remove('bg-white', 'shadow-md');
            navbar.classList.add('py-3');
            navbar.classList.remove('py-2');
        }
    });

    // 移动端菜单切换
    const menuBtn = document.getElementById('menuBtn');
    const mobileMenu = document.getElementById('mobileMenu');
    menuBtn.addEventListener('click', () => {
        if (mobileMenu.classList.contains('opacity-0')) {
            mobileMenu.classList.remove('opacity-0', '-translate-y-full', 'pointer-events-none');
            mobileMenu.classList.add('opacity-100', 'translate-y-0', 'pointer-events-auto');
            menuBtn.innerHTML = '<i class="fa fa-times text-xl"></i>';
        } else {
            mobileMenu.classList.add('opacity-0', '-translate-y-full', 'pointer-events-none');
            mobileMenu.classList.remove('opacity-100', 'translate-y-0', 'pointer-events-auto');
            menuBtn.innerHTML = '<i class="fa fa-bars text-xl"></i>';
        }
    });
</script>
</body>
</html>