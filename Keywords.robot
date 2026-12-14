*** Keywords ***
Login
    New Browser    chromium    headless=false
    New Page    ${URL} 
    Fill Text    id=user-name    ${STANDARD_USER}
    Fill Text    id=password    ${PASSWORD}
    Click    id=login-button

Login Fail
    New Browser    chromium    headless=false
    New Page    ${URL} 
    Fill Text    id=user-name    ${LOCKED_USER}
    Fill Text    id=password    ${PASSWORD}
    Click    id=login-button
    Wait For Elements State    text=${ERROR_TEXT}     visible

Add to Cart And Remove TestAllThings TShirt
    Click    text=Test.allTheThings() T-Shirt (Red)
    Click    css=[data-test="add-to-cart"]
    Wait For Condition    Text    id=remove   contains    Remove
    Click    id=remove
    Click    css=[data-test="back-to-products"]

Check Cart
    Click    css=.shopping_cart_link
    Wait For Elements State    text=${BACKPACK}    visible
    Wait For Elements State    text=${BIKE_LIGHT}    visible

Check Cart for No T-shirt
    Click    css=.shopping_cart_link
    Get Text    body    not contains    Test.allTheThings() T-Shirt (Red)
    Click    css=[data-test="continue-shopping"]

Check Cart and Remove Onesie
    Click    css=.shopping_cart_link
    Wait For Elements State    text=${ONESIE}    visible
    Click    id=remove-sauce-labs-onesie
    Get Text    body    not contains    ${ONESIE} 

Checkout
    Click    id=checkout
    Fill Text    id=first-name    ${FIRST_NAME} 
    Fill Text    id=last-name    ${LAST_NAME}
    Fill Text    id=postal-code    ${POSTAL_CODE} 

Checkout Without Information
    Click    id=checkout
    Click    id=continue
    Wait For Elements State    text=Error: First Name is required    visible
    Fill Text    id=first-name    ${FIRST_NAME} 
    Click    id=continue
    Wait For Elements State    text=Error: Last Name is required    visible
    Fill Text    id=last-name    ${LAST_NAME}
    Click    id=continue
    Wait For Elements State    text=Error: Postal Code is required    visible
    Fill Text    id=postal-code    ${POSTAL_CODE} 

Continue With Checkout
    [Arguments]    ${BACKPACK_DEC}    ${BIKELIGHT_DEC}
    Click    id=continue
    Wait For Elements State    text=${BACKPACK}    visible
    Wait For Elements State    text=${BIKE_LIGHT}    visible
    ${TOTAL}=    Get Text    css=.summary_subtotal_label
    ${CLEAN_TOTAL}=    Evaluate    $TOTAL.replace('Item total:', '').replace('$', '').strip()
    ${TOTAL_DEC}=    Evaluate    decimal.Decimal($CLEAN_TOTAL)    modules=decimal
    ${SUM}=    Evaluate    $BACKPACK_DEC + $BIKELIGHT_DEC
    Should Be Equal    ${SUM}    ${TOTAL_DEC}

Finish Checkout
    Click    id=finish
    Wait For Elements State    text=${THANKYOU}     visible
    Click    css=[data-test="back-to-products"]

Check Cart For Empty
    Click    css=.shopping_cart_link
    Get Text    body    not contains    ${BACKPACK} 
    Get Text    body    not contains    ${BIKE_LIGHT}
    Click    css=[data-test="continue-shopping"]

Logout
    Click    id=react-burger-menu-btn
    Click    id=logout_sidebar_link
    Wait For Elements State    id=user-name   visible

Add Product To Cart
    [Arguments]    ${PRODUCT_NAME}

    Click    text=${PRODUCT_NAME}

    # Verify that the correct product page is opened
    Wait For Elements State    css=[data-test="inventory-item-name"]    visible
    ${ACTUAL_NAME}=    Get Text    css=[data-test="inventory-item-name"]
    Should Be Equal    ${ACTUAL_NAME}    ${PRODUCT_NAME}

    # Verify that the product description is visible
    Wait For Elements State    css=[data-test="inventory-item-desc"]    visible

    # Get and convert product price
    ${PRICE}=    Get Text    css=.inventory_details_price
    ${PRICE_DEC}=    Evaluate    decimal.Decimal($PRICE.replace('$', ''))    modules=decimal

    # Add product to cart
    Click    css=[data-test="add-to-cart"]
    Wait For Elements State    id=remove    visible

    Click    css=[data-test="back-to-products"]

    RETURN    ${PRICE_DEC}