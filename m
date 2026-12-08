Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743301;
	b=vGZyXq4adjWlUiHIoLTA8e8+slHoJHTnB+RX4VQ1e2OscsA4sky1/un9wmQ0tWx07RVC
	 BKy5ageIIfhXQwvLrrQtFeqhkMdfuOUfKonSKALQUId6ZkiaImWY2nUmyMoqdN2aVHnJC
	 95Ef2C6k7MwSkNPNtvhgomEg8Q4o5qFDgH6htAVvTfCwD/83Ba8bUrFXVRnOXOdXOUovm
	 ahgYE1Dfbnri13Ha/l96S+LHUc/LCTLxhI1pTCVaHSlCDjyHfKq2ZWJMBcUxnLl8f+4Bt
	 3hR4qsjy9FhgfWY4OsUmyHOEe6XMu2lURAKqSzsPcvlp8xCHggYAO/phyANid6Qp7AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6tsJuE+iMmSgFwZNjj10TDPXWO7Iq9JW/E6jRdbaSbk=;
	b=3QqbcMSjC9GjTpioqMlA2T5Q6DGmimQrB9rqtEuMAJzq1DZRQtas4d2DcGqKQEW0xQ4s
	 ddbwKIDPNj4FAw7WlTxInR2T2hsyqXxhkdHhAA6HUXhtrxZm2CHs7bY7sWCPA0XbCJSET
	 558Y0mUa4Lm5pi7KvNuFjrzZyeQAcRYBJXuk372yxEduLTOOJ8WjKy+X2IxGRLzhw7LPK
	 /yilUzcmOzZptZ3Yhxnqx5woYK0XRGIKEmTD8mxaEIz7R6Ut95W1JdjZ6CA+gKe8ZM7f2
	 1qFzvMQDyZrRvbZtB6MNZfUItJihpmy/ZUFp3Z/9azNplPUk7viZaFhoXKEdC5KxDIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QwFOHteu;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184D1606A68E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 184D1606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QwFOHteu
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc751eddf25so2629287a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743300; x=1797348100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6tsJuE+iMmSgFwZNjj10TDPXWO7Iq9JW/E6jRdbaSbk=;
        b=QwFOHteuxwv2oyC290UAYVL6QCDBlXnpni5nEkFG0WNqSpQ6NBZ7Fdijt9xmgZ2SZA
         GjHatWACUvS3fDr7n1txh/Zaf4F4OxWaF8Qo+URMYp9tBvyi4/Q1KVZoCEwTfqVcWWAM
         o5yryaoIB8v3ifoVQaZ3sD71jJEm3yXLVGgeVeHIOzzO9CuEdmOAqCA1c3SKYyoq0eGy
         ayVEhOvYGhhDHYQ0HvHCVgsDsN/d8WdcX8a9eLwTWQcoeCq60L5FCJRH0KelNhE+ixRi
         WhUjBZ73DamgfcKyMsbmHNbRLv7C/wNhKgKUrYa0Hfq/A+OPaUrjbPdnSv20fYeQdGpI
         YZqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743300; x=1797348100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6tsJuE+iMmSgFwZNjj10TDPXWO7Iq9JW/E6jRdbaSbk=;
        b=asjY6coYyJkK0xAuI4kCGAABVTOfnKXVDt7lv/QDPcReJKBfFvmizxv4PDd/Ir/CfF
         Ukj24VsqliC1s2C3dBQ/CZgBV+oJksbuLlIZhPJh+5Dbc8yMV9/ayIY9e9KPzxx4ZUHC
         XUOL+jGLAminc/4xtdLJEvC1h6btkSkn6EfZBlbpBAufigsFACqEAaOrFLPI5lNsxOgK
         yCUCVYEAuOMQIE61RZZKqszJlPmU+K2Cad4B+Oo5mVDDu3e213+6t5gJ4YkdASYM8XbK
         4nkshEgysNcsrmiPTbn3RQGRYZwxNFELnfQ6X7yWVsrF+DJ2DwNauIdUsZsh/xRQRSJu
         DulQ==
X-Forwarded-Encrypted: i=1; AL+hErEoy3HixEI7SwC9C0OrxlBZu5R7rDCasDxw2C9girpYkh/ruYlhrguDbYO5JIoHxn6Z12lU+uL00FwoA68=@vger.kernel.org
X-Gm-Message-State: AB4q+uEptc2rXxwFuW3UMcJHls8mBnZWT7IxDs/jfemive8+Wx8yWtl9
	uMDbEjuOS+9tm4dzGWMvaNaNPOFE69h6bOqzi8gzDcTM3+qeAjx4TBx+AI5mqQ==
X-Gm-Gg: AZFdTZccmPwD/Ae3jbFu6PmB7VtrnO5f1v7HIQJUMfO/RliUVCveNnu8NV5Dt1HCfyS
	uKiakgE53cCATELaN1mIF8gP9T6x3DxOcBDwMIbd+Po+Ml2kqIDY2u2wwdBnF0f2xN0KUYLSglp
	74FgxK6HwWixsX5s7z1ZYaGl/EYCVSsXP+a4PdSVDwofOny+nbAzMFYee59wwfSdjvcxVDP80mi
	tiRrlWMK5WEXrHr9pWBEDmga7/OwhcbO/goFflu3iTQjoVKajscfdIBsV6CXAeJGSjZ2xTaxhFC
	b4RSZTEOZKVw6hKvDBB6lLdct4L2whVzf9ZZuYattvOiaD5ynfbggQRkrPRhsxNTptAoJ9a9UOk
	LY3RisVhkitOGDO1hYsKbM7crUf+NpjUdfz5WpdifufG22PTWCd5c3lmSSWuPRCu6kgL8VL932U
	5h104dfErZcGYriGp0zG6jw/72eaaxDETEknrWkb3BB+Pkvj0v3h1UtFW44BGCLJKLUXocFc7Hr
	aN0xcxxGFP4SKmFRIrcXepVcyQRbbUd9ssxoBO5ZvxteMOABOZAonRpnr1tELdDI3kq0suJsizv
	x68wp/aJ/k+GsUE2m5zZuFIx34NV+rXH
X-Received: by 2002:a17:90b:288c:b0:3b7:e592:9817 with SMTP id 98e67ed59e1d1-3b7e5929832mr8109260a91.34.1796743300250;
        Tue, 08 Dec 2026 07:21:40 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:39 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 06/30] dmaengine: ep93xx: hook callbacks via dmaengine BH
Date: Tue,  8 Dec 2026 07:19:23 -0800
Message-ID: <7114c56bee73b2068affd9443bcd7ea04f3cf74b.1796741956.git.allen.lkml@gmail.com>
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

