# First run `npm install -g @playwright/mcp@latest` to install the MCP server.
import asyncio
from autogen_agentchat.agents import AssistantAgent
from autogen_agentchat.ui import Console
from autogen_ext.models.openai import OpenAIChatCompletionClient
from autogen_ext.tools.mcp import McpWorkbench, StdioServerParams


async def main() -> None:
    model_client = OpenAIChatCompletionClient(model="gpt-5-mini")
    server_params = StdioServerParams(
        command="npx",
        args=[
            "@playwright/mcp@latest",
        ],
    )
    async with McpWorkbench(server_params) as mcp:
        agent = AssistantAgent(
            "web_browsing_assistant",
            model_client=model_client,
            workbench=mcp, # For multiple MCP servers, put them in a list.
            model_client_stream=True,
            max_tool_iterations=10rc
        )

        the_task = """
        Go to https://inquiry.withpersona.com/verify?inquiry-template-id=itmpl_PxyNgHiQiZ3CeDKmibzpVKfrNYRX&environment-id=env_q3Xfk8q3BnhcunzXLNDBmMUEJC9P
        Navigate through the form and fill out the fields.
        Take screenshots before and after each step, numbering them consecutively.
        Save the screenshots in the  directory named outputs/[YYYYMMDD_HHMMSS]/screenshot-[nnnn].png
        Take a playwright snapshot into outputs/[YYYYMMDD_HHMMSS]/snapshot-page-[nnnn].png
        """

        await Console(agent.run_stream(task=the_task))


asyncio.run(main())