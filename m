Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720112;
	b=ecL9i4tzALvdSOJBKsCqDs9rHDiet1R8gA5oYuSpU+6CFntS6MykSw9+xQ7mDOED9Aor
	 zwVb0dHtFASjcaDCM6fhraD+cGHc5zQdb4eQhkziS9BeUvkbywaLxq6rx0O9ozHtU6Jgl
	 5zZoEVNmaGHAABVimdGCZzOpVOaleJtTmaks73cGqG0OsEtK8J5W6PXaEe8iwZelS/z8e
	 w9SBUNvMtSMLjdruzVgmGL20vcaSBzA3QqQ4D14uPfKSZxD3ZzGJOvGJyxzFCkaotW7ai
	 l4IAflLox/E5KLDNhsH/zyjdgk8aGozFUvunPK7/5pLEw+nfwDS2T/yuz2GBPGlmbDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
	b=JW1lkvfVNcckdCjR2+8kf+g6qrfk1oxTeJiB3YnnGcgAj69+5eNPwi4Kq2cL8P16ykrH
	 yLkB4X+ju0VrcIwxo4p03XiuXc4N1KWWFtArp54KRctIUjWgYnd5ht6x89dNNDGC7jRJT
	 CfdDI/lFcWTzR8CCEKqplsWxwEJnigczXy4qVQxVDdltfrvXUIb/z1NciMAYzbzNkGLHN
	 8r4ABdXP/2YlxkTQC0tp+QsMwSGS2HBIrrl8Pj8e/hYB/cLKkFglHucWXsynqcoQoUdSQ
	 lztafEZAYL899/jTC36mFPFcRaqazyRDQjvPzj2Fx0KlwJPN/kGAZApkVx32Sywf0qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQnehm5D;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC99606A337
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC99606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQnehm5D
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-5102fa0e0ddso1078153fac.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720111; x=1798324911; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=KQnehm5DQTrTqdG/O6OS/9UML4O4Bg6vuRDzsXwUyjH3MjJdp1F8ZdR8tfh1+onyF+
         /sZcVKgAksuSBl6lFwgoWNVnnrGr0rg+QiU19Qphawnx3qpVH7cLYQ+WcTa3CT5RLARr
         tICo1Ko6vkC3UdvMwK4DcRbD0PpW+sL7fZHG32TYnyN1RZTP13FupfPGT4EQvs3FVQCd
         QDBIQ34r6b3y50CVa+dESGQINlarnPGgwR3tVB4ZrAfQmr7g3DHMxw75+ZrM6oonttZw
         655wxQdJRLoi+jIkFhH5ysbeO/+5dbc0j0jr7suGFIl/6qrMzC3av/LWgAzVFpq1G2QA
         zrTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720111; x=1798324911;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=dzzc1pze6qBmQCkY+fCJbkNUtE1srE3/SaTKepk24y+47zSXflNFCpIOrPLdIkbenV
         Fi/61GbGTpi0fRK/vfuD9qX3piwFtGNil/mZtM7sQ2e9o+/FSj91dpCmAeATAEVNCRY/
         Ix0An1BssBu5/MHD9hbHz7aFXAFvHUiFldLKiwAFmsQOKtE2JtAX9VkYjmXPNCtt7caL
         yjvDfVpwVafmyg18eXY3PtEk4q8NwvUtE79EiNcTXPdMF7lxAvLWVWPwscwt56Fh4Nie
         IyTieDmnQyLAVPs7w4jXeh97nxD/johsZlaH4e88nliXjxBeh1WlqsOB8a/clz4Qsmsz
         HgQg==
X-Forwarded-Encrypted: i=1; AL+hErGcX05hRdg75C65gkgGvaRcxWwCYDm3AyQZIrMiOeun17XbrtpEF0GP5lFCYBAzEmdaFRIhyY+cmuw4zK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhKBnlRdPRiyXJkuhzHuhwoI/I06CQap8bpL4uin/SfHaRHaJT
	g0NS26FF4ldscB3wjuXBb4QhIBL/fJ9m05kScz+kRkSNie6bnssowY+s
X-Gm-Gg: AZFdTZcv/J6G0qLDDGdUNwL5QEWp/o6YajZsrWGtFWh0N3lfnjU4ZNPJ0gNzNBGGzcx
	wBEpodZvbNfoMvo7tiGZSI0zZUqgSrfbzPie7bmxNZi647hpCQfD4oz58sGIeKB2hmbnjk6jRJ0
	BiD81spP+K6elJW/ezb5laSDMGlV6BpGLLIoieH1dAcCM+16ZETFXDh0b2J6D9QMCfEO///1jKU
	2Nu58dzOmeDB0LrL5SawMbvRi5FUhCUaQUIs2gI8Y7MpxAWIIRE9HcOUjCNyHIwm+zYAIwPnl6x
	95lk1auzJqpTTSJ1IeS48/A/jPvfXay9sOjlHyG2YglTxtlMaQfCFIfA67zm84uAVbLn4ZaNkvQ
	I31pGAMW4U8VKLhonLE1obaolS+CH32nGAIsaY4sJ7z/COXuAhn+zVz7BalFy/oGbCjyQB/KUP/
	6+uT06jJU/tZr40OnZE46qYLIgTtUShEgRWQ+taLT/gskGnj96boDjFKqIouCFjynyv+0gbsrcs
	gCfjvu39pWzRcy4ZrpxixE9mQwRA/Et/jMqxgrY27hGpFyzv3grM2RkaYEv/FvA9J7MgVIGsGIP
	ngpFhTdI1Tq1oskz2+fS5reFklmBxDb36wlyysWSoXG8Wq26rZUJl6fHdBsIQ3DBHjanN8mbfVq
	15YtoQjBoDVgJouEv0wBo9VFnSYe3pIKjkpxOtKiCGzKEX9aZyDmMocz9Lz0x11b7leIq4VuA58
	KrAPi1jVSuul6T5aPDxVkSjQUH4aLVhKj6FXNyKpd5iNfE9IPQnp/0fSd6/gG8tyXpD8GKTo0Xf
	5eH
X-Received: by 2002:a05:6870:1d0b:b0:4dc:120c:c82e with SMTP id 586e51a60fabf-5121eb0e9bamr2296850fac.13.1797720111167;
        Sat, 19 Dec 2026 14:41:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:35 -0700
Subject: [PATCH v5 04/25] soc/tegra: pmc: unlock only for a prepared PCLK
 change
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-4-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If an earlier notifier vetoes a PCLK change, the PMC receives ABORT
without having taken powergates_lock. Unlocking it can release a mutex
owned by another task. A nested change must not release the lock held
for its caller either.

Reserve the change before locking and only unlock on its matching
completion. Keep the rate cache up to date under the same mutex when
the provider reports a reparent without a preceding PRE.

Fixes: e57a243f5d89 ("soc/tegra: pmc: Query PCLK clock rate at probe time")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/soc/tegra/pmc.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/tegra/pmc.c b/drivers/soc/tegra/pmc.c
index 721e9596b07d..87f2ca6cb720 100644
--- a/drivers/soc/tegra/pmc.c
+++ b/drivers/soc/tegra/pmc.c
@@ -451,6 +451,7 @@ struct tegra_pmc_soc {
  * @domain: IRQ domain provided by the PMC
  * @irq: chip implementation for the IRQ domain
  * @clk_nb: pclk clock changes handler
+ * @clk_guard: identifies the clock change holding powergates_lock
  * @core_domain_state_synced: flag marking the core domain's state as synced
  * @wake_type_level_map: Bitmap indicating level type for non-dual edge wakes
  * @wake_type_dual_edge_map: Bitmap indicating if a wake is dual-edge or not
@@ -499,6 +500,7 @@ struct tegra_pmc {
 	struct irq_chip irq;
 
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
 
 	bool core_domain_state_synced;
 
@@ -2593,15 +2595,25 @@ static int tegra_pmc_clk_notify_cb(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&pmc->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&pmc->powergates_lock);
 		break;
 
 	case POST_RATE_CHANGE:
+		/* A provider can also report a reparent without a PRE. */
+		if (!clk_notifier_is_prepared(&pmc->clk_guard, data)) {
+			guard(mutex)(&pmc->powergates_lock);
+			pmc->rate = data->new_rate;
+			break;
+		}
 		pmc->rate = data->new_rate;
 		fallthrough;
 
 	case ABORT_RATE_CHANGE:
-		mutex_unlock(&pmc->powergates_lock);
+		if (clk_notifier_complete(&pmc->clk_guard, data))
+			mutex_unlock(&pmc->powergates_lock);
 		break;
 
 	default:

-- 
2.53.0

