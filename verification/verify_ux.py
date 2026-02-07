from playwright.sync_api import sync_playwright
import time

def run():
    with sync_playwright() as p:
        browser = p.chromium.launch(headless=True)
        page = browser.new_page(viewport={'width': 1280, 'height': 800})

        # Go to home screen directly if possible, or start from Welcome
        print("Navigating to http://localhost:8080")
        page.goto("http://localhost:8080")

        # Wait for the app to load
        time.sleep(10)

        # Take a screenshot of the Welcome screen
        page.screenshot(path="verification/welcome.png")
        print("Took welcome.png")

        # Try to click 'CONNEXION' to go to Login
        # In Flutter Web, text might not be easily findable if it's CanvasKit
        # But let's try
        try:
            page.get_by_text("CONNEXION").click()
            time.sleep(2)
            page.screenshot(path="verification/login.png")
            print("Took login.png")

            # Click Login button
            page.get_by_role("button", name="LOGIN").click()
            time.sleep(5)
            page.screenshot(path="verification/home.png")
            print("Took home.png")
        except Exception as e:
            print(f"Error navigating: {e}")
            # Fallback: try navigating directly to #/home if it uses hash routing
            page.goto("http://localhost:8080/#/home")
            time.sleep(5)
            page.screenshot(path="verification/home_direct.png")
            print("Took home_direct.png")

        browser.close()

if __name__ == "__main__":
    run()
