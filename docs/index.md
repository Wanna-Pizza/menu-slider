# Introduction

MenuSlider for Flet.

## Examples

```
import flet as ft

from menu_slider import MenuSlider


def main(page: ft.Page):
    page.vertical_alignment = ft.MainAxisAlignment.CENTER
    page.horizontal_alignment = ft.CrossAxisAlignment.CENTER

    page.add(

                ft.Container(height=150, width=300, alignment = ft.alignment.center, bgcolor=ft.Colors.PURPLE_200, content=MenuSlider(
                    tooltip="My new MenuSlider Control tooltip",
                    value = "My new MenuSlider Flet Control", 
                ),),

    )


ft.app(main)
```

## Classes

[MenuSlider](MenuSlider.md)


