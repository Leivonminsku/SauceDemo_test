# Few words on test design

The Swag labs website is a webshop, where logged in users can order all kinds of gear. 

Key features are login in, adding items to cart, removing items from cart, checkout and finishing the order. Main risks are that items are not really removed from cart after clicking 'remove', or the cart doesn't get empty after order has been placed. I also noted one risk being if order can be made without proper information on the person making the order. 

Sorting the items, browsing through them in different formats, etc are important features, but I decided to leave them out of my automation suite. As a passionate online shopper, it is crucial to me that if I add things to cart and remove them they actually get removed, and doesn't accidentally end up in the final order. Or that I somehow manage to finish the order without giving all proper information, and then my order never finds me. And is causing also the shopkeeper lots of extra work, when trying to figure out where the person making the order lives.

My test suite tries to tackle these things, and to verify the order can be done normally and safely. This test suite can be used for example as a smoke test after new versions are published, or as a regression test set in production. Time given to this assignment was 2 hours, and I wanted to respect that limit, and develop the best possible value bringing automation I can in that given timen. 