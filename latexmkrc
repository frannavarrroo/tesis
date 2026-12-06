$pdf_mode = 1;
$pdflatex = 'pdflatex -shell-escape %O %S';

# Generate glossaries and acronyms with makeglossaries/xindy.
add_cus_dep( 'acn', 'acr', 0, 'makeglossaries' );
add_cus_dep( 'glo', 'gls', 0, 'makeglossaries' );
$clean_ext .= " acr acn alg glo gls glg xdy";

sub makeglossaries {
    my ($base_name, $path) = fileparse($_[0]);
    my @args = ( '-d', $path, $base_name );
    unshift @args, '-q' if $silent;
    return system 'makeglossaries', @args;
}

# Generate PDFs for the graphviz package.
push @file_not_found, 'runsystem\(dot -Tpdf -o ([^ ]+) ';
add_cus_dep( 'dot', 'pdf', 0, 'dottopdf' );

sub dottopdf {
    return system 'dot', '-Tpdf', '-o', "$_[0].pdf", "$_[0].dot";
}

# Avoid unnecessary reruns caused by minted cache metadata in the aux file.
$hash_calc_ignore_pattern{aux} =
    '^\\\\gdef\\\\minted@oldcachelist\{,' .
    '|^\s*default\.pygstyle,' .
    '|^\s*[[:xdigit:]]+\.pygtex';
