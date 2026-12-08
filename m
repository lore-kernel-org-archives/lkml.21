Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743379;
	b=boqy+rRqgyMey7nCg4dhQJKowkLLLoBsbTAjjhF7yABVOakHI15brlA6od5KSZ202cVs
	 EijpYZK5yDR/dKXfxfYmmeoAzAqIouGf45RMf1zufJVNbpzuh7vBmHPk5ZLwK9CMS/dEW
	 VAGSZ+z0qCd+RgxUqNygm+Yvk/grCSV9n9zHCCaeDQZiXSK+KYfvUTi45zaURphVHMx8P
	 SauMga6IlP90ByAdyClzikUjXM2G8H4vHUFHReGuPA4e7jCSH66N1L6eLS+/BCB47HQfM
	 1Q7iQmgKyodx9LIWrLcIobUQL+o0cBpgMhYsi/dHBnbxRytCtiaPxEyNIUfSoh5OzXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wm9tlIqy4kz02JQJo6W4avcVu/j1NPClUoxvzhwp8SU=;
	b=yXYiXUFn10oDtppoe/c8+UddA8hmjEirEZmTqsSqUTxQhrvu4QnV8mbmv+UgWKkmEdZ9
	 D4ps/oyzyzAxPoQKk2aiQ+I5P+SyF59NLQ+6+wpWk+BrKmv3AxLt5eyzc2N456KGLJ79p
	 AilGDGK1Ygp4UOk6jxm6avLJHUPD1w17hQx7sHVlebwO6VFIMPHUKxwrtBzu0qvrGgnMr
	 nTSg8Z4tBljuHhZ/m/d776ag+cyNU8ruRzmyPt8vgEWj6yiULFo/na7wkvpfqk6GROSWF
	 tvqRq++zud5Wbgk+xRd29Sb+UOJudHsrmEdkZNb2x8otB7xRCkxu6iuiQkrnA+zf+1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2MRSej8;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F194760A260C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F194760A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2MRSej8
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e2e3488d2cso823777b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743378; x=1797348178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wm9tlIqy4kz02JQJo6W4avcVu/j1NPClUoxvzhwp8SU=;
        b=P2MRSej8mFfxnao/h470/be6BE9gdLGyxNz85nX5Lsj41m38xYrwtGB5oh6Ky8E069
         +Xfh1FGuK5kECQi32zM9wlEW0mrtpUvRlmJIeCV6+NyJYONss3hY5bLGVQ8ZIu5KKazk
         m75c3B+bxogOGT7o5NK4GExfOohUO25mh6S8XI03pNhITUd6XahcYYa9TsNMnPyeXKap
         koidJOKHESaZRQQTz0qBl+BGuWEZylVVilRjDl3+1evIprkRhszAIKveIMS/VsmiAE1x
         uZaDnGu2Xdb3Eb5ZsSe55OzV3ciptNYYiRubw1GtDk3g0LMuy1dctL5p/6mLq3Rg11l/
         0yZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743378; x=1797348178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wm9tlIqy4kz02JQJo6W4avcVu/j1NPClUoxvzhwp8SU=;
        b=GNXxIS0VTUlYp/a0kLlyRKpATiq/PpUY3pG0q+azrPZijdUsv6JnvoZk3F+RHrr87g
         JOWxslqKrv4v/CYAMZV64IlnL7KIeR26T6QTWMer37Di+YXxsEOj2AzfunttLkDJlaRv
         ZMI/vcYGFz/r0CD3YOeLfMGZ1/YXC/2TOdN3dUniRfXezsNV3Kb+N1rJonhh1okt1Dbo
         CqtV6/pdxZ++h1Nv1GGtvw6613Vw0n2NUAPV2bR0pTXNB2H0zgTt/Y19zLup+l+esNG3
         L44BKa1EI+sAN8dXUUqLpww28gWT2513eaK6NFRpAfBbKOOpwO/hu24A2lWRJzEbKlUK
         oxIg==
X-Forwarded-Encrypted: i=1; AL+hErFnUEz4YBcIR+eBTiXU6BLRyuJ5/nUFk6nuSelLeeYO7b16sc7OI757HFLN+deACvS5BlVKgakLZDUTMU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8iEn3TgUIpAH2BsR3P4RjEdC34/Py5eV0Avc2ICKkVafX2Rht
	p0uQDtbYi8dM4VMjEfSEiPeKM73NjGn/C6apPyVetlCCD3anSiWCS2Xp
X-Gm-Gg: AZFdTZeya5gN5jzTxu/ILIhO2eY2DvlfAgSqLYhjIcR000Qp5ryE0I8zsmESKk8GfzW
	BjUb34pHuZ3Ophp/RBmMt/Qfos9qZUHi9WqJeKWqP24aUB4cLh6YXNlvl2HRQSqyjlD5Q6XBXir
	zD51J6Z0jqG/6W/0OP3nZR5dLgvRx9v5Qu5ZpQ4A+tMM6a1aNsrJS4ZX+WOmZ/bkTsfj/A+ioXP
	SL4tzDN+cdNfTxN3YknQrqjNQKesLlphKKzpCd3vArpLkg9wxUB8mxkV71jcSv6QqtlKeq66Zte
	eOeQFu7rDiPRAIk8pCc5KSz8bpLIx5u2XSR58UjvsUHyLJ84xyStuGlQ3k+acUZNLUuqcbdSh35
	n2qP9uzkkbIdpAWgQ91GtCmKKV2/Bxl3ORWgzm9e3Ns4eVTVcfw8HrOPxJYLoD632Q5aaYkPDHx
	f4o3grDKxJ8BgvMozuSI0dUiqHTAuGHrDHHZoF/9Di8jXaMJ8eColDfg2yhvLOLVn0Zv8GevGBC
	TUTKzMF/lKgP4SKq98K65J0sYiQ631hwErVMumPCL5TCKGpn7UIJh4dFzdWX3YrhEzfXvfJKZQo
	rn2Z5jiMLgG1U5lDnu3rD7z2Iuqyn6k=
X-Received: by 2002:a17:90b:4c4f:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b5e064ebbcmr13493818a91.42.1796743378201;
        Tue, 08 Dec 2026 07:22:58 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:57 -0800 (PST)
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
Subject: [PATCH v5 30/30] dmaengine: switchtec: use channel BH helpers
Date: Tue,  8 Dec 2026 07:19:47 -0800
Message-ID: <991d5e275b8924c008bd0624a768130cb322c477.1796741956.git.allen.lkml@gmail.com>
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
index a386c3a284e6e..21b281ea7cd75 100644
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

