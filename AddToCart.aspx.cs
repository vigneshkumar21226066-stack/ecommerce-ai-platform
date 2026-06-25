using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.IO;
using System.Net.Mail;
using System.Data;

public partial class AddToCart : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            bin();
            view();
        }
    }

    public void bin()
    {
        Class1 getcon = new Class1();
        SqlConnection con1 = getcon.connect();
        SqlCommand cmd2 = new SqlCommand(
            "select * from design1 where id='" + Request.QueryString["id"].ToString() + "'", con1);
        SqlDataAdapter da = new SqlDataAdapter(cmd2);
        DataSet ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
        else
        {
            ClientScript.RegisterStartupScript(this.GetType(), "ele",
                "<script>alert('Not found');</script>");
        }
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        bin();
    }

    public void view()
    {
        if (Request.QueryString["id"] != null)
        {
            Class1 getcon = new Class1();
            SqlConnection con = getcon.connect();
            SqlCommand cmd = new SqlCommand(
                "select * from design1 where id='" + Request.QueryString["id"].ToString() + "'", con);
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                DropDownList1.Text = dr["Categoryname"].ToString();
                TextBox1.Text = dr["subcategory"].ToString();
                TextBox2.Text = dr["design"].ToString();
                TextBox11.Text = dr["Amount"].ToString();
            }
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        string paymentType = DropDownList2.SelectedItem.Text;

        // ✅ Debit Card - validate OTP first
        if (paymentType == "Debit Card")
        {
            // Check OTP was generated
            if (Session["kk"] == null)
            {
                Response.Write("<script>alert('Please click Get OTP first!')</script>");
                return;
            }

            // Check OTP entered
            if (string.IsNullOrEmpty(TextBox4.Text))
            {
                Response.Write("<script>alert('Please enter OTP!')</script>");
                return;
            }

            // ✅ Validate OTP - STOP if wrong
            if (TextBox4.Text.Trim() != Session["kk"].ToString().Trim())
            {
                Response.Write("<script>alert('Wrong OTP! Please enter correct OTP.')</script>");
                return; // ✅ Stop here - don't save anything
            }
        }

        // ✅ Save purchase details
        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        SqlCommand cmd = new SqlCommand(
            "insert into purchasedetails2 values('" + TextBox1.Text + "','" +
            TextBox2.Text + "','" + TextBox3.Text + "','" +
            TextBox11.Text + "','" + TextBox6.Text + "','" +
            paymentType + "','" + DateTime.Now.ToShortDateString() +
            "','Request','" + Session["username"].ToString() + "')", con);
        cmd.ExecuteNonQuery();

        // ✅ Clear OTP after successful purchase
        Session["kk"] = null;

        Response.Write("<script>alert('Purchase Successful!');</script>");
    }

    protected void TextBox11_TextChanged(object sender, EventArgs e)
    {
    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
    }

    protected void TextBox3_TextChanged(object sender, EventArgs e)
    {
        if (!string.IsNullOrEmpty(TextBox3.Text) && !string.IsNullOrEmpty(TextBox11.Text))
        {
            int a = Convert.ToInt32(TextBox3.Text);
            int b = Convert.ToInt32(TextBox11.Text);
            TextBox6.Text = (a * b).ToString();
        }
    }

    protected void DropDownList2_SelectedIndexChanged(object sender, EventArgs e)
    {
        string selected = DropDownList2.SelectedItem.Text;

        // Hide everything by default
        Image2.Visible = false;
        Button1.Enabled = true;
        TextBox5.Enabled = false;
        TextBox7.Enabled = false;
        TextBox4.Enabled = false;

        if (selected == "PhonePe" || selected == "Google Pay")
        {
            Image2.Visible = true;
        }
        else if (selected == "Cash On Delivery")
        {
            Image2.Visible = false;
            Button1.Enabled = true;
        }
        else if (selected == "Debit Card")
        {
            Image2.Visible = false;
            TextBox5.Enabled = true;
            TextBox7.Enabled = true;
            TextBox4.Enabled = true;
            Button1.Enabled = true;
        }
    }

    public static string CreateRandomPassword(int PasswordLength)
    {
        string _allowedChars = "0123456789";
        Random randNum = new Random();
        char[] chars = new char[PasswordLength];
        for (int i = 0; i < PasswordLength; i++)
        {
            chars[i] = _allowedChars[(int)(_allowedChars.Length * randNum.NextDouble())];
        }
        return new string(chars);
    }

    protected void Button3_Click(object sender, EventArgs e)
    {
        Session["kk"] = CreateRandomPassword(5);

        MailMessage mailMessage = new MailMessage(
            new MailAddress("noreplymailing22@gmail.com"),
            new MailAddress(Session["emailid"].ToString()));
        mailMessage.Subject = "OTP for purchasing " + TextBox2.Text;
        mailMessage.IsBodyHtml = true;
        mailMessage.Body = "<h3>Your OTP is: <b>" + Session["kk"].ToString() + "</b></h3>";

        System.Net.NetworkCredential networkCredentials =
            new System.Net.NetworkCredential("noreplymailing22@gmail.com", "ipudbyifzmcsjyhk");

        SmtpClient smtpClient = new SmtpClient();
        smtpClient.EnableSsl = true;
        smtpClient.UseDefaultCredentials = false;
        smtpClient.Credentials = networkCredentials;
        smtpClient.Host = "smtp.gmail.com";
        smtpClient.Port = 587;
        smtpClient.Send(mailMessage);

        Response.Write("<script>alert('OTP sent! Check your email.')</script>");
    }
}