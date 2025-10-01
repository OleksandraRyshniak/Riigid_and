<%@ Page Title="Lisa" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Riigid.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title">
        <h2 id="title"><%: Title %></h2>
    <p>Riigid</p>
    </main>
    <main aria-labelledby="title">
            <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" DataKeyNames="Id" DataSourceID="SqlDataSourceRiigid" DefaultMode="Insert" Height="50px" Width="125px" OnPageIndexChanging="DetailsView1_PageIndexChanging">
                <EditRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                <Fields>
                    <asp:BoundField DataField="Id" HeaderText="Id" InsertVisible="False" ReadOnly="True" SortExpression="Id" />
                    <asp:BoundField DataField="Nimi" HeaderText="Nimi" SortExpression="Nimi" />
                    <asp:BoundField DataField="Asutamisaasta" HeaderText="Asutamisaasta" SortExpression="Asutamisaasta" />
                    <asp:TemplateField HeaderText="Keel_Id" SortExpression="Keel_Id">
                        <EditItemTemplate>
                            <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("Keel_Id") %>'></asp:TextBox>
                        </EditItemTemplate>
                        <InsertItemTemplate>
                            <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource1_keel" DataTextField="NimiKeel" DataValueField="Id" SelectedValue='<%# Bind("Keel_Id") %>'>
                            </asp:DropDownList>
                            <asp:SqlDataSource ID="SqlDataSource1_keel" runat="server" ConnectionString="<%$ ConnectionStrings:riikConnectionString %>" DeleteCommand="DELETE FROM [KeelSet] WHERE [Id] = @Id" InsertCommand="INSERT INTO [KeelSet] ([NimiKeel]) VALUES (@NimiKeel)" SelectCommand="SELECT * FROM [KeelSet]" UpdateCommand="UPDATE [KeelSet] SET [NimiKeel] = @NimiKeel WHERE [Id] = @Id">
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
                        </InsertItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="Label1" runat="server" Text='<%# Bind("Keel_Id") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:CommandField ShowInsertButton="True" CancelText="Loobu" DeleteText="Kustuta" InsertText="Lisa" />
                </Fields>
                <FooterStyle BackColor="White" ForeColor="#000066" />
                <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                <RowStyle ForeColor="#000066" />
            </asp:DetailsView>
            <asp:SqlDataSource ID="SqlDataSourceRiigid" runat="server" ConnectionString="<%$ ConnectionStrings:riikConnectionString %>" DeleteCommand="DELETE FROM [RiigidSet] WHERE [Id] = @Id" InsertCommand="INSERT INTO [RiigidSet] ([Nimi], [Asutamisaasta], [Keel_Id]) VALUES (@Nimi, @Asutamisaasta, @Keel_Id)" SelectCommand="SELECT * FROM [RiigidSet]" UpdateCommand="UPDATE [RiigidSet] SET [Nimi] = @Nimi, [Asutamisaasta] = @Asutamisaasta, [Keel_Id] = @Keel_Id WHERE [Id] = @Id">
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
    <p>
            &nbsp;</p>
    <p>
            &nbsp;</p>
    <br />
    </main>
</asp:Content>
