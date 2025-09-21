<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.zoo.model.ReviewStore" %>
<%@ page import="com.zoo.model.Review" %>
<%@ page import="java.util.List" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%= request.getAttribute("animals") %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <%
        List<Review> reviews = ReviewStore.getReviews();
        request.setAttribute("reviews", reviews);
    %>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>动物世界 - 探索自然的奇迹</title>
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
    </style>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
</head>
<body class="font-inter bg-light text-dark antialiased">
<header class="fixed top-0 left-0 w-full z-50 transition-all duration-300" id="navbar">
    <div class="container mx-auto px-4 py-3 flex items-center justify-between">
        <a href="${pageContext.request.contextPath}/p/login.png" class="flex items-center space-x-2">
            <i class="fa fa-paw text-accent text-2xl"></i>
            <span class="text-xl font-bold text-primary">动物世界</span>
        </a>
        <nav class="hidden md:flex items-center space-x-8">
            <a href="${pageContext.request.contextPath}/common/home.jsp" class="text-primary font-medium border-b-2 border-primary py-1">首页</a>
            <a href="${pageContext.request.contextPath}/views/ticket.jsp"
               class="text-dark hover:text-primary transition-colors duration-200 py-1">动物园购票页面</a>
        </nav>
        <button class="md:hidden text-dark focus:outline-none" id="menuBtn">
            <i class="fa fa-bars text-xl"></i>
        </button>
    </div>
    <div class="md:hidden bg-white shadow-lg absolute w-full left-0 top-full transform -translate-y-full opacity-0 transition-all duration-300 pointer-events-none"
         id="mobileMenu">
        <div class="container mx-auto px-4 py-3">
            <nav class="flex flex-col space-y-4">
                <a href="${pageContext.request.contextPath}/common/home.jsp"
                   class="text-primary font-medium py-2 border-b border-gray-100">首页</a>
                <a href="${pageContext.request.contextPath}/views/ticket.jsp"
                   class="text-dark hover:text-primary transition-colors duration-200 py-2 border-b border-gray-100">动物园购票页面</a>
            </nav>
        </div>
    </div>
</header>
<section class="pt-24 md:pt-32 pb-16 md:pb-24 bg-gradient-to-br from-primary/5 to-secondary/5">
    <div class="container mx-auto px-4">
        <div class="flex flex-col md:flex-row items-center">
            <div class="md:w-1/2 mb-10 md:mb-0">
                <h1 class="text-[clamp(2rem,5vw,3.5rem)] font-bold leading-tight text-dark mb-4">
                    探索<span class="text-primary">自然</span>的奇迹
                </h1>
                <p class="text-gray-600 text-lg mb-8 max-w-lg">
                    走进丰富多彩的动物世界，了解地球上最令人惊叹的生物多样性。从热带雨林到广袤草原，我们带你领略大自然的魅力。
                </p>
                <div class="flex flex-col sm:flex-row space-y-4 sm:space-y-0 sm:space-x-4">
                    <a href="${pageContext.request.contextPath}/views/ticket.jsp"
class="bg-primary hover:bg-primary/90 text-white font-medium py-3 px-8 rounded-full transition-all duration-300 shadow-lg hover:shadow-xl transform hover:-translate-y-1 text-center">
                        购买门票
                    </a>
                    <a href="${pageContext.request.contextPath}/views/animals.jsp"
class="bg-white hover:bg-gray-50 text-primary border border-primary font-medium py-3 px-8 rounded-full transition-all duration-300 shadow-md hover:shadow-lg transform hover:-translate-y-1 text-center">
                        探索动物
                    </a>
                </div>
            </div>
            <div class="md:w-1/2 relative">
                <div class="relative z-10 rounded-2xl overflow-hidden shadow-2xl transform rotate-2 hover:rotate-0 transition-all duration-500">
                    <img src="${pageContext.request.contextPath}/p/login.png" alt="野生动物" class="w-full h-auto">
                </div>
                <div class="absolute -bottom-6 -left-6 w-32 h-32 bg-accent/20 rounded-full -z-10 blur-xl"></div>
                <div class="absolute -top-6 -right-6 w-40 h-40 bg-primary/20 rounded-full -z-10 blur-xl"></div>
            </div>
        </div>
    </div>
</section>
<section class="py-16 bg-white" id="animals">
    <div class="container mx-auto px-4">
        <div class="text-center mb-12">
            <h2 class="text-[clamp(1.5rem,3vw,2.5rem)] font-bold text-dark mb-4">动物分类</h2>
            <p class="text-gray-600 max-w-2xl mx-auto">探索不同类别的动物，了解它们的生活习性和栖息地。</p>
        </div>
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-8">
            <div class="bg-white rounded-xl shadow-md overflow-hidden card-hover">
                <div class="h-48 overflow-hidden">
                    <img src="${pageContext.request.contextPath}/p/buru.png" alt="哺乳动物" class="w-full h-full object-cover transition-transform duration-500 hover:scale-110">
                </div>
                <div class="p-6">
                    <h3 class="text-xl font-semibold mb-2 text-dark">哺乳动物</h3>
                    <p class="text-gray-600 mb-4">恒温脊椎动物，具有乳腺，大多数种类胎生。</p>
                    <a href="${pageContext.request.contextPath}/animal?category=哺乳动物" class="text-primary font-medium inline-flex items-center">
                        了解更多 <i class="fa fa-arrow-right ml-2 text-sm"></i>
                    </a>
                </div>
            </div>
            <div class="bg-white rounded-xl shadow-md overflow-hidden card-hover">
                <div class="h-48 overflow-hidden">
                    <img src="${pageContext.request.contextPath}/p/bird.png"  alt="鸟类" class="w-full h-full object-cover transition-transform duration-500 hover:scale-110">
                </div>
                <div class="p-6">
                    <h3 class="text-xl font-semibold mb-2 text-dark">鸟类</h3>
                    <p class="text-gray-600 mb-4">体表被覆羽毛，有翼，恒温，卵生的高等脊椎动物。</p>
                    <a href="${pageContext.request.contextPath}/animal?category=鸟类" class="text-primary font-medium inline-flex items-center">
                        了解更多 <i class="fa fa-arrow-right ml-2 text-sm"></i>
                    </a>
                </div>
            </div>
            <div class="bg-white rounded-xl shadow-md overflow-hidden card-hover">
                <div class="h-48 overflow-hidden">
                    <img src="${pageContext.request.contextPath}/p/paxing.png"  alt="爬行动物" class="w-full h-full object-cover transition-transform duration-500 hover:scale-110">
                </div>
                <div class="p-6">
                    <h3 class="text-xl font-semibold mb-2 text-dark">爬行动物</h3>
                    <p class="text-gray-600 mb-4">体表有角质鳞片或硬甲，用肺呼吸，在陆地上产卵。</p>
                    <a href="${pageContext.request.contextPath}/animal?category=爬行动物" class="text-primary font-medium inline-flex items-center">
                        了解更多 <i class="fa fa-arrow-right ml-2 text-sm"></i>
                    </a>
                </div>
            </div>
            <div class="bg-white rounded-xl shadow-md overflow-hidden card-hover">
                <div class="h-48 overflow-hidden">
                    <img src="${pageContext.request.contextPath}/p/liangqi.png" alt="两栖动物" class="w-full h-full object-cover transition-transform duration-500 hover:scale-110">
                </div>
                <div class="p-6">
                    <h3 class="text-xl font-semibold mb-2 text-dark">两栖动物</h3>
                    <p class="text-gray-600 mb-4">幼体生活在水中，用鳃呼吸，成体水陆两栖，用肺呼吸。</p>
                    <a href="${pageContext.request.contextPath}/animal?category=两栖动物" class="text-primary font-medium inline-flex items-center">
                        了解更多 <i class="fa fa-arrow-right ml-2 text-sm"></i>
                    </a>
                </div>
            </div>
        </div>
    </div>
</section>
<section class="py-16 bg-gray-50">
    <div class="container mx-auto px-4">
        <div class="text-center mb-12">
            <h2 class="text-[clamp(1.5rem,3vw,2.5rem)] font-bold text-dark mb-4">特色动物展示</h2>
            <p class="text-gray-600 max-w-2xl mx-auto">认识我们动物园的明星居民，每一种都有其独特的魅力。</p>
        </div>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
            <c:forEach items="${animals}" var="animal" varStatus="status">
                <div class="bg-white rounded-xl overflow-hidden shadow-md card-hover">
                    <div class="relative">
                        <img src="${animal.imageUrl}" alt="${animal.name}" class="w-full h-64 object-cover">
                        <c:if test="${animal.isEndangered}">
                            <div class="absolute top-4 right-4 bg-accent text-white text-sm font-medium py-1 px-3 rounded-full">
                                珍稀物种
                            </div>
                        </c:if>
                    </div>
                    <div class="p-6">
                        <h3 class="text-xl font-semibold mb-2 text-dark">${animal.name}</h3>
                        <div class="flex items-center mb-3">
                            <span class="text-xs bg-primary/10 text-primary py-1 px-2 rounded-full">${animal.category}</span>
                        </div>
                        <p class="text-gray-600 mb-4">${fn:substring(animal.description, 0, 100)}...</p>
                        <div class="flex justify-between items-center">
                            <span class="text-sm text-gray-500"><i class="fa fa-map-marker mr-1"></i> ${animal.habitat}</span>
                            <a href="${pageContext.request.contextPath}/als?id=${animal.id}" class="text-primary font-medium">详情</a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
        <div class="text-center mt-12">
            <a href="${pageContext.request.contextPath}/als"
class="inline-flex items-center justify-center bg-white hover:bg-gray-50 text-primary border border-primary font-medium py-3 px-8 rounded-full transition-all duration-300 shadow-md hover:shadow-lg">
                查看更多动物 <i class="fa fa-long-arrow-right ml-2"></i>
            </a>
        </div>
    </div>
</section>
<section class="py-16 bg-white">
    <div class="container mx-auto px-4">
        <div class="text-center mb-12">
            <h2 class="text-[clamp(1.5rem,3vw,2.5rem)] font-bold text-dark mb-4">为什么选择我们的动物园</h2>
            <p class="text-gray-600 max-w-2xl mx-auto">我们致力于提供优质的动物观赏体验，同时注重动物保护和教育。</p>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
            <div class="flex flex-col items-center text-center p-6 rounded-xl bg-primary/5">
                <div class="w-16 h-16 rounded-full bg-primary/20 flex items-center justify-center mb-6">
                    <i class="fa fa-heart text-primary text-2xl"></i>
                </div>
                <h3 class="text-xl font-semibold mb-3 text-dark">动物福利优先</h3>
                <p class="text-gray-600">我们严格遵循动物福利标准，确保每一位动物居民都能健康快乐地生活。</p>
            </div>
            <div class="flex flex-col items-center text-center p-6 rounded-xl bg-secondary/5">
                <div class="w-16 h-16 rounded-full bg-secondary/20 flex items-center justify-center mb-6">
                    <i class="fa fa-book text-secondary text-2xl"></i>
                </div>
                <h3 class="text-xl font-semibold mb-3 text-dark">教育与保护</h3>
                <p class="text-gray-600">通过互动展览和教育项目，提高公众对野生动物保护的认识和责任感。</p>
            </div>
            <div class="flex flex-col items-center text-center p-6 rounded-xl bg-accent/5">
                <div class="w-16 h-16 rounded-full bg-accent/20 flex items-center justify-center mb-6">
                    <i class="fa fa-camera text-accent text-2xl"></i>
                </div>
                <h3 class="text-xl font-semibold mb-3 text-dark">沉浸式体验</h3>
                <p class="text-gray-600">提供多种观赏方式，包括近距离接触、动物表演和主题游览，让您沉浸在自然世界中。</p>
            </div>
        </div>
    </div>
</section>
<section class="py-16 bg-gray-50">
    <div class="container mx-auto px-4">
        <div class="text-center mb-12">
            <h2 class="text-[clamp(1.5rem,3vw,2.5rem)] font-bold text-dark mb-4">游客评价</h2>
            <p class="text-gray-600 max-w-2xl mx-auto">听听其他游客对我们动物园的体验和感受。</p>
        </div>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
            <c:forEach items="${reviews}" var="review">
                <div class="bg-white p-6 rounded-xl shadow-md">
                    <div class="flex items-center mb-4">
                        <img src="${pageContext.request.contextPath}/p/${review.avatar}" alt="${review.username}" class="w-12 h-12 rounded-full object-cover">
                        <div class="ml-4">
                            <h4 class="font-semibold text-dark">${review.username}</h4>
                            <div class="flex text-yellow-400 mt-1">
                                <c:forEach begin="1" end="${review.rating}">
                                    <i class="fa fa-star"></i>
                                </c:forEach>
                                <c:forEach begin="${review.rating + 1}" end="5">
                                    <i class="fa fa-star-o"></i>
                                </c:forEach>
                            </div>
                        </div>
                    </div>
                    <p class="text-gray-600 italic">${fn:escapeXml(review.content)}</p>
                    <div class="text-xs text-gray-500 mt-2">
                        <i class="fa fa-clock-o mr-1"></i>
                        <fmt:formatDate value="${review.createTime}" pattern="yyyy-MM-dd HH:mm" />
                    </div>
                </div>
            </c:forEach>
            <c:if test="${empty reviews}">
                <div class="bg-white p-6 rounded-xl shadow-md">
                    <div class="flex items-center mb-4">
                        <img src="https://picsum.photos/id/64/100/100" alt="用户头像" class="w-12 h-12 rounded-full object-cover">
                        <div class="ml-4">
                            <h4 class="font-semibold text-dark">张小明</h4>
                            <div class="flex text-yellow-400 mt-1">
                                <i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i>
                            </div>
                        </div>
                    </div>
                    <p class="text-gray-600 italic">"这是我去过的最棒的动物园之一！动物们看起来很健康，环境也很干净。孩子们特别喜欢企鹅馆和大熊猫展区。"</p>
                </div>
                <div class="bg-white p-6 rounded-xl shadow-md">
                    <div class="flex items-center mb-4">
                        <img src="https://picsum.photos/id/65/100/100" alt="用户头像" class="w-12 h-12 rounded-full object-cover">
                        <div class="ml-4">
                            <h4 class="font-semibold text-dark">李华</h4>
                            <div class="flex text-yellow-400 mt-1">
                                <i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star-half-o"></i>
                            </div>
                        </div>
                    </div>
                    <p class="text-gray-600 italic">"动物园的布局很合理，一天下来不会太累。工作人员非常专业，对动物的知识很了解。强烈推荐家庭出游！"</p>
                </div>
                <div class="bg-white p-6 rounded-xl shadow-md">
                    <div class="flex items-center mb-4">
                        <img src="https://picsum.photos/id/91/100/100" alt="用户头像" class="w-12 h-12 rounded-full object-cover">
                        <div class="ml-4">
                            <h4 class="font-semibold text-dark">王芳</h4>
                            <div class="flex text-yellow-400 mt-1">
                                <i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star"></i><i class="fa fa-star-o"></i>
                            </div>
                        </div>
                    </div>
                    <p class="text-gray-600 italic">"带外国朋友来参观，他们对这里的设施和动物保护工作印象深刻。尤其是长颈鹿喂食体验，非常值得一试！"</p>
                </div>
            </c:if>
        </div>
        <div class="text-center mt-12">
            <a href="${pageContext.request.contextPath}/views/addReview.jsp"
               class="bg-primary hover:bg-primary/90 text-white font-medium py-3 px-8 rounded-full transition-all duration-300 shadow-lg hover:shadow-xl transform hover:-translate-y-1">
                <i class="fa fa-pencil mr-2"></i> 发表你的评价
            </a>
        </div>
    </div>
</section>
<section class="py-16 bg-primary/10 relative overflow-hidden">
    <div class="absolute top-0 right-0 w-64 h-64 bg-primary/20 rounded-full -mr-32 -mt-32 blur-3xl"></div>
    <div class="absolute bottom-0 left-0 w-96 h-96 bg-primary/20 rounded-full -ml-48 -mb-48 blur-3xl"></div>
    <div class="container mx-auto px-4 relative z-10">
        <div class="max-w-3xl mx-auto text-center">
            <h2 class="text-[clamp(1.5rem,3vw,2.5rem)] font-bold text-dark mb-4">准备好开启您的动物之旅了吗？</h2>
            <p class="text-gray-600 mb-8">购买门票，与家人朋友一起探索神奇的动物世界。</p>

            <div class="flex flex-col sm:flex-row justify-center space-y-4 sm:space-y-0 sm:space-x-4">
                <a href="${pageContext.request.contextPath}/views/ticket.jsp"
                   class="bg-primary hover:bg-primary/90 text-white font-medium py-3 px-8 rounded-full transition-all duration-300 shadow-lg hover:shadow-xl transform hover:-translate-y-1">
                    立即购票
                </a>
                <a href="#"
                   class="bg-white hover:bg-gray-50 text-primary border border-primary font-medium py-3 px-8 rounded-full transition-all duration-300 shadow-md hover:shadow-lg transform hover:-translate-y-1">
                    了解票价详情
                </a>
            </div>

            <div class="mt-12 flex flex-wrap justify-center gap-8">
                <div class="text-center">
                    <div class="text-3xl font-bold text-primary mb-2">30+</div>
                    <p class="text-gray-600">动物展区</p>
                </div>
                <div class="text-center">
                    <div class="text-3xl font-bold text-primary mb-2">500+</div>
                    <p class="text-gray-600">动物种类</p>
                </div>
                <div class="text-center">
                    <div class="text-3xl font-bold text-primary mb-2">10万+</div>
                    <p class="text-gray-600">年游客量</p>
                </div>
                <div class="text-center">
                    <div class="text-3xl font-bold text-primary mb-2">12</div>
                    <p class="text-gray-600">特色体验</p>
                </div>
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
                    <a href="#" class="text-gray-400 hover:text-white transition-colors">
                        <i class="fa fa-weixin text-xl"></i>
                    </a>
                    <a href="#" class="text-gray-400 hover:text-white transition-colors">
                        <i class="fa fa-weibo text-xl"></i>
                    </a>
                    <a href="#" class="text-gray-400 hover:text-white transition-colors">
                        <i class="fa fa-instagram text-xl"></i>
                    </a>
                    <a href="#" class="text-gray-400 hover:text-white transition-colors">
                        <i class="fa fa-youtube-play text-xl"></i>
                    </a>
                </div>
            </div>
            <div>
                <h4 class="text-lg font-semibold mb-6">快速链接</h4>
                <ul class="space-y-3">
                    <li><a href="${pageContext.request.contextPath}/" class="text-gray-400 hover:text-white transition-colors">首页</a></li>
                    <li><a href="${pageContext.request.contextPath}/ticket" class="text-gray-400 hover:text-white transition-colors">动物园购票页面</a></li>
                    <li><a href="${pageContext.request.contextPath}/animals" class="text-gray-400 hover:text-white transition-colors">动物展览</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">教育项目</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">关于我们</a></li>
                </ul>
            </div>
            <div>
                <h4 class="text-lg font-semibold mb-6">联系我们</h4>
                <ul class="space-y-3">
                    <li class="flex items-start">
                        <i class="fa fa-map-marker text-accent mt-1 mr-3"></i>
                        <span class="text-gray-400">大连市开发区辽河西路18号</span>
                    </li>
                    <li class="flex items-center">
                        <i class="fa fa-phone text-accent mr-3"></i>
                        <span class="text-gray-400">010-12345678</span>
                    </li>
                    <li class="flex items-center">
                        <i class="fa fa-envelope text-accent mr-3"></i>
                        <span class="text-gray-400">info@zooexample.com</span>
                    </li>
                    <li class="flex items-center">
                        <i class="fa fa-clock-o text-accent mr-3"></i>
                        <span class="text-gray-400">9:00 - 17:00 (全年无休)</span>
                    </li>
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
    document.addEventListener("DOMContentLoaded", function() {
        const images = document.querySelectorAll('img');
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('opacity-100');
                    entry.target.classList.remove('opacity-0', 'scale-95');
                    observer.unobserve(entry.target);
                }
            });
        }, { threshold: 0.1 });
        images.forEach(img => {
            img.classList.add('transition-all', 'duration-700', 'opacity-0', 'scale-95');
            observer.observe(img);
        });
    });
</script>
</body>
</html>