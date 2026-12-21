Public Class admin
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load

        If Not IsPostBack Then

            'If you already have admin login/session,
            'we can enable this later.

            'If Session("IsAdmin") Is Nothing Then
            '    Response.Redirect("Login.aspx")
            'End If

        End If

    End Sub

End Class