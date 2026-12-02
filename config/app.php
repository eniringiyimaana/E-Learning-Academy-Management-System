<?php
/**
 * Application configuration.
 * All values here are local by design — the academy runs fully offline.
 */
return [
    'name'      => 'YCBN Career & Leadership Academy',
    'short'     => 'YCBN',
    'org'        => 'Youth Capacity Building Network',
    'org_tagline' => 'Sustainable WASH for All',
    'programme'  => 'Career & Leadership Academy',
    'tagline'   => 'Build your skills · Explore your future · Lead with confidence',
    'email'     => 'info@ycbn.org',
    'phone'     => '+256 756 173 796',
    'phone_2'   => '+256 760 315 494',
    'address'   => 'Kampala, Uganda',
    'timezone'  => 'Africa/Kampala',
    'debug'     => filter_var(env('APP_DEBUG', true), FILTER_VALIDATE_BOOL),
    'locale'    => 'en_US',
    'currency'  => 'UGX',
    'uploads'   => [
        'max_size' => 15 * 1024 * 1024,
        'images'   => ['jpg', 'jpeg', 'png', 'webp', 'gif'],
        'docs'     => ['pdf', 'doc', 'docx', 'ppt', 'pptx', 'txt', 'csv', 'xlsx'],
    ],
    // Password resets work without any external service: an administrator can
    // generate a single-use link. Set mail.enabled to true only when the host's
    // PHP mail() is configured; otherwise users should contact the academy.
    'mail'      => [
        'enabled' => false,
    ],
    'password_reset' => [
        'expire_minutes' => 30,
    ],
    // Live classes use an embedded Jitsi Meet room. Rooms are derived from the
    // session id with a local secret so students and instructors get the same
    // unguessable room name without storing another column.
    'meeting'   => [
        'provider'      => 'jitsi',
        'jitsi_domain'  => env('JITSI_DOMAIN', 'jitsi.riot.im'),
        'jitsi_secret'  => env('JITSI_SECRET', 'ycbn-academy-2026'),
    ],
    // Manual proof payments remain available. Online payments use the sandbox
    // provider offline, or Stripe Checkout when API keys are configured.
    'payments'  => [
        'provider' => env('PAYMENT_PROVIDER', 'sandbox'),
        'currency' => 'UGX',
        'stripe' => [
            'secret_key'     => env('STRIPE_SECRET_KEY', ''),
            'webhook_secret' => env('STRIPE_WEBHOOK_SECRET', ''),
        ],
    ],
    'i18n'      => [
        'default'   => 'en',
        'available' => ['en' => 'English', 'fr' => 'Français', 'sw' => 'Kiswahili'],
    ],
    'security'  => [
        'force_https' => filter_var(env('FORCE_HTTPS', false), FILTER_VALIDATE_BOOL),
    ],
    'tables'    => [
        'per_page' => 15,
    ],
];
