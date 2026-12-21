<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="ContactAdmin.aspx.vb" Inherits="advsoft.ContactAdmin" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>التواصل مع الإدارة</title>

    <meta charset="utf-8" />

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: "Segoe UI", Tahoma, Arial, sans-serif;
            background: #f5f6f8;
            direction: rtl;
            color: #333;
        }

        /* =========================
           NAVBAR
        ========================= */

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

        .menu {
            display: flex;
            gap: 30px;
            align-items: center;
        }

        .menu a {
            text-decoration: none;
            color: #333;
            font-size: 16px;
            font-weight: 500;
        }

        .menu a:hover {
            color: #8b1e1e;
        }

        .logout {
            color: #8b1e1e !important;
        }

        /* =========================
           PAGE
        ========================= */

        .page-container {
            width: 90%;
            max-width: 900px;
            margin: 50px auto;
        }

        .page-title {
            text-align: center;
            margin-bottom: 35px;
        }

        .page-title h1 {
            margin: 0;
            color: #8b1e1e;
            font-size: 32px;
        }

        .page-title p {
            color: #777;
            margin-top: 10px;
        }

        /* =========================
           FORM CARD
        ========================= */

        .contact-card {
            background: white;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.08);
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 10px;
            color: #333;
        }

        .required {
            color: #b22222;
        }

        .text-input,
        .message-input {
            width: 100%;
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 13px 15px;
            font-size: 15px;
            font-family: inherit;
            outline: none;
        }

        .text-input:focus,
        .message-input:focus {
            border-color: #8b1e1e;
            box-shadow: 0 0 0 2px rgba(139,30,30,0.08);
        }

        .message-input {
            min-height: 180px;
            resize: vertical;
        }

        /* =========================
           IMPORTANCE
        ========================= */

        .importance-buttons {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .importance-buttons input {
            display: none;
        }

        .importance-buttons label {
            cursor: pointer;
            padding: 12px 30px;
            border: 1px solid #ddd;
            border-radius: 8px;
            background: #fff;
            transition: 0.2s;
            font-weight: 600;
        }

        .importance-buttons label:hover {
            border-color: #8b1e1e;
        }

        .importance-buttons input:checked + label {
            background: #8b1e1e;
            color: white;
            border-color: #8b1e1e;
        }

        /* =========================
           SEND BUTTON
        ========================= */

        .send-button {
            width: 100%;
            border: none;
            background: #8b1e1e;
            color: white;
            padding: 15px;
            border-radius: 8px;
            font-size: 17px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 10px;
        }

        .send-button:hover {
            background: #6f1717;
        }

        /* =========================
           MESSAGE
        ========================= */

        .message {
            display: block;
            text-align: center;
            margin-bottom: 20px;
            font-weight: bold;
        }

        /* =========================
           RESPONSIVE
        ========================= */

        @media (max-width: 700px) {

            .navbar {
                padding: 0 20px;
            }

            .menu {
                gap: 12px;
            }

            .menu a {
                font-size: 13px;
            }

            .contact-card {
                padding: 22px;
            }

        }

    </style>

</head>


<body>

<form id="form1" runat="server">

    <!-- =========================
         NAVBAR
    ========================= -->

    <div class="navbar">

        <img src="University_of_Jordan_Logo.svg.jpeg"
             class="logo"
             onerror="this.style.display='none';" />

        <div class="menu">

            <a href="CashierHome.aspx">
               الرئيسية
            </a>
            <a href="ContactAdmin.aspx">
                التواصل مع الإدارة
            </a>
            <a href="CashierNotifications.aspx">
                الاشعارات
            </a>

            <a href="Login.aspx" class="logout">
                تسجيل الخروج
            </a>

        </div>

    </div>


    <!-- =========================
         PAGE
    ========================= -->

    <div class="page-container">

        <div class="page-title">

            <h1>
                التواصل مع الإدارة
            </h1>

            <p>
                يمكنك إرسال رسالة إلى إدارة المطعم وسيتم مراجعتها والرد عليها.
            </p>

        </div>


        <div class="contact-card">

            <asp:Label
                ID="lblMessage"
                runat="server"
                CssClass="message">
            </asp:Label>


            <!-- الموضوع -->

            <div class="form-group">

                <label>
                    الموضوع
                    <span class="required">*</span>
                </label>

                <asp:TextBox
                    ID="txtSubject"
                    runat="server"
                    CssClass="text-input"
                    MaxLength="200"
                    placeholder="اكتب موضوع الرسالة">
                </asp:TextBox>

            </div>


            <!-- أهمية الموضوع -->

            <div class="form-group">

                <label>
                    أهمية الموضوع
                    <span class="required">*</span>
                </label>


                <div class="importance-buttons">

                    <asp:RadioButton
                        ID="rdoUrgent"
                        runat="server"
                        GroupName="Importance"
                        Text="عاجل"
                        Value="عاجل" />

                    <asp:RadioButton
                        ID="rdoNormal"
                        runat="server"
                        GroupName="Importance"
                        Text="عادي"
                        Value="عادي" />

                    <asp:RadioButton
                        ID="rdoQuestion"
                        runat="server"
                        GroupName="Importance"
                        Text="استفسار"
                        Value="استفسار" />

                </div>

            </div>


            <!-- الرسالة -->

            <div class="form-group">

                <label>
                    رسالتك
                    <span class="required">*</span>
                </label>

                <asp:TextBox
                    ID="txtMessage"
                    runat="server"
                    CssClass="message-input"
                    TextMode="MultiLine"
                    placeholder="اكتب رسالتك هنا...">
                </asp:TextBox>

            </div>


            <!-- إرسال -->

            <asp:Button
                ID="btnSend"
                runat="server"
                Text="إرسال رسالة"
                CssClass="send-button" />

        </div>

    </div>

</form>

</body>

</html>