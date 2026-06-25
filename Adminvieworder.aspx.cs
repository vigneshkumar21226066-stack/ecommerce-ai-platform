using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Adminvieworder : Page
{
    Class1 jj = new Class1();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadOrders();
            LoadStats();
        }
    }

    void LoadOrders()
    {
        using (var conn = jj.connect())
        using (var cmd = new SqlCommand(
            "SELECT * FROM purchasedetails2 ORDER BY id DESC", conn))
        {
            var dt = new DataTable();
            dt.Load(cmd.ExecuteReader());
            lblTotal.Text = dt.Rows.Count.ToString();
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }
    }

    void LoadStats()
    {
        try
        {
            using (var conn = jj.connect())
            using (var cmd = new SqlCommand(
                "SELECT COUNT(*) as total, " +
                "SUM(CASE WHEN Status='Confirm' THEN 1 ELSE 0 END) as confirmed, " +
                "SUM(CASE WHEN Status!='Confirm' THEN 1 ELSE 0 END) as pending " +
                "FROM purchasedetails2", conn))
            {
                using (var dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        lblAllOrders.Text = dr["total"].ToString();
                        lblConfirmed.Text = dr["confirmed"].ToString();
                        lblPending.Text = dr["pending"].ToString();
                    }
                }
            }
        }
        catch
        {
            lblAllOrders.Text = "0";
            lblConfirmed.Text = "0";
            lblPending.Text = "0";
        }
    }

    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "confirm")
        {
            int id = Convert.ToInt32(e.CommandArgument);
            using (var conn = jj.connect())
            using (var cmd = new SqlCommand(
                "UPDATE purchasedetails2 SET Status='Confirm' WHERE id=@id", conn))
            {
                cmd.Parameters.AddWithValue("@id", id);
                cmd.ExecuteNonQuery();
            }
            LoadOrders();
            LoadStats();
        }
    }
}