Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743329;
	b=xSlBjJ9/MReGuejYbzfWZvHNf35SyypTm/Me8ADkT2baj5dbZxed5CEW3Dytrqwox1o6
	 dOWNY+ry2mtlBQ9t0K2Qgq0yZ19/KmG7EXM6q/+rJpVGWBUCkeTJdvZK7tbkiKCYPlWmg
	 1O24ERdgi9uyUhCgENHCqATnrwxl9ozBxRJKAQVNqgjL8mOxq3NP6HQffHS1Z+RfEQqFr
	 OaZuTYWbvjXn8cYyMyTqMhD3ZM2OiQHd6j3sooKTfK5PyIaoq4W4swEtG/4UMbdRy42Or
	 o1k1ZZjxCesnNHDkFSzzMVwHhxhq7etAAd74+PZ/jEHzjh3qLO2+Eo8U/FVaoMk63Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
	b=IR1oaxqviZS+Ahc17iM+dEXaG85MqU70/+12+EkPttzAoeVVM8dGTSIbu69CR1yd/f5J
	 3G92fMMvCAp1fmjAQeKpSujsiGgIVsT9Da7OziawfsdEsbzJ9A22CEcyJBYDlBwe/gitb
	 clhs23s7hblnXyr9K6gSX1ztPcisyQD0sJAqbf1VWtcJEcn+/DNAA43O8DtRR7LjbgnES
	 x+0YsVrH3eqNGWV+okHC3jTOPcxb2bULf6k189hIx6dxXMvOmdZ8vBbzEprPWQNKyi7Wk
	 GaYK16n9tVoK1Cbet5eeL4PHV/paDqw4+60PV1132KksU8X1II6KimcMOim1jCyaKOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrZ20Ejt;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A008606A690
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A008606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrZ20Ejt
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f052ae3c86so29179535ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743329; x=1797348129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=WrZ20EjtC2AphSQPZxpT+yhRJb1YAXlXaKqr5Lb/JKdXgxIbLdrWvlpoBgkAgIXarf
         PEU9yiLdUwCvn9y4uUo0sUvc1ExdNWY2upkTNPtK3R6bMjzqb8VjZ9u7F76Jmhu7TzVr
         V0BICDAPn4FClEUBc+wcTmE8hEuWqLmz8RL8y/fbBIfv76Gm7YvDu4sHipNdOukWi0iz
         NAsoxDaAnDI9DpG474QiGGhRl2poJ6cs+bdO8n44Vy5UofXLJ5wuLL5FtGh1W3AT3GNZ
         C9AvoirEU4eZQd8xiGkSoaYfZAAaDai2vCHFiDgKkwsn7H5nNpfBKvmTMTn0+fUAqyjn
         Bpgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743329; x=1797348129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=y6toKv5RnEfsUVq4wkjowurIsgSHPpZ8xdMfhkyqNSGl8TnOE4U9mtNeM8vb0pcFs1
         UTrwoXHSZftAZNCNHciGKHnuxrznUjVDuUpfdnX59pqFxwiqEphn4kWyxbubSKFDe38e
         kPyc6Sl3NSX/NSNykoL30N3or9zxoAE+lCThclHknS5lm9WHW5yLJtX2qKSkULyFRhF9
         yyRcii0qh0Ni+ZPJ9AMhz6nwQmBWFugO4uGo6eZGZXDKtmnhRWi9ZaBLrCLY8UUYht9y
         h6gscJrJV3OZ4PEPtXeW7t22V30/MVhfxhTtl6GWSQ4SAGN6JbQaDfYLUEKRqA/iaKWE
         0niw==
X-Forwarded-Encrypted: i=1; AL+hErHx0U1yX5QOuXIy1HgPiQBLUN615g7IZof6xtonOzZOwg18Jc7bu9bPp1XvpqSPe+f2zbftePvLlE3vyo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3hYS4g/EHuc9xH7gVgxvfPZRcbqS9qSbR3jLh64bGxt2tyvxE
	L4BZ/15kBgb7NbeIvtrNrdquGIP4mPyNkiLjkQLTCwQugQPnkqAPZsP9
X-Gm-Gg: AZFdTZfpZqhMTdUyPVoQbOid0MfiMsEH6/6kMlIq6xsf4dCHW9NPXIQV/on/PQgRYaw
	vVY/uNjf1q+IZ9EpaDiOI4K6sQ+0v02MP1MG9TG4rOxfzRg64NGBlSW0crZwV9pSB5j0o6i+SGZ
	sDjFQqdZUgu58xkXTbE/FotcAIE4txQAE/svryNzjuJfC813OZkloK2p1GtW1C8ip/niJAaS+Z2
	zb1owCupyIROLg5xrN0hBTTw3Aj9VDYA4piGGRNMl/nA81ra5oW/RBC58ZJT2ban5MFXaRzmAJC
	uxM7TjuzbvKD+fLfr43hovkB838RNyFCAh0C7WB7Nncx8X22IO+0I9ZeyrlydPE4vfhqJQtBi2h
	RP5Xg4UorXVs1xu8xvBsJNo85KUQ02y6+bRFAkPd+esGSHS6o4n/8Q8SkIjLevFH8jqNfT5BIw1
	nHsnwrMH8hMXP+BBwOHjO/m2EeikJIYH++RcMnDZlUAUX58vLQLsMSHiy8mS+JhghIcp5Mh4JZR
	DKXymnULkrD0MdIP+eRxUXIC8NCj8jiyDD76CIAOBO/cgD4eRFpNR1lnrv372XIsiYC/Uu0yXuo
	sxCBe5jwJ17/96NCG1IiG7fyOINMMH4=
X-Received: by 2002:a17:90b:2804:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b5e063ecadmr13882889a91.56.1796743328905;
        Tue, 08 Dec 2026 07:22:08 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:08 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 14/30] dmaengine: mxs-dma: use dmaengine BH scheduling
Date: Tue,  8 Dec 2026 07:19:31 -0800
Message-ID: <c80122efcf0da16b2941db350ee52a94874728fe.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/mxs-dma.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/mxs-dma.c b/drivers/dma/mxs-dma.c
index 7acb3d29dad30..149ac402f7b4b 100644
--- a/drivers/dma/mxs-dma.c
+++ b/drivers/dma/mxs-dma.c
@@ -109,7 +109,6 @@ struct mxs_dma_chan {
 	struct mxs_dma_engine		*mxs_dma;
 	struct dma_chan			chan;
 	struct dma_async_tx_descriptor	desc;
-	struct tasklet_struct		tasklet;
 	unsigned int			chan_irq;
 	struct mxs_dma_ccw		*ccw;
 	dma_addr_t			ccw_phys;
@@ -300,9 +299,9 @@ static dma_cookie_t mxs_dma_tx_submit(struct dma_async_tx_descriptor *tx)
 	return dma_cookie_assign(tx);
 }
 
-static void mxs_dma_tasklet(struct tasklet_struct *t)
+static void mxs_dma_tasklet(struct dma_chan *chan)
 {
-	struct mxs_dma_chan *mxs_chan = from_tasklet(mxs_chan, t, tasklet);
+	struct mxs_dma_chan *mxs_chan = to_mxs_dma_chan(chan);
 
 	dmaengine_desc_get_callback_invoke(&mxs_chan->desc, NULL);
 }
@@ -386,8 +385,8 @@ static irqreturn_t mxs_dma_int_handler(int irq, void *dev_id)
 		dma_cookie_complete(&mxs_chan->desc);
 	}
 
-	/* schedule tasklet on this channel */
-	tasklet_schedule(&mxs_chan->tasklet);
+	/* schedule BH on this channel */
+	dmaengine_schedule_bh(&mxs_chan->chan);
 
 	return IRQ_HANDLED;
 }
@@ -781,7 +780,7 @@ static int mxs_dma_probe(struct platform_device *pdev)
 		mxs_chan->chan.device = &mxs_dma->dma_device;
 		dma_cookie_init(&mxs_chan->chan);
 
-		tasklet_setup(&mxs_chan->tasklet, mxs_dma_tasklet);
+		dmaengine_init_bh(&mxs_chan->chan, mxs_dma_tasklet);
 
 
 		/* Add the channel to mxs_chan list */
-- 
2.43.0

