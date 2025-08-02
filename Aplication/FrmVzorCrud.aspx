<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="FrmVzorCrud.aspx.vb" Inherits="ClienteERP.FrmVzorCrud" %>

<%@ Register Assembly="Telerik.Web.UI" Namespace="Telerik.Web.UI" TagPrefix="telerik" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.1//EN" "http://www.w3.org/TR/xhtml11/DTD/xhtml11.dtd">
<html xmlns='http://www.w3.org/1999/xhtml'>
<head runat="server">
    <title>Sistema de planificación de recursos empresariales -- ERP TGData</title>
    <link id="Link1" runat="server" rel="shortcut icon" href="~/Images/favicon.ico" type="image/x-icon" />  
    <link id="Link2" runat="server" rel="icon" href="~/Images/favicon.ico" type="image/ico" /> 
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="description" content="Sistema de planificación de recursos empresariales. TGDATA" />
    <meta name="keywords" content="Tgdata, Recursos, Inventarios, Nomina, Crm" />
    <meta name="viewport" content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimun-scale=1.0" />
    <link rel="Stylesheet" href="~/Styles/StyleSheet1.css" />
    <link rel="Stylesheet" href="~/Styles/Estilos.css" />
    <telerik:RadStyleSheetManager ID="RadStyleSheetManager1" runat="server" />
</head>
<body>
    <form id="form1" runat="server" style="height: 100%; width: Auto;">
        <telerik:RadScriptManager ID="RadScriptManager1" runat="server">
            <Scripts>
                <asp:ScriptReference Assembly="Telerik.Web.UI" Name="Telerik.Web.UI.Common.Core.js" />
                <asp:ScriptReference Assembly="Telerik.Web.UI" Name="Telerik.Web.UI.Common.jQuery.js" />
                <asp:ScriptReference Assembly="Telerik.Web.UI" Name="Telerik.Web.UI.Common.jQueryInclude.js" />
            </Scripts>
        </telerik:RadScriptManager>
        <telerik:RadSkinManager ID="RadSkinManager1" runat="server" Skin="Default" />
        <telerik:RadFormDecorator ID="RadFromDecorator" runat="server" DecoratedControls="All" EnableRoundedCorners="true" />
        <asp:HiddenField ID="hfl_MWhere" runat="server" />
        <div id="miDiv" runat="server" style="padding:0; margin-left:-2px; font-size:12px; font-family:Verdana; text-align:left; width:100%" />
        <asp:HiddenField ID="Hfl_CdgoPrmter" runat="server" />
        <asp:HiddenField ID="Hfl_NmbreCdgoPrmter" runat="server" />
        <asp:HiddenField ID="Hfl_MsnjePrmter" runat="server" />
        <asp:HiddenField ID="Hfl_NmbreMsnjePrmter" runat="server" />
    </form>
</body>
</html>
