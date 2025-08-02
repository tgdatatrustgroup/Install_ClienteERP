<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Login.aspx.vb" Inherits="ClienteERP.Login" %>

<%@ Register Assembly="Telerik.Web.UI" Namespace="Telerik.Web.UI" TagPrefix="telerik" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.1//EN" "http://www.w3.org/TR/xhtml11/DTD/xhtml11.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Sistema de planificación de recursos empresariales -- ERP TGData</title>
	<link rel="Stylesheet" href="~/Styles/StyleSheet1.css" />
    <link id="Link1" runat="server" rel="shortcut icon" href="~/Images/favicon.ico" type="image/x-icon" />  
    <link id="Link2" runat="server" rel="icon" href="~/Images/favicon.ico" type="image/ico" /> 
</head>
<body>
    <form id="form1" runat="server">
       <telerik:RadScriptManager ID="RadScriptManager1" runat="server" />
		<div style="width:100%; height:100%">
			<asp:Login ID="Login1" runat="server" MembershipProvider="MS_Provider" CssClass="centrarObjeto" Width="300px" >
				<LayoutTemplate>
					<asp:Panel ID="pnl_InicioSesion" runat="server" CssClass="pnlVistas" Width="300px" DefaultButton="Login">
						<table style="width:300px">
							<tr class="centrar">
								<td colspan="3">
									<asp:Image ID="Img_Sesion" runat="server" ImageUrl="~/Images/Logo.png" 
										AlternateText="Logo ERP TGDATA" Width="90%" />
								</td>
							</tr>
							<tr class="centrar">
								<td colspan="3">
									<asp:Label Text="Iniciar Sesión" ID="lbl_iniSe" runat="server" CssClass="subtitu2" Width="280px"/>
								</td>
							</tr>
							<tr class="centrar">
								<td colspan="3">
									<asp:Label Text="Registre Usuario y Contraseña para Iniciar Sesión" ID="lbl_Registre" runat="server" />
								</td>
							</tr>
							<tr>
								<td>
									<asp:Label Text="Usuario:" ID="lbl_Seud" runat="server" /> 
								</td>
								<td>
									<asp:TextBox id="UserName" runat="server" MaxLength="50" Width="190px"/>
								</td>
								<td>
									<asp:requiredfieldvalidator id="UserNameRequired" runat="server" ControlToValidate="UserName" Text="*" 
										CssClass="letraError" ErrorMessage="Usuario es Requerido." ToolTip="Usuario es Requerido."/>
								</td>
							</tr>
							<tr>
								<td>
									<asp:Label Text="Contraseña:" ID="lbl_Contr" runat="server" />
								</td>
								<td>
									<asp:TextBox id="Password" runat="server" textMode="Password" MaxLength="15" Width="190px"/>
								</td>
								<td>
									<asp:requiredfieldvalidator id="PasswordRequired" runat="server" ControlToValidate="Password" Text="*" 
										CssClass="letraError" ErrorMessage="Contraseña es Requerida." ToolTip="Contraseña es Requerida."/>
								</td>
							</tr>
                            <tr>
                                <td style="width:30px"></td>
                                <td class="centrar">
                                    <telerik:RadCaptcha ID="RadCaptcha1" runat="server"  
                                        Display="Dynamic" 
                                        CaptchaImage-TextLength="5"
                                        CaptchaImage-BackgroundNoise="High" 
                                        CaptchaImage-LineNoise="High"  
                                        EnableRefreshImage="true" 
                                        ToolTip="Escriba el código de la imagen" 
                                        CaptchaLinkButtonText="Generar Nueva Imagen"
                                        ErrorMessage="El código digitado es diferente al de la imagen"
                                        CaptchaImage-UseRandomFont="true" 
                                        CssClass="izquierda"
                                        CaptchaImage-TextChars="Numbers" 
                                        CaptchaTextBoxLabel=""/>
                                </td>
                            </tr>
							<tr>
								<td colspan="3">
									<table style="width:300px">
										<tr class="centrar">
											<td>
												<asp:button id="Btn_OlvdoCntrsña" runat="server" Text="¿Olvidó su contraseña?" CausesValidation="false" PostBackUrl="~/Sesion/RcprarPWD.aspx" />
											</td>
											<td>
												<asp:button id="Login" CommandName="Login" runat="server" Text="Iniciar Sesión" />
											</td>
										</tr>
									</table>
								</td>
							</tr>
							<tr class="centrar">
								<td colspan="3" >
									<asp:Label id="FailureText" runat="server"  CssClass="letraError" />
								</td>
							</tr>
							<tr class="centrar">
								<td colspan="3" >
									<asp:ValidationSummary ID="vs_Errores" runat="server" HeaderText="POR FAVOR CORRIJA LOS CAMPOS MARCADOS CON *" 
										ShowMessageBox="false" DisplayMode="BulletList" ShowSummary="true"  CssClass="letraError"/>
								</td>
							</tr>
						</table>
					</asp:Panel> 
				</LayoutTemplate>
			</asp:Login>
            <asp:Label ID="lbl_prueba" runat="server" />
		</div>
    </form>
</body>
</html>