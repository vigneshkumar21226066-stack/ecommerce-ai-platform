using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class viewreqstatus : System.Web.UI.Page
{
    Class1 jj = new Class1();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
            LoadData();
    }

    void LoadData()
    {
        using (SqlConnection conn = jj.connect())
        {
            using (SqlDataAdapter da = new SqlDataAdapter(
                "SELECT * FROM customrequests WHERE username=@u ORDER BY id DESC", conn))
            {
                da.SelectCommand.Parameters.AddWithValue("@u", Session["username"].ToString());
                DataTable dt = new DataTable();
                da.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();

                // Summary counts
                lblTotal.Text = dt.Rows.Count.ToString();
                lblAccepted.Text = dt.Select("status='Accepted'").Length.ToString();
                lblPending.Text = dt.Select("status<>'Accepted' AND status<>'Paid' AND status<>'Rejected'").Length.ToString();
            }
        }
    }

    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "pay")
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Response.Redirect("UserPayment.aspx?id=" + id);
        }
    }
}