; del-srt.pb - SRT line renumbering tool
filename.s = OpenFileRequester("Открыть SRT файл", "", "SRT files (*.srt)|*.srt", 0)
If filename.s
  f.i = ReadFile(#PB_Any, filename)
  If f
    Dim buf.s(10000)
    cnt.i = 0
    While Eof(f) = 0
      buf(cnt) = Trim(ReadString(f, #PB_UTF8))
      cnt + 1
    Wend
    CloseFile(f)

    out.s = GetFilePart(filename) + "_renum.srt"
    fo.i = CreateFile(#PB_Any, out)
    If fo
      idx.i = 1 : i.i = 0
      While i < cnt
        While buf(i) = "" And i < cnt : i + 1 : Wend
        If i >= cnt : Break : EndIf
        WriteLine(fo, Str(idx))
        idx + 1
        If i < cnt : WriteLine(fo, buf(i)) : i + 1 : EndIf
        While i < cnt And buf(i) <> ""
          WriteLine(fo, buf(i))
          i + 1
        Wend
        If i < cnt And buf(i) = "" : i + 1 : EndIf
      Wend
      CloseFile(fo)
      MessageRequester("Готово", "Файл сохранен: " + out)
    EndIf
  EndIf
EndIf
