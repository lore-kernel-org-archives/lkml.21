Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506099;
	b=e9cPON4RazptT1kyWtme20nnpSeufqJh4A6U7fPEB3w5azAksYqI8zTOOWllIwSbUHTi
	 8i0+W4ceKVHTBPeApQkxF7MFx4Qwh5BJ5l/3eK4zfWmPFc+cFFrM3kmC44+yQiyN2h165
	 qBA5f7VCB00+Oc5u0+2MFvEl9feRQZy1lyR16uH+OiuCuDLDXkrp+8CCV+40K+ip9/OTC
	 kqpj2wyNRce46rsXlCs6PtaAhSr0x5E5GbMYImfjwrJ5lS8IZ7E9HNficeVdL6vlXdhQn
	 tM5Ydy7wTr9wmqjQFDyci/XC9uaOIqSpycFSwC/BjDc3JnMRoSzCJz3tpIxSVf4JAcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
	b=eXOtd2nBNslfovuMlk82oZwJk6AEB8WNFbpOZrzuQgknOPFHRX3Wmhbw3poPpaS3mn2E
	 q7/lJNfrmvwsi0AcH8Kdd5djfB0m0SADsyeGRBNbDP2xDvmUye+4YBSHzl2RSvV8xM+km
	 nFDMcdKP2wGLRZmkvHmRNJ5En6xNv/WwIzKOSv3g0EYq5maUtELtgdCVK8h76h4bqeG99
	 sDph52rZS8z4cgNyBffsIYVkLAeEPHAJZLDm/Rxyc7RjibEQxXC66l5wCHxaN+1YYuDOu
	 4+9ntFBT2OS2cXV0juDx82+JyI3TU69cBFIsvtla6/bmZvZmAlKO5s8WnkoDozZw4CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=He6DZzJP;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CB9606A693
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0CB9606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=He6DZzJP
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-730d908d5bdso3138310eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506097; x=1799110897; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
        b=He6DZzJP0jZNAlvOyE/X89oKCsXhYp3ELwi5/2PK42GpZRS4NvSO2RLHkyEfMFWOid
         MDffM3CPBM5XWDkjVwDZWYp0ssX+QqNr1fA2XYdzvjgCJUZ+vJCQHmrbHWoAZbwihpzv
         miuhpHqcJUr7EMvW6OmR1SWaYURmbqjNWUKoBx5mfbh+FlJIRrJHO3eYK+A1tOaR+hld
         Q5vdmaBmaz2vNLo0HzBDGykCyDIVQL/GiB+leEYOpy/wtOp5nGvHxRuFG84ER6J9R6aP
         GFNIbt+fuSrSr2SdYQNt4ebpvU8G3GJvKgTDJ7rf1j7H4xdIme58Pd4UajUVclIKIhI6
         1u5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506097; x=1799110897;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Mrev+RYAXcZtcYieGGGTdg39n72B6vQ5wcagDcn6yc=;
        b=AnkiTNa4ihzSDfmhqT00lZE8iD1426dc74OvpfWxodDE42MY1d0JUesp3CW65IwFCX
         /gy58B+bjRMEyf6li23kGfho166E6vqKp3sctWNJRhVDvIaLbuV8TOWxQiNrpNIBCKOS
         FE8wcQKhHea7GYKMOIxY/x2SdzJ+KMhFY8EYzgmj2eRlvuf5FHPDtcsDOK+7JANJw4+r
         PTmwgaDii1nwATkkpcrGERfqh/0VidKu8JuLXYjDV5XuhyY8xmX7gnMuvobNgS41TQBK
         DTrp5BA0JR4A6X6s0p6C/dZgP2wCW8TRiWY/ZKGV3gk+fzEED1aZbhVckWQiwa3+VQSA
         WBFg==
X-Forwarded-Encrypted: i=1; AL+hErGi6SNdzL0iKBHXSmNLv0Jy5VdF7lMcThRqNbPfTlZpkctmzaY2pwzW/CBs1pkn33+uayit4PkKyEjuJJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRT7YfG00Pvk40L0ZyjvxJ/tu/thVEb852Y8NsqDpSuLaqg9yy
	M9Pm5EbfWhf2lv49+T1c1B0QtoobgjwKgIwNZ3qGPRNtyifUIPkDWDng
X-Gm-Gg: AZFdTZelg++sPz0rD93YpioZMBYzvbJ7ACAZLEqnk9++R6Td3u5/NuchEqzwxy7XQC2
	RdRctfHN0s4EhwcGxFhUsI6tf5Xs44cfWxlQVynxaXvLxPo5gf48SvF79k/aXbZSiugcyS6El8H
	PK8EKm3H8FKughP/jlmZZJJPz7H8pOBnIz0I/FRGaGJ+cp5jbYQ7xIeSgRG/ydq5Zcd8IhRLPFx
	tboBG/xxzanJwpdAAcmYodoN6WYhlcQrKWt64P4udyz4L6GPeVI4G7BOHuPollyu7UGmBhBkgWF
	4tB25MDHr3TrKcmUtrruMXMGSq1c9jBLWq99X+adJLgPHjxJuvWHuPiXdpN8nWCM1XuZ8lZH4AA
	LddyJHTLTki8BLcpRNVjibgt3zBgmWYxAOkFWVIycC4TN2HoIzdnN1MkmB0cRrqxvpA0Mu4Twxd
	0t4ph1S2MXYNikWk68BpLqPT2scNxK6yWenvnd/7uNctEzoaiCVf/tybf+syXoLk3FSb6EdW3kW
	y9fgtZJFMBJ8S11y/aGjA20J6Nxk4lEeT77BoJJrkMx73yHA9BZpiv6TJs7yOFghpo8/dDjlcCt
	APQK2oLQS5DvvSfCgb+sz5KAzy8wSW2rfj4HXM+FqT6ZtspNijg+lj+EjCQvYQwE/a8blsFVKfU
	psc1/P5MwfosBoJ01bZHGUENsaAjNnQ8h5NWYCU8ZWX5/7xTZXORU78Px8DQNfnB0h89yJyCCG5
	HhV0MapLQ3wq3FVv5yl1H/s9sZM0FXDMfGGhbNzrp6nDk6sGJsZnnWOwRxhZx5Orow1eyukeLep
	yj1bEbnwQ0CFZDzLkMSUA6EaQ==
X-Received: by 2002:a05:6820:c86:b0:740:3e63:3628 with SMTP id 006d021491bc7-7403e633cd6mr12848169eaf.54.1798506097611;
        Mon, 28 Dec 2026 17:01:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:09 -0700
Subject: [PATCH v6 02/25] memory: tegra: Leave the Tegra30 EMC state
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-2-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

