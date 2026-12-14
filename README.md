# SauceDemo UI Test Automation

## Overview
This project contains an automated UI test suite for SauceDemo webshop (https://www.saucedemo.com/).

The tests are implemented using Robot Framework and Browser Library. The suite uses Chromium to interact with the website through a web browser.

## Prerequisites
- Python 3.13 or newer
- Internet connection

## Installation
1. Open a terminal in the project directory.
2. Create a Python virtual environment:
python -m venv .venv

3. Activate the virtual environment:
venv\Scripts\Activate.ps1

4. Install Robot Framework and Browser Library:
python -m pip install --upgrade pip
python -m pip install -r requirements.txt

5. Install the required browser binaries:
rfbrowser install


## Running the Tests
Run the complete test suite using:
robot Main.robot

For test case spesific run, use:
robot --test "Add To Cart and Finish Order" main.robot
Replace the test case name with the one you want to run

If you want to change the user, change the variable used in login keyword.

The tests will run in a visible Chromium browser.

## Test Coverage
Test cases covered in this automation:

## Failed Login 
Test login with user credentials that are locked. Passes if user cannot login

## Add to Cart and Finish Order 
Logs in succesfully, adds backpack and bike light to cart, checks cart and finishes order. Checks that the sum of items matches final order sum. Checks that cart is empty after order is placed, and logs out.

## Add and Remove to cart 
Logs in succesfully, adds T-shirt to cart, removes and checks the t-shirt is not visible in cart. Logs out.

## Add to Cart and Remove in Cart 
Logs in succesfully, and adds Onesie to cart. Checks cart, and removes the onesie in cart view. Checks that Onesie has been removed, and logs out

## Add And Remove To Cart And Check Sum
Logs in succesfully, adds backpack and bike light to cart, adds t-shirt and removes it, adds onesie and removes it in cart view. Finishes order and checks that sum of ordered items match the final total sum. After succesfull order, checks cart is empty and logs out. 

## Checkout With Missing Information 
Logs in succesfully, adds backpack and bike light to cart, checks cart and does checkout. Doesn't add needed information, and verfies that order cannot be completed with all reqired information. After validating each error message appears as it should, adds needed info and finishes the order. Checks cart is empty and logs out.

## Test Results
After execution, Robot Framework generates the following result files in the project directory:
- report.html – Test execution summary.
- log.html – Detailed execution log.
- output.xml – Machine-readable test results.