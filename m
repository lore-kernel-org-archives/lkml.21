Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556735;
	b=HkKBSOCJXvUKqy2MHD3QE2TwwfA/8gl2qbKoX6T2dn5i/eaUBgscowxLGCC5Ep3fmcxp
	 j6JDmW7JhdhE2Qsh3By44P3FSxttVMVHCN4WH8pKN126U/07kITmQ3H2ZDLP0yx9W969N
	 FvwIP0qBGgSp3c8xvAkw7LG6374zEZxUldQwNdN0FkMGPsqL60qgWP0chAdoRR7AoDbi0
	 s/816PCpVk9ujYLR9UzV4NuNjp3t1OAItOSh1WwWwifwAztWxJuOvjxFifWhQeWsbRFMu
	 IdAeknS5i+ZY7QTp3aWt8nCRtJ54SFTo30ZfcIXqsipYR4rqKcj1m0icDRgUA9a1WRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6tsJuE+iMmSgFwZNjj10TDPXWO7Iq9JW/E6jRdbaSbk=;
	b=cy/LZRJikU67hIYn4N9PS9ej8nLvsHGZYT9Gi23K16u5BgPPp1zUsSsZkPxyt4rN1VwW
	 Ne9L6IBVG6j3QIaLlveXYlRbX4qrQBmA9sTVXOGCLc8bSt/+i4e9dX1hHW6jq25H0zrEh
	 R6+WumGpIKkZeNvzp/Dw4fVeIV660mPCykVU+sGx3KdLqvTT92h1Y5U26fave0zG4e2cn
	 +aSFEzQpLEz/iR2FmcJVtyhJzrWtX/latoGHa5gwKOX2tC71XmeZuzqBUiu9iin3NmyUo
	 jyMmVwSoek/HAtUTFTJr2nSdgQxUDCsqtFTWTZo8vMIQ5N9ymb3nSxwQK76T1/lftCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+xrLR8B;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8814B606A68F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8814B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+xrLR8B
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso2831422a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556733; x=1799161533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6tsJuE+iMmSgFwZNjj10TDPXWO7Iq9JW/E6jRdbaSbk=;
        b=K+xrLR8BwEBvjY7wS84RK73w8dSZrWFAxgWUfL12UlJY81Ko3AbPbMUBptQKTU2wWm
         wwvjlfXLYp2O7zN3W1vlzQz/GKxvo6AEv1nzKx1AhOJgYp/DV9W5oL33X8l/Bw7r97yN
         CfNefUIFmT8v8imn3OkDOhi7BWG83CeQsmY9zMekqWW6ltDlXDivq1RaY4iqCwAGhsph
         /jMeb1p2RxRnJiT5SR5xTTzbR2j9wxmkteovIm90g3k+7mDBoN9SJYC/U8vbdCS7ili1
         a48Rg6lfgnMNT4il/uywqlexhNp9rBWnnuhQS3khYo7p1qm10wAl6lC7Ku4gjhpquPX4
         djnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556733; x=1799161533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6tsJuE+iMmSgFwZNjj10TDPXWO7Iq9JW/E6jRdbaSbk=;
        b=bqg0IjJThpSqBkllI4GZMHgTx6uu7UlGZUzjuu+R06Sw5ekKKhaGNpC7+ekWWesIgC
         20dN1hndj7xpIbp3c8LoWW97I/9cmnIrV1ZGRYBGcq6B6UjDYoA1d/u+cFYgqAftFtIz
         WprBvG6Jbr1e9oxgNjq7D6zOFWimWv2it4spyVdnFOFK0f/MEmN9JOedGN4v+ZeHwAIv
         XUxHOxqIy21sVpw6GykIGC/EfU6fMovE/EPv66WVxIoFazqQwdyROCw+G+skHm+xxq4P
         kzM+8U+6EYTAVKPHmd5EVvKHXYRVHEjg8z3++2wHHwVl1ctbxTeQ/oJr+fDsaxopP34F
         CU5A==
X-Forwarded-Encrypted: i=1; AL+hErGBBQTxPU3P9Zjw3PxJ6gpLefPWyjhdewj+V0NJaOE2usHaLjHI4kOHUbluOrojiwpHxLl6NP0WomsBebo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFV+o2Ku9sRM2RTUOT+mDs1HgcTnmxwPCUHKwub6fzIoaEvLfmp
	WSmCFmqeyJRiagihO2UaHmgq2ssJyyJnPwBnvqk5EZ90jAFHbSM1flLP
X-Gm-Gg: AZFdTZdEPvRmZrBCFPR1r47am10wN4ElvcGMnmFxSSBZhBOVu2ggKCR0qZbeE+GUWhu
	eFI9vpcDOw0MLyfPu6/NpbD11Rxen6mJ7nS6vQSKHF+Lb+IeOphbfAorfWDvyvkeLDWZJCR3Jvq
	6iD+q4eE3F8oOL4BboON/6GFBNI1AaddeXee9uu8fEiycqEa/DJ+XhQv/Qi5fcOzFwOBjvmuj7T
	So1q2jobYpSjvHJro2THuMq88cVLEWdKyloHUno1uaw62dYP9KorCEsk4Dowb3EQ3s6VyOCDDx/
	6Xxeg/CQEZRecGuZtCFq20N6B+taRZmYroDdtvNY8bCO7HVwAUaKaIqRJSlew8gEtlgNaiFXVD6
	OkVfFz4aJEvQJ5/YMWBqg5iXiPAJlo/Yv4krCMpE9s/o3noc/e7lfV4iL1EV5huXjsBZ0Y8VoaO
	RasDmaIGjxVHJo8uYJnEuNpwx6bWxJvNFvN4/Zb9SOkuC+pTbwCG7qXz4olMqTKWkqR4P+uDpDY
	4RhXGsoQDO3haGXPIJ1vslY+QofynL3kQYyb5tIpqXVFWQzg7PputdQ3P33UiW82Vi5uB5x4fVN
	CbC137uA4/HpruC+dmXNOy9guS5uKEIl2pDmOK4LcMfbG1fAUHk=
X-Received: by 2002:a17:90b:3b46:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3bbbb7e3741mr18370347a91.46.1798556732847;
        Tue, 29 Dec 2026 07:05:32 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:32 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 06/29] dmaengine: ep93xx: hook callbacks via dmaengine BH
Date: Tue, 29 Dec 2026 07:03:38 -0800
Message-ID: <2fb49bd0c3a5f1b86987e40833412e862abfd7b0.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/ep93xx_dma.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/ep93xx_dma.c b/drivers/dma/ep93xx_dma.c
index cbfe74fc8d71e..89439a58cf104 100644
--- a/drivers/dma/ep93xx_dma.c
+++ b/drivers/dma/ep93xx_dma.c
@@ -167,7 +167,6 @@ struct ep93xx_dma_chan_cfg {
  * @dma_cfg: channel number, direction
  * @irq: interrupt number of the channel
  * @clk: clock used by this channel
- * @tasklet: channel specific tasklet used for callbacks
  * @lock: lock protecting the fields following
  * @flags: flags for the channel
  * @buffer: which buffer to use next (0/1)
@@ -196,7 +195,6 @@ struct ep93xx_dma_chan {
 	struct ep93xx_dma_chan_cfg	dma_cfg;
 	int				irq;
 	struct clk			*clk;
-	struct tasklet_struct		tasklet;
 	/* protects the fields following */
 	spinlock_t			lock;
 	unsigned long			flags;
@@ -796,9 +794,9 @@ static void ep93xx_dma_advance_work(struct ep93xx_dma_chan *edmac)
 	spin_unlock_irqrestore(&edmac->lock, flags);
 }
 
-static void ep93xx_dma_tasklet(struct tasklet_struct *t)
+static void ep93xx_dma_tasklet(struct dma_chan *chan)
 {
-	struct ep93xx_dma_chan *edmac = from_tasklet(edmac, t, tasklet);
+	struct ep93xx_dma_chan *edmac = to_ep93xx_dma_chan(chan);
 	struct ep93xx_dma_desc *desc, *d;
 	struct dmaengine_desc_callback cb;
 	LIST_HEAD(list);
@@ -853,12 +851,12 @@ static irqreturn_t ep93xx_dma_interrupt(int irq, void *dev_id)
 	switch (edmac->edma->hw_interrupt(edmac)) {
 	case INTERRUPT_DONE:
 		desc->complete = true;
-		tasklet_schedule(&edmac->tasklet);
+		dmaengine_schedule_bh(&edmac->chan);
 		break;
 
 	case INTERRUPT_NEXT_BUFFER:
 		if (test_bit(EP93XX_DMA_IS_CYCLIC, &edmac->flags))
-			tasklet_schedule(&edmac->tasklet);
+			dmaengine_schedule_bh(&edmac->chan);
 		break;
 
 	default:
@@ -1415,7 +1413,7 @@ static struct ep93xx_dma_engine *ep93xx_dma_of_probe(struct platform_device *pde
 		INIT_LIST_HEAD(&edmac->active);
 		INIT_LIST_HEAD(&edmac->queue);
 		INIT_LIST_HEAD(&edmac->free_list);
-		tasklet_setup(&edmac->tasklet, ep93xx_dma_tasklet);
+		dmaengine_init_bh(&edmac->chan, ep93xx_dma_tasklet);
 
 		list_add_tail(&edmac->chan.device_node,
 			      &dma_dev->channels);
-- 
2.43.0

