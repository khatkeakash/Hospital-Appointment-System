<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="updatePatient.aspx.cs" Inherits="clinic1.updatePatient" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    
    <% 
        string a,b,c,d,e,f,g;
        a = Request.Params["h"];
        b = Request.Params["t1"];
        c = Request.Params["t2"];
        d = Request.Params["t3"];
        e = Request.Params["t4"];
        f = Request.Params["t5"];
        g = Request.Params["t7"];



        string path = "Data Source=DESKTOP-CC33II1\\SQLEXPRESS;Initial Catalog=clinic2;Trusted_Connection=True;";

        SqlConnection con = new SqlConnection(path);

        con.Open();

        SqlCommand cmd = new SqlCommand("update patien2 set pname='" + b + "',pmail='"+c+"',pphone='"+d+"',pdate='"+e+"',ptime='"+g+"',pdisc='"+f+"' where pid='"+a+"'", con);

        cmd.ExecuteNonQuery();


        Response.Redirect("ViewAppointments.aspx");
        %>
</body>
</html>
