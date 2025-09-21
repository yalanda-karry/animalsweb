<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>动物世界 - 探索神奇生物</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css" rel="stylesheet">
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: '#165DFF',
                        accent: '#FF5722',
                        dark: '#1E293B',
                        conservation: {
                            'LC': '#4CAF50', // 无危
                            'NT': '#8BC34A', // 近危
                            'VU': '#FFC107', // 易危
                            'EN': '#FF9800', // 濒危
                            'CR': '#F44336', // 极危
                            'EW': '#9C27B0', // 野外灭绝
                            'EX': '#607D8B'  // 灭绝
                        }
                    },
                    fontFamily: {
                        inter: ['Inter', 'system-ui', 'sans-serif'],
                    },
                }
            }
        }
    </script>
    <style type="text/tailwindcss">
        @layer utilities {
            .content-auto {
                content-visibility: auto;
            }
            .card-hover {
                transition: transform 0.3s ease, box-shadow 0.3s ease;
            }
            .card-hover:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.1);
            }
            .conservation-badge {
                text-transform: uppercase;
                font-size: 0.75rem;
                padding: 0.25rem 0.5rem;
                border-radius: 0.25rem;
                font-weight: 600;
            }
            .page-btn {
                transition: all 0.3s ease;
            }
            .page-btn:disabled {
                opacity: 0.3;
                cursor: not-allowed;
                transform: none;
            }
            .page-btn:hover:not(:disabled) {
                background-color: #0e4bdb;
                transform: scale(1.05);
            }
        }
    </style>
</head>
<body class="font-inter bg-gray-50 text-dark">
<!-- 导航栏（保持不变） -->
<nav class="bg-white shadow-md fixed w-full z-10 transition-all duration-300" id="navbar">
    <div class="container mx-auto px-4">
        <div class="flex justify-between items-center py-4">
            <div class="flex items-center">
                <a href="${pageContext.request.contextPath}/" class="text-primary font-bold text-2xl">动物世界</a>
            </div>
            <div class="hidden md:flex space-x-8">
                <a href="${pageContext.request.contextPath}/common/home.jsp" class="text-dark hover:text-primary transition-colors">首页</a>
                <a href="${pageContext.request.contextPath}/als" class="text-primary border-b-2 border-primary pb-1">动物列表</a>
                <a href="#" class="text-dark hover:text-primary transition-colors">关于我们</a>
                <a href="#" class="text-dark hover:text-primary transition-colors">联系我们</a>
            </div>
            <div class="md:hidden">
                <button id="menu-toggle" class="text-dark focus:outline-none">
                    <i class="fa fa-bars text-xl"></i>
                </button>
            </div>
        </div>
    </div>
    <div id="mobile-menu" class="hidden md:hidden bg-white shadow-lg absolute w-full">
        <div class="container mx-auto px-4 py-3 space-y-3">
            <a href="${pageContext.request.contextPath}/common/home.jsp" class="block py-2 text-dark hover:text-primary">首页</a>
            <a href="${pageContext.request.contextPath}/als" class="block py-2 text-primary">动物列表</a>
            <a href="#" class="block py-2 text-dark hover:text-primary">关于我们</a>
            <a href="#" class="block py-2 text-dark hover:text-primary">联系我们</a>
        </div>
    </div>
</nav>

<main class="pt-24 pb-16">
    <div class="container mx-auto px-4">
        <!-- 标题区域（保持不变） -->
        <div class="text-center mb-12">
            <h2 class="text-[clamp(1.5rem,3vw,2.5rem)] font-bold text-dark mb-4">
                <c:if test="${not empty category}">${category}</c:if>
                <c:if test="${empty category}">所有动物</c:if>
            </h2>
            <p class="text-gray-600 max-w-2xl mx-auto">探索我们动物园的精彩动物。</p>
        </div>

        <!-- 分类筛选（保持不变） -->
        <div class="flex flex-wrap justify-center gap-4 mb-12">
            <a href="${pageContext.request.contextPath}/als" class="px-6 py-2 rounded-full bg-primary text-white font-medium">
                全部
            </a>
            <a href="${pageContext.request.contextPath}/als?category=哺乳动物"
               class="px-6 py-2 rounded-full bg-white text-dark font-medium hover:bg-gray-100 transition-colors">
                哺乳动物
            </a>
            <a href="${pageContext.request.contextPath}/als?category=鸟类"
               class="px-6 py-2 rounded-full bg-white text-dark font-medium hover:bg-gray-100 transition-colors">
                鸟类
            </a>
            <a href="${pageContext.request.contextPath}/als?category=爬行动物"
               class="px-6 py-2 rounded-full bg-white text-dark font-medium hover:bg-gray-100 transition-colors">
                爬行动物
            </a>
            <a href="${pageContext.request.contextPath}/als?category=两栖动物"
               class="px-6 py-2 rounded-full bg-white text-dark font-medium hover:bg-gray-100 transition-colors">
                两栖动物
            </a>
            <a href="${pageContext.request.contextPath}/als?category=鱼类"
               class="px-6 py-2 rounded-full bg-white text-dark font-medium hover:bg-gray-100 transition-colors">
                鱼类
            </a>
            <a href="${pageContext.request.contextPath}/als?category=昆虫"
               class="px-6 py-2 rounded-full bg-white text-dark font-medium hover:bg-gray-100 transition-colors">
                昆虫
            </a>
        </div>

        <!-- 核心变更：单卡片+两侧翻页按钮 -->
        <div class="flex items-center justify-center gap-6 md:gap-10">
            <!-- 上一页按钮 -->
            <c:choose>
                <c:when test="${currentPage <= 1}">
                    <button class="page-btn disabled w-12 h-12 md:w-16 md:h-16 rounded-full bg-primary/10 text-primary flex items-center justify-center border border-primary/20" disabled>
                        <i class="fa fa-chevron-left text-xl"></i>
                    </button>
                </c:when>
                <c:otherwise>
                    <a href="${prevUrl}" class="page-btn w-12 h-12 md:w-16 md:h-16 rounded-full bg-primary text-white flex items-center justify-center shadow-md">
                        <i class="fa fa-chevron-left text-xl"></i>
                    </a>
                </c:otherwise>
            </c:choose>

            <!-- 单动物卡片（居中展示） -->
            <div class="w-full max-w-lg">
                <c:if test="${empty animals}">
                    <!-- 无数据提示 -->
                    <div class="bg-white rounded-xl overflow-hidden shadow-md p-10 text-center">
                        <i class="fa fa-search text-4xl text-gray-300 mb-4"></i>
                        <p class="text-gray-500">未找到相关动物，请尝试其他分类</p>
                    </div>
                </c:if>
                <c:forEach items="${animals}" var="animal">
                    <!-- 单个动物卡片 -->
                    <div class="bg-white rounded-xl overflow-hidden shadow-md card-hover">
                        <div class="relative">
                            <img src="${pageContext.request.contextPath}/photo/${animal.imageUrl}" alt="${animal.name}" class="w-full h-80 object-cover">
                            <c:if test="${animal.isEndangered==1}">
                                <div class="absolute top-4 right-4 bg-accent text-white text-sm font-medium py-1 px-3 rounded-full">
                                    珍稀物种
                                </div>
                            </c:if>
                            <div class="absolute top-4 left-4">
                                <span class="conservation-badge
                                    ${animal.conservationStatus == 'LC' ? 'bg-conservation-lc text-white' : ''}
                                    ${animal.conservationStatus == 'NT' ? 'bg-conservation-nt text-white' : ''}
                                    ${animal.conservationStatus == 'VU' ? 'bg-conservation-vu text-dark' : ''}
                                    ${animal.conservationStatus == 'EN' ? 'bg-conservation-en text-white' : ''}
                                    ${animal.conservationStatus == 'CR' ? 'bg-conservation-cr text-white' : ''}
                                    ${animal.conservationStatus == 'EW' ? 'bg-conservation-ew text-white' : ''}
                                    ${animal.conservationStatus == 'EX' ? 'bg-conservation-ex text-white' : ''}
                                    ">
                                        ${animal.conservationStatus}
                                </span>
                            </div>
                        </div>
                        <div class="p-8">
                            <h3 class="text-2xl font-semibold mb-3 text-dark">${animal.name}</h3>
                            <div class="flex items-center mb-4">
                                <span class="text-sm bg-primary/10 text-primary py-1 px-3 rounded-full">${animal.category}</span>
                            </div>
                            <p class="text-gray-600 mb-6 leading-relaxed">${fn:substring(animal.description, 0, 150)}${fn:length(animal.description) > 150 ? '...' : ''}</p>
                            <div class="flex flex-wrap justify-between items-center gap-4">
                                <span class="text-base text-gray-500"><i class="fa fa-map-marker mr-2"></i> ${animal.habitat}</span>
                                <a href="${pageContext.request.contextPath}/als/detail?id=${animal.id}" class="px-5 py-2 bg-primary text-white rounded-lg font-medium hover:bg-primary/90 transition-colors">
                                    查看详情 <i class="fa fa-arrow-right ml-1"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <!-- 下一页按钮 -->
            <c:choose>
                <c:when test="${currentPage >= totalPages}">
                    <button class="page-btn disabled w-12 h-12 md:w-16 md:h-16 rounded-full bg-primary/10 text-primary flex items-center justify-center border border-primary/20" disabled>
                        <i class="fa fa-chevron-right text-xl"></i>
                    </button>
                </c:when>
                <c:otherwise>
                    <a href="${nextUrl}" class="page-btn w-12 h-12 md:w-16 md:h-16 rounded-full bg-primary text-white flex items-center justify-center shadow-md">
                        <i class="fa fa-chevron-right text-xl"></i>
                    </a>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- 分页信息（保留，调整样式） -->
        <div class="mt-12 flex flex-col items-center justify-center space-y-4">
            <span class="text-gray-600 text-center">
                第 ${currentPage}/${totalPages} 页 | 共 ${total} 种动物 | 每页展示 1 种
            </span>
            <!-- 页码快速跳转（可选保留） -->
            <div class="flex space-x-2">
                <c:forEach begin="${startPage}" end="${endPage}" var="num">
                    <c:url var="pageUrl" value="${pageContext.request.contextPath}/als">
                        <c:param name="page" value="${num}"/>
                        <c:if test="${not empty category}">
                            <c:param name="category" value="${category}"/>
                        </c:if>
                    </c:url>
                    <c:if test="${num == currentPage}">
                        <a href="${pageUrl}" class="px-4 py-2 text-white bg-primary border border-primary rounded-md">${num}</a>
                    </c:if>
                    <c:if test="${num != currentPage}">
                        <a href="${pageUrl}" class="px-4 py-2 text-gray-600 bg-white border border-gray-300 rounded-md hover:bg-gray-100">${num}</a>
                    </c:if>
                </c:forEach>
            </div>
        </div>
    </div>
</main>

<!-- 页脚（保持不变） -->
<footer class="bg-dark text-white py-12">
    <div class="container mx-auto px-4">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-8">
            <div>
                <h3 class="text-xl font-bold mb-4">动物世界</h3>
                <p class="text-gray-400 mb-4">探索地球上最神奇的生物，了解它们的生活习性和保护现状。</p>
                <div class="flex space-x-4">
                    <a href="#" class="text-gray-400 hover:text-white transition-colors">
                        <i class="fa fa-facebook"></i>
                    </a>
                    <a href="#" class="text-gray-400 hover:text-white transition-colors">
                        <i class="fa fa-twitter"></i>
                    </a>
                    <a href="#" class="text-gray-400 hover:text-white transition-colors">
                        <i class="fa fa-instagram"></i>
                    </a>
                    <a href="#" class="text-gray-400 hover:text-white transition-colors">
                        <i class="fa fa-youtube-play"></i>
                    </a>
                </div>
            </div>
            <div>
                <h3 class="text-lg font-semibold mb-4">快速链接</h3>
                <ul class="space-y-2">
                    <li><a href="${pageContext.request.contextPath}/als" class="text-gray-400 hover:text-white transition-colors">首页</a></li>
                    <li><a href="${pageContext.request.contextPath}/als" class="text-gray-400 hover:text-white transition-colors">动物列表</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">关于我们</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">联系我们</a></li>
                </ul>
            </div>
            <div>
                <h3 class="text-lg font-semibold mb-4">动物分类</h3>
                <ul class="space-y-2">
                    <li><a href="${pageContext.request.contextPath}/als?category=哺乳动物" class="text-gray-400 hover:text-white transition-colors">哺乳动物</a></li>
                    <li><a href="${pageContext.request.contextPath}/als?category=鸟类" class="text-gray-400 hover:text-white transition-colors">鸟类</a></li>
                    <li><a href="${pageContext.request.contextPath}/als?category=爬行动物" class="text-gray-400 hover:text-white transition-colors">爬行动物</a></li>
                    <li><a href="${pageContext.request.contextPath}/als?category=两栖动物" class="text-gray-400 hover:text-white transition-colors">两栖动物</a></li>
                </ul>
            </div>
            <div>
                <h3 class="text-lg font-semibold mb-4">联系我们</h3>
                <ul class="space-y-2">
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
    const menuBtn = document.getElementById('menuBtn-toggle');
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
        if (mobileMenu.classList.contains('hidden')) {
            mobileMenu.classList.remove('hidden');
            menuBtn.innerHTML = '<i class="fa fa-times text-xl"></i>';
        } else {
            mobileMenu.classList.add('hidden');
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
