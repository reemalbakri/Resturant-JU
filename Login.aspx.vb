Imports System.Data.SqlClient

Public Class Login
    Inherits System.Web.UI.Page

    ' Change this connection string if needed
    Dim con As New SqlConnection("Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=JU;Integrated Security=True")

    Protected Sub btnLogin_Click(sender As Object, e As EventArgs) Handles btnLogin.Click

        lblError.Text = ""

        If txtEmail.Text.Trim() = "" Or txtPassword.Text.Trim() = "" Then
            lblError.Text = "Please enter your email and password."
            Exit Sub
        End If

        Try
            con.Open()

            Dim sql As String = "SELECT * FROM Users WHERE Email=@Email AND Password=@Password AND AccountType=@AccountType"

            Dim cmd As New SqlCommand(sql, con)

            cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim())
            cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim())
            cmd.Parameters.AddWithValue("@AccountType", ddlAccountType.SelectedValue)

            Dim reader As SqlDataReader = cmd.ExecuteReader()

            If reader.Read() Then

                'Store session values
                Session("UserID") = reader("UserID").ToString()
                Session("FullName") = reader("FullName").ToString()
                Session("Email") = reader("Email").ToString()
                Session("AccountType") = reader("AccountType").ToString()
                Session("Role") = reader("AccountType").ToString()

                reader.Close()
                con.Close()

                'Redirect according to account type
                If ddlAccountType.SelectedValue = "Admin" Then
                    Response.Redirect("Admin.aspx")
                ElseIf ddlAccountType.SelectedValue = "Casher" Then
                    Response.Redirect("CashierHome.aspx")

                    Else
                    Response.Redirect("Home.aspx")
                End If

            Else

                reader.Close()
                con.Close()

                lblError.Text = "Invalid email, password, or account type."

            End If

        Catch ex As Exception

            lblError.Text = ex.Message

            If con.State = ConnectionState.Open Then
                con.Close()
            End If

        End Try

    End Sub

End Class