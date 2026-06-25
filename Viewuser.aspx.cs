using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Viewuser : Page
{
    Class1 jj = new Class1();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
            LoadUsers();
    }

    void LoadUsers()
    {
        try
        {
            using (var conn = jj.connect())
            using (var cmd = new SqlCommand(
                "SELECT * FROM userreg ORDER BY id DESC", conn))
            {
                var dt = new DataTable();
                dt.Load(cmd.ExecuteReader());

                lblTotal.Text = dt.Rows.Count.ToString();

                if (dt.Rows.Count == 0)
                {
                    PanelEmpty.Visible = true;
                    Repeater1.Visible = false;
                }
                else
                {
                    PanelEmpty.Visible = false;
                    Repeater1.Visible = true;
                    Repeater1.DataSource = dt;
                    Repeater1.DataBind();
                }
            }
        }
        catch
        {
            PanelEmpty.Visible = true;
            Repeater1.Visible = false;
        }
    }
}