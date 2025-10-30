<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Page Title="" Language="C#" MasterPageFile="~/mainClinic.Master" AutoEventWireup="true" CodeBehind="savepataient.aspx.cs" Inherits="clinic1.savepataient" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <% 
        string a,b,c,d,e,f,g,h;
        a = Request.Params["t1"];
        b = Request.Params["t2"];
        c = Request.Params["t3"];
        d = Request.Params["t4"];
        e = Request.Params["t5"];
        g = Request.Params["t6"];
        h = Request.Params["t7"];


        string path ="Data Source=DESKTOP-CC33II1\\SQLEXPRESS;Initial Catalog=clinic2;Trusted_Connection=True;"; 

        SqlConnection conn =new SqlConnection(path);
        conn.Open();

        SqlCommand cmd = new SqlCommand("insert into patient2 values ('"+a+"','"+b+"','"+c+"','"+d+"','"+e+"','"+g+"','"+h+"')", conn);

        int x = cmd.ExecuteNonQuery();
        Response.Write("conncetion succssful");

%>
</asp:Content>
