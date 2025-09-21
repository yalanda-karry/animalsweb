<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>发表评价 - 动物世界</title>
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
        @layer utilities {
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
        }
    </style>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        .star-rating {
            display: flex;
            gap: 4px;
            cursor: pointer;
        }
        .star-rating span {
            font-size: 28px;
            color: #ddd;
            transition: color 0.2s;
        }
        .star-rating span.active {
            color: #FFD700;
        }
    </style>
</head>
<body class="font-inter bg-light text-dark antialiased">
<header class="fixed top-0 left-0 w-full z-50 transition-all duration-300 bg-white shadow-md">
    <div class="container mx-auto px-4 py-3 flex items-center justify-between">
        <a href="${pageContext.request.contextPath}/" class="flex items-center space-x-2">
            <i class="fa fa-paw text-accent text-2xl"></i>
            <span class="text-xl font-bold text-primary">动物世界</span>
        </a>

        <nav class="hidden md:flex items-center space-x-8">
            <a href="${pageContext.request.contextPath}/common/home.jsp" class="text-dark hover:text-primary transition-colors duration-200 py-1">首页</a>
            <a href="${pageContext.request.contextPath}/views/ticket.jsp" class="text-dark hover:text-primary transition-colors duration-200 py-1">动物园购票页面</a>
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
<main class="pt-24 pb-16">
    <div class="container mx-auto px-4 max-w-3xl">
        <div class="bg-white rounded-xl shadow-lg p-8">
            <h2 class="text-2xl font-bold text-dark mb-6 text-center">分享您的参观体验</h2>

            <form id="reviewForm" action="${pageContext.request.contextPath}/submitReview" method="post" enctype="multipart/form-data">
                <div class="upload-area mb-6">
                    <label class="block text-sm font-medium text-dark mb-2">
                        上传头像 <span class="text-gray-500 text-xs">(可选)</span>
                    </label>
                    <div class="mt-1 flex justify-center px-6 pt-5 pb-6 border-2 border-gray-300 border-dashed rounded-md">
                        <div class="space-y-1 text-center">
                            <i class="fa fa-cloud-upload text-4xl text-gray-400 mb-2"></i>
                            <div class="flex text-sm text-gray-600">
                                <label for="file-upload" class="relative cursor-pointer bg-white rounded-md font-medium text-primary hover:text-primary/80">
                                    <span>上传图片</span>
                                    <input id="file-upload" name="avatar" type="file" class="sr-only">
                                </label>
                                <p class="pl-1">或拖放文件</p>
                            </div>
                            <p class="text-xs text-gray-500">
                                PNG, JPG (最大 5MB)
                            </p>
                        </div>
                    </div>
                </div>
                <div class="mb-6">
                    <label class="block text-sm font-medium text-dark mb-2">
                        您的昵称 <span class="text-red-500">*</span>
                    </label>
                    <input type="text" name="username"
                     class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary/50 focus:border-primary" required>
                </div>
                <div class="mb-6">
                    <label class="block text-sm font-medium text-dark mb-2">
                        您的评分 <span class="text-red-500">*</span>
                    </label>
                    <div class="star-rating mb-2" id="starRating">
                        <span data-rating="1" class="fa fa-star"></span>
                        <span data-rating="2" class="fa fa-star"></span>
                        <span data-rating="3" class="fa fa-star"></span>
                        <span data-rating="4" class="fa fa-star"></span>
                        <span data-rating="5" class="fa fa-star"></span>
                    </div>
                    <input type="hidden" name="rating" id="ratingValue" required>
                    <p class="text-xs text-gray-500 mt-1">点击星星选择评分</p>
                </div>
                <div class="mb-6">
                    <label class="block text-sm font-medium text-dark mb-2">
                        评价内容 <span class="text-red-500">*</span>
                    </label>
                    <textarea name="content" rows="5"
                              class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary/50 focus:border-primary"
                              placeholder="分享您在动物园的体验、最喜欢的动物或任何建议..." required></textarea>
                </div>
                <div class="mb-6 text-sm text-gray-500">
                    <p><i class="fa fa-info-circle mr-1"></i> 所有带 <span class="text-red-500">*</span> 的字段为必填项</p>
                    <p class="mt-1"><i class="fa fa-shield mr-1"></i> 我们尊重您的隐私，不会公开您的联系方式</p>
                </div>
                <div class="flex justify-center space-x-4">
                    <button type="submit"
class="bg-primary hover:bg-primary/90 text-white font-medium py-3 px-8 rounded-full transition-all duration-300 shadow-lg hover:shadow-xl transform hover:-translate-y-1 flex items-center">
                        <i class="fa fa-check-circle mr-2"></i> 提交评价
                    </button>
                    <a href="${pageContext.request.contextPath}/common/home.jsp"
                       class="bg-gray-200 hover:bg-gray-300 text-dark font-medium py-3 px-8 rounded-full transition-all duration-300 shadow-md hover:shadow-lg flex items-center">
                        <i class="fa fa-times-circle mr-2"></i> 取消
                    </a>
                </div>
            </form>
        </div>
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
                    <li><a href="${pageContext.request.contextPath}/common/home.jsp" class="text-gray-400 hover:text-white transition-colors">首页</a></li>
                    <li><a href="${pageContext.request.contextPath}/views/ticket.jsp" class="text-gray-400 hover:text-white transition-colors">动物园购票页面</a></li>
                    <li><a href="${pageContext.request.contextPath}/views/animals.jsp" class="text-gray-400 hover:text-white transition-colors">动物展览</a></li>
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
    document.addEventListener('DOMContentLoaded', function() {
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
        const starRating = document.getElementById('starRating');
        const ratingValue = document.getElementById('ratingValue');

        starRating.addEventListener('click', (e) => {
            if (e.target.classList.contains('fa-star')) {
                const stars = starRating.querySelectorAll('span');
                const selectedRating = parseInt(e.target.dataset.rating);

                stars.forEach((star, index) => {
                    star.classList.toggle('active', index + 1 <= selectedRating);
                });

                ratingValue.value = selectedRating;
            }
        });
        const fileUpload = document.getElementById('file-upload');
        const uploadArea = document.querySelector('.upload-area');
        if (fileUpload) {
            fileUpload.addEventListener('change', (e) => {
                const file = e.target.files[0];
                if (file) {
                    const allowedTypes = ['image/jpeg', 'image/png', 'image/gif'];
                    const maxSize = 5 * 1024 * 1024; // 5MB

                    if (!allowedTypes.includes(file.type)) {
                        alert('请上传JPG、PNG或GIF格式的图片');
                        fileUpload.value = '';
                        return;
                    }

                    if (file.size > maxSize) {
                        alert('图片大小不能超过5MB');
                        fileUpload.value = '';
                        return;
                    }
                    const imgPreview = document.createElement('img');
                    imgPreview.className = 'mt-4 w-24 h-24 rounded-full object-cover';
                    imgPreview.file = file;

                    const reader = new FileReader();
                    reader.onload = function(e) {
                        imgPreview.src = e.target.result;
                    };
                    reader.readAsDataURL(file);
                    const previewArea = uploadArea.querySelector('.border-dashed');
                    const existingPreview = previewArea.querySelector('img');

                    if (existingPreview) {
                        previewArea.replaceChild(imgPreview, existingPreview);
                    } else {
                        const existingFileName = previewArea.querySelector('.mt-2.text-sm.text-gray-600');
                        if (existingFileName) {
                            existingFileName.remove();
                        }
                        previewArea.appendChild(imgPreview);
                        const fileNameDisplay = document.createElement('div');
                        fileNameDisplay.className = 'mt-2 text-sm text-gray-600';
                        fileNameDisplay.innerHTML = `<i class="fa fa-file-image-o mr-2"></i> ${file.name}`;
                        previewArea.appendChild(fileNameDisplay);
                    }
                }
            });
        }

        if (fileUpload) {
            fileUpload.addEventListener('change', (e) => {
                const file = e.target.files[0];
                if (file) {
                    const allowedTypes = ['image/jpeg', 'image/png', 'image/gif'];
                    const maxSize = 5 * 1024 * 1024;
                    if (!allowedTypes.includes(file.type)) {
                        alert('请上传JPG、PNG或GIF格式的图片');
                        fileUpload.value = '';
                        return;
                    }
                    if (file.size > maxSize) {
                        alert('图片大小不能超过5MB');
                        fileUpload.value = '';
                        return;
                    }
                    const fileNameDisplay = document.createElement('div');
                    fileNameDisplay.className = 'mt-2 text-sm text-gray-600';
                    fileNameDisplay.innerHTML = `<i class="fa fa-file-image-o mr-2"></i> ${file.name}`;
                    const existingFileName = uploadArea.querySelector('.mt-2.text-sm.text-gray-600');
                    if (existingFileName) {
                        existingFileName.remove();
                    }

                    uploadArea.querySelector('.border-dashed').appendChild(fileNameDisplay);
                }
            });
        }
        const form = document.getElementById('reviewForm');

        if (form) {
            form.addEventListener('submit', function(e) {
                e.preventDefault();
                const submitBtn = form.querySelector('button[type="submit"]');
                submitBtn.disabled = true;
                submitBtn.innerHTML = '<i class="fa fa-spinner fa-spin mr-2"></i> 提交中...';
                const formData = new FormData(form);
                const xhr = new XMLHttpRequest();
                xhr.open('POST', '${pageContext.request.contextPath}/submitReview', true);
                xhr.upload.onprogress = function(e) {
                    if (e.lengthComputable) {
                        const percentComplete = (e.loaded / e.total) * 100;
                        console.log('上传进度: ' + percentComplete + '%');
                    }
                };
                xhr.onload = function() {
                    submitBtn.disabled = false;
                    submitBtn.innerHTML = '<i class="fa fa-check-circle mr-2"></i> 提交评价';
                    if (this.status === 200) {
                        try {
                            const responseData = JSON.parse(this.responseText);

                            if (responseData.success) {
                                form.style.display = 'none';
                                const successMessage = document.createElement('div');
                                successMessage.className = 'text-center py-8';
                                successMessage.innerHTML = `
                                    <div class="inline-flex items-center justify-center w-16 h-16 rounded-full bg-green-100 mb-4">
                                        <i class="fa fa-check text-3xl text-green-600"></i>
                                    </div>
                                    <h3 class="text-xl font-bold text-dark mb-2">评价提交成功！</h3>
                                    <p class="text-gray-600 mb-6">感谢您的反馈，您的评价已成功提交。</p>
                                `;
                                if (responseData.avatarUrl) {
                                    successMessage.innerHTML += `
                                        <div class="mb-6">
                                            <img src="${responseData.avatarUrl}" alt="您的头像" class="mx-auto rounded-full w-24 h-24 object-cover">
                                        </div>
                                    `;
                                }
                                successMessage.innerHTML += `
                                    <a href="${pageContext.request.contextPath}/common/home.jsp"
                                    class="inline-block bg-primary hover:bg-primary/90 text-white font-medium py-3 px-8 rounded-full transition-all duration-300 shadow-lg hover:shadow-xl">
                                        返回首页
                                    </a>
                                `;
                                form.parentNode.appendChild(successMessage);
                            } else {
                                alert('提交失败: ' + responseData.message);
                            }
                        } catch (error) {
                            console.error('解析响应失败:', error);
                            alert('处理响应时出错');
                        }
                    } else {
                        alert('上传失败: ' + this.statusText);
                    }
                };
                xhr.onerror = function() {
                    submitBtn.disabled = false;
                    submitBtn.innerHTML = '<i class="fa fa-check-circle mr-2"></i> 提交评价';
                    alert('网络错误，请重试');
                };
                xhr.send(formData);
            });
        }
    });
</script>