import ".styles.global.css";
import from ".components.Landing" { Landing }

def:pub app() -> JsxElement {
    return <Landing />;
}

