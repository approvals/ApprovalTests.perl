#! perl
use strict;
use warnings FATAL => qw(all);
use version; our $VERSION = qv('v0.0.5_3');

use FindBin::Real qw(Bin);
use Test::Approvals::Namers::DefaultNamer;
use Test::Approvals::Specs qw(describe it run_tests);
use Test::More;

my %paths =
  $^O eq 'MSWin32'
  ? ( dir => 'c:\\tmp', messy_dir => 'c:/tmp/', expected => 'C:\\tmp\\' )
  : ( dir => '/tmp', messy_dir => '/tmp/', expected => '/tmp/' );

describe 'A Namer', sub {
    my $n = Test::Approvals::Namers::DefaultNamer->new(
        directory => $paths{dir},
        name      => 'foo'
    );

    it 'Provides the approved filename', sub {
        my ($spec) = @_;
        is $n->get_approved_file('txt'), "$paths{expected}namer.t.foo.approved.txt",
          $spec;
    };

    it 'Provides the received filename', sub {
        my ($spec) = @_;
        is $n->get_received_file('txt'), "$paths{expected}namer.t.foo.received.txt",
          $spec;
    };

    it 'Cleans the input when necessary', sub {
        my ($spec) = @_;
        my $o = Test::Approvals::Namers::DefaultNamer->new(
            directory => $paths{messy_dir},
            name      => 'foo.'
        );
        is $o->get_received_file('.txt'), "$paths{expected}namer.t.foo.received.txt",
          $spec;
    };

    it 'Uses current script directory by default', sub {
        my ($spec) = @_;
        my $o = Test::Approvals::Namers::DefaultNamer->new( name => $spec );
        is $o->directory, Bin(), $spec;
    };

};

run_tests();
