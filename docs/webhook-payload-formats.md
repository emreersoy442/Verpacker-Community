# Webhook Notification Payload Formats

If you use VerPacker's webhook notifications (Microsoft Teams, Slack, or
generic HTTP), this document describes the payload formats your receiving
endpoint should expect. This is useful if you're building a custom
integration with the "Generic" webhook type.

## Microsoft Teams (MessageCard format)

```json
{
  "@type": "MessageCard",
  "@context": "http://schema.org/extensions",
  "themeColor": "0076D7",
  "summary": "VerPacker: <notification title>",
  "sections": [
    {
      "activityTitle": "<notification title>",
      "activityText": "<notification body>"
    }
  ]
}
```

## Slack (Incoming Webhook format)

```json
{
  "text": "*VerPacker: <notification title>*\n<notification body>"
}
```

## Generic HTTP

```json
{
  "title": "<notification title>",
  "body": "<notification body>",
  "source": "verpacker",
  "timestamp": "2026-06-12T10:00:00.000Z"
}
```

## Example notification titles and bodies

| Event | Title example | Body example |
|---|---|---|
| New version detected (approval required) | "Approval required: Google Chrome 125.0.6422.60" | "A new version of Google Chrome is available (124.0.6367.78 -> 125.0.6422.60). Review and approve in the Approvals page." |
| Staged rollout paused | "Staged rollout paused: Adobe Acrobat Reader" | "Ring 1 (Adobe Acrobat Reader 24.002) install success rate is 78% -- below the 90% threshold. Ring 2 was not started automatically." |
| App retired | "App retired: Zoom (legacy)" | "Zoom (legacy) has been removed from Intune and retired as scheduled." |

## Building a custom integration

For the "Generic" webhook type, your endpoint should:

1. Accept `POST` requests with `Content-Type: application/json`
2. Return a `2xx` status code within 8 seconds
3. Parse the `title` and `body` fields -- these are always present

No authentication header is sent by default. If you need to verify the
request's origin, consider using a webhook URL with a secret path segment
known only to you.
