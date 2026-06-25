using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
public partial class Cart : System.Web.UI.Page
{
    Class1 db = new Class1();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadCart();
        //Session["Username"] = "saravana";
    }

    void LoadCart()
    {
        DataTable cart = Session["cart"] as DataTable;
        if (cart == null || cart.Rows.Count == 0)
        {
            rptCart.Visible = false;
            lblCount.Text = "0";
            lblTotal.Text = "0.00";
            return;
        }

        rptCart.DataSource = cart;
        rptCart.DataBind();

        int itemCount = cart.AsEnumerable().Sum(r => r.Field<int>("Quantity"));
        decimal total = cart.AsEnumerable().Sum(r => r.Field<decimal>("SubTotal"));

        lblCount.Text = itemCount.ToString();
        lblTotal.Text = total.ToString("0.00");
    }

    protected void btnPlus_Click(object sender, EventArgs e)
    {
        var btn = (System.Web.UI.WebControls.Button)sender;
        int pid = Convert.ToInt32(btn.CommandArgument);
        UpdateQuantity(pid, +1);
    }

    protected void btnMinus_Click(object sender, EventArgs e)
    {
        var btn = (System.Web.UI.WebControls.Button)sender;
        int pid = Convert.ToInt32(btn.CommandArgument);
        UpdateQuantity(pid, -1);
    }

    protected void btnRemove_Click(object sender, EventArgs e)
    {
        var btn = (System.Web.UI.WebControls.Button)sender;
        int pid = Convert.ToInt32(btn.CommandArgument);
        DataTable cart = Session["cart"] as DataTable;
        if (cart == null) return;
        DataRow row = cart.AsEnumerable().FirstOrDefault(r => r.Field<int>("id") == pid);
        if (row != null) cart.Rows.Remove(row);
        Session["cart"] = cart;
        LoadCart();
    }

    void UpdateQuantity(int productId, int delta)
    {
        DataTable cart = Session["cart"] as DataTable;
        if (cart == null) return;
        DataRow row = cart.AsEnumerable().FirstOrDefault(r => r.Field<int>("id") == productId);
        if (row == null) return;
        int qty = row.Field<int>("Quantity") + delta;
        if (qty <= 0) { cart.Rows.Remove(row); }
        else
        {
            row["Quantity"] = qty;
            decimal price = Convert.ToDecimal(row["Amount"]);
            row["SubTotal"] = price * qty;
        }
        Session["cart"] = cart;
        LoadCart();
    }

    protected void btnCheckout_Click(object sender, EventArgs e)
    {
        DataTable cart = Session["cart"] as DataTable;
        if (cart == null || cart.Rows.Count == 0) return;

        decimal totalAmount = cart.AsEnumerable().Sum(r => r.Field<decimal>("SubTotal"));
        int orderId;

        using (SqlConnection con = db.connect())
        {
           

            // INSERT ORDER
            using (SqlCommand cmd = new SqlCommand(
                "INSERT INTO Ordersit (OrderDate, TotalAmount, Username, Status) " +
                "VALUES (@d,@t,@u,@s); SELECT SCOPE_IDENTITY();", con))
            {
                cmd.Parameters.AddWithValue("@d", DateTime.Now);
                cmd.Parameters.AddWithValue("@t", totalAmount);
                cmd.Parameters.AddWithValue("@u",
                    Session["Username"] != null ? Session["Username"].ToString() : "Guest");
                cmd.Parameters.AddWithValue("@s", "Pending");

                orderId = Convert.ToInt32(cmd.ExecuteScalar());
            }

            // INSERT ORDER ITEMS
            foreach (DataRow r in cart.Rows)
            {
                using (SqlCommand cmd2 = new SqlCommand(
    "INSERT INTO OrderItems " +
    "(OrderID, ProductID, ProductName, Price, Quantity, SubTotal, Status) " +
    "VALUES (@oid,@pid,@pname,@price,@qty,@sub,@status)", con))
                {
                    cmd2.Parameters.AddWithValue("@oid", orderId);        // FK
                    cmd2.Parameters.AddWithValue("@pid", r["id"]);       // ProductID
                    cmd2.Parameters.AddWithValue("@pname", r["ProductName"]);   // ⚠ cart column
                    cmd2.Parameters.AddWithValue("@price", r["Price"]); // ⚠ cart column
                    cmd2.Parameters.AddWithValue("@qty", r["Quantity"]);
                    cmd2.Parameters.AddWithValue("@sub", r["SubTotal"]);
                    cmd2.Parameters.AddWithValue("@status", "Pending");

                    cmd2.ExecuteNonQuery();
                }
            }
        }

        Session["cart"] = null;
        LoadCart();
        Response.Write("<script>alert('Order placed successfully');window.location='Products.aspx';</script>");
    }
}