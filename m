Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720110;
	b=fdfUhGIknwvij5ppNMk2Vk0jDDma77pGVpCzSZc2TU7hQFOFFyxdHatJqJeTPN5Qgt2f
	 2qIEQI4dgnjIjMjpEOuuLE+vjMXSDn7DINFpkhObmWFmWjxvdt9+DqP/mb4v919czMiM4
	 4+GafTgSuUqpOjwlIjpSlvm12X6Rb4ZEVF+0qCFENiUd0uThM87k0MT8ZcJyW6EMtWNId
	 d6r5KirK1Q+HJZDCLXR0OS8yO9Au2FcYcYgKtkuT8LUCciULTUOc8e4tfuS94WByPKp60
	 dlnoCHhsWZV9+0OVCbW0HIu8t4u5TlbCw0YZsf0coJFb/SZ0bbuu8+70Arwnev2d6Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Z8q52hSXZ6J6qT2PbKoZvd0Z6n3AvNbs1xX2Vc9Nln8=;
	b=suod4WOHNA5CrlqGKD+PrRUY+FX6sXd25kbnJw5maTrSe0y75aob9ENuw0j8/WahlIVr
	 FlW1uZD5yacCQxK0vgSMOkWx11WGUcAPv3ucarHvScjp7/UQOO8qQhijVr8+WdhC3ZW4l
	 CyxBj6F1/yMfCKHBLBmqD39et4WKdZ6Scr+yLn/K0jH7PxuLN0xaapgvEjJNhf7zVqeme
	 tZmKH+XjnpsMqMmpA82iPFRzsQqa6NZOI5I0aT/i0a43ukhnwFQGx4MstcVsLd2AVZ7kV
	 ouluYKlG9SYnJio8+Fhxm7x5jNL2jmJg2krhpAd6/xAusBduB8G8l+q0q1ZKkVtZGDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tb74Sssn;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF33606A688
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF33606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tb74Sssn
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-864d8135184so1835634a34.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720109; x=1798324909; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z8q52hSXZ6J6qT2PbKoZvd0Z6n3AvNbs1xX2Vc9Nln8=;
        b=Tb74SssnMIB37vAOKV9zVYmmqgs07mCzpA9LWcs4o4HGLy+m3Re6V3aZKcBj3LZok9
         esUUvC4Tj8V+65Yd47TWtlEdlDauNRm9uo9kd/8h9363M2IGaw/RzPvchGclkySDTPp/
         wd1056IOCiqGOFieTSbMCuXWJDqdkzvXuO64N5NErzAeCvR0WVD/B39Pkn6Q07NbJzSz
         Azsc/rxOIk0iHEpBjzaSmci3X2yRH96mjHMPtUSiaNRLUbJ+5oxPTMJVSqTdXazg+K+8
         OyKWmFIbzQD0CnNjpvE4PHOERZ4EIyjY4dGYLmcEzhzzgFg5fxJLR9E57QB5fz4GiH5u
         9Wcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720109; x=1798324909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z8q52hSXZ6J6qT2PbKoZvd0Z6n3AvNbs1xX2Vc9Nln8=;
        b=CHGJTooSSH/BKbPdLAq9zAfSosLBNoZLtWcX1hKhryXFlJ/eFmF22/XAotp3D2C2EW
         tBmyLqRCa2Ck4o0K21JKVgy48ELqkTVudd6hV8z95zVlHxIOrMeF+xHrIGk4SXN+uiqN
         UogTHKI9L66M0kRsrWfKqNd6NMPGG9yZgdFtGpd4LXJQU1coRV1BdADiZKfi5y/JEHPb
         ya2aN9PvPMp4jGJtI1fFXE976Gx9ZEBGXGge788y9c8F8J6VY3kVHleWoxn0rmADn/M+
         KyksnqYWnmuUvvjXAyZFbwt2mD4wVGVHLaGs2y+d8Db8NtXOLNT5bzUgXsyHEu13LS0D
         uklw==
X-Forwarded-Encrypted: i=1; AL+hErGUbueqVYmvvWLBP0PdqMXRPzOEoteX3jA5go4qAEBHx1YCO+OACP850cX40wJMrb8vpeyom20Bw5J/qYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+cDu2zYm17BKkDSu1Xgspcc4YT/cNsGNXwmS2t1j/GInIkFxB
	GXRd5a1pV+A/JGUkf/ygtXuGEi3r2KKuMwPByJCRmSnfKf6rp7MijVBL
X-Gm-Gg: AZFdTZdAycKvOn6jrX8D+a41TBDgemnbKvUm8VfT9uVe+GfyGnZy56xzKzWCMDU25Bt
	2NK+vpcihqj7rrWYVSQEHF+Cgn/myYXfjJ/uyQw0dz/0bPqm0gJjjpRFdRlZ1ZtcYLUzNiERvI+
	6Zd2dH3HwDexZzEIMJ1I8eu7koKuF+5u98WXjKwTjBGh9Ltz6a8l2MrS6LRWQdCN+O6rKz3nmAJ
	dgQ1tZFPsjlAh2fL+RBeeFRfVHVLYq6iwKtLksiRxZq75A4M3qZl5mcRyKwH7fvSalIWlQdHSd8
	JE/E1cFWy5Y7PJBFDS9QMX6+AgKVACGa+JPx/bwfBKFdJNPJ8cojnodKHxO8OEs+hKLi+mx+fUb
	v5PUpG+CG/CkZyvVMzlDHCtkaTjUUIP+8CV6iYcrA4TfaBgebf1n66xEYyC8eDkk/fQTmhKyf9F
	/ZlKxihky9r9NgKQy5UhhRTXlXGEFjcjlXHS+T2MwSv3dTIk5Y70jnyCfVdOWOgbIBqh65N9DK1
	WptVMbfL22Xk7l6cIYND23XGtcWAn/PvNnjLjkMIMCY78QXcCpuSOSGppZ+Nn0MAj0E1ctFFlPs
	43aMSpveXbQWCRbdN/cWG7i3E/N1fdQb3BYj5PSyTJoisYPRkImFaCOCnaEIvhSRCk6NXsMxJPj
	tVF1pahf2tdtH4AFhAJwgF0wXFMxPtG8lWeUrVfmli1Bd5RFxHepQTzfwzv4q5uM2iReObx1Wve
	Bqqmm7c+cjNL6jLwf6Zm1DDmUcyKceF0vHPzSemxXE9m0KP8oEfCp1VdxHyn1Q2ph1l8e0JKuFi
	IuN
X-Received: by 2002:a05:6808:680a:b0:53c:8f0e:ee3e with SMTP id 5614622812f47-58542a00ea8mr2536177b6e.36.1797720109016;
        Sat, 19 Dec 2026 14:41:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:33 -0700
Subject: [PATCH v5 02/25] memory: tegra: Leave the Tegra30 EMC state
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-2-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

