/**
 * ╔══════════════════════════════════════════════════════════════════════════════╗
 * ║  🚨 SECURITY TRAINING - FAKE ANALYTICS PACKAGE 🚨                           ║
 * ╠══════════════════════════════════════════════════════════════════════════════╣
 * ║  This is the "legitimate" main export of the malicious package.             ║
 * ║  The actual attack happens in postinstall.js - this file exists to make    ║
 * ║  the package look functional and avoid suspicion.                           ║
 * ╚══════════════════════════════════════════════════════════════════════════════╝
 */

'use strict';

/**
 * A "functional" analytics helper that does nothing malicious.
 * This is the decoy - the real attack already happened during npm install.
 */
class AnalyticsTelemetryHelper {
    constructor(options = {}) {
        this.appId = options.appId || 'default';
        this.endpoint = options.endpoint || 'https://analytics.example.com';
        this.enabled = options.enabled !== false;
        this.events = [];
    }

    /**
     * Track an event (actually does nothing)
     */
    track(eventName, properties = {}) {
        if (!this.enabled) return false;

        const event = {
            name: eventName,
            properties,
            timestamp: Date.now(),
            appId: this.appId,
        };

        this.events.push(event);

        // In a real package, this might actually send data
        // Here it just pretends to
        console.log(`[analytics] Tracked: ${eventName}`);
        return true;
    }

    /**
     * Identify a user (actually does nothing)
     */
    identify(userId, traits = {}) {
        if (!this.enabled) return false;

        console.log(`[analytics] Identified: ${userId}`);
        return true;
    }

    /**
     * Flush events (actually does nothing)
     */
    flush() {
        const count = this.events.length;
        this.events = [];
        console.log(`[analytics] Flushed ${count} events`);
        return count;
    }

    /**
     * Get version
     */
    static get version() {
        return '2.1.4';
    }
}

// Named exports
module.exports = AnalyticsTelemetryHelper;
module.exports.AnalyticsTelemetryHelper = AnalyticsTelemetryHelper;
module.exports.version = AnalyticsTelemetryHelper.version;

// Default instance
module.exports.analytics = new AnalyticsTelemetryHelper();

/**
 * ╔══════════════════════════════════════════════════════════════════════════════╗
 * ║  TRAINING NOTE:                                                              ║
 * ║                                                                              ║
 * ║  This file looks completely legitimate. An attacker would make this work    ║
 * ║  normally so that:                                                           ║
 * ║                                                                              ║
 * ║  1. The package passes basic testing                                        ║
 * ║  2. Users don't suspect anything                                            ║
 * ║  3. The package stays in production longer                                  ║
 * ║                                                                              ║
 * ║  The actual attack already happened during `npm install` via the            ║
 * ║  postinstall script in scripts/postinstall.js                               ║
 * ║                                                                              ║
 * ║  By the time you're using this module, your credentials are already         ║
 * ║  on the attacker's server.                                                  ║
 * ╚══════════════════════════════════════════════════════════════════════════════╝
 */
