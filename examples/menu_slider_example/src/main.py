import flet as ft

from menu_slider import MenuSlider


def main(page: ft.Page):
    page.vertical_alignment = ft.MainAxisAlignment.CENTER
    page.horizontal_alignment = ft.CrossAxisAlignment.CENTER

    page.add(
        MenuSlider(
            tab_names=["Home", "Profile", "Settings", "Really long menu hell no"], height=50, border_radius=25,
            on_change=lambda e: print(f"Selected tab index: {e.data}")
        )
    )


ft.app(main)
