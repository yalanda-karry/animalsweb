<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>动物园购票 - 动物世界</title>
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
        .text-shadow {
            text-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .card-hover {
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .card-hover:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.1);
        }
        .cart-btn:hover {
            transform: scale(1.1);
            transition: transform 0.2s ease;
        }
        .cart-count {
            top: -8px;
            right: -8px;
            background-color: #ef4444;
            font-size: 0.7rem;
        }
    </style>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
</head>
<body class="font-inter bg-light text-dark antialiased">
<header class="fixed top-0 left-0 w-full z-50 transition-all duration-300" id="navbar">
    <div class="container mx-auto px-4 py-3 flex items-center justify-between">
        <!-- Logo -->
        <a href="${pageContext.request.contextPath}/" class="flex items-center space-x-2">
            <i class="fa fa-paw text-accent text-2xl"></i>
            <span class="text-xl font-bold text-primary">动物世界</span>
        </a>
        <!-- 桌面端导航 -->
        <nav class="hidden md:flex items-center space-x-8">
            <a href="${pageContext.request.contextPath}/common/home.jsp" class="text-dark hover:text-primary transition-colors duration-200 py-1">首页</a>
            <a href="${pageContext.request.contextPath}/ticket" class="text-primary font-medium border-b-2 border-primary py-1">动物园购票页面</a>
        </nav>
        <!-- 右上角购物车按钮 -->
        <a href="${pageContext.request.contextPath}/views/cart.jsp" class="cart-btn relative text-dark hover:text-primary transition-colors duration-200 mr-2">
            <i class="fa fa-shopping-cart text-xl"></i>
            <!-- 购物车数量徽章 -->
            <c:if test="${not empty sessionScope.cart and sessionScope.cart.totalItems > 0}">
                <span class="cart-count absolute w-5 h-5 rounded-full text-white flex items-center justify-center">
                        ${sessionScope.cart.totalItems}
                </span>
            </c:if>
        </a>
        <!-- 移动端菜单按钮 -->
        <button class="md:hidden text-dark focus:outline-none" id="menuBtn">
            <i class="fa fa-bars text-xl"></i>
        </button>
    </div>
    <div class="md:hidden bg-white shadow-lg absolute w-full left-0 top-full transform -translate-y-full opacity-0 transition-all duration-300 pointer-events-none" id="mobileMenu">
        <div class="container mx-auto px-4 py-3">
            <nav class="flex flex-col space-y-4">
                <a href="${pageContext.request.contextPath}/" class="text-dark hover:text-primary transition-colors duration-200 py-2 border-b border-gray-100">首页</a>
                <a href="${pageContext.request.contextPath}/ticket" class="text-primary font-medium py-2 border-b border-gray-100">动物园购票页面</a>
                <!-- 移动端购物车入口 -->
                <a href="${pageContext.request.contextPath}/views/cart.jsp" class="text-dark hover:text-primary transition-colors duration-200 py-2 flex items-center">
                    <i class="fa fa-shopping-cart mr-2"></i>
                    购物车
                    <c:if test="${not empty sessionScope.cart and sessionScope.cart.totalItems > 0}">
                        <span class="ml-2 w-5 h-5 rounded-full bg-primary text-white text-xs flex items-center justify-center">
                                ${sessionScope.cart.totalItems}
                        </span>
                    </c:if>
                </a>
            </nav>
        </div>
    </div>
</header>

<section class="pt-24 md:pt-32 pb-16 md:pb-24 bg-gradient-to-br from-primary/5 to-primary/10 relative overflow-hidden">
    <div class="absolute top-0 right-0 w-64 h-64 bg-primary/20 rounded-full -mr-32 -mt-32 blur-3xl"></div>
    <div class="container mx-auto px-4 relative z-10">
        <div class="max-w-3xl mx-auto text-center">
            <h1 class="text-[clamp(2rem,5vw,3.5rem)] font-bold leading-tight text-dark mb-4">探索奇妙的动物世界</h1>
            <p class="text-gray-600 text-lg mb-8">购买门票，开启一场难忘的动物之旅。我们提供多种票种选择，满足您的不同需求。</p>
            <div class="flex flex-col sm:flex-row justify-center space-y-4 sm:space-y-0 sm:space-x-4">
                <a href="#tickets" class="bg-primary hover:bg-primary/90 text-white font-medium py-3 px-8 rounded-full transition-all duration-300 shadow-lg hover:shadow-xl transform hover:-translate-y-1">
                    查看票种
                </a>
                <a href="#faq" class="bg-white hover:bg-gray-50 text-primary border border-primary font-medium py-3 px-8 rounded-full transition-all duration-300 shadow-md hover:shadow-lg transform hover:-translate-y-1">
                    常见问题
                </a>
            </div>
        </div>
    </div>
</section>

<section class="py-16 bg-white" id="tickets">
    <div class="container mx-auto px-4">
        <div class="text-center mb-12">
            <h2 class="text-[clamp(1.5rem,3vw,2.5rem)] font-bold text-dark mb-4">选择您的票种</h2>
            <p class="text-gray-600 max-w-2xl mx-auto">我们提供多种票种选择，包括一日票、年票和特别体验票，满足不同游客的需求。</p>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
            <!-- 一日票 -->
            <div class="bg-white rounded-xl shadow-lg overflow-hidden border border-gray-100 card-hover">
                <div class="bg-primary/10 p-6 text-center">
                    <h3 class="text-xl font-semibold mb-2 text-dark">一日票</h3>
                    <div class="text-3xl font-bold text-primary mb-1">¥120</div>
                    <p class="text-gray-600 text-sm">适合单次参观的游客</p>
                </div>
                <div class="p-6">
                    <ul class="space-y-3 mb-8">
                        <li class="flex items-start"><i class="fa fa-check text-green-500 mt-1 mr-3"></i><span>全天入园参观</span></li>
                        <li class="flex items-start"><i class="fa fa-check text-green-500 mt-1 mr-3"></i><span>观看所有动物表演</span></li>
                        <li class="flex items-start"><i class="fa fa-check text-green-500 mt-1 mr-3"></i><span>免费使用园内洗手间</span></li>
                        <li class="flex items-start text-gray-400"><i class="fa fa-times mt-1 mr-3"></i><span>不包含特殊体验项目</span></li>
                        <li class="flex items-start text-gray-400"><i class="fa fa-times mt-1 mr-3"></i><span>不包含园内交通</span></li>
                    </ul>
                    <!-- 立即购买：添加到购物车 -->
                    <a href="${pageContext.request.contextPath}/cart?ticketId=1&quantity=1"
                       class="w-full inline-block text-center bg-primary hover:bg-primary/90 text-white font-medium py-3 px-6 rounded-lg transition-all duration-300">
                        立即购买
                    </a>
                </div>
            </div>

            <!-- 年票（推荐） -->
            <div class="bg-white rounded-xl shadow-xl overflow-hidden border-2 border-primary relative card-hover transform scale-105 z-10">
                <div class="absolute top-0 right-0 bg-accent text-white text-xs font-bold py-1 px-3 rounded-bl-lg">最受欢迎</div>
                <div class="bg-primary p-6 text-center">
                    <h3 class="text-xl font-semibold mb-2 text-white">年票</h3>
                    <div class="text-3xl font-bold text-white mb-1">¥365</div>
                    <p class="text-white/80 text-sm">全年无限次入园</p>
                </div>
                <div class="p-6">
                    <ul class="space-y-3 mb-8">
                        <li class="flex items-start"><i class="fa fa-check text-green-500 mt-1 mr-3"></i><span>全年无限次入园</span></li>
                        <li class="flex items-start"><i class="fa fa-check text-green-500 mt-1 mr-3"></i><span>观看所有动物表演</span></li>
                        <li class="flex items-start"><i class="fa fa-check text-green-500 mt-1 mr-3"></i><span>免费使用园内洗手间</span></li>
                        <li class="flex items-start"><i class="fa fa-check text-green-500 mt-1 mr-3"></i><span>10%园内商店折扣</span></li>
                        <li class="flex items-start"><i class="fa fa-check text-green-500 mt-1 mr-3"></i><span>优先参加特别活动</span></li>
                    </ul>
                    <!-- 立即购买：添加到购物车 -->
                    <a href="${pageContext.request.contextPath}/cart?ticketId=2&quantity=1"
                       class="w-full inline-block text-center bg-primary hover:bg-primary/90 text-white font-medium py-3 px-6 rounded-lg transition-all duration-300 shadow-lg">
                        立即购买
                    </a>
                </div>
            </div>

            <!-- 特别体验票 -->
            <div class="bg-white rounded-xl shadow-lg overflow-hidden border border-gray-100 card-hover">
                <div class="bg-primary/10 p-6 text-center">
                    <h3 class="text-xl font-semibold mb-2 text-dark">特别体验票</h3>
                    <div class="text-3xl font-bold text-primary mb-1">¥220</div>
                    <p class="text-gray-600 text-sm">含动物互动体验</p>
                </div>
                <div class="p-6">
                    <ul class="space-y-3 mb-8">
                        <li class="flex items-start"><i class="fa fa-check text-green-500 mt-1 mr-3"></i><span>全天入园参观</span></li>
                        <li class="flex items-start"><i class="fa fa-check text-green-500 mt-1 mr-3"></i><span>观看所有动物表演</span></li>
                        <li class="flex items-start"><i class="fa fa-check text-green-500 mt-1 mr-3"></i><span>一次动物互动体验</span></li>
                        <li class="flex items-start"><i class="fa fa-check text-green-500 mt-1 mr-3"></i><span>免费使用园内洗手间</span></li>
                        <li class="flex items-start text-gray-400"><i class="fa fa-times mt-1 mr-3"></i><span>不包含园内交通</span></li>
                    </ul>
                    <!-- 立即购买：添加到购物车 -->
                    <a href="${pageContext.request.contextPath}/cart?ticketId=3&quantity=1"
                       class="w-full inline-block text-center bg-primary hover:bg-primary/90 text-white font-medium py-3 px-6 rounded-lg transition-all duration-300">
                        立即购买
                    </a>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- 其他部分保持不变 -->
<section class="py-16 bg-gray-50">
    <div class="container mx-auto px-4">
        <div class="text-center mb-12">
            <h2 class="text-[clamp(1.5rem,3vw,2.5rem)] font-bold text-dark mb-4">购票流程</h2>
            <p class="text-gray-600 max-w-2xl mx-auto">简单几步，轻松购买您的动物园门票。</p>
        </div>
        <div class="grid grid-cols-1 md:grid-cols-4 gap-8">
            <div class="flex flex-col items-center text-center">
                <div class="w-16 h-16 rounded-full bg-primary flex items-center justify-center mb-6 text-white text-2xl font-bold">1</div>
                <h3 class="text-xl font-semibold mb-3 text-dark">选择票种</h3>
                <p class="text-gray-600">浏览我们提供的各种票种，选择最适合您的门票类型。</p>
            </div>
            <div class="flex flex-col items-center text-center">
                <div class="w-16 h-16 rounded-full bg-primary flex items-center justify-center mb-6 text-white text-2xl font-bold">2</div>
                <h3 class="text-xl font-semibold mb-3 text-dark">填写信息</h3>
                <p class="text-gray-600">填写参观日期、游客数量和个人联系方式等必要信息。</p>
            </div>
            <div class="flex flex-col items-center text-center">
                <div class="w-16 h-16 rounded-full bg-primary flex items-center justify-center mb-6 text-white text-2xl font-bold">3</div>
                <h3 class="text-xl font-semibold mb-3 text-dark">在线支付</h3>
                <p class="text-gray-600">选择您喜欢的支付方式完成购票支付。</p>
            </div>
            <div class="flex flex-col items-center text-center">
                <div class="w-16 h-16 rounded-full bg-primary flex items-center justify-center mb-6 text-white text-2xl font-bold">4</div>
                <h3 class="text-xl font-semibold mb-3 text-dark">入园参观</h3>
                <p class="text-gray-600">凭电子票或二维码在入园处验证后即可开始您的参观之旅。</p>
            </div>
        </div>
    </div>
</section>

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
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">动物展览</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">教育项目</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">关于我们</a></li>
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
    const navbar = document.getElementById('navbar');
    const menuBtn = document.getElementById('menuBtn');
    const mobileMenu = document.getElementById('mobileMenu');

    // 导航栏滚动效果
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

    // 平滑滚动
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            const targetId = this.getAttribute('href');
            const targetElement = document.querySelector(targetId);
            if (targetElement) {
                window.scrollTo({
                    top: targetElement.offsetTop - 80,
                    behavior: 'smooth'
                });
                if (!mobileMenu.classList.contains('opacity-0')) {
                    mobileMenu.classList.add('opacity-0', '-translate-y-full', 'pointer-events-none');
                    mobileMenu.classList.remove('opacity-100', 'translate-y-0', 'pointer-events-auto');
                    menuBtn.innerHTML = '<i class="fa fa-bars text-xl"></i>';
                }
            }
        });
    });
</script>
</body>
</html>
