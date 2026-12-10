const functions = require('firebase-functions');
const admin = require('firebase-admin');
const crypto = require('crypto');

admin.initializeApp();
const db = admin.firestore();

exports.phonePeWebhook = functions.https.onRequest(async (req, res) => {
  const signature = req.headers['x-cpay-signature'];
  const payload = JSON.stringify(req.body);

  if (!verifySignature(payload, signature)) {
    console.error('Invalid webhook signature');
    return res.status(401).send('Unauthorized');
  }

  const { merchantTransactionId, status, transactionId, amount } = req.body;

  if (status === 'SUCCESS') {
    await db.collection('orders').doc(merchantTransactionId).update({
      paymentStatus: 'paid',
      paymentMethod: 'upi',
      phonePeTransactionId: transactionId,
      paidAmount: amount / 100,
      status: 'completed',
      paidAt: admin.firestore.FieldValue.serverTimestamp()
    });

    await db.collection('payments').add({
      orderId: merchantTransactionId,
      amount: amount / 100,
      method: 'upi',
      status: 'success',
      phonePeTransactionId: transactionId,
      timestamp: admin.firestore.FieldValue.serverTimestamp()
    });

    // Send notification
    const orderDoc = await db.collection('orders').doc(merchantTransactionId).get();
    if (orderDoc.exists) {
      const tableId = orderDoc.data()?.tableId;
      await db.collection('notifications').add({
        type: 'payment_success',
        orderId: merchantTransactionId,
        tableId: tableId,
        timestamp: admin.firestore.FieldValue.serverTimestamp()
      });
    }
  }

  res.status(200).send('Webhook processed');
});

function verifySignature(payload, signature) {
  const secret = functions.config().phonepe?.secret;
  if (!secret) return false;
  const expected = crypto.createHmac('sha256', secret).update(payload).digest('hex');
  return signature === expected;
}