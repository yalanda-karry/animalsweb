<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${animal.name} - 动物详情 | 动物世界</title>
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
      .conservation-badge {
        text-transform: uppercase;
        font-size: 0.875rem;
        padding: 0.375rem 0.75rem;
        border-radius: 0.375rem;
        font-weight: 600;
      }
      .info-card {
        transition: box-shadow 0.3s ease;
      }
      .info-card:hover {
        box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05);
      }
    }
  </style>
</head>
<body class="font-inter bg-gray-50 text-dark">
<!-- 导航栏（与列表页一致） -->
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
    <!-- 返回按钮 -->
    <div class="mb-8">
      <a href="${pageContext.request.contextPath}/als" class="inline-flex items-center text-primary hover:text-primary/80 transition-colors">
        <i class="fa fa-chevron-left mr-2"></i>
        <span>返回动物列表</span>
      </a>
    </div>

    <!-- 动物详情主体 -->
    <div class="max-w-5xl mx-auto bg-white rounded-2xl shadow-md overflow-hidden">
      <!-- 顶部图片区 -->
      <div class="relative">
        <img src="${pageContext.request.contextPath}/photo/${animal.imageUrl}"
             alt="${animal.name}"
             class="w-full h-[400px] object-cover">
        <!-- 珍稀物种标签 -->
        <c:if test="${animal.isEndangered == 1}">
          <div class="absolute top-6 right-6 bg-accent text-white text-lg font-medium py-2 px-4 rounded-full">
            <i class="fa fa-star mr-2"></i>珍稀物种
          </div>
        </c:if>
        <!-- 保护状态标签 -->
        <div class="absolute top-6 left-6">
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
                        <c:choose>
                          <c:when test="${animal.conservationStatus == 'LC'}">无危</c:when>
                          <c:when test="${animal.conservationStatus == 'NT'}">近危</c:when>
                          <c:when test="${animal.conservationStatus == 'VU'}">易危</c:when>
                          <c:when test="${animal.conservationStatus == 'EN'}">濒危</c:when>
                          <c:when test="${animal.conservationStatus == 'CR'}">极危</c:when>
                          <c:when test="${animal.conservationStatus == 'EW'}">野外灭绝</c:when>
                          <c:when test="${animal.conservationStatus == 'EX'}">灭绝</c:when>
                        </c:choose>
                    </span>
        </div>
      </div>

      <!-- 基本信息区 -->
      <div class="p-8 md:p-12">
        <div class="flex flex-col md:flex-row md:items-center justify-between mb-8">
          <div>
            <h1 class="text-[clamp(2rem,4vw,3rem)] font-bold text-dark mb-2">${animal.name}</h1>
            <span class="inline-block px-4 py-1.5 bg-primary/10 text-primary rounded-full text-sm font-medium">
              ${animal.category}
            </span>
          </div>
          <div class="mt-4 md:mt-0 flex items-center space-x-4">
            <a href="#conservation" class="px-5 py-2 bg-primary text-white rounded-lg font-medium hover:bg-primary/90 transition-colors">
              保护信息 <i class="fa fa-shield ml-1"></i>
            </a>
          </div>
        </div>

        <!-- 简介 -->
        <div class="mb-10">
          <h2 class="text-xl font-semibold mb-4 text-dark">动物简介</h2>
          <p class="text-gray-600 leading-relaxed text-lg">
            ${animal.description}
          </p>
        </div>

        <!-- 详细信息网格 -->
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-10">
          <!-- 栖息地与分布 -->
          <div class="bg-gray-50 p-6 rounded-xl info-card">
            <div class="flex items-center mb-4">
              <div class="w-10 h-10 rounded-full bg-primary/10 flex items-center justify-center text-primary mr-3">
                <i class="fa fa-map-marker"></i>
              </div>
              <h3 class="text-lg font-semibold">栖息地与分布</h3>
            </div>
            <ul class="space-y-2 text-gray-600">
              <li class="flex">
                <span class="w-24 font-medium">栖息地：</span>
                <span>${animal.habitat}</span>
              </li>
              <li class="flex">
                <span class="w-24 font-medium">分布区域：</span>
                <span>${animal.distribution}</span>
              </li>
              <li class="flex">
                <span class="w-24 font-medium">园区位置：</span>
                <span>${animal.location}</span>
              </li>
              <li class="flex">
                <span class="w-24 font-medium">最佳观赏时间：</span>
                <span>${animal.bestTime}</span>
              </li>
            </ul>
          </div>

          <!-- 生活习性 -->
          <div class="bg-gray-50 p-6 rounded-xl info-card">
            <div class="flex items-center mb-4">
              <div class="w-10 h-10 rounded-full bg-primary/10 flex items-center justify-center text-primary mr-3">
                <i class="fa fa-leaf"></i>
              </div>
              <h3 class="text-lg font-semibold">生活习性</h3>
            </div>
            <ul class="space-y-2 text-gray-600">
              <li class="flex">
                <span class="w-24 font-medium">食性：</span>
                <span>${animal.diet}</span>
              </li>
              <li class="flex">
                <span class="w-24 font-medium">寿命：</span>
                <span>${animal.lifespan}</span>
              </li>
              <li class="flex">
                <span class="w-24 font-medium">互动方式：</span>
                <span>${animal.interaction}</span>
              </li>
            </ul>
          </div>
        </div>

        <!-- 详细描述 -->
        <div class="mb-10">
          <h2 class="text-xl font-semibold mb-4 text-dark">详细描述</h2>
          <div class="bg-gray-50 p-6 rounded-xl text-gray-600 leading-relaxed">
            ${animal.detail}
          </div>
        </div>

        <!-- 保护信息 -->
        <div id="conservation" class="bg-gray-50 p-6 rounded-xl">
          <h2 class="text-xl font-semibold mb-4 text-dark">保护现状</h2>
          <div class="text-gray-600 leading-relaxed mb-4">
            ${animal.conservationlnfo}
          </div>
          <div class="flex items-center text-accent font-medium">
            <i class="fa fa-exclamation-circle mr-2"></i>
            <span>保护野生动物，维护生态平衡是我们共同的责任</span>
          </div>
        </div>
      </div>
    </div>
  </div>
</main>

<!-- 页脚（与列表页一致） -->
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
          <li><a href="${pageContext.request.contextPath}/common/home.jsp" class="text-gray-400 hover:text-white transition-colors">首页</a></li>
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
    </div>
    <div class="border-t border-gray-800 pt-8 text-center">
      <p class="text-gray-500">© 2025 动物世界动物园. 保留所有权利.</p>
    </div>
  </div>
</footer>

<script>
  // 导航栏滚动效果
  const navbar = document.getElementById('navbar');
  const menuBtn = document.getElementById('menu-toggle');
  const mobileMenu = document.getElementById('mobile-menu');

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

  // 平滑滚动（锚点跳转）
  document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
      e.preventDefault();
      const targetId = this.getAttribute('href');
      const targetElement = document.querySelector(targetId);
      if (targetElement) {
        window.scrollTo({
          top: targetElement.offsetTop - 100,
          behavior: 'smooth'
        });
      }
    });
  });
</script>
</body>
</html>