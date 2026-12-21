Imports System.Data.SqlClient
Imports System.Configuration

Public Class AdminSendNotification

    Inherits System.Web.UI.Page


    Private ReadOnly connectionString As String =
        ConfigurationManager.ConnectionStrings("JU").ConnectionString


    Protected Sub Page_Load(
        ByVal sender As Object,
        ByVal e As EventArgs
    ) Handles Me.Load


        ' ==========================================
        ' CHECK LOGIN
        ' ==========================================

        If Session("UserID") Is Nothing Then

            Response.Redirect("Login.aspx")
            Return

        End If


        ' ==========================================
        ' CHECK ADMIN ACCOUNT
        ' ==========================================

        If Session("AccountType") Is Nothing Then

            Response.Redirect("Login.aspx")
            Return

        End If


        If Session("AccountType").ToString().ToLower() <> "admin" Then

            Response.Redirect("Login.aspx")
            Return

        End If


    End Sub



    ' ==========================================
    ' SEND MESSAGE TO CASHIER
    ' ==========================================

    Protected Sub btnSend_Click(
        ByVal sender As Object,
        ByVal e As EventArgs
    ) Handles btnSend.Click


        lblMessage.Text = ""


        ' ==========================================
        ' CHECK SUBJECT
        ' ==========================================

        If String.IsNullOrWhiteSpace(txtSubject.Text) Then

            lblMessage.ForeColor =
                Drawing.Color.Red

            lblMessage.Text =
                "الرجاء إدخال موضوع الرسالة."

            Return

        End If



        ' ==========================================
        ' CHECK IMPORTANCE
        ' ==========================================

        Dim importance As String = ""


        If rdoUrgent.Checked Then

            importance = "عاجل"

        ElseIf rdoNormal.Checked Then

            importance = "عادي"

        ElseIf rdoQuestion.Checked Then

            importance = "استفسار"

        Else

            lblMessage.ForeColor =
                Drawing.Color.Red

            lblMessage.Text =
                "الرجاء اختيار أهمية الموضوع."

            Return

        End If



        ' ==========================================
        ' CHECK MESSAGE
        ' ==========================================

        If String.IsNullOrWhiteSpace(txtMessage.Text) Then

            lblMessage.ForeColor =
                Drawing.Color.Red

            lblMessage.Text =
                "الرجاء كتابة رسالتك."

            Return

        End If



        Try

            ' ==========================================
            ' GET ADMIN ID
            ' ==========================================

            Dim adminID As Integer =
                Convert.ToInt32(Session("UserID"))



            ' ==========================================
            ' INSERT INTO AdminMessages
            ' ==========================================

            Using con As New SqlConnection(
                connectionString
            )


                Dim query As String =
                    "INSERT INTO AdminMessages " &
                    "(AdminID, Subject, Importance, MessageText, SentDate, Status, IsRead) " &
                    "VALUES " &
                    "(@AdminID, @Subject, @Importance, @MessageText, GETDATE(), N'جديدة', 0)"


                Using cmd As New SqlCommand(
                    query,
                    con
                )


                    cmd.Parameters.Add(
                        "@AdminID",
                        SqlDbType.Int
                    ).Value = adminID


                    cmd.Parameters.Add(
                        "@Subject",
                        SqlDbType.NVarChar,
                        200
                    ).Value =
                        txtSubject.Text.Trim()


                    cmd.Parameters.Add(
                        "@Importance",
                        SqlDbType.NVarChar,
                        50
                    ).Value =
                        importance


                    cmd.Parameters.Add(
                        "@MessageText",
                        SqlDbType.NVarChar
                    ).Value =
                        txtMessage.Text.Trim()


                    con.Open()

                    cmd.ExecuteNonQuery()


                End Using

            End Using



            ' ==========================================
            ' SUCCESS
            ' ==========================================

            lblMessage.ForeColor =
                Drawing.Color.Green

            lblMessage.Text =
                "تم إرسال الرسالة إلى الكاشير بنجاح."



            ' ==========================================
            ' CLEAR FORM
            ' ==========================================

            txtSubject.Text = ""

            txtMessage.Text = ""

            rdoUrgent.Checked = False

            rdoNormal.Checked = False

            rdoQuestion.Checked = False



        Catch ex As Exception


            lblMessage.ForeColor =
                Drawing.Color.Red

            lblMessage.Text =
                "حدث خطأ أثناء إرسال الرسالة: " &
                ex.Message


        End Try


    End Sub

End Class