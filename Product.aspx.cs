using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Product : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
            LoadProducts();
    }

    void LoadProducts()
    {
        Class1 getcon = new Class1();
        using (SqlConnection con = getcon.connect())
        using (SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM design1", con))
        {
            DataTable dt = new DataTable();
            da.Fill(dt);
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }
    }
}