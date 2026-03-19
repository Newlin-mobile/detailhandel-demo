<?php get_header(); ?>

<!-- Hero -->
<section class="hero">
    <div class="site-container">
        <h1>Welkom bij DetailShop</h1>
        <p>Ontdek ons assortiment aan kwaliteitsproducten voor thuis, kantoor en onderweg. Snel geleverd, altijd scherp geprijsd.</p>
        <a href="<?php echo esc_url(get_permalink(wc_get_page_id('shop'))); ?>" class="hero-btn">Bekijk alle producten</a>
    </div>
</section>

<!-- USP Bar -->
<section class="usp-bar">
    <div class="usp-grid">
        <div class="usp-item">
            <div class="usp-icon">&#128666;</div>
            <h4>Gratis verzending</h4>
            <p>Vanaf &euro;50 gratis bezorgd</p>
        </div>
        <div class="usp-item">
            <div class="usp-icon">&#128274;</div>
            <h4>Veilig betalen</h4>
            <p>iDEAL, creditcard & meer</p>
        </div>
        <div class="usp-item">
            <div class="usp-icon">&#128257;</div>
            <h4>30 dagen retour</h4>
            <p>Niet goed? Geld terug!</p>
        </div>
        <div class="usp-item">
            <div class="usp-icon">&#9742;&#65039;</div>
            <h4>Klantenservice</h4>
            <p>Ma-Vr bereikbaar</p>
        </div>
    </div>
</section>

<!-- Featured Products -->
<section class="section">
    <h2 class="section-title">Onze <span>topproducten</span></h2>
    <?php
    echo do_shortcode('[products limit="8" columns="4" orderby="popularity" visibility="featured"]');
    ?>
</section>

<!-- Categories -->
<section class="section" style="background: var(--bg-light);">
    <h2 class="section-title">Shop per <span>categorie</span></h2>
    <div class="categories-grid site-container">
        <?php
        $categories = get_terms([
            'taxonomy'   => 'product_cat',
            'hide_empty' => false,
            'exclude'    => [get_option('default_product_cat')],
            'number'     => 5,
        ]);
        $icons = ['&#127968;', '&#128187;', '&#127869;', '&#128084;', '&#127806;'];
        $i = 0;
        if ($categories && !is_wp_error($categories)) :
            foreach ($categories as $cat) :
                $icon = $icons[$i % count($icons)];
                $link = get_term_link($cat);
                ?>
                <a href="<?php echo esc_url($link); ?>" class="category-card">
                    <div class="cat-icon"><?php echo $icon; ?></div>
                    <h3><?php echo esc_html($cat->name); ?></h3>
                    <p><?php echo esc_html($cat->count); ?> producten</p>
                </a>
                <?php
                $i++;
            endforeach;
        endif;
        ?>
    </div>
</section>

<!-- New Products -->
<section class="section">
    <h2 class="section-title">Nieuw <span>binnen</span></h2>
    <?php
    echo do_shortcode('[recent_products limit="4" columns="4"]');
    ?>
</section>

<!-- Sale Products -->
<section class="section" style="background: var(--bg-light);">
    <h2 class="section-title">Nu in de <span>aanbieding</span></h2>
    <?php
    echo do_shortcode('[sale_products limit="4" columns="4"]');
    ?>
</section>

<?php get_footer(); ?>
