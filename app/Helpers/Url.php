<?php

declare(strict_types=1);

namespace App\Helpers;

final class Url
{
    public static function to(string $path = '/'): string
    {
        $base = rtrim(str_replace('\\', '/', dirname($_SERVER['SCRIPT_NAME'] ?? '')), '/');
        return ($base === '' ? '' : $base) . '/' . ltrim($path, '/');
    }

    public static function asset(string $path = '/'): string
    {
        $base = rtrim(str_replace('\\', '/', dirname($_SERVER['SCRIPT_NAME'] ?? '')), '/');
        if (str_ends_with($base, '/public')) {
            $base = substr($base, 0, -strlen('/public'));
        }
        $url = ($base === '' ? '' : $base) . '/' . ltrim($path, '/');

        // Fingerprint por data de modificação: garante que navegadores e o
        // service worker peguem a versão nova sempre que o arquivo mudar.
        $file = dirname(__DIR__, 2) . '/' . ltrim($path, '/');
        if (is_file($file)) {
            $url .= '?v=' . filemtime($file);
        }

        return $url;
    }
}
