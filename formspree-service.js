// Formspree Free Email Service - 50 emails/month
// Sign up at: https://formspree.io/ (FREE)

class FormspreeService {
    constructor() {
        // Get this FREE from formspree.io after signup
        this.formspreeEndpoint = 'https://formspree.io/f/YOUR_FORM_ID';
    }

    async sendEmail(toEmail, subject, htmlBody) {
        try {
            const response = await fetch(this.formspreeEndpoint, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify({
                    email: toEmail,
                    subject: subject,
                    message: htmlBody,
                    _replyto: toEmail,
                    _subject: subject
                })
            });

            if (response.ok) {
                console.log('📧 Formspree Success');
                return {
                    success: true,
                    messageId: 'formspree-' + Date.now(),
                    service: 'Formspree'
                };
            } else {
                throw new Error('Formspree failed');
            }
        } catch (error) {
            console.error('Formspree Error:', error);
            return {
                success: false,
                error: error.message
            };
        }
    }
}

console.log('🚀 Formspree Service (FREE 50 emails/month)');
