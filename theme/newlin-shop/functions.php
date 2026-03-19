<?php
/**
 * Newlin Shop - Theme Functions
 */

// Theme setup
function newlin_shop_setup() {
    add_theme_support('title-tag');
    add_theme_support('post-thumbnails');
    add_theme_support('woocommerce');
    add_theme_support('wc-product-gallery-zoom');
    add_theme_support('wc-product-gallery-lightbox');
    add_theme_support('wc-product-gallery-slider');
    add_theme_support('custom-logo');
    add_theme_support('html5', ['search-form', 'comment-form', 'comment-list', 'gallery', 'caption']);

    register_nav_menus([
        'primary' => 'Hoofdmenu',
        'footer'  => 'Footer Menu',
    ]);
}
add_action('after_setup_theme', 'newlin_shop_setup');

// Enqueue styles
function newlin_shop_scripts() {
    wp_enqueue_style('newlin-shop-style', get_stylesheet_uri(), [], '1.0.0');
}
add_action('wp_enqueue_scripts', 'newlin_shop_scripts');

// Remove default WooCommerce wrappers
remove_action('woocommerce_before_main_content', 'woocommerce_output_content_wrapper', 10);
remove_action('woocommerce_after_main_content', 'woocommerce_output_content_wrapper_end', 10);

function newlin_wc_wrapper_start() {
    echo '<div class="site-container">';
}
function newlin_wc_wrapper_end() {
    echo '</div>';
}
add_action('woocommerce_before_main_content', 'newlin_wc_wrapper_start', 10);
add_action('woocommerce_after_main_content', 'newlin_wc_wrapper_end', 10);

// Cart fragment for AJAX cart count
function newlin_cart_count_fragment($fragments) {
    ob_start();
    ?>
    <span class="cart-count"><?php echo WC()->cart->get_cart_contents_count(); ?></span>
    <?php
    $fragments['.cart-count'] = ob_get_clean();
    return $fragments;
}
add_filter('woocommerce_add_to_cart_fragments', 'newlin_cart_count_fragment');

// Change number of products per page
function newlin_products_per_page() {
    return 12;
}
add_filter('loop_shop_per_page', 'newlin_products_per_page');

// Disable sidebar on WooCommerce pages
function newlin_remove_sidebar() {
    if (is_woocommerce() || is_cart() || is_checkout()) {
        remove_action('woocommerce_sidebar', 'woocommerce_get_sidebar', 10);
    }
}
add_action('wp', 'newlin_remove_sidebar');

// Add body classes
function newlin_body_classes($classes) {
    if (is_front_page()) {
        $classes[] = 'front-page';
    }
    return $classes;
}
add_filter('body_class', 'newlin_body_classes');
