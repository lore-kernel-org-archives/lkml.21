Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214663;
	b=QtkOpKh3Z9E2vAbpBRq4/u88UUY3WNZLDekHxwm/BdRrRhzWfEXf6vszTJj+dz5SgJMb
	 9Ci8FoSqtMjutm1iXIOrK+RLNppDVBfJFZsYktR5mYqjlXi3+6dgUKqdFtSzHHddRw163
	 WZXNfnO48Gq5XOLdHrl+dKb1qsV3NAKYSwTsGCbRURHqLe0DaHjNxB8JTnJX7XHFfsOZE
	 Hcfjr1PXxM4VchjogfMKcoteb7F0PVVU9oLERD4iyNEnv6iXjIG3/KU2BhVDpnCNewtqD
	 jWp+ozayFZSZLUwmeyI7KOXPYcBF4BsriJFaMV3MUBz4K1BIBWRiJ+SgW+nwMgloT0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
	b=PivdZRT6gAkdnc7vyX5cbAtRBL3N+E7yjmIJx2WqKSrsaNgpX0/YMzTWTWkHWP/XSIZ0
	 kbxJhcHiyvjyI4qPayUku+ko/7tqnKWc2CWKx8XPQxOoIotT7HTeloGKSounahBVXp4tr
	 8NLZLKvToWO1YzLFKgvoj+rwU/iIxCn/+FqzusoA/5tu3OPWygZ5uAev57lSHhefpZPUb
	 UDjFvafK6I1UhECZKrRVECjI9yGS+0duoB9OgEt9NB8RwYDqTaNgVxJ3saJMqkQvwsz/D
	 Gs6qGTEsnU9f9vaRw+NONu2NAyCeNxEZKMeB2BghaOyUcnM3YY2Wu0jbhGPkvR/LQYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abtt0Mhx;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1D160A261A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D1D160A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=abtt0Mhx
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71c03f0e077so1225864eaf.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214662; x=1797819462; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=abtt0MhxuQbj0/hT5XN7Om7C8W4VzkadMiveuc9GSSGAjNjumbDt64nW+6xu9Ck61c
         YgmL7euZnk+m5r4dj76vY/Lg5Ettim1cFR1wK0YQoP1Zmt8gvAfUzxAWSAD0EBK1BUwZ
         SZxfvQZBhGjPaWiBs/mLaQ5s0ecJi1B0ab9tmgXRbpQfFMvp0xMdxGoPz+uciCP4T5t0
         9rSOTRGE4xCi5Jpu4FN5c3/R4sLftLrnDjx/WJ2+pCM/j+g79SZZTbdxLPH4xva+IlFx
         t1PR35koYA7aqlMk+qSAMl819sr7M0lPt/Lqk8EGJ27Z6sMW3QykSKxPzWKdq2MTxVXg
         x+sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214662; x=1797819462;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEXaOWbeqiQs5D/Pq01gQ2dYyAw5+L5Ma86LQ610Lm4=;
        b=BiJXlvBgQbRkKEwJ6bi30skXpudhKok/FoowTfXTQ5dmQcCJ5GTewAAbfriDiDgsJN
         iqfe9ytGP58c03uXAMLNMfjlAQOrIrZyB8T1YjVcdrF27ds73/7AQyNh+scXR0sO3+wq
         L26uLK7MREEgUh7eUQLEx8zQ5P0rJdVkzCGkqCICDLUL23ogNT4jqXllf1XoEja1hy9n
         NSCVWCBMg8qBJwjIYO5qMCBik1rj0CW/YCG99PfB0f4sKotV4NYY743p87gLDwph2P/f
         v++EuOyg2ErfvVE381oC4aeawpdnhQl7Ggqb8IhOc53bMAg0csLVtJk3A509lEYIOT6a
         q1aw==
X-Forwarded-Encrypted: i=1; AL+hErELGpkwJ6Y2i5E93t90RuH+7UzLEvNl4sDdfbjRv54rKst0M1y0ipSeXxRVZLj9MebZ09wSTS2UbeplAL4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SgE5C1tJe91xod3BdfhoQZaKUK8qU/RR5ZDkemhCY9J+vZsF0
	sgc64p5Ya1RBXiw5jBivVLZmydcZF7n9D5guC+va7T7L0bXUYkDIta28
X-Gm-Gg: AZFdTZeiCC0DJjhMmZkDtsYSNxUenYfGGt9p30Oo4hrc/UModS+84cQjGhC63iRwicS
	QqEQ6EYF3IRP8rRmEwy4fj3xh8N6HYIuVaw8EzbHOTHBuFEfGqteckrgJNBTRxaRiPbbggCozx/
	iT7T6YceXWdHIE2KNvzsEsP5uDdpebB1eWqSFFHkf9jdf6zSxTEw27BZc5Lztozvx9OIxa2ozgp
	UzAZZVd8zvQGG+hQuc7YProoyJ284scekT1rodSLlWavYBOTcIFCZrraUd5VyqJSBnwwQa2MUCd
	E6Kpbj3aNukBqTQNUP07tyaiks/BSd7WIkqie1K0TdDkmYsK+oaaVyIAKszJyGy6cjAHCFQKcyk
	TmBhlxUZECVIT+gDVON/77VBL6QcsBfEOYh12YECE2sjuScE3M8XLxmgtD6vAYVuS7u9o7f9aMK
	UK/yCoq5rhti/GIOCEJT1htv9jL2aAk/kbbSVtFCpx8NooCo51/0juCnrgY6rKZwGMVZD3+Mqyh
	86tByY1H0KjoxytnWn/nuW2owD6WW6rvgEXAyhBJ/iDWXEh8Wv/hdXyUnwJ/AyjNF3THWn8MSbu
	T4qVF/eftHWKL78qMiP0Gs+2V1J1UI35S3NbrQRxR2tb+brdnqXqitmG1VEdLTNfnkVH4PKt3Be
	qnr2Fd+rqO6WCD+rW3AqC9ZqgrDjRmK4Qpwfy9ErG7tYc90NKMvQD/HLp2+Ys8XR86DLwyO405Y
	JoJhH5XESQKrrp/sgfOHVrVrdv6g+INIOLMdjFADvqWjTiDRpEIQANPdMhUf+2E2YUXfpyxMuwL
	7Q=
X-Received: by 2002:a05:6820:61a:b0:71a:f99f:e9ca with SMTP id 006d021491bc7-71c623f619bmr5202111eaf.70.1797214662271;
        Sun, 13 Dec 2026 18:17:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:11 -0700
Subject: [PATCH v3 12/19] memory: tegra: Restore Tegra20 EMC timings only
 after preparation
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-12-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter De Schrijver <pdeschrijver@nvidia.com>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If an earlier clock notifier vetoes a rate change, or if the EMC has
no timing for the proposed rate, the Tegra20 EMC can rewrite its shadow
registers and force a timing update even though it staged nothing.

ABORT starts at the head of the notifier chain. Reserve the guard
before programming the shadow registers and release it on a failed
lookup. Restore the old timings only for a matching preparation.

Keep waiting for the EMC handshake on POST. The timing helpers already
log failures, so let other notifiers finish even on a lookup error
during rollback or a handshake timeout.

Fixes: 96e5da7c8424 ("memory: tegra: Introduce Tegra20 EMC driver")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Peter De Schrijver <pdeschrijver@nvidia.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/memory/tegra/tegra20-emc.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/memory/tegra/tegra20-emc.c b/drivers/memory/tegra/tegra20-emc.c
index 5a6af74d5384..39e395150e43 100644
--- a/drivers/memory/tegra/tegra20-emc.c
+++ b/drivers/memory/tegra/tegra20-emc.c
@@ -188,6 +188,7 @@ struct tegra_emc {
 	struct tegra_mc *mc;
 	struct icc_provider provider;
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
 	struct clk *clk;
 	void __iomem *regs;
 	unsigned int dram_bus_width;
@@ -312,26 +313,32 @@ static int tegra20_emc_clk_change_notify(struct notifier_block *nb,
 
 	switch (msg) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&emc->clk_guard, cnd))
+			return NOTIFY_BAD;
+
 		err = emc_prepare_timing_change(emc, cnd->new_rate);
-		break;
+		if (err)
+			clk_notifier_complete(&emc->clk_guard, cnd);
+		return notifier_from_errno(err);
 
 	case ABORT_RATE_CHANGE:
-		err = emc_prepare_timing_change(emc, cnd->old_rate);
-		if (err)
-			break;
+		if (!clk_notifier_complete(&emc->clk_guard, cnd))
+			return NOTIFY_DONE;
 
-		err = emc_complete_timing_change(emc, true);
+		if (!emc_prepare_timing_change(emc, cnd->old_rate))
+			emc_complete_timing_change(emc, true);
 		break;
 
 	case POST_RATE_CHANGE:
-		err = emc_complete_timing_change(emc, false);
+		clk_notifier_complete(&emc->clk_guard, cnd);
+		emc_complete_timing_change(emc, false);
 		break;
 
 	default:
 		return NOTIFY_DONE;
 	}
 
-	return notifier_from_errno(err);
+	return NOTIFY_OK;
 }
 
 static int load_one_timing_from_dt(struct tegra_emc *emc,

-- 
2.53.0

