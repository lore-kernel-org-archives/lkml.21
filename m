Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484828;
	b=ps7858oSqOYnB6BrIHUDuh1O1tGexxetRezGq0bX8sK8/Hz4vwXIgGgsBl9gGy0+o7aH
	 3el1Xw75hMU04b4buR/xM71r8/RqCgUVP8MOvLHQ2Vi/1zmjH9hnoZ9l0XoNb0AacFRFb
	 iFeIAZ8leokQxgF9st64eEpfbzCO85i2P4YvaMUU6D/D7+4dqsA7GCjG8E/0+MsBH0j9N
	 vtxd+o8ERYbIaIX7DSODoUURMSfe+cDa7rrJ8gCHLEJ1fSqR6Pr3bQrV2sXPWeAweIkMT
	 mJrgdZ5FS1r5+IM9DU3TAP61/z2gp0qMqMwfR3fRUOfG+RdvLhp69Cw7HUUojH6AkGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=v6a9/oMQ4WxJrfuQDPp2bxixucGIiSluJS9Mb4Qeeno=;
	b=3iDoIJTWFbdHgX7DIjoP3sgHLdKP+R9nhF6+aC8+I5HgrH1lBa6cv0sJqBczP52XqTun
	 Vy6rtsVr7M3b8Nx90IBVir4EpTpRuhKGqT+Pob3GSjziMv+0EiWPatlIHezR8SiPpiwjl
	 Qa6XtWVfJqeMw/Pu77GgfkNHCjEtS6BlnsFOBYX9qzX30Jlw8awq9dqd0o/LEit0puels
	 GMoENk8ivgFO2U2foBDC2Vfi/ukzQmzKKkXk6HdUjiSembDAmzhrreMS7fUlXIpQj+DR0
	 P7yo/FigMXwDuPgyOVOhEtFKw3WHeXEvdMBH10V+i1L9VuQ4bQr6q3+r5IIml08JTpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lbdmw2VD;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AF8606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21AF8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lbdmw2VD
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bcb14c6035so181247a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798484827; x=1799089627; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v6a9/oMQ4WxJrfuQDPp2bxixucGIiSluJS9Mb4Qeeno=;
        b=lbdmw2VDSZMScbX0UekSLhTg6KhgnHpPfOcXu9HQKtRgIO8IOo6N3O7Ywnhh1PzXwn
         hUuc8T1bScNYAQOkXRzp/i3Evc4MJgbzKrZSnHc7Eee8Y+5ZtP1D+/BFGE4UoymeUbAa
         yFMJdU5u2dbuhxGhQnBmVG2VRAQCvxXRFTbtWwvnBX7rwnh7rojpVb8edNzRxHjnoZh7
         orJ+3ODvkcUsD0jl7NFhr4OFMsdkEFCERqHR9iOKIbC8pstLCStiAlos6SwPd7sUsiQ9
         K5FcLCeNFTahMTHwLIrNIYVaV7/zcQHKKKrP+g3E5P2xZm58uhD0iRUxy+Rw8adCPWDy
         ZafQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484827; x=1799089627;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v6a9/oMQ4WxJrfuQDPp2bxixucGIiSluJS9Mb4Qeeno=;
        b=ZWem9RY6n//o2teSRjHarIpx/aNtUmEMPCkrn4DF815ikr2KdeM8F9EuXRtpXsfUbV
         r//7yK5SAVrJs/bwcb7zyTrzunnDQobZQc4Gzp7cXUMLqe9dnI3uOwTcPTpMznLeWNwB
         X4FH20JtUKp9zdFhwgE5KLRRUuB6Cl4TX00E/aOpc87pcpFSg4iLiVXlLEt40gtvP91M
         d+SXv7ETREXaRP/oDOLYY1oa6kLUyrl4HfrdYX+rBQnn/Vw+9mEeIW+3mCZ4r6w1BmFm
         tiqecRxAMiOFBteItOe36Rn7UPo/aM9ft4rh6+5elNBnTdKhv5aTbdgAQXF+ZZisR0mb
         J7+g==
X-Forwarded-Encrypted: i=1; AL+hErEoLQyfDIO6413x3p5FNvt9juAT03SF+x47w3rF8vONsgW9cE2BN1xFZJoSMwIBxRIIdmtpyn92btuBZ0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/PZMkgegqprAVPjHZg/lZ0r8EcYPqMca+xNWritkcNYotGvJ+
	aOQb2QFiluEeK+vl27HdcF4UaBs7KVBdyzzz4R9lv1FY1aiMF9SQgpWvmrOrk0UuGxaRKKL+2Sy
	oWUNys+N6oCGhMg==
X-Received: from pjxd22.prod.google.com ([2002:a17:90a:c256:b0:3b4:861e:fb4])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4483:b0:3bb:7cba:a462 with SMTP id 98e67ed59e1d1-3bbbaf8e32amr15220919a91.6.1798484827142;
 Mon, 28 Dec 2026 11:07:07 -0800 (PST)
Date: Mon, 28 Dec 2026 11:06:55 -0800
In-Reply-To: <20261228190656.3444885-1-scollyer@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261228190656.3444885-1-scollyer@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228190656.3444885-2-scollyer@google.com>
Subject: [PATCH v2 1/2] platform/chrome: sensorhub: Reset FIFO state on EC_HOST_EVENT_INTERFACE_READY
From: Scott Collyer <scollyer@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	Jonathan Cameron <jic23@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, David Lechner <dlechner@baylibre.com>, 
	"=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, 
	Gwendal Grignou <gwendal@chromium.org>, chrome-platform@lists.linux.dev, 
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Scott Collyer <scollyer@google.com>
Content-Type: text/plain; charset="UTF-8"

When an integrated sensor hub running ChromeOS EC firmware (such as an
Intel ISH or similar auxiliary sensor coprocessor) resets in-place while
the AP stays running (for example, following a firmware panic or a
host-initiated ISHTP reset), the firmware restarts with its motion-sense
FIFO interrupt disabled and its timestamp counter reset to zero, then
emits EC_HOST_EVENT_INTERFACE_READY.

Without handling this event, cros_ec_sensorhub_ring retains stale 32-bit
overflow tracking offsets, median timestamp filter history, and batch
state from before the reset, and FIFO interrupts remain disabled.

Handle EC_HOST_EVENT_INTERFACE_READY in cros_ec_sensorhub_event() by
clearing the overflow, filter, batch, and future-timestamp tracking
state, resetting CROS_EC_SENSOR_LAST_TS, and re-enabling the sensor FIFO
interrupt via cros_ec_sensorhub_ring_fifo_enable(). Set
notifier.priority to -1 so cros_ec_ready_event() (priority 0) refreshes
EC protocol state before this handler runs.

Signed-off-by: Scott Collyer <scollyer@google.com>
---
 .../platform/chrome/cros_ec_sensorhub_ring.c  | 36 ++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/cros_ec_sensorhub_ring.c b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
index a2fe7be96ba7..1e6d9a48edbb 100644
--- a/drivers/platform/chrome/cros_ec_sensorhub_ring.c
+++ b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
@@ -1058,6 +1058,35 @@ static int cros_ec_sensorhub_event(struct notifier_block *nb,
 	sensorhub = container_of(nb, struct cros_ec_sensorhub, notifier);
 	ec_dev = sensorhub->ec->ec_dev;
 
+	/*
+	 * Reset FIFO timestamp tracking and re-enable FIFO interrupts after an
+	 * in-place sensor hub reset.
+	 */
+	if (cros_ec_get_host_event(ec_dev) &
+	    EC_HOST_EVENT_MASK(EC_HOST_EVENT_INTERFACE_READY)) {
+		int ret;
+
+		mutex_lock(&sensorhub->cmd_lock);
+		memset(&sensorhub->overflow_b, 0, sizeof(sensorhub->overflow_b));
+		memset(&sensorhub->filter, 0, sizeof(sensorhub->filter));
+		if (sensorhub->tight_timestamps)
+			memset(sensorhub->batch_state, 0,
+			       sensorhub->sensor_num *
+			       sizeof(*sensorhub->batch_state));
+		sensorhub->fifo_timestamp[CROS_EC_SENSOR_LAST_TS] =
+			cros_ec_get_time_ns();
+		sensorhub->future_timestamp_count = 0;
+		sensorhub->future_timestamp_total_ns = 0;
+		mutex_unlock(&sensorhub->cmd_lock);
+
+		ret = cros_ec_sensorhub_ring_fifo_enable(sensorhub, true);
+		if (ret)
+			dev_warn(sensorhub->dev,
+				 "Failed to re-enable FIFO after reset: %d\n",
+				 ret);
+		return NOTIFY_OK;
+	}
+
 	if (ec_dev->event_data.event_type != EC_MKBP_EVENT_SENSOR_FIFO)
 		return NOTIFY_DONE;
 
@@ -1162,8 +1191,13 @@ int cros_ec_sensorhub_ring_add(struct cros_ec_sensorhub *sensorhub)
 	sensorhub->fifo_timestamp[CROS_EC_SENSOR_LAST_TS] =
 		cros_ec_get_time_ns();
 
-	/* Register the notifier that will act as a top half interrupt. */
+	/*
+	 * Register the notifier that will act as a top half interrupt.
+	 * Use priority -1 so cros_ec_ready_event() (priority 0) refreshes EC
+	 * protocol state before this handler resets and re-enables the FIFO.
+	 */
 	sensorhub->notifier.notifier_call = cros_ec_sensorhub_event;
+	sensorhub->notifier.priority = -1;
 	ret = blocking_notifier_chain_register(&ec->ec_dev->event_notifier,
 					       &sensorhub->notifier);
 	if (ret < 0)
-- 
2.98.0.rc2.307.g244b56dba8-goog

