# Locators
Locators are points attached to bones. The game uses these to position things that aren't part of the model, such as items and effects. For how locators fit into the rest of the model, see [Model Structure](Model-Structure).

## The Locator Inspector
- **General** - The locator's name, and the parent bone it's attached to.
- **Transform** - The locator's position, rotation and scale relative to the parent bone.

## Viewing Locators
Locators can be shown in the viewport using the locators button in the viewport toolbar:
- **Hidden** - Locators aren't shown.
- **On Top** - Locators are drawn over the model.
- **In Scene** - Locators are hidden behind the model.

The focused locator is highlighted. Play an animation to check that a locator is attached to a bone the way you expect. See [Animation Previewing](Animation-Previewing).

## Locator Order
The game uses locators by index in the order that they appear in the list. For example, if the weapon locator is the first one, the game will access it by index `0`. For example:

```js
weapon_locator=0
weapon_shoot_locator=3
shadow_locators=4,5
hand_locators=0,1
```

## Adding a Locator
To add a new locator, use `New Locator` to create blank locator, `Import Locator...` to import from a `*.bloc` file and `Duplicate Locator` to copy it to a new slot.

You can also drag and drop `*.bloc` files onto the model window.

## Removing a Locator
Right-click a locator and choose `Remove Locator`. See [Locator Order](#locator-order).

## Replacing a Locator
Right-click a locator and choose `Replace Locator...`, or drag and drop a `*.bloc` file onto the inspector.

## Reloading a Locator
Right-click a locator and choose `Reload Locator` to load the file it was last imported, exported or replaced from.

## Exporting a Locator
Right-click a locator and choose `Export Locator...` to save it as a `*.bloc` file. To export multiple at once, select and export them together, or use `Export All Locators...` from the Locators list's context menu.

## Moving Locators Between Models
A `*.bloc` file stores the name of the bone the locator was attached to. When you import it into another model, it's attached to the bone with the same name or to the same index. Check the parent bone to make sure it's attached to a bone.