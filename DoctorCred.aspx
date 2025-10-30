
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Page Title="" Language="C#" MasterPageFile="~/mainClinic.Master" AutoEventWireup="true" CodeBehind="DoctorCred.aspx.cs" Inherits="clinic1.DoctorCred" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <%
        string x, y;
        x = Request.Params["t1"];
        y = Request.Params["t2"];

        string path = "Data Source=DESKTOP-CC33II1\\SQLEXPRESS;Initial Catalog=clinic2;Trusted_Connection=True;";

        SqlConnection con = new SqlConnection(path);

        con.Open();

        SqlCommand cmd = new SqlCommand("select * from doctor where dname='" + x + "' and dpass='" + y + "'",con);

        ////string query = "select * from doctor where dname = @dnamea and dpass = @dpass";

        //SqlCommand cmd = new SqlCommand("SELECT * FROM doctor WHERE dname=@dname AND dpass=@dpass", con);

        //// Use parameters instead of string concatenation
        //cmd.Parameters.AddWithValue("@dname", x);
        //cmd.Parameters.AddWithValue("@dpass", y);

        SqlDataReader br = cmd.ExecuteReader();
        if (br.Read())
        {
            Session["sp"] = x;
            Response.Redirect("DoctorDashBoard.aspx");

        }
        else
        {
            Response.Write("doctor_login.aspx");
        }
        br.Close();
        con.Close();
        %>

</asp:Content>
