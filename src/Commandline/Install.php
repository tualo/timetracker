<?php

namespace Tualo\Office\Timetracker\Commandline;

use Tualo\Office\Basic\CommandLineInstallSQL;
use Tualo\Office\Basic\ICommandline;

class Install extends CommandLineInstallSQL implements ICommandline
{
    public static $shortName = 'timetracker';
    public static $files = [
        'zeiterfassung' => 'setup zeiterfassung',
        'mitarbeiter_ersatz' => 'setup mitarbeiter_ersatz',
        'view_readtable_mitarbeiter' => 'setup view_readtable_mitarbeiter',
        'view_tualo_job_timetracker' => 'setup view_tualo_job_timetracker',
        'view_tualo_job_calculation_timetracker' => 'setup view_tualo_job_calculation_timetracker',
    ];

    public static function getDir(): string
    {
        return dirname(__DIR__);
    }

    public static function exitOnError(): bool
    {
        return true;
    }
}
