<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="AdminReviews.aspx.vb" Inherits="advsoft.AdminReviews" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <meta charset="utf-8" />

    <title>الآراء والتقييمات</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #faf8f7;
            font-family: "Segoe UI", Tahoma, Arial, sans-serif;
            direction: rtl;
            color: #29211f;
        }

        /* ================= NAVBAR ================= */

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
            align-items: center;
            gap: 45px;
        }

        .nav-links a {
            text-decoration: none;
            color: #4b3731;
            font-size: 16px;
            font-weight: 600;
        }

        .nav-links a:hover {
            color: #c52d16;
        }

        /* ================= PAGE ================= */

        .page {
            width: 850px;
            max-width: 92%;
            margin: 50px auto;
        }

        .title {
            color: #c52d16;
            font-size: 28px;
            font-weight: 800;
            margin-bottom: 5px;
        }

        .subtitle {
            color: #6f625e;
            font-size: 15px;
            margin-bottom: 35px;
        }

        /* ================= REVIEW ================= */

        .reviews {
            display: flex;
            flex-direction: column;
            gap: 18px;
        }

        .review-card {
            background: white;
            border: 1px solid #e8cfc8;
            border-radius: 17px;
            padding: 18px 22px;
            min-height: 115px;
            box-shadow: 0 2px 5px rgba(0,0,0,.02);
        }

        .review-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .customer {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: #fff0ec;
            border: 1px solid #f2d5ce;

            display: flex;
            align-items: center;
            justify-content: center;

            color: #c52d16;
            font-size: 18px;
        }

        .customer-info {
            display: flex;
            flex-direction: column;
        }

        .customer-name {
            font-size: 14px;
            font-weight: 800;
        }

        .stars {
            color: #c52d16;
            font-size: 15px;
            letter-spacing: 1px;
            margin-top: 2px;
        }

        .date {
            background: #f3f1f0;
            color: #766c68;
            border-radius: 12px;
            padding: 5px 11px;
            font-size: 11px;
        }

        .comment {
            margin-top: 15px;
            font-size: 13px;
            line-height: 1.8;
            color: #5f5551;
        }

        /* ================= ADMIN REPLY ================= */

        .reply-section {
            margin-top: 20px;
            padding-top: 18px;
            border-top: 1px solid #eee;
        }

        .reply-title {
            color: #c52d16;
            font-size: 14px;
            font-weight: 800;
            margin-bottom: 10px;
        }

        .reply-box {
            width: 100%;
            min-height: 90px;

            border: 1px solid #ddd;
            border-radius: 9px;

            padding: 12px;
            font-family: inherit;
            font-size: 13px;

            resize: vertical;
            outline: none;
        }

        .reply-box:focus {
            border-color: #c52d16;
            box-shadow: 0 0 0 2px rgba(197,45,22,.08);
        }

        .reply-button {
            margin-top: 10px;

            background: #c52d16;
            color: white;

            border: none;
            border-radius: 8px;

            padding: 10px 22px;

            font-family: inherit;
            font-size: 13px;
            font-weight: bold;

            cursor: pointer;
        }

        .reply-button:hover {
            background: #9f2413;
        }

        /* ================= EXISTING REPLY ================= */

        .admin-reply {
            margin-top: 18px;
            padding: 15px 18px;

            background: #fff5f2;

            border-right: 4px solid #c52d16;
            border-radius: 8px;
        }

        .admin-reply-title {
            color: #c52d16;
            font-size: 13px;
            font-weight: bold;
            margin-bottom: 7px;
        }

        .admin-reply-text {
            color: #5f5551;
            font-size: 13px;
            line-height: 1.8;
        }

        .reply-date {
            color: #999;
            font-size: 10px;
            margin-top: 8px;
        }

        /* ================= EMPTY ================= */

        .empty {
            background: white;
            border: 1px solid #ead8d3;
            border-radius: 15px;

            padding: 40px;
            text-align: center;

            color: #777;
            font-size: 16px;
        }

        /* ================= FOOTER ================= */

        .footer {
            margin-top: 70px;

            height: 80px;
            background: white;
            border-top: 1px solid #eee;

            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 0 70px;
        }

        .footer a {
            color: #4b3731;
            text-decoration: none;
            margin-left: 25px;
            font-weight: 600;
        }

        /* ================= MOBILE ================= */

        @media(max-width:700px) {

            .navbar {
                padding: 0 20px;
            }

            .nav-links {
                gap: 15px;
            }

            .page {
                max-width: 95%;
            }

            .footer {
                padding: 0 20px;
            }

            .review-header {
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
             alt="شعار الجامعة"
             onerror="this.style.display='none';" />

        <div class="nav-links">

            <a href="admin.aspx">
                الرئيسية
            </a>

            <a href="AdminSendNotification.aspx">
                التواصل مع المطعم
            </a>

            <a href="AdminNotifications.aspx">
                الإشعارات
            </a>

            <a href="Login.aspx">
                تسجيل الخروج
            </a>

        </div>

    </div>


    <!-- PAGE -->

    <div class="page">

        <div class="title">
            الآراء والتقييمات
        </div>

        <div class="subtitle">
            نظرة شاملة على تجربة زبائن مطعم الجامعة
        </div>


        <div class="reviews">

            <asp:Repeater
                ID="rptReviews"
                runat="server">

                <ItemTemplate>

                    <div class="review-card">

                        <!-- CUSTOMER -->

                        <div class="review-header">

                            <div class="customer">

                                <div class="avatar">
                                    👤
                                </div>

                                <div class="customer-info">

                                    <div class="customer-name">
                                        <%# Eval("CustomerName") %>
                                    </div>

                                    <div class="stars">
                                        <%# GenerateStars(Eval("Rating")) %>
                                    </div>

                                </div>

                            </div>


                            <div class="date">

                                <%# FormatReviewDate(Eval("CreatedDate")) %>

                            </div>

                        </div>


                        <!-- CUSTOMER COMMENT -->

                        <div class="comment">

                            <%# Eval("Comment") %>

                        </div>


                        <!-- ADMIN ALREADY REPLIED -->

                        <asp:Panel
                            ID="pnlExistingReply"
                            runat="server"
                            Visible='<%# Not String.IsNullOrWhiteSpace(Convert.ToString(Eval("AdminReply"))) %>'
                            CssClass="admin-reply">

                            <div class="admin-reply-title">
                                رد الإدارة
                            </div>

                            <div class="admin-reply-text">
                                <%# Eval("AdminReply") %>
                            </div>

                            <div class="reply-date">
                                <%# FormatReplyDate(Eval("ReplyDate")) %>
                            </div>

                        </asp:Panel>


                        <!-- ADMIN REPLY FORM -->

                        <asp:Panel
                            ID="pnlReply"
                            runat="server"
                            CssClass="reply-section">

                            <div class="reply-title">
                                الرد على التقييم
                            </div>

                            <asp:TextBox
                                ID="txtReply"
                                runat="server"
                                CssClass="reply-box"
                                TextMode="MultiLine"
                                placeholder="اكتب رد الإدارة هنا...">
                            </asp:TextBox>

                            <asp:Button
                                ID="btnReply"
                                runat="server"
                                Text="إرسال الرد"
                                CssClass="reply-button"
                                CommandArgument='<%# Eval("ReviewID") %>'
                                OnClick="btnReply_Click" />

                        </asp:Panel>


                    </div>

                </ItemTemplate>

            </asp:Repeater>


            <asp:Panel
                ID="pnlNoReviews"
                runat="server"
                CssClass="empty"
                Visible="false">

                لا توجد تقييمات حتى الآن.

            </asp:Panel>

        </div>

    </div>

</form>

</body>

</html>