Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743299;
	b=VCvgQP0qOCzFUlCiSp1T23TBBV5IgptZRFrB1p5fk8i7DMTU//uv2oRhfokUYAliETmV
	 6rZxriS6RWp2HJ1Qz/b85hUk/XF2wP2XqyJJFik48wDwLrjghYc3dprxFhvPghYD9r9/B
	 veEjOOMxrHNhLwUfxLBdARb48aMnoM69iitGdYbXs1TyAOQnf0C/U2NjPvR2S4YZdYIHF
	 WluQagRyA9svClQiO+D2eDro2YNViEUXoZk9vyNjr8m0YBsfe0jJeOW1xbeb7f/YIUdBY
	 w+1k0EnB2roO9daiGWtJo845HD7KxdXQHULnc4Bpy/G2xM5guREuvP33wfWWNEJG2nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SArbwS8Zn5oDKh44003LHbGMffAJYbncHQJiDJOuMXc=;
	b=w9L5I0BXhpR2lbSDyde/Ni9FP50DKLJiCZAF1vYYRqezi0W26ChWNxRkM6rG+nsDl4Ky
	 fGKjsG6y9AAYo3oS+Vfc0ICkDU6VlzoyOLYLG7eefV3T8ePv0y2rgdY1zNpO8l77UC0Sc
	 dgOcFRW1CiCfJFJ7GLqydWZCeBnJdCK76hE246mgYPNpZTiVTpo+Lavya1Vo/1vgvNU+x
	 q1jFIwtqjn5F1lbp5Z4NDEzSjrlufdpR42iSpW0fIPxUlOQdju6x0Fmhjm1ez+cZsR3o1
	 fT11P1LHylLbZhb7GWhq44Ne3n/vT16kCFLjWz3RoJ7t354H+vjpk4IKqB99D9bJmDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIVWWt0g;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77351606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77351606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIVWWt0g
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2877916a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743299; x=1797348099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SArbwS8Zn5oDKh44003LHbGMffAJYbncHQJiDJOuMXc=;
        b=AIVWWt0gCxloMO1oU3MCzmicWRHTg8h+PvUnPaT8mR4zLaiXTdApk55DPjduOjX9bs
         +O8cku/AQe8uOjF103JI1QNxRqnRxseygmQvl9plLG4AaZCsnLKsrlBktBxkgssGPpKq
         bsFGYit7P+rphBWXsAvnBsKJ4nPrQT75MErAKeAF7SskgdjeqisNIlT1HlKT6PJSfjKB
         zuW0ThsD/kx3+ztEzdzwtDhbrHbjb6b6483dZY0aEhsSUCIDBRjkdMzIiOWA93JPgwXD
         Q/jV7gM8nSCrLlu2rIpgkjf4Vym2ISNo18Q4uok4wuMYDA4b9VWRaq9bByNmRy63wHcN
         N94Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743299; x=1797348099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SArbwS8Zn5oDKh44003LHbGMffAJYbncHQJiDJOuMXc=;
        b=zqtXq6GuyTNgQgJ9oEeBLCqQFEwHUCtVd3axmYzANSkXSXAGn24DmqX5KEjJ2bNh5F
         oQ5OO/4P/H1t5AhJlp02iLde/+J5PxtiuLenxuKBfgdlM0gYGIvDATR60a2BK5/t66G5
         mFCMAlayApyQFkJfviXrQ/ehOnrqt32zeFbN+CLPnaFM9+eUOhszr2JnGLPzKspVzpwR
         zj16Eeoblb4Sv/PpmiogpHRjorSqxZ/lvlifDCQ7RHgJiSRjYz19xVYhgWiJdX+NUpL7
         cD4RlU+BXzDEYuVgiuCG0SKwKF/KeuXYdBdZvwFGPCYCeFWkvAkInMQ874Sxub/R26IL
         p6oQ==
X-Forwarded-Encrypted: i=1; AL+hErHYo7MbMs4A22zp5Up5jBJhUKSNHZiAfzXZTU4t9dI5M0XB9Ml0qvzbpFgyZZicTlKiL5gCPCEKhZ+wxZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFaOvP3A6cKgcr98SlMBlepI4ovp0c9GV9xbAH1RDh/nAMmibx
	z5xEmMGbDdn1yVXJOaLfSHl5QprX2GqiZ2GmRQret4eh6XFJs9eeQqEQ
X-Gm-Gg: AZFdTZdEHyOsqC8e8IoYNH2A8czeGAPcbDgcOEvPfhJzEN8c1ochgq8l4Hzjceq0/hF
	4O0rxASX+nexPxJ7kObA6Yw/ShkBZXE/PNQjpLLAaxizvsfAfxzKcwn8JcPGaimjzf25MM3J0R9
	cIh06T3t7NK0cIlYdFidgPnidtcBI7PRFfXo5CgJa7NPrMEanNjcjQH4fhQDU8e5H3ocS5a4BuD
	CktsgOFWyz25czC9ppr2AkTABbXYR8G3hBEM+t47FKafPbZYqHI3n2x5AcQzUWIAdPCc02p/6wu
	YQMQO4UFUuaXKVOmLTOkIQaEKjv13WBCYmiGEwSbm8jmtllO5kCLs2SGzlQf3wRZubQQLbE65yw
	N+oV9vcTlXmusXA+QgglvTy16RqsyKQ0an0NxxaXYHSnbNFaBfRtMdIr4WW4Pxd8SY11vGyW2zk
	OCPvB1iY7wsmMsrKm7fMB2PrKI9fVaFaBtaNoQ9xWZUC85pzbvkiBl03zUb+WO/Wuf59T1ADjH0
	jTNtf5WWN3i0EPXo3YRy/8Td1046U4GMyVc8jNp6RlqMj7q094knQctBNS2NQgi69UcBhW0oh+H
	Wv90jw2RUr4Vwcsla81gqP3//Uyl+oA=
X-Received: by 2002:a17:90b:1652:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b5e05531d2mr13464832a91.6.1796743297850;
        Tue, 08 Dec 2026 07:21:37 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:37 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ludovic Desroches <ludovic.desroches@microchip.com>,
	Frank Li <Frank.Li@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 05/30] dmaengine: at_xdmac: move irq bottom half to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:22 -0800
Message-ID: <4470920b923f3379ac1e2aa64107dfeea713ec6f.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/at_xdmac.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/at_xdmac.c b/drivers/dma/at_xdmac.c
index d40a8b40dddc3..bc36d98df2e86 100644
--- a/drivers/dma/at_xdmac.c
+++ b/drivers/dma/at_xdmac.c
@@ -228,7 +228,6 @@ struct at_xdmac_chan {
 	u32				save_cndc;
 	u32				irq_status;
 	unsigned long			status;
-	struct tasklet_struct		tasklet;
 	struct dma_slave_config		sconfig;
 
 	spinlock_t			lock;
@@ -1754,9 +1753,9 @@ static void at_xdmac_handle_error(struct at_xdmac_chan *atchan)
 	/* Then continue with usual descriptor management */
 }
 
-static void at_xdmac_tasklet(struct tasklet_struct *t)
+static void at_xdmac_tasklet(struct dma_chan *chan)
 {
-	struct at_xdmac_chan	*atchan = from_tasklet(atchan, t, tasklet);
+	struct at_xdmac_chan	*atchan = to_at_xdmac_chan(chan);
 	struct at_xdmac		*atxdmac = to_at_xdmac(atchan->chan.device);
 	struct at_xdmac_desc	*desc;
 	struct dma_async_tx_descriptor *txd;
@@ -1860,7 +1859,7 @@ static irqreturn_t at_xdmac_interrupt(int irq, void *dev_id)
 			if (atchan->irq_status & (AT_XDMAC_CIS_RBEIS | AT_XDMAC_CIS_WBEIS))
 				at_xdmac_write(atxdmac, AT_XDMAC_GD, atchan->mask);
 
-			tasklet_schedule(&atchan->tasklet);
+			dmaengine_schedule_bh(&atchan->chan);
 			ret = IRQ_HANDLED;
 		}
 
@@ -2312,7 +2311,7 @@ static int at_xdmac_probe(struct platform_device *pdev)
 		return PTR_ERR(atxdmac->clk);
 	}
 
-	/* Do not use dev res to prevent races with tasklet */
+	/* Do not use devm resources to prevent races with the BH worker */
 	ret = request_irq(atxdmac->irq, at_xdmac_interrupt, 0, "at_xdmac", atxdmac);
 	if (ret) {
 		dev_err(&pdev->dev, "can't request irq\n");
@@ -2392,7 +2391,7 @@ static int at_xdmac_probe(struct platform_device *pdev)
 		spin_lock_init(&atchan->lock);
 		INIT_LIST_HEAD(&atchan->xfers_list);
 		INIT_LIST_HEAD(&atchan->free_descs_list);
-		tasklet_setup(&atchan->tasklet, at_xdmac_tasklet);
+		dmaengine_init_bh(&atchan->chan, at_xdmac_tasklet);
 
 		/* Clear pending interrupts. */
 		while (at_xdmac_chan_read(atchan, AT_XDMAC_CIS))
@@ -2453,7 +2452,7 @@ static void at_xdmac_remove(struct platform_device *pdev)
 	for (i = 0; i < atxdmac->dma.chancnt; i++) {
 		struct at_xdmac_chan *atchan = &atxdmac->chan[i];
 
-		tasklet_kill(&atchan->tasklet);
+		dmaengine_kill_bh(&atchan->chan);
 		at_xdmac_free_chan_resources(&atchan->chan);
 	}
 }
-- 
2.43.0

