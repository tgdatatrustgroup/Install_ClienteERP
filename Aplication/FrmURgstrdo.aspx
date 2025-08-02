<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Aplication/FrmPrincipal.Master" CodeBehind="FrmURgstrdo.aspx.vb" Inherits="ClienteERP.FrmURgstrdo" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <telerik:RadAjaxManagerProxy ID="RAMproxy1" runat="server">
        <AjaxSettings>
            <telerik:AjaxSetting AjaxControlID="pnl_Bienvenida">
                <UpdatedControls>
                    <telerik:AjaxUpdatedControl ControlID="pnl_Bienvenida" />
                </UpdatedControls>
            </telerik:AjaxSetting>
        </AjaxSettings>
    </telerik:RadAjaxManagerProxy>
    <asp:Panel ID="pnl_Bienvenida" runat="server" CssClass="pnlVistaCentrado" Width="220px" Height="100px">
        <table>
            <tr class="centrar">
                <td>
                    <asp:Label ID="lbl_Bienvenido" runat="server" CssClass="titulos" Width="200px" />
                </td>
            </tr>
            <tr class="centrar">
                <td>
                    <asp:Label ID="lbl_Persona" runat="server" />
                </td>
            </tr>
            <tr class="centrar">
                <td>
                    <br />
                </td>
            </tr>
            <tr class="centrar">
                <td>
                    <asp:Button ID="Btn_AceptarBienvenida" runat="server" Text="Continuar" CssClass="LetraAzulPeq" />
                </td>
            </tr>
        </table>
    </asp:Panel>
</asp:Content>
