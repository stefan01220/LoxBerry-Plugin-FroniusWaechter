<?php
/* Angaben fuer den Healthcheck (bin/healthcheck, gesund.php). */
return array(
    'name' => 'Fronius-Wächter',
    'bibliothek' => 'html/frw_lib.php',
    'lage' => 'frw_gesund_lage',
    'takt' => array('cron.01min'),
    'konfig' => array('froniuswaechter.json' => '.backup.json'),
);
