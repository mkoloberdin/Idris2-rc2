module UTF8

%default total

||| Number of bytes claimed by a UTF-8 lead byte in the rc2 decoder.
||| Shortest-form and scalar checks occur after the sequence is read.
%export "C:idris2rc2_utf8LeadWidth"
leadWidth : Bits8 -> Bits8
leadWidth byte =
  if byte < 128 then 1
  else if byte < 192 then 0
  else if byte < 224 then 2
  else if byte < 240 then 3
  else if byte < 245 then 4
  else 0

||| A continuation has the two-bit prefix 10.
%export "C:idris2rc2_utf8IsContinuation"
continuation : Bits8 -> Bits8
continuation byte =
  if byte < 128 then 0 else if byte < 192 then 1 else 0

main : IO ()
main = pure ()
