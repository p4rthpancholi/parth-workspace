# 🤖 AskDataAI MCP Server

Connect Cursor to AskDataAI for AI-powered data analysis, insights, and natural language querying of your data sources.

## Features

- 💬 Natural language data queries
- 📊 AI-powered data analysis
- 📈 Automated insights generation
- 🔗 Integration with DoorDash data sources

## Prerequisites

- DoorDash VPN connection
- Access to AskDataAI service

---

## Configuration

AskDataAI is a hosted MCP service - no installation required. Just add the URL to your Cursor configuration.

Add the following to your `~/.cursor/mcp.json`:

```json
{
  "mcpServers": {
    "AskDataAI": {
      "url": "https://cybertron-service-gateway-mcp.doordash.team/ask-data-ai/mcp"
    }
  }
}
```

That's it! Restart Cursor and you're ready to use AskDataAI.

---

## Usage Examples

Once configured, interact with AskDataAI naturally:

### Natural Language Queries

> "What were our top 10 selling products last month?"

> "Show me the trend of daily active users over the past quarter"

### Data Analysis

> "Analyze the correlation between delivery time and customer ratings"

> "What insights can you find in our order cancellation data?"

### Reporting

> "Generate a summary report of Q4 sales performance"

> "Compare this month's metrics to the same period last year"

---

## Troubleshooting

### "Connection failed"

1. Ensure you're connected to DoorDash VPN
2. Verify the URL is correct
3. Check if the service is available

### "Unauthorized"

1. Verify you have access to AskDataAI
2. Check with your manager or the data platform team for access

---

## Resources

- Internal: #ask-data-ai on Slack
