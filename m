Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383557;
	b=CKxAp+Vrs4GEUyRs0eEsijRAEv7NUxDLTfgRfpczhL5ypXld7pQfPeMp4twQtuK9f1eE
	 eBYdZtqDNMX8IjO/tUY2oDiJya87eXlLDqacq7B3Twf+iwtymgpcmHmG7/vESmX+EffrF
	 bckIUHCqjP7uIwLdy12gbOwzxB9xnb2qQOcFPfci/4QAjEYXHcPUUnz7KFaqGXK77mwYn
	 S+8lM9T+4c4oz1GRhMYclxBDLEAlHH2TC2E4dlVcr1ypQNNxaHkiVJKyqTJRdBmdTDUl+
	 P6S6tB0qZkSUH4K4Glmw6Kvp1G/1w/EplGonAazEFqU3rRbVZSGghRgH+fC4AVoFBxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
	b=gBzdIP9zTPBulaorgxLp8/YlNxqBhlj+YF2+VYIm1YFxVWf90VTmneQC+sS+mIJH4HDt
	 qVMitc3VRiXcvgwF2Ld9fnJVLLMxFDVrTEBD4vxOQPz+IWru0zezfnGSpe2EK4/IwTjLM
	 qD6fWZ/Oru9GSC51Wb7PxpD7dVfgJBGVy1/Z84JudBMF78aKCgttVV1os+PvUx75CNbV7
	 TkbCCLcyrfFBS8qGrsBaroVJ5DbB4XXbLnB7HMfpyIjQ5j7qMeo8VUeOeVwiFuh4wNASE
	 r5Y2EDdznuCeTzfVtpFa/MeJVg9n047PktyCVwcgbaMDgYqcIhjCEhinti8hjPwK9dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vsWhbl/f";
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8B0606A336
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8B0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vsWhbl/f
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71c590bc244so648398eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383555; x=1797988355; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
        b=vsWhbl/fwDEjfbKcJBx0lEBCZ6/oXMyaRa2/S/XJW69GRujfeVysR04pnjkOAiZyuf
         KR/ztFgrFuk6uNvKRUFTRXsdCfcm5UgDbxSL8EfE6qRkwqSSBcsmu2F1E1wcicNviH8x
         kXqRP5IoeulTGGN+QAXxznD5CXCsQO0d7eCX7ANg2qyh9x9az2Mb/EyiGBYb8vegTLNl
         s9eV36FF2a/zn1XrdT9XfVAP6cGQiiiXXY1Xw8rgUGPNMBjy49Vk28ipWa/KjDlykTyK
         IEN6Sz2ZOhzom5Y1IA7d2qI0msFU4baoHT1eHi0v7zBCtY7C1dKoxBMCB4gdsG2wmqO5
         EPqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383555; x=1797988355;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
        b=PVbzCd0uJxv1PQzsADPCzGMPTVx8TOxPmMglC7Muqb17EgQEO1CYEF/N5wVLbmQ7EJ
         ZOFZGo+jf13RjSKhfCKZGAP9F5Cu10/M5qeFNiDUhrWaVO6uuRe1jhE6FG4TBFyBYI1/
         g/gQKeK5QLdwv4O2mN8MYgzqVXSN6FrgOe0Ze2d7QeHgp/UBE2bHk5ShxF3Pzx4XjwTX
         xMdqbkQFpgFIS6zdbyB4bSDQZxrQ11jwIolvFW+INGFfp2phPQY/tHnF3wvLLQxp7CZM
         jJyziN14hMoy8GBCD3h7cush701oiUjFrYEAVOFfiXNv0593+sHUtpD0m+lLmPBcj+tb
         7MYg==
X-Forwarded-Encrypted: i=1; AL+hErEda9+IOQfv4H95khHHsT3sRsXZDmLN7PTHt62RNRvUAd3Gb6gwdAVbvt5kA7770GjZlZjyQq4JSndVvlg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGDaNzJonsm4ZenM0Csa9f+xgFs4T6ZWMi8X5aK2MXE8tvO2R9
	NifqrL+34qEDMUggGC+u79G8UyuQ5tazUDU7mLSssqKPhSiI4RVwD9zd
X-Gm-Gg: AZFdTZdQo+2+0UEwsv2YZSZV5wC2wrCk3209GMfrDa5uXyOl3DsOYzsvqJvFdcoRMrk
	gy53GYusrUcoFbXCCPrRXkTKxN7S7yaRpBuyDmq1TmALB6otTFiecuID2GITavzxMFNiAHW8kL6
	hua9fHFWRXJVBf7gzu9Z6o8YGWQUOVyI9O0NZ++NJ8sBwGvUFnb8+7u1gLZTihRSOUEgeiBZzEx
	HikfuFUl4xMhXI4PStFgkKgIznMGdn9jqRfxkOixrAvE46UMVT3lhWla37r/vRkKNpTeyqQLX9U
	JARPcowKN77E/Dfg1mQ/56Qw/FpXUXzOL1T7piX8aGS4QPBI/nsImtVMXWOCBfVgZfATc3PP2Dd
	WpFZS3OFxedHdrMNzpYa8CnuivytzLL5pyC+TWH3+MxZYoXPcW4GW+Jos6llAdcOuXTIbwf+/rr
	J6mo6RLM4tkg0hpqnGoMFKo04JxCElh4VEnZNVjgXYld2EGWdnE5niThXs9QN+WJEVkbRKs7S7y
	yeMEPeKrhXO2TD/uMwPKm6nJQFF4ZEYAB40JPxpN4y97ZbX/GxfXgqwvQR/UukXlvSyaHUJjE2a
	igfOHVnqmuh927OWEhI/LmQmm72MX5WSapCZNtjveB9CFGrHBuD3KwWRb12Pxch6L6ARYGal6pP
	I5G150SJxqC7GrU8FMQW4h8Jx7o+k4quw+Fzga3mGdmcZIQwY7gdCBxoAZEQTkHEU1y5sJXMWcJ
	kBg15arJ72gEJ+ya5HFMr8dJ1kXBu6/OtuWNhZSCSxKwQ0MWuHCNUmgKEYdoabizfxeeeRz5yyk
	GE7bLKoQ3FoyeSKosiSBm3k
X-Received: by 2002:a05:6820:1691:b0:71d:fb90:4b04 with SMTP id 006d021491bc7-71ff81a6b29mr499568eaf.90.1797383555373;
        Tue, 15 Dec 2026 17:12:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:16 -0700
Subject: [PATCH v4 05/20] clocksource/drivers/arm_global_timer: Restore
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-5-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

Reserve the notifier state after validating the divider. Remember
whether PRE wrote it, and undo that write only for the same change.
Apply a deferred divider only on its matching POST.

Fixes: 171b45a4a70e ("clocksource/drivers/arm_global_timer: Implement rate compensation whenever source clock changes")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Andrea Merello <andrea.merello@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clocksource/arm_global_timer.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..80ddd8856359 100644
--- a/drivers/clocksource/arm_global_timer.c
+++ b/drivers/clocksource/arm_global_timer.c
@@ -50,6 +50,8 @@
  */
 static void __iomem *gt_base;
 static struct notifier_block gt_clk_rate_change_nb;
+static struct clk_notifier_guard gt_clk_guard;
+static bool gt_prescaler_changed;
 static u32 gt_psv_new, gt_psv_bck;
 static unsigned long gt_target_rate;
 static int gt_ppi;
@@ -299,14 +301,18 @@ static int gt_clk_rate_change_cb(struct notifier_block *nb,
 		if (!FIELD_FIT(GT_CONTROL_PRESCALER_MASK, psv))
 			return NOTIFY_BAD;
 
+		if (!clk_notifier_prepare(&gt_clk_guard, ndata))
+			return NOTIFY_BAD;
+
 		/*
 		 * store timer clock ctrl register so we can restore it in case
 		 * of an abort.
 		 */
 		gt_psv_bck = gt_read_presc();
 		gt_psv_new = psv;
+		gt_prescaler_changed = ndata->new_rate >= ndata->old_rate;
 		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
+		if (!gt_prescaler_changed)
 			return NOTIFY_DONE;
 
 		/* scale up: adjust divider now - before frequency change */
@@ -315,7 +321,7 @@ static int gt_clk_rate_change_cb(struct notifier_block *nb,
 	}
 	case POST_RATE_CHANGE:
 		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
+		if (!clk_notifier_complete(&gt_clk_guard, ndata) || gt_prescaler_changed)
 			return NOTIFY_OK;
 
 		/* scale down: adjust divider now - after frequency change */
@@ -324,7 +330,7 @@ static int gt_clk_rate_change_cb(struct notifier_block *nb,
 
 	case ABORT_RATE_CHANGE:
 		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
+		if (!clk_notifier_complete(&gt_clk_guard, ndata) || !gt_prescaler_changed)
 			return NOTIFY_OK;
 
 		/* restore original register value */

-- 
2.53.0

