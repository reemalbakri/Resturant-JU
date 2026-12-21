<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="About.aspx.vb" Inherits="advsoft.About" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>عن المطعم</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
     <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"
          rel="stylesheet" />

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #faf8f7;
            font-family: "Segoe UI", Tahoma, Arial, sans-serif;
            color: #29211f;
            direction: rtl;
        }

        .navbar {
    height: 90px;
    background: white;
    border-bottom: 1px solid #eee;

    display: flex;
    align-items: center;
    justify-content: center;

    padding: 0 80px;
}

        .logo {
            width: 55px;
            height: 55px;
            object-fit: contain;
            margin-left: 45px;
        }

        .nav-links {
            display: flex;
            gap: 48px;
            align-items: center;
        }

        .nav-links a {
            text-decoration: none;
            color: #4b3731;
            font-size: 17px;
            font-weight: 600;
        }

        .nav-links a:hover {
            color: #c52d16;
        }

        .logout {
            margin-right: auto;
        }

        .container {
            width: 900px;
            max-width: 90%;
            margin: 55px auto;
        }

        .title {
            text-align: center;
            font-size: 34px;
            font-weight: 800;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #c52d16;
            font-size: 15px;
            font-weight: 600;
            margin-bottom: 35px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
        }

        .card {
            height: 180px;
            background: white;
            border: 1px solid #eee;
            border-radius: 18px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            color: #29211f;
            box-shadow: 0 2px 8px rgba(0,0,0,.03);
            transition: .2s;
        }

        .card:hover {
            transform: translateY(-3px);
            box-shadow: 0 7px 20px rgba(0,0,0,.08);
        }

        .icon {
            width: 50px;
            height: 50px;
            border-radius: 15px;
            background: #fff0ec;
            color: #c52d16;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 25px;
            margin-bottom: 14px;
        }

        .card-title {
            font-size: 18px;
            font-weight: 800;
            margin-bottom: 5px;
        }

        .card-description {
            font-size: 13px;
            color: #777;
        }

        .footer {
            margin-top: 70px;
            height: 85px;
            background: white;
            border-top: 1px solid #eee;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 80px;
        }

        .footer a {
            color: #4b3731;
            text-decoration: none;
            margin-left: 30px;
        }

        .social {
            font-size: 25px;
            display: flex;
            gap: 20px;
        }

        @media(max-width:700px) {

            .navbar {
                padding: 0 20px;
            }

            .nav-links {
                gap: 15px;
            }

            .cards {
                grid-template-columns: 1fr;
            }

             .footer {
            border-top: 1px solid #eeeeee;
            min-height: 75px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 70px;
            direction: rtl;
        }

        .footer-links {
            display: flex;
            gap: 40px;
            align-items: center;
        }

        .footer-links a {
            text-decoration: none;
            color: #333;
            font-size: 16px;
            font-weight: 500;
            transition: 0.3s;
        }

        .footer-links a:hover {
            color: #9c2d17;
        }

        .footer-links .active {
            color: #9c2d17;
            font-weight: bold;
        }

        .social-links {
            display: flex;
            gap: 25px;
            direction: ltr;
        }

        .social-links a {
            color: #111;
            font-size: 34px;
            transition: 0.3s;
        }

        .social-links a:hover {
            color: #9c2d17;
            transform: scale(1.1);
        }

        }

    </style>


</head>

<body>

<form id="form1" runat="server">

    <!-- NAVBAR -->

    <div class="navbar">

        <img src="University_of_Jordan_Logo.svg.jpeg"
             class="logo"
             onerror="this.style.display='none';" />

        <div class="nav-links">

            <a href="Home.aspx">الرئيسية</a>

            <a href="About.aspx">عن المطعم</a>

            <a href="Rules.aspx">الأنظمة والقوانين</a>

            <a href="notificatons.aspx">الإشعارات</a>

            <a href="Login.aspx"
               class="logout">
                تسجيل الخروج
            </a>

        </div>

    </div>


<section class="hero">

    <div class="hero-content">

<h1>عن مطعم الجامعة الأردنية</h1>
        </div>
        </section>



<div class="container my-5">

<div class="about-card text-center">

<div class="icon">🏛️</div>

<h2>نبذة عن المطعم</h2>

<p>

يقدم مطعم الجامعة الأردنية خدمات غذائية متنوعة للطلبة وأعضاء الهيئة التدريسية والإدارية
وزوار الجامعة، مع الالتزام بأعلى معايير الجودة والصحة والسلامة الغذائية، وتوفير بيئة
غذائية آمنة ومريحة داخل الحرم الجامعي.

</p>

</div>

<div class="about-card">

<div class="icon text-center">👁️</div>

<h2 class="text-center">الرؤية</h2>

<p>

استمرارية الارتقاء في مستويات تقديم الخدمات الغذائية في الجامعة وفقاً لشروط الصحة
وسلامة الغذاء والمحافظة على التنمية المستدامة.

</p>

</div>

<div class="about-card">

<div class="icon text-center">🎯</div>

<h2 class="text-center">الرسالة</h2>

<p>

تقديم خدمات غذائية بمستوى وجودة عالية للطلبة والهيئة الإدارية والتدريسية
ومرتادي الجامعة، بما يحقق رضا المستفيدين ويلتزم بأفضل معايير الجودة والسلامة.

</p>

</div>

<div class="about-card">

<div class="icon text-center">⭐</div>

<h2 class="text-center">الغايات والأهداف</h2>

<p>

✔ خلق بيئة جامعية آمنة تحقق أهداف الاستدامة.

<br><br>

✔ تقديم خدمات غذائية متميزة وفقاً لشروط الصحة والسلامة الغذائية.

<br><br>

✔ تطوير وتحديث البنية التحتية والفوقية للمطعم.

<br><br>

✔ المحافظة على أمن وسلامة الغذاء بما يساهم في الحفاظ على صحة الطلبة
ومرتادي الجامعة.

</p>

</div>

</div>
     <!-- FOOTER -->

            <div class="footer">

                <!-- Social Media -->

                <div class="social-links">

                    <!-- Facebook -->
                    <a href="https://web.facebook.com/imadmansour01?rdid=hK8PFXhBhehebvfP&share_url=https%3A%2F%2Fweb.facebook.com%2Fshare%2F1C4q6WPrk2%2F%3F_rdc%3D1%26_rdr#"
                       target="_blank"
                       title="Facebook">
                        <i class="fa-brands fa-facebook"></i>
                    </a>


                    <!-- Twitter / X -->
                    <a href="https://units.ju.edu.jo/ar/restaurantUnit/Home.aspx"
                       target="_blank"
                       title="Twitter">
                        <i class="fa-brands fa-twitter"></i>
                    </a>

                </div>


                <!-- Footer Pages -->

                <div class="footer-links">

                    <a href="policy.aspx" class="active">
                        سياسة الخصوصية
                    </a>

                    <a href="call.aspx">
                        اتصل بنا
                    </a>

                </div>

            </div>

       

</form>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>