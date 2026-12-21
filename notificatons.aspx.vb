Imports System.Data
Imports System.Data.SqlClient

Public Class notificatons
    Inherits System.Web.UI.Page

    Private ReadOnly connectionString As String =
        "Data Source=(LocalDB)\MSSQLLocalDB;Initial Catalog=JU;Integrated Security=True"

    Protected Sub Page_Load(
        ByVal sender As Object,
        ByVal e As EventArgs) Handles Me.Load

        If Session("UserID") Is Nothing Then
            Response.Redirect("Login.aspx")
            Return
        End If

        If Not IsPostBack Then
            LoadAdminReplies()
        End If

    End Sub


    Private Sub LoadAdminReplies()

        Try

            Dim userEmail As String = ""

            If Session("UniversityEmail") IsNot Nothing Then
                userEmail = Session("UniversityEmail").ToString()
            ElseIf Session("Email") IsNot Nothing Then
                userEmail = Session("Email").ToString()
            End If


            Dim query As String =
                "SELECT " &
                "ReviewID, " &
                "CustomerName, " &
                "Comment, " &
                "AdminReply, " &
                "ReplyDate " &
                "FROM Reviews " &
                "WHERE UniversityEmail = @Email " &
                "AND AdminReply IS NOT NULL " &
                "AND LTRIM(RTRIM(AdminReply)) <> '' " &
                "ORDER BY ReplyDate DESC"


            Using con As New SqlConnection(connectionString)

                Using cmd As New SqlCommand(query, con)

                    cmd.Parameters.Add("@Email", SqlDbType.NVarChar, 255).Value =
                        userEmail

                    Using da As New SqlDataAdapter(cmd)

                        Dim dt As New DataTable()

                        da.Fill(dt)

                        NotificationRepeater.DataSource = dt
                        NotificationRepeater.DataBind()

                    End Using

                End Using

            End Using


        Catch ex As Exception

            Response.Write(
                "<script>alert('Error: " &
                ex.Message.Replace("'", "") &
                "');</script>"
            )

        End Try

    End Sub

End Class