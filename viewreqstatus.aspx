<%@ Page Title="" Language="C#" MasterPageFile="~/user.master" AutoEventWireup="true" CodeFile="viewreqstatus.aspx.cs" Inherits="viewreqstatus" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&display=swap" rel="stylesheet" />
<style>
    * { font-family: 'DM Sans', sans-serif; }

    .page-wrapper {
        min-height: 100vh;
        background: linear-gradient(135deg, #f0f4ff 0%, #faf5ff 100%);
        padding: 40px 16px;
    }

    .page-header { text-align: center; margin-bottom: 32px; }
    .page-header h2 { font-size: 1.9rem; font-weight: 700; color: #1e1b4b; margin-bottom: 6px; }
    .page-header p  { color: #6b7280; font-size: 0.95rem; }

    .card-shell {
        background: #ffffff;
        border-radius: 20px;
        box-shadow: 0 4px 40px rgba(99,102,241,0.10);
        overflow: hidden;
        border: 1px solid #e8eaf6;
    }

    /* Summary Bar */
    .summary-bar { display: flex; border-bottom: 1.5px solid #e8eaf6; }
    .summary-item { flex: 1; text-align: center; padding: 20px 10px; border-right: 1.5px solid #e8eaf6; }
    .summary-item:last-child { border-right: none; }
    .summary-item .val { font-size: 1.6rem; font-weight: 700; color: #4f46e5; }
    .summary-item .val.green { color: #059669; }
    .summary-item .val.red   { color: #dc2626; }
    .summary-item .lbl {
        font-size: 0.72rem; color: #9ca3af;
        font-weight: 600; text-transform: uppercase; letter-spacing: 0.07em;
        margin-top: 2px;
    }

    /* Request Cards */
    .req-list { padding: 16px; display: flex; flex-direction: column; gap: 12px; }

    .req-card {
        display: flex;
        align-items: center;
        gap: 16px;
        background: #fafafe;
        border: 1.5px solid #e8eaf6;
        border-radius: 14px;
        padding: 14px 18px;
        transition: box-shadow 0.2s, border-color 0.2s;
    }
    .req-card:hover { box-shadow: 0 4px 20px rgba(99,102,241,0.12); border-color: #c7d2fe; }

    .req-thumb {
        width: 72px; height: 72px;
        border-radius: 10px;
        object-fit: cover;
        border: 2px solid #e0e7ff;
        flex-shrink: 0;
        background: #f1f5f9;
    }

    .no-img {
        width: 72px; height: 72px;
        border-radius: 10px;
        border: 2px dashed #c7d2fe;
        background: #eef2ff;
        display: flex; align-items: center; justify-content: center;
        font-size: 1.6rem; flex-shrink: 0;
    }

    .req-info { flex: 1; min-width: 0; }
    .req-id   { font-size: 0.72rem; font-weight: 600; color: #a5b4fc; text-transform: uppercase; letter-spacing: 0.08em; margin-bottom: 3px; }
    .req-date { font-size: 0.83rem; color: #6b7280; margin-bottom: 7px; }

    .badge-status {
        display: inline-flex; align-items: center; gap: 5px;
        padding: 4px 12px; border-radius: 20px;
        font-size: 0.78rem; font-weight: 600;
    }
    .badge-accepted { background: #d1fae5; color: #065f46; }
    .badge-paid     { background: #dbeafe; color: #1e40af; }
    .badge-rejected { background: #fce7f3; color: #9d174d; }
    .badge-pending  { background: #fef3c7; color: #92400e; }

    .req-right { display: flex; flex-direction: column; align-items: flex-end; gap: 10px; flex-shrink: 0; }

    .price-tag { font-size: 1.1rem; font-weight: 700; color: #1e1b4b; }
    .price-na  { font-size: 0.9rem; color: #d1d5db; }

    .btn-pay {
        background: linear-gradient(135deg, #6366f1, #8b5cf6);
        color: #fff; border: none; border-radius: 10px;
        padding: 8px 20px; font-size: 0.85rem; font-weight: 600;
        cursor: pointer; transition: opacity 0.2s, transform 0.15s;
        white-space: nowrap;
    }
    .btn-pay:hover { opacity: 0.88; transform: translateY(-1px); }

    .empty-state { text-align: center; padding: 60px 20px; color: #9ca3af; }
    .empty-state .icon { font-size: 3rem; margin-bottom: 12px; }
    .empty-state p { font-size: 1rem; }

    @media (max-width: 576px) {
        .req-card { flex-wrap: wrap; }
        .req-right { flex-direction: row; align-items: center; width: 100%; justify-content: space-between; }
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="page-wrapper">

    <div class="page-header">
        <h2>&#127981; My Custom Requests</h2>
        <p>Track the status and payment of your tile design requests</p>
    </div>

    <div class="container" style="max-width:800px;">
        <div class="card-shell">

            <!-- Summary Bar -->
            <div class="summary-bar">
                <div class="summary-item">
                    <div class="val">
                        <asp:Label ID="lblTotal" runat="server" Text="0" />
                    </div>
                    <div class="lbl">Total</div>
                </div>
                <div class="summary-item">
                    <div class="val green">
                        <asp:Label ID="lblAccepted" runat="server" Text="0" />
                    </div>
                    <div class="lbl">Accepted</div>
                </div>
                <div class="summary-item">
                    <div class="val red">
                        <asp:Label ID="lblPending" runat="server" Text="0" />
                    </div>
                    <div class="lbl">Pending</div>
                </div>
            </div>

            <!-- Cards -->
            <div class="req-list">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    OnRowCommand="GridView1_RowCommand"
                    ShowHeader="False"
                    GridLines="None"
                    CssClass="w-100">
                    <Columns>
                        <asp:TemplateField>
                            <ItemTemplate>
                                <div class="req-card">

                                    <!-- Thumbnail -->
                                    <%# string.IsNullOrEmpty(Eval("drawingdesign").ToString())
                                        ? "<div class='no-img'>🖼️</div>"
                                        : "<img src='" + ResolveUrl("~/request/") + Eval("drawingdesign") + "' class='req-thumb' onerror=\"this.style.display='none'\" />" %>

                                    <!-- Info -->
                                    <div class="req-info">
                                        <div class="req-id">Request #<%# Eval("id") %></div>
                                        <div class="req-date">&#128197; <%# Convert.ToDateTime(Eval("requestdate")).ToString("dd MMM yyyy") %></div>
                                        <span class='<%# Eval("status").ToString() == "Accepted" ? "badge-status badge-accepted"
                                                       : Eval("status").ToString() == "Paid"     ? "badge-status badge-paid"
                                                       : Eval("status").ToString() == "Rejected" ? "badge-status badge-rejected"
                                                       : "badge-status badge-pending" %>'>
                                            <%# Eval("status").ToString() == "Accepted" ? "✓ Accepted"
                                              : Eval("status").ToString() == "Paid"     ? "💳 Paid"
                                              : Eval("status").ToString() == "Rejected" ? "✗ Rejected"
                                              : "⏳ " + Eval("status") %>
                                        </span>
                                    </div>

                                    <!-- Price + Pay -->
                                    <div class="req-right">
                                        <%# Convert.ToDecimal(Eval("price") ?? 0) > 0
                                            ? "<div class='price-tag'>₹ " + Eval("price") + "</div>"
                                            : "<div class='price-na'>—</div>" %>

                                        <asp:Button ID="btnPay" runat="server"
                                            Text="💳 Pay Now"
                                            CssClass="btn-pay"
                                            CommandName="pay"
                                            CommandArgument='<%# Eval("id") %>'
                                            Visible='<%# Eval("status").ToString()=="Accepted" && Convert.ToDecimal(Eval("price") ?? 0) > 0 %>' />
                                    </div>

                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div class="empty-state">
                            <div class="icon">&#128218;</div>
                            <p>No requests found yet.<br/>Submit a custom tile design to get started!</p>
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>

        </div>
    </div>
</div>
</asp:Content>