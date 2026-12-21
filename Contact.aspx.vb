Imports System.Data.SqlClient
Imports System.Net
Imports System.Net.Mail

Public Class Contact
    Inherits System.Web.UI.Page

    Private connectionString As String =
        "Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=JU;Integrated Security=True"


    '========================================
    ' PAGE LOAD
    '========================================

    Protected Sub Page_Load(
        sender As Object,
        e As EventArgs) Handles Me.Load

        'User must be logged in
        If Session("UserID") Is Nothing Then

            Response.Redirect("Login.aspx")

            Return

        End If


        If Not IsPostBack Then

            'Automatically get the user's information
            LoadUserInformation()

        End If

    End Sub


    '========================================
    ' LOAD USER INFORMATION
    '========================================

    Private Sub LoadUserInformation()

        Dim userID As Integer =
            Convert.ToInt32(Session("UserID"))


        Using con As New SqlConnection(connectionString)

            Dim sql As String =
                "SELECT FullName, Email " &
                "FROM Users " &
                "WHERE UserID=@UserID"


            Using cmd As New SqlCommand(sql, con)

                cmd.Parameters.AddWithValue(
                    "@UserID",
                    userID)

                con.Open()


                Using reader As SqlDataReader =
                    cmd.ExecuteReader()

                    If reader.Read() Then

                        txtFullName.Text =
                            reader("FullName").ToString()

                        txtEmail.Text =
                            reader("Email").ToString()

                    End If

                End Using

            End Using

        End Using

    End Sub


    '========================================
    ' SEND MESSAGE
    '========================================

    Protected Sub btnSend_Click(
        sender As Object,
        e As EventArgs)

        lblMessage.Text = ""
        lblMessage.CssClass = ""


        'Get values
        Dim fullName As String =
            txtFullName.Text.Trim()

        Dim email As String =
            txtEmail.Text.Trim()

        Dim messageText As String =
            txtMessage.Text.Trim()


        '========================================
        ' VALIDATION
        '========================================

        If String.IsNullOrWhiteSpace(fullName) Then

            ShowError("الرجاء إدخال الاسم الكامل.")

            Return

        End If


        If String.IsNullOrWhiteSpace(email) Then

            ShowError("الرجاء إدخال الإيميل الجامعي.")

            Return

        End If


        If String.IsNullOrWhiteSpace(messageText) Then

            ShowError("الرجاء كتابة الرسالة.")

            Return

        End If


        If Not email.EndsWith("@ju.edu.jo",
                              StringComparison.OrdinalIgnoreCase) Then

            ShowError(
                "يرجى استخدام الإيميل الجامعي الخاص بالجامعة الأردنية.")

            Return

        End If


        Dim userID As Integer =
            Convert.ToInt32(Session("UserID"))


        Try

            '========================================
            ' SAVE MESSAGE TO DATABASE
            '========================================

            Dim messageID As Integer


            Using con As New SqlConnection(connectionString)

                Dim sql As String =
                    "INSERT INTO ContactMessages " &
                    "(UserID, FullName, UniversityEmail, MessageText) " &
                    "OUTPUT INSERTED.MessageID " &
                    "VALUES " &
                    "(@UserID, @FullName, @Email, @MessageText)"


                Using cmd As New SqlCommand(sql, con)

                    cmd.Parameters.AddWithValue(
                        "@UserID",
                        userID)

                    cmd.Parameters.AddWithValue(
                        "@FullName",
                        fullName)

                    cmd.Parameters.AddWithValue(
                        "@Email",
                        email)

                    cmd.Parameters.AddWithValue(
                        "@MessageText",
                        messageText)

                    con.Open()


                    messageID =
                        Convert.ToInt32(
                            cmd.ExecuteScalar())

                End Using

            End Using


            '========================================
            ' SEND EMAIL TO RESTAURANT MANAGER
            '========================================

            SendEmailToManager(
                messageID,
                fullName,
                email,
                messageText)


            '========================================
            ' SUCCESS
            '========================================

            ShowSuccess(
                "تم إرسال رسالتك بنجاح. " &
                "سيقوم مدير المطعم بالرد عليك قريباً.")

            txtMessage.Text = ""


        Catch ex As Exception

            ShowError(
                "حدث خطأ أثناء إرسال الرسالة: " &
                ex.Message)

        End Try

    End Sub


    '========================================
    ' SEND EMAIL
    '========================================

    Private Sub SendEmailToManager(
        messageID As Integer,
        fullName As String,
        email As String,
        messageText As String)

        '========================================
        ' CHANGE THIS TO RESTAURANT MANAGER EMAIL
        '========================================

        Dim managerEmail As String =
            "restaurantmanager@ju.edu.jo"


        Dim fromEmail As String =
            "YOUR_EMAIL@gmail.com"

        Dim fromPassword As String =
            "YOUR_APP_PASSWORD"


        Dim subject As String =
            "رسالة جديدة من موقع المطعم - رقم الرسالة " &
            messageID.ToString()


        Dim body As String =
            "تم استلام رسالة جديدة من موقع المطعم." &
            Environment.NewLine &
            Environment.NewLine &
            "رقم الرسالة: " &
            messageID.ToString() &
            Environment.NewLine &
            "الاسم الكامل: " &
            fullName &
            Environment.NewLine &
            "الإيميل الجامعي: " &
            email &
            Environment.NewLine &
            Environment.NewLine &
            "الرسالة:" &
            Environment.NewLine &
            messageText


        Dim mail As New MailMessage()

        mail.From =
            New MailAddress(fromEmail)

        mail.To.Add(managerEmail)

        mail.Subject =
            subject

        mail.Body =
            body

        mail.IsBodyHtml = False


        Dim smtp As New SmtpClient(
            "smtp.gmail.com",
            587)

        smtp.EnableSsl = True

        smtp.Credentials =
            New NetworkCredential(
                fromEmail,
                fromPassword)


        smtp.Send(mail)

    End Sub


    '========================================
    ' SUCCESS MESSAGE
    '========================================

    Private Sub ShowSuccess(
        message As String)

        lblMessage.Text = message

        lblMessage.CssClass =
            "success-message"

    End Sub


    '========================================
    ' ERROR MESSAGE
    '========================================

    Private Sub ShowError(
        message As String)

        lblMessage.Text = message

        lblMessage.CssClass =
            "error-message"

    End Sub

End Class