        /* ========== ROOT VARIABLES (glassmorphism) ========== */
        :root {
            --bg: #0f1226;
            --bg-card: rgba(255, 255, 255, 0.10);
            --primary: #ffffff;
            --primary-light: rgba(255, 255, 255, 0.85);
            --accent: #8b9bff;
            --accent-light: rgba(139, 155, 255, 0.35);
            --accent-dark: #6f80ff;
            --muted: rgba(255, 255, 255, 0.68);
            --muted-light: rgba(255, 255, 255, 0.48);
            --surface: rgba(255, 255, 255, 0.08);
            --success: #3ddc97;
            --warning: #ffd166;
            --glass: rgba(255, 255, 255, 0.10);
            --glass-strong: rgba(255, 255, 255, 0.16);
            --glass-border: rgba(255, 255, 255, 0.22);
            --radius: 22px;
            --radius-sm: 14px;
            --shadow: 0 8px 32px rgba(0, 0, 0, 0.28);
            --shadow-hover: 0 16px 48px rgba(0, 0, 0, 0.38);
            --blur: blur(18px) saturate(140%);
            --transition: 0.25s cubic-bezier(0.4, 0, 0.2, 1);
            --container: 1240px;
        }

        /* ========== RESET & BASE ========== */
        * { box-sizing: border-box; margin: 0; padding: 0; }
        html { scroll-behavior: smooth; }
        body {
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            color: var(--primary);
            line-height: 1.55;
            -webkit-font-smoothing: antialiased;
            background:
                radial-gradient(circle at 15% 10%, rgba(139, 155, 255, 0.55), transparent 40%),
                radial-gradient(circle at 85% 20%, rgba(255, 128, 191, 0.45), transparent 42%),
                radial-gradient(circle at 70% 85%, rgba(64, 220, 200, 0.40), transparent 45%),
                radial-gradient(circle at 10% 90%, rgba(255, 190, 120, 0.30), transparent 40%),
                var(--bg);
            background-attachment: fixed;
            min-height: 100vh;
        }
        a { color: inherit; text-decoration: none; }
        img { display: block; max-width: 100%; }
        button { cursor: pointer; font-family: inherit; border: none; background: none; color: inherit; }
        input { font-family: inherit; }
        .container { width: 100%; max-width: var(--container); margin: 0 auto; padding: 0 24px; }

        /* Shared glass surface */
        .glass, .cat-card, .product-card, .deal-wrap, .testimonial-card, .newsletter-wrap {
            background: var(--glass);
            backdrop-filter: var(--blur);
            -webkit-backdrop-filter: var(--blur);
            border: 1px solid var(--glass-border);
            box-shadow: var(--shadow), inset 0 1px 0 rgba(255, 255, 255, 0.25);
        }

        /* ========== UTILITIES ========== */
        .muted { color: var(--muted); }
        .text-center { text-align: center; }
        .sr-only { position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px; overflow: hidden; clip: rect(0,0,0,0); border: 0; }

        /* ========== BUTTONS ========== */
        .btn {
            display: inline-flex; align-items: center; justify-content: center; gap: 8px;
            padding: 12px 28px; border-radius: 999px; font-weight: 600; font-size: 15px;
            transition: var(--transition); border: 1px solid var(--glass-border);
            backdrop-filter: var(--blur); -webkit-backdrop-filter: var(--blur);
        }
        .btn-primary { background: linear-gradient(135deg, rgba(139,155,255,0.85), rgba(255,128,191,0.75)); color: #fff; border-color: rgba(255,255,255,0.35); }
        .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 10px 28px rgba(139, 155, 255, 0.45); }
        .btn-secondary { background: var(--glass-strong); color: #fff; }
        .btn-secondary:hover { background: rgba(255,255,255,0.25); transform: translateY(-2px); }
        .btn-outline { background: transparent; color: #fff; }
        .btn-outline:hover { background: var(--glass-strong); transform: translateY(-2px); }
        .btn-ghost { background: var(--glass); color: #fff; }
        .btn-ghost:hover { background: var(--glass-strong); transform: translateY(-2px); }
        .btn-sm { padding: 8px 18px; font-size: 13px; }

        /* ========== HEADER ========== */
        header {
            position: sticky; top: 12px; z-index: 100;
            margin: 12px auto 0; width: calc(100% - 32px); max-width: var(--container);
            background: var(--glass); backdrop-filter: var(--blur); -webkit-backdrop-filter: var(--blur);
            border: 1px solid var(--glass-border); border-radius: 999px;
            box-shadow: var(--shadow), inset 0 1px 0 rgba(255,255,255,0.25);
        }
        .header-inner { display: flex; align-items: center; justify-content: space-between; gap: 16px; padding: 10px 24px; min-height: 64px; max-width: none; }
        .brand { display: flex; align-items: center; gap: 10px; font-weight: 800; font-size: 21px; letter-spacing: -0.5px; flex-shrink: 0; }
        .brand .accent { color: var(--accent); }
        .brand i { font-size: 22px; color: var(--accent); }

        nav.main-nav ul { display: flex; gap: 4px; list-style: none; align-items: center; }
        nav.main-nav li a { display: flex; align-items: center; gap: 6px; padding: 8px 16px; border-radius: 999px; font-weight: 500; font-size: 14px; color: var(--muted); transition: var(--transition); }
        nav.main-nav li a:hover, nav.main-nav li a.active { background: var(--glass-strong); color: #fff; }
        nav.main-nav li a i { font-size: 13px; }

        .header-actions { display: flex; align-items: center; gap: 4px; flex-shrink: 0; }
        .header-actions .icon-btn { width: 40px; height: 40px; display: grid; place-items: center; border-radius: 50%; font-size: 17px; color: var(--muted); transition: var(--transition); position: relative; }
        .header-actions .icon-btn:hover { background: var(--glass-strong); color: #fff; }
        .cart-wrap { position: relative; }
        .cart-count { position: absolute; top: -2px; right: -2px; background: linear-gradient(135deg, #ff80bf, #8b9bff); color: #fff; font-size: 11px; font-weight: 700; width: 20px; height: 20px; border-radius: 50%; display: grid; place-items: center; transition: transform 0.2s ease; }
        .search-wrap { display: flex; align-items: center; background: rgba(255,255,255,0.10); border: 1px solid var(--glass-border); border-radius: 999px; padding: 0 14px 0 18px; transition: var(--transition); min-width: 220px; }
        .search-wrap:focus-within { background: rgba(255,255,255,0.18); border-color: var(--accent); box-shadow: 0 0 0 4px rgba(139,155,255,0.20); }
        .search-wrap input { border: 0; background: transparent; outline: none; width: 100%; padding: 10px 0; font-size: 14px; color: #fff; }
        .search-wrap input::placeholder { color: var(--muted-light); }
        .search-wrap button { padding: 8px 0 8px 10px; color: var(--muted); font-size: 15px; transition: var(--transition); }
        .search-wrap button:hover { color: #fff; }

        .mobile-toggle { display: none; width: 40px; height: 40px; border-radius: 50%; font-size: 18px; background: var(--glass-strong); color: #fff; }
        #mobileMenu { display: none; background: transparent; border-top: 1px solid var(--glass-border); padding: 12px 0 18px; }
        #mobileMenu ul { list-style: none; display: flex; flex-direction: column; gap: 4px; }
        #mobileMenu ul li a { display: flex; align-items: center; gap: 12px; padding: 12px 16px; border-radius: var(--radius-sm); font-weight: 500; color: #fff; transition: var(--transition); }
        #mobileMenu ul li a:hover { background: var(--glass-strong); }
        #mobileMenu ul li a i { width: 22px; color: var(--muted); }

        /* ========== HERO ========== */
        .hero {
            position: relative; display: flex; align-items: center; min-height: 500px; padding: 64px 0;
            border-radius: var(--radius); overflow: hidden; margin: 24px auto 0;
            width: calc(100% - 32px); max-width: var(--container);
            background: var(--glass); backdrop-filter: var(--blur); -webkit-backdrop-filter: var(--blur);
            border: 1px solid var(--glass-border); box-shadow: var(--shadow), inset 0 1px 0 rgba(255,255,255,0.25);
        }
        .hero::before {
            content: ''; position: absolute; inset: 0; z-index: 0;
            background: url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1400&q=80') center/cover no-repeat;
            opacity: 0.22;
        }
        .hero .container { position: relative; z-index: 1; }
        .hero .badge { display: inline-block; background: var(--glass-strong); border: 1px solid var(--glass-border); color: #fff; padding: 5px 16px; border-radius: 999px; font-weight: 600; font-size: 13px; margin-bottom: 18px; }
        .hero h1 { font-size: 56px; font-weight: 800; line-height: 1.08; letter-spacing: -1.5px; max-width: 640px; margin-bottom: 16px; }
        .hero p { color: var(--muted); font-size: 17px; max-width: 520px; margin-bottom: 30px; line-height: 1.65; }
        .hero .actions { display: flex; gap: 12px; flex-wrap: wrap; }

        /* ========== SECTION ========== */
        .section { padding: 56px 0; }
        .section-header { display: flex; align-items: flex-end; justify-content: space-between; gap: 16px; margin-bottom: 28px; flex-wrap: wrap; }
        .section-header .title-group h2 { font-size: 28px; font-weight: 700; letter-spacing: -0.4px; }
        .section-header .title-group p { color: var(--muted); margin-top: 4px; font-size: 15px; }
        .section-header .view-all { font-weight: 600; color: #fff; display: flex; align-items: center; gap: 6px; font-size: 14px; padding: 8px 16px; border-radius: 999px; background: var(--glass); border: 1px solid var(--glass-border); transition: var(--transition); white-space: nowrap; }
        .section-header .view-all:hover { gap: 12px; background: var(--glass-strong); }

        /* ========== CATEGORIES ========== */
        .categories-grid { display: grid; grid-template-columns: repeat(6, 1fr); gap: 16px; }
        .cat-card { border-radius: var(--radius); padding: 24px 16px; text-align: center; transition: var(--transition); cursor: pointer; }
        .cat-card:hover { transform: translateY(-6px); background: var(--glass-strong); box-shadow: var(--shadow-hover), inset 0 1px 0 rgba(255,255,255,0.3); }
        .cat-card .icon-wrap { width: 56px; height: 56px; border-radius: 50%; background: var(--glass-strong); border: 1px solid var(--glass-border); display: grid; place-items: center; margin: 0 auto 12px; font-size: 22px; color: #fff; transition: var(--transition); }
        .cat-card:hover .icon-wrap { background: linear-gradient(135deg, rgba(139,155,255,0.9), rgba(255,128,191,0.8)); }
        .cat-card h4 { font-size: 15px; font-weight: 600; }
        .cat-card .count { font-size: 13px; color: var(--muted); margin-top: 4px; }

        /* ========== PRODUCTS ========== */
        .products-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; }
        .product-card { border-radius: var(--radius); overflow: hidden; transition: var(--transition); display: flex; flex-direction: column; }
        .product-card:hover { transform: translateY(-6px); background: var(--glass-strong); box-shadow: var(--shadow-hover), inset 0 1px 0 rgba(255,255,255,0.3); }
        .product-card .img-wrap { position: relative; overflow: hidden; background: rgba(255,255,255,0.06); aspect-ratio: 1 / 1; margin: 10px 10px 0; border-radius: calc(var(--radius) - 8px); }
        .product-card .img-wrap img { width: 100%; height: 100%; object-fit: cover; transition: var(--transition); }
        .product-card:hover .img-wrap img { transform: scale(1.05); }
        .product-card .badge { position: absolute; top: 10px; left: 10px; background: rgba(139,155,255,0.75); backdrop-filter: blur(8px); -webkit-backdrop-filter: blur(8px); border: 1px solid rgba(255,255,255,0.35); color: #fff; padding: 3px 12px; border-radius: 999px; font-size: 11px; font-weight: 700; letter-spacing: 0.3px; }
        .product-card .badge.sale { background: rgba(255,128,191,0.75); color: #fff; }
        .product-card .wish-btn { position: absolute; top: 10px; right: 10px; width: 36px; height: 36px; border-radius: 50%; background: rgba(255,255,255,0.22); border: 1px solid rgba(255,255,255,0.35); backdrop-filter: blur(8px); -webkit-backdrop-filter: blur(8px); display: grid; place-items: center; font-size: 15px; color: #fff; transition: var(--transition); }
        .product-card .wish-btn:hover { background: rgba(255,255,255,0.4); transform: scale(1.1); }
        .product-card .body { padding: 14px 18px 12px; flex: 1; display: flex; flex-direction: column; gap: 6px; }
        .product-card .body .category-tag { font-size: 12px; color: var(--muted-light); text-transform: uppercase; letter-spacing: 0.6px; font-weight: 600; }
        .product-card .body h5 { font-size: 15px; font-weight: 600; line-height: 1.3; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
        .product-card .body .price-row { display: flex; align-items: center; gap: 10px; margin-top: 2px; }
        .product-card .body .price { font-weight: 700; font-size: 18px; }
        .product-card .body .old-price { color: var(--muted-light); text-decoration: line-through; font-size: 14px; }
        .product-card .body .rating { display: flex; align-items: center; gap: 4px; font-size: 13px; color: var(--warning); }
        .product-card .body .rating span { color: var(--muted); }
        .product-card .footer { padding: 0 18px 18px; display: flex; gap: 10px; }
        .product-card .footer .add-btn { flex: 1; padding: 10px; border-radius: 999px; background: var(--glass-strong); border: 1px solid var(--glass-border); color: #fff; font-weight: 600; font-size: 14px; transition: var(--transition); display: flex; align-items: center; justify-content: center; gap: 8px; }
        .product-card .footer .add-btn:hover { background: linear-gradient(135deg, rgba(139,155,255,0.9), rgba(255,128,191,0.8)); border-color: rgba(255,255,255,0.4); }
        .product-card .footer .add-btn.added { background: rgba(61,220,151,0.55); border-color: rgba(61,220,151,0.8); }

        /* ========== DEAL ========== */
        .deal-wrap { display: flex; border-radius: var(--radius); overflow: hidden; }
        .deal-wrap .deal-img { flex: 0 0 48%; min-height: 300px; padding: 12px; }
        .deal-wrap .deal-img img { width: 100%; height: 100%; object-fit: cover; border-radius: calc(var(--radius) - 8px); }
        .deal-wrap .deal-content { flex: 1; padding: 40px 44px; display: flex; flex-direction: column; justify-content: center; }
        .deal-wrap .deal-content .tag { display: inline-block; background: rgba(255,209,102,0.25); border: 1px solid rgba(255,209,102,0.5); color: var(--warning); padding: 4px 14px; border-radius: 999px; font-size: 12px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; align-self: flex-start; margin-bottom: 12px; }
        .deal-wrap .deal-content h3 { font-size: 30px; font-weight: 800; margin-bottom: 6px; letter-spacing: -0.5px; }
        .deal-wrap .deal-content .desc { color: var(--muted); margin-bottom: 18px; }
        .deal-wrap .deal-content .price-big { font-size: 32px; font-weight: 800; }
        .deal-wrap .deal-content .price-big .old { font-size: 20px; font-weight: 400; color: var(--muted-light); text-decoration: line-through; margin-left: 10px; }
        .deal-wrap .deal-content .stock { font-size: 14px; color: var(--muted); margin: 4px 0 16px; }
        .deal-wrap .deal-content .stock strong { color: var(--warning); }
        .deal-wrap .deal-content .btn { align-self: flex-start; }
        .timer-grid { display: flex; gap: 12px; margin: 12px 0 22px; }
        .timer-box { background: var(--glass-strong); border: 1px solid var(--glass-border); padding: 10px 16px; border-radius: var(--radius-sm); min-width: 68px; text-align: center; }
        .timer-box .num { font-size: 26px; font-weight: 700; line-height: 1.2; }
        .timer-box .label { font-size: 11px; color: var(--muted); text-transform: uppercase; letter-spacing: 0.5px; }

        /* ========== TESTIMONIALS ========== */
        .testimonials-scroll { display: flex; gap: 20px; overflow-x: auto; padding: 8px 4px 18px; scroll-snap-type: x mandatory; -webkit-overflow-scrolling: touch; }
        .testimonials-scroll::-webkit-scrollbar { height: 5px; }
        .testimonials-scroll::-webkit-scrollbar-thumb { background: var(--glass-border); border-radius: 999px; }
        .testimonial-card { flex: 0 0 340px; border-radius: var(--radius); padding: 26px; scroll-snap-align: start; transition: var(--transition); }
        .testimonial-card:hover { background: var(--glass-strong); transform: translateY(-4px); }
        .testimonial-card .stars { color: var(--warning); font-size: 16px; letter-spacing: 2px; margin-bottom: 10px; }
        .testimonial-card blockquote { font-size: 15px; line-height: 1.65; margin-bottom: 16px; }
        .testimonial-card .author { display: flex; align-items: center; gap: 12px; }
        .testimonial-card .author .avatar { width: 44px; height: 44px; border-radius: 50%; object-fit: cover; border: 2px solid var(--glass-border); }
        .testimonial-card .author .name { font-weight: 600; font-size: 14px; }
        .testimonial-card .author .role { font-size: 13px; color: var(--muted); }

        /* ========== NEWSLETTER ========== */
        .newsletter-wrap { border-radius: var(--radius); padding: 48px 56px; display: flex; align-items: center; justify-content: space-between; gap: 32px; flex-wrap: wrap; }
        .newsletter-wrap .text h3 { font-size: 26px; font-weight: 700; margin-bottom: 4px; }
        .newsletter-wrap .text p { color: var(--muted); font-size: 15px; }
        .newsletter-wrap form { display: flex; gap: 10px; flex-wrap: wrap; flex: 1; max-width: 480px; }
        .newsletter-wrap form input { flex: 1; min-width: 200px; padding: 14px 20px; border-radius: 999px; border: 1px solid var(--glass-border); font-size: 15px; background: rgba(255,255,255,0.10); color: #fff; transition: var(--transition); outline: none; }
        .newsletter-wrap form input::placeholder { color: var(--muted-light); }
        .newsletter-wrap form input:focus { border-color: var(--accent); background: rgba(255,255,255,0.18); box-shadow: 0 0 0 4px rgba(139,155,255,0.20); }
        .newsletter-wrap form .btn { background: linear-gradient(135deg, rgba(139,155,255,0.85), rgba(255,128,191,0.75)); color: #fff; border-color: rgba(255,255,255,0.35); padding: 14px 30px; }
        .newsletter-wrap form .btn:hover { transform: translateY(-2px); box-shadow: 0 10px 28px rgba(139,155,255,0.45); }
        #newsletterMsg { margin-top: 12px; font-size: 14px; width: 100%; }

        /* ========== FOOTER ========== */
        footer { margin: 24px auto 16px; width: calc(100% - 32px); max-width: var(--container); padding: 44px 0 24px; background: var(--glass); backdrop-filter: var(--blur); -webkit-backdrop-filter: var(--blur); border: 1px solid var(--glass-border); border-radius: var(--radius); box-shadow: var(--shadow), inset 0 1px 0 rgba(255,255,255,0.25); }
        .footer-grid { display: grid; grid-template-columns: 2fr 1fr 1fr 1fr; gap: 40px; margin-bottom: 28px; }
        .footer-grid .brand-col .brand { font-size: 20px; margin-bottom: 8px; }
        .footer-grid .brand-col p { color: var(--muted); font-size: 14px; max-width: 300px; line-height: 1.6; }
        .footer-grid .brand-col .socials { display: flex; gap: 10px; margin-top: 14px; }
        .footer-grid .brand-col .socials a { width: 40px; height: 40px; border-radius: 50%; background: var(--glass-strong); border: 1px solid var(--glass-border); display: grid; place-items: center; color: #fff; transition: var(--transition); font-size: 16px; }
        .footer-grid .brand-col .socials a:hover { background: linear-gradient(135deg, rgba(139,155,255,0.9), rgba(255,128,191,0.8)); }
        .footer-grid .col h5 { font-weight: 700; font-size: 14px; margin-bottom: 12px; }
        .footer-grid .col ul { list-style: none; display: flex; flex-direction: column; gap: 6px; }
        .footer-grid .col ul li a { color: var(--muted); font-size: 14px; transition: var(--transition); }
        .footer-grid .col ul li a:hover { color: #fff; }
        .footer-bottom { text-align: center; padding-top: 20px; border-top: 1px solid var(--glass-border); color: var(--muted-light); font-size: 13px; }

        /* ========== RESPONSIVE ========== */
        @media (max-width: 1200px) {
            .products-grid { grid-template-columns: repeat(3, 1fr); }
            .categories-grid { grid-template-columns: repeat(3, 1fr); }
            .footer-grid { grid-template-columns: 1fr 1fr; gap: 28px; }
        }
        @media (max-width: 992px) {
            .hero h1 { font-size: 40px; }
            .hero { min-height: 400px; padding: 44px 0; }
            .deal-wrap { flex-direction: column; }
            .deal-wrap .deal-img { flex: 0 0 260px; }
            .deal-wrap .deal-content { padding: 28px 30px; }
            .newsletter-wrap { padding: 32px 28px; flex-direction: column; text-align: center; }
            .newsletter-wrap form { max-width: 100%; }
            .search-wrap { min-width: 150px; }
        }
        @media (max-width: 768px) {
            header { border-radius: 28px; top: 8px; }
            .header-inner { padding: 8px 14px; flex-wrap: nowrap; }
            nav.main-nav { display: none; }
            .mobile-toggle { display: grid; place-items: center; }
            .products-grid { grid-template-columns: repeat(2, 1fr); gap: 14px; }
            .categories-grid { grid-template-columns: repeat(2, 1fr); gap: 12px; }
            .hero h1 { font-size: 30px; }
            .hero p { font-size: 15px; }
            .section-header h2 { font-size: 22px; }
            .deal-wrap .deal-content h3 { font-size: 22px; }
            .deal-wrap .deal-content .price-big { font-size: 26px; }
            .timer-box { min-width: 56px; padding: 8px 12px; }
            .timer-box .num { font-size: 20px; }
            .footer-grid { grid-template-columns: 1fr; gap: 20px; }
            .brand { font-size: 18px; }
            .search-wrap { min-width: 110px; padding: 0 10px 0 14px; }
            .search-wrap input { font-size: 13px; padding: 8px 0; }
            .header-actions .icon-btn { width: 34px; height: 34px; font-size: 15px; }
            .testimonial-card { flex: 0 0 280px; }
            .hero .actions .btn { padding: 10px 20px; font-size: 14px; }
            .section { padding: 36px 0; }
        }
        @media (max-width: 480px) {
            .products-grid { grid-template-columns: 1fr 1fr; gap: 10px; }
            .categories-grid { grid-template-columns: 1fr 1fr; gap: 10px; }
            .hero { min-height: 320px; padding: 30px 0; width: calc(100% - 20px); }
            .hero h1 { font-size: 26px; }
            .container { padding: 0 14px; }
            .deal-wrap .deal-content { padding: 20px 18px; }
            .deal-wrap .deal-img { flex: 0 0 190px; }
            .newsletter-wrap { padding: 24px 18px; }
            .newsletter-wrap .text h3 { font-size: 20px; }
            .product-card .body { padding: 12px 12px 8px; }
            .product-card .body h5 { font-size: 13px; }
            .product-card .body .price { font-size: 15px; }
            .product-card .footer { padding: 0 12px 12px; }
            .product-card .footer .add-btn { font-size: 12px; padding: 8px; }
            .timer-box { min-width: 46px; padding: 6px 8px; }
            .timer-box .num { font-size: 16px; }
            .timer-box .label { font-size: 9px; }
            .cat-card { padding: 16px 10px; }
            .cat-card .icon-wrap { width: 44px; height: 44px; font-size: 18px; }
            .cat-card h4 { font-size: 13px; }
        }
