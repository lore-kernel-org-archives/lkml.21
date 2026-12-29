Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506102;
	b=G38t2L1wmJ88D6cdJASpaW3DZZT9WQfFnXxO7l7dSNzV3JVdQ4HYBkUXKgyXqwewVPgm
	 VqmW9g1aRV0TZ6rVEcbE0WTJws9PyQ8A1g1K9ZTgTbGR6Vcmb5daivt2D61OZdRryHziF
	 NsVxM/NTbnljENxFv2Ra5E27zlKBTrln2wMDRu8iJXzPstnqHAYF9su5Ipu262azhyfia
	 IkeqL2DdIgfukvw/R8vuXl2A/Y/mQpWVoET15qA915krvb57dfDqUPxhK+oJ+k8zuRJva
	 t9Qkvf2qEODF88zOdjHrslmztMQOOTXAnA4X+hxPEZ52F1kcCfyFsndGH97yqsKOwBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
	b=lqmq5IZdPSRwZaCQjvD59WPHGC0g/tvQlSv9uZ8u6ne99KVlquuw0DVeoTLsjbbl4/oZ
	 lR7I7ZFWm7OYX9RQhUWu8HzNAEf9MQ46CyDUpv7xDntGtmpViX3MCVgtPMLOBi5mXfeWG
	 QtM1nb9QgE/NGYKvi/PkKxCN+DmOX0a0hjas+Txtvkb4VVsfLKxnM35rcz4u9MlYuLAOt
	 0rfst+qK+uRthTBZcu8YPiuBv8sQUEB58WdywqKMoPKty/V/7gTv7DRMmyA1EQzEdpDy3
	 yOj+P5K1atSks2kF274gxn5X4+WE6gayuod+vSnJnWC52IuDsOT7jMhSSpcMyWqqqYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDuZITKQ;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B44A606A6B0
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B44A606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDuZITKQ
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-6e560e00a86so3391054eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506101; x=1799110901; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
        b=rDuZITKQLy+MEAZLqbZGX4sA96emt/s/HQ9YtQYHNDBA1ieloEefyZ8QtSBOQQtlQ7
         18lQL3ZFgcqItKoo5BNDuacEkYLctrlitO6+P1T6V94z5DJysZfkAA3B3LZj7FjX0AOX
         LVSPcMeIKnwAo9SLQW9HnVWqIhz2kBQtoW0Oe3O+6H/w2q5cIQi1T9MfAHPQACoZVTju
         62ixkwhC2E0UwjhWybdxuykTHoZAG/zhoizSRMCVF58MDxN/kCHkiVCgN3WURjYTeOG9
         /F34hsAIHfbR3UHL/427aBum2V72g/t8QmcMNbsw2AW5cagWoSAPoquqieD5fq6W8HxM
         nHnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506101; x=1799110901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JqJ9pvaWHxWoJndFCM5G7tKaylWDYIvXCTFYzdZl2as=;
        b=II9m+w7n+WxB+nKi2+N1+yrWM2dVfzhegMmwZ/8XqRClluz6G5x62rqjH4onsQj8ze
         Rgm62WCFBFgqcELgittZncjWOKdjplGW/CM0mcqPzZnfj3KjrZ/K4afTFanAUoSqD10M
         lu+qiOC71lVie1UGioPXnglptdON03kSw6Ph1JhMGidXMBiFqsxD3bPX14yyunXp0UuP
         awNVvMIvEbi/d0bLAt0fYDsQttZBIX+ddxLj0gTmdQK0mbi6OfYiv0SAZKAXnRf+2Mus
         8elUPhLhMArgirY9+DJn3j+dDu+kMPgCAE1QOG5ssd7NLA3+VPJ3KPFJDXLSD/lVkTwO
         L7+w==
X-Forwarded-Encrypted: i=1; AL+hErEG05+snGIOweH2Z9lYF7W/Zvec9CAjCjcTrOufkVZMMBPvoC1HN9xM94wWQIHbrr8ZoPfSHf/85UZOr3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeuqg+On9jjU7ha3MMH7djkGQmogLVLes12e468ztoxCVEAtnm
	5yDKXxUHCIHO8SsvMDu604dQB4nNOIXQeeajfjX6slG1jWUjIamryk+7
X-Gm-Gg: AZFdTZeqlPU1OVaCT+WZDRWV4dEmS28AQUHZIHDHzNKAlUUxzB90UuEd4LieYdUoX4Y
	XaI1DXuwByE8TjoTwag2EeSUN6kDsQTEixOOFK6qvSVqVVMntAJ59/nqBe4PQIOU4SHZ9WzGQfv
	rqj++gncpF9DBrc32xb40I06xRYxY3BTzbFBzTI+Vs2gH7Vb4G+lTwsgCIJJDN+EOvHe80Uc+ci
	zBTtNeUXo/LZ7l2W5RkbXJU4hltHRSf8dRFgiShmSAj8DsmXVqqHdwQZnK53Rf9bYtvZ0K4PabF
	AQZctfnFu/uIhnH1Vp2xZ7JX03kXZ9Kcxp2gfvk1IRPS/HoCB73n+Fix7jEErjwTfCdtTVWDGG6
	emMu8oDKgMNs5akm3tAm1BloXcrMhRAmqjZeH+PvDYowyQJS7RhYzuz6DCCgo/avvn1PJHpU6Ps
	6Bpqnn3xQc/GQKAddIWlf0i5oWm7nEV6BqrcoNPP1g+B7ab2PjqtFYtgR1wcRy54OIRnQEaeflt
	oVjs2HWkjjn6TA+go5rneHzO1Lr90cQwTkqQz61LgeCWSM3XtDC744MKt0AK5rsPl1DvTRSFWgJ
	EmBR21RmnYqjoqQ6Im6kAUTXG1jrkKQ0dIXyemyyPjQRIOwTmG9+wav7hyH4V7QtFxZfjZG8/6g
	cndh4SgS6DJ47IzE1/C+rEP349ku9oVVb/gHKk3GMuaZymU2TYaRGn/GaxyPLqOpkT4t5+KFmVl
	iNiJl0Zj/5WiBqL47DV9L7DCmXsATEnJ+4k57IxZCRQxz0UOSBFcBCQkhrLjqrzlPTWuVzwDEzv
	fLk
X-Received: by 2002:a05:6820:55da:10b0:725:fffe:8cee with SMTP id 006d021491bc7-73ac863dc7dmr12543721eaf.76.1798506101117;
        Mon, 28 Dec 2026 17:01:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:12 -0700
Subject: [PATCH v6 05/25] clocksource/drivers/arm_global_timer: Restore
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-5-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

