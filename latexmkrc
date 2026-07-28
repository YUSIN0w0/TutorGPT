BEGIN {
    $ENV{PATH} = "/Library/TeX/texbin:/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:"
        . ($ENV{PATH} // '');
}

use Cwd qw(abs_path);
use File::Basename qw(dirname);

sub target_tex_from_argv {
    foreach my $arg (@ARGV) {
        next if $arg =~ /^-/;
        next if $arg eq '';
        return $arg if $arg =~ /\.(tex|ltx)$/i;
    }
    return '';
}

sub absolute_path_from_cwd {
    my ($path) = @_;
    return '' if !defined($path) || $path eq '';
    return abs_path($path) || $path if $path =~ m{^/};
    my $cwd = abs_path('.');
    return abs_path("$cwd/$path") || "$cwd/$path";
}

sub find_project_root {
    my ($target_tex) = @_;
    my @starts = ();

    if (defined($target_tex) && $target_tex ne '') {
        my $target_abs = absolute_path_from_cwd($target_tex);
        push @starts, dirname($target_abs) if $target_abs ne '';
    }

    push @starts, abs_path('.');
    push @starts, dirname(abs_path(__FILE__));

    foreach my $start (@starts) {
        next if !defined($start) || $start eq '';
        my $dir = $start;
        while ($dir ne dirname($dir)) {
            return $dir if -f "$dir/latexmkrc" && -d "$dir/files";
            $dir = dirname($dir);
        }
    }
    return abs_path('.');
}

my $target_tex = target_tex_from_argv();
my $project_root = find_project_root($target_tex);
my $default_aux_dir = "$project_root/build/latex-build";
my $default_out_dir = "$project_root/files";
$do_cd = 1;

if ($target_tex ne '') {
    my $target_abs = absolute_path_from_cwd($target_tex);

    my $source_dir = dirname($target_abs);
    my $relative_source_dir = '.';
    if ($source_dir ne $project_root) {
        $relative_source_dir = $source_dir;
        $relative_source_dir =~ s{^\Q$project_root/\E}{};
    }

    $out_dir = $source_dir;
    if ($relative_source_dir eq '.') {
        $aux_dir = $default_aux_dir;
    } else {
        $aux_dir = "$default_aux_dir/$relative_source_dir";
    }
} else {
    $out_dir = $default_out_dir;
    $aux_dir = $default_aux_dir;
}

$clean_ext .= ' synctex.gz xdv run.xml bcf';

my $uccgeo_root = $project_root;
my $geom_script = "$uccgeo_root/geometry/generate_dgy_figure_data.py";
my $geom_spec = "$uccgeo_root/geometry/dgy_figure_specs.py";

if (-f $geom_script && -f $geom_spec) {
  my $python = -x '/usr/bin/python3' ? '/usr/bin/python3' : 'python3';
  my $status = system($python, $geom_script);
  if ($status != 0) {
    die "Failed to refresh geometry/generated/dgy_figure_data.tex via $geom_script\n";
  }
}
