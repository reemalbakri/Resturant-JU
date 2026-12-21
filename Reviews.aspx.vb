Imports System.Data.SqlClient
Imports System.Configuration

Public Class Reviews
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load

    End Sub

    Protected Sub btnSubmit_Click(ByVal sender As Object, ByVal e As EventArgs)

        lblMessage.Text = ""
        lblMessage.ForeColor = Drawing.Color.Red

        If String.IsNullOrWhiteSpace(txtName.Text) Then
            lblMessage.Text = "الرجاء إدخال الاسم الكامل."
            Return
        End If

        If String.IsNullOrWhiteSpace(txtEmail.Text) Then
            lblMessage.Text = "الرجاء إدخال الإيميل الجامعي."
            Return
        End If

        Dim rating As Integer = 0

        If star1.Checked Then
            rating = 1
        ElseIf star2.Checked Then
            rating = 2
        ElseIf star3.Checked Then
            rating = 3
        ElseIf star4.Checked Then
            rating = 4
        ElseIf star5.Checked Then
            rating = 5
        End If

        If rating = 0 Then
            lblMessage.Text = "الرجاء اختيار عدد النجوم."
            Return
        End If

        If String.IsNullOrWhiteSpace(txtComment.Text) Then
            lblMessage.Text = "الرجاء كتابة تعليقك."
            Return
        End If

        Try

            Dim connectionString As String =
                ConfigurationManager.ConnectionStrings("JU").ConnectionString

            Using con As New SqlConnection(connectionString)

                Dim query As String =
                    "INSERT INTO Reviews " &
                    "(CustomerName, UniversityEmail, Rating, Comment, CreatedDate) " &
                    "VALUES (@CustomerName, @UniversityEmail, @Rating, @Comment, GETDATE())"

                Using cmd As New SqlCommand(query, con)

                    cmd.Parameters.AddWithValue("@CustomerName", txtName.Text.Trim())
                    cmd.Parameters.AddWithValue("@UniversityEmail", txtEmail.Text.Trim())
                    cmd.Parameters.AddWithValue("@Rating", rating)
                    cmd.Parameters.AddWithValue("@Comment", txtComment.Text.Trim())

                    con.Open()
                    cmd.ExecuteNonQuery()

                End Using

            End Using

            lblMessage.ForeColor = Drawing.Color.Green
            lblMessage.Text = "تم إرسال تقييمك بنجاح! شكراً لمشاركتنا رأيك ❤️"

            txtName.Text = ""
            txtEmail.Text = ""
            txtComment.Text = ""

            star1.Checked = False
            star2.Checked = False
            star3.Checked = False
            star4.Checked = False
            star5.Checked = False

        Catch ex As Exception

            lblMessage.ForeColor = Drawing.Color.Red
            lblMessage.Text = "حدث خطأ أثناء إرسال التقييم: " & ex.Message

        End Try

    End Sub

End Class