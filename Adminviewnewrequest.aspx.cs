using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;

public partial class Adminviewnewrequest : System.Web.UI.Page
{
    Class1 jj = new Class1();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadData();
            LoadStats();
        }
    }

    void LoadData()
    {
        using (SqlConnection conn = jj.connect())
        using (SqlDataAdapter da = new SqlDataAdapter(
            "SELECT * FROM customrequests ORDER BY id DESC", conn))
        {
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }
    }

    void LoadStats()
    {
        try
        {
            using (SqlConnection conn = jj.connect())
            using (SqlCommand cmd = new SqlCommand(
                "SELECT COUNT(*) as total, " +
                "SUM(CASE WHEN status='Request'  THEN 1 ELSE 0 END) as pending, " +
                "SUM(CASE WHEN status='Accepted' THEN 1 ELSE 0 END) as accepted, " +
                "SUM(CASE WHEN status='Rejected' THEN 1 ELSE 0 END) as rejected " +
                "FROM customrequests", conn))
            {
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    lblTotal.Text = dr["total"].ToString();
                    lblAll.Text = dr["total"].ToString();
                    lblPending.Text = dr["pending"].ToString();
                    lblAccepted.Text = dr["accepted"].ToString();
                    lblRejected.Text = dr["rejected"].ToString();
                }
            }
        }
        catch
        {
            lblTotal.Text = "0";
            lblAll.Text = "0";
            lblPending.Text = "0";
            lblAccepted.Text = "0";
            lblRejected.Text = "0";
        }
    }

    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        GridViewRow row = ((Button)e.CommandSource).NamingContainer as GridViewRow;
        int id = Convert.ToInt32(e.CommandArgument);

        string email = "";
        string username = "";
        string design = "";

        using (SqlConnection conn = jj.connect())
        {
            SqlCommand get = new SqlCommand(
                "SELECT useremail,username,drawingdesign FROM customrequests WHERE id=@id", conn);
            get.Parameters.AddWithValue("@id", id);
            SqlDataReader dr = get.ExecuteReader();
            if (dr.Read())
            {
                email = dr["useremail"].ToString();
                username = dr["username"].ToString();
                design = dr["drawingdesign"].ToString();
            }
            dr.Close();

            // CONFIRM
            if (e.CommandName == "confirm")
            {
                TextBox txtPrice = (TextBox)row.FindControl("txtPrice");
                decimal price;

                if (!decimal.TryParse(txtPrice.Text, out price) || price <= 0)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(),
                        "alert", "alert('Please enter a valid price before confirming!');", true);
                    return;
                }

                SqlCommand up = new SqlCommand(
                    "UPDATE customrequests SET status='Accepted', price=@p WHERE id=@id", conn);
                up.Parameters.AddWithValue("@p", price);
                up.Parameters.AddWithValue("@id", id);
                up.ExecuteNonQuery();
                conn.Close();

                SendMail(email, username, price.ToString(), design, id);
            }

            // REJECT
            if (e.CommandName == "reject")
            {
                SqlCommand up = new SqlCommand(
                    "UPDATE customrequests SET status='Rejected' WHERE id=@id", conn);
                up.Parameters.AddWithValue("@id", id);
                up.ExecuteNonQuery();
                conn.Close();

                SendRejectMail(email, username);
            }
        }

        LoadData();
        LoadStats();
    }

    void SendMail(string toMail, string user, string price, string design, int reqId)
    {
        try
        {
            string payLink = "http://localhost:57442/dtamil/UserPayment.aspx?id=" + reqId;

            MailMessage mail = new MailMessage();
            mail.From = new MailAddress("noreplymailing22@gmail.com");
            mail.To.Add(toMail);
            mail.Subject = "Your Custom Tile Design is Confirmed!";
            mail.IsBodyHtml = true;
            mail.Body =
                "<div style='font-family:Arial;padding:20px;'>" +
                "<h2 style='color:#2563eb;'>Your Tile Design is Confirmed!</h2>" +
                "<p>Hello <b>" + user + "</b>,</p>" +
                "<p>Great news! Your custom tile design has been confirmed.</p>" +
                "<table style='border-collapse:collapse;margin:16px 0;'>" +
                "<tr><td style='padding:8px 16px 8px 0;color:#64748b;'>Price:</td>" +
                "<td style='padding:8px 0;font-weight:700;color:#059669;'>&#8377;" + price + "</td></tr>" +
                "</table>" +
                "<a href='" + payLink + "' style='background:linear-gradient(90deg,#2563eb,#6366f1);" +
                "color:#fff;padding:12px 28px;border-radius:8px;text-decoration:none;" +
                "font-weight:700;display:inline-block;margin:16px 0;'>Pay Now</a>" +
                "<p style='color:#64748b;font-size:0.9rem;'>Thank you for choosing DTamilnadu Traders!</p>" +
                "</div>";

            string path = Server.MapPath("~/request/" + design);
            mail.Attachments.Add(new Attachment(path));

            SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
            smtp.Credentials = new NetworkCredential(
                "noreplymailing22@gmail.com", "ipudbyifzmcsjyhk");
            smtp.EnableSsl = true;
            smtp.Send(mail);

            ScriptManager.RegisterStartupScript(this, GetType(), "mailok",
                "alert('Design confirmed and email sent!');", true);
        }
        catch { }
    }

    void SendRejectMail(string toMail, string user)
    {
        try
        {
            MailMessage mail = new MailMessage();
            mail.From = new MailAddress("noreplymailing22@gmail.com");
            mail.To.Add(toMail);
            mail.Subject = "Custom Tile Request Update";
            mail.IsBodyHtml = true;
            mail.Body =
                "<div style='font-family:Arial;padding:20px;'>" +
                "<h2 style='color:#dc2626;'>Design Request Update</h2>" +
                "<p>Hello <b>" + user + "</b>,</p>" +
                "<p>We're sorry, your requested custom tile design is currently " +
                "not available in our catalog. Please try a different design.</p>" +
                "<p style='color:#64748b;font-size:0.9rem;'>Thank you for choosing DTamilnadu Traders!</p>" +
                "</div>";

            SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
            smtp.Credentials = new NetworkCredential(
                "noreplymailing22@gmail.com", "ipudbyifzmcsjyhk");
            smtp.EnableSsl = true;
            smtp.Send(mail);

            ScriptManager.RegisterStartupScript(this, GetType(), "rejectok",
                "alert('Design rejected and email sent!');", true);
        }
        catch { }
    }
}