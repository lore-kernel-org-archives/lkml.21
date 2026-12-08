Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743359;
	b=d3YtpRPD1w71LZ5M5adhrapg9NKjBvO/UtPa09pie1uidyt4TdWALLkJMounIAV9mS3v
	 Tt+GQLSPp21sn7ouJ4i2HE7z3+74rBUpUWgTzfCWLXLyZ9EFL/Wo2S0errZJj+3y+apRd
	 7vnYQAb65QhtRSD8Oizoyg45UPK4V465OxjfZiwuTSCpQT7BoTnT3bkYWdX0N9a3IM1zZ
	 spykGJJoj6hyiShfX9jk281tmQDagWcyY6ZIkiaYTHicf+daGnOPKHveTVAUo/MJW03tx
	 naK6N7iOodnEvElhU6MZU6lGghofNuYxioHdqQCjdbA/PrjjwMHEDjHV3W9EA2t734w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V4Qe5uORSQd2f+IMpVIHNy+/O74fI97YVfBLwt/vb7I=;
	b=09LvcStvvXzpR1QQYP6Bw0DT2FdR/qgP0z/m3Q5pFOxNsVbOKpbywBLvxCn8jI096P40
	 AMNTNJ2iAjDlxb/8XsKfcslCx05hYVUbsH6C7Gd7p4sHe7FgjjGYn0b0teY/L9VqmyzBj
	 gm3UFNCxAhr/Eh0pQNyAyTPqwdX85naTjYKi/ne1llmMMk1J+4TpNAMk+1EkL7mtsX8Sm
	 40efO4AsurP/5f5fL3lfUXd3pK5/Lf3P7GgLjFYawA7lnniegBS3FFy9C9SK2oEkpxBef
	 jB13t6TlHf9Kfvnj3iCtupyAUANbenq7/4ytrsw4g1rtO/xWjjndP4pJSOsNldc6abg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWm0HOsy;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D0B606A697
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D0B606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWm0HOsy
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so2469501a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743358; x=1797348158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4Qe5uORSQd2f+IMpVIHNy+/O74fI97YVfBLwt/vb7I=;
        b=DWm0HOsytg2xKfyQR9ZPOUBJ1Qcv/zvhQ9P3xeSlF4IYE/Od0zIJTyxMInZveIquCN
         b4I38kwKHrPphSWDQ/T8PdLgUqWQw3qpVv81mQ+4pE7xxeAtORy7CtTAhDJdYyjmzN5P
         /t2AhA1ju9T958tz33mSi88ZI3v0Qg5Q3NBzOpjE734zKomV7RznbNwaEJt7uAQoC52r
         xbdboA7GQM82Ef9Zgik8rgFR1BZGLO8RlCOBqQX4uDURaHHZqJBPgmvBLkfV7ExJbgZi
         iXaRgUCwyxp6v553QoX+J4h+oG+ogbfWNZL88dNk68ZhWv/Eye7AXENXS9TveulZcike
         S/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743358; x=1797348158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V4Qe5uORSQd2f+IMpVIHNy+/O74fI97YVfBLwt/vb7I=;
        b=2rgJIwdGBda0UAbo9fC2yhMKUTm5hKOeQfiVQAYJFihVRRgFlL0vUMRp/vGmrMykeH
         SuW48nbMXJqbFO8oeuWbvXoctpocZDbzHsOdwp5umaLqgyjkLuC+sQ51pkUc0NQ1ZLBh
         r10rdYr6XDl1crHUJ1rT24Y0edabKM+0W+HU/8lXhAFq8iMNeaoK0c8uGDpMQaDAZagZ
         tW38jwnbFm8t9IDhxDYg95UqyfnxYwI2DU8fnTwJjU51OHDeuA7/G2DCyznwk9SIoQ1h
         3vWNflhvIqamda1K/51MfcylqzHDikVMl73l1TCOaUjplh9Ybk4Pq7VlPmbgOTaJUgkK
         /PJw==
X-Forwarded-Encrypted: i=1; AL+hErFA86CDX+NuZRhJfc3QuJasf50xoNQvO2c1AVlPJ+rgVHaAqYqszU9s/EK0h+TMNt8+UTDPywGRQEMjAk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5VlvIhjxvHDmpUsA3EUx2X9JPUvfPs3150/anjpF0mmycKBlD
	STKHVvpT6WcubQiJf3xTi4C/2EErpzmI7D3ccmC1yat7GL9MyiFHUQyu
X-Gm-Gg: AZFdTZfHPqI+SvXqXZIwAoCoYH2CJbQEgT9m9j5aIzpTcJr6iFw6VQ2rBsfXNNx6aZs
	XDUCIwQADLX8CYnfw0K7QBLjtGCr2xzhEY6ybb3FuT9ZG1tNPwTrruOKrxHAPUvXOhycbKvO9v5
	AhVJZVPr0vOcs4wj/BMzSPRO+P/l+VYIOXGQImeg2wCVuZUbqK59RjIaWIVECG6jy/dDwibwNX1
	euNoKx254AwjCET8yWuXhr1g/UbXeu6YSkqOw7qXxDMpEc9Ybnjr35/+nuhZn0r3LQM/cXUAe4z
	aRlgA1sPpTmmi+/S6Ciktwh0mC9tYQyRbBt/zEpRSc9CgeT/wjTZCIrndD1udcCogvOeB2oUjDZ
	YofbdLfs9/k60U/7kmTyo266XcE6HtUxmIN7v5HQqVMkZlQVH9HWCFcg9rhLpqmeFBMQ393DzEY
	6cn7vyfMew6LjsNXf7aGDcDZUeJYJjPcQr290j2w8ViCd1io5caN6hHyFcFyHPF0VdtWDwwuLUU
	mORmRYYs41K6X/1UbpmFeHfSMLau2/Nczcmqz9vlEhxd2VQxROHrh3cT25JMWgDSwdqK4oAAu0L
	JPzXT1zD+HEyCn2v28nB8ugXnmpQxjI=
X-Received: by 2002:a17:90b:5483:b0:3a7:f4d:b23d with SMTP id 98e67ed59e1d1-3b5e06a62d5mr13351600a91.52.1796743358231;
        Tue, 08 Dec 2026 07:22:38 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:37 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Laxman Dewangan <ldewangan@nvidia.com>,
	Jon Hunter <jonathanh@nvidia.com>,
	Frank Li <Frank.Li@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	linux-tegra@vger.kernel.org
Subject: [PATCH v5 23/30] dmaengine: tegra20-apb: use channel BH helpers
Date: Tue,  8 Dec 2026 07:19:40 -0800
Message-ID: <e0bd87865faaf07d6ef8ded60ab88aee8f48075c.1796741956.git.allen.lkml@gmail.com>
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

Switch the per-channel tasklet to dmaengine_*_bh so completion handling
runs through the shared per-channel deferral mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/tegra20-apb-dma.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/tegra20-apb-dma.c b/drivers/dma/tegra20-apb-dma.c
index 7ff8c0241f61f..2eca4a2567cb2 100644
--- a/drivers/dma/tegra20-apb-dma.c
+++ b/drivers/dma/tegra20-apb-dma.c
@@ -194,9 +194,8 @@ struct tegra_dma_channel {
 	struct list_head	free_dma_desc;
 	struct list_head	cb_desc;
 
-	/* ISR handler and tasklet for bottom half of isr handling */
+	/* ISR handler for bottom-half processing */
 	dma_isr_handler		isr_handler;
-	struct tasklet_struct	tasklet;
 
 	/* Channel-slave specific configuration */
 	unsigned int slave_id;
@@ -632,9 +631,10 @@ static void handle_cont_sngl_cycle_dma_done(struct tegra_dma_channel *tdc,
 	}
 }
 
-static void tegra_dma_tasklet(struct tasklet_struct *t)
+static void tegra_dma_tasklet(struct dma_chan *chan)
 {
-	struct tegra_dma_channel *tdc = from_tasklet(tdc, t, tasklet);
+	struct tegra_dma_channel *tdc = container_of(chan, struct tegra_dma_channel,
+						     dma_chan);
 	struct dmaengine_desc_callback cb;
 	struct tegra_dma_desc *dma_desc;
 	unsigned int cb_count;
@@ -670,7 +670,7 @@ static irqreturn_t tegra_dma_isr(int irq, void *dev_id)
 	if (status & TEGRA_APBDMA_STATUS_ISE_EOC) {
 		tdc_write(tdc, TEGRA_APBDMA_CHAN_STATUS, status);
 		tdc->isr_handler(tdc, false);
-		tasklet_schedule(&tdc->tasklet);
+		dmaengine_schedule_bh(&tdc->dma_chan);
 		wake_up_all(&tdc->wq);
 		spin_unlock(&tdc->lock);
 		return IRQ_HANDLED;
@@ -819,7 +819,7 @@ static void tegra_dma_synchronize(struct dma_chan *dc)
 	 */
 	wait_event(tdc->wq, tegra_dma_eoc_interrupt_deasserted(tdc));
 
-	tasklet_kill(&tdc->tasklet);
+	dmaengine_kill_bh(&tdc->dma_chan);
 
 	pm_runtime_put(tdc->tdma->dev);
 }
@@ -1317,7 +1317,7 @@ static void tegra_dma_free_chan_resources(struct dma_chan *dc)
 	dev_dbg(tdc2dev(tdc), "Freeing channel %d\n", tdc->id);
 
 	tegra_dma_terminate_all(dc);
-	tasklet_kill(&tdc->tasklet);
+	dmaengine_kill_bh(&tdc->dma_chan);
 
 	list_splice_init(&tdc->pending_sg_req, &sg_req_list);
 	list_splice_init(&tdc->free_sg_req, &sg_req_list);
@@ -1511,7 +1511,7 @@ static int tegra_dma_probe(struct platform_device *pdev)
 		tdc->id = i;
 		tdc->slave_id = TEGRA_APBDMA_SLAVE_ID_INVALID;
 
-		tasklet_setup(&tdc->tasklet, tegra_dma_tasklet);
+		dmaengine_init_bh(&tdc->dma_chan, tegra_dma_tasklet);
 		spin_lock_init(&tdc->lock);
 		init_waitqueue_head(&tdc->wq);
 
@@ -1617,7 +1617,7 @@ static int __maybe_unused tegra_dma_dev_suspend(struct device *dev)
 	for (i = 0; i < tdma->chip_data->nr_channels; i++) {
 		struct tegra_dma_channel *tdc = &tdma->channels[i];
 
-		tasklet_kill(&tdc->tasklet);
+		dmaengine_kill_bh(&tdc->dma_chan);
 
 		spin_lock_irqsave(&tdc->lock, flags);
 		busy = tdc->busy;
-- 
2.43.0

