Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556780;
	b=F1y3AcNZHjl3UM2Emb0EEuPZhKJJb5xCKV5DvEFDKiMXhTwOClNKVEbMjy3wSc94BWFd
	 /50LVRhYxrmNFHUX4635J1ZRqzgmvQUNu5QgsMJnWVpYLTdtP9OZbYX6ICmBDunsL+NFV
	 skccOXisb7SMJ7wvw2KZ8Vu5V9uc8MVs0X6ItBBK2l5dT93tyF4OP7DOnubM3o+5c6xw6
	 qepfY5RYbxmZ1P7Pq1xlofF9BG4R+c2jN0/3NFl59txebbgXxp0U30+n7Z3zzqWaNcXa3
	 do+CkV9R6tl7hLInsvfSGePGo+/DtLf9fQ14B4JlWEBMowbYezRW0J+fuwtxt1t221A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Or9nEmv4U8qCc/67spTLjqTrKROBbVjRx8worMhDRSM=;
	b=UsDkSJpLJomxLJbblrXg+xRDg2dEvUnTMsVN2rBhO1D0aGg4eygfQN4dh3WAuHNIN9Mu
	 cuUZp4v1xNhkuFdZA2cc50gpYp5tYIV/1McKFObuTofae05VTvlwSUiF+U4lMHIMWHNaD
	 7f5Va8NQ6G+wWAj04jpBekNwHLr+CIkfxkFtzv3xp1ur2L7aoyX/YsO91oppnDqrVEVPJ
	 yHpVsF1GDRtgfL+aS6aTxPW3Z7CjoKlXDUlyIkZukR7NRKLu9tkdl98DCox/7jWwDbQV3
	 ypUJWBM/MVHkCVQABbVeMTUOywDSE2Y0UE9Q7npGJ14xcyPLKYmSlWxiPMChlEUkscA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7wu43Ut;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B87606A687
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B87606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7wu43Ut
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f71743cfafso36950865ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556780; x=1799161580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Or9nEmv4U8qCc/67spTLjqTrKROBbVjRx8worMhDRSM=;
        b=l7wu43Ut2Jw6qVjaKJVXiiZ7CR32lc+KC2oxtuyBJBLHhllkIsEsKV7wPStPvB2Agh
         1s1VMg32ItnoSRlvmmzDBJekHG7jf63mbWEF7DcCP4ZM2XF8WO5Q9F+ZG1vCwsb+6GcK
         6Gfg4nqtvVxknsVWSE5jZsVXJPv9+row9gkpR38aPq0zN7DTnuc/pKqADMPDX4NYQaKX
         KtypkAYUZkeFhShD1uvPU0lH5yjLs4Py/Kjdr8YKajPxQ2QeJMbOI6GKTpa6C/iu65Sy
         tVmXqqdpOqmmkb7qJs/L2w4T8Bt+14A2/UucZZQiBAPNoNv64brCUtIuM/3YDVVP0/QU
         NiQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556780; x=1799161580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Or9nEmv4U8qCc/67spTLjqTrKROBbVjRx8worMhDRSM=;
        b=ypxU5winNeFyWwYMwj/QqBfGTIUSHzV5Qv17bDDRcBNaITrMUVMiohg7H2NyqwZGHx
         wb4wBTDwmo0/4Um/VPJehDSvIKQiGcXtdQj25Dfv87dinDbJ2ldcpIowLpaxG3PJcNi5
         kP0jlfDDDMxFugPldiO+F3PYMcUzOuv7hIgPc3SBvk/xMw6eWj7Uy+MyWTFZAsVRQq/F
         YGUJhwF3iWTJavwYKZcs4eYwwN6wZc3mE7bpMekZaZpDAJaaTxq5qKyLodqbpeVZKud8
         AdS6m6NJYXtU4P62SacJiLpp+N6dt03RDnN1cFIg47SvTnhaw1t6Ae5bRqdRn0kKeTkT
         abdg==
X-Forwarded-Encrypted: i=1; AL+hErFbNMbWuuuiBWMX9naPvul3j3VXILGPj7cpXoCaTLTDKklG4VORPiENdWXo9KkNOOmhr4SpJEA0TS0o9W0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl7/iaJ0zwyM6aF+Bu16cnIcpI/XNhLv0kZrkOPXNNxXJByYUS
	CtqdkVPDDfdLmy5PoYc53+vjnOewYk7ipm6KKqWiT/4N5/OKOtoKNWid
X-Gm-Gg: AZFdTZfRhSybbvddbIaUHVlfRv8UJDRrlKqYBD6Vf52nKMF9+Gxf3nBDGRMz2yep1HE
	wb+jIapbpgPqUEQjDJRP7mlbJ3WKa7fbF5UFRCL1l3CD6LgHtRIkykvebHtQDttyjLw+Ag+Heaj
	ptNxy1qovpacDOMti0bqwuUrjqx/mAFPtvkHdd+MoIfaJhVRz2noXuRxO/jdhQGqehh6hYwiWoH
	1/uTJLMumT1mYSVkXA4C4eocm+/rWd6SIvZJGEYnSIsW8v4hbwyTbIA4pMLMPrbI+5xcCnd8++x
	XsH7EYVLLHVfhUN10YQjJuOytmLuxRWDO/m9ilKzN/M1BkT7BWdPQneRtJNsFWBT/wNFPsbkemw
	dUiaUfF9pWmPWl9DxKwVE3eK44RZJk4EfOdzithd5Yd2tHwQWvafHZb9eJqkfRSsVNy5gFe3BNd
	UXgHZH8JtjukNIdyqpQjSQ9viImj4NMm6Q7orRYQXw+WnYzkJ76D1U2Qe7zdPG5jOoXuP4lOpB7
	2JNPlF2UFbgb0+6mdgGBCxvXZdV6WbwCCoXN6K6NDGUQOoITUbVpY3lpOusV1rGh/aXdj9cb1e6
	+ehPnRXL+c1sDlYnh3cP2Poc3dR7yhdYwLBnsgHMDNJGcTUEyeJD+RyWqbHFcTc6JFVUbeQV
X-Received: by 2002:a17:90b:3d92:b0:3b9:58d1:660 with SMTP id 98e67ed59e1d1-3bbbb7c3b3dmr16844858a91.37.1798556779741;
        Tue, 29 Dec 2026 07:06:19 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:19 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Suraj Gupta <suraj.gupta2@amd.com>,
	Srinivas Neeli <srinivas.neeli@amd.com>,
	Frank Li <Frank.Li@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 20/29] dmaengine: xilinx-dma: use dmaengine BH instead of tasklets
Date: Tue, 29 Dec 2026 07:03:52 -0800
Message-ID: <cd1fe4ede79495a14a5612d68db150ed09ebec8d.1798555165.git.allen.lkml@gmail.com>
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

The MCDMA interrupt handler scheduled the tasklet with
tasklet_hi_schedule() since commit c77d4c5081aa ("dmaengine: xilinx_dma:
Use tasklet_hi_schedule for timing critical usecase"). Set up the
channel BHs of MCDMA devices with dmaengine_init_bh_hi() to keep that
priority; the MCDMA handler is the only one that schedules them.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/xilinx/xilinx_dma.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/dma/xilinx/xilinx_dma.c b/drivers/dma/xilinx/xilinx_dma.c
index 69f61ba1652bd..5cc15b9d06b0b 100644
--- a/drivers/dma/xilinx/xilinx_dma.c
+++ b/drivers/dma/xilinx/xilinx_dma.c
@@ -417,7 +417,6 @@ struct xilinx_dma_tx_descriptor {
  * @err: Channel has errors
  * @idle: Check for channel idle
  * @terminating: Check for channel being synchronized by user
- * @tasklet: Cleanup work after irq
  * @config: Device configuration info
  * @flush_on_fsync: Flush on Frame sync
  * @desc_pendingcount: Descriptor pending count
@@ -458,7 +457,6 @@ struct xilinx_dma_chan {
 	bool err;
 	bool idle;
 	bool terminating;
-	struct tasklet_struct tasklet;
 	struct xilinx_vdma_config config;
 	bool flush_on_fsync;
 	u32 desc_pendingcount;
@@ -1230,11 +1228,12 @@ static void xilinx_dma_chan_desc_cleanup(struct xilinx_dma_chan *chan)
 
 /**
  * xilinx_dma_do_tasklet - Schedule completion tasklet
- * @t: Pointer to the Xilinx DMA channel structure
+ * @c: Pointer to the Xilinx DMA channel structure
  */
-static void xilinx_dma_do_tasklet(struct tasklet_struct *t)
+static void xilinx_dma_do_tasklet(struct dma_chan *c)
 {
-	struct xilinx_dma_chan *chan = from_tasklet(chan, t, tasklet);
+	struct xilinx_dma_chan *chan = container_of(c,
+			struct xilinx_dma_chan, common);
 
 	xilinx_dma_chan_desc_cleanup(chan);
 }
@@ -2128,7 +2127,7 @@ static irqreturn_t xilinx_mcdma_irq_handler(int irq, void *data)
 		spin_unlock(&chan->lock);
 	}
 
-	tasklet_hi_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	return IRQ_HANDLED;
 }
 
@@ -2187,7 +2186,7 @@ static irqreturn_t xilinx_dma_irq_handler(int irq, void *data)
 		spin_unlock(&chan->lock);
 	}
 
-	tasklet_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	return IRQ_HANDLED;
 }
 
@@ -2919,7 +2918,7 @@ static void xilinx_dma_synchronize(struct dma_chan *dchan)
 {
 	struct xilinx_dma_chan *chan = to_xilinx_chan(dchan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 }
 
 /**
@@ -3010,7 +3009,7 @@ static void xilinx_dma_chan_remove(struct xilinx_dma_chan *chan)
 	if (chan->irq > 0)
 		free_irq(chan->irq, chan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 
 	list_del(&chan->common.device_node);
 }
@@ -3340,8 +3339,11 @@ static int xilinx_dma_chan_probe(struct xilinx_dma_device *xdev,
 			str_enabled_disabled(chan->has_sg));
 	}
 
-	/* Initialize the tasklet */
-	tasklet_setup(&chan->tasklet, xilinx_dma_do_tasklet);
+	/* MCDMA completions are timing critical, keep them in HI_SOFTIRQ */
+	if (xdev->dma_config->dmatype == XDMA_TYPE_AXIMCDMA)
+		dmaengine_init_bh_hi(&chan->common, xilinx_dma_do_tasklet);
+	else
+		dmaengine_init_bh(&chan->common, xilinx_dma_do_tasklet);
 
 	/*
 	 * Initialize the DMA channel and add it to the DMA engine channels
-- 
2.43.0

