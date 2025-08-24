-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 17, 2025 at 10:33 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `php-blog`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `title`) VALUES
(1, 'گیت هاب'),
(2, 'DevOps'),
(3, 'Docker'),
(4, 'ترافرم');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `comment` varchar(255) NOT NULL,
  `post_id` int(11) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `name`, `comment`, `post_id`, `status`) VALUES
(3, 'ممد قلی', 'لورم ایپسوم متن ساختگی با تولید سادگی نامفهوم از صنعت چاپ و با استفاده از طراحان گرافیک است.', 1, 1),
(4, 'نیما', 'لورم ایپسوم متن ساختگی با تولید سادگی نامفهوم از صنعت چاپ و با استفاده', 1, 1),
(5, 'زهرا', 'لورم ایپسوم متن ساختگی با تولید سادگی نامفهوم', 1, 1),
(6, 'مش عباس', 'لورم ایپسوم متن ساختگی با تولید سادگی نامفهوم از صنعت چاپ و با استفاده از طراحان گرافیک است.', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `category_id` int(11) NOT NULL,
  `author` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `title`, `body`, `category_id`, `author`, `image`) VALUES
(1, 'GitHub', 'GitHub چیست؟ هر آنچه باید درباره غول دنیای کدنویسی بدانید\nدر دنیای امروز که توسعه نرم‌افزار با سرعتی سرسام‌آور در حال رشد است، ابزارهای مدیریت کد منبع (Version Control Systems) نقشی حیاتی ایفا می‌کنند. یکی از مهم‌ترین و پرکاربردترین این ابزارها GitHub است؛ پلتفرمی که نه‌تنها فضای ذخیره‌سازی و همکاری روی کد را فراهم می‌کند، بلکه تبدیل به یک شبکه اجتماعی برای برنامه‌نویسان، توسعه‌دهندگان نرم‌افزار، مهندسان DevOps و حتی نویسندگان مستندات فنی شده است.\n\nGitHub چیست و چه کاربردی دارد؟\nGitHub یک سرویس مبتنی بر وب است که به کاربران اجازه می‌دهد پروژه‌های نرم‌افزاری خود را با استفاده از سیستم کنترل نسخه Git مدیریت و به اشتراک بگذارند. Git توسط لینوس توروالدز، خالق لینوکس، طراحی شد و GitHub در سال 2008 توسط یک تیم آمریکایی توسعه داده شد تا محیطی کاربرپسند، مشارکتی و قدرتمند برای استفاده از Git در فضای ابری فراهم کند.\n\nبه بیان ساده، GitHub جایی است که می‌توانید کدتان را آپلود، ذخیره، ویرایش و منتشر کنید، تغییرات را مدیریت نمایید و با دیگر توسعه‌دهندگان از سراسر جهان همکاری داشته باشید.\n\nمهم‌ترین ویژگی‌های GitHub\n1. کنترل نسخه (Version Control)\nهسته اصلی GitHub بر پایه Git است. این سیستم به شما اجازه می‌دهد که تاریخچه کامل تغییرات کد خود را حفظ کنید. اگر مشکلی پیش بیاید، به‌راحتی می‌توانید به نسخه‌های قبلی برگردید.\n\n2. مشارکت تیمی (Collaboration)\nبا استفاده از ابزارهایی مانند Pull Request، Issue Tracking و Project Boards، تیم‌ها می‌توانند به‌صورت سازمان‌یافته روی پروژه‌ها همکاری کنند. هر کسی می‌تواند تغییراتی را پیشنهاد دهد، و پس از بازبینی و تأیید، این تغییرات به پروژه اصلی اضافه می‌شود.\n\n3. کدباز (Open Source)\nGitHub خانه‌ی میلیون‌ها پروژه کدباز (Open Source) است. توسعه‌دهندگان می‌توانند از کدهای دیگران استفاده کنند، آن‌ها را بهبود دهند یا با ایجاد Fork، نسخه جدیدی از پروژه را ایجاد کنند.\n\n4. مدیریت پروژه‌ها\nGitHub امکانات متعددی برای مدیریت پروژه ارائه می‌دهد، از جمله ابزارهای کانبان مانند GitHub Projects که برای برنامه‌ریزی و پیگیری پیشرفت کار بسیار کاربردی هستند.\n\n5. مستندسازی\nبا استفاده از فایل‌های README.md، توسعه‌دهندگان می‌توانند پروژه‌های خود را به‌خوبی مستندسازی کنند. همچنین امکان ایجاد صفحات اختصاصی با GitHub Pages وجود دارد.\n\n6. ادغام با CI/CD\nGitHub به‌راحتی با ابزارهای DevOps و CI/CD مانند GitHub Actions، Jenkins، CircleCI و غیره ادغام می‌شود. این یعنی می‌توانید فرآیند تست، بیلد و دیپلوی را به‌صورت خودکار انجام دهید.', 1, 'علی خوب بخت', '1.JPG'),
(2, 'DevOps', 'در سال‌های اخیر، یکی از پرکاربردترین و تأثیرگذارترین مفاهیم در دنیای توسعه نرم‌افزار و فناوری اطلاعات، واژه‌ای به‌نام DevOps است. مفهومی که نه‌تنها فرآیند توسعه و دیپلوی نرم‌افزار را متحول کرده، بلکه فرهنگ همکاری و سرعت تحویل در تیم‌های فنی را دگرگون ساخته است.\n\nدر این مقاله، به‌صورت کامل و دقیق با DevOps آشنا خواهیم شد: از تعریف و فلسفه پشت آن گرفته تا ابزارها، مراحل پیاده‌سازی و مزایای آن در کسب‌وکارهای امروزی.\n\nDevOps چیست؟\nDevOps ترکیبی از دو واژه‌ی Development (توسعه) و Operations (عملیات) است و به مجموعه‌ای از شیوه‌ها، ابزارها و فرهنگ سازمانی گفته می‌شود که هدف آن خودکارسازی و ادغام فرآیندهای توسعه نرم‌افزار و عملیات IT است. DevOps می‌خواهد فاصله میان تیم توسعه و تیم عملیات را از بین ببرد و آن‌ها را در یک چرخه‌ی یکپارچه همکاری قرار دهد.\n\nفلسفه DevOps\nقبل از ظهور DevOps، توسعه‌دهندگان نرم‌افزار کدها را می‌نوشتند و آن‌ها را تحویل تیم عملیات می‌دادند تا در محیط سرور اجرا شوند. این جدایی باعث بروز مشکلات زیادی می‌شد:\n\nناسازگاری بین محیط توسعه و اجرا\n\nتأخیر در انتشار نسخه‌ها\n\nدشواری در حل باگ‌ها و مدیریت تغییرات\n\nکاهش کیفیت و سرعت تحویل محصول\n\nDevOps با ایجاد یک فرهنگ همکاری و یکپارچگی، این مشکلات را حل کرده و چرخه توسعه تا استقرار را سریع‌تر، قابل اطمینان‌تر و تکرارپذیرتر کرده است.\n\nاصول کلیدی DevOps\nخودکارسازی (Automation): از تست تا دیپلوی، هر مرحله‌ای که قابل تکرار باشد باید خودکار شود.\n\nادغام مستمر (CI): کدهای توسعه‌دهندگان به‌صورت مداوم در یک ریپازیتوری مرکزی ترکیب می‌شوند.\n\nتحویل مستمر (CD): کدها پس از تأیید، به‌صورت خودکار روی محیط‌های مختلف اجرا یا منتشر می‌شوند.\n\nنظارت و بازخورد: نظارت مداوم بر عملکرد سیستم و دریافت بازخورد از کاربران یا تیم‌ها.\n\nهمکاری بین تیمی: تیم‌های توسعه، عملیات، تست و امنیت باید در کنار هم کار کنند.\n\nابزارهای رایج در DevOps\n🔧 ابزارهای کنترل نسخه:\nGit\n\nGitHub / GitLab / Bitbucket\n\n🧪 ابزارهای CI/CD:\nJenkins\n\nGitHub Actions\n\nGitLab CI/CD\n\nCircleCI\n\nTravis CI\n\n📦 ابزارهای مدیریت پیکربندی و زیرساخت:\nDocker (کانتینرسازی)\n\nKubernetes (ارکستراسیون کانتینرها)\n\nAnsible / Chef / Puppet (مدیریت پیکربندی)\n\nTerraform (زیرساخت به‌عنوان کد)\n\n🧾 ابزارهای مانیتورینگ:\nPrometheus\n\nGrafana\n\nELK Stack (Elasticsearch, Logstash, Kibana)\n\nDatadog / New Relic\n\nمزایای DevOps برای کسب‌وکارها\nکاهش زمان عرضه به بازار (Time to Market)\n\nافزایش کیفیت نرم‌افزار و کاهش باگ‌ها\n\nبهره‌وری بالاتر در تیم‌های توسعه و عملیات\n\nاستقرار سریع‌تر و ایمن‌تر نسخه‌های جدید\n\nافزایش رضایت کاربران و مشتریان\n\nبهبود امنیت با خودکارسازی و سیاست‌های یکپارچه\n\nفرآیند چرخه DevOps\nچرخه DevOps معمولاً به صورت یک حلقه بی‌انتها (Infinity Loop) نمایش داده می‌شود که شامل مراحل زیر است:\n\nPlan (برنامه‌ریزی)\n\nDevelop (توسعه کد)\n\nBuild (ساخت پروژه)\n\nTest (تست خودکار)\n\nRelease (انتشار)\n\nDeploy (استقرار)\n\nOperate (عملیات و پشتیبانی)\n\nMonitor (نظارت و بهبود)\n\nتمام این مراحل به‌صورت پیوسته تکرار می‌شوند و با استفاده از ابزارهای مناسب، به شکل اتوماتیک انجام می‌گیرند.\n\nآیا DevOps فقط برای شرکت‌های بزرگ است؟\nخیر! یکی از مزایای مهم DevOps این است که در هر مقیاسی قابل پیاده‌سازی است. حتی یک تیم کوچک استارتاپی نیز می‌تواند با استفاده از GitHub Actions یا Jenkins فرآیند توسعه و دیپلوی خود را بهینه‌سازی کند. بسیاری از ابزارهای DevOps متن‌باز هستند و هزینه‌ی خاصی برای شروع نیاز ندارند.\n\nDevOps و فرهنگ سازمانی\nنکته‌ای مهم در DevOps این است که فقط ابزار نیست، بلکه یک فرهنگ است. DevOps از تیم‌ها می‌خواهد که به‌جای کار جداگانه، با یکدیگر همکاری کنند، دانش خود را به اشتراک بگذارند و مسئولیت مشترکی برای کیفیت محصول بپذیرند. بدون این فرهنگ، استفاده از ابزارهای DevOps به تنهایی نتیجه‌ی مطلوبی نخواهد داشت.\n\nجمع‌بندی\nDevOps انقلابی در شیوه‌ی توسعه و مدیریت نرم‌افزار است. با استفاده از ابزارها، اصول و فرهنگ DevOps، تیم‌های نرم‌افزاری می‌توانند سریع‌تر، بهتر و مطمئن‌تر نرم‌افزارهایی تولید کنند که پاسخگوی نیازهای متغیر کاربران باشند. در دنیایی که سرعت تحول اهمیت زیادی دارد، یادگیری و به‌کارگیری DevOps دیگر یک انتخاب نیست؛ بلکه یک ضرورت است.', 3, 'علی خوب بخت', '2.JPG'),
(3, 'Docker', 'Docker چیست؟ راهنمای کامل برای ورود به دنیای کانتینرسازی\nدر دنیای توسعه نرم‌افزار مدرن، مفاهیمی مثل چابکی (Agility)، مقیاس‌پذیری (Scalability) و خودکارسازی (Automation) بیش از هر زمان دیگری اهمیت پیدا کرده‌اند. در این مسیر، ابزارها و فناوری‌هایی به‌وجود آمده‌اند که توانسته‌اند این اهداف را محقق کنند. یکی از کلیدی‌ترین و محبوب‌ترین این فناوری‌ها، بدون شک Docker است.\n\nدر این مقاله، قصد داریم به‌صورت کامل، حرفه‌ای و در عین حال قابل‌فهم، Docker را معرفی کنیم؛ از تعریف و معماری گرفته تا مزایا، کاربردها و ابزارهای جانبی آن.\n\nDocker چیست؟\nDocker یک پلتفرم متن‌باز (Open Source) برای ایجاد، اجرا و مدیریت کانتینرها (Containers) است. به‌طور خلاصه، Docker به شما این امکان را می‌دهد که نرم‌افزار خود را به همراه تمام وابستگی‌هایش (مانند کتابخانه‌ها، پکیج‌ها، تنظیمات و غیره) در یک بسته‌ی مستقل و قابل‌حمل به نام کانتینر اجرا کنید.\n\nبه زبان ساده‌تر: با Docker می‌توانید بگویید:\n\n\"برنامه من در هر محیطی دقیقاً به همان شکلی کار می‌کند که روی سیستم من اجرا می‌شد!\"\n\nچرا Docker به‌وجود آمد؟\nقبل از Docker، معمولاً برنامه‌ها روی ماشین‌های فیزیکی یا ماشین‌های مجازی (VM) اجرا می‌شدند. این روش‌ها چند مشکل داشتند:\n\nحجم بالا و مصرف زیاد منابع سیستم در ماشین‌های مجازی\n\nدشواری در انتقال برنامه از محیط توسعه به محیط سرور\n\nتداخل بین نسخه‌های نرم‌افزار و وابستگی‌ها\n\nزمان‌بر بودن فرآیند نصب و راه‌اندازی برنامه‌ها\n\nDocker با معرفی کانتینرسازی (Containerization) این مشکلات را تا حد زیادی برطرف کرد. برخلاف ماشین‌های مجازی، کانتینرها بسیار سبک هستند، به‌سرعت اجرا می‌شوند و کاملاً ایزوله و مستقل هستند.', 2, 'علی خوب بخت', '3.JPG'),
(4, 'TerraForm', 'Terraform چیست؟ زیرساخت به‌عنوان کد (IaC) با قدرتی بی‌نظیر\nدر دنیای فناوری امروز، زیرساخت‌ها دیگر فقط مجموعه‌ای از سرورها و کابل‌ها نیستند؛ بلکه ساختارهایی هستند که می‌توان آن‌ها را مانند نرم‌افزار نوشت، ورژن‌بندی کرد، اشتراک‌گذاری کرد و در چند ثانیه روی هر پلتفرمی راه‌اندازی کرد. اینجا دقیقاً جایی است که Terraform وارد می‌شود.\n\nاگر به‌دنبال مدیریت هوشمندانه و اتوماتیک زیرساخت‌ها هستید، Terraform ابزاری است که نمی‌توانید از آن چشم‌پوشی کنید.\n\nTerraform چیست؟\nTerraform یک ابزار متن‌باز از شرکت HashiCorp است که برای مدیریت زیرساخت‌ها به‌عنوان کد (Infrastructure as Code - IaC) استفاده می‌شود. با Terraform می‌توان به‌جای کلیک‌کردن دستی در کنسول‌های ابری یا نوشتن اسکریپت‌های پیچیده، زیرساخت‌ها را با یک فایل متنی ساده توصیف و سپس آن‌ها را به‌صورت خودکار ایجاد، به‌روزرسانی یا حذف کرد.\n\nچرا Terraform اهمیت دارد؟\nدر گذشته، پیاده‌سازی زیرساخت به‌صورت دستی، وقت‌گیر، پرخطا و غیرقابل تکرار بود. اما با ابزارهایی مانند Terraform، شما می‌توانید:\n\nیک سرور EC2 در AWS، یک دیتابیس در Azure و یک Load Balancer در GCP را هم‌زمان و فقط با چند خط کد ایجاد کنید.\n\nتغییرات زیرساخت را ورژن‌بندی کرده و مانند کدهای نرم‌افزاری مدیریت کنید.\n\nمحیط‌های مختلف (توسعه، تست، تولید) را کاملاً یکسان بسازید.\n\nبه‌راحتی زیرساخت‌ها را حذف کرده و دوباره از نو بسازید.\n\nویژگی‌های کلیدی Terraform\n✅ زیرساخت به‌عنوان کد (IaC): توصیف کامل منابع با استفاده از کد\n\n✅ Cross-Platform: پشتیبانی از چندین ارائه‌دهنده (AWS, Azure, GCP, Kubernetes, GitHub و...)\n\n✅ Declarative: شما می‌گویید \"چه می‌خواهید\"، نه \"چگونه انجام شود\"\n\n✅ Plan and Apply: قابلیت مشاهده تغییرات قبل از اعمال آن‌ها\n\n✅ State Management: نگهداری وضعیت فعلی زیرساخت برای مقایسه با وضعیت مطلوب\n\n✅ Modularization: امکان ساخت ماژول‌های قابل استفاده مجدد برای زیرساخت\n\nTerraform چگونه کار می‌کند؟\nفرآیند اصلی استفاده از Terraform به ۳ مرحله ساده تقسیم می‌شود:\n\nWrite: تعریف زیرساخت در فایل‌هایی با پسوند .tf به زبان HCL (HashiCorp Configuration Language)\n\nPlan: اجرای دستور terraform plan برای بررسی آنچه قرار است تغییر کند\n\nApply: اجرای terraform apply برای اعمال تغییرات واقعی به زیرساخت\n\nTerraform با استفاده از یک فایل state، وضعیت فعلی منابع را پیگیری می‌کند تا فقط در صورت نیاز، تغییرات اعمال شوند.', 4, 'علی خوب بخت', '4.JPG');

-- --------------------------------------------------------

--
-- Table structure for table `posts_slider`
--

CREATE TABLE `posts_slider` (
  `id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts_slider`
--

INSERT INTO `posts_slider` (`id`, `post_id`, `active`) VALUES
(1, 1, 1),
(2, 4, 0),
(3, 2, 0);

-- --------------------------------------------------------

--
-- Table structure for table `subscribers`
--

CREATE TABLE `subscribers` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscribers`
--

INSERT INTO `subscribers` (`id`, `name`, `email`) VALUES
(1, 'سارا', 'sara@gmail.com'),
(2, 'نیما', 'nima@gmail.com'),
(3, 'علی', 'ali@gmail.com'),
(15, 'علی خوب بخت', 'sabad.golestan@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `password`) VALUES
(1, 'ali@gmail.com', '123456789'),
(2, 'nima@gmail.com', '123456');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `post_id` (`post_id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `posts_slider`
--
ALTER TABLE `posts_slider`
  ADD PRIMARY KEY (`id`),
  ADD KEY `post_id` (`post_id`);

--
-- Indexes for table `subscribers`
--
ALTER TABLE `subscribers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `posts_slider`
--
ALTER TABLE `posts_slider`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `subscribers`
--
ALTER TABLE `subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `posts_slider`
--
ALTER TABLE `posts_slider`
  ADD CONSTRAINT `posts_slider_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
