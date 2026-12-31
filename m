Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678449;
	b=1Q20ZEBE2KZdHqNycPtF7tDAurTaAYNr6nxfT70lMUE88cQEhGQRb4/Wq+NVsgTV5Ym0
	 nyb9V1jpousLpcTTThT2Gpun95lpxkDNQ1dKANYfTocNTpKNIy+26tAVBVkZZjq/e+ZC+
	 vQrxo6c+34yBU+jj+ZTL9FRG5YxErneo5Bt3LQ2wZGRz1YT4KWy37LWfTEPEnB97U353O
	 /XEUwhSQG3G3dWcZQDXe4/HS4TfBLZFAyuQqCOF3fBxzgzSZ33G4mcmBiymqT3j6gm2YL
	 o/qmV8JmY6uGew9jrNxnuOQqTFyGBloPucYTb5lQ2zx/CGRGdFqDB5csORH5zw05XQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
	b=vDTKSHZcxWtkEBEteDRDTl782EJHXYvoEv3mkt7n1BFvcsUGI3CdZYCDsGln3JYOqqed
	 LtnFLcr1RcOWkmgWbfHkf2zgoe9gdwScS6uJn6pt7afdZG+acX7TQeh0nrKI66g0RQDPr
	 fXAuG0Yy75hirVLPhlKSDKWcoGmIk2vrPUN9duGmJHCxpREYJZOmaPNQv2Zq+5cdnFcmi
	 LBnfguJau2PaGK0MoO3sd1cnXjiHw1GIeEh61jouH93T+wxebNhr1lCIO1E7s8e+VaYG2
	 Nj1xJpKQn+tE7tnrcNwQfwhKgGnK1tpULqGtvI/U3SYHgsYL7BuXZ81imDQVpaDJutw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOaYcpAz;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F406606A69E
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F406606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOaYcpAz
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4932b13c4ccso4749784fac.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678448; x=1799283248; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
        b=gOaYcpAzLWFohfXub5o4lQ9Vl8k6x4Nl64UBhlh6TvfzfktUfhCZtfwGny6TBl8LOs
         zcRWZjiqf8+AxVTRW0G0v9iK6wNESdTbtd6MCF5Mg/l1GtHI7UCwJDXIBQm9Yjh+XkdD
         AYODcamTBkr1SjWR0Ee6jt30gS7G4oJdhcqURAH5jFRF95vL9zEmqCMDR4577v3QMXMI
         OqjlIvvMMSWNX+vqqT30tSY88it1nAoSmpvTDY8F1VRxeOcoQM6pF7RhR8qNHvr6pyty
         yXUUZedGmK5kiV+4JiGxsWhOR2fulCXqQKiB6CFLsiC6Q1EYeN4DLOMhNmXacqITozoJ
         a2tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678448; x=1799283248;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RkycYyjFeHdRDDCNOARXjHtwTrNRZC3l9JKbItafUgw=;
        b=mjuqq42CH3IUdSveFWw/+O6P+QiHIgr2YyxbhW5ox5N/AOgJXei7sJhZeeuiG+Mve9
         7rAiKIy48pqOaVCknkCGLYOBuOhIP8VnAGfWwe/x1ZOF9wZlwWJG0X3+O8J6TWq3+BjM
         tVFrhxth6q2rkFgRY8vtKKmQ1ul5yYVmeAQgYtqNkk96xWWHQ+TeB0Sb3Hjuhmozm83z
         iy347zNoLAkT/Sj/ZtHot2l60myotuJWLXMWy1hon1l1hW9jc5L0P+QncGET4VK3Uz2g
         Ub1mpmbzFbLQajb8l/rWH87tdrWC7g0zWmVOS8Wddv2ROhd3kWP5E/hXM0WHR3o3aIx3
         qK2w==
X-Forwarded-Encrypted: i=1; AL+hErFaXt24cUfaAMMImhgnZ+VqzEe4ZsDcuLS/P/goKIC94jMBH9AFopIqJboDfQPFxr4+HhyOSqkLE0SCY6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEnLJkOkafpN4VGcHCXgJ/fH2gHlMAT2Cs01eaGc+5ED77RLj3
	+19NwMN4lt1tX2QU+uWBgtnD1Y3arYb5Fm5ldZoLkKErjj3Mbu6XEHrY
X-Gm-Gg: AZFdTZeQ74V+wpkRMhyWlQrE3tmbARpybmaw4Oef7QlToZfdrLJui9xoXCoUADgD8uX
	2lxaZRO/NmnMq0Zf/4gkjE67ukkDVz6Olla4aqMjOjcpxdu7gGdKepOucwInLWQ6m4abRv/yKv6
	2y8gvoiFw5txCsjc/MNAcMnULTJjhx9GsZnj349wz0VG4Qx7IzKo/j4IXz++aGd1F+3MiRfEl1C
	EzksxQyRarNQJplmuE+9/XpdFEZNUDK10wpbru4MsIqVHU7Cea7hxKZuTqegfILNKd5HRSDFRDO
	FGCQcczv4FEoRbDVTn+TIY7UVhRYKl+EpRrD9uA+zVxKBWg7K6bEvW6WGt8dGXlPwpWw6NH4klp
	hu+8u1CxzLb3hjaj6D/TxhRa+nw5G7xShZCosU/9Ui0uTaPmv8+InFhYXVvvDNn6wRocnCvZBTw
	incdxb/E5vA5LIVzRNwpYMRkky4yIQK1A2eQeR2EME2ZUr/b8Poxs27anl0Avx3hrULZQv7zjDO
	5QKwAtG/yBmGppfPfDc87anLih/eb3joKgb8JtY7sFBRiuRc+ijUYKShZl44AvX3JOyvjN/j/SD
	pcvTGTCfCXOiIq+7I6atBwXftA/rNk5hHPuCBlTjLmMhQkNAhE1OSIvmoee/5asJGUssNo5mUzD
	ttO6ZI8PaYCDbZvHib3tlwZz2xDpOJy2mzi7+kjZc3B9TKTwSHaKHxkqIPwkux4GuQMzLyDl7T1
	pIewrEwmlfX7987c3qRw/WbUbMSGbhKbpcwPWASMqMsxYAIfaNsGlxwQ2CSo4W78hmYhaxMOPgQ
	2Qbzn3/GojUl7k9MhF79oIO
X-Received: by 2002:a05:6808:15a4:b0:579:f58e:bf8d with SMTP id 5614622812f47-589a2728f5dmr22346711b6e.20.1798678448590;
        Wed, 30 Dec 2026 16:54:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:31 -0700
Subject: [PATCH v7 04/25] soc/tegra: pmc: unlock only for a prepared PCLK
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-4-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

