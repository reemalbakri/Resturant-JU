Imports System
Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Partial Class CashierNotifications

    Inherits System.Web.UI.Page


    Private ReadOnly connectionString As String =
        ConfigurationManager.ConnectionStrings("JU").ConnectionString


    ' =====================================================
    ' PAGE LOAD
    ' =====================================================

    Protected Sub Page_Load(
        sender As Object,
        e As EventArgs
    ) Handles Me.Load


        ' ==========================================
        ' CHECK LOGIN
        ' ==========================================

        If Session("UserID") Is Nothing Then

            Response.Redirect("Login.aspx")

            Return

        End If


        ' ==========================================
        ' CHECK CASHIER ACCOUNT
        ' ==========================================

        If Session("AccountType") Is Nothing Then

            Response.Redirect("Login.aspx")

            Return

        End If


        If Session("AccountType").ToString().ToLower() <> "casher" Then

            Response.Redirect("Login.aspx")

            Return

        End If


        ' ==========================================
        ' LOAD ADMIN MESSAGES
        ' ==========================================

        If Not IsPostBack Then

            LoadNotifications()

        End If

    End Sub


    ' =====================================================
    ' LOAD ADMIN → CASHIER MESSAGES
    ' =====================================================

    Private Sub LoadNotifications()

        Dim dt As New DataTable()


        Using con As New SqlConnection(connectionString)


            Dim query As String =
                "SELECT " &
                "AdminMessageID, " &
                "AdminID, " &
                "Subject, " &
                "Importance, " &
                "MessageText, " &
                "SentDate, " &
                "Status, " &
                "IsRead " &
                "FROM AdminMessages " &
                "ORDER BY SentDate DESC"


            Using cmd As New SqlCommand(query, con)


                Using adapter As New SqlDataAdapter(cmd)

                    adapter.Fill(dt)

                End Using

            End Using

        End Using


        ' ==========================================
        ' DISPLAY MESSAGES
        ' ==========================================

        NotificationsRepeater.DataSource = dt

        NotificationsRepeater.DataBind()


        ' ==========================================
        ' EMPTY MESSAGE
        ' ==========================================

        If dt.Rows.Count = 0 Then

            pnlEmpty.Visible = True

        Else

            pnlEmpty.Visible = False

        End If

    End Sub


    ' =====================================================
    ' GET ICON
    ' =====================================================

    Protected Function GetNotificationIcon(
        importance As String
    ) As String


        If String.IsNullOrEmpty(importance) Then

            Return "🔔"

        End If


        Select Case importance.ToLower()

            Case "عاجل"

                Return "🚨"

            Case "عادي"

                Return "🔔"

            Case "استفسار"

                Return "❓"

            Case Else

                Return "🔔"

        End Select

    End Function


    ' =====================================================
    ' MARK ONE MESSAGE AS READ
    ' =====================================================

    Protected Sub MarkAsRead(
        sender As Object,
        e As EventArgs
    )


        Dim button As Button =
            CType(sender, Button)


        Dim messageID As Integer =
            Convert.ToInt32(button.CommandArgument)


        Dim query As String =
            "UPDATE AdminMessages " &
            "SET IsRead = 1 " &
            "WHERE AdminMessageID = @AdminMessageID"


        Using con As New SqlConnection(connectionString)


            Using cmd As New SqlCommand(
                query,
                con
            )


                cmd.Parameters.Add(
                    "@AdminMessageID",
                    SqlDbType.Int
                ).Value = messageID


                con.Open()

                cmd.ExecuteNonQuery()

            End Using

        End Using


        LoadNotifications()

    End Sub


    ' =====================================================
    ' DELETE MESSAGE
    ' =====================================================

    Protected Sub DeleteNotification(
        sender As Object,
        e As EventArgs
    )


        Dim button As Button =
            CType(sender, Button)


        Dim messageID As Integer =
            Convert.ToInt32(button.CommandArgument)


        Dim query As String =
            "DELETE FROM AdminMessages " &
            "WHERE AdminMessageID = @AdminMessageID"


        Using con As New SqlConnection(connectionString)


            Using cmd As New SqlCommand(
                query,
                con
            )


                cmd.Parameters.Add(
                    "@AdminMessageID",
                    SqlDbType.Int
                ).Value = messageID


                con.Open()

                cmd.ExecuteNonQuery()

            End Using

        End Using


        LoadNotifications()

    End Sub


    ' =====================================================
    ' MARK ALL AS READ
    ' =====================================================

    Protected Sub MarkAllAsRead(
        sender As Object,
        e As EventArgs
    )


        Dim query As String =
            "UPDATE AdminMessages " &
            "SET IsRead = 1 " &
            "WHERE IsRead = 0"


        Using con As New SqlConnection(connectionString)


            Using cmd As New SqlCommand(
                query,
                con
            )


                con.Open()

                cmd.ExecuteNonQuery()

            End Using

        End Using


        LoadNotifications()

    End Sub

End Class