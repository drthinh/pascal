{
  Delphi 2010+ Compatibility Facade - System.Zip (TZipFile, TZipReader, TZipWriter)
  Clean-room wrapper over Compression.Zip.
}
unit System.Zip;

interface

uses
  Compression.Zip;

const
  ZIP_STORED = Compression.Zip.ZIP_STORED;
  ZIP_DEFLATED = Compression.Zip.ZIP_DEFLATED;

type
  EZipException = Compression.Zip.EZipError;
  TZipEntry = Compression.Zip.TZipEntry;
  TZipReader = Compression.Zip.TZipReader;
  TZipWriter = Compression.Zip.TZipWriter;

  TZipFile = class
  public
    static procedure ExtractZipFile(const AZipFileName, APath: string);
  end;

implementation

static procedure TZipFile.ExtractZipFile(const AZipFileName, APath: string);
var
  Reader: TZipReader;
begin
  Reader := TZipReader.Create(AZipFileName);
  try
    Reader.ExtractAll(APath);
  finally
    Reader.Free();
  end;
end;

end.
