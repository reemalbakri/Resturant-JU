Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Public Class AdminNotifications

    Inherits System.Web.UI.Page


    Private ReadOnly connectionString As String =
        ConfigurationManager.ConnectionStrings("JU").ConnectionString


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
        ' CHECK ADMIN
        ' ==========================================

        If Session("AccountType") Is Nothing Then

            Response.Redirect("Login.aspx")

            Return

        End If


        If Session("AccountType").ToString().ToLower() <> "admin" Then

            Response.Redirect("Login.aspx")

            Return

        End If


        ' ==========================================
        ' LOAD MESSAGES
        ' ==========================================

        If Not IsPostBack Then

            LoadMessages()

        End If

    End Sub


    ' ==========================================
    ' LOAD CASHIER MESSAGES
    ' ==========================================

    Private Sub LoadMessages()

        Dim dt As New DataTable()


        Using con As New SqlConnection(connectionString)


            Dim sql As String =
                "SELECT MessageID, UserID, FullName, " &
                "UniversityEmail, MessageText, SentDate, " &
                "IsRead, Subject, Importance, " &
                "MessageDate, Status " &
                "FROM ContactMessages " &
                "ORDER BY SentDate DESC"


            Using cmd As New SqlCommand(sql, con)


                Using da As New SqlDataAdapter(cmd)

                    da.Fill(dt)

                End Using

            End Using

        End Using


        If dt.Rows.Count = 0 Then

            rptMessages.Visible = False

            pnlEmpty.Visible = True

            Return

        End If


        rptMessages.Visible = True

        pnlEmpty.Visible = False


        rptMessages.DataSource = dt

        rptMessages.DataBind()


        ' Mark messages as read

        MarkMessagesAsRead()

    End Sub


    ' ==========================================
    ' MARK MESSAGES AS READ
    ' ==========================================

    Private Sub MarkMessagesAsRead()

        Using con As New SqlConnection(connectionString)


            Dim sql As String =
                "UPDATE ContactMessages " &
                "SET IsRead = 1 " &
                "WHERE IsRead = 0"


            Using cmd As New SqlCommand(sql, con)

                con.Open()

                cmd.ExecuteNonQuery()

            End Using

        End Using

    End Sub


    ' ==========================================
    ' MESSAGE CSS
    ' ==========================================

    Protected Function GetMessageClass(
        isRead As Object
    ) As String


        If Convert.ToBoolean(isRead) Then

            Return "message-card"

        Else

            Return "message-card unread"

        End If

    End Function


    ' ==========================================
    ' READ STATUS
    ' ==========================================

    Protected Function GetReadStatus(
        isRead As Object
    ) As String


        If Convert.ToBoolean(isRead) Then

            Return "<span class='read'>مقروءة</span>"

        Else

            Return "<span class='new'>جديدة</span>"

        End If

    End Function

End Class