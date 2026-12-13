import QtQuick
import qs.Common
import qs.Modules.Plugins
import qs.Services
import qs.Widgets

PluginComponent {
    id: root

    layerNamespacePlugin: "weekday-clock"
    pillClickAction: (x, y, width, section, screen) => {
        PopoutService.toggleDankDash(0, x, y, width, section, screen);
    }

    horizontalBarPill: Component {
        ClockContent {
            fontSize: root.textSize
        }
    }

    verticalBarPill: Component {
        ClockContent {
            vertical: true
            availableWidth: root.widgetThickness
            fontSize: root.textSize
            dateColor: Theme.primary

            function stackedDate() {
                const weekday = date.toLocaleDateString(locale, "ddd").slice(0, 2);
                return [pad(date.getDate()), weekday];
            }
        }
    }
}
