Imports System.Data.SqlClient

Public Class Register
    Inherits System.Web.UI.Page

    Dim con As New SqlConnection("Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=JU;Integrated Security=True")

    Protected Sub btnRegister_Click(sender As Object, e As EventArgs) Handles btnRegister.Click

        lblMessage.ForeColor = Drawing.Color.Red
        lblMessage.Text = ""

        'Validation
        If txtName.Text.Trim = "" Or
           txtEmail.Text.Trim = "" Or
           txtPhone.Text.Trim = "" Or
           txtPassword.Text.Trim = "" Or
           txtConfirmPassword.Text.Trim = "" Then

            lblMessage.Text = "Please fill in all fields."
            Exit Sub
        End If

        If ddlAccountType.SelectedValue = "" Then
            lblMessage.Text = "Please select an account type."
            Exit Sub
        End If

        If txtPassword.Text <> txtConfirmPassword.Text Then
            lblMessage.Text = "Passwords do not match."
            Exit Sub
        End If

        Try

            con.Open()

            'Check if email already exists
            Dim checkCmd As New SqlCommand("SELECT COUNT(*) FROM Users WHERE Email=@Email", con)
            checkCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim())

            Dim count As Integer = Convert.ToInt32(checkCmd.ExecuteScalar())

            If count > 0 Then
                lblMessage.Text = "This email is already registered."
                con.Close()
                Exit Sub
            End If

            'Insert new user
            Dim sql As String = "INSERT INTO Users (FullName, Email, Phone, Password, AccountType)
                                 VALUES (@FullName,@Email,@Phone,@Password,@AccountType)"

            Dim cmd As New SqlCommand(sql, con)

            cmd.Parameters.AddWithValue("@FullName", txtName.Text.Trim())
            cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim())
            cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim())
            cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim())
            cmd.Parameters.AddWithValue("@AccountType", ddlAccountType.SelectedValue)

            cmd.ExecuteNonQuery()

            con.Close()

            lblMessage.ForeColor = Drawing.Color.Green
            lblMessage.Text = "Registration completed successfully."

            Response.Redirect("Login.aspx")

        Catch ex As Exception

            lblMessage.Text = ex.Message

            If con.State = ConnectionState.Open Then
                con.Close()
            End If

        End Try

    End Sub

End Class