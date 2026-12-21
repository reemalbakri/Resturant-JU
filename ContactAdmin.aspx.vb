Imports System.Data.SqlClient
Imports System.Configuration

Public Class ContactAdmin

    Inherits System.Web.UI.Page


    Protected Sub Page_Load(
        ByVal sender As Object,
        ByVal e As EventArgs
    ) Handles Me.Load

        ' Make sure the user is logged in

        If Session("UserID") Is Nothing Then

            Response.Redirect("Login.aspx")
            Return

        End If

    End Sub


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

            Dim connectionString As String =
                ConfigurationManager.ConnectionStrings("JU").ConnectionString

            Dim userID As Integer =
                Convert.ToInt32(Session("UserID"))

            Using con As New SqlConnection(connectionString)

                con.Open()

                ' Get user information
                Dim fullName As String = ""
                Dim email As String = ""

                Dim userQuery As String =
                    "SELECT FullName, Email FROM Users WHERE UserID = @UserID"

                Using userCmd As New SqlCommand(userQuery, con)

                    userCmd.Parameters.AddWithValue("@UserID", userID)

                    Using reader As SqlDataReader = userCmd.ExecuteReader()

                        If reader.Read() Then

                            fullName = reader("FullName").ToString()
                            email = reader("Email").ToString()

                        Else

                            lblMessage.ForeColor = Drawing.Color.Red
                            lblMessage.Text = "لم يتم العثور على بيانات المستخدم."

                            Return

                        End If

                    End Using

                End Using


                ' Insert message
                Dim query As String =
                    "INSERT INTO ContactMessages " &
                    "(UserID, FullName, UniversityEmail, Subject, Importance, MessageText, SentDate, Status, IsRead) " &
                    "VALUES " &
                    "(@UserID, @FullName, @UniversityEmail, @Subject, @Importance, @MessageText, GETDATE(), N'جديدة', 0)"

                Using cmd As New SqlCommand(query, con)

                    cmd.Parameters.AddWithValue("@UserID", userID)

                    cmd.Parameters.AddWithValue("@FullName", fullName)

                    cmd.Parameters.AddWithValue("@UniversityEmail", email)

                    cmd.Parameters.AddWithValue("@Subject",
                                                txtSubject.Text.Trim())

                    cmd.Parameters.AddWithValue("@Importance",
                                                importance)

                    cmd.Parameters.AddWithValue("@MessageText",
                                                txtMessage.Text.Trim())

                    cmd.ExecuteNonQuery()

                End Using

            End Using


            ' SUCCESS

            lblMessage.ForeColor = Drawing.Color.Green

            lblMessage.Text =
                "تم إرسال رسالتك بنجاح إلى الإدارة."

            txtSubject.Text = ""
            txtMessage.Text = ""

            rdoUrgent.Checked = False
            rdoNormal.Checked = False
            rdoQuestion.Checked = False


        Catch ex As Exception

            lblMessage.ForeColor = Drawing.Color.Red

            lblMessage.Text =
                "حدث خطأ أثناء إرسال الرسالة: " & ex.Message

        End Try

    End Sub

End Class