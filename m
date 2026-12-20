Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730031;
	b=u5AGlxECKPil4bDswlISFE4VNwMbZz8CKDbQy5BRP6GCiHLqE7eWCNyZuS4gL4nQZw5i
	 eqg/Jqkp5VipXPfW1Zs1Kh7oS6K/tYI4V+YU4W6xYcEkio+Y+hlbz9TmOzrk+LlHYlcjb
	 5Xses8YMD8RuyWYO6hgosqqaoS0/vL1lgD3PPG6+7106eXoBjEf6h1lDtfkcKWUJWtPkI
	 p+voxnxW8bIJUul59DJA/3ad/f8nLCxYLrv4pSuc58JLNPUK0cv4qca9q+x0nIYBLiaZA
	 BQpQD+FK+jUGT05MDr3ix+HGhUpWcj6Hq+OSXIG50NJXQ7c9MMRWBKzHR4VSM3pAZSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=R7HdXh4zBHO+SEM+Rsnvh+NsR9NUTTOv8KuPdfOmp6E=;
	b=wXNhQR7v4aD/ArzsFxu1BV7J4j1n6MXRFjZSVhmm/qIRVknPcW5tl3pErbu3ZWfltUZF
	 NbEBm9Bl0HJzuZeUxhmI8FN0e3ovLDFpwAx9ScQ1o4qZJRNhWLqTzYyuikT/Z7qK7pQTN
	 N/Mn9PY+bUQl5HHERQEjY2DALPFuRlzrCXMcR/FwUvnXWo34/HYUhCaX401IrAa/B4oIg
	 5WEBYuCpaXV26NmLIsM7P2uY+da4/ZFB+svW8mnekDQIu+5KFzSfclw6W3zm4J3XTFoZ0
	 vYqw9OQ05+O422AyJeHs1XW3AkUmcD3bs2cX4eB+ks9ZdmqPwYTTQuKgoPKkbrm++XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amX5536W;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61ACD606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61ACD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amX5536W
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-6e560e00a86so1769023eaf.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730029; x=1798334829; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R7HdXh4zBHO+SEM+Rsnvh+NsR9NUTTOv8KuPdfOmp6E=;
        b=amX5536Ww0XCuN1m9Qin52qf7YUshuboAsIQNB8su0DpLertV17DV9g2BTQGlod2fV
         HWmO/XGor1c/9sSuuP4Q/t61jUBT8p+xhwSr26Cr+fPpMbgtZ1bGe7dSvY0kLseBzmDu
         NoBTWe+z08w/VXp/etE0KmmpnW4+8HqruMXelZXTZLCJdKFjZV9JrdCQ7aQToWpR5l/M
         s26z69uMq79vJVgWXCBwbplZUxUS5bLmYyILSvsOwdCqPA7XgZ9Kjhg9c/S8polGmJaM
         9eJiGOwt7uneeggKx/3lcxkIhIwmCH+ai68Ae88n5+tbzO6Rvf7nHujl7YhZsSxNk1zx
         uAYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730029; x=1798334829;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7HdXh4zBHO+SEM+Rsnvh+NsR9NUTTOv8KuPdfOmp6E=;
        b=lLhpol3fdRodOdv9SLAimWs9buDCifPRYAHj+UBte6PvmNQMNiSIflRYhJNL4egFA5
         jsO1VsL/w4pdO2lMjmH3esQ8euddyF+AhXqiIxZ09PSsujJY9bhULz9AG2PyxWsocywr
         3a4dLvhGO7G0+HW12p1jMSkaIylJ5Z5Q4ttAXLfAp12T2fMy7cO6xCh0Pv0Wo96OMt5c
         wdR1Sk/ZcInzjHGzHcTeHeF6suxFtXgELh81BLrYFTOHL8y3AwrOmevGw5uKJIlpqWac
         d9EIXoCfmooIuF0OIWQbL1T8SW5fR4viaeA9ZJwl+XQhELJiNb6+OnjJzEohb0FAkxFD
         2bxQ==
X-Forwarded-Encrypted: i=1; AL+hErHV/GzxVBW63zVtZDgE56JO0++GD4wW6fkB6VMLd+MWYFfC3ZEvEH3KkzOAVo44XoJWRcbZopEIwQGcfHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjUZXccHOirxqQOGi+g53l+4UaBSCQOiMZan4QYdvSjc840WH0
	tXIyZqtR59QmylucTMdgAi6+NWuAjkSa4uaIj4RxEr3MFviaZunn52st
X-Gm-Gg: AZFdTZfVStv8XTESoYmA42P+/eewGw38o/5cD4rI5E7eGYpOFBzpcCh1OLScj0PQmQq
	sOBs87x5i8UQFX0LzCpuWA6BNku1RtwNiICXzm6zarqm/jwj7FHTScdjFdNbGhtDeXP8WXNoIzA
	eRUtekpogTCPshhkHv7eJ/5bWXD2RelKQ6q/f7A+INIkvJLZwtYf9VndUL5Iml5xq/n0ySujgNn
	XjEhUzWwt4Yi4bmlPGUqGJNN9odTurVb87XJAxFU4KOfvy4PPMravplR82ZIZA3KlHMV5RCheji
	pppJVR0M/ndYKWF3ZlQ+ncckbYht5dla30dBbXwo4CL91tdkTYPC7RmJxP8GPeEJCrIWn4jSvou
	FTWmfSJY4kJOvNcdqxS9pLj0ayBux/D+0HHQsPVZc6MvPXjujaHTQOXJWAcpMlWTKmdqfdCk5Pa
	LUjyPezpsw058DuqN7/IBLGU4mFy7AdCfHF3dvF1yStZOHaP1Ke8DdGNi0y2rkxeTa1GQzxOYHm
	ks3DqcJL8AfXJcCbfzLcFCSMso9+9JxSLQup8E6yHUqqovIgCV8nfv57ul1g4kndbxPvZWtVWH/
	F+9fFx5lPKX+YTs1UsZdfGSmwAb91zHye2yAkERoBhI9HumlZ3rOOXEpEPHPPLySZ3uKEPeQtxn
	6HGnoql2Yoru9ODUqFizNf+LCbfzr00Sv1dDxLSHMaSpADJSOWzyf9qup37W7oBu2bJA75PceAA
	uKQQEa9Q8cuC7tltXJIQSShkssnD8bh4f4flZbprUD+7ZrUMYpsXYb9JQ/1TMMhjNCgzbLYnBfa
	ULB
X-Received: by 2002:a05:6820:a283:10b0:726:ee7:7f33 with SMTP id 006d021491bc7-72ec7f9bee4mr1564222eaf.43.1797730029407;
        Sat, 19 Dec 2026 17:27:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:22 -0700
Subject: [PATCH v6 13/16] dmaengine: sun6i: keep cyclic state with the
 prepared descriptor
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-13-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

Preparing a cyclic transfer sets vchan->cyclic before the descriptor is
submitted. A finite transfer on that channel can then select package
interrupts and take the cyclic callback path instead of completing its
cookie. Merely preparing an unrelated future transfer must not change
the active transfer or the meaning of queued descriptors.

Store the flag in sun6i_desc and consult the active descriptor when
selecting interrupts, completing a transfer and terminating it. Finite
descriptors retain their zero-initialized flag. This also makes callback
retirement depend on the descriptor whose lifetime is being ended.

The shared state was identified during the H616 cyclic UART RX review.

Fixes: a90e173f3faf ("dmaengine: sun6i: Add cyclic capability")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 818f2fb0f260..2f2e80c9f695 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -191,6 +191,7 @@ struct sun6i_desc {
 	struct virt_dma_desc	vd;
 	dma_addr_t		p_lli;
 	struct sun6i_dma_lli	*v_lli;
+	bool			cyclic;
 };
 
 struct sun6i_pchan {
@@ -207,7 +208,6 @@ struct sun6i_vchan {
 	struct sun6i_pchan	*phy;
 	u8			port;
 	u8			irq_type;
-	bool			cyclic;
 	bool			paused;
 };
 
@@ -515,7 +515,7 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
 			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
 
-	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
+	vchan->irq_type = pchan->desc->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
 	irq_val &= ~((DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
@@ -633,7 +633,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			desc = pchan->desc;
 			if (vchan && desc && (status & vchan->irq_type)) {
 				spin_lock(&vchan->vc.lock);
-				if (vchan->cyclic) {
+				if (desc->cyclic) {
 					vchan_cyclic_callback(&desc->vd);
 				} else {
 					/* Completion transfers ownership to virt-dma. */
@@ -933,7 +933,7 @@ static struct dma_async_tx_descriptor *sun6i_dma_prep_dma_cyclic(
 
 	prev->p_lli_next = txd->p_lli;		/* cyclic list */
 
-	vchan->cyclic = true;
+	txd->cyclic = true;
 
 	return vchan_tx_prep(&vchan->vc, &txd->vd, flags);
 
@@ -1023,13 +1023,12 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
 		/* A cyclic callback may still hold this descriptor outside vc.lock. */
-		if (vchan->cyclic)
+		if (pchan->desc->cyclic)
 			vchan_terminate_vdesc(vd);
 		else
 			list_add_tail(&vd->node, &head);
 	}
 
-	vchan->cyclic = false;
 	vchan->paused = false;
 	/* Leave terminated cyclic descriptors for the sleepable synchronize. */
 	list_splice_tail_init(&vchan->vc.desc_allocated, &head);

-- 
2.53.0

