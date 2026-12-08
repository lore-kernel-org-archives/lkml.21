Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743349;
	b=pkGMS3ioqbAQ9rZiAY7df9WmheMLb+IrNmOg3dcyn+4v7WTEWNgKiPVcXaqv0rnlwIfg
	 pIK8xtILKiZmuUZSJx8MZQY9d9iRCM/01dhugwNl+lLaTzygzY1ayJgQKZEkwv40/iLkV
	 URgsV1a5YepJKYcWHw7rhxE8aB8NlFdN+qJjebnXxp7M6vxRuuC84m4D5b6MxuuYo+SQ1
	 Fh3ekHoKW1V+mw2efz8lS6lajW5AO2lhKtin/dVRtX82PvMaGAhRHAbn2MljQNRSRj9Cw
	 zruTMj46M2fhAnz88ciusrflDAiA4PI0v316gVntvxaZmxHqZ+bJoGY7TP9L+sjiBKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D25KknHVjCTMw290WE0z2DOIPnFIN9fbA84aXDhBQNE=;
	b=XX1K0bK/393JZbh/fdzacBN3R+juRRrJ33W8edk6KDdzXVADuHrfoaKDUjmHN3bzP9tM
	 odhkjfN+trzcvmlgUiOo3z4OslKtob9nzDhm3rzhmpaBaPrlfNJJJW5XPqRxxc+9pNja/
	 uOMnfooxBkn7Xw+fNM47RZkLKpiCBrONTPpB6ndAHuJm/HGzRaC5U3XNa0ANZauzU0TvO
	 5leOuc6PN9kxda2dJR95zRVmjUGQtztK78a+uQAJibxKAbdabniKQ2mJDXKwc6dJVrQf9
	 zkqVx/SXVPKUM83S6SMqsMERhSdpyyzIUMV7tMmEYxuJaO09IYRKaL2OpbqJZTu4rpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vaeqd0h3;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E57606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vaeqd0h3
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2988977b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743348; x=1797348148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D25KknHVjCTMw290WE0z2DOIPnFIN9fbA84aXDhBQNE=;
        b=vaeqd0h3uPkkai1QtQzyJMWapt5OFC4JDrItn5k4hCFYO2BPWGNJPN+FrjfvwmVq1h
         yY62XZXNZY38GHvGbcozWXhdBAaORb7H00XsPlMph52xRZzNGT0LDRlmhH0flnyYBuR1
         2kBcDJj4/yiP96bZyi49WqB1TPPuDrPeXFG8fUapw7NVHoDXkhOGcE2CRpsvrcQj0Pvl
         D+f+QVdhml6Xys05MifG41rKvPMFetQaediflgmddkE6P5J2xyUFPf+3Y3tY1nRZ5lIJ
         VxVAzkZ+Z4Rsg1tkpFU4dFxeMaMcCO3ar41aK0PzKPz5cFJIaV6UGoyCY+GwPRNE+0S4
         urIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743348; x=1797348148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D25KknHVjCTMw290WE0z2DOIPnFIN9fbA84aXDhBQNE=;
        b=SWhvKUiIfgr32vbqitpkrPbbvnrLWfRV+nL5MHYT7HuHQOax0Hc8V65pJQt4cxb6vy
         TcF5bQ+1m5h+YFHTe6Py1yn2WOt1H2HNWaLHixgx88YgYB4HKOOr989WwwzkwVBjcC2v
         BmXlQezJoK1f/noX/AcK0eBtVqtrOH5iZL3OKW3CGLynND9DJQ0Bob84Qjr66Xs6u049
         WFbn28oua8H36BW/WLsPVmZTFZ+3thSBEroOv17DKUMu5FjpNwlytsv+tiXa+0ZF4f0s
         xKKBPyzckS+c3UbW9iW6dEePClxilypuosFW4HmI/V8JkJZU0bG3NXMLxOnkfWQ6PNPp
         y1Nw==
X-Forwarded-Encrypted: i=1; AL+hErHurXenRKw3FgaqmfatggC7RePgkvRSacXCaIx3MqvRFlOQnRPZvJu+7G2TAqYD6W0/xLEad9wBl40M1jw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDr+8kvY4nFAxld+FXJyJPTkdoZO9W8eu1ycexRMOoWlU0mNp+
	VTlLElyG0yWDuvccyqlZfA6VEupDUv7SaauXIAq9B0yXLwFD0PtqToIk
X-Gm-Gg: AZFdTZfdLF8Yr1SpYfhpp1yiLBcugSQCa2VXYdYjA390w6EyQPAiqMWAS6a4B2eXHpZ
	P/B+l74xVQWYqbSMRNiOuwE7DWHy+J1bUw32Se7fqCtFxSz+gToyHrb982u5viAiaE7xt8FlbjB
	xPJZIr26iA9xd67cSOkM3kpgK62KheslXHMqAsW0Cz0fp1qheHF8FgF/S71X++exlmLJckd0hMR
	TpEa2JpGqnNS2SsEw9enh6NtMa+1WyFTGu9an+v7dRa4clTbtn5YDyP9N7oEgsMa5rQR2CTQIN3
	oeajVI3/1vx58N92YHK6FUoiTWg/QmBbWxYLyt6XFy4El8/QzHda1UOAM8zKKTW0TQSbIs0Orr1
	E+00dBLt4WSN96RNDey8/sZc15dPau/NLzsfzWtpr3Kr0RZnQZDqtatqUgbF3x0wFPAob6ihACF
	tlUF3/h2v5b/zlGGwXvEJJAb9Altl0e6DkIdrhZ3HbpGAowQ1+LRrVe8OaPpkqdM1coUjjEN9Zp
	8LzCFBpzxjw5l/J+ez1m3fD44teWT6mdZ4aVk2t4aofuN6ugmZTYcNb4vhz3mrbIQeSTnKyZuVX
	Ab+zCzRECDPHKiSLx8v1vHBc5C8RncY=
X-Received: by 2002:a17:90b:2241:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b5e067825dmr13836484a91.34.1796743348437;
        Tue, 08 Dec 2026 07:22:28 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:28 -0800 (PST)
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
Subject: [PATCH v5 20/30] dmaengine: xilinx-dma: use dmaengine BH instead of tasklets
Date: Tue,  8 Dec 2026 07:19:37 -0800
Message-ID: <f3063f537308e316cdeace9b85f2835cc9735c53.1796741956.git.allen.lkml@gmail.com>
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

The MCDMA interrupt handler scheduled the tasklet with
tasklet_hi_schedule() since commit c77d4c5081aa ("dmaengine: xilinx_dma:
Use tasklet_hi_schedule for timing critical usecase"). Use
dmaengine_schedule_bh_hi() there to keep that priority.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/xilinx/xilinx_dma.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/drivers/dma/xilinx/xilinx_dma.c b/drivers/dma/xilinx/xilinx_dma.c
index 0336941d40958..0834a167124bf 100644
--- a/drivers/dma/xilinx/xilinx_dma.c
+++ b/drivers/dma/xilinx/xilinx_dma.c
@@ -414,7 +414,6 @@ struct xilinx_dma_tx_descriptor {
  * @err: Channel has errors
  * @idle: Check for channel idle
  * @terminating: Check for channel being synchronized by user
- * @tasklet: Cleanup work after irq
  * @config: Device configuration info
  * @flush_on_fsync: Flush on Frame sync
  * @desc_pendingcount: Descriptor pending count
@@ -453,7 +452,6 @@ struct xilinx_dma_chan {
 	bool err;
 	bool idle;
 	bool terminating;
-	struct tasklet_struct tasklet;
 	struct xilinx_vdma_config config;
 	bool flush_on_fsync;
 	u32 desc_pendingcount;
@@ -1173,11 +1171,12 @@ static void xilinx_dma_chan_desc_cleanup(struct xilinx_dma_chan *chan)
 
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
@@ -1979,7 +1978,7 @@ static irqreturn_t xilinx_mcdma_irq_handler(int irq, void *data)
 		spin_unlock(&chan->lock);
 	}
 
-	tasklet_hi_schedule(&chan->tasklet);
+	dmaengine_schedule_bh_hi(&chan->common);
 	return IRQ_HANDLED;
 }
 
@@ -2038,7 +2037,7 @@ static irqreturn_t xilinx_dma_irq_handler(int irq, void *data)
 		spin_unlock(&chan->lock);
 	}
 
-	tasklet_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	return IRQ_HANDLED;
 }
 
@@ -2740,7 +2739,7 @@ static void xilinx_dma_synchronize(struct dma_chan *dchan)
 {
 	struct xilinx_dma_chan *chan = to_xilinx_chan(dchan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 }
 
 /**
@@ -2831,7 +2830,7 @@ static void xilinx_dma_chan_remove(struct xilinx_dma_chan *chan)
 	if (chan->irq > 0)
 		free_irq(chan->irq, chan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 
 	list_del(&chan->common.device_node);
 }
@@ -3161,8 +3160,7 @@ static int xilinx_dma_chan_probe(struct xilinx_dma_device *xdev,
 			str_enabled_disabled(chan->has_sg));
 	}
 
-	/* Initialize the tasklet */
-	tasklet_setup(&chan->tasklet, xilinx_dma_do_tasklet);
+	dmaengine_init_bh(&chan->common, xilinx_dma_do_tasklet);
 
 	/*
 	 * Initialize the DMA channel and add it to the DMA engine channels
-- 
2.43.0

