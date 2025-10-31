<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.ecourse.backend.ContentLoader, com.ecourse.backend.Course, com.ecourse.backend.User, java.util.*"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<%!
    public String getStarHtml(double rating) {
        int solid = (int) Math.floor(rating);
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < solid; i++) sb.append("<i class='fa-solid fa-star'></i>");
        for (int i = solid; i < 5; i++) sb.append("<i class='fa-regular fa-star' style='color:#f59e0b;opacity:0.5;'></i>");
        return sb.toString();
    }
%>

<%
    ContentLoader loader = new ContentLoader();
    request.setAttribute("courseList", loader.getCourses());
    request.setAttribute("subjectList", loader.getSubjects());
    request.setAttribute("teacherList", loader.getTeachers());
    User loggedInUser = (User) session.getAttribute("loggedInUser");
    request.setAttribute("user", loggedInUser);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Courses - Learn From Home</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.1.1/css/all.min.css">
</head>
<body>

<c:if test="${not empty message}">
    <div id="authMessage" style="text-align:center;background:#d1f7d5;color:#1e3a8a;padding:12px;font-weight:600;">
        <c:out value="${message}"/>
        <% session.removeAttribute("message"); %>
    </div>
</c:if>

<div id="authModal" class="modal" style="display:none;">
    <div class="modal-content">
        <h2 id="modalTitle">Login</h2>
        <form id="authForm" action="<%= request.getContextPath() %>/Auth" method="POST">
            <input type="hidden" name="action" id="authAction" value="login">
            <input type="text" name="name" id="nameField" placeholder="Full Name" style="display:none;">
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>
            <button type="submit">Submit</button>
        </form>
        <span id="toggleAuth" style="cursor:pointer;color:#0ea5e9;">Need an account? Sign Up</span>
    </div>
</div>

<header class="header-top">
    <div class="container">
        <a href="#" class="logo"><span>E</span>COURSE</a>
        <div class="header-top-info">
            <div class="info-item">
                <i class="fa-solid fa-location-dot icon"></i>
                <div><h4>Our Office</h4><p>123 Street, New York, USA</p></div>
            </div>
            <div class="info-item">
                <i class="fa-solid fa-envelope icon"></i>
                <div><h4>Email Us</h4><p>info@example.com</p></div>
            </div>
            <div class="info-item">
                <i class="fa-solid fa-phone icon"></i>
                <div><h4>Call Us</h4><p>+012 345 6789</p></div>
            </div>
        </div>
    </div>
</header>

<nav class="navbar" id="main-navbar">
    <div class="container">
        <div class="nav-links">
            <div class="dropdown">
                <div class="subjects-btn dropdown-toggle">
                    <i class="fa-solid fa-book-open" style="color:#f97316;"></i>
                    <span>Subjects</span>
                    <i class="fa-solid fa-chevron-down"></i>
                </div>
                <div class="dropdown-menu" id="subject-dropdown">
                    <c:forEach var="subject" items="${subjectList}">
                        <a href="#subjects">${subject.name}</a>
                    </c:forEach>
                </div>
            </div>

            <a href="#">Home</a>
            <a href="#about">About</a>
            <a href="#courses">Course</a>
            <a href="#teachers">Teachers</a>
            <a href="#blog">Blog</a>
            <a href="#contact">Contact</a>

            <c:choose>
                <c:when test="${not empty user}">
                    <a href="profile.jsp" class="join-btn mobile-join-btn">Profile</a>
                    <a href="<%= request.getContextPath() %>/Auth?action=logout" class="join-btn mobile-join-btn logout-btn">Logout</a>
                </c:when>
                <c:otherwise>
                    <button type="button" onclick="showLogin()" class="join-btn mobile-join-btn login-btn">Login / Signup</button>
                </c:otherwise>
            </c:choose>
        </div>

        <c:choose>
            <c:when test="${not empty user}">
                <a href="profile.jsp" class="join-btn desktop-join-btn">Welcome, ${user.name}</a>
                <a href="<%= request.getContextPath() %>/Auth?action=logout" class="join-btn desktop-join-btn logout-btn" style="margin-left:10px;">Logout</a>
            </c:when>
            <c:otherwise>
                <button type="button" onclick="showLogin()" class="join-btn desktop-join-btn login-btn">Join Now</button>
            </c:otherwise>
        </c:choose>

        <button class="mobile-menu-toggle" id="mobile-menu-btn"><i class="fa-solid fa-bars"></i></button>
    </div>
</nav>

<main>
    <section class="hero" id="home">
        <div class="hero-slide active" style="background-image:url('<%= request.getContextPath() %>/images/hero.jpg');"></div>
        <div class="hero-slide" style="background-image:url('<%= request.getContextPath() %>/images/hero2.jpg');"></div>
        <div class="hero-slide" style="background-image:url('<%= request.getContextPath() %>/images/hero3.jpg');"></div>
        <div class="container">
            <div class="hero-content">
                <p class="subtitle">BEST ONLINE COURSES</p>
                <h1>New Way To Learn<br>From Home</h1>
                <a href="#about" class="learn-more-btn">Learn More</a>
            </div>
        </div>
    </section>

    <section class="about-section" id="about">
        <div class="container about-grid">
            <div class="about-image">
                <img src="<%= request.getContextPath() %>/images/about.jpg" alt="About image" loading="lazy">
            </div>
            <div class="about-content">
                <p class="section-subtitle" style="color:#f97316;">ABOUT US</p>
                <h2 class="section-title">Innovative Way To Learn</h2>
                <p>Our platform is built on robust Java technology, ensuring secure registration and instant access to course materials.</p>
                <a href="#courses" class="learn-more-btn">Explore Courses</a>
            </div>
        </div>
    </section>

    <section class="subjects-section" id="subjects">
        <div class="container">
            <div class="section-header">
                <p class="section-subtitle">SUBJECTS</p>
                <h2 class="section-title">Explore Top Subjects</h2>
            </div>
            <div class="subjects-grid" id="subjects-grid">
                <c:forEach var="subject" items="${subjectList}">
                    <a href="#courses" class="subject-card">
                        <img src="<%= request.getContextPath() %>/images/${subject.img}" alt="${subject.name}" loading="lazy">
                        <div class="subject-card-overlay">
                            <h3>${subject.name}</h3>
                            <p>${subject.courses} Courses</p>
                        </div>
                    </a>
                </c:forEach>
            </div>
        </div>
    </section>

    <section class="courses-section" id="courses">
        <div class="container">
            <div class="section-header">
                <p class="section-subtitle">COURSES</p>
                <h2 class="section-title">Our Popular Courses</h2>
            </div>

            <div class="courses-grid" id="courses-grid">
                <c:forEach var="course" items="${courseList}">
                    <c:set var="currentCourse" value="${course}" />
                    <div class="course-card">
                        <img src="<%= request.getContextPath() %>/images/${course.img}" alt="Course thumbnail" loading="lazy">
                        <div class="course-card-content">
                            <div class="course-meta">
                                <span><i class="fa-solid fa-user-group"></i> ${course.students} Students</span>
                                <span><i class="fa-solid fa-clock"></i> ${course.duration}</span>
                            </div>
                            <h3>${course.title}</h3>
                            <div class="course-footer">
                                <div class="rating">
                                    <%= getStarHtml(((Course) pageContext.getAttribute("currentCourse")).getRating()) %>
                                    <span>${course.rating} (${course.students})</span>
                                </div>
                                <div class="price">$${course.price}</div>
                            </div>

                            <form action="<%= request.getContextPath() %>/purchase" method="POST" style="margin-top:15px;">
                                <input type="hidden" name="courseTitle" value="${course.title}">
                                <button type="submit" class="buy-btn">
                                    <c:choose>
                                        <c:when test="${not empty user}">Buy Now</c:when>
                                        <c:otherwise>Login to Buy</c:otherwise>
                                    </c:choose>
                                </button>
                            </form>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <section class="signup-section" id="signup">
        <div class="hero-slide" style="background-image:url('<%= request.getContextPath() %>/images/signup_bg.jpg');"></div>
        <div class="container signup-grid">
            <div class="signup-content">
                <p class="section-subtitle">READY TO START</p>
                <h3>Get 30% Off Your First Course</h3>
                <p>Join our platform using the Login/Signup button in the navigation bar to start your journey today!</p>
                <ul class="signup-list">
                    <li><i class="fa-solid fa-check"></i> Secure user profile and data</li>
                    <li><i class="fa-solid fa-check"></i> Direct purchase and enrollment</li>
                    <li><i class="fa-solid fa-check"></i> Full course tracking on profile</li>
                </ul>
            </div>
            <div class="signup-form-container">
                <div class="signup-form-header"><h3>Enrollment Closed</h3></div>
                <div class="signup-form-body">
                    <p style="color:white;text-align:center;">Please use the Join Now button above to create an account or log in first.</p>
                </div>
            </div>
        </div>
    </section>

    <section class="teachers-section" id="teachers">
        <div class="container">
            <div class="section-header">
                <p class="section-subtitle">TEACHERS</p>
                <h2 class="section-title">Meet Our Teachers</h2>
            </div>
            <div class="teachers-grid" id="teachers-grid">
                <c:forEach var="teacher" items="${teacherList}">
                    <div class="teacher-card">
                        <div class="teacher-image">
                            <img src="<%= request.getContextPath() %>/images/${teacher.img}" alt="${teacher.name}" loading="lazy">
                            <div class="teacher-social-overlay">
                                <a href="#"><i class="fab fa-twitter"></i></a>
                                <a href="#"><i class="fab fa-facebook-f"></i></a>
                                <a href="#"><i class="fab fa-linkedin-in"></i></a>
                            </div>
                        </div>
                        <div class="teacher-info">
                            <h3>${teacher.name}</h3>
                            <p>${teacher.profession}</p>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <section class="testimonial-section" id="testimonial">
        <div class="container">
            <div class="section-header">
                <p class="section-subtitle">TESTIMONIAL</p>
                <h2 class="section-title">What Say Our Students</h2>
            </div>
            <div class="testimonial-content">
                <i class="fa-solid fa-quote-left quote-icon"></i>
                <div id="testimonial-slider">
                    <div class="testimonial-slide active">
                        <p class="testimonial-text">This was an amazing course! The instructor was clear, concise, and the projects were helpful.</p>
                        <img src="<%= request.getContextPath() %>/images/student2.jpg" alt="Client photo" loading="lazy" class="testimonial-avatar">
                        <h4 class="testimonial-name">Sarah L.</h4>
                        <p class="testimonial-profession">Web Developer</p>
                    </div>
                    <div class="testimonial-slide">
                        <p class="testimonial-text">The content is always up-to-date with the latest industry trends.</p>
                        <img src="<%= request.getContextPath() %>/images/student1.jpg" alt="Client photo" loading="lazy" class="testimonial-avatar">
                        <h4 class="testimonial-name">Mike P.</h4>
                        <p class="testimonial-profession">Marketing Manager</p>
                    </div>
                    <div class="testimonial-slide">
                        <p class="testimonial-text">Lifetime access is a game-changer.</p>
                        <img src="<%= request.getContextPath() %>/images/student3.jpg" alt="Client photo" loading="lazy" class="testimonial-avatar">
                        <h4 class="testimonial-name">Jennifer A.</h4>
                        <p class="testimonial-profession">UX/UI Designer</p>
                    </div>
                </div>
                <div class="testimonial-nav">
                    <span class="dot active" data-slide="0"></span>
                    <span class="dot" data-slide="1"></span>
                    <span class="dot" data-slide="2"></span>
                </div>
            </div>
        </div>
    </section>

    <section class="blog-section" id="blog">
        <div class="container">
            <div class="section-header">
                <p class="section-subtitle">OUR BLOG</p>
                <h2 class="section-title">Latest From Our Blog</h2>
            </div>
            <div class="blog-grid" id="blog-grid">
                <a href="#" class="blog-card">
                    <img src="<%= request.getContextPath() %>/images/about.jpg" alt="Blog post image" loading="lazy">
                    <div class="blog-card-overlay">
                        <h3>10 Tips for Mastering Remote Learning</h3>
                        <p class="date">Jan 01, 2025</p>
                    </div>
                </a>
                <a href="#" class="blog-card">
                    <img src="<%= request.getContextPath() %>/images/web design.jpg" alt="Blog post image" loading="lazy">
                    <div class="blog-card-overlay">
                        <h3>The Rise of AI in Web Development</h3>
                        <p class="date">Jan 05, 2025</p>
                    </div>
                </a>
                <a href="#" class="blog-card">
                    <img src="<%= request.getContextPath() %>/images/app design.jpg" alt="Blog post image" loading="lazy">
                    <div class="blog-card-overlay">
                        <h3>How to Build Your First Mobile App Without Code</h3>
                        <p class="date">Jan 10, 2025</p>
                    </div>
                </a>
            </div>
        </div>
    </section>
</main>

<footer class="site-footer" id="contact">
    <div class="container footer-main">
        <div class="footer-col contact-info">
            <h3>GET IN TOUCH</h3>
            <p><i class="fa-solid fa-location-dot"></i> 123 Street, New York, USA</p>
            <p><i class="fa-solid fa-phone"></i> +012 345 67890</p>
            <p><i class="fa-solid fa-envelope"></i> info@ecourse.com</p>
            <div class="social-links">
                <a href="#"><i class="fab fa-twitter"></i></a>
                <a href="#"><i class="fab fa-facebook-f"></i></a>
                <a href="#"><i class="fab fa-linkedin-in"></i></a>
                <a href="#"><i class="fab fa-instagram"></i></a>
            </div>
        </div>

        <div class="footer-col">
            <h3>OUR COURSES</h3>
            <ul class="footer-links" id="footer-course-links">
                <c:forEach var="subject" items="${subjectList}">
                    <li><a href="#subjects"><i class="fa-solid fa-chevron-right fa-xs"></i> ${subject.name}</a></li>
                </c:forEach>
            </ul>
        </div>

        <div class="footer-col">
            <h3>NEWSLETTER</h3>
            <form class="newsletter-form">
                <input type="email" placeholder="Your Email Address">
                <button type="submit">Sign Up</button>
            </form>
        </div>
    </div>

    <div class="footer-bottom">
        <div class="container">
            <p>&copy; ECourse. All Rights Reserved.</p>
            <div>
                <a href="#">Privacy</a>
                <a href="#">Terms</a>
                <a href="#">FAQs</a>
                <a href="#">Help</a>
            </div>
        </div>
    </div>
</footer>

<a href="#" class="back-to-top-btn" id="backToTopBtn"><i class="fa-solid fa-angles-up"></i></a>

<script>
document.addEventListener("DOMContentLoaded", function(){
    
    var authMessage = document.getElementById('authMessage');
    if(authMessage){ 
        setTimeout(function(){ authMessage.style.display='none'; }, 2000); 
    }

    const modal = document.getElementById('authModal');
    const modalTitle = document.getElementById('modalTitle');
    const authForm = document.getElementById('authForm');
    const authAction = document.getElementById('authAction');
    const nameField = document.getElementById('nameField');
    const toggleAuth = document.getElementById('toggleAuth');
    let isLogin = true;

    toggleAuth.addEventListener('click', function() {
        isLogin = !isLogin;
        if (isLogin) {
            modalTitle.innerText = 'Login';
            authAction.value = 'login';
            nameField.style.display = 'none';
            nameField.required = false;
            toggleAuth.innerText = 'Need an account? Sign Up';
        } else {
            modalTitle.innerText = 'Sign Up';
            authAction.value = 'signup';
            nameField.style.display = 'block';
            nameField.required = true;
            toggleAuth.innerText = 'Have an account? Login';
        }
    });

    window.addEventListener('click', function(event) {
        if (event.target == modal) {
            modal.style.display = 'none';
        }
    });

    const navbar = document.getElementById('main-navbar');
    const sticky = navbar.offsetTop;
    window.onscroll = function() {
        if (window.pageYOffset > sticky) {
            navbar.classList.add('sticky');
        } else {
            navbar.classList.remove('sticky');
        }
    };

    const mobileMenuBtn = document.getElementById('mobile-menu-btn');
    const navLinks = document.querySelector('.nav-links');
    mobileMenuBtn.addEventListener('click', function() {
        navLinks.classList.toggle('active');
    });

    let heroSlideIndex = 0;
    const heroSlides = document.querySelectorAll('#home .hero-slide');
    function showHeroSlides() {
        for (let i = 0; i < heroSlides.length; i++) {
            heroSlides[i].classList.remove('active');
        }
        heroSlideIndex++;
        if (heroSlideIndex > heroSlides.length) { heroSlideIndex = 1; }
        heroSlides[heroSlideIndex - 1].classList.add('active');
        setTimeout(showHeroSlides, 4000); 
    }
    if (heroSlides.length > 0) {
        showHeroSlides();
    }

    const slides = document.querySelectorAll('.testimonial-slide');
    const dots = document.querySelectorAll('.testimonial-nav .dot');
    let slideIndex = 0;

    function showTestimonial(n) {
        slides.forEach(slide => slide.classList.remove('active'));
        dots.forEach(dot => dot.classList.remove('active'));
        
        slideIndex = (n + slides.length) % slides.length; 
        
        slides[slideIndex].classList.add('active');
        dots[slideIndex].classList.add('active');
    }

    dots.forEach((dot, index) => {
        dot.addEventListener('click', function() {
            showTestimonial(index);
        });
    });
    
    const backToTopBtn = document.getElementById('backToTopBtn');
    window.addEventListener('scroll', function() {
        if (window.pageYOffset > 300) {
            backToTopBtn.style.display = 'block';
        } else {
            backToTopBtn.style.display = 'none';
        }
    });

});

function showLogin(){ 
    document.getElementById('authModal').style.display = 'block'; 
    document.getElementById('modalTitle').innerText = 'Login';
    document.getElementById('authAction').value = 'login';
    document.getElementById('nameField').style.display = 'none';
    document.getElementById('nameField').required = false;
    document.getElementById('toggleAuth').innerText = 'Need an account? Sign Up';
}

</script>

</body>
</html>