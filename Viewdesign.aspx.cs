using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Viewdesign : Page
{
    Class1 jj = new Class1();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["id1"] != null)
        {
            try
            {
                using (var conn = jj.connect())
                using (var cmd = new SqlCommand(
                    "DELETE FROM design1 WHERE id=@id", conn))
                {
                    cmd.Parameters.AddWithValue("@id",
                        Convert.ToInt32(Request.QueryString["id1"]));
                    cmd.ExecuteNonQuery();
                }
            }
            catch { }
            Response.Redirect("Viewdesign.aspx");
            return;
        }

        if (!IsPostBack)
            LoadProducts();
    }

    protected void btnUpdatePrice_Click(object sender, EventArgs e)
    {
        string id = hfUpdateId.Value.Trim();
        string price = hfNewPrice.Value.Trim();

        if (string.IsNullOrEmpty(id) || string.IsNullOrEmpty(price))
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "err",
                "alert('Missing data. Please try again.');", true);
            LoadProducts();
            return;
        }

        try
        {
            using (var conn = jj.connect())
            using (var cmd = new SqlCommand(
                "UPDATE design1 SET Amount=@price WHERE id=@id", conn))
            {
                cmd.Parameters.AddWithValue("@price", Convert.ToDecimal(price));
                cmd.Parameters.AddWithValue("@id", Convert.ToInt32(id));
                int rows = cmd.ExecuteNonQuery();
                if (rows > 0)
                    ScriptManager.RegisterStartupScript(this, GetType(), "ok",
                        "alert('Price updated successfully!');", true);
                else
                    ScriptManager.RegisterStartupScript(this, GetType(), "nf",
                        "alert('Product not found!');", true);
            }
        }
        catch (Exception ex)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "ex",
                "alert('Error: " + ex.Message.Replace("'", "") + "');", true);
        }

        LoadProducts();
    }

    void LoadProducts()
    {
        try
        {
            using (var conn = jj.connect())
            using (var cmd = new SqlCommand(
                "SELECT * FROM design1 ORDER BY id DESC", conn))
            {
                var dt = new DataTable();
                dt.Load(cmd.ExecuteReader());
                lblTotal.Text = dt.Rows.Count.ToString();
                Repeater1.DataSource = dt;
                Repeater1.DataBind();
            }
        }
        catch { }
    }

    protected void GridView1_PageIndexChanging(object sender,
        GridViewPageEventArgs e) { }
}