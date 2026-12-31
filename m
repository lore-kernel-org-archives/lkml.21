Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678451;
	b=kmmKAoKWAhjsYjEQCUFQ625rnC9xbyZk671fCc7/uDqoP3veyOZSILGy1r7FcvailkxB
	 YWaS6NWkptS+lnEWeDZwKRz8F28RVdYmlHWfJVuheH9zJ1nn8p1UX5lDPiFx+N4drbO/3
	 zKmAWZpDgXDaIi0/hiSsmOrQRHiGqt748V2gfuxfdyC0A3xPAvAytcAwcgEONZJA8i4BC
	 rvZ3CoSv+j2P54+Qtf1vrI24EaVZBMDE4GCtOyWQN0/IFJrNfRZxbQk1IeF/vW0A1emP8
	 EntMzQNs5iHQZ6fOuevU82dS1+hwxxZ+VnRRa+le9hcsYondX6O5vgAH1corJLZNaig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
	b=ZM4YZmFbfm6iL/d4v3Hvv/3kjP8jiwBeSTPczmuL89sVQFlHEDRe8caHb1JNpUQ+rA+9
	 bUqSAOAOr/6QWqiVyRGemUmTE1b0diQUdk33d7e+MBkADOvj0+faBm/cLZRd6c7SqdMAf
	 //9Dp4Lm5ZmRAfTH/wbxBkcM7Br5JiNCY1XbXeJqBgQP2ZrxmbCUaeFfzk5y46JmuNmx2
	 FKaQxY2lTjF3u9raGbiXEJYVniW+TwuqQ7jiXCZXjF5ZHXrO+i5qyBvsfIhUpHc6NQrOw
	 KO15xtpfz7zp1qbphVLDRRjpMcnZIV727fNnadB+Z1jDPcMH+reCSq/vdgawwLhs62w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBBWpBhJ;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7BD606A6A8
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC7BD606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBBWpBhJ
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-48e9476e26aso2835948fac.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678450; x=1799283250; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
        b=OBBWpBhJp4M6YAPlp0dpRjAsR8qfdLzj2c/zoDsLHgFoNyIePuOtN/+UAaWSJ0HPJz
         vnJHVZ34KPZzCyIpa4o48omc3I/eYLRBJqX974h0XZyl+tC0YrGPeVdyTOEYxg8HQ+Od
         PA6OJG8byhv3dFKi2TmU73TUVh7OyNr50LNibBmwCxBgfCD65wIyhATnkfssC4UI3T/g
         n5fNNVm+DK2EO54h97DoccklMGa8lwaMQEaf3Udnij4B666pcodne4jLBJYZOYyQ5AJQ
         ET9eDYGvC0PAjFO9RDsw2G1m5GRCaO73/+Ckq3ieZayFvd7saHlnbkpPtpP9ivaoT3/1
         a2gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678450; x=1799283250;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
        b=RYn/c/17YZ3sBlxpeMms9uAZQvHHk2TgusMpEdUW8lPhnlAmehPhupm9J0TNv8I+IV
         Sf9Eq3nmRx0Dm+Lq103mxjxkzmPdP+4ZRW6Cn6Yf1/lzVpZ41AAwZjRk1W0znO69GoBJ
         Wn5VNXFnVOGX+2Su3YOwP+eqTP/I5f6zxrlB9g7FK90QsfyhNNEqul/9YZR8e3QewN7c
         5O/6H7EKbXgsOEIUyaERPZ6JzSo5iW1GuVPmtWtyczs6FlDKo1pG3AJIz5UZp2JuIJt8
         72iQ7oJ+1ObToiWo3xSGFjjn/WySkwj4b5AnubX5zwf6JvINdYHvygESOFW5r79gFOkt
         q69Q==
X-Forwarded-Encrypted: i=1; AL+hErGD0i+ZitsPe2XRYRz1nzUt37jS19Hb/hiVv53+B3p21CcHLBe4HJzWhFY9VWR3xttIrAlqGxlj1mbRsHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGILbzA5Y/8DLbsmb/YcysDdCwKGBuRpVR8m1vDe6cgZye6Vc/e
	ZG4tcAPdjlX62y3XCN7Qkpkfxs+uUtDWkl4/nULVb10BfPumKb6dt+xg
X-Gm-Gg: AZFdTZcgRgWTMiICQchKfWeT92z/ofPaNHKgUmZCQrUUnRbQ/VG0umpnjeuUB2YTPeV
	XODYwO9moqqBZwT40bfLqyhPdGGMWWLopEn59Z/6j5nl2ZCNH1ASqRovmVFd6lk0Z9/8L/Rk9AD
	RZ4efeBE0zkpDoJomhw1uMPIeuIbh+E6Qj4aaBIpyceDdrxCQVTmOUmI81m0eFDMXxyS29oTTTO
	QzW5mhhwdq3JhFv6aB9rDTc0uG3hTJCJDEBjxzBJU4nJYXsFCoFzXCLj14GysFY0gko1bv0BFc4
	dLjyWSKBn3fav13gPR/nQt4ya0z7tt3zP0g2r191TmYpq2Qy3Cg7k8/T4xyuhh5jomAiybLBOTT
	x/Ug/4efwAcyPJq2s7RFkrN7an7xbkao/D+sZcFe28Wvk6duHgIggUGL8agZnBJY4hRkOo0JcdW
	DPUJb+gW0bUUCm8YEemRd+CunvQQ1h9p3BxIFhpd443pLgIdI6HTIshUVzLUJPMTBAwxBzb7S3h
	pGlrUYOudsc1Bo6Fh3JNoFtp8a6g4APAlQ+LWIg+Qv/Rwu0Bh91sD/ZFZTp8ezIgDnfE0JbxCmR
	BsdlGyiMnIHOlqxIiKLNAl4QWFC6re6GZg5UeKTnhK/yJf/Mfx749lQ2dYMO3OIAgBhD7nHprca
	SolidHLPz7UnBwVg33YcJFZjwx7xh2egxDUSQd7NYhWKiZKubc/7QoNqQz5MN+b/EG31m3yN8D4
	PrRHGbZ7xrXeWi42CBP2gMd6lK8duMU4AKo5GynSJZjMX6WGsxknmVWuWnVBWQowHJxK/rvMhpP
	YIu
X-Received: by 2002:a05:6808:23ca:b0:594:56d0:7b32 with SMTP id 5614622812f47-59456d08042mr9258311b6e.26.1798678449837;
        Wed, 30 Dec 2026 16:54:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:32 -0700
Subject: [PATCH v7 05/25] clocksource/drivers/arm_global_timer: Restore
 only a prepared prescaler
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-5-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Andrea Merello <andrea.merello@gmail.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev

When a proposed rate is rejected before the timer saves its divider,
ABORT can write a value left over from an earlier change. That changes
the frequency of the running clocksource although the clock stayed at
its old rate.

Reserve the notifier state after validating the divider. Write it
before a rate increase. On ABORT, undo the write only if this notifier
made it for the same change.

Another notifier can adjust an upstream divider in PRE, leaving the
timer input unchanged despite a faster parent. Remember the rate the
prescaler covers. If POST reports a different rate, restore the saved
prescaler for the original rate or calculate one for the actual rate.

Hardware reparenting can send POST without PRE. Calculate its prescaler
from the reported rate without using saved preparation state. Ignore
a nested POST while an enclosing change still owns the preparation.

Fixes: 171b45a4a70e ("clocksource/drivers/arm_global_timer: Implement rate compensation whenever source clock changes")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Andrea Merello <andrea.merello@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
---
 drivers/clocksource/arm_global_timer.c | 93 +++++++++++++++++++---------------
 1 file changed, 53 insertions(+), 40 deletions(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..237660661116 100644
--- a/drivers/clocksource/arm_global_timer.c
+++ b/drivers/clocksource/arm_global_timer.c
@@ -50,7 +50,9 @@
  */
 static void __iomem *gt_base;
 static struct notifier_block gt_clk_rate_change_nb;
-static u32 gt_psv_new, gt_psv_bck;
+static struct clk_notifier_guard gt_clk_guard;
+static unsigned long gt_old_rate, gt_prescaler_rate;
+static u32 gt_psv_bck;
 static unsigned long gt_target_rate;
 static int gt_ppi;
 static struct clock_event_device __percpu *gt_evt;
@@ -278,60 +280,71 @@ static int __init gt_clocksource_init(unsigned int psv)
 	return clocksource_register_hz(&gt_clocksource, gt_target_rate);
 }
 
+static int gt_calc_presc(unsigned long rate)
+{
+	unsigned long div;
+
+	if (!gt_target_rate)
+		return -EINVAL;
+
+	div = DIV_ROUND_CLOSEST(rate, gt_target_rate);
+	if (!div || div - 1 > FIELD_MAX(GT_CONTROL_PRESCALER_MASK) ||
+	    abs_diff(gt_target_rate, rate / div) > MAX_F_ERR)
+		return -EINVAL;
+
+	return div - 1;
+}
+
 static int gt_clk_rate_change_cb(struct notifier_block *nb,
 				 unsigned long event, void *data)
 {
 	struct clk_notifier_data *ndata = data;
+	unsigned long rate;
+	int psv;
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
-	{
-		unsigned long psv;
-
-		psv = DIV_ROUND_CLOSEST(ndata->new_rate, gt_target_rate);
-		if (!psv ||
-		    abs(gt_target_rate - (ndata->new_rate / psv)) > MAX_F_ERR)
+		psv = gt_calc_presc(ndata->new_rate);
+		if (psv < 0 || !clk_notifier_prepare(&gt_clk_guard, ndata))
 			return NOTIFY_BAD;
 
-		psv--;
-
-		/* prescaler within legal range? */
-		if (!FIELD_FIT(GT_CONTROL_PRESCALER_MASK, psv))
-			return NOTIFY_BAD;
+		/* Increase the divisor before the clock speeds up. */
+		gt_old_rate = ndata->old_rate;
+		gt_prescaler_rate = max(gt_old_rate, ndata->new_rate);
+		if (gt_prescaler_rate != gt_old_rate) {
+			gt_psv_bck = gt_read_presc();
+			gt_write_presc(psv);
+		}
+		break;
 
-		/*
-		 * store timer clock ctrl register so we can restore it in case
-		 * of an abort.
-		 */
-		gt_psv_bck = gt_read_presc();
-		gt_psv_new = psv;
-		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
+	case POST_RATE_CHANGE:
+		if (clk_notifier_complete(&gt_clk_guard, ndata)) {
+			/* POST reports the actual rate, which can differ from PRE. */
+			if (ndata->new_rate == gt_prescaler_rate)
+				break;
+			if (ndata->new_rate == gt_old_rate) {
+				gt_write_presc(gt_psv_bck);
+				break;
+			}
+		} else if (clk_notifier_is_prepared(&gt_clk_guard, ndata)) {
+			/* A nested POST must not consume the enclosing preparation. */
 			return NOTIFY_DONE;
-
-		/* scale up: adjust divider now - before frequency change */
+		}
+
+		/* Hardware reparenting can also send POST without PRE. */
+		rate = ndata->new_rate;
+		psv = gt_calc_presc(rate);
+		if (psv < 0) {
+			pr_warn_ratelimited("global-timer: cannot compensate for %lu Hz\n", rate);
+			break;
+		}
 		gt_write_presc(psv);
 		break;
-	}
-	case POST_RATE_CHANGE:
-		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
-			return NOTIFY_OK;
-
-		/* scale down: adjust divider now - after frequency change */
-		gt_write_presc(gt_psv_new);
-		break;
-
 	case ABORT_RATE_CHANGE:
-		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
-			return NOTIFY_OK;
-
-		/* restore original register value */
-		gt_write_presc(gt_psv_bck);
+		if (clk_notifier_complete(&gt_clk_guard, ndata) &&
+		    gt_prescaler_rate != gt_old_rate)
+			gt_write_presc(gt_psv_bck);
 		break;
-	default:
-		return NOTIFY_DONE;
 	}
 
 	return NOTIFY_DONE;

-- 
2.53.0

