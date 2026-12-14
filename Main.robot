*** Settings ***
Library    Browser
Test Teardown    Close Browser
Resource    Keywords.robot
Resource    Variables.robot

*** Test Cases ***
Failed Login
    Login Fail

Add To Cart and Finish Order
    Login
    ${BACKPACK_DEC}=    Add Product To Cart    ${BACKPACK}
    ${BIKELIGHT_DEC}=    Add Product To Cart    ${BIKE_LIGHT}
    Check Cart
    Checkout
    Continue With Checkout    ${BACKPACK_DEC}    ${BIKELIGHT_DEC}
    Finish Checkout
    Check Cart For Empty
    Logout

Add And Remove To Cart
    Login
    Add to Cart And Remove TestAllThings TShirt
    Check Cart for No T-shirt
    Logout

Add To Cart and Remove In Cart
    Login
    ${ONESIE_DEC}=    Add Product To Cart    ${ONESIE}
    Check Cart and Remove Onesie
    Logout

Add And Remove To Cart And Check Sum
    Login
    ${BACKPACK_DEC}=    Add Product To Cart    ${BACKPACK}
    ${BIKELIGHT_DEC}=    Add Product To Cart    ${BIKE_LIGHT}
    Add to Cart And Remove TestAllThings TShirt
    Check Cart for No T-shirt
    ${ONESIE_DEC}=    Add Product To Cart    ${ONESIE}
    Check Cart and Remove Onesie
    Check Cart
    Checkout
    Continue With Checkout    ${BACKPACK_DEC}    ${BIKELIGHT_DEC}
    Finish Checkout
    Check Cart For Empty
    Logout

Checkout With Missing Information
    Login
    ${BACKPACK_DEC}=    Add Product To Cart    ${BACKPACK}
    ${BIKELIGHT_DEC}=    Add Product To Cart    ${BIKE_LIGHT}
    Check Cart
    Checkout Without Information
    Continue With Checkout    ${BACKPACK_DEC}    ${BIKELIGHT_DEC}
    Finish Checkout
    Check Cart For Empty
    Logout


