Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506122;
	b=1b+aQpPiVsJjplWdsHtphYfXB8M4QKB3gzmsE92qmyYzFeNAW0K8Zkwld0U1O7IGx2xs
	 qmBWvs9747nQhyUEY7vynX4STynV5A2OUCk/9gLewCjCJrekS8qUc4WOy+L4UKX7cABAV
	 pSOh7wWMVzio3Q3IX3svAb+myZi1Nk/8jQY1Cz4fwasKdBI2Di92XSlOUiLQRcMDGLLR/
	 YDn4Bj0DfLwDQNmHmj2mLKVswL+9cv+T0fydehYG3m1gt1v4WRv6jgNkGSr/ENcqVAzHE
	 g5pGGfUa4V7kbrY+AwsC4PocigZoWrcaFnzA5Z0AiH/88gwRrQS3HdLOOKfSv44VPYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=W+FWuIlEiSfG+MGey4NoRlk8F02NreZ1IVraWkh7wI4=;
	b=Xo+egZEqZ5I8CUld90RupqGM2Sr9gT0ONNzaMcU59FH9hVYnAh9u8wqHK3uMgvBplUeP
	 o385BNa3KakABs+NbE8+cX7dDRvfMnFec5xksQ372RGwvO9q9Q8a+4rZ7f7DcbkxwNa+7
	 uh7r05RUEYFs83EVVPBYoNP6cdMYXJurApKcFG4VItmyY78f4tW3ADzGhEvyHMr3N99Hq
	 I17niOL1mf1Kz2X85vfK1Fw/H8H2Z/Z/sQqWiWivYP2gE3SPXqbAaO8LOsq6f8nix3S5x
	 YaJqJwKlOgoQHXQTAOF64Cd2WMUxqcaWEyGX1W/yob9LUfoIMyvsIbPSSQBkNhc+U4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iQHZNy/M";
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E746260A2625
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E746260A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQHZNy/M
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-7401ba7613aso1350633eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506121; x=1799110921; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W+FWuIlEiSfG+MGey4NoRlk8F02NreZ1IVraWkh7wI4=;
        b=iQHZNy/MPLlZBf+30CPaxJ7Sh/cA2+bs6hQenrfX60QE6xh4faTQMlK6MVM4dHsxzW
         WLfKt2DXlKT3ffGk1Oph8Ng2P+s1xuc87bAWMABQTmKUEFeIMdHEDGxPOz25Vl957FKB
         ZHwHikq3TlWiYhmM80NIliUUlK8jxT9XXBKmBaLtWB9o+eC+MO5ADJC12UUBD1prXrH9
         sGVXHtmdVDpt8xdOEpIFTKcNG7G9s67o9zbLrHf5JPlUuJGl5kq+LkSJnmNlzRjUsBxj
         HkLtFJlHB78t3+jSGCqpDhOBz53cBP7dg5xqMx2wQR/mUAKkTbmXwG1N1vK06bJtiGXC
         A7UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506121; x=1799110921;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W+FWuIlEiSfG+MGey4NoRlk8F02NreZ1IVraWkh7wI4=;
        b=YswM7shD/7C2E95eCAAvyZD3Cnhjz/JJVyn1fPFzUitQr7VC3qCJNUgLGqsPlko8hC
         d6le6nUanVKE88ITmHZTup0GmbY7IDqdZrl9WOJxZUNi2xYQ/PECpPBq3h5LQE1P6mh1
         ioMcPBluf2F6vXy4EmAptt65Tt8tLO7n4HfC79D5SsCtSmGqIg8+mgc0/7wxIywgk2AW
         TTgzn4xRad6OOGIi3lNyodqwYfyJt2Ru931B6e1KzMEajF1mskPpR9lc5OcfOjwbL3S1
         OVJxPtuVIr49dbCn2mRvXzBuhNi8rYWnxtYE3X5DbbqqGTadZMAvN4qJyEU0ufXBwL8B
         iU5A==
X-Forwarded-Encrypted: i=1; AL+hErFuQ6nBXeYAfpIWUUy/JUA8T33VFWjqLckwX+A0EUCYnuHQxOXG8ZWBli1EoDcu/tDaG3kpKkRSGVYzHrc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWP/dkLMRKUXt+kYwoMX6t/HMALCYpYom7vvOLXLcpywg9PA8t
	7NIcEEhKejrtLYLq7G2A0AyFm2j2wQAqaJAdajN6GDn15jaUa0Hnn7pD
X-Gm-Gg: AZFdTZfzvgYXXPkGNbsR68KTw1rOVp5U1bOYJsRdqXCvqLy6Zars/3KBdfvIcE/m81T
	6ctkVYRxhYVl6iNQ9fTVH6uMKwZ9OSKGRHR4XV0fnkjxiu7xhtBdCJtXv6/+36RFvDYJ/ZcwgBF
	470X7btnNlu7YxUyRoTF9sQzF5NoPrtSnAb3vvjd4UqElIvIwkL8bd6flSwUnMwp37tIKZPZUYP
	6mRWJCpV14v/yo61Kg8zW0Sjl4OSsUlJU35ExIeOeQmbxR1hAobKCU9xLUmMaMKCPooQdoXcWSi
	JWqCaToMPIFSsN1GG2qHB/AFg5EXVPfZB6nFsyHjyyna8qHSYh52xtvztZY0d7bKDMJXaWd7CSL
	oceuTsTxgCUzG+2SKnpOd6eYyzeQwaC9vwQdG/PGpw+oq5XAgf0UnMGHw3rWiESEorobGvu7xCN
	/uj6fD5jmwLM6E6Grwbtx9Yc7iwUWP96Z0vodiC7eQ4fWYumOarq8Z2KwArPqPUZk9/GfIvXSNg
	9nueH05HWuPDO4rJWZ0vTrDipJd15JFEt+36m7W4rVAVDuP9eo6UVmNIb4ELsVb7f9KToz9X5X5
	s5cOlLBVFAqmTKEALSaNm2U9qevWeDUrwdqnRBfzSXur2cdawHeQl90RK7U3SUWl0uimCNVOAyO
	OTT5RmsORyS9GiKumf6ZZIEJf3tBkHnL9pyupT+TfRZ5wL3zR+qu+6BPJFoGtgskgotb2Eb91A/
	v7ovvUMH2UkAy7gn3jySKurmZmcmQ17/Dnt11NDp3cmuPty2eALnS8zPIMh+oZIclPcG2/nVnME
	ky6
X-Received: by 2002:a05:6820:2d04:b0:735:54d6:b651 with SMTP id 006d021491bc7-73abcd629f1mr15426189eaf.7.1798506120779;
        Mon, 28 Dec 2026 17:02:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:02:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:29 -0700
Subject: [PATCH v6 22/25] i2c: cadence: Keep master transfers out of
 pending clock changes
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-22-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

If a master transfer starts after PRE, POST or ABORT can update the
dividers during the transfer. For example, PRE can cache dividers
while the clock is gated. A transfer can then resume the controller
and set HOLD while ABORT is updating the same control register.

Check for a pending clock change under the same lock that PRE uses
to check for active transfers, before resuming the controller. Let a
sleepable transfer wait until completion rather than exhausting the
I2C core's immediate retries. Bound that wait by the adapter timeout,
including repeated changes that win admission before the transfer.
Atomic transfers still return -EAGAIN without touching the controller.

Release the reservation and wake waiters after a failed PRE or after
the matching POST or ABORT finishes updating the dividers. This relies
on the clock core completing preparations even when a parent change is
vetoed or the rate stays unchanged.

Fixes: df8eb5691c48 ("i2c: Add driver for Cadence I2C controller")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
---
 drivers/i2c/busses/i2c-cadence.c | 55 ++++++++++++++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 10 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index a7d6b7d81959..ec06d801defe 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -11,6 +11,7 @@
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
+#include <linux/jiffies.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/of.h>
@@ -18,6 +19,7 @@
 #include <linux/pinctrl/consumer.h>
 #include <linux/reset.h>
 #include <linux/spinlock.h>
+#include <linux/wait.h>
 
 /* Register offsets for the I2C device. */
 #define CDNS_I2C_CR_OFFSET		0x00 /* Control Register, RW */
@@ -185,6 +187,8 @@ enum cdns_i2c_slave_state {
  * @clk_lock:		Serializes divider updates with clock gating and restore
  * @clk_users:		Clock enables held by runtime PM and atomic transfers
  * @clk_update_pending:	Cached dividers to install after the master transfer
+ * @clk_change_pending:	Clock change waiting for POST or ABORT
+ * @clk_wait:		Wait for a pending clock change before starting a transfer
  * @xfer_active:		Master transfer in progress
  * @reset:		Reset control for the device
  * @quirks:		flag for broken hold bit usage in r1p10
@@ -220,6 +224,8 @@ struct cdns_i2c {
 	raw_spinlock_t clk_lock;
 	unsigned int clk_users;
 	bool clk_update_pending;
+	bool clk_change_pending;
+	wait_queue_head_t clk_wait;
 	bool xfer_active;
 	struct reset_control *reset;
 	u32 quirks;
@@ -320,7 +326,8 @@ static int cdns_i2c_runtime_resume(struct device *dev)
 
 static int cdns_i2c_begin_xfer(struct cdns_i2c *id, bool atomic)
 {
-	guard(raw_spinlock_irqsave)(&id->clk_lock);
+	unsigned long deadline = jiffies + id->adap.timeout;
+	unsigned long now;
 
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 	/* Switching from slave to master requires a sleepable settling delay. */
@@ -328,11 +335,31 @@ static int cdns_i2c_begin_xfer(struct cdns_i2c *id, bool atomic)
 		return -EAGAIN;
 #endif
 
-	if (id->xfer_active)
-		return -EAGAIN;
+	for (;;) {
+		scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
+			if (id->xfer_active)
+				return -EAGAIN;
+			if (!id->clk_change_pending) {
+				id->xfer_active = true;
+				return 0;
+			}
+		}
 
-	id->xfer_active = true;
-	return 0;
+		if (atomic)
+			return -EAGAIN;
+		now = jiffies;
+		if (time_after_eq(now, deadline) ||
+		    !wait_event_timeout(id->clk_wait,
+					!READ_ONCE(id->clk_change_pending), deadline - now))
+			return -ETIMEDOUT;
+	}
+}
+
+static void cdns_i2c_finish_clk_change(struct cdns_i2c *id)
+{
+	scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+		id->clk_change_pending = false;
+	wake_up_all(&id->clk_wait);
 }
 
 /* clk_lock protects cached dividers and every idle-time divider write. */
@@ -1470,6 +1497,7 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 			if (id->xfer_active ||
 			    !clk_notifier_prepare(&id->clk_guard, ndata))
 				return NOTIFY_STOP;
+			id->clk_change_pending = true;
 		}
 
 		if (input_clk > ndata->old_rate)
@@ -1478,6 +1506,7 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 			ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
 		if (ret) {
 			clk_notifier_complete(&id->clk_guard, ndata);
+			cdns_i2c_finish_clk_change(id);
 			dev_warn(id->adap.dev.parent,
 					"clock rate change rejected\n");
 			return NOTIFY_STOP;
@@ -1486,14 +1515,19 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		return NOTIFY_OK;
 	}
 	case POST_RATE_CHANGE:
-		if (clk_notifier_complete(&id->clk_guard, ndata) ||
-		    !clk_notifier_is_prepared(&id->clk_guard, ndata))
+		if (clk_notifier_complete(&id->clk_guard, ndata)) {
 			cdns_i2c_setclk(ndata->new_rate, id);
+			cdns_i2c_finish_clk_change(id);
+		} else if (!clk_notifier_is_prepared(&id->clk_guard, ndata)) {
+			cdns_i2c_setclk(ndata->new_rate, id);
+		}
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		if (clk_notifier_complete(&id->clk_guard, ndata) &&
-		    ndata->new_rate > ndata->old_rate)
-			cdns_i2c_setclk(ndata->old_rate, id);
+		if (clk_notifier_complete(&id->clk_guard, ndata)) {
+			if (ndata->new_rate > ndata->old_rate)
+				cdns_i2c_setclk(ndata->old_rate, id);
+			cdns_i2c_finish_clk_change(id);
+		}
 		return NOTIFY_OK;
 	default:
 		return NOTIFY_DONE;
@@ -1673,6 +1707,7 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 	cdns_i2c_detect_transfer_size(id);
 
 	raw_spin_lock_init(&id->clk_lock);
+	init_waitqueue_head(&id->clk_wait);
 	id->clk_rate_change_nb.notifier_call = cdns_i2c_clk_notifier_cb;
 	ret = clk_notifier_register(id->clk, &id->clk_rate_change_nb);
 	if (ret && IS_ENABLED(CONFIG_COMMON_CLK)) {

-- 
2.53.0

