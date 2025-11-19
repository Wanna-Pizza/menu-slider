from enum import Enum
from typing import Any, Optional, List, Union

from flet.core.constrained_control import ConstrainedControl
from flet.core.control import Control, OptionalNumber
from flet.core.ref import Ref
from flet.core.types import ResponsiveNumber, OptionalControlEventCallable

class MenuSlider(ConstrainedControl):
    """
    MenuSlider Control - A draggable menu slider with animated transitions.
    
    Example:
    """

    def __init__(
        self,
        #
        # ConstrainedControl
        #
        ref=None,
        key=None,
        width: OptionalNumber = None,
        height: OptionalNumber = None,
        left: OptionalNumber = None,
        top: OptionalNumber = None,
        right: OptionalNumber = None,
        bottom: OptionalNumber = None,
        expand: Union[None, bool, int] = None,
        expand_loose: Optional[bool] = None,
        col: Optional[dict] = None,
        opacity: OptionalNumber = None,
        rotate: Optional[dict] = None,
        scale: Optional[dict] = None,
        offset: Optional[dict] = None,
        aspect_ratio: OptionalNumber = None,
        animate_opacity: Optional[dict] = None,
        animate_size: Optional[dict] = None,
        animate_position: Optional[dict] = None,
        animate_rotation: Optional[dict] = None,
        animate_scale: Optional[dict] = None,
        animate_offset: Optional[dict] = None,
        on_animation_end=None,
        tooltip: Optional[str] = None,
        badge: Optional[dict] = None,
        visible: Optional[bool] = None,
        disabled: Optional[bool] = None,
        data: Any = None,
        rtl: Optional[bool] = None,
        #
        # MenuSlider specific
        #
        tab_names: Optional[List[str]] = None,
        border_radius: OptionalNumber = None,
        on_change: OptionalControlEventCallable = None,
    ):
        ConstrainedControl.__init__(
            self,
            ref=ref,
            key=key,
            width=width,
            height=height,
            left=left,
            top=top,
            right=right,
            bottom=bottom,
            expand=expand,
            expand_loose=expand_loose,
            col=col,
            opacity=opacity,
            rotate=rotate,
            scale=scale,
            offset=offset,
            aspect_ratio=aspect_ratio,
            animate_opacity=animate_opacity,
            animate_size=animate_size,
            animate_position=animate_position,
            animate_rotation=animate_rotation,
            animate_scale=animate_scale,
            animate_offset=animate_offset,
            on_animation_end=on_animation_end,
            tooltip=tooltip,
            badge=badge,
            visible=visible,
            disabled=disabled,
            data=data,
            rtl=rtl,
        )

        # Initialize private attributes
        self.__tab_names = None
        self.__border_radius = None

        # Set properties through setters
        self.tab_names = tab_names
        self.border_radius = border_radius
        self.on_change = on_change

    def _get_control_name(self):
        return "menu_slider"

    def before_update(self):
        super().before_update()
        self._set_attr_json("tabNames", self.__tab_names)

    # tab_names
    @property
    def tab_names(self) -> Optional[List[str]]:
        """
        List of tab names to display in the menu slider.
        """
        return self.__tab_names

    @tab_names.setter
    def tab_names(self, value: Optional[List[str]]):
        self.__tab_names = value if value is not None else []

    # border_radius
    @property
    def border_radius(self) -> OptionalNumber:
        """
        The border radius of the menu slider.
        """
        return self.__border_radius

    @border_radius.setter
    def border_radius(self, value: OptionalNumber):
        self.__border_radius = value
        self._set_attr("borderRadius", value)

    # Event handlers
    @property
    def on_change(self) -> OptionalControlEventCallable:
        """
        Event handler called when the selected tab changes.
        """
        return self._get_event_handler("change")

    @on_change.setter
    def on_change(self, handler: OptionalControlEventCallable):
        self._add_event_handler("change", handler)
