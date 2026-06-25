using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
public partial class Userlogin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        SqlCommand cmd = new SqlCommand("select * from userreg where Username='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'", con);
        SqlDataReader dr = cmd.ExecuteReader();
        if (dr.Read())
        {
            Session["Username"] = TextBox1.Text;
            Session["emailid"] = dr["Emailid"].ToString();

            Session["address"] = dr["address"].ToString();
            Response.Redirect("Userhome.aspx");
            //Response.Write("<script>alert('Valid user')</script>");
        }
        else
        {
            Response.Write("<script>alert('InValid user')</script>");
        }
    }
}