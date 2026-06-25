using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System;
using System.Data.SqlClient;
using QRCoder;
using System.Drawing;
using System.IO;
public partial class UserPayment : System.Web.UI.Page
{
    Class1 jj = new Class1();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadAmount();
        }
    }

    void LoadAmount()
    {
        if (Request.QueryString["id"] == null)
            return;

        int id = Convert.ToInt32(Request.QueryString["id"]);

        using (SqlConnection conn = jj.connect())
        using (SqlCommand cmd = new SqlCommand(
            "SELECT price FROM customrequests WHERE id=@id", conn))
        {
            cmd.Parameters.AddWithValue("@id", id);

          
            object amt = cmd.ExecuteScalar();

            if (amt != null)
            {
                string amount = amt.ToString();
                LabelAmount.Text = "Amount: ₹ " + amount;

                // 🔥 UPI PAYMENT STRING (EDIT YOUR UPI ID)
                string upiId = "dtamilnadu@okaxis"; // ⚠️ CHANGE THIS
                string name = "Dtamilnadu Traders";

                string upiUrl =
                    "upi://pay?pa=" + upiId +
                    "&pn=" + name +
                    "&am=" + amount +
                    "&cu=INR";

                // 🔥 GENERATE QR
                QRCodeGenerator qrGenerator = new QRCodeGenerator();
                QRCodeData qrCodeData = qrGenerator.CreateQrCode(upiUrl, QRCodeGenerator.ECCLevel.Q);
                QRCode qrCode = new QRCode(qrCodeData);

                using (Bitmap qrImage = qrCode.GetGraphic(20))
                {
                    using (MemoryStream ms = new MemoryStream())
                    {
                        qrImage.Save(ms, System.Drawing.Imaging.ImageFormat.Png);
                        byte[] byteImage = ms.ToArray();
                        string base64 = Convert.ToBase64String(byteImage);
                        ImageQR.ImageUrl = "data:image/png;base64," + base64;
                    }
                }
            }
        }
    }

    protected void ButtonPaid_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["id"] == null)
            return;

        int id = Convert.ToInt32(Request.QueryString["id"]);

        using (SqlConnection conn = jj.connect())
        using (SqlCommand cmd = new SqlCommand(
            "UPDATE customrequests SET status='Paid' WHERE id=@id", conn))
        {
            cmd.Parameters.AddWithValue("@id", id);
          
            cmd.ExecuteNonQuery();
        }

        Response.Write("<script>alert('Payment Successful');window.location='viewreqstatus.aspx';</script>");
    }
}