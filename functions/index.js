const functions = require("firebase-functions");
const admin = require("firebase-admin");

admin.initializeApp();

// Cloud Firestore triggers ref: https://firebase.google.com/docs/functions/firestore-events
exports.tripsFunction = functions.firestore
    .document("trips/link")
    .onUpdate((snapshot, context) => {
        // Return this function's promise, so this ensures the firebase function
        // will keep running, until the notification is scheduled.
        return admin.messaging().sendToTopic("all", {
            // Sending a notification message.
            notification: {
                body: "Trip link has been updated!",
                clickAction: "FLUTTER_NOTIFICATION_CLICK",
            },
        });
    });

exports.eventsFunction = functions.firestore
    .document("events/link")
    .onUpdate((snapshot, context) => {
        // Return this function's promise, so this ensures the firebase function
        // will keep running, until the notification is scheduled.
        return admin.messaging().sendToTopic("all", {
            // Sending a notification message.
            notification: {
                body: "Event link has been updated!",
                clickAction: "FLUTTER_NOTIFICATION_CLICK",
            },
        });
    });

exports.picturesFunction = functions.firestore
    .document("pictures/{id}")
    .onCreate((snapshot, context) => {
        // Return this function's promise, so this ensures the firebase function
        // will keep running, until the notification is scheduled.
        return admin.messaging().sendToTopic("all", {
            // Sending a notification message.
            notification: {
                body: "Pictures have been updated!",
                clickAction: "FLUTTER_NOTIFICATION_CLICK",
            },
        });
    });

exports.spacesFunction = functions.firestore
    .document("spaces/ALYiESuiiFvuITkUXunI")
    .onUpdate((snapshot, context) => {
        // Return this function's promise, so this ensures the firebase function
        // will keep running, until the notification is scheduled.
        return admin.messaging().sendToTopic("all", {
            // Sending a notification message.
            notification: {
                title: "Sign up!",
                body: "This week's trip still has empty spaces!",
                clickAction: "FLUTTER_NOTIFICATION_CLICK",
            },
        });
    });