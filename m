Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506101;
	b=L8BXzIJ25douwwMj75/TNM0j0yFpE33uz9rYSBGHsoscpr8HNdqsmO9zkaCaKkJNhULg
	 EJ/h0MDRG6KNj1KyESqe2/jUAZijTIvtt5sB9t1cTKvODk52+STN1WgU7xGwCxiFQ/lqY
	 bMRFPvY6TVRCDJFLOXoGXpAx7nBu6OobTc9L4IK2toEpa0/Ujf2PdtULTMwGURVv4Jqjs
	 v0RXFFHxYfSM9acPfmmajOcyy2QnUx9bHQxWoZ+wxsetc4Xl5KmkDv4JU7DwGvT0V1t1p
	 ioRojeihZgPAYBkEktdpN1rlCERDObYdcXAIzwYERJEBN5QwVxJtefu6vhlKy3+ZqTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
	b=su4K8SfPFFXtYf5ajm9Dwb5zc8AOnAWEnOTZkzSaCmpsX3oVVh4vbsvhI2bM2D4bN+DQ
	 7qld1gh7pIvHcqVQ73b8+9WAMQVm3y/unz+vY6T97cQPV+vWhc7LmeeUsMhyTJ56ouCOw
	 BcJxxtG1p38U9VesSOMzFuYVrShSOA2SyTTMpld6uhg6eLQVVdwuhJ4mHBhKbDwOTgc0q
	 /11fJNQGar7MRQcW8eaLG2rWNfU2uKF76VuI7zth7XSq7phBEeb+d0cmRdv0XdIJ4/OGK
	 lcPQnmPqSF3H7+5j5sZ9Ufh1tbnoazTIJ3smtazHD38A3n/H+dU7KSbsB1FwQi/jq6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1jaRlYX;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF13C606A6AD
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF13C606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1jaRlYX
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6e560e00a86so3391050eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506100; x=1799110900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
        b=e1jaRlYXRFyHseVCZmWy9FSVwlN0lt2PKqG1xqu63Ydh9HnWhndXV/MKyQgdx4dPxh
         cb3x4cnxpn22en195XVFTk/YgSzkWqEGFSgMtp3aIEq6Syy41c6/JX3a5jLFzAo4CkTw
         Spoye/OEJdMYISi46E56cTi+UltmynkS4OOMxbzu3djqgyoXFyaZy/p0XoWvUswodiKK
         en8u29EBRAYyyA9Q1HW/PncMjxDYWP5EcNzCVd2lJgZFktqn3oqLIhHESLxldN5Lwa7F
         zofqqzfUbYsosXBAwJux4Akak49k6XcOhhTPoZ8uJPRo4/OhxN0ce4npz5fhYz+F5SHS
         buNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506100; x=1799110900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
        b=TYI/OG6nsdsaXcnY6dUZBxMi+Fspt2W+h48fDl8LVOiHFbDqRpSBOoD9vkLhUkLqM5
         smWk4QPPCZbS21gnigTReOFBiHXVD5YGiopns/05F3M6sUSQyFaed5Blp7BuM8+Ak6ft
         UqL67JkdRzJyGpmGPXDGyVWN1nbEcxpDKg/i9NNiG+0edXnuvLYnKlxOSHZ8Erceu2DE
         z1WGij+gUR+4fYZT6DusF429j46elRNhd0ogPd74nptLBJrGx8Af9j1cvl6eLAcB+fHI
         r74OS9mXK+QyCsNKmagfua1BBn7/v3vfc80djKNRGmx1rtHPItf5EsIYlPRRgNbMe3/u
         Ypdg==
X-Forwarded-Encrypted: i=1; AL+hErEMRY0QD2VOkD7SLO6z6gcwGIGwNwcZD1pLjeQWo5HmjssD1tcEGTF9CsRR8C0DV0uJcWrzwmAqpxpZSXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEae4oVIoCHRlrTIJ0UBOh5Tviu1JLMfQ1VpDhOWuFeOvQe1h71
	veL6Oqr5tJKYdqklHz9Ax11TgSFYy+74NCFbsmT/7sm2pW/5DwhrhIpM
X-Gm-Gg: AZFdTZfR54Avs3QhlMKpoxH9cKOyksGhDMnzpHYx/LPdM27AcA25K9c2Ru+Keyzm2S2
	NCR9yInoritqQ1oq9i2Zd7BZ2/Phsg7G/7BJc4mDyZEekqVyq49VUK7X3A1nrQMieufDF+2w1Eu
	gbfqQBOQfe50EpGiiFuLV1cs5cIQHwCAYQT5Szzs89kyShaY+q2Xs0j2QmjH97c3Rth+BFM17DZ
	9tYjg8z/ixnqObrdyaXhrpOC7mFSTXZehOi3Gthb15jNDWimA8iNBOQWHUqro4YJu/xx9XSNEyn
	ZqdlJphypWg47htxTyfCxXL3gPtZE7wW827zhRWACZgB9Z9hfv/PBLUtcaqOXsYqNTJZT8aF93q
	lujyVv9mNU//AiItXJn/AX0JfPU5JDHLpK00Y9PL71NR0aOKBSLNKyZ6qQUy/C0T/9Q6MeYvEan
	9y69FrCgsqTl4HBbgiEigqqiAS+hkDgnBVrE1hHny87sii/QcuPVzetBAHc/jDmLnckNxCGm3Ls
	jj59BGqL81xjpVOX6E5Ykdy3SnAgzvprGjEuCS0uG4NPPs1LFeaMJ7IajPOtvAbnpLhOINPspXt
	smwNYVIIxBYM1upfOMqA3dQrTpkmLYhv/+pnoiOqNA+pQuxo6Ff4wd80muXJuG1ZbFh5sf5SCzX
	w5rITy6+Y007oOV3SO0vxNcnmVqlucmICD549RRoTH/8AYybFxr9gdun2LLMIj4q0rALLsYRfWz
	PgzYBc/D4F/yUPpkoP8opoAIKOmNP7/449O/NjMwONCLeuiYzFn6x4BO748CUcsRnlnnc6i9MH2
	fm6
X-Received: by 2002:a05:6820:60c:b0:71e:270:f45c with SMTP id 006d021491bc7-73ac49a25f4mr17185651eaf.31.1798506099894;
        Mon, 28 Dec 2026 17:01:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:11 -0700
Subject: [PATCH v6 04/25] soc/tegra: pmc: unlock only for a prepared PCLK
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-4-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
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

