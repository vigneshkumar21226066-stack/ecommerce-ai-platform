using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Drawing;
using System.Drawing.Imaging;
using System.Data.SqlClient;
using System.IO;

public partial class Newrequest : System.Web.UI.Page
{
    Class1 jj = new Class1();
    SqlConnection conn;

    protected void ButtonLoad_Click(object sender, EventArgs e)
    {
        if (FileUpload1.HasFile)
        {
            string fname = FileUpload1.FileName;
            string path = Server.MapPath("~/tiles/" + fname);
            FileUpload1.SaveAs(path);
            string url = ResolveUrl("~/tiles/" + fname);
            ScriptManager.RegisterStartupScript(this, GetType(),
                "loadImg", "loadBackground('" + url + "');", true);
        }
    }

    protected void ButtonSave_Click(object sender, EventArgs e)
    {
        // Save drawing image
        string base64 = HiddenField1.Value;
        if (base64.Contains(","))
            base64 = base64.Split(',')[1];

        byte[] bytes = Convert.FromBase64String(base64);
        string filename = "final_" + DateTime.Now.Ticks + ".png";
        string path = Server.MapPath("~/request/" + filename);
        File.WriteAllBytes(path, bytes);

        // Get AI generated image filename from hidden field
        string aiFilename = HiddenField2.Value;

        // Save to database with AI image
        using (SqlConnection conn = jj.connect())
        {
            using (SqlCommand cmd = new SqlCommand(
                "INSERT INTO customrequests(username, useremail, drawingdesign, requestdate, status, price, aigeneratedimage) " +
                "VALUES(@u, @e, @img, @date, 'Request', '0', @ai)", conn))
            {
                cmd.Parameters.AddWithValue("@u", Session["Username"].ToString());
                cmd.Parameters.AddWithValue("@e", Session["emailid"].ToString());
                cmd.Parameters.AddWithValue("@img", filename);
                cmd.Parameters.AddWithValue("@date", DateTime.Now.ToString("yyyy-MM-dd"));
                cmd.Parameters.AddWithValue("@ai", string.IsNullOrEmpty(aiFilename) ? (object)DBNull.Value : aiFilename);
                cmd.ExecuteNonQuery();
            }
        }

        Response.Write("<script>alert('Design Saved Successfully')</script>");
    }
}