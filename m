Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214656;
	b=ZrFkcFpVTrxK1BBYqbdmjGNgNRNtjCue51QV8bmjwem0lkDYZt5ayOTs+SugB6B1P78e
	 E0LfecMkOLz5/vpGzfL9CU4frLWFFM13lisiNsfXuChvYNYJaZz7+dFZCutn4DSkQzDI5
	 NQoBCHKrhi552av/AVs0yonZR22d2jdEOnWRLL5kOtatqZh/aG9YnVGsN+PuVmff/JIyC
	 s8pHgkJ55jN3ogeQcqjy6KieHi+iKVti/S5iYL2P8BasxzMXdIp4Vlly+1exL/yd1T8Vo
	 Gd7T/hgYcMFrf3Dc/3QuB0cj3DBaZnvpQCMferqrxIoL4p/ASNXdhpYXZr2S10mZ35Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
	b=4IqbXkL/2KHeimh/fQGkY+qjga2OFvvtF1Dp/io0z08nX6cChOrW6/8U5HtWEbCT5Z7L
	 GXdZgYIrb8zP4r2cmwjNzQAxDgyWXU9nt4/k0kwBKHxFRHIlcfTenYLcIhDSnKT8P/n3V
	 OxrU1FtG0Yu3dVbu1omiwSOlWHXRywnLfkFmRU6aZiKTk/KjbQuxFMECLm7TgF4z3/Bo7
	 MDRSwFct/LS6MhaK1h5m4eV0ZcMims5a9Coqv2/wCugF62ce7rUQ2UavHWPtzbnNRBSzT
	 7f+JEqpJI923HkWoGPuHu4rT2bVOrwEixphd4ReF7+iAOHMQJ9pR3ks77UodewUxO9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TsDaMBM9;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B29606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B29606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TsDaMBM9
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-716d052dc23so1190766eaf.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214655; x=1797819455; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
        b=TsDaMBM9un5nI02LT3W9qhU4LvMH1vlqpoDwqH0p6cCo8pPCjHs624TJVApU1k9dj0
         DGWDH1vFGyuzjCxfEJY6RItpeD5oHQN6wpPOlxFzPS9+PY+FbmEcMUKnAX5uW9oAJ6Br
         /VD89ywwYDZVQsTDY8WXjgkATrf1MnGVjP80G0vAlAboZeZU6VetirTO9aeaPhlWxUgh
         fQIe8eJR49o03w8zfPMXgdQJ7tMUCwFZduqDDPzULsF0gQYGaSMR/5nO1nVhGFvpqT3Q
         4gd1olF8WtI4eHOS0ZmFmiVZHiO/rnrhk6nbs1lZo9yAskwohauURVSaO0xCkfSzjwLD
         miEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214655; x=1797819455;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
        b=18uLBoYsFy5aPVDn0F+qHYvprwhQeB4b1pUGKSPJ7tNAnFmwSMWuXEi2r1AmU7k/xR
         7BOKYtWQC/MmLHbBDuL4g9fr6BnPEgqHOkXdsBkIcTQEmQlu3zG0es4cCSposnlgjnBt
         U9bps+NWshW4SR8pmySk7Id0SKoJW6UXROibRJCH7QZrPpKkUNSsJvtZAaj/TueyJxma
         7hhVWpJRpkATzSOl8dGPpbX6nDzyl4RHH7T5Lh/lCTi0uxKhUbppfwOVK0rK/Bt7Ew7A
         MMM5RjzDFFzOhY74cQwaKGaXJuQ4jR79GEXVUN6P6yVHk7oCWfb7g5/l5qesmCiSDdGC
         KLaA==
X-Forwarded-Encrypted: i=1; AL+hErHwQUWjU2y18Abq592yi7DA5f8YP7WvgiNz19E9Tg+QxazvT2/FfMrO79nlboeMY3stwTN4ycUTEryr70E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qzlMuOwdYzenmMgph/nct1NIvPgVCFLKTcPOOX4AzifUj9x2W
	rtlwfMNgIqQhxhUMSDx15PJW6Aw8kNysEaIED4fpV+PlI7R4Y7qhUFNE
X-Gm-Gg: AZFdTZeWzron82WYlAyN2kX3psTUer2VVHSFZ/hnEFIjwmOdrs1LV+DcE7XPZ3trwxj
	eK90yYi8h2ZRFmJbTm6rfC6wytqELd6kX3OcVeeQW6Fp/p7aTvoUOpDMX/KsdhqudOm0TxRFbWn
	UkWNe5Ug77JsstI4kbxPHUAy72Uo4knqPXEApd35yvf6vk87s2WtrDFdXa1nOHMheFpBD0scPpN
	fDTTj9uCleBp05z33XfncEVg+yJgmifLLCyTxVn2ERdwtQt63Hq+82WuPLmVk7lmsjik6iJsuDU
	+GiXCTO6lswOKBC7aUiZg1QzZlub18p2wpLLPPxjpHjX9mFeTCD2eiPvKQD95fyz7i+g8KxGUen
	1cgfu4oV6MZ8w6tGfenxKd6i0uCjwdojeXFzFJahDacTVuFVSi58V2URJaj6/k34spDJ0eEIrVs
	UIOkfXzm8Qs5Kf/4MXUXYGrynj/b55pM5EfuYq/ZGCG0mmnvX1mG9ebERGHP8Xin+Fq+OI7LMhC
	F/POLqKuMqcUcIsDeA+sOnHwSL9wpQ23jCn58k1zfNZ8JXhtZdim5ODdhdZpLRD+MrMxYd4FCz1
	DBiO6e0+8mkW8C3FhjeXemkZDDvyRtU7lI2bTjs+EY/maKNFx7wqB0AXf8KI0fCxhMVdp54pDtl
	SavXDzh/WyoWngh/TVgWCo6GmRNdCLB69MVV8kilgD6uMcRkYe/0zIirpYXYG49k9/7+aHDHd2o
	73PGGUQiHMNtYX9eGu2pwjw3UwLbhEPR1bmYmpaxdwuCZWe/EIVwsPeil33kW4fhPYumkhB0m22
	Rk=
X-Received: by 2002:a05:6820:2915:b0:71a:e7ec:1cdb with SMTP id 006d021491bc7-71c5fc04656mr5259729eaf.47.1797214655513;
        Sun, 13 Dec 2026 18:17:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:05 -0700
Subject: [PATCH v3 06/19] clocksource/drivers/cadence-ttc: Pair prescaler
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-6-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Michal Simek <michal.simek@amd.com>, 
 Soren Brinkmann <soren.brinkmann@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev

A veto before the TTC has saved its prescaler can make ABORT overwrite
the live control register with an earlier value. A rejected nested
request can also overwrite the value needed by an outstanding change.

Validate the rate ratio and prescaler using local state. Reject zero
rates before calculating the ratio. Save the old and new settings only
once this notifier has reserved the change; restore on ABORT only if
that PRE wrote the prescaler.

Fixes: b3e90722f6f5 ("clocksource/cadence_ttc: Overhaul clocksource frequency adjustment")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Soren Brinkmann <soren.brinkmann@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clocksource/timer-cadence-ttc.c | 36 ++++++++++++++++-----------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 3c50d6892849..16ef62275787 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -82,6 +82,8 @@ struct ttc_timer {
 		container_of(x, struct ttc_timer, clk_rate_change_nb)
 
 struct ttc_timer_clocksource {
+	struct clk_notifier_guard clk_guard;
+	bool			prescaler_changed;
 	u32			scale_clk_ctrl_reg_old;
 	u32			scale_clk_ctrl_reg_new;
 	struct ttc_timer	ttc;
@@ -245,9 +247,12 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 	switch (event) {
 	case PRE_RATE_CHANGE:
 	{
-		u32 psv;
+		u32 ctrl_reg, psv;
 		unsigned long factor, rate_low, rate_high;
 
+		if (!ndata->old_rate || !ndata->new_rate)
+			return NOTIFY_BAD;
+
 		if (ndata->new_rate > ndata->old_rate) {
 			factor = DIV_ROUND_CLOSEST(ndata->new_rate,
 					ndata->old_rate);
@@ -268,17 +273,9 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 
 		factor = __ilog2_u32(factor);
 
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
+		ctrl_reg = readl_relaxed(ttc->base_addr + TTC_CLK_CNTRL_OFFSET);
+
+		psv = (ctrl_reg & TTC_CLK_CNTRL_PSV_MASK) >> TTC_CLK_CNTRL_PSV_SHIFT;
 		if (ndata->new_rate < ndata->old_rate)
 			psv -= factor;
 		else
@@ -288,13 +285,16 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 		if (psv & ~(TTC_CLK_CNTRL_PSV_MASK >> TTC_CLK_CNTRL_PSV_SHIFT))
 			return NOTIFY_BAD;
 
-		ttccs->scale_clk_ctrl_reg_new = ttccs->scale_clk_ctrl_reg_old &
-			~TTC_CLK_CNTRL_PSV_MASK;
-		ttccs->scale_clk_ctrl_reg_new |= psv << TTC_CLK_CNTRL_PSV_SHIFT;
+		if (!clk_notifier_prepare(&ttccs->clk_guard, ndata))
+			return NOTIFY_BAD;
 
+		ttccs->scale_clk_ctrl_reg_old = ctrl_reg;
+		ttccs->scale_clk_ctrl_reg_new = ctrl_reg & ~TTC_CLK_CNTRL_PSV_MASK;
+		ttccs->scale_clk_ctrl_reg_new |= psv << TTC_CLK_CNTRL_PSV_SHIFT;
+		ttccs->prescaler_changed = ndata->new_rate >= ndata->old_rate;
 
 		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
+		if (!ttccs->prescaler_changed)
 			return NOTIFY_DONE;
 
 		/* scale up: adjust divider now - before frequency change */
@@ -304,7 +304,7 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 	}
 	case POST_RATE_CHANGE:
 		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
+		if (!clk_notifier_complete(&ttccs->clk_guard, ndata) || ttccs->prescaler_changed)
 			return NOTIFY_OK;
 
 		/* scale down: adjust divider now - after frequency change */
@@ -314,7 +314,7 @@ static int ttc_rate_change_clocksource_cb(struct notifier_block *nb,
 
 	case ABORT_RATE_CHANGE:
 		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
+		if (!clk_notifier_complete(&ttccs->clk_guard, ndata) || !ttccs->prescaler_changed)
 			return NOTIFY_OK;
 
 		/* restore original register value */

-- 
2.53.0

