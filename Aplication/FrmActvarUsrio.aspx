<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Aplication/FrmPrincipal.Master" CodeBehind="FrmActvarUsrio.aspx.vb" Inherits="ClienteERP.FrmActvarUsrio" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <telerik:RadAjaxManagerProxy ID="RadAjaxManager1" runat="server" />
    <asp:HiddenField ID="hfl_MK" runat="server" />
    <asp:Label ID="lbl_Titulo" runat="server" Text="Activación de Usuarios" CssClass="subtitu2" Width="99%" />
    <telerik:RadSplitter RenderMode="Auto" ID="RadSplitter2" runat="server" Orientation="Horizontal" Height="860px" Width="100%" Skin="WebBlue">
        <telerik:RadPane ID="RadPane1" runat="server" Width="100%">
            <telerik:RadGrid RenderMode="Auto" ID="Rdg_Usrios" GridLines="None" runat="server"
                Skin="Office2010Blue" AllowAutomaticDeletes="false" AllowSorting="false" AllowPaging="false"
                CellSpacing="0" AutoGenerateColumns="false" AllowAutomaticInserts="false" AllowAutomaticUpdates="false"
                LocalizationPath="~/App_GlobalResources/" DataSourceID="SqlD_Usrios">
                <MasterTableView CommandItemDisplay="Top" DataKeyNames="Codigo" AutoGenerateColumns="False" AllowSorting="false" DataSourceID="SqlD_Usrios"
                    CommandItemSettings-ShowRefreshButton="false" AllowFilteringByColumn="true" CommandItemSettings-ShowAddNewRecordButton="false">
                    <Columns>
                        <telerik:GridBoundColumn DataField="Codigo" UniqueName="Codigo" HeaderText="Código">
                            <HeaderStyle HorizontalAlign="Center" Width="50px" />
                            <ItemStyle HorizontalAlign="Right" Width="50px" />
                        </telerik:GridBoundColumn>
                        <telerik:GridBoundColumn DataField="Nombre" UniqueName="Nombre" HeaderText="Nombre"
                            HeaderTooltip="Nombre del Usuario">
                            <HeaderStyle HorizontalAlign="Center" Width="70px" />
                            <ItemStyle HorizontalAlign="Left" Width="150px" />
                        </telerik:GridBoundColumn>
                        <telerik:GridBoundColumn DataField="Alias" UniqueName="Alias" HeaderText="Alias"
                            HeaderTooltip="Alias del Usuario">
                            <HeaderStyle HorizontalAlign="Center" Width="70px" />
                            <ItemStyle HorizontalAlign="Left" Width="120px" />
                        </telerik:GridBoundColumn>
                        <telerik:GridBoundColumn DataField="TPwd" UniqueName="TPwd" HeaderText="Tiene PWD">
                            <HeaderStyle HorizontalAlign="Center" Width="70px" />
                            <ItemStyle HorizontalAlign="Left" Width="70px" />
                        </telerik:GridBoundColumn>
                        <telerik:GridButtonColumn ButtonType="ImageButton" ImageUrl="~/Images/psw.png" Text="Crear Password" CommandName="CPwd" HeaderText="PSW"
                            UniqueName="CPwd" HeaderTooltip="Crear password al usuario"
                            HeaderStyle-HorizontalAlign="Center" HeaderStyle-Width="30px" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="30px">
                        </telerik:GridButtonColumn>
                        <telerik:GridBoundColumn DataField="Actvo" UniqueName="Actvo" HeaderText="Activo">
                            <HeaderStyle HorizontalAlign="Center" Width="70px" />
                            <ItemStyle HorizontalAlign="Left" Width="70px" />
                        </telerik:GridBoundColumn>
                        <telerik:GridButtonColumn ButtonType="ImageButton" ImageUrl="~/Images/lcked.png" Text="Activar Usuario" CommandName="Actvar" HeaderText="Activar"
                            UniqueName="Actvar" HeaderTooltip="Activar o Desactivar Usuario"
                            HeaderStyle-HorizontalAlign="Center" HeaderStyle-Width="30px" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="30px">
                        </telerik:GridButtonColumn>
                    </Columns>
                </MasterTableView>
            </telerik:RadGrid>
        </telerik:RadPane>
    </telerik:RadSplitter>


    <div id="Wnd_MdfcarPwd" runat="server" style="width: 100%; height: 100%; position: fixed; left: 0; top: 0; z-index: 2008;" visible="false" class="panelTransp">
        <div id="Wnd_MdfcarPwdInner" runat="server" style="width: 400px; height: 240px; position: fixed; left: 50%; top: 50%; margin-left: -200px; margin-top: -120px; background-color: White; border: 1px solid Black;"
            class="pnlVistas">
            <asp:HiddenField ID="hfl_CUsrioPwd" runat="server" />
            <asp:Label ID="lbl_TitCmbiarPwd" runat="server" CssClass="subtitu2" Text="Cambiar Password" />
            <br />
            <table id="Table4" runat="server" style="border: none; border-collapse: collapse; width: 100%;">
                <tr>
                    <td>Nuevo Password</td>
                    <td>
                        <telerik:RadTextBox ID="tbx_NvoPwd" runat="server" Width="100%" MaxLength="15" ValidationGroup="VNvoPwd" TextMode="Password" />
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfv_NvoPwd" runat="server" Text="*" ErrorMessage="¡El nuevo password es requerido!" ToolTip="¡El nuevo password es requerido!"
                            CssClass="letraError" ValidationGroup="VNvoPwd" ControlToValidate="tbx_NvoPwd" />
                    </td>
                </tr>
                <tr>
                    <td>Confirme Password</td>
                    <td>
                        <telerik:RadTextBox ID="tbx_CNvoPwd" runat="server" Width="100%" MaxLength="15" ValidationGroup="VNvoPwd" TextMode="Password" />
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfv_CNvoPwd" runat="server" Text="*" ErrorMessage="¡La Confirmación del nuevo password es requerida!" ToolTip="¡La Confirmación del nuevo password es requerida!"
                            CssClass="letraError" ValidationGroup="VNvoPwd" ControlToValidate="tbx_CNvoPwd" />
                    </td>
                </tr>
                <tr>
                    <td colspan="2" style="text-align: center;">
                        <asp:CompareValidator ID="cmv_NvoPwd" runat="server" ControlToCompare="tbx_NvoPwd" ControlToValidate="tbx_CNvoPwd" Text="*" ErrorMessage="¡El password nuevo debe ser igual a la confirmación!"
                            ToolTip="¡El password nuevo debe ser igual a la confirmación!" ValidationGroup="VNvoPwd" />
                    </td>
                </tr>
                <tr style="width: 100%; text-align: center">
                    <td>
                        <telerik:RadButton ID="btn_CmbiarPwd" runat="server" Text="Grabar" Skin="Office2010Blue" SingleClick="true" SingleClickText="Grabando Password..." ValidationGroup="VNvoPwd" />
                    </td>
                    <td>
                        <telerik:RadButton ID="btn_CnclarCPwd" runat="server" Text="Cancelar" CausesValidation="false" Skin="Office2010Blue" />
                    </td>
                </tr>
                <tr>
                    <td colspan="2">
                        <hr class="lineas" />
                    </td>
                </tr>
            </table>
            <asp:Label ID="lbl_ErrorMdfcarPwd" runat="server" CssClass="letraError" Text="" />
            <asp:Label ID="lbl_OkMdfcarPwd" runat="server" CssClass="LetraAzulPeq" Text="" />
            <asp:ValidationSummary ID="vsm_CmbiarPwd" runat="server" CssClass="letraError" ValidationGroup="VNvoPwd" />
        </div>
    </div>

    <div id="Wnd_ActvarUsrio" runat="server" style="width: 100%; height: 100%; position: fixed; left: 0; top: 0; z-index: 2008;" visible="false" class="panelTransp">
        <div id="Wnd_ActvarUsrioInner" runat="server" style="width: 400px; height: 180px; position: fixed; left: 50%; top: 50%; margin-left: -200px; margin-top: -90px; background-color: White; border: 1px solid Black;"
            class="pnlVistas">
            <asp:HiddenField ID="hfl_CUsrioActvar" runat="server" />
            <asp:Label ID="lbl_TitActvarUsrio" runat="server" CssClass="subtitu2" Text="Activar Usuario" />
            <br />
            <table id="Table1" runat="server" style="border: none; border-collapse: collapse; width: 100%;">
                <tr style="width: 100%; text-align: center">
                    <td>
                        <telerik:RadButton ID="btn_ActvarUsrio" runat="server" Text="Activar" Skin="Office2010Blue" SingleClick="true" SingleClickText="Activando Usuario..." CausesValidation="false" />
                    </td>
                    <td>
                        <telerik:RadButton ID="btn_CnclarActvarUsrio" runat="server" Text="Cancelar" CausesValidation="false" Skin="Office2010Blue" />
                    </td>
                </tr>
                <tr>
                    <td colspan="2">
                        <hr class="lineas" />
                    </td>
                </tr>
            </table>
            <asp:Label ID="lbl_ErrorActvarUsrio" runat="server" CssClass="letraError" Text="" />
            <asp:Label ID="lbl_OkActvarUsrio" runat="server" CssClass="LetraAzulPeq" Text="" />
        </div>
    </div>

    <asp:SqlDataSource ID="SqlD_Usrios" runat="server" ConnectionString="<%$ ConnectionStrings:SqlServices %>"
        SelectCommand="Select Codigo, Nombre, Alias, TPWD, ACTVO from Vs_ActvcionUsriosC Where Clnte = (Select CERP_CODIGO From TBCLIENTES_ERP Where CERP_KEY = @MK)">
        <SelectParameters>
            <asp:ControlParameter ControlID="hfl_MK" PropertyName="Value" Type="String" Name="MK" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
