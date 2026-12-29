Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556805;
	b=pr3P6tIRn5Fvj8u//GuMMVzAeRalMG4iUZVbA1PamzhAIcnf/6jE2vq+khpKhTPJu20a
	 W4UJDSHfQLbgRCEZawd9iRgXnnJ2ujM8gV1Od7kINX378zlApeCpDEV8wEQsXP9/iCN72
	 pEOchwvTc5wiinBgnMjhbY93/za3OWyrjWnxK81OzkI0ApiSLJl+I6R1DiWUnJCFB+1Xi
	 XOLcj25sWaLz9e17M0NGSDEF0kXW9av1M1otWHgxWymO7D03WtrNUyguFB+rT7vwrWAQD
	 oIrPcScKl1hpra0/GDr1edMLh86VPRAYjuvUJuG6l9cbRyDotYYcf0HiNbdpFGw3AvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gMONfY3Tu/Xk1MWtUPLZtu6sqwAd6rFhMvNEIn1eHcA=;
	b=J7DflC+YMDomZTttKU6XsjacoDAqV7qXXvzczEYe2ubwpJSMZeMsm7rMxyaCOlFtZpyz
	 qGgZQ0737AU1xutHqjb6qUqG+6MqqLLaiS4jhvZeK/sjZcOpC3NITyLUAwi591mLY7tHP
	 FoqfkXHv49BRHrUEOVVJwqQFALc7ZXBtc+eMrhdKVHxzqGStzMG3NJNgVl6J6kZ/1hLoI
	 6ZWh/R42bTVJ0oEa/h5GmDR9VIvfnaAOhjqjiesMLNDPoUpusUGkV0abQVQEhsPMWK4Gz
	 eRY+Ghsbdl4L9p3+VpCXNi2R9/TbmjSteTiVb0iVvcd0BmFh46uzWwipIIQ40H3b/sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0ndT4Re;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53CF606A68F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A53CF606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0ndT4Re
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso2270218a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556804; x=1799161604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gMONfY3Tu/Xk1MWtUPLZtu6sqwAd6rFhMvNEIn1eHcA=;
        b=b0ndT4Re6RryDWWQg05Zx21mMFIuCj+LeL0b4SsLTGSHknnelq/G7qqfSze9IuHQGS
         Tiz7eV16XfcYHQE7ES9sT5Zkz5jYLllqUFh2r4a8v1dEEufHxxEPgX4bAUi24xRh6EmD
         iXvtsmi6G1ZaVtFDluvh42K8CgmG/y0Gb738mZ4iXHXJgmNavIDnHpS/BlVqZAJw2cdf
         x+8entWuT4oBal3Pw2rrAKVOfPOvKwVLe6sq7Ejaxy0yOrYn9q2dIriUT1Veh1dy3Idu
         jw0ZjmnIjxy4uCStwC0z4p2+P9zMxyUFZtJv7IL2lVaSFC70/zoIAfKUpTNSkiEfRIoC
         RDEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556804; x=1799161604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gMONfY3Tu/Xk1MWtUPLZtu6sqwAd6rFhMvNEIn1eHcA=;
        b=QDblT0+BtgZNvzW0L8dL9tpjINDtMv6YIaFCwi14/VzJDVF35HMK6iv/mZtymIvuIE
         UWAcJ9w0l4lLyi1cGidHW+hdqQ2NTRV/7lIaNuDIa6E9CxVF9m1kvFOZq4i+ckjOTyya
         wJeVBesB5DauSksWkHS7lUumtef+O5XveNthcG4eljb2LBPQge49k2i9mtmONlfuPkGY
         LIpMmHkn2+vR7+HsCmqhqecWlhskJ9Yy1A86bD9vtnD5KqDvcurLPSe9LRM53M9EL4+K
         X6a+j4eDz6cEvU80oEZPNzwpmxe7/c71a9FVFpZ3cCbWLpRYc16IcKRZG1HcZBbt1kyz
         zKRA==
X-Forwarded-Encrypted: i=1; AL+hErHNtHyTgJnITUCFh36wOBYf4Kn6V3Ha9FRXKwEH0qkdkFD6kd0fUlS/jkhP7FljWi9M3N1ZtEyNi9NNBqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLYNPCWjTkupIChBmIHHq6wtog+wxAZ99t6T1JbqvHOPbLMSKv
	AUtL3KkbsT1SBwsrjEzYNqOLU1WJ+nXdQWcmYCQx4OglRRIxEp0kr+45
X-Gm-Gg: AZFdTZeTY0bjJWp+BI1oKrCjxfSe+PxNZLZh4P+1bigB+y7XEfZT5vhwFpTOfxkkknc
	6Tpw+Ucb/FYwehck5xWqoIzpGkWxwDoCWfUqwzibkTYLHwj+8B8rhA+gRBU09HsUZDW2xqSGKKU
	CEhjT04FPXmNk2+U2qsfH2JkwS41YFXzGq1CdvAb9DU+1pKJaGA8AQQNFuEmRxfCK6TA50WLprM
	Q4lG4f59e4S4FGhZGhMftI1nwL8THj61dJy7ECgAIwtRYE/YDTJZS8l2Sev+91roZpe+3Gjse6b
	L4TMKYbSj2OdZiul0DHluvFeyooYC9PMFhpnYlaO7waTEY+lwdhRJr6NeMzMP4vgqXpmN+9ux78
	fNKlzzJ9YVsXYW4hxRQ3gKArX3ntifnJea8b+8QGpLwrDcUBcY+JUUo3QJBVqi7+5Oi+6DDuje1
	/hneMGgHJYECKMbhdLg1qQPaMsg8kNASbegjY08MIjZIDYOi/K0if1SoIueevDO46bGWg2gCY2I
	3bCPqTJmpjHE8XB8dWaSAzcbkGRKM3hb1Tk8KUP1MSZyi1fCMH0QpitXF3reBAw1VdUUUn2XqKj
	gJnsBmyKpNWZmvyk8lVNScZcUqqyQhc/C/B/Dzau34r+wKq9cu8=
X-Received: by 2002:a17:90b:4d83:b0:3bb:9f90:6096 with SMTP id 98e67ed59e1d1-3bbbaea0c98mr17211187a91.4.1798556803993;
        Tue, 29 Dec 2026 07:06:43 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:43 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Logan Gunthorpe <logang@deltatee.com>,
	Kelvin Cao <kelvin.cao@microchip.com>,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 29/29] dmaengine: switchtec: use channel BH helpers
Date: Tue, 29 Dec 2026 07:04:01 -0800
Message-ID: <83246b0b83abb57d8c788b1040b1a55c6b322273.1798555165.git.allen.lkml@gmail.com>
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

Replace the per-channel descriptor completion tasklet with the shared
dmaengine BH helpers. Client callbacks remain in softirq context while
using the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Logan Gunthorpe <logang@deltatee.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/switchtec_dma.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
index 1af938bb40b3c..06efe3090456e 100644
--- a/drivers/dma/switchtec_dma.c
+++ b/drivers/dma/switchtec_dma.c
@@ -133,8 +133,6 @@ struct switchtec_dma_chan {
 	/* Serialize hardware control register access */
 	spinlock_t hw_ctrl_lock;
 
-	struct tasklet_struct desc_task;
-
 	/* Serialize descriptor preparation */
 	spinlock_t submit_lock;
 	bool ring_active;
@@ -584,6 +582,7 @@ static void switchtec_dma_synchronize(struct dma_chan *chan)
 
 	int rc;
 
+	dmaengine_kill_bh(chan);
 	switchtec_dma_abort_desc(swdma_chan, 1);
 
 	rc = enable_channel(swdma_chan);
@@ -820,9 +819,10 @@ static int switchtec_dma_resume(struct dma_chan *chan)
 	return ret;
 }
 
-static void switchtec_dma_desc_task(unsigned long data)
+static void switchtec_dma_desc_task(struct dma_chan *chan)
 {
-	struct switchtec_dma_chan *swdma_chan = (void *)data;
+	struct switchtec_dma_chan *swdma_chan =
+		container_of(chan, struct switchtec_dma_chan, dma_chan);
 
 	switchtec_dma_cleanup_completed(swdma_chan);
 }
@@ -832,7 +832,7 @@ static irqreturn_t switchtec_dma_isr(int irq, void *chan)
 	struct switchtec_dma_chan *swdma_chan = chan;
 
 	if (swdma_chan->comp_ring_active)
-		tasklet_schedule(&swdma_chan->desc_task);
+		dmaengine_schedule_bh(&swdma_chan->dma_chan);
 
 	return IRQ_HANDLED;
 }
@@ -1060,6 +1060,7 @@ static void switchtec_dma_free_chan_resources(struct dma_chan *chan)
 	spin_unlock_bh(&swdma_chan->complete_lock);
 
 	switchtec_dma_chan_stop(swdma_chan);
+	dmaengine_kill_bh(chan);
 	switchtec_dma_abort_desc(swdma_chan, 0);
 	switchtec_dma_free_desc(swdma_chan);
 
@@ -1086,8 +1087,6 @@ static int switchtec_dma_chan_init(struct switchtec_dma_dev *swdma_dev,
 	spin_lock_init(&swdma_chan->hw_ctrl_lock);
 	spin_lock_init(&swdma_chan->submit_lock);
 	spin_lock_init(&swdma_chan->complete_lock);
-	tasklet_init(&swdma_chan->desc_task, switchtec_dma_desc_task,
-		     (unsigned long)swdma_chan);
 
 	swdma_chan->mmio_chan_fw =
 		swdma_dev->bar + SWITCHTEC_DMAC_CHAN_CFG_STS_OFFSET +
@@ -1135,6 +1134,7 @@ static int switchtec_dma_chan_init(struct switchtec_dma_dev *swdma_dev,
 	chan = &swdma_chan->dma_chan;
 	chan->device = dma;
 	dma_cookie_init(chan);
+	dmaengine_init_bh(chan, switchtec_dma_desc_task);
 
 	list_add_tail(&chan->device_node, &dma->channels);
 
@@ -1157,7 +1157,7 @@ static int switchtec_dma_chan_free(struct pci_dev *pdev,
 	spin_unlock_bh(&swdma_chan->complete_lock);
 
 	pci_free_irq(pdev, swdma_chan->irq, swdma_chan);
-	tasklet_kill(&swdma_chan->desc_task);
+	dmaengine_kill_bh(&swdma_chan->dma_chan);
 
 	switchtec_dma_chan_stop(swdma_chan);
 
-- 
2.43.0

