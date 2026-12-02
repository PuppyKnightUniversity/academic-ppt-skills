-- Export a PPTX to PDF using native Microsoft PowerPoint on macOS
-- and optionally read back speaker notes from sample slide numbers.
-- Usage:
--   osascript export_ppt_pdf.applescript /abs/path/deck.pptx /abs/path/preview.pdf [1,5,10]

on run argv
    if (count of argv) < 2 then
        error "Usage: osascript export_ppt_pdf.applescript <input.pptx> <output.pdf> [sample_slides_csv]"
    end if

    set pptPosix to item 1 of argv
    set pdfPosix to item 2 of argv
    set sampleCsv to ""
    if (count of argv) >= 3 then
        set sampleCsv to item 3 of argv
    end if

    set pptPath to POSIX file pptPosix
    set pdfPath to POSIX file pdfPosix
    set resTxt to ""

    tell application "Microsoft PowerPoint"
        open pptPath
        set pres to active presentation
        set nSlides to count of slides of pres
        set resTxt to "Slides=" & nSlides

        if sampleCsv is not "" then
            set oldDelims to AppleScript's text item delimiters
            set AppleScript's text item delimiters to ","
            set slideNums to text items of sampleCsv
            set AppleScript's text item delimiters to oldDelims
            repeat with numStr in slideNums
                set sIdx to (numStr as integer)
                if sIdx ≥ 1 and sIdx ≤ nSlides then
                    try
                        set noteTxt to content of text range of text frame of shape 2 of notes page of slide sIdx of pres
                    on error
                        set noteTxt to "(no notes)"
                    end try
                    set resTxt to resTxt & linefeed & "---P" & sIdx & "---" & linefeed & noteTxt
                end if
            end repeat
        end if

        save pres in pdfPath as save as PDF
        close pres saving no
    end tell

    return resTxt
end run
