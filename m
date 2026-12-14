Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214651;
	b=qJOKmL3C3bGTH91jtN0xeVu55DQY0fW96Q7E4GiwPqJwV1Hcx0kJ0UcPa3skqxJjjfwV
	 sdyLhv3zLwf1lO2+3Esc71kGF87J5Gy3yqO4+VP9SeQos1lZwwblCVrRIwd1sfhHpqWyT
	 F7NvZ43spjuLj3ussY6NXvRUchz6+De69Fn6gabD94kJkpTLKWD83aTJaaezFkAXHF9sv
	 E9oq6DJGHDCkxoNS3bYY3iKEnvZl2aiHt8Y5J/ymtmGWPvcFYwdSzCKW/3BqbHZygN5V+
	 FKXnXtpKweCGK1jxWrleG8mBoXMUOXreOBjopWjYPmFbtdruQr5iD2r8H4JIDH3stvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
	b=hg1wseIBEPCRZ1bHWB3bB1UfzBOcDQf3imAxVAN89YGaRcwz/w0dYsH0S9jT+3oczOVG
	 Z8bKm6cLO5051YQ2rk4GT/6vu4Z8Gq9v4S8626jQ9s/uONY+Km6j2ee8hnKeRLt+g/SJC
	 nDFpuk2BXabVcGPOmKMInVBqMxPffJrOk5CqpGlKYO7y/qvhLwTCP/Hejev600afPaKPT
	 BryfwJuicYVxVzooXSCzj1F9Sge0l6mbtsF7XAmGJM7oFbJ/ZthJe41EqQR+G1loYpg2X
	 yOHzoPmiDqgZSqSMWUp+oNfUnyos5NK/i/lVrTVdSGw8/bZNasUI6TgiDZooOK1oGYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KurRRaVX;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B54560A2601
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B54560A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KurRRaVX
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-48e9476e26aso1002970fac.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214650; x=1797819450; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
        b=KurRRaVXoKPvsuANX8IYisNKm64ZoLg4bBgNlv5uLz8CDjxICYwlRK4WvHykyOAFpE
         USueapwTi25su90VN4v14p7xouGC5wE5+r12+HHe38NySjydzr+9qhkPa5QgEezkTZaw
         x0N52nt5Up2qWxIYr/kNA0vRhfPquZo3tvGKOUiQWy6edlmSihLDspqEYbv3QbLp5ZyE
         XIRf6moN9OQBommwoVDjnzcSU/Y0PUzzqWrdXeYiQ/dfh6D5UPYy6M9IzdGem5yUDePz
         K90QNIvG8/R3AOlt/6k/PdWxra7kIAc96BwQ9Pp6XSm8MCt/VkAZ+Wfx5Mik2O/ZTcc5
         DnBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214650; x=1797819450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aBgcMfgGiFwQooXLHPvCXOVLOsVI79O2H7X0378M+4A=;
        b=Vgyg7W9OdnpUBjTU/6pDdrnG6yFwvMG7hgmISVbL3mJ3wf2Dd3MaPIbEeDA13lfgVO
         qPzn5fOLR2XsikgqCTjX7Xn5j9ig9v2SFrfmoO57gcuQSOOTH4kt2JXauVN1g0fKigrb
         XQQ8HSIfwLN6W+RUhWAuamXZNSf6790dXrzCOeXbc1shF7xbskNY2LnCQOj3FXtcFMWz
         ZAfuUFw3TfZk+VNDOow031p45FkHtU4D5CbjPgLDIKqXf8cdB/jfe1UoZ6DX1e4ERoUt
         BsRoXloKxT49qNuQ8KH0LX0GU91AqmtfGBQFWG+L5qC0BBKgBvIdwo9moYJN5+oSn+Zm
         Xm4w==
X-Forwarded-Encrypted: i=1; AL+hErEoPFqjfSpgJjyU+JBc6VV/z8vOIloMmLKx62GpKbZltID8jWF3CnbFHaXEPa+u1IF4qnT5bmOx6zYB244=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wOdZbOSs9orUiH0/T+fa0jwyvU05i4eZqTkXXoJW+eG/ObdyI
	GzyEjMrUubiiYdzgOxEGw22aDo5o2+nRCIcApJGXno6eQezTbXAqBeM6
X-Gm-Gg: AZFdTZcAWYF9nkWhWE+d1h3/wDTMaAcjcBMIfXeBvBfwaxuiBkKtDRb0OxxXbKwPoq6
	xAJlVfCPv1uzTPHTnvFTL+SUmjS/R6kzEd67ya2bD5m9cWvy1AgIUke0bTo8W55nPf1SrFbPTKY
	hyX7DwLtQaTGOJ9Fk+g2oaJ++6XVPNQ40RfrKjt4yJwKEzgD7fgof8pLw58baYtweXJ9T+ylT1L
	m67+Xrh8FOUE3rR7wR5OTnmpssFzWI70P/4jD/8xagcqsxB62WC6QwVp8LjyKqbafohBEW5KJDH
	+PAfah3Z1cERJ5y14t3xWSqN3MgPtw1s6XisFbbOiQvnyUt9zxAFpof+W/TWoWrvFIWAUJBWyC2
	Y1S5BOwobho2xbPg3J5rz81CcvfV3GEOCRBOVhfQ51yq3taGi5Fg48hgNDKNYmnjuhE4WjEV3hw
	1EtEf5XuJOlqm/J9SuJLp0O9WD7iZBXONi6O/jaaAOxWE4n+G+KeqnSaifsevBAnZfRS6Px10KU
	QdQHT43gNR+ZCb0o+46QSU25tR+aiuPkscqfuccyQL4+Yr2bSYzbcerhKF9aBoJhp9Xx4XbBemz
	jRHer7nTBLpGOsJiuFTKrr32ESn17Wzpxx55EXZ+5zCOutzcMGu6LWRab98Y/ybnoD7FpDxASTH
	NYaDANJbs7mSPcvpBSxSvGW+uiLzPfT5TPawm/WHwjyMRSKJWvLfKmH2m+0VtgVbaOLedHeulTf
	DJCJ5xUaQZB7lkZFWYv0WPecdugd322lRL3s61zyITKYqyFU/KuUfKz2dtVnkijvnC6aD2kGdPC
	E4=
X-Received: by 2002:a05:6870:3182:b0:4a8:3c42:2dca with SMTP id 586e51a60fabf-4fe247bd130mr5109603fac.8.1797214650028;
        Sun, 13 Dec 2026 18:17:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:01 -0700
Subject: [PATCH v3 02/19] memory: tegra: Leave the Tegra30 EMC state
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-2-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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

