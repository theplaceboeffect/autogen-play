#!/usr/bin/env python3
"""
Simple Playwright test to verify installation
"""
import asyncio
from playwright.async_api import async_playwright

async def test_playwright():
    async with async_playwright() as p:
        # Launch browser
        browser = await p.chromium.launch(headless=True)
        page = await browser.new_page()
        
        # Navigate to a simple page
        await page.goto("https://example.com")
        
        # Get page title
        title = await page.title()
        print(f"✅ Playwright is working! Page title: {title}")
        
        # Close browser
        await browser.close()

if __name__ == "__main__":
    asyncio.run(test_playwright())
