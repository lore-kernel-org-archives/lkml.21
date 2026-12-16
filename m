Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383558;
	b=n8ICtqV7436nEPW8CohRsl9HQkpY1QZP1SphpTfv/SGNT8sTWUHw7ckDuHCpZ1aUoRLw
	 qBvhf+d3g+C+vwHSnqEBPuxOBfQ0XobMS8ELZNGwJOD/+67HdNXX8DWcw/8hVmziSTQ3X
	 XAQScPFATuOmoX9RusubiLabqduH/j1s5uyMSTdK/qaukCsnbPhlUxlDqJEQPntKN2t3e
	 O4ZNPExxCcilAJHU2QfelxuqL2z8BFNx825sHzHtShbDThd/QeFT7zL7kaiO+VFlFOGMj
	 ivtrYlT7e2FPYLKiaPmbYeMM82FMJ1mwBOVHuJneQ9YgIZh99iBCbcMufarsQFN5jvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
	b=Zv3O5qDk5jifZ/rVwFtaIV5NRNKEudeqNFIKnTG9EZ324KrZlMxDnR//BaEdOf7o8zWX
	 Sz9Q5dgvdx5k0kAHvhxdRDtaojNO36exhR3/+c9X3VRXGnud7wFf/FkId7CVO4bI3TCvq
	 49KEZPmDDmBluRSCh5TKvnLSdVzjd0/KgQPoqL2+maXlyS2VBI8vn/lxh/ISjtCc5Pa8l
	 /x6my7ig6kWmaFMcSx20pTZpyjc+UBYFz86zsehjz5cdztofG1QdB41tb2BGIBQZP/qOv
	 xqxKWcb+9Hh2wYldWiovvaQA1cOm3FaHo7YS6GNYwX0udUBU1crG+wex3NGRK39tMkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKXc1bEC;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7257F606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7257F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKXc1bEC
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-5722bc8ddc5so513691b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383557; x=1797988357; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
        b=qKXc1bECBX+BdkPAvJLLan1SdWrvm4asjFb3T4E9bfvKr11sskQceON7f2Mqls4oig
         djS1Wsvu5JFhjkQNuxuG1SmiQD6IzxfjHS1Oe8/MzODvg2prkLHRl+4Q73XojKzYxIE2
         iSxtgev2anSdxmgJNAEqmKU+A8KysRjaPPgu6Z+XgpFuz3cCnBlpVDwkLD+WINkIXRzA
         6+nRXboDoE99xnJu8OlsogMdGNa+0usa1sLeNc7jDqkNdF1tsTkykg9sLXY/3LrHKI7g
         s/ADcslG0xcHFzBzlLm4bJzTR6ecF42/XUM8xx76TAi/LkoxW1PP6kFPLfao8Oo06cnv
         eU5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383557; x=1797988357;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cd6DZPOZVL9m2lqAPIKC/LQzthT5hTajl2dedhCaFYA=;
        b=Nejld31WywG37yuf5Ywt9LTAnfTemm5Ho8HdT2i3DemAPQnGBZp8NB/uW6QQfwA22Z
         EME8dvM7zGgyFn49f+zYGqcaXBZJ6XXKpBxjrtozZdV7AgC6k+vqQCXUhReKtmv0e08J
         eTqln3szXGVdbT487gDvJHNw9xLE1WOxW9LS2Ng0TDZl73i5kvr73XsLDmJI+KXeUo2m
         XB1eia6vQPbpRDxXlPzTGGxPSH5EQDOKuMy0RnYNVD7mWF2uAN/pQx2+vCbgbRUb7WVt
         xZDpN0xke36rVoqSuov/lDqhwRm6YRsT77aMc/kRrRSzFEI87zPBKTF5TyQUePUTzRiR
         LRcQ==
X-Forwarded-Encrypted: i=1; AL+hErHuUuERrtEXkl2pG8YgWRchL1PyjlgELkB5uT9b6E5Lniy+O0wEJ3iUdhFw6JL+H80hBb8NhvWG9x2B8TM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5IfxlazYGgcfpxFdsRTOmKN5h9dmoJrvmORyPFIDwCv1mz6Kk
	AurSErxPQxrov7UqX/u783NU8KJWAXeaTFYkK795Ol6JWGB10F3xj4Pq
X-Gm-Gg: AZFdTZfod4UzDYrS1JZkYNHPz03rSWgmKPHMARtM0vqP5JC7caJ5/sRsTNwQO2huIdG
	iGGJFwAVXKODnHGIz3wx/KqQP2uynv2wmpDZjeAUi5rhrWY5yzcSLRFrB5+a9gMPwuFyWd3JIWo
	LXt+uVTjeq2aURQtczpJToKvVSUmyWtQAcktTB/oumJ/OicthJgk4UTHzYGxTaoPr/t3242Ivxg
	XCGMbU/U6kzHhhBeEPFrusSmlqdXRDEejcmIeGRLjozDNMyhfVUsAodLg4W1Rtn383LragYwf1Q
	V+cCYhsMhBn/w9Nv1pHKD9PBBUAo8VxywcI56T+WNukgithVjrxe/LZVPri7OlnfgbLnXFIA9D8
	uhmcchybZkakUKggL7gQIDQnEsZL+QHcaNrQmR0yUz0Yq8v10M8sLlXu4SK6KEGTlw9R3T1p4ev
	VQTcg9jd/RHHv7sTnQpN0HQ+uPdRfyXLn+mpgAqOUZtkERH5x7jeyeo9bb/PUgLlu57eq+1ennR
	x21XRVDBl30j93HqHfSk2R04Y7TU75Uo1GiofYjR966ctCXh1HsYxAxd7b1Z7aM/3O/eCxlWDRN
	FCnzZOA5podigw+aDDIhbhiwfwwswLxgL6QNocrfu/HPLxwzoVS51R8ChiaOIY3eOLbtj6e1PyK
	Ne1OGTaUGEbMo8azpX+EGwiUD7PIivLPXKYI2ufZI6synJGSP/qw8dkzH1+cUqL/EJmWk1SFmzn
	0aqEdh+PYO4VVKojQED93TqZPVnkl8Y+dRK1AAn3n06qe76Ffb1qQxnRY6Vsm5tM2A/P8WnUIA1
	pESV/RFzBUkjW1H2+wpLaUB
X-Received: by 2002:a05:6808:10d3:b0:4c4:a240:9c3a with SMTP id 5614622812f47-582422f1b7amr734165b6e.4.1797383557277;
        Tue, 15 Dec 2026 17:12:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:17 -0700
Subject: [PATCH v4 06/20] clocksource/drivers/cadence-ttc: Pair prescaler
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-6-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

