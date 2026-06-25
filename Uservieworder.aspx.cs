using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Uservieworder : Page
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
        try
        {
            using (var conn = jj.connect())
            using (var cmd = new SqlCommand(
                "SELECT * FROM purchasedetails2 WHERE username=@u ORDER BY id DESC", conn))
            {
                cmd.Parameters.AddWithValue("@u", Session["username"].ToString());
                var dt = new DataTable();
                dt.Load(cmd.ExecuteReader());
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }
        catch { }
    }

    void LoadStats()
    {
        try
        {
            using (var conn = jj.connect())
            using (var cmd = new SqlCommand(
                "SELECT COUNT(*) as total, " +
                "SUM(CASE WHEN status='Paid'    THEN 1 ELSE 0 END) as paid, " +
                "SUM(CASE WHEN status='Request' THEN 1 ELSE 0 END) as pending, " +
                "ISNULL(SUM(CASE WHEN ISNUMERIC(Totalcost)=1 " +
                "THEN CAST(Totalcost AS DECIMAL(18,2)) ELSE 0 END),0) as spent " +
                "FROM purchasedetails2 WHERE username=@u", conn))
            {
                cmd.Parameters.AddWithValue("@u", Session["username"].ToString());
                using (var dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        lblTotal.Text = dr["total"].ToString();
                        lblPaid.Text = dr["paid"].ToString();
                        lblPending.Text = dr["pending"].ToString();
                        lblSpent.Text = Convert.ToDecimal(dr["spent"]).ToString("N0");
                    }
                }
            }
        }
        catch
        {
            lblTotal.Text = "0";
            lblPaid.Text = "0";
            lblPending.Text = "0";
            lblSpent.Text = "0";
        }
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        LoadOrders();
    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e) { }
}