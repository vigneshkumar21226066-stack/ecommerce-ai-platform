using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
public partial class Adddesign : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {

    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        DropDownList1.SelectedIndex = 0;
        DropDownList2.SelectedIndex = 0;
        TextBox1.Text = "";
        TextBox3.Text = "";
    }
    protected void Button1_Click1(object sender, EventArgs e)
    {
        String aa = System.IO.Path.GetFileName(FileUpload1.PostedFile.FileName);
        String aa1 = Server.MapPath("images") + "\\" + aa;
        FileUpload1.SaveAs(aa1);
        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        SqlCommand cmd = new SqlCommand("Insert into design1  values('" + DropDownList1.Text + "','" + DropDownList2.Text + "','" + TextBox1.Text + "','" + aa + "','" + TextBox3.Text + "')", con);
        cmd.ExecuteNonQuery();
        Response.Write("<script>alert('Executed')</script>");
    }

}