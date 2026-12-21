<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="AddMeal.aspx.vb" Inherits="advsoft.AddMeal" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <meta charset="utf-8" />

    <title>إضافة وجبة جديدة</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #faf8f7;
            font-family: "Segoe UI", Tahoma, Arial;
            direction: rtl;
            color: #29211f;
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
            margin-left: 40px;
        }

        .nav-links {
            display: flex;
            gap: 45px;
        }

        .nav-links a {
            text-decoration: none;
            color: #4b3731;
            font-weight: 600;
        }

        .page {
            width: 850px;
            max-width: 92%;
            margin: 45px auto;
        }

        .title {
            color: #c52d16;
            font-size: 28px;
            font-weight: 800;
            margin-bottom: 5px;
        }

        .subtitle {
            color: #777;
            margin-bottom: 30px;
        }

        .form-container {
            background: transparent;
        }

        .row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .field {
            margin-bottom: 18px;
        }

        label {
            display: block;
            font-weight: 700;
            margin-bottom: 7px;
        }

        .input,
        .select,
        .textarea {
            width: 100%;
            border: 1px solid #e4c9c2;
            border-radius: 8px;
            background: white;
            padding: 12px 14px;
            font-family: inherit;
            outline: none;
            font-size: 14px;
        }

        .input:focus,
        .select:focus,
        .textarea:focus {
            border-color: #c52d16;
        }

        .textarea {
            height: 120px;
            resize: vertical;
        }

        .upload {
            height: 125px;
            border: 2px dashed #e5bdb4;
            border-radius: 10px;
            background: white;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            color: #c52d16;
            font-weight: 700;
        }

        .upload-icon {
            font-size: 28px;
            margin-bottom: 8px;
        }

        .buttons {
            display: flex;
            gap: 20px;
            margin-top: 35px;
        }

        .add {
            background: #c52d16;
            border: none;
            color: white;
            padding: 12px 30px;
            border-radius: 7px;
            font-family: inherit;
            font-weight: 800;
            cursor: pointer;
        }

        .cancel {
            background: white;
            border: 1px solid #e5c8c1;
            color: #4b3731;
            padding: 12px 30px;
            border-radius: 7px;
            font-family: inherit;
            font-weight: 700;
            cursor: pointer;
        }

        .message {
            margin-top: 15px;
            font-weight: 700;
        }

        .footer {
            margin-top: 70px;
            background: white;
            border-top: 1px solid #eee;
            height: 80px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 70px;
        }

        .footer a {
            text-decoration: none;
            color: #4b3731;
            margin-left: 25px;
        }

        @media(max-width:700px) {

            .row {
                grid-template-columns: 1fr;
            }

            .navbar {
                padding: 0 20px;
            }

            .nav-links {
                gap: 15px;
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

            <a href="admin.aspx">الرئيسية</a>

            <a href="AdminSendNotification.aspx">
                التواصل مع المطعم
            </a>

            <a href="AdminReviews.aspx">الإشعارات</a>

            <a href="Login.aspx"
               class="logout">
                تسجيل الخروج
            </a>

        </div>

    </div>


    <!-- CONTENT -->

    <div class="page">

        <div class="title">
            إضافة وجبة جديدة
        </div>

        <div class="subtitle">
            أدخل تفاصيل الوجبة لإضافتها إلى قائمة الطعام.
        </div>


        <div class="form-container">


            <div class="row">

                <!-- NAME -->

                <div class="field">

                    <label>
                        اسم الوجبة
                    </label>

                    <asp:TextBox
                        ID="txtItemName"
                        runat="server"
                        CssClass="input"
                        placeholder="مثال: منسف لحم">
                    </asp:TextBox>

                </div>


                <!-- PRICE -->

                <div class="field">

                    <label>
                        السعر (د.أ)
                    </label>

                    <asp:TextBox
                        ID="txtPrice"
                        runat="server"
                        CssClass="input"
                        TextMode="Number"
                        step="0.01"
                        placeholder="0.00">
                    </asp:TextBox>

                </div>

            </div>


            <!-- CATEGORY -->

            <div class="field">

                <label>
                    التصنيف
                </label>

                <asp:DropDownList
                    ID="ddlCategory"
                    runat="server"
                    CssClass="select">

                    <asp:ListItem Text="اختر التصنيف"
                        Value="" />

                    <asp:ListItem Text="فطور"
    Value="وجبة الفطور" />

<asp:ListItem Text="غداء"
    Value="وجبة الغذاء" />

                </asp:DropDownList>

            </div>


            <!-- DESCRIPTION -->

            <div class="field">

                <label>
                    وصف الوجبة
                </label>

                <asp:TextBox
                    ID="txtDescription"
                    runat="server"
                    CssClass="textarea"
                    TextMode="MultiLine"
                    placeholder="اكتب وصفاً جذاباً للوجبة يوضح المكونات...">
                </asp:TextBox>

            </div>


            <!-- IMAGE -->

            <div class="field">

                <label>
                    تحميل صورة الوجبة
                </label>

                <div class="upload">

                    <div class="upload-icon">
                        ☁
                    </div>

                    <asp:FileUpload
                        ID="fuImage"
                        runat="server" />

                    <span>
                        اضغط للتحميل أو اسحب الصورة هنا
                    </span>

                </div>

            </div>


            <!-- BUTTONS -->

            <div class="buttons">

                <asp:Button
                    ID="btnAddMeal"
                    runat="server"
                    Text="إضافة الوجبة"
                    CssClass="add"
                    OnClick="btnAddMeal_Click" />

                <asp:Button
                    ID="btnCancel"
                    runat="server"
                    Text="إلغاء"
                    CssClass="cancel"
                    CausesValidation="false"
                    OnClick="btnCancel_Click" />

            </div>


            <asp:Label
                ID="lblMessage"
                runat="server"
                CssClass="message">
            </asp:Label>


        </div>

    </div>

</form>

</body>
</html>
