function rasterisePDF
    #
    # Rasterize PDF(s) using ImageMagick + Ghostscript
    #
    # Usage:
    #   rasterisePDF file.pdf
    #   rasterisePDF file1.pdf file2.pdf
    #

    if test (count $argv) -eq 0
        echo "Rasterise a PDF" >&2
        echo "Usage: rasterisePDF <pdf_file>" >&2
        return 1
    end

    for input in $argv
        set tmp (mktemp).pdf
        set output (mktemp).pdf

        magick \
            -render \
            -density 600 \
            "$input" \
            "$tmp"

        and gs \
            -sDEVICE=pdfwrite \
            -dCompatibilityLevel=1.4 \
            -dNOPAUSE \
            -dQUIET \
            -dBATCH \
            "-sOutputFile=$output" \
            "$tmp"

        and mv "$output" "$input"

        rm -f "$tmp"

        echo -e "✅ Rasterised $input"
    end
end
