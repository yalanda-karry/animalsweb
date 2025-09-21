<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的购物车 - 动物世界</title>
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
    <!-- 自定义样式 -->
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
        .input-focus:focus {
            outline: none;
            outline-offset: 0;
            box-shadow: 0 0 0 2px rgba(30, 136, 229, 0.5);
            border-color: #1E88E5;
        }
        .quantity-btn {
            width: 2rem;
            height: 2rem;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid #e5e7eb;
            background-color: white;
            color: #4b5563;
            transition: background-color 0.2s;
        }
        .quantity-btn:hover {
            background-color: #f3f4f6;
        }
        .quantity-btn:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }
    </style>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
</head>
<body class="font-inter bg-light text-dark antialiased min-h-screen flex flex-col">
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
            <c:if test="${not empty sessionScope.cart and sessionScope.cart.getTotalItems() > 0}">
                <span class="absolute top-[-8px] right-[-8px] w-5 h-5 rounded-full bg-red-500 text-white text-xs flex items-center justify-center">
                        ${sessionScope.cart.getTotalItems()}
                </span>
            </c:if>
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
                    <c:if test="${not empty sessionScope.cart and sessionScope.cart.getTotalItems() > 0}">
                        <span class="ml-2 w-5 h-5 rounded-full bg-primary text-white text-xs flex items-center justify-center">
                                ${sessionScope.cart.getTotalItems()}
                        </span>
                    </c:if>
                </a>
            </nav>
        </div>
    </div>
</header>

<main class="flex-grow pt-24 md:pt-32 pb-16 px-4">
    <div class="container mx-auto max-w-5xl">
        <div class="text-center mb-12">
            <h1 class="text-[clamp(1.8rem,4vw,2.5rem)] font-bold text-dark mb-3">我的购物车</h1>
            <p class="text-gray-600">查看已选择的门票，调整数量或前往结账</p>
        </div>
        <!-- 购物车为空的状态-->
        <c:if test="${empty sessionScope.cart or sessionScope.cart.getItems().isEmpty()}">
            <div class="bg-white rounded-2xl shadow-lg p-10 md:p-16 text-center">
                <div class="w-24 h-24 mx-auto mb-6 bg-primary/10 rounded-full flex items-center justify-center">
                    <i class="fa fa-shopping-cart text-primary text-4xl"></i>
                </div>
                <h2 class="text-xl font-semibold text-dark mb-3">您的购物车还是空的</h2>
                <p class="text-gray-600 mb-8 max-w-md mx-auto">快去挑选心仪的门票，开启奇妙的动物之旅吧！</p>
                <a href="${pageContext.request.contextPath}/ticket" class="inline-block bg-primary hover:bg-primary/90 text-white font-medium py-3 px-8 rounded-full btn-hover shadow-lg">
                    <i class="fa fa-ticket-alt mr-2"></i>去购票
                </a>
            </div>
        </c:if>

        <!-- 购物车有商品状态 -->
        <c:if test="${not empty sessionScope.cart and not sessionScope.cart.getItems().isEmpty()}">
            <div class="bg-white rounded-2xl shadow-lg overflow-hidden mb-8">
                <div class="p-6 md:p-8">
                    <!-- 关键修复1：表单添加隐藏的quantity字段 -->
                    <form action="${pageContext.request.contextPath}/cart" method="post" id="cartForm">
                        <input type="hidden" name="ticketId" id="ticketIdInput">
                        <input type="hidden" name="quantity" id="quantityInput">

                        <div class="overflow-x-auto">
                            <table class="w-full min-w-[640px]">
                                <thead>
                                <tr class="border-b border-gray-200">
                                    <th class="py-4 px-3 text-left text-gray-600 font-medium">门票类型</th>
                                    <th class="py-4 px-3 text-left text-gray-600 font-medium">单价</th>
                                    <th class="py-4 px-3 text-left text-gray-600 font-medium">数量</th>
                                    <th class="py-4 px-3 text-left text-gray-600 font-medium">小计</th>
                                    <th class="py-4 px-3 text-left text-gray-600 font-medium">操作</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="entry" items="${sessionScope.cart.getItems()}">
                                    <c:set var="cartItem" value="${entry.value}" />
                                    <tr class="border-b border-gray-100 hover:bg-gray-50 transition-colors">
                                        <td class="py-5 px-3">
                                            <div class="font-medium text-dark">${cartItem.getTicket().getType()}</div>
                                        </td>
                                        <td class="py-5 px-3">
                                            <span class="text-primary font-medium">¥${cartItem.getTicket().getPrice()}</span>
                                        </td>
                                        <td class="py-5 px-3">
                                            <div class="flex items-center">
                                                <!-- 减少数量按钮 -->
                                                <button type="button"
                                                        onclick="submitQuantity(${cartItem.getTicket().getId()}, ${cartItem.getQuantity() - 1}, 'update')"
                                                        class="quantity-btn rounded-l-lg"
                                                        <c:if test="${cartItem.getQuantity() <= 1}">disabled</c:if>>
                                                    <i class="fa fa-minus text-sm"></i>
                                                </button>

                                                <!-- 数量输入框 -->
                                                <input type="number"
                                                       id="quantity-${cartItem.getTicket().getId()}"
                                                       value="${cartItem.getQuantity()}"
                                                       min="1"
                                                       max="10"
                                                       onchange="submitQuantity(${cartItem.getTicket().getId()}, this.value, 'update')"
                                                       class="w-16 h-8 text-center border-y border-gray-300 input-focus transition-all">

                                                <!-- 增加数量按钮 -->
                                                <button type="button"
                                                        onclick="submitQuantity(${cartItem.getTicket().getId()}, ${cartItem.getQuantity() + 1}, 'update')"
                                                        class="quantity-btn rounded-r-lg"
                                                        <c:if test="${cartItem.getQuantity() >= 10}">disabled</c:if>>
                                                    <i class="fa fa-plus text-sm"></i>
                                                </button>
                                            </div>
                                        </td>
                                        <td class="py-5 px-3">
                                            <span class="font-medium">¥${cartItem.getSubtotal()}</span>
                                        </td>
                                        <td class="py-5 px-3">
                                            <button type="submit"
                                                    name="action"
                                                    value="remove"
                                                    onclick="this.form.ticketId.value='${cartItem.getTicket().getId()}'; return confirm('确定要删除该门票吗？')"
                                                    class="text-red-500 hover:text-red-600 transition-colors flex items-center">
                                                <i class="fa fa-trash-o mr-1"></i> 删除
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>

                        <div class="flex flex-col sm:flex-row justify-between items-center mt-10 gap-4">
                            <div class="flex flex-wrap gap-4">
                                <button type="submit"
                                        name="action"
                                        value="clear"
                                        onclick="return confirm('确定要清空购物车吗？')"
                                        class="bg-white border border-gray-300 text-gray-700 hover:bg-gray-50 font-medium py-2.5 px-6 rounded-lg btn-hover">
                                    <i class="fa fa-trash mr-2"></i>清空购物车
                                </button>
                                <a href="${pageContext.request.contextPath}/ticket"
                                   class="bg-white border border-primary text-primary hover:bg-primary/5 font-medium py-2.5 px-6 rounded-lg btn-hover">
                                    <i class="fa fa-plus mr-2"></i>继续购票
                                </a>
                            </div>
                            <a href="${pageContext.request.contextPath}/checkout"
                               class="bg-primary hover:bg-primary/90 text-white font-medium py-2.5 px-8 rounded-lg btn-hover shadow-lg">
                                <i class="fa fa-credit-card mr-2"></i>去结账
                            </a>
                        </div>
                    </form>
                </div>
            </div>
        </c:if>
    </div>
</main>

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

    // 更新数量功能 - 修复版
    function submitQuantity(ticketId, quantity, actionType) {
        // 1. 验证数量范围
        quantity = parseInt(quantity);
        if (isNaN(quantity) || quantity < 1 || quantity > 10) {
            alert('请输入1-10之间的数量');
            const input = document.getElementById(`quantity-${ticketId}`);
            if (input) input.value = input.value;
            return;
        }

        // 2. 更新输入框显示
        const input = document.getElementById(`quantity-${ticketId}`);
        if (input) input.value = quantity;

        // 3. 设置表单字段并提交
        const form = document.getElementById('cartForm');
        if (form) {
            document.getElementById('ticketIdInput').value = ticketId;
            document.getElementById('quantityInput').value = quantity;

            let actionInput = form.querySelector('input[name="action"]');
            if (!actionInput) {
                actionInput = document.createElement('input');
                actionInput.type = 'hidden';
                actionInput.name = 'action';
                form.appendChild(actionInput);
            }
            actionInput.value = actionType;

            form.submit();
        }
    }

    // 调试用：检查购物车数据是否存在
    window.addEventListener('DOMContentLoaded', function() {
        <c:if test="${not empty sessionScope.cart}">
        console.log('购物车数据:', {
            总数量: ${sessionScope.cart.getTotalItems()},
            总金额: ${sessionScope.cart.getTotalPrice()},
            商品数量: ${sessionScope.cart.getItems().size()}
        });
        </c:if>
        <c:if test="${empty sessionScope.cart}">
        console.log('购物车为空');
        </c:if>
    });
</script>
</body>
</html>
