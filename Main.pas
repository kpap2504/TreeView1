unit Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.ComCtrls, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    TreeView1: TTreeView;
    PopupMenu1: TPopupMenu;
    A1: TMenuItem;
    Insert1: TMenuItem;
    Add1: TMenuItem;
    btnMoveUp: TButton;
    btnMoveDown: TButton;
    btnAdd: TButton;
    btnAddChild: TButton;
    procedure FormCreate(Sender: TObject);
    procedure TreeView1DragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);
    procedure TreeView1DragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure btnMoveUpClick(Sender: TObject);
    procedure btnMoveDownClick(Sender: TObject);
    procedure TreeView1Change(Sender: TObject; Node: TTreeNode);
    procedure btnAddClick(Sender: TObject);
    procedure btnAddChildClick(Sender: TObject);
  private
    { Private declarations }
    procedure UpdateButtons;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.btnAddChildClick(Sender: TObject);
var
  Node: TTreeNode;
begin
  if TreeView1.Items.Count = 0 then // If TreeView is empty, just Add item
    BtnAddClick(Sender)
  else
  begin
    // save any edit-changes in current node
    if TreeView1.Selected.EditText then
	  TreeView1.Selected.EndEdit(False);

	// then add a child node
    Node := TreeView1.Items.AddChild(TreeView1.Selected, 'NewItem');
	// expand to show new node if necessary
	if Node.Level >0 then
	  Node.Parent.Expanded := True;
    Node.Selected := True;
    Node.EditText;
  end;
end;

procedure TForm1.btnAddClick(Sender: TObject);
var Node: TTreeNode;
begin
  Node := TreeView1.Items.Add(TreeView1.Selected, 'NewItem');
  Node.Selected := True;
  Node.EditText;
end;

procedure TForm1.btnMoveDownClick(Sender: TObject);
var
  Node, NextSibling: TTreeNode;
begin
  Node := TreeView1.Selected;
  if (Node = nil) or (Node.GetNextSibling = nil) then
    Exit;

  NextSibling := Node.GetNextSibling;
  Node.MoveTo(NextSibling, naAdd);
  TreeView1.Selected := Node;
  UpdateButtons;

end;

procedure TForm1.btnMoveUpClick(Sender: TObject);
var
  Node, PrevSibling: TTreeNode;
begin
  Node := TreeView1.Selected;
  if (Node = nil) or (Node.GetPrevSibling = nil) then
    Exit;

  PrevSibling := Node.GetPrevSibling;
  Node.MoveTo(PrevSibling, naInsert);
  TreeView1.Selected := Node;
  UpdateButtons;

end;

procedure TForm1.FormCreate(Sender: TObject);
var
  Root, Node: TTreeNode;
  i: Integer;
begin
  // Add sample data
  Root := TreeView1.Items.Add(nil, 'Root Node');

  for i := 1 to 5 do
    TreeView1.Items.AddChild(Root, 'Node ' + IntToStr(i));

  Root.Expand(True);
  UpdateButtons;
end;

procedure TForm1.TreeView1Change(Sender: TObject; Node: TTreeNode);
begin
  UpdateButtons;
end;

procedure TForm1.TreeView1DragDrop(Sender, Source: TObject; X, Y: Integer);
var
  Node      : TTreeNode;
  AttachMode: TNodeAttachMode;
  HT        : THitTests;
begin
  AttachMode := TNodeAttachMode.naAdd;
  //
  if TreeView1.Selected = nil then
    exit;
  //
  HT   := TreeView1.GetHitTestInfoAt(X, Y);
  Node := TreeView1.GetNodeAt(X, Y);
  //
  if ((HT - [htOnItem, htOnIcon, htNowhere, htOnIndent]) <> HT) then
    begin
      if ((htOnItem in HT) or (htOnIcon in HT)) then
        AttachMode := naAddChild
      else
        if (htNowhere in HT) then
          AttachMode := naAdd
        else
          if (htOnIndent in HT) then
            AttachMode := naInsert;
      //
      TreeView1.Selected.MoveTo(Node, AttachMode);
      //
      TreeView1.FullExpand;
    end;
end;

procedure TForm1.TreeView1DragOver(Sender, Source: TObject; X, Y: Integer;
  State: TDragState; var Accept: Boolean);
begin
  Accept := True;
end;

procedure TForm1.UpdateButtons;
var
  Node: TTreeNode;
begin
  Node := TreeView1.Selected;
  btnMoveUp.Enabled := (Node <> nil) and (Node.GetPrevSibling <> nil);
  btnMoveDown.Enabled := (Node <> nil) and (Node.GetNextSibling <> nil);
end;

end.
