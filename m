Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573175;
	b=OX3UHyO0cKLjTn8zp1gdrjrXgbA7M3AilsyMbOuhcprMOZNKI1NRh7rp2q9gAAL83jBk
	 XYHk0BIFgCwOhJ+6G3vrIGliAbyNh9ywUxKPpjG6zyaypVWU74tJBhMeWTvir3Qt+XHbS
	 GA5UWTVc6QaIwEoS1kIzpWRmKFpH+QO9vySW1jTmRphApc26ZSLFxpbzdhGjNhpObOF32
	 XGGuNEhC4oaINIYxTQFJfKNJ1y1GtpwKNImR8cCE/Jdel1429cJTyBfkgKy52MAGVir+2
	 EDlAGRR45s21zgSX5Kbx/jEdr9BAN88OfoNDFkJZM+7iPmICuXokpksUrMyzadFA9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573175;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=rGgW0BrZlkrgfftE7He3dzis+DdoCg8gDpb+bQ4p99A=;
	b=3J+esMVZW0u9FCl6tx8J6HGaXHmm+sChF58txCguFVKnzIUx4GWwY0loQVrFmNT1oZth
	 /pBrlhxeZZEl8JoKa2l9LJ31tPcuVxgab4g8MHlExk437AlVpY+tBWvfZ+f77MNVsZ8Ex
	 Mcgds8ACckaOTMm1GujrWXPz66NOp8NyEz8eTEmkUiIsPU7zUt5FIw3sEMxJtCiJ3tCyK
	 lF0mJPg+pQSsX/Q/0/rIK8B9z1f3g2evezFfIYbXsqMGEnJjXIusgJcANrTuaznpxhOPi
	 E26iYI15+9z1S1upLWC3S0wS3MkJmY4yS3A8qKXZboZ0J/whLhmhfvR/s6rHx4aiVIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fJfVkIaN;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E11606A688
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E11606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fJfVkIaN
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso667751a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:52:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573174; x=1798177974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGgW0BrZlkrgfftE7He3dzis+DdoCg8gDpb+bQ4p99A=;
        b=mr3090Gglk3QdZy9P4t8Zvd8/A+T3pc154ZfOSzXC/SFz/7bnuCW8MT0WkR4WJ9pH+
         Ewb5JrHWMxYDRd2WbY+d9ayXBQxi2T3EMKe9RLpBumDNAZhSkx2r9YXFviQL3UD3VHsr
         GN1lMvfuUUFZRW2BRzBdtHR4hAju+jccKc8qeVmfOcTfWxRrQVocTFu0h8+niQRojkmw
         80Cu34/ZhI7eXO1YOJpHKhTd/X0nZGhyKi250YWHpng/hNxvXcUvDjw2n9nZQIBCyBY6
         D7wpj8pPFXqZOqzS39nVgsBwrydgUDk5gQGuGgvTnKXzMMP/daboeTiOiCDhEc8CS8Vi
         0FJg==
X-Forwarded-Encrypted: i=1; AL+hErG5q7rrAvx9fj/lgb2PS5wbPnCWIPpPLD0Qqp7rgFw09gIX/Bf62aOVxSCejSbPi+Ws1U23p/V0MfRig7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRsetptdmFoS+3tPKGlH9rX00yc5q9meHnvsuXPd3aZaB9jbps
	Nj+5CfrWWVqak1yDZDr9WCrOQXmoxzTacoB3bWLVM6y9Xts2WHI5tw2yds97+XvPsDA/ptv4TQo
	WtvxMu4ftI0f/y1So7Iai/BsH9huKPb3WnSLUg7axLYm/LolDjrGtcr7PVIQsJm4dG5t2tPJbEk
	q0f52XyHTcoKnmKZc6IPS61b1ENGcRynTSN1YSyMwyY/hrb7M/F9IiEPJSNaK/XXyhROrMFTUg2
	xsnhzXkUL8CmSQF6A==
X-Gm-Gg: AZFdTZcIdunZH8pmmYUVPJxd4ZA7tOkLnpxF4N/37icffxyxB1HnXTKtGntUTW4YTx+
	PL1PeY7dhxiS/kHPZUhpk9tLaPuoYs/ue4V9XSzZeW50lwj+4pf9CvaEarT6LJfwWCf84ISKmOE
	ND5TtC6ILc4IYtKDkwDGVdE6Vx1FC+axJnGgsr+EUcAITM+p8+wdCqhM2gX0KN/W1oDp/0Me4HU
	ZXlPSgK2KrvhaASRIzoeU/1wfCMH25INHOL9UzI4Cqb9tAUNnEosAE4UXP6YkWV2IW6ZOwbDc8T
	YtufuM2vwwZ7scxV2yoXbcL8cyIf7/JsoIH3Zd8LUOATmMVOD9tzbqV2V4alKWjoZWA5osX1y6D
	E0L8Vpb7DKaagFXe3p2YEv+qZsaZcYqP48t/vB3n38G4DCkl1zwIQtBZbVjKgDIgeByc50IQ/mE
	4U6DvpHHHecLyZcHogVVNWd+zIge0Io/H9L7UAjLbppCvS
X-Received: by 2002:a17:90b:55c4:b0:3ac:9176:e836 with SMTP id 98e67ed59e1d1-3b97013ddd3mr3044357a91.21.1797573173951;
        Thu, 17 Dec 2026 21:52:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98db35042sm256326a91.2.2026.12.17.21.52.53
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:52:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02c63901aso16136365ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797573172; x=1798177972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGgW0BrZlkrgfftE7He3dzis+DdoCg8gDpb+bQ4p99A=;
        b=fJfVkIaNIvajngal0xqnvB0M+W9U/VFkq9hMZHdwdzoCa6+qj7egRaUo0rfioQaQMk
         lULpTQ9zOvjxrN1ZtGjM7bM69oHb0PCNV9GoK70qHexydGGv20FjZLZkRy4567fDVCfi
         Qip0N6knBJSkwyzg3UNViJcDpIuCtLokT/0kM=
X-Forwarded-Encrypted: i=1; AL+hErHiuAw6mBSPzvpXOSzM+L7prSScqkb9CuLL7ogaPh2dj6umVAsLMKUFfxTsBuwgAi2yWa5daUCxIsPlP3c=@vger.kernel.org
X-Received: by 2002:a17:902:f789:b0:2e9:84f2:3738 with SMTP id d9443c01a7336-2f5488df80emr38454315ad.6.1797573172222;
        Thu, 17 Dec 2026 21:52:52 -0800 (PST)
X-Received: by 2002:a17:902:f789:b0:2e9:84f2:3738 with SMTP id d9443c01a7336-2f5488df80emr38454175ad.6.1797573171749;
        Thu, 17 Dec 2026 21:52:51 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm90780925ad.57.2026.12.17.21.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:52:51 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next v2 3/8] bnge: factor out IRQ affinity helpers
Date: Fri, 18 Dec 2026 11:22:20 +0530
Message-ID: <20261218055227.1230321-4-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
References: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Pull the affinity-hint setup out of bnge_nq_request_irq() into
bnge_irq_set_affinity(), and the teardown out of bnge_nq_free_irq()
into bnge_irq_clear_affinity(). No functional change. A later patch
that moves the NQ lifetime to probe/remove reuses both helpers.

Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 51 ++++++++++++-------
 1 file changed, 33 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
index 264f29a0ce05..55908c10b5d0 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
@@ -2709,6 +2709,37 @@ static void bnge_nq0_seed_cpu_rmap(struct bnge_net *bn)
 }
 #endif
 
+/* Drop the affinity hint and its mask. It must go before free_irq(). */
+static void bnge_irq_clear_affinity(struct bnge_irq *irq)
+{
+	if (!irq->have_cpumask)
+		return;
+
+	irq_update_affinity_hint(irq->vector, NULL);
+	free_cpumask_var(irq->cpu_mask);
+	irq->have_cpumask = 0;
+}
+
+/* Pin the IRQ to a CPU local to the device and remember the mask so it can
+ * be released again by bnge_irq_clear_affinity().
+ */
+static void bnge_irq_set_affinity(struct bnge_dev *bd, struct bnge_irq *irq,
+				  int cpu_idx)
+{
+	int numa_node = dev_to_node(&bd->pdev->dev);
+
+	if (!zalloc_cpumask_var(&irq->cpu_mask, GFP_KERNEL)) {
+		bnge_warn(bd, "No affinity hint mask, IRQ = %d\n", irq->vector);
+		return;
+	}
+
+	irq->have_cpumask = 1;
+	cpumask_set_cpu(cpumask_local_spread(cpu_idx, numa_node),
+			irq->cpu_mask);
+	if (irq_set_affinity_and_hint(irq->vector, irq->cpu_mask))
+		bnge_warn(bd, "Set affinity failed, IRQ = %d\n", irq->vector);
+}
+
 static void bnge_nq_free_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 {
 	struct bnge_irq *irq;
@@ -2722,11 +2753,7 @@ static void bnge_nq_free_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 		 * rmap.
 		 */
 		bnge_release_irq_notifier(irq);
-		if (irq->have_cpumask) {
-			irq_update_affinity_hint(irq->vector, NULL);
-			free_cpumask_var(irq->cpu_mask);
-			irq->have_cpumask = 0;
-		}
+		bnge_irq_clear_affinity(irq);
 		free_irq(irq->vector, bnq);
 	}
 
@@ -2758,19 +2785,7 @@ static int bnge_nq_request_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 	if (bnq->rx_ring || bnq == bn->nq0)
 		bnge_register_irq_notifier(bn, irq);
 
-	if (zalloc_cpumask_var(&irq->cpu_mask, GFP_KERNEL)) {
-		int numa_node = dev_to_node(&bd->pdev->dev);
-
-		irq->have_cpumask = 1;
-		cpumask_set_cpu(cpumask_local_spread(bnq->index, numa_node),
-				irq->cpu_mask);
-		if (irq_set_affinity_and_hint(irq->vector, irq->cpu_mask))
-			bnge_warn(bd, "Set affinity failed, IRQ = %d\n",
-				  irq->vector);
-	} else {
-		bnge_warn(bd, "No affinity hint mask, IRQ = %d\n",
-			  irq->vector);
-	}
+	bnge_irq_set_affinity(bd, irq, bnq->index);
 	return 0;
 }
 
-- 
2.52.0

