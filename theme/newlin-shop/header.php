<!DOCTYPE html>
<html <?php language_attributes(); ?>>
<head>
    <meta charset="<?php bloginfo('charset'); ?>">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <?php wp_head(); ?>
</head>
<body <?php body_class(); ?>>
<?php wp_body_open(); ?>

<header class="site-header">
    <div class="header-inner">
        <a href="<?php echo esc_url(home_url('/')); ?>" class="site-logo">
            Detail<span>Shop</span>
        </a>

        <button class="mobile-toggle" onclick="document.querySelector('.main-nav').classList.toggle('active')" aria-label="Menu">
            <span></span><span></span><span></span>
        </button>

        <nav class="main-nav">
            <ul>
                <li><a href="<?php echo esc_url(home_url('/')); ?>">Home</a></li>
                <li><a href="<?php echo esc_url(get_permalink(wc_get_page_id('shop'))); ?>">Producten</a></li>
                <li>
                    <a href="<?php echo esc_url(wc_get_cart_url()); ?>" class="cart-link">
                        &#128722; Winkelwagen
                        <span class="cart-count"><?php echo WC()->cart ? WC()->cart->get_cart_contents_count() : 0; ?></span>
                    </a>
                </li>
            </ul>
        </nav>
    </div>
</header>
