Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214655;
	b=cI/pGFUj3vQoQGSS1Jv/pOlEx6t2O2xg7XHAmGozEbc0lOYDfWADE0nn5TxWQxha6vK1
	 5pSKqpiP/48U8vXHTF/SbKB622FjT8nEVrHDbwVWKhKAC8uxKnevcmcT9VmSajuxeKk7V
	 xE/d5Hr0us/5/haDtCDZ6+Ecm2VCgchkaYKqrtSe/dl1Hr9IWYiZLzqTYEGebCbnOroIe
	 6Ju0OuYmvweg/knapMX9Outsgji0/I9o8N6F6PmhF7mE6IvUkMdfwFN89L67IhaHKI09H
	 6dAwgWf8JStRQgXEchIoGBEbVhBntIV4GODjDCxRS6VhG5mF681lNsy+5shq+4F7RWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
	b=dVn/aaX/SY+Ly+M4IQJdqHRSpD7rB9dYaipkWV7FoxgBM5JuzsOzzGx06umw5qwCaARY
	 BSyuRQf0ioipwqaW42WUFv2K645ONFCq91Q689BtgzMGFQUHXNudss0wyxqqcTiULPlZg
	 6GleJJooPE7btzOjcSg4sWafUmKWUikMGHzkuMBxeGlxGvevy/lbZ1dtytwIf8p6+UugU
	 lk+W/Xd7GLSZn/ii2lCCSIQPLWoowURO3dBdxy21vJxicdEGvbGSE6d30kfi9VAd5xFwr
	 xRavuvsZBw2/gUtWmryrHOqNAQ2PvBBtNpfh4agoizfA+pWpbMaGsycA3DVEkZRYniQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C7/xHQw2";
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1F160A261E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E1F160A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7/xHQw2
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-48e9476e26aso1002986fac.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214654; x=1797819454; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
        b=C7/xHQw2oC7L8CYBxpCVCuopjYM+5XUacodjlAiSIJVDElLlxNmxwnabFnhRxe6ro3
         pYMzHwriNfwpj60I/OxRs6u2Bq2lcNYhW9KmwAhcjXTR+tNBygGN/KjutkNKbUOQBqCO
         yuaV7ZjMSmQa/gHPN9xtO9DsbaS8SFQss1WzrBS1nsuDyGfIE0jhBkDn1yfTw4gRn+FY
         vTHVDfaxpRr3mZmQFtGerRfykwqGfDntC9bVsmnpWDc4Fky0Gt5Nef8g0So4XINxGScw
         ToXNX6ZlaFeg74Db41X4np5529EirujO6rpvR2TCY3esXV/TgA3w+ge9ZSZdhWmqgI4c
         ZbRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214654; x=1797819454;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
        b=JgIFo3rqyrV2r8kL2YYOrnKolbGLJlJ6wE+NoMFXgxf19LB1cFmh3q/dU+rJDXi3cm
         2hisVvdK69MisCgd5D3kkRGai8EgkGkCrnEIy8DWnd49dJfFGHKE47bjeaz9rstsCnNV
         WRFbZPuPvVAD091IFbIe/TlOVGpMdYBRy3qjGAYb1sOOi6TN2ij7XMiHFamwSSVsYjv8
         Q9po4ZXzkfgOsQkFId87AAkZrmDFTGlskdE2mTxjoahEdjIo+VLdTcSMA63a673Hbk4N
         bTxcnVVW0jmbd8G8cZslm6DJ1yXvWByjJ3+w5f5EOO/PUd0Ybj/+fAhDqCwomWQQAmH2
         /w3Q==
X-Forwarded-Encrypted: i=1; AL+hErHFqQiOTn9PL2EaNBQmSkLTOVh+/lnbuLcc+7l4u0U/IniUNyAdPDuOQjCL3T+L1tHJUFxa0F7oDAn5hmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXp2XO7ornGkLStXwzl8AUARQnfZaq07B/xJJKFr2ruRrNpmo2
	xJPrqdTs9XYadsp8IQUMRsRWM2AcBmPO70PSdjMnfVrqgRPpz6cII3CO
X-Gm-Gg: AZFdTZfuSn24BGX5l3IfNy0CStViOCthdsClne7nb5mWTmSN9ba1QqDUmiysAYMyi7j
	tCCezmN0scjc0hKGmUIqRUPrx9wKq//MgulFcWd07urraGpnjFDsv2BS7VO2gf1FwhQVfxdBhvz
	8haGNMuzXIEZCpdspG2WtwMYnqQJlB2KWlAd+x5OIzHjYTNc+ESZIBy6/kGd/kfDNXdw3DIUVzL
	G1PIGDRJrdHsZFFxcmHHi0/5ajKFqiLrq6abC9gPcczl+Lw9QTfWHUoGm3uUWSxYVWzGkNSE4no
	xx0jNGYacwwnzrc5G6o9JOAgP+XxQP9A6YF/iST3P7Obqk2I8puTEofVuJkqkBqvk687gZ/VhCq
	jsu7NJ45RE2rpcOJObf8JMs65bMWDroCDadw8kghk7YY1gNQZNypOTe3gTPR7Hj1wbQXJDqP5wW
	5o06MZakp8uM/4bH2ntMOeBK6IM8u8UsDmAJpzD9sP7S6gDmkT/eph0SOLHoKbsgKEI2Qwme4Xz
	cuRXNRRyx3HxDTQ5k0df83q1S7nA4x9/7HwV4nTBSBqj38gZbbaWcfPv9+v3kosDXMbbC1HAdiE
	EpWik4QWZNZTYGVPblNWDmsYaKFnDGdlw2eDwZf09PH9VLCNUWwRytVMhGlGN4ik9jH7GX9ODJv
	YQ9uMV4faN2X92REI1NMfgiIjtAduOzk+PtEiPRb4iR3XD+p/mT3H4y1tM/OreBHLl401XXrp8l
	nWpYCucwQEfq0W6wPYxbCRJi5DaZS2j0GFuFX6IbAzqPWnQn0xi/ul7mi+fhUvI17Kgoerbioe1
	mQ=
X-Received: by 2002:a05:6871:2b04:b0:49e:d4c:e6f0 with SMTP id 586e51a60fabf-4fe2c0ba955mr6117174fac.46.1797214654209;
        Sun, 13 Dec 2026 18:17:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:04 -0700
Subject: [PATCH v3 05/19] clocksource/drivers/arm_global_timer: Restore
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-5-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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

