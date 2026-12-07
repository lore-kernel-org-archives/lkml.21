Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685740;
	b=GPSq0GLMbMQm5cApOuuQ0P0TlDOE96yr+HNQcrno9kFS+LRdaX5L99A8IRtx2iyxOZZE
	 2gUbljGnoEW1aaALKcNseEt42Xl8KTHGGSFA/gpZUEhfn9G01GED7jqFKSRF3+9q3AVN3
	 FO1Oqks1+A8KQ1+J8yYpaQyG/Ki0bhztOITGgcCvwu2ho2lVuo6X8spPQyHDF4c5vuLjO
	 KRVPy6KSD/hBwhHOiU7hAGyqE25c5AN8SvqdfggRL5Wog4UUi3xpap7t0Qz6H2BWJaKcH
	 BO3a4DUNpVKf/9EuWGHDRn81W4MF55rTmGTXGSFp16ukIsVivzXKopo02ULXnCegdag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6ketLqth8j1mVu/N7+xzyzVKAXISbqIfNlwiyCFhemE=;
	b=gJ300kJC3qw36OGAJ0v+ozgZFlHxLFgtcVGXLowKM4ECAta8cLUjz4h6LoAfDFEovxzb
	 c2frWH5IgJrYWJlqrRKo3nqjGD21k2bGO6CiaOWFVlpX8q6/N+rZOirvesQ7PKfo4Zu9Q
	 mjzwtIN09pRXCWqZHdK+MTFYsdTZhfreHuNVsK0QlKiwfMD6IynJfwPnTVAvm6/KsRVQw
	 bOZcGHwnwZ0B50jxx+97TeLywMUlEeAsebBN1ojtgTWaqVq+pO7UZzm2JqjRF5ZP7s4gj
	 tpFaiFNwETr2KeMDSPfuU9YWwK4ByGdnS1kwOcGUwQJCmqFXDD4c1IN94MfRAJeGX4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OqHzBd9V;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076F5606A680
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 076F5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OqHzBd9V
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so11270276eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796685739; x=1797290539; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ketLqth8j1mVu/N7+xzyzVKAXISbqIfNlwiyCFhemE=;
        b=OqHzBd9VmIy1+U/zBp46SM2driPFj5nw0IGdnwD8mdNEuG+gNqbcORRAYh41zaWzWR
         KtyiZOKA5YpzbLgbxCnd0n8qULHqxJlkMwsFxVFLN3XRgcAClBHD9n2qUqPO5Om/3Zj5
         2JECn4r93BqXVOFkcN7QSYZVZt0uaLN0qQK+pXp3fvG1KBZ3joE0ffXOy4CavwY30TAb
         IqMBftOHLAuLUeg8+SJltVGUv933GsnIo4h3pIQMnQMbhudn6WNqQLlcz8sFrTRaylBa
         2SwmW6TUaXNsDKBI2t8eKQsg0fYdrDzU6m7KLceBP6OPtEa48LUnCcWSEeJDfk/ZLtJs
         Mc3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685739; x=1797290539;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ketLqth8j1mVu/N7+xzyzVKAXISbqIfNlwiyCFhemE=;
        b=1RK5CWFs0l1IM1EQ91YgqpGjBtibVEbVd2M9Nli9q/lasn7vN79tpDxslxhLn0Ba1u
         EY4WC42/GoAIZOnZXtZ9HCoktCas49bXeUX8PpU+++M8qC9fMUTvkdt/czlPp7OFjDoL
         VrEMXMbEttMk3woN1p0vaGZJrP2Yx9OjEHQvwRTJVlc4mEPwPOb0Na6lFKrHDbTj+n7P
         zUWsa56+X48s1JOwIHPu2Jywsh8wssarjgLCH39YcO//FZyyC5vkKAwXwqK8oTngdymj
         OLAmnEwPcGy30cWKGlvhcdc2VZ8qBLy+M1nOfxwKhZ/qtf8XOxdIkq58CEmkjxZXLpxz
         Ssdw==
X-Forwarded-Encrypted: i=1; AL+hErGsUit17svCAPW6nTiax3Y1yst9NH4UgpDIEpcn/XqTxa6Ah11ye1BTBBzhWka4VDZdl7qfPLYXfAtDNqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM96xZv2+JVGsPlVc2Eyh9CLyNUzy9iGE685KezDsvFnosT06o
	Ld8ibiELkagcc9a2BviWn2id7BsgATRdZCNc/j5g5/Xq+F+XtKcsnjaUW5v5FAXQhhFyLaQ1/DR
	piL3sYeUEkLHSRA==
X-Received: from dyvt2.prod.google.com ([2002:a05:7301:d802:b0:385:6c3c:3ea1])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:41d8:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38751fc92a7mr12043060eec.5.1796685738763;
 Mon, 07 Dec 2026 15:22:18 -0800 (PST)
Date: Mon,  7 Dec 2026 15:21:45 -0800
In-Reply-To: <20261207232146.3649746-1-scollyer@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207232146.3649746-1-scollyer@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207232146.3649746-2-scollyer@google.com>
Subject: [PATCH 1/2] platform/chrome: sensorhub: Reset FIFO state on EC_HOST_EVENT_INTERFACE_READY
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
EC protocol state first while the FIFO is still reset and re-enabled
before individual IIO sensor drivers restore their configuration.

Signed-off-by: Scott Collyer <scollyer@google.com>
---
 .../platform/chrome/cros_ec_sensorhub_ring.c  | 35 ++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/cros_ec_sensorhub_ring.c b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
index 448f11ba5e62..9409633f1665 100644
--- a/drivers/platform/chrome/cros_ec_sensorhub_ring.c
+++ b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
@@ -978,6 +978,32 @@ static int cros_ec_sensorhub_event(struct notifier_block *nb,
 	sensorhub = container_of(nb, struct cros_ec_sensorhub, notifier);
 	ec_dev = sensorhub->ec->ec_dev;
 
+	if (cros_ec_get_host_event(ec_dev) &
+	    EC_HOST_EVENT_MASK(EC_HOST_EVENT_INTERFACE_READY)) {
+		int ret;
+
+		mutex_lock(&sensorhub->cmd_lock);
+		memset(&sensorhub->overflow_a, 0, sizeof(sensorhub->overflow_a));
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
 
@@ -1082,8 +1108,15 @@ int cros_ec_sensorhub_ring_add(struct cros_ec_sensorhub *sensorhub)
 	sensorhub->fifo_timestamp[CROS_EC_SENSOR_LAST_TS] =
 		cros_ec_get_time_ns();
 
-	/* Register the notifier that will act as a top half interrupt. */
+	/*
+	 * Register the notifier that will act as a top half interrupt.
+	 * Use priority -1 so cros_ec_ready_event() (priority 0) refreshes EC
+	 * protocol state first, while FIFO state is still reset and re-enabled
+	 * before individual IIO sensor drivers (priority -2) restore their
+	 * configuration on reset.
+	 */
 	sensorhub->notifier.notifier_call = cros_ec_sensorhub_event;
+	sensorhub->notifier.priority = -1;
 	ret = blocking_notifier_chain_register(&ec->ec_dev->event_notifier,
 					       &sensorhub->notifier);
 	if (ret < 0)
-- 
2.56.1.987.g2ec0ab4260-goog

