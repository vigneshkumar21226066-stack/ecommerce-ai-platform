using System;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Adminhome : Page
{
    Class1 jj = new Class1();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
            LoadStats();
    }

    void LoadStats()
    {
        try
        {
            using (var conn = jj.connect())
            {
                // Total Users
                using (var cmd = new SqlCommand("SELECT COUNT(*) FROM userreg", conn))
                    lblUsers.Text = cmd.ExecuteScalar().ToString();

                // Total Orders
                using (var cmd = new SqlCommand("SELECT COUNT(*) FROM purchasedetails2", conn))
                    lblOrders.Text = cmd.ExecuteScalar().ToString();

                // Design Requests
                using (var cmd = new SqlCommand("SELECT COUNT(*) FROM customrequests", conn))
                    lblRequests.Text = cmd.ExecuteScalar().ToString();

                // Products
                using (var cmd = new SqlCommand("SELECT COUNT(*) FROM design1", conn))
                    lblProducts.Text = cmd.ExecuteScalar().ToString();
            }
        }
        catch
        {
            lblUsers.Text = "0";
            lblOrders.Text = "0";
            lblRequests.Text = "0";
            lblProducts.Text = "0";
        }
    }
}