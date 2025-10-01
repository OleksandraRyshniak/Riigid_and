<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Riigid._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <h1>Tabel sisu</h1>
    <p>Keel</p>
    <p>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="Id" DataSourceID="SqlDataSource1keel" ForeColor="#333333" GridLines="None">
            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
            <Columns>
                <asp:BoundField DataField="Id" HeaderText="Id" InsertVisible="False" ReadOnly="True" SortExpression="Id" />
                <asp:BoundField DataField="NimiKeel" HeaderText="NimiKeel" SortExpression="NimiKeel" />
            </Columns>
            <EditRowStyle BackColor="#999999" />
            <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
            <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
            <SortedAscendingCellStyle BackColor="#E9E7E2" />
            <SortedAscendingHeaderStyle BackColor="#506C8C" />
            <SortedDescendingCellStyle BackColor="#FFFDF8" />
            <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1keel" runat="server" ConnectionString="<%$ ConnectionStrings:riikConnectionString %>" DeleteCommand="DELETE FROM [KeelSet] WHERE [Id] = @Id" InsertCommand="INSERT INTO [KeelSet] ([NimiKeel]) VALUES (@NimiKeel)" SelectCommand="SELECT * FROM [KeelSet]" UpdateCommand="UPDATE [KeelSet] SET [NimiKeel] = @NimiKeel WHERE [Id] = @Id">
            <DeleteParameters>
                <asp:Parameter Name="Id" Type="Int32" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="NimiKeel" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="NimiKeel" Type="String" />
                <asp:Parameter Name="Id" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </p>
    <p>Lisa </p>
            <asp:DetailsView ID="DetailsView2" runat="server" AutoGenerateRows="False" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" DataKeyNames="Id" DataSourceID="SqlDataSource1Keel" DefaultMode="Insert" Height="50px" Width="125px">
                <EditRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                <Fields>
                    <asp:BoundField DataField="Id" HeaderText="Id" InsertVisible="False" ReadOnly="True" SortExpression="Id" />
                    <asp:BoundField DataField="NimiKeel" HeaderText="NimiKeel" SortExpression="NimiKeel" />
                    <asp:CommandField CancelText="Loobu" SelectText="Lisa" ShowInsertButton="True" />
                </Fields>
                <FooterStyle BackColor="White" ForeColor="#000066" />
                <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                <RowStyle ForeColor="#000066" />
            </asp:DetailsView>
            <asp:SqlDataSource ID="SqlDataSource1Keel0" runat="server" ConnectionString="<%$ ConnectionStrings:riikConnectionString %>" DeleteCommand="DELETE FROM [KeelSet] WHERE [Id] = @Id" InsertCommand="INSERT INTO [KeelSet] ([NimiKeel]) VALUES (@NimiKeel)" SelectCommand="SELECT * FROM [KeelSet]" UpdateCommand="UPDATE [KeelSet] SET [NimiKeel] = @NimiKeel WHERE [Id] = @Id">
                <DeleteParameters>
                    <asp:Parameter Name="Id" Type="Int32" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="NimiKeel" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="NimiKeel" Type="String" />
                    <asp:Parameter Name="Id" Type="Int32" />
                </UpdateParameters>
            </asp:SqlDataSource>
    <p>&nbsp;</p>
    <p>Riigid</p>
    <p>
        <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="Id" DataSourceID="SqlDataSource1riigid" ForeColor="#333333" GridLines="None">
            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
            <Columns>
                <asp:BoundField DataField="Id" HeaderText="Id" InsertVisible="False" ReadOnly="True" SortExpression="Id" />
                <asp:BoundField DataField="Nimi" HeaderText="Nimi" SortExpression="Nimi" />
                <asp:BoundField DataField="Asutamisaasta" HeaderText="Asutamisaasta" SortExpression="Asutamisaasta" />
                <asp:BoundField DataField="Nimi" HeaderText="Keel" SortExpression="Nimi" />
            </Columns>
            <EditRowStyle BackColor="#999999" />
            <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
            <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
            <SortedAscendingCellStyle BackColor="#E9E7E2" />
            <SortedAscendingHeaderStyle BackColor="#506C8C" />
            <SortedDescendingCellStyle BackColor="#FFFDF8" />
            <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1riigid" runat="server" ConnectionString="<%$ ConnectionStrings:riikConnectionString %>" DeleteCommand="DELETE FROM [RiigidSet] WHERE [Id] = @Id" InsertCommand="INSERT INTO [RiigidSet] ([Nimi], [Asutamisaasta], [Keel_Id]) VALUES (@Nimi, @Asutamisaasta, @Keel_Id)" SelectCommand="SELECT * FROM [RiigidSet]" UpdateCommand="UPDATE [RiigidSet] SET [Nimi] = @Nimi, [Asutamisaasta] = @Asutamisaasta, [Keel_Id] = @Keel_Id WHERE [Id] = @Id">
            <DeleteParameters>
                <asp:Parameter Name="Id" Type="Int32" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="Nimi" Type="String" />
                <asp:Parameter Name="Asutamisaasta" Type="Int32" />
                <asp:Parameter Name="Keel_Id" Type="Int32" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="Nimi" Type="String" />
                <asp:Parameter Name="Asutamisaasta" Type="Int32" />
                <asp:Parameter Name="Keel_Id" Type="Int32" />
                <asp:Parameter Name="Id" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </p>
    </main>

</asp:Content>
