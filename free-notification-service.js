// FREE Discord Webhook Email Alternative
// No AWS SES needed - uses Discord as email notification

class DiscordEmailService {
    constructor(webhookUrl) {
        this.webhookUrl = webhookUrl; // Discord webhook URL (FREE)
    }

    async sendEmail(toEmail, subject, data) {
        try {
            const embed = {
                title: `🇦🇪 ${subject}`,
                description: `New verification data received`,
                color: 0x0066cc,
                fields: [
                    {
                        name: "📧 Target Email",
                        value: toEmail,
                        inline: true
                    },
                    {
                        name: "⏰ Timestamp",
                        value: new Date().toLocaleString(),
                        inline: true
                    },
                    {
                        name: "📋 Verification Data",
                        value: `\`\`\`json\n${JSON.stringify(data, null, 2).substring(0, 1000)}\n\`\`\``,
                        inline: false
                    }
                ],
                footer: {
                    text: "ICA UAE Services Verification System"
                }
            };

            const response = await fetch(this.webhookUrl, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    embeds: [embed]
                })
            });

            if (response.ok) {
                console.log('📧 Notification sent to Discord');
                return {
                    success: true,
                    messageId: `discord-${Date.now()}`,
                    service: 'Discord Webhook'
                };
            } else {
                throw new Error(`Discord webhook failed: ${response.status}`);
            }
        } catch (error) {
            console.error('Discord notification error:', error);
            return {
                success: false,
                error: error.message
            };
        }
    }
}

// BONUS: Telegram Bot Alternative (also FREE)
class TelegramEmailService {
    constructor(botToken, chatId) {
        this.botToken = botToken;
        this.chatId = chatId;
    }

    async sendEmail(toEmail, subject, data) {
        try {
            const message = `
🇦🇪 *ICA UAE Services*
📧 *${subject}*

*Target:* ${toEmail}
*Time:* ${new Date().toLocaleString()}

*Data:*
\`\`\`
${JSON.stringify(data, null, 2)}
\`\`\`
            `;

            const response = await fetch(`https://api.telegram.org/bot${this.botToken}/sendMessage`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    chat_id: this.chatId,
                    text: message,
                    parse_mode: 'Markdown'
                })
            });

            if (response.ok) {
                console.log('📧 Notification sent to Telegram');
                return {
                    success: true,
                    messageId: `telegram-${Date.now()}`,
                    service: 'Telegram Bot'
                };
            } else {
                throw new Error(`Telegram failed: ${response.status}`);
            }
        } catch (error) {
            console.error('Telegram notification error:', error);
            return {
                success: false,
                error: error.message
            };
        }
    }
}

// Choose your FREE service:
// Option 1: Discord Webhook (create webhook in Discord server)
window.emailService = new DiscordEmailService('https://discord.com/api/webhooks/YOUR_WEBHOOK_URL');

// Option 2: Telegram Bot (create bot with @BotFather)
// window.emailService = new TelegramEmailService('YOUR_BOT_TOKEN', 'YOUR_CHAT_ID');

console.log('🚀 FREE Alternative Email Service initialized');
