Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743324;
	b=Ad6Qalyx3fc5yw7azD3vt4dJQCptEknnbdPl0BlVmE9tT8xrE/ukzn6k7lJRZnaLdz7h
	 54XA08+d/4nxty2oasimtcZSLTmcGZ8UDnmDjLWu6P7cAXtjPAPm0GGKP//GEKu8++LJs
	 t1rFQPdtXovs5cgsgMVhTWoPVMDiamBcae3/0ETeM53sC8AXDfER1JUndXYngmsGOQlww
	 nFlDnLAXwHeT/A6GCHvQbglMjg9AZBdZ7juPrZZmvncbGGP0mf0DbYtgfZ1LwDNmPh6nH
	 kSWTz2JJLReFeRrCkSRRVyk76YhSj7PsasxJuALejJvbEIcNv/O1pcisk1141GcPGww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n/NFvCcEOLTWenwXXPiABsc+Ef6FLqt4bP1umsnOyTw=;
	b=Sp02jD80f6J/x0K5rq0Eje+uNfVcm0lCei2Hr1Pznll6nUSD1IjXSWFN6+xpxWkfaizB
	 g1xc8whsDScrXWxtrbARk1vC3WZtnhyWU5tYrdtsqtUL+2oohjF/IynoAFaxk6wd/NUtq
	 BExtAzPMDBRNg9M08E6FLQ8hvs2WDgtOvBWZiKvsPkzWsj/zXOeYitRzjKUXzBYz1+SaN
	 KNT5zJx4NRNCdR9EO7HmyK/lTTkOQXkPZ2AXxWaqlkQGA1RHNiwkUptdizjmcUYtu0Wtx
	 Lrr2InGhMNHNf9/rN17qUY30tM+lcP8+EYEFxb0VbCpAR/2ovTLmjNKbGxFP+ae9DXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLsOPSWD;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDDB606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CDDB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLsOPSWD
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so3419504b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743324; x=1797348124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/NFvCcEOLTWenwXXPiABsc+Ef6FLqt4bP1umsnOyTw=;
        b=jLsOPSWD2jj+BdPLowR//WsS4x644t+S984cB9I8xx3yFpUX+PFGW0lsHCN1tfH3eq
         CubrcIStU7ZLebxqZvhF6tQ8ntf/Y/O+fqyr1vcNC5t6OM9cuvcDZkpuTOXCXHh2++xz
         j3MhE/kYuNRyWftU6AvHyZd0z3ASlYUOIVwzrxOA8/xoYfHpHQaVQedlCzJ8fQjG0jtO
         aD3zJrlyIi92UKyaTHH+OT/T+7/GE5XZH3bWvp/+clrHzBQ+CpIpVUAm5MQ+B8UqvYvE
         xbJEruWOP2mahBdcEcX1Kmaa6+P3XjDNq/ohtw7b7KrENONjZHjUPH4Sl0Aj09+BMimv
         T3SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743324; x=1797348124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n/NFvCcEOLTWenwXXPiABsc+Ef6FLqt4bP1umsnOyTw=;
        b=wo+bli6HYKOctY96BW4eYqAF2uoC28XXiOFHWlXT9DnrXAIoRgSJLuMpDmS5w4LORt
         uIXP3+t8Y4yeE12D54niseXmWa+AyI7c1yiTLFQKSRI8D/0JWnAT0VFlQNL8V6RQUl7J
         Aszl/ZF/wMvVyvdvLhtLYKUSw5Nrb/vZd6BQNJZpHpuCK5Tz+lyTb8mYqahndMZJQYOM
         UT5ROe3o9q9/sR9Ifg3iLeTQCjVCWMfyOhUEonz7L1Z/Bq8hqOgWDCmwfZJVwVM7TkQD
         G5Wx7P9jGJ3s3blhQAD7KuXJ+pzTKb9ReeRcv7LD+MPeU71a/qLAGEIJJ5Ir8bev+ZNz
         Rwkg==
X-Forwarded-Encrypted: i=1; AL+hErHE3NJfep+vMUE0f5kw5mXLYGE2gvdRZeXjNpCzx36NY8QYBy02/BlYfUD7fRVWehDoa5oRk09bKaS2YM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEW2Ni/R5wIxl5nNOLWvBkx14Pk0o93qWkult9qZsqe82b1HqfJ
	GLqHeVWmr4PHG3I/xJYP42btdTAAEJnyNOiUcTeFKPk4UbC/1SfY51M5
X-Gm-Gg: AZFdTZfvHqmCIlPq8F1iGaL3X1AJjoPAdN9XVFkSLbzZf5tmI4iLGme5JFEx/K0hd4B
	CkcFRqjq2ggQcWYwV4Nz88HWNP/oH0R5alsaUfNlrg67XmLqyZb+4fuYQ0Jrl6wUbLpCtG5HbOG
	SLAMAMI++tsHiGEvp7Gm7tsZnznHPgqa+za5ulANBZVfCLVTh3tebC39zcH8v+pTUaBdsvkMBLZ
	6T+PSN9odiFpEtSxJGeI3T4fIuqNTgYGytsqUffVsqfkcvSXrwVLsTeIGNC7uAi7fwENkMKmf/J
	pGff3rRq9dBPfHRFo2IjQELflXB5+Q5l3RbKqE9U4KWyrO4Cxrx1GiMcB75zo+oV9kmiYRa+ols
	WdorM/kDvS+Zz8x8AUIcGqkYb9gQ0cDfznXaTpRQlN70qjQUhOFweXm0MtTQC5QrnKm5e/gGdv9
	rJd+kbObT5bSbQ8g8bWX06lchO/DUa24HAVp7al5pdw2GCyiNmjnGktSG+Rt6WSTY5+UdsNXWMx
	B8OrPuc6IfJu3QQeZOpbmJrw/g5C2wY+2bWSw0yyNVc6UOmxIBNO8dUY5oQLCHzDv3SjDes5PVc
	EMEVR2IEwW5mOfs+Fm/36DU/py7e0ApfCYRmC2U0uxQKjI8uZK2M
X-Received: by 2002:a17:90b:2507:b0:3b6:2023:69b7 with SMTP id 98e67ed59e1d1-3b6202370d2mr7609594a91.38.1796743323621;
        Tue, 08 Dec 2026 07:22:03 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:03 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 12/30] dmaengine: mmp_tdma: hook completions to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:29 -0800
Message-ID: <4bec5d5e90228b9cd7180d28a00ebc2ebe9cec32.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/mmp_tdma.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/mmp_tdma.c b/drivers/dma/mmp_tdma.c
index ba03321eeff79..d20aaa7567a6d 100644
--- a/drivers/dma/mmp_tdma.c
+++ b/drivers/dma/mmp_tdma.c
@@ -102,7 +102,6 @@ struct mmp_tdma_chan {
 	struct device			*dev;
 	struct dma_chan			chan;
 	struct dma_async_tx_descriptor	desc;
-	struct tasklet_struct		tasklet;
 
 	struct mmp_tdma_desc		*desc_arr;
 	dma_addr_t			desc_arr_phys;
@@ -320,7 +319,7 @@ static irqreturn_t mmp_tdma_chan_handler(int irq, void *dev_id)
 	struct mmp_tdma_chan *tdmac = dev_id;
 
 	if (mmp_tdma_clear_chan_irq(tdmac) == 0) {
-		tasklet_schedule(&tdmac->tasklet);
+		dmaengine_schedule_bh(&tdmac->chan);
 		return IRQ_HANDLED;
 	} else
 		return IRQ_NONE;
@@ -346,9 +345,9 @@ static irqreturn_t mmp_tdma_int_handler(int irq, void *dev_id)
 		return IRQ_NONE;
 }
 
-static void dma_do_tasklet(struct tasklet_struct *t)
+static void dma_do_tasklet(struct dma_chan *c)
 {
-	struct mmp_tdma_chan *tdmac = from_tasklet(tdmac, t, tasklet);
+	struct mmp_tdma_chan *tdmac = container_of(c, struct mmp_tdma_chan, chan);
 
 	dmaengine_desc_get_callback_invoke(&tdmac->desc, NULL);
 }
@@ -583,7 +582,7 @@ static int mmp_tdma_chan_init(struct mmp_tdma_device *tdev,
 	tdmac->pool	   = pool;
 	tdmac->status = DMA_COMPLETE;
 	tdev->tdmac[tdmac->idx] = tdmac;
-	tasklet_setup(&tdmac->tasklet, dma_do_tasklet);
+	dmaengine_init_bh(&tdmac->chan, dma_do_tasklet);
 
 	/* add the channel to tdma_chan list */
 	list_add_tail(&tdmac->chan.device_node,
-- 
2.43.0

