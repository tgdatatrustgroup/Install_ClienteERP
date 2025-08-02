<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="RcprarPWD.aspx.vb" Inherits="ClienteERP.RcprarPWD" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ Register TagPrefix="telerik" Namespace="Telerik.Web.UI" Assembly="Telerik.Web.UI" %>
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
		<asp:PasswordRecovery ID="PsswRcvry" runat="server" 
			MembershipProvider="MS_Provider" Width="300px" CssClass="centrarObjeto" >
			<QuestionTemplate>
				<asp:Panel ID="pnl_Confirmacion" runat="server" CssClass="pnlVistas" Width="310px">
					<table style="width:300px">
						<tr class="centrar">
							<td colspan="3">
								<asp:Image ID="Img_Sesion" runat="server" ImageUrl="~/Images/Logo.png" 
									AlternateText="Logo ERP TGDATA" Width="90%" />
							</td>
						</tr>
						<tr>
							<td colspan="3">
								<asp:Label ID="lbl_Confirmacion" runat="server" Text="Confirmación de Identidad" cssclass="subtitulos"  Width="300px"/>
							</td>
						</tr>
						<tr class="centrar">
							<td colspan="3">
								<asp:Label ID="lbl_Responsa" runat="server" Text="Responda la siguiente pregunta para recibir su contraseña" />
							</td>
						</tr>
						<tr>
							<td colspan="3">
								<br />
							</td>
						</tr>
						<tr>
							<td>
								<asp:Label ID="lbl_Seudonimo" runat="server" Text="Usuario:"/>
							</td>
							<td>
								<asp:Literal ID="UserName" runat="server"/>
							</td>
						</tr>
						<tr>
							<td>
								<asp:Label ID="lbl_Question" runat="server" Text="Pregunta:"/>
							</td>
							<td>
								<asp:Literal ID="Question" runat="server"/>
							</td>
						</tr>
						<tr>
							<td >
								<asp:Label ID="lbl_Answer" runat="server" AssociatedControlID="Answer" Text="Respuesta:"/>
							</td>
							<td>
								<asp:TextBox ID="Answer" runat="server"/>
							</td>
							<td>
								<asp:RequiredFieldValidator ID="AnswerRequired" runat="server" ControlToValidate="Answer"
									ErrorMessage="Respuesta es Requerida." ToolTip="Respuesta es Requerida." ValidationGroup="PasswordRecovery1" Text="*" CssClass="letraError"/>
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
						<tr class="centrar">
							<td colspan="3" style="color: red">
								<asp:Literal ID="FailureText" runat="server" EnableViewState="False"/>
							</td>
						</tr>
						<tr class="centrar">
							<td colspan="3">
								<asp:ValidationSummary ID="vs_Errores" runat="server" HeaderText="POR FAVOR CORRIJA LOS CAMPOS MARCADOS CON *" 
									ShowMessageBox="false" DisplayMode="BulletList" ShowSummary="true"  CssClass="letraError" validationgroup="PasswordRecovery1"/>	
							</td>
						</tr>
						<tr class="centrar">
							<td colspan="3">
								<asp:Button ID="SubmitButton" runat="server" CommandName="Submit" Text="Enviar" ValidationGroup="PasswordRecovery1" />
							</td>
						</tr>
					</table>
				</asp:Panel> 
			</QuestionTemplate>
			<UserNameTemplate>
				<asp:Panel ID="pnl_Recovery" runat="server" CssClass="pnlVistas" Width="310px">
					<table style="width:300px">
						<tr class="centrar">
							<td colspan="3">
								<asp:Image ID="Img_Sesion" runat="server" ImageUrl="~/Images/Logo.png" 
									AlternateText="Logo ERP TGDATA" Width="90%" />
							</td>
						</tr>
						<tr>
							<td colspan="3">
								<asp:Label ID="lbl_Olvido" runat="server" Text="¿Olvidó su contraseña?" cssclass="subtitulos" width="300px"/>
							</td>
						</tr>
						<tr class="centrar">
							<td colspan="3">
								<asp:Label ID="lbl_EscribaSeudonimo" runat="server" Text="Escriba su Usuario para recibir su contraseña" />
							</td>
						</tr>
						<tr class="centrar">
							<td>
								<asp:Label ID="lbl_UserName" runat="server" AssociatedControlID="UserName" Text="Usuario:"/>
							</td>
							<td>
								<asp:TextBox ID="UserName" runat="server"/>
							</td>
							<td>
								<asp:RequiredFieldValidator ID="rfv_UserNameRecovery" runat="server" ControlToValidate="UserName"
									ErrorMessage="El Usuario es requerido." ToolTip="El Usuario es requerido." 
									ValidationGroup="PasswordRecovery1" Text="*" CssClass="letraError" />
							</td>
						</tr>
						<tr class="centrar">
							<td colspan="3" class="letraError">
								<asp:Literal ID="FailureText" runat="server" EnableViewState="False"/>
							</td>
						</tr>
						<tr class="centrar">
							<td colspan="3">
								<asp:ValidationSummary ID="vs_Errores" runat="server" HeaderText="POR FAVOR CORRIJA LOS CAMPOS MARCADOS CON *" 
									ShowMessageBox="false" DisplayMode="BulletList" ShowSummary="true"  CssClass="letraError" validationgroup="PasswordRecovery1"/>				
							</td>
						</tr>
						<tr class="centrar">
							<td colspan="3">
								<asp:Button ID="SubmitButton" runat="server" CommandName="Submit" Text="Enviar" ValidationGroup="PasswordRecovery1" />
							</td>
						</tr>
					</table>
				</asp:Panel>
			</UserNameTemplate>
			<SuccessTemplate>
				<asp:Panel ID="pnl_Recovery" runat="server" CssClass="pnlVistas" Width="310px">
					<table style="width:300px">
						<tr class="centrar">
							<td colspan="3">
								<asp:Label Text="ERP TGDATA" ID="lbl_tg" runat="server"  CssClass="titulos" Width="300px"/>
							</td>
						</tr>
						<tr class="centrar">
							<td colspan="3">
								<asp:Image ID="Img_Sesion" runat="server" ImageUrl="~/Images/Logo.png" 
									AlternateText="Logo ERP TGDATA" Width="90%" />
							</td>
						</tr>
						<tr class="centrar">
							<td>
								<asp:Label ID="lbl_tituEnviado" runat="server" Text="Envio de contraseña efectuado" cssclass="subtitulos" Width="300px"/>
							</td>
						</tr>
						<tr class="centrar">
							<td>
								<asp:Label ID="lbl_Efect" runat="server" Text="Por favor revise su correo electrónico." />
							</td>
						</tr>
					</table>
				</asp:Panel> 
			</SuccessTemplate>		  
			<MailDefinition IsBodyHtml="true" BodyFileName="~/Images/CstomEmailTgDta.txt" />
		</asp:PasswordRecovery>
	</form>
</body>
</html>
