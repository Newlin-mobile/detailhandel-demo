#!/bin/bash
# ============================================
# Newlin Shop - WooCommerce Setup Script
# Run via: docker compose run --rm wpcli sh /var/www/html/setup/setup.sh
# ============================================

set -e

echo "⏳ Wachten op database..."
sleep 10

echo "📦 WordPress installeren..."
wp core install \
    --url="http://localhost:8080" \
    --title="DetailShop" \
    --admin_user=admin \
    --admin_password=admin \
    --admin_email=admin@detailshop.nl \
    --skip-email

echo "🇳🇱 Nederlandse taal instellen..."
wp language core install nl_NL
wp site switch-language nl_NL

echo "🔌 WooCommerce installeren en activeren..."
wp plugin install woocommerce --activate

echo "🎨 Newlin Shop thema activeren..."
wp theme activate newlin-shop

echo "📄 WooCommerce pagina's aanmaken..."
wp wc --user=admin tool run install_pages

echo "⚙️ WooCommerce instellingen..."
wp option update woocommerce_currency 'EUR'
wp option update woocommerce_currency_pos 'left_space'
wp option update woocommerce_price_thousand_sep '.'
wp option update woocommerce_price_decimal_sep ','
wp option update woocommerce_default_country 'NL'
wp option update woocommerce_allowed_countries 'specific'
wp option update woocommerce_specific_allowed_countries --format=json '["NL","BE","DE"]'
wp option update woocommerce_calc_taxes 'no'
wp option update woocommerce_enable_coupons 'yes'
wp option update woocommerce_enable_guest_checkout 'yes'
wp option update woocommerce_ship_to_countries 'specific'
wp option update woocommerce_specific_ship_to_countries --format=json '["NL","BE","DE"]'

# Set homepage to front page
wp option update show_on_front 'page'
FRONT_PAGE_ID=$(wp post list --post_type=page --name='sample-page' --field=ID 2>/dev/null || echo "")
if [ -z "$FRONT_PAGE_ID" ]; then
    FRONT_PAGE_ID=$(wp post create --post_type=page --post_title='Home' --post_status=publish --porcelain)
fi
wp option update page_on_front "$FRONT_PAGE_ID"

SHOP_PAGE_ID=$(wp option get woocommerce_shop_page_id)
wp option update page_for_posts "$SHOP_PAGE_ID"

echo "🏷️ Categorieën aanmaken..."
wp wc --user=admin product_cat create --name="Huishouden" --slug="huishouden" 2>/dev/null || true
wp wc --user=admin product_cat create --name="Elektronica" --slug="elektronica" 2>/dev/null || true
wp wc --user=admin product_cat create --name="Keuken" --slug="keuken" 2>/dev/null || true
wp wc --user=admin product_cat create --name="Kantoor" --slug="kantoor" 2>/dev/null || true
wp wc --user=admin product_cat create --name="Tuin & Buiten" --slug="tuin-buiten" 2>/dev/null || true

echo "🛍️ Producten aanmaken..."

# Helper function
create_product() {
    local name="$1"
    local price="$2"
    local sale="$3"
    local cat="$4"
    local desc="$5"
    local featured="$6"
    local sku="$7"

    local args="--name=\"$name\" --type=simple --regular_price=\"$price\" --description=\"$desc\" --short_description=\"$desc\" --status=publish --manage_stock=true --stock_quantity=50 --sku=\"$sku\""

    if [ -n "$sale" ] && [ "$sale" != "0" ]; then
        args="$args --sale_price=\"$sale\""
    fi

    if [ "$featured" = "true" ]; then
        args="$args --featured=true"
    fi

    eval "wp wc --user=admin product create $args" 2>/dev/null

    # Assign category
    if [ -n "$cat" ]; then
        local product_id=$(wp post list --post_type=product --name="$(echo "$name" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')" --field=ID 2>/dev/null | head -1)
        if [ -n "$product_id" ]; then
            wp post term set "$product_id" product_cat "$cat" 2>/dev/null || true
        fi
    fi
}

# Huishouden
create_product "Luxe Handdoekenset 6-delig" "34.95" "29.95" "huishouden" "Premium katoenen handdoekenset in diverse kleuren. Zacht, absorberend en duurzaam. Set van 6 stuks." "true" "HS-001"
create_product "LED Tafellamp Dimbaar" "49.95" "0" "huishouden" "Moderne LED tafellamp met dimfunctie en USB-oplaadpoort. Perfect voor op het bureau of nachtkastje." "true" "HS-002"
create_product "Opbergmanden Set Bamboe" "24.95" "19.95" "huishouden" "Stijlvolle opbergmanden van duurzaam bamboe. Set van 3 in verschillende maten." "false" "HS-003"

# Elektronica
create_product "Bluetooth Speaker Waterproof" "59.95" "0" "elektronica" "Draagbare Bluetooth speaker met 360° geluid. Waterdicht (IPX7), 12 uur batterijduur." "true" "EL-001"
create_product "Draadloze Oordopjes Pro" "79.95" "64.95" "elektronica" "True wireless oordopjes met noise cancelling. Inclusief oplaadcase, tot 24 uur luistertijd." "true" "EL-002"
create_product "USB-C Hub 7-in-1" "39.95" "0" "elektronica" "Compacte USB-C hub met HDMI, 2x USB-A, SD-kaartlezer, en USB-C PD doorvoer." "false" "EL-003"

# Keuken
create_product "RVS Messenset 5-delig" "69.95" "54.95" "keuken" "Professionele messenset van Duits RVS. Inclusief koksmes, broodmes, santoku, schilmes en messenblok." "true" "KE-001"
create_product "Glazen Voorraadpotten Set" "29.95" "0" "keuken" "Luchtdichte voorraadpotten van borosilicaat glas met bamboe deksel. Set van 5 stuks." "false" "KE-002"
create_product "Digitale Keukenweegschaal" "19.95" "14.95" "keuken" "Nauwkeurige digitale weegschaal tot 5kg. Sleek design met LCD-scherm en tarra-functie." "false" "KE-003"

# Kantoor
create_product "Ergonomisch Bureaukussen" "44.95" "0" "kantoor" "Memory foam zitkussen voor optimaal zitcomfort. Verbetert je houding en vermindert rugklachten." "true" "KA-001"
create_product "Bamboe Monitor Standaard" "34.95" "29.95" "kantoor" "Verhoog je monitor naar ooghoogte. Met handige opbergvakken voor pennen en accessoires." "false" "KA-002"
create_product "Notitieboek A5 Leer" "16.95" "0" "kantoor" "Luxe notitieboek met zachte leren cover. 200 pagina's crèmekleurig papier, gelinieerd." "false" "KA-003"

# Tuin & Buiten
create_product "Solar Tuinverlichting 8-pack" "39.95" "32.95" "tuin-buiten" "LED tuinlampen op zonne-energie. Automatisch aan bij schemering. Set van 8 stuks." "true" "TB-001"
create_product "Opvouwbare Picknickdeken XL" "27.95" "0" "tuin-buiten" "Extra grote picknickdeken (200x150cm) met waterafstotende onderkant. Makkelijk op te vouwen." "false" "TB-002"

echo "🔄 Permalinks herschrijven..."
wp rewrite structure '/%postname%/'
wp rewrite flush

echo "🗑️ Standaard content opruimen..."
wp post delete 1 --force 2>/dev/null || true
wp post delete 2 --force 2>/dev/null || true
wp plugin delete akismet hello 2>/dev/null || true

echo "✅ Setup compleet!"
echo ""
echo "🌐 Shop: http://localhost:8080"
echo "🔧 Admin: http://localhost:8080/wp-admin (admin/admin)"
echo ""
