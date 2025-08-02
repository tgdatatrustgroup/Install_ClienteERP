<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Aplication/FrmPrincipal.Master" CodeBehind="FrmAuto.aspx.vb" Inherits="ClienteERP.FrmAuto" %>

<%--<%@ Register TagPrefix="telerik" Assembly="Telerik.ReportViewer.Html5.WebForms" Namespace="Telerik.ReportViewer.Html5.WebForms" %>--%>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
    <script src="api/reports/resources/js/telerikReportViewer-kendo"></script>
    <link href="https://kendo.cdn.telerik.com/2022.3.913/styles/kendo.common.min.css" rel="stylesheet" />
    <link href="https://kendo.cdn.telerik.com/2022.3.913/styles/kendo.blueopal.min.css" rel="stylesheet" />
    <style>
        #reportViewer1 {
            position: absolute;
            left: 5px;
            right: 5px;
            top: 5px;
            bottom: 5px;
            overflow: hidden;
            font-family: Verdana, Arial;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:HiddenField ID="Hfl_CdgoUsrio" runat="server" />
    <asp:HiddenField ID="Hfl_CdgoPrmter" runat="server" />
    <asp:HiddenField ID="Hfl_NmbreCdgoPrmter" runat="server" />
    <asp:HiddenField ID="Hfl_MnsjePrmter" runat="server" />
    <asp:HiddenField ID="Hfl_NmbreMnsjePrmter" runat="server" />
    <asp:HiddenField ID="Hfl_CVstaL" runat="server" />
    <asp:HiddenField ID="Hfl_CVstaR" runat="server" />
    <asp:HiddenField ID="Hfl_CVstaT" runat="server" />
    <asp:HiddenField ID="Hfl_CVstaB" runat="server" />
    <asp:PlaceHolder ID="PHCntndor" runat="server" />
</asp:Content>
