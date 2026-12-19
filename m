Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720115;
	b=B+lnwGW8Ys/6SABbCdIcOCwJSI6Uc4rHm0wHa+EJNiWP/YJ24UNfjSYtPltJ3S0ZYL5w
	 iy7jHfh6yNLfIqtzTAvlzlQC3i3gydDp7yevVhIeg28lxc/lvAnEhNDcDj6wtTa47vbYO
	 OUeV3MwnR+ODfbqpajsO7hfQ3bFacLr9x/xCC9QpUB76a6dDkmMK8SXkMW+rlTVAVQEQW
	 1+M7LlbH4PtaTuzRb7b+lLabx9AJsy8Cq5bOQxb3EjS6LNEjjKppAsl6wv0wVSHKIo+k6
	 z4a+jdwskTggjc9UwRzkYoJHJvPVralsNnf4e+gT0CibTL85nTxWX/NEjRaiyAPx31Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=j0V96PsANIYlbUIBAcwbrG54GdVHPUx/3GAx65en+Oo=;
	b=vo/QoocmyNzvUk6rqQXPC2ltSnqFqhYto6EtdjrfJJy4Ll+QkXIqti8gnK+hUcpVGxXZ
	 i9U/J+w/M4/ajFrdIZpQTbsRFEtN0XzxkJWKNqswSkzUbcjuvm/GUforUZ6gAa5JDxpUb
	 6RugUccRtHYSHQtCSP2oR2Dygq9Mtvxlcr7P/y3zEGSztpt/+R2265wI0/wSDwlJ9MwLh
	 8Me5m++GQOawv/rSEJLY0lHfHPpEJtU+OwIBFfNT4YOnkHFE3YNNIW0sOz048/JV+ICgn
	 c0JBtczNr3k20ZMgzckqTOyCqrq888HN/5FXl8G+u+hByj8pvQqzqqpGjpYaOWUr3eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCqZ0wmL;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E02D606A681
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E02D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCqZ0wmL
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-46556b9e02cso1490151fac.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720113; x=1798324913; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0V96PsANIYlbUIBAcwbrG54GdVHPUx/3GAx65en+Oo=;
        b=HCqZ0wmL0Ok11X/SFVyAj2fUXZ/viekmA6tF39/PLXRf1Uf2wXRzAvAppJEUo5Gkb3
         fUTXE+tlrv7Om1MUWLw/Hzz0uTkp1DUzmWoMaJejJV/LJzAResItE/s7zuW01QhnyrY+
         ruFAumSbBbyPOd8LjDl3Ec7/zlT1jdt0UQJn/Nnw3TDPaGmkWYZJy/kunBZvgQd+OIAr
         Mtqpfakb0c2gPgSRhm1zZTlb8uxGibn73yuwToN+3l4o7WOQGuGzTq/Kt5ooSAQ59eCh
         hNfQuI5N0cs9WUgEKG5dIWmuI4CdgCCUjp0hhIDaukYjeVU0/KvV4Sbl9UoBr5ddl1pr
         I7Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720113; x=1798324913;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j0V96PsANIYlbUIBAcwbrG54GdVHPUx/3GAx65en+Oo=;
        b=ApkbiuNW7EXMWMKWN3UUZuez08+4JMgqHqr8vY+Ei/KPt9lVOcxu/KM7Nh2piE2MgM
         t+c9QaK65WcoaulONySs7ZvUmyN6jtzW+hykIO3x5FBa+Tg88ZHO2714mnOELsx5pI3R
         UmmQH4hmF4cfV50NNd9hX898bK+iRyfEV1NmNfybf6/TdyYTkpllwylnPNIb3Fs8/3/3
         InOK5cXLM4bE9mxNDRU0xj1E/Z5WCXKPtflTVwIg6y1ASzPxMWSYLx+uRQz1fyobcvFV
         tXMx/qXgHw50nvYvAmGdQBVqKrvvFShuuVDQlL/u2l4kO957uXyI2HvVihxzmFx5CUsw
         zv2g==
X-Forwarded-Encrypted: i=1; AL+hErFpMjalDv4pKBsJvM4oRUnvzpf3hw7EuCx/8RVgZu1Bfji9h3VnoNcCiivUvZpR9R90u6hHzoLmd6Imk5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlTzoiWKbPHmfogoFmTBJRwTyA4J04+9AfwxfpaopsPOrF+mvq
	1GlVNPcUY2Y8E0kPlbWkJKIBQ+sxG1an6gOPvjrGzc74rQlNylld2lxR
X-Gm-Gg: AZFdTZeXsM6y76vErj1aCpU0XWgDrW1wS1YFmSub9tSh5z8v40Y4uIvyQj5J3wR2A9j
	pouz+BCY3s2irLwJTEg7KFdMV0ZTbJdFw7dQAmBpOt8KXhCAM+PpnSYKx8Qn6F6Bm8IbFubqpQz
	gBXKfhc0JJp1hDGYP/VL55j6YaJs+9p/4RX8jP/DsZaF+7BJGe81cYupzzNE+DNDLJx+AwuAFJk
	IyY7FGsVzslBeiEwTl9GZZJjn2dxDsMF9OOHeznlfbUB29nziVqz3VZXegvrhxL4sQLPo8Y9k+8
	hzR7weJ9Hbe+w6etOsvmJPgEJ/PFN45yQrSRDaaIuxTf/ccUqMX/Ck8nOAPclRn4W+WqDNfINez
	OFwraTIPUAc4LzMMhi5hZ9rbtH8EHEKrSYsVFzQSMo6N+P1xBRIw//iYO1rxrXwhxXrrQFWPJHH
	8qXs85TJo2yQS1OddH4Obn8PoO9hUZkDGQ5p8M+ufeKNhsCPUF26asdsCzLUBNVQcu99VjM8H48
	HRzviW8V/SvxWR+WTgoUqMZZ6Vs27qY2qSrVa9IDGrnfb0LCRBwLvO7UfzOqSE4AR7x6E7dkKTm
	PnGD+1Wj/HxSAAbA45ny9v6ZNwE8G+j/0lzyGT5ui0WFPQveMGxWdH6DF5Fe+N0V2WGU7pHDv+Q
	h6UwJ8EXbzJDiwwAPKxtgrU3EHrsmiA7FOC3JZ9aIoTfhdlY2UE2FcohhB/aUuzAvQXiGCwVLSx
	/G3KX4NrR1GrhbN9oRd8YiL4VjrhCoVLAAzyhddEmusBfUuMlsILT9+U/BqB1kvkrNsISQseY90
	bs4
X-Received: by 2002:a05:6870:b3e4:b0:467:e082:b93c with SMTP id 586e51a60fabf-5110f91989cmr2698473fac.2.1797720113429;
        Sat, 19 Dec 2026 14:41:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:37 -0700
Subject: [PATCH v5 06/25] clocksource/drivers/cadence-ttc: Pair prescaler
 writes with their clock change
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-6-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Michal Simek <michal.simek@amd.com>, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev

A veto before the TTC has saved its prescaler can make ABORT overwrite
the live control register with an earlier value. A rejected nested
request can also overwrite the value needed by an outstanding change.

Validate the rate ratio and prescaler using local state. Reject zero
rates before calculating the ratio. Save the original control register
and input rate once this notifier has reserved the change. Restore the
register on ABORT only if that PRE wrote the prescaler.

If another notifier compensates for a faster parent, the resulting
input rate can differ from the proposal. On a matching POST, use the
original rate and prescaler to scale to the actual input rate. Restore
the saved register directly if the input stayed at its old rate.

Fixes: b3e90722f6f5 ("clocksource/cadence_ttc: Overhaul clocksource frequency adjustment")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Soren Brinkmann <soren.brinkmann@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clocksource/timer-cadence-ttc.c | 135 ++++++++++++++------------------
 1 file changed, 60 insertions(+), 75 deletions(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 3c50d6892849..0e154ca1f998 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -82,8 +82,10 @@ struct ttc_timer {
 		container_of(x, struct ttc_timer, clk_rate_change_nb)
 
 struct ttc_timer_clocksource {
+	struct clk_notifier_guard clk_guard;
+	unsigned long		old_rate;
+	unsigned long		prescaler_rate;
 	u32			scale_clk_ctrl_reg_old;
-	u32			scale_clk_ctrl_reg_new;
 	struct ttc_timer	ttc;
 	struct clocksource	cs;
 };
@@ -234,6 +236,34 @@ static int ttc_resume(struct clock_event_device *evt)
 	return 0;
 }
 
+static int ttc_calc_clk_ctrl(unsigned long old_rate, unsigned long new_rate,
+			     u32 ctrl, u32 *new_ctrl)
+{
+	unsigned long low = min(old_rate, new_rate);
+	unsigned long high = max(old_rate, new_rate);
+	unsigned long factor;
+	u32 psv;
+
+	if (!low)
+		return -EINVAL;
+
+	factor = DIV_ROUND_CLOSEST(high, low);
+	if (!is_power_of_2(factor) || abs_diff(high, factor * low) > MAX_F_ERR)
+		return -EINVAL;
+
+	psv = (ctrl & TTC_CLK_CNTRL_PSV_MASK) >> TTC_CLK_CNTRL_PSV_SHIFT;
+	if (new_rate < old_rate)
+		psv -= ilog2(factor);
+	else
+		psv += ilog2(factor);
+
+	if (psv & ~(TTC_CLK_CNTRL_PSV_MASK >> TTC_CLK_CNTRL_PSV_SHIFT))
+		return -EINVAL;
+
+	*new_ctrl = (ctrl & ~TTC_CLK_CNTRL_PSV_MASK) | (psv << TTC_CLK_CNTRL_PSV_SHIFT);
+	return 0;
+}
+
 static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 		unsigned long event, void *data)
 {
@@ -241,88 +271,43 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 	struct ttc_timer *ttc = to_ttc_timer(nb);
 	struct ttc_timer_clocksource *ttccs = container_of(ttc,
 			struct ttc_timer_clocksource, ttc);
+	unsigned long rate;
+	u32 ctrl, new_ctrl;
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
-	{
-		u32 psv;
-		unsigned long factor, rate_low, rate_high;
-
-		if (ndata->new_rate > ndata->old_rate) {
-			factor = DIV_ROUND_CLOSEST(ndata->new_rate,
-					ndata->old_rate);
-			rate_low = ndata->old_rate;
-			rate_high = ndata->new_rate;
-		} else {
-			factor = DIV_ROUND_CLOSEST(ndata->old_rate,
-					ndata->new_rate);
-			rate_low = ndata->new_rate;
-			rate_high = ndata->old_rate;
-		}
-
-		if (!is_power_of_2(factor))
-				return NOTIFY_BAD;
-
-		if (abs(rate_high - (factor * rate_low)) > MAX_F_ERR)
-			return NOTIFY_BAD;
-
-		factor = __ilog2_u32(factor);
-
-		/*
-		 * store timer clock ctrl register so we can restore it in case
-		 * of an abort.
-		 */
-		ttccs->scale_clk_ctrl_reg_old =
-			readl_relaxed(ttccs->ttc.base_addr +
-			TTC_CLK_CNTRL_OFFSET);
-
-		psv = (ttccs->scale_clk_ctrl_reg_old &
-				TTC_CLK_CNTRL_PSV_MASK) >>
-				TTC_CLK_CNTRL_PSV_SHIFT;
-		if (ndata->new_rate < ndata->old_rate)
-			psv -= factor;
-		else
-			psv += factor;
-
-		/* prescaler within legal range? */
-		if (psv & ~(TTC_CLK_CNTRL_PSV_MASK >> TTC_CLK_CNTRL_PSV_SHIFT))
+		ctrl = readl_relaxed(ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+		if (ttc_calc_clk_ctrl(ndata->old_rate, ndata->new_rate, ctrl, &new_ctrl) ||
+		    !clk_notifier_prepare(&ttccs->clk_guard, ndata))
 			return NOTIFY_BAD;
 
-		ttccs->scale_clk_ctrl_reg_new = ttccs->scale_clk_ctrl_reg_old &
-			~TTC_CLK_CNTRL_PSV_MASK;
-		ttccs->scale_clk_ctrl_reg_new |= psv << TTC_CLK_CNTRL_PSV_SHIFT;
-
-
-		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_DONE;
-
-		/* scale up: adjust divider now - before frequency change */
-		writel_relaxed(ttccs->scale_clk_ctrl_reg_new,
-			       ttccs->ttc.base_addr + TTC_CLK_CNTRL_OFFSET);
-		break;
-	}
-	case POST_RATE_CHANGE:
-		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
-			return NOTIFY_OK;
-
-		/* scale down: adjust divider now - after frequency change */
-		writel_relaxed(ttccs->scale_clk_ctrl_reg_new,
-			       ttccs->ttc.base_addr + TTC_CLK_CNTRL_OFFSET);
+		ttccs->old_rate = ndata->old_rate;
+		ttccs->scale_clk_ctrl_reg_old = ctrl;
+		ttccs->prescaler_rate = max(ndata->old_rate, ndata->new_rate);
+		/* Increase the divisor before the clock speeds up. */
+		if (ttccs->prescaler_rate != ttccs->old_rate)
+			writel_relaxed(new_ctrl, ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
 		break;
 
+	case POST_RATE_CHANGE:
 	case ABORT_RATE_CHANGE:
-		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_OK;
+		if (!clk_notifier_complete(&ttccs->clk_guard, ndata))
+			return NOTIFY_DONE;
 
-		/* restore original register value */
-		writel_relaxed(ttccs->scale_clk_ctrl_reg_old,
-			       ttccs->ttc.base_addr + TTC_CLK_CNTRL_OFFSET);
-		fallthrough;
-	default:
-		return NOTIFY_DONE;
+		rate = event == POST_RATE_CHANGE ? ndata->new_rate : ttccs->old_rate;
+		if (rate == ttccs->prescaler_rate)
+			break;
+
+		/* Scale from the original prescaler, not the one installed by PRE. */
+		ctrl = ttccs->scale_clk_ctrl_reg_old;
+		if (rate == ttccs->old_rate) {
+			new_ctrl = ctrl;
+		} else if (ttc_calc_clk_ctrl(ttccs->old_rate, rate, ctrl, &new_ctrl)) {
+			pr_warn_ratelimited("TTC: cannot compensate for %lu Hz\n", rate);
+			break;
+		}
+		writel_relaxed(new_ctrl, ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+		break;
 	}
 
 	return NOTIFY_DONE;
@@ -339,6 +324,7 @@ static int __init ttc_setup_clocksource(struct clk *clk, void __iomem *base,
 		return -ENOMEM;
 
 	ttccs->ttc.clk = clk;
+	ttccs->ttc.base_addr = base;
 
 	err = clk_prepare_enable(ttccs->ttc.clk);
 	if (err) {
@@ -357,7 +343,6 @@ static int __init ttc_setup_clocksource(struct clk *clk, void __iomem *base,
 	if (err)
 		pr_warn("Unable to register clock notifier.\n");
 
-	ttccs->ttc.base_addr = base;
 	ttccs->cs.name = "ttc_clocksource";
 	ttccs->cs.rating = 200;
 	ttccs->cs.read = __ttc_clocksource_read;

-- 
2.53.0

