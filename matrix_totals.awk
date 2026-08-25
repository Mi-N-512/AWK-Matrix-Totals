# Summarize each row and column in a comma-separated numeric matrix.
BEGIN {
    FS = ","
    row_count = 0
    grand_total = 0
}

{
    row_count++
    row_sum = 0

    for (i = 1; i <= NF; i++) {
        row_sum += $i
        column_sums[i] += $i

        if (i > max_columns) {
            max_columns = i
        }
    }

    print "Total for row " row_count ": " row_sum
    grand_total += row_sum
}

END {
    print "========================="
    print "Matrix totals"
    print "========================="

    for (i = 1; i <= max_columns; i++) {
        print "Total for column " i ": " column_sums[i]
    }

    print "Total for entire matrix: " grand_total
}
