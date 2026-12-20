{
  Example 40: XML document — parse, navigate, build & serialise
  Demonstrates:
  - Xml.Reader (GetXML) parsing an XML document string into TXMLDocument
  - TXMLDocument.Root, TXMLElement navigation (Find, ChildText, Attributes)
  - Building a document by hand (AddElement, SetAttribute, AddComment/CDATA)
  - Serialisation (AsXML compact / FormatXML pretty)
  - --test self-test mode
}
program XmlDocumentDemo;

uses
  SysUtils,
  Classes,
  Xml.Reader,
  Xml.Types;

procedure AssertTrue(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
    raise Exception.Create('ASSERT FAILED: ' + AMsg);
end;

procedure RunSelfTest;
var
  Src: string;
  Doc: TXMLDocument;
  Root: TXMLElement;
  Books, BookList: TList<TXMLElement>;
  Book, Title, Price: TXMLElement;
  Id: string;
  Built: TXMLDocument;
  OutXml: string;
  Reparsed: TXMLDocument;
begin
  // ---- 1. Parse an XML document -----------------------------------------
  Src :=
    '<?xml version="1.0" encoding="UTF-8"?>'#13#10 +
    '<library>'#13#10 +
    '  <!-- A small collection -->'#13#10 +
    '  <book id="b1"><title>Dune</title><price>12.99</price></book>'#13#10 +
    '  <book id="b2"><title>Neuromancer</title><price>9.50</price></book>'#13#10 +
    '</library>';

  Doc := GetXML(Src);
  try
    Root := Doc.Root;
    AssertTrue(Root.Name = 'library', 'root element name');
    AssertTrue(Root.AttributeCount = 0, 'root has no attributes');

    Books := Root.Elements('book');
    try
      AssertTrue(Books.Count = 2, 'two book elements');

      Book := Books.Get(0);
      Id := Book.Attributes['id'];
      AssertTrue(Id = 'b1', 'first book id');
      AssertTrue(Book.ChildText('title') = 'Dune', 'first book title');
      AssertTrue(Book.ChildText('price') = '12.99', 'first book price');

      Book := Books.Get(1);
      Id := Book.Attributes['id'];
      AssertTrue(Id = 'b2', 'second book id');
      AssertTrue(Book.ChildText('title') = 'Neuromancer', 'second book title');
    finally
      Books.Free();
    end;

    // ---- 2. Round-trip: serialise compact and re-parse ------------------
    OutXml := Doc.AsXML();
    AssertTrue(Pos('<library', OutXml) >= 0, 'serialised root element');
    AssertTrue(Pos('id="b1"', OutXml) >= 0, 'serialised attribute');

    Reparsed := GetXML(OutXml);
    try
      Root := Reparsed.Root;
      BookList := Root.Elements('book');
      try
        AssertTrue(BookList.Count = 2, 're-parsed: two book elements');
        AssertTrue(BookList.Get(0).ChildText('title') = 'Dune',
          're-parsed: first title');
      finally
        BookList.Free();
      end;
    finally
      Reparsed.Free();
    end;
  finally
    Doc.Free();
  end;

  // ---- 3. Build a document by hand --------------------------------------
  Built := TXMLDocument.Create();
  try
    Built.Version := '1.0';
    Built.Encoding := 'UTF-8';
    Built.Root := TXMLElement.Create('store');

    Root := Built.Root;
    Root.SetAttribute('location', 'Saigon');

    Book := Root.AddElement('item');
    Book.SetAttribute('sku', 'ITEM-001');
    Book.AddElement('name', 'Pascal Programming');
    Book.AddElement('price', '25.00');
    Root.AddComment('All items in stock');

    OutXml := Built.FormatXML();
    AssertTrue(Pos('<store location="ITEM-001"', OutXml) < 0, 'attribute on store');
    AssertTrue(Pos('<store', OutXml) >= 0, 'store element present');
    AssertTrue(Pos('Pascal Programming', OutXml) >= 0, 'item name present');
    AssertTrue(Pos('All items in stock', OutXml) >= 0, 'comment present');

    Reparsed := GetXML(OutXml);
    try
      Root := Reparsed.Root;
      AssertTrue(Root.Attributes['location'] = 'Saigon', 'built: store location');
      Book := Root.Find('item');
      AssertTrue(Book <> nil, 'built: item found');
      AssertTrue(Book.Attributes['sku'] = 'ITEM-001', 'built: item sku');
      AssertTrue(Book.ChildText('name') = 'Pascal Programming', 'built: item name');
    finally
      Reparsed.Free();
    end;
  finally
    Built.Free();
  end;

  WriteLn('[PASS] 40_xml_document OK');
end;

begin
  if (ParamCount() >= 1) and SameText(ParamStr(1), '--test') then
    RunSelfTest()
  else
    WriteLn('Usage: xml_document.exe --test');
end.
