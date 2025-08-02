<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Aplication/FrmPrincipal.Master" CodeBehind="FrmCmbiarPWD.aspx.vb" Inherits="ClienteERP.FrmCmbiarPWD" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <telerik:RadAjaxManagerProxy ID="RAMproxy1" runat="server">
        <AjaxSettings>
            <telerik:AjaxSetting AjaxControlID="ChangePassword1">
                <UpdatedControls>
                    <telerik:AjaxUpdatedControl ControlID="ChangePassword1" />
                </UpdatedControls>
            </telerik:AjaxSetting>
        </AjaxSettings>
    </telerik:RadAjaxManagerProxy>
    <telerik:RadAjaxLoadingPanel ID="RadAjaxLoadingPanel1" runat="server" />
    <asp:ChangePassword ID="ChangePassword1" runat="server" CssClass="centrarObjeto"
        CancelDestinationPageUrl="~/Aplication/FrmAbout.aspx" DisplayUserName="false" SuccessPageUrl="~/Aplication/FrmAbout.aspx"
        MembershipProvider="MS_Provider" ContinueDestinationPageUrl="~/Aplicacion/FrmAbout.aspx">
        <ChangePasswordTemplate>
            <asp:Panel ID="pnl_Vistas" runat="server" CssClass="pnlVistas" Width="420px">
                <asp:Label ID="lbl_DatosBasicos" runat="server" Text="Cambiar Contraseña" CssClass="subtitulos" />
                <table id="Table1" runat="server" style="width: 100%;">
                    <tr>
                        <td>
                            <asp:Label ID="lbl_PswAnterior" Text="Contraseña Actual" runat="server" />
                        </td>
                        <td>
                            <asp:TextBox ID="CurrentPassword" runat="server" TextMode="Password" MaxLength="15" Width="150" />
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="rfv_PswAnterior" runat="server" Text="*" ControlToValidate="CurrentPassword"
                                SetFocusOnError="True" Display="Dynamic" CssClass="letraError" ErrorMessage="Debe Registrar la Contraseña Actual."
                                ToolTip="Debe Registrar la Contraseña Actual." ValidationGroup="ValidarCambiarPsw" />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lbl_PswNuevo" Text="Nueva Contraseña" runat="server" />
                        </td>
                        <td>
                            <asp:TextBox ID="NewPassword" runat="server" TextMode="Password" MaxLength="15" Width="150" />
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="rfv_PswNuevo" runat="server" Text="*" ControlToValidate="NewPassword"
                                SetFocusOnError="True" Display="Dynamic" CssClass="letraError" ErrorMessage="Debe Registrar la Nueva Contraseña."
                                ToolTip="Debe Registrar la Nueva Contraseña." ValidationGroup="ValidarCambiarPsw" />
                            <asp:CompareValidator runat="server" Display="Dynamic" Text="*" ErrorMessage="La Nueva Contraseña no puede ser igual a la anterior."
                                ControlToCompare="NewPassword" ControlToValidate="CurrentPassword" ID="cvl_NewPassw" Operator="NotEqual"
                                CssClass="letraError" ValidationGroup="ValidarCambiarPsw" ToolTip="La Nueva Contraseña no puede ser igual a la anterior." />
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:Label ID="lbl_PswConfirme" Text="Confirme Contraseña" runat="server" />
                        </td>
                        <td>
                            <asp:TextBox ID="ConfirmPassword" runat="server" TextMode="Password" MaxLength="15" Width="150" />
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="rfv_PswConfirme" runat="server" Text="*" ControlToValidate="ConfirmPassword"
                                SetFocusOnError="True" Display="Dynamic" CssClass="letraError" ErrorMessage="Debe Registrar la contraseña de Confirmación."
                                ToolTip="Debe Registrar la contraseña de Confirmación." ValidationGroup="ValidarCambiarPsw" />
                            <asp:CompareValidator runat="server" Display="Dynamic" Text="*" ErrorMessage="La Nueva Contraseña no Concuerda con la Confirmación."
                                ControlToCompare="ConfirmPassword" ControlToValidate="NewPassword" ID="PasswordCompare"
                                CssClass="letraError" ValidationGroup="ValidarCambiarPsw" ToolTip="La Nueva Contraseña no Concuerda con la Confirmación." />
                        </td>
                    </tr>
                    <tr class="centrar">
                        <td colspan="3">
                            <asp:Literal ID="FailureText" runat="server" />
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
                            <asp:Button ID="ChangePassword" CommandName="ChangePassword" runat="server" Text="Cambiar" Width="120px" ValidationGroup="ValidarCambiarPsw" CssClass="LetraAzulPeq" />
                            <asp:Button ID="Cancel" CommandName="Cancel" runat="server" CausesValidation="false" Text="Cancelar" Width="120px" CssClass="LetraAzulPeq" />
                        </td>
                    </tr>
                </table>
            </asp:Panel>
        </ChangePasswordTemplate>
        <SuccessTemplate>
            <asp:Panel ID="pnl_Vistas" runat="server" CssClass="pnlVistas" Width="420px">
                <asp:Label ID="lbl_CambioPSWOk" runat="server" Text="Se ha cambiado con éxito su contraseña." CssClass="subtitulos" />
                <table id="tbl_SuccessChange" runat="server" style="width: 100%;">
                    <tr class="centrar">
                        <td>
                            <asp:Button ID="Continue" CommandName="Continue" runat="server" Text="Continuar" CssClass="LetraAzulPeq" />
                        </td>
                    </tr>
                </table>
            </asp:Panel>
        </SuccessTemplate>
    </asp:ChangePassword>
</asp:Content>
