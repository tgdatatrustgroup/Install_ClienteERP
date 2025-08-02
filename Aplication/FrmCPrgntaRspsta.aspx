<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Aplication/FrmPrincipal.Master" CodeBehind="FrmCPrgntaRspsta.aspx.vb" Inherits="ClienteERP.FrmCPrgntaRspsta" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <telerik:RadAjaxManagerProxy ID="RAMproxy1" runat="server">
        <AjaxSettings>
            <telerik:AjaxSetting AjaxControlID="pnl_Vistas">
                <UpdatedControls>
                    <telerik:AjaxUpdatedControl ControlID="pnl_Vistas" />
                </UpdatedControls>
            </telerik:AjaxSetting>
        </AjaxSettings>
    </telerik:RadAjaxManagerProxy>
    <telerik:RadAjaxLoadingPanel ID="RadAjaxLoadingPanel1" runat="server" />

    <asp:Panel ID="pnl_Vistas" runat="server" CssClass="pnlVistas" Width="420px">
        <asp:Label ID="lbl_DatosBasicos" runat="server" Text="Cambiar Pregunta y Respuesta de Seguridad" CssClass="subtitulos" />
        <table id="Table1" runat="server" style="width: 100%;">
            <tr>
                <td>
                    <asp:Label ID="lbl_PswAnterior" Text="Contraseña Actual" runat="server" />
                </td>
                <td>
                    <asp:TextBox ID="txb_CurrentPw" runat="server" TextMode="Password" MaxLength="15" Width="150px" />
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfv_PswAnterior" runat="server" Text="*" ControlToValidate="txb_CurrentPw"
                        SetFocusOnError="True" Display="Dynamic" CssClass="letraError" ErrorMessage="Debe Registrar la Contraseña Actual."
                        ToolTip="Debe registrar la Contraseña Actual." ValidationGroup="ValidarCambiarPsw" />
                </td>
            </tr>
            <tr>
                <td>
                    <asp:Label ID="lbl_QstNew" Text="Nueva Pregunta" runat="server" />
                </td>
                <td>
                    <asp:TextBox ID="txb_QstNew" runat="server" MaxLength="255" Width="310px" />
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfv_PswNuevo" runat="server" Text="*" ControlToValidate="txb_QstNew"
                        SetFocusOnError="True" Display="Dynamic" CssClass="letraError" ErrorMessage="Debe Registrar la Nueva Pregunta."
                        ToolTip="Debe registrar la nueva Pregunta." ValidationGroup="ValidarCambiarPsw" />
                </td>
            </tr>
            <tr>
                <td>
                    <asp:Label ID="lbl_RspNew" Text="Nueva Respuesta" runat="server" />
                </td>
                <td>
                    <asp:TextBox ID="txb_RspNew" runat="server" TextMode="Password" MaxLength="255" Width="310px" />
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfv_RspNew" runat="server" Text="*" ControlToValidate="txb_RspNew"
                        SetFocusOnError="True" Display="Dynamic" CssClass="letraError" ErrorMessage="Debe Registrar la nueva Respuesta."
                        ToolTip="Debe registrar la nueva Respuesta." ValidationGroup="ValidarCambiarPsw" />
                </td>
            </tr>
            <tr>
                <td>
                    <asp:Label ID="lbl_RspConf" Text="Confirme Respuesta" runat="server" />
                </td>
                <td>
                    <asp:TextBox ID="txb_RspConf" runat="server" TextMode="Password" MaxLength="255" Width="310px" />
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfv_RspConf" runat="server" Text="*" ControlToValidate="txb_RspConf"
                        SetFocusOnError="True" Display="Dynamic" CssClass="letraError" ErrorMessage="Debe Registrar Confirmación de Respuesta."
                        ToolTip="Debe registrar Confirmación de Respuesta." ValidationGroup="ValidarCambiarPsw" />
                    <asp:CompareValidator runat="server" Display="Dynamic" Text="*" ErrorMessage="La Nueva Respuesta no coincide con la Confirmación."
                        ControlToCompare="txb_RspConf" ControlToValidate="txb_RspNew" ID="ResponseCompare"
                        CssClass="letraError" ValidationGroup="ValidarCambiarPsw" ToolTip="La Nueva Respuesta no coincide con la Confirmación." />
                </td>
            </tr>
            <tr class="centrar">
                <td colspan="3">
                    <asp:Literal ID="lbl_Errores" runat="server" />
                </td>
            </tr>
            <tr class="centrar">
                <td colspan="3">
                    <asp:ValidationSummary ID="vs_Errores" runat="server" HeaderText="POR FAVOR CORRIJA LOS CAMPOS MARCADOS CON *"
                        ShowMessageBox="false" DisplayMode="BulletList" ShowSummary="true" CssClass="letraError" ValidationGroup="ValidarCambiarPsw" />
                </td>
            </tr>
            <tr>
                <td>
                    <br />
                </td>
                <td colspan="2">
                    <hr class="lineas" />
                </td>
            </tr>
            <tr>
                <td>
                    <br />
                </td>
                <td colspan="2">
                    <asp:Button ID="Btn_CambiarPrRes" runat="server" Text="Cambiar" Width="120px" ValidationGroup="ValidarCambiarPsw" CssClass="LetraAzulPeq" />
                    <asp:Button ID="Btn_CancelPrRes" runat="server" CausesValidation="false" Text="Cancelar" Width="120px" CssClass="LetraAzulPeq" />
                </td>
            </tr>
        </table>
    </asp:Panel>
</asp:Content>
