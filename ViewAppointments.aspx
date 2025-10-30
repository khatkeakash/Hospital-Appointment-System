<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewAppointments.aspx.cs" Inherits="clinic1.ViewAppointments" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <h2>Patient List</h2>
    <table border="1px">
        <tr>
            <th>id</th>
            <th>Patient Name</th>
            <th>Patient Email</th>
            <th> Patient phone</th>
            <th>Patient date</th>
            <th>time</th>
            <th>disc</th>
        </tr>
    <% 
        string path = "Data Source=DESKTOP-CC33II1\\SQLEXPRESS;Initial Catalog=clinic2;Trusted_Connection=True;";

        SqlConnection con = new SqlConnection(path);

        con.Open();

        SqlCommand cmd = new SqlCommand("select * from patient2 where pdname='" + Session["sp"] + "'", con);

        SqlDataReader br = cmd.ExecuteReader();

        while (br.Read())
        {


%>

        <tr>
           <td><%=br["pid"]%> </td>
            <td><%=br["pname"] %></td>
            <td><%=br["pphone"] %></td>
            
            <td><%=br["pmail"] %></td>
            <td><%=br["pdate"] %></td>
            <td><%=br["ptime"] %></td>
            <td><%=br["pdisc"] %></td>

            <td>
                <a href="EditPatient.aspx?x=<%=br["pid"]%>" class="btn btn-outline-primary" >Edit</a> |
                <a href="DeletePatient.aspx?x=<%=br["pid"]%>" class="btn btn-outline-danger" >Delete</a>
            </td>
        </tr>


        <%
        }

%>
</table>
</body>
</html>
