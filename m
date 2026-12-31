Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678448;
	b=YG3CRukQ0fYvoRFnlAoVaQU/xShTFrDORznVqjqS0wGYzpSRpTF8aMk+TgwTgxH5MBG6
	 Pq4/S54Gp914tv4qHJYX+Ik0Irb2acXL9SCZf198ozwu0RK0xDXwBab32zz4nSgLAWf+M
	 MSWjgAKxiCLidIyRyO+60f+k2YeybtumQwb06bH6DjekEu1FHAbcGD0VO2XH9WAHEMNRj
	 1nnY4GFBh+0WqLDPgfoSJ5xHXP1kmkZdxs/p4I09x6IcJbfp9rjlpdB/cvt5v4+xwG2+R
	 0oNs1s2AI/PBt9EBsV0ab1D9uJVOzjQVVEXpkWeaHU8ue7ua94HUP4K7x/JkiQQ7Xqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
	b=zasLDmWY7n60x1QBXK5QR2/m9kSDjUk4jtP9eqwTKp8QypkwUByMMaL4EN+2fipEp/GD
	 UlZHnWe9CJw+jn3NVcKakDt+h3Oj+WDq70CAQ1RpqarIDxcAkCDcY3/ki9baDaqyC1sD4
	 YjF2rlk/woW5vDEBtGgsE3c7+oGuCUuBwEtifwf9mwOvtUekiHQjfeMMOZuImb5/N7/Hb
	 NvYkFoJN9D15cFyVBX3g7d1Vw8HWZAlLEqVliKO+ZUY8nFqVr5y3x5pX044uAMm9SyL5t
	 qPbKZ42TWHfa5LGn10nedNtPZfKgrkoJWoQ27hihuyseFsqONpy6FscZfp7OQ+fwbGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCP2nFss;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4846A606A69D
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4846A606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCP2nFss
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-51f2e9e6987so4469766b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678446; x=1799283246; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
        b=BCP2nFssxxnIxMaX8M4/ERQN/ixDhqYXbDs7lv5yjK4ZxQOld6rNp4wWKDYmvVGZ+d
         A5+aE5KE21wJOEzX+dOXAz/+5tNRT/CllsVF7idgWKB3aOywWLbaNc9OdzoqdUhxOF+b
         X+8gGfNwUvx8p6e8dpbfkWT69yJBT68HVk3YxspeTssgTLh+X+Y8CTQ5ZT6mu7ZKTuXf
         0bGIuXn0WappFvm3E3eU0wYU+fuHyLlG8p1eTAeT7jAGr+l++QIusYESdQ9B8Q612IGR
         kpRCDlMcfA2gMddqmZNhCcbCsuRnvnbIxYLCbhl4efIbFsMl6oNXN2knwITdfM4jA+mp
         /ZXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678446; x=1799283246;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
        b=nqeF/p+GRir5p43PE2w8wKdcbYvO6jz57hRD2l+GiYWn4fYoh6CKvqjyVhjapADWWK
         r9TlktCnmK22r5t9qnFom+RwfYdUhh7PjsYWBvqgznJRX/Gim49aPbx+jy3OLsRWfGzI
         qJSn1Zw5+fxlWmSJHPgkwGXW6D/Fj4WP9sfFNrKH7TrQdXgZDkF/nOm6EPVxKPMFftdv
         mSToGbey2gKirUqrw7vH1AjD1tlac6H0m5WcAAXGmX4i497nnjbPYAhIQDYmB9QvlOOp
         W216RJpuFR9DcS4CYWCRNZFEws5ScHAgcnLapXjZVj1032pBP4fKIepScR01Apsa9s7E
         USPA==
X-Forwarded-Encrypted: i=1; AL+hErG9IV5D7CWLWy6fKKdPDRtDAGuX/1bRcuiBy/JJYSKJWohVebAw4VeEEZD14eJwCaXmLyYdebLSnAxAWnk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbXgUL1ogGOg8Aq3XTmP3kviyXBd2tNcmZZXhTRaKmvwTDImE7
	8dsaZzJU1wg+6C5/97sSPM3MCF9TbIFt8tDF8XYaYWYE+ej4jVrx5ypk
X-Gm-Gg: AZFdTZfyfYG/uMZIxZ/s4nPrtVs6suMBEZqqlVjDKN7xYwwGUM+8cdZniPS7Vp1GrRl
	Mf0Z7JlJHSOHqq106j8/bztqBHSzEWHJQvt2GfUz0nozTsg7KMQUIjuXMxjRR/ohFDpef6Vn+Oq
	BZn7GD1SvflXctYvpkOMMpMkBlxXilPYLjAiWRdQFwhaZAgAIjIM3fklTTWEC9SX2i9Kp4+fBEo
	ovzKk+E0V3XzQTa+gyD4VWw3sav9CeojXXDRW1WkME02/MCgUQE9r/rdwKM+K4wOvt1NwSTHlcM
	L/HlSnbhyWSNfSW0EWU/VadENsRHYVdUaU/Vre7QVhfoseAfdKSKr985V+4IeTJ97RFAANaV8Kx
	O4VQ3QF2NtphY2q5zQ1yle4aMSfH9tN+pkRcBh4Ry44y5ywVgOkHcF3fRpNgiZzCw5WmGZVANmW
	7CshL0hL1mJgexTdL2vgWdbsNCNv0fzuzQ/9t8KQoFg35oW7e3p1rhZpUWN/+wH0PQUYTLct8Lo
	sNsYHjrKxiCOMgUjO89wPHEMxGQQq5N9FrisnrL4vtb+X+X91E9oVA5/BqLc7wmusyc0qs6flwB
	hD7smew8ya0D31rZ7Dg8zQjWpFWa2tRc70wEssj2w3pN4ixsjn2o2pPjcNjrT14n/LKPIbxxB3y
	99CHLqEjKCnznB2kj51Spe54oZmFL1kdGnjjmWVuLgnGL+KEWydWPil4CoC43z+3FtKU48U6k6v
	csr4cTZVk1fsYGxMtI3uTTcuVelu6/JPtVQsfmh25VLAB0R059nQZknPLRjCyz4g7LLfZ+7xq6F
	Eo=
X-Received: by 2002:a05:6808:670d:b0:4d6:9133:cff6 with SMTP id 5614622812f47-589a396ddd9mr15588636b6e.29.1798678446260;
        Wed, 30 Dec 2026 16:54:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:29 -0700
Subject: [PATCH v7 02/25] memory: tegra: Leave the Tegra30 EMC state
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-2-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

A handshake or timing update timeout on POST cannot veto a change
that has already taken place. Returning a stop code can prevent the
remaining notifiers from completing. Keep the existing error reports
and bad_state protection, but only return errors from PRE.

Fixes: e34212c75a68 ("memory: tegra: Introduce Tegra30 EMC driver")
Fixes: 51bb73f93410 ("memory: tegra30-emc: Firm up suspend/resume sequence")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-tegra@vger.kernel.org
---
 drivers/memory/tegra/tegra30-emc.c | 36 ++++++++----------------------------
 1 file changed, 8 insertions(+), 28 deletions(-)

diff --git a/drivers/memory/tegra/tegra30-emc.c b/drivers/memory/tegra/tegra30-emc.c
index cfedaf96d1d8..6a90b9b26cfd 100644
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
@@ -772,8 +772,8 @@ static int emc_prepare_timing_change(struct tegra_emc *emc, unsigned long rate)
 	return 0;
 }
 
-static int emc_complete_timing_change(struct tegra_emc *emc,
-				      unsigned long rate)
+static void emc_complete_timing_change(struct tegra_emc *emc,
+				       unsigned long rate)
 {
 	struct emc_timing *timing = emc_find_timing(emc, rate);
 	unsigned int dram_num;
@@ -785,7 +785,7 @@ static int emc_complete_timing_change(struct tegra_emc *emc,
 						1, 100);
 	if (err) {
 		dev_err(emc->dev, "emc-car handshake timeout: %d\n", err);
-		return err;
+		return;
 	}
 
 	/* re-enable auto-refresh */
@@ -819,20 +819,6 @@ static int emc_complete_timing_change(struct tegra_emc *emc,
 
 	/* restore early ACK */
 	mc_writel(emc->mc, emc->mc_override, MC_EMEM_ARB_OVERRIDE);
-
-	return err;
-}
-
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
 }
 
 static int emc_clk_change_notify(struct notifier_block *nb,
@@ -851,21 +837,15 @@ static int emc_clk_change_notify(struct notifier_block *nb,
 		disable_irq(emc->irq);
 		err = emc_prepare_timing_change(emc, cnd->new_rate);
 		enable_irq(emc->irq);
-		break;
-
-	case ABORT_RATE_CHANGE:
-		err = emc_unprepare_timing_change(emc, cnd->old_rate);
-		break;
+		return notifier_from_errno(err);
 
 	case POST_RATE_CHANGE:
-		err = emc_complete_timing_change(emc, cnd->new_rate);
-		break;
+		emc_complete_timing_change(emc, cnd->new_rate);
+		return NOTIFY_OK;
 
 	default:
 		return NOTIFY_DONE;
 	}
-
-	return notifier_from_errno(err);
 }
 
 static int load_one_timing_from_dt(struct tegra_emc *emc,

-- 
2.53.0

