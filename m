Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383550;
	b=HAD3/jSPhdh+VgDg3A210vhgj1PvoRmkNtPmKN6eNu2coLQvSbH7NY2pJS95ySvuS+Mi
	 SS+Zr+2F74mB7sD0jpOMV/Q7q26XLvGxSe7YKECHNHoKfzrcOOyW2Z6OK4iLs0KLXu8EB
	 qZ+n5jxxocyFuuTN1lJRJcwca0WBaCX6GpQSvdqn/xfgjYyJeuJ4cb4A6dUGP494M+3bz
	 DRU9oQjLgDBAbgIdIcW1SAJHVxE3u1i6Dq0T9eOYPaFqBk07mTjQNvU81zgKn0e0EPsIj
	 PKd9bNBWA8vmK6+4x2YHHvmJzpHXzPWpNIxszi0FwtKy+1w86ErGZ3ijPl1WkIsv5aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
	b=RARUi75PsSI8LIPwYiyMmKkPE9usD9QxJCibhG5Ep6jxo+UeWAGs/hEDnvwNoLo3EBFH
	 xAiflqHrrsbpL4RhprZU2aJRwm2/QvMWBf9JbVEuDb48eEWct0A+PByars43ld0/F5DOx
	 Xz/crrCZwo2cRDUp51X2I6adm/aV1Wr5XZN3U1QExL5SfVNLdc+lEYRoWC6fMx6Jf3raZ
	 e2Zlb1vj6vEcS9COuAeDcHegDmjarYxkGJCF1T6Xz39RkYw42fFDfKGpj8JQNUzI1km1z
	 CYSIHmoA/Kvh2UGBuUXotFlfNVz5SW2oWHdjwHSFYIFSFp9Ut1mC1sv/8KwXQfYqtpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQKeq6Gk;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993A5606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 993A5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQKeq6Gk
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-53ec9237600so699067b6e.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383548; x=1797988348; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
        b=hQKeq6GkG4ckuxMYbE7qlUHeu5ZUJ6CdgBqS4xPZJoxgI8q0ZgjF+pMWfyVsYpHVoB
         tlXZNYi6yU0WPwT+albrTfasQzfjDl+LZBSvcxXgaE3Zr1I0loh+MF7qmIFaIG9FNh0J
         z85XdVfvqQ2tnRnw8eaRE/U+YZYvY5igcxGVltibop/ww1xKTVeNbQaJ988oWZH9+jTk
         HJ4G8pLGCvFNiOPqogjQlFmBZdONa14aZwubtZeqGut/0495nWGLLHklW4bcXrZMBYGN
         C/db7XH6p9Dmz42zpQPrwOH8PK1YJZv+7FJEnjJgnUXxWtqYBoGloPJPEWfY6mzfImF9
         ViCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383548; x=1797988348;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
        b=YJFbWhbcOXrbMVHBkk8hzjgGbfItZsUAgYnimBEd2Eb63FLlSXQhyCnbVXCAVIJt/S
         jke9H01Hvg4YiSSZFVtqeE6czw1NfkxF7GcsVk359Yx3aM/KyAoK8BrWYbDQTXUFmKsS
         xZoj1Gh8lQfYxhjky5ngvvd3blQgm8du6gb3Dp9aGPrjGKEwE2/uD+7yaThAfZvDbAVz
         5vKVqojUG+gSqk4K7gj8gHtiUyDwtZsbco8dvziO6w75NzO7r7tUFESwTVRmSCNrPGMz
         3Z0gp0eroCuOHXN2ftm0vT46qHwa8aIBQ9ZeB1Rqfx+tOLmnReuRAAn09gKB+MsUEnMw
         pCzg==
X-Forwarded-Encrypted: i=1; AL+hErExFzETyC2OdqEWFjSWLz8jtwrPNYldHBjRcdzpF09oCvBpt8lIy4af7OG2c3/NWvYG4wRBUcVDnzhQOa0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeZfsusnMgN+qiJJ+ggJRwG7fylTI65vZ1zyVOYk2Cngh7c3h4
	8EjfiGgv5lIK8bOE0S4WQC8CHTYucSVWw82nYget1+UoH1c6+Zl5zhqx
X-Gm-Gg: AZFdTZc3imspq0jrysQtCpnHa5XCBN9Pgy0XHRQq5Xa5wP75Db3JrPEABj8xAYj98Kr
	7RoJiVf0Lb3+QPJFdyJISFNPXtGt/xUwzNf2hD6OZaRzdd1oB2vVItvOcE7kKV+xkgZ7gPcnY5K
	a4OGr0laiQSMCuFMpiiYg6GgdOxrtDigRypy+FgMnFJ3HzP6yNKXUuC6Sg0pEia0kq7YdSExqLD
	WgYpMwX2rfX8xwP3AZ0Hu3eILh3Ymyupw3bfYdWKfQjkxfj8aupwW6uRve/tDI75GxEVhm2TR1Y
	m3XpBjD9DcDgYM4L6be8ZWf+y7AStIuXrX7vPB4W796RqUebiHjDSJchFWj15LRMczPirVHJVLK
	a5ZHRiLAVTvVueUvxsEobTn8EhwhM2HNBA4LQSaz7PJrXCtrxoAx8lxDQ3w23CZ/ASMmvaf0YtA
	GrtW/ymLVYyr5tkDV1Uo+o48mz/OzrK48GRu23VNQfvODMdHsSfpWLAYlL5/8XFFEQXoi1n388M
	u+RWmFsuonepfW1Nek1x0Xo+5uDZTNzzHwewDb5y9tS9MqNdf/natjOmv7JVYSkcRKoI+Rad4tA
	NGJtcwRwv9UABPofohn1HSk+hwPn2XgOm4P0hmnoMF7OkpfFFMvojvPev6z/uPoJFpRRFrGipag
	DChpin1PWHxgVzGCqO2rzSDGRjCsgcjspI0AjsQj7sQ8rdOEkSslKjbe81PDziepoa4E+WoRAaH
	AeDIzd/ytU/Ud9+uXkWmvzltF8A64bfGQ7eXZS8WTpXyJRo0zCYEtK7lf3wgVQwaU6S6Sh7sLBO
	K4=
X-Received: by 2002:a05:6808:1907:b0:57f:56ad:54c3 with SMTP id 5614622812f47-581f1e3c144mr1398616b6e.26.1797383548632;
        Tue, 15 Dec 2026 17:12:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:13 -0700
Subject: [PATCH v4 02/20] memory: tegra: Leave the Tegra30 EMC state
 unchanged on clock abort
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-2-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If the EMC notifier rejects a clock rate with no matching timing, the
clock framework sends ABORT even though preparation returned before
touching the controller. The abort handler then marks a healthy EMC
unusable: every later timing change is rejected. The same can happen
if a peer vetoes before the EMC notifier is called.

Set bad_state only after both the EMC and MC timing checks succeed.
A missing MC timing makes emc_prepare_mc_clk_cfg() fail before it
changes any state. Leave the flag alone on ABORT so an untouched EMC
can retry, while a partially prepared one stays protected until a
successful completion.

Fixes: 51bb73f93410 ("memory: tegra30-emc: Firm up suspend/resume sequence")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/memory/tegra/tegra30-emc.c | 20 ++------------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/drivers/memory/tegra/tegra30-emc.c b/drivers/memory/tegra/tegra30-emc.c
index cfedaf96d1d8..c8afe8bbe27f 100644
--- a/drivers/memory/tegra/tegra30-emc.c
+++ b/drivers/memory/tegra/tegra30-emc.c
@@ -524,14 +524,14 @@ static int emc_prepare_timing_change(struct tegra_emc *emc, unsigned long rate)
 	dev_dbg(emc->dev, "%s: using timing rate %lu for requested rate %lu\n",
 		__func__, timing->rate, rate);
 
-	emc->bad_state = true;
-
 	err = emc_prepare_mc_clk_cfg(emc, rate);
 	if (err) {
 		dev_err(emc->dev, "mc clock preparation failed: %d\n", err);
 		return err;
 	}
 
+	/* After timing validation, only a completed change makes it safe to retry. */
+	emc->bad_state = true;
 	emc->vref_cal_toggle = false;
 	emc->mc_override = mc_readl(emc->mc, MC_EMEM_ARB_OVERRIDE);
 	emc->emc_cfg = readl_relaxed(emc->regs + EMC_CFG);
@@ -823,18 +823,6 @@ static int emc_complete_timing_change(struct tegra_emc *emc,
 	return err;
 }
 
-static int emc_unprepare_timing_change(struct tegra_emc *emc,
-				       unsigned long rate)
-{
-	if (!emc->bad_state) {
-		/* shouldn't ever happen in practice */
-		dev_err(emc->dev, "timing configuration can't be reverted\n");
-		emc->bad_state = true;
-	}
-
-	return 0;
-}
-
 static int emc_clk_change_notify(struct notifier_block *nb,
 				 unsigned long msg, void *data)
 {
@@ -853,10 +841,6 @@ static int emc_clk_change_notify(struct notifier_block *nb,
 		enable_irq(emc->irq);
 		break;
 
-	case ABORT_RATE_CHANGE:
-		err = emc_unprepare_timing_change(emc, cnd->old_rate);
-		break;
-
 	case POST_RATE_CHANGE:
 		err = emc_complete_timing_change(emc, cnd->new_rate);
 		break;

-- 
2.53.0

