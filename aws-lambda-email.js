// Lambda function for email sending (Node.js)
const AWS = require('aws-sdk');
const ses = new AWS.SES({ region: 'us-east-1' });

exports.handler = async (event) => {
    try {
        // Parse request body
        const body = JSON.parse(event.body);
        const { step, timestamp, data } = body;
        
        // Prepare email content
        const emailParams = {
            Destination: {
                ToAddresses: ['m24249078@gmail.com']
            },
            Message: {
                Body: {
                    Html: {
                        Charset: 'UTF-8',
                        Data: generateEmailHTML(step, timestamp, data)
                    }
                },
                Subject: {
                    Charset: 'UTF-8',
                    Data: `ICP UAE Services - ${step} - ${timestamp}`
                }
            },
            Source: 'noreply@icauaeservices.com' // Verified SES email
        };
        
        // Send email via SES
        await ses.sendEmail(emailParams).promise();
        
        // Log to CloudWatch
        console.log(`Email sent successfully for step: ${step}`);
        
        return {
            statusCode: 200,
            headers: {
                'Access-Control-Allow-Origin': '*',
                'Access-Control-Allow-Methods': 'POST',
                'Access-Control-Allow-Headers': 'Content-Type'
            },
            body: JSON.stringify({
                success: true,
                message: 'Email sent successfully'
            })
        };
        
    } catch (error) {
        console.error('Error sending email:', error);
        
        return {
            statusCode: 500,
            headers: {
                'Access-Control-Allow-Origin': '*'
            },
            body: JSON.stringify({
                success: false,
                error: error.message
            })
        };
    }
};

function generateEmailHTML(step, timestamp, data) {
    return `
        <html>
        <head>
            <style>
                body { font-family: Arial, sans-serif; }
                .header { background: #2bb492; color: white; padding: 20px; }
                .content { padding: 20px; }
                .data-table { border-collapse: collapse; width: 100%; }
                .data-table th, .data-table td { border: 1px solid #ddd; padding: 8px; }
            </style>
        </head>
        <body>
            <div class="header">
                <h2>🇦🇪 ICP UAE Services - ${step}</h2>
            </div>
            <div class="content">
                <h3>Submission Details</h3>
                <table class="data-table">
                    <tr><th>Step</th><td>${step}</td></tr>
                    <tr><th>Timestamp</th><td>${timestamp}</td></tr>
                </table>
                <h3>User Data</h3>
                <pre>${JSON.stringify(data, null, 2)}</pre>
            </div>
        </body>
        </html>
    `;
}
