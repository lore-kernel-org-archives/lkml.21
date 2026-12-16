Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379429;
	b=mjL7r3gOmBjw8+jE4Lnme674xRHuS47jTFZ6eJ3d3HBf730ko/8sCSsQTp1Lo4hD7Mwh
	 a3QBeXIpIaJC00Ea9f5q4RCgKS2GCIhw/wSymEy7EW9uwKa3GQiIns5cQ5DtKGd92hRx5
	 9MXgp1godUubxV8e3/txQ+wKdQMSJTxgztssq3XYNMTX3BLvcqERS/DykpAO9HPfqnTw8
	 HW3Fru98tdWINMCdhRm8QJpWqTDgYNg+2Jta4Qkv56ily0+tmCidbr8O4+UrYi50VElXK
	 tUbw8uATawmIpdi9Kp5CZ/ajId0K6uWw4PKwhKpIsE0n4iMEaUdiBEPSd4JAi6fYCVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xZcLbCZhu351hVsxo45WrKu9winEg177BeBM+YaYLM0=;
	b=5UANjCs1UZSQyuKgnBaxmlbYS/n1et62ysjYJeBkUC2Jt2SU6PdWpOTeZu1etzdqTK7t
	 sYZZoMPLvgaWNZUL2jpBdg4wY32iDLMXL/jYp+xxeOfWs1sRAm3fIfdJkyk6gn+C1k7sC
	 9ZQapKP42DvmnrQvYYAGD8E4cNV6mxlla7W5OmfdYM9gy9jFX84wFX0lHcD6mVSva5XgM
	 dVR/Kv7tAxm8lyt4tpiEY+mH78wJuUUb6LBUXE15xKfpkH+HufiiOntm2BK2MviJlRjN9
	 F0opYHy1Nhua/TaIhmiPZhcEbevnojeFeP0nEW/tLbi17FJ1HX9v32lDa2/48ONoOFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCAcVpyN;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B394160A3821
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B394160A3821
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCAcVpyN
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so791012eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379428; x=1797984228; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZcLbCZhu351hVsxo45WrKu9winEg177BeBM+YaYLM0=;
        b=XCAcVpyN7Kwjj4F+uojF3so3iXgFcoClvoUljRWzqZcmJ2Q2nImXV8/fLLc5XVAP+w
         voqDVDIj7/Dv2DnUqQwyKRF1JTGZwA5S5ZSWxT+b1r4QmGd87e/8jYxglUQUuk3aWxIv
         oPmc3om9+1lY7AIGFnS+rUqlnHemiFM1vCUWxuQouGsv3y5XEL84xWJIyR0tZubsX2/8
         FhDhPplAXJJo3hV7GEWknRGidCqXHT97GPemfbjHextu5qxtgDMHt/y6cl3iTWZsZRTp
         M4ECEdVMJH+A9B+dZuWMG6xvWt/9DdmS8Agy8rpEL9gdU5tSr9r7F5YR7xIYg4SWubeN
         pUeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379428; x=1797984228;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xZcLbCZhu351hVsxo45WrKu9winEg177BeBM+YaYLM0=;
        b=MhSzSs3Rp8MW/WDqSmOgeLw7emuvWX0enNSoXxSih1fQYPO+/NuCj5yEyZHbcdR5BF
         NpKINABAaUxhYRjnn7MOP8vVQ6J6ByrDcfXCuGCoPAjqeJWuzMgKaAXELOqoVwDIdO9D
         Qib7oo6Tf+5JL6AIyV/R3y9Jv6KHl0mwBSW+n2FmOwjIBXe2SfhJlJ7Ll0KvD77uGAmj
         mtyYjVPq3HCRfwliN4gJeeSwKCqZqUHDw59BlmC0N2HKlGLcVVns4cYMsVjgr0rxkurG
         ytMyUKbVmvHRbnt/YNL8Fuz2+woKR+Uf57z7KB6/U71oIKlbSEwN3aTmlgPp8UNBlPau
         BaXw==
X-Forwarded-Encrypted: i=1; AL+hErGYsXUkcpuWrhm8WrMXE5EbGOYF7PNbYTd6sxfrMiiuT2bx0nfKEFpryclYY5Bcpm0XOTKLMclyApmHw1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgTXc/IXi10Ih7WfyYYO8D4E/u8k3iO4U996W0mVjHZFsQf4bp
	IwP2NFPAdsbn3C8tRT7E2VUbD7YZhYBTZicaywMw5m8cb6tAXs+5Kbet
X-Gm-Gg: AZFdTZeGqWOr4gUjFJQIqt4Vy44bZbgu5LZiNS9jIdzOfi07JN5CjvsZWHNfldvB65Q
	112Srf/qptZuf0KTlRad41FOc4DBGpsjSk80L3OQZAyMEd5MzraXlZ/dMECYYYv0d3xDdBAiaD4
	8sxnzcVJsii0t/8HRA33DmAuT3F3JCZIxbPANBxFXEO/4RG+SxW3r0y0Yz7jB6p1NhX/otXu8QI
	SLXmuLTb3XyIq8zeII4KGyXsUvsT5d51ABosTjO1V5YrZULACIId+MIfQECvOkPBQk8stKJtETT
	iX61kgShpYaT6KlMCXBtLM19p0hG2iY1xTXjVuAo/38mRnal1z5yICZQ1foqt7HhlACbfOprxU6
	Yb4WacH2o/5HsIrmjBr8xJMuFgr3JHv/Rlep17q9Rg+eZPyxAIz+XHaJqabjtkLd32qB+2ppkoR
	quuACTjPjvI0k+Ir5uH5tdUFPIGCV9BpN7PgOnTYn3TtHrwYSpMy4DiKERuOQz5WW4c7OcbNBEQ
	6FGqMXxwv4FxhC8irXiJasSiJlVgfYQfb3WhlpAw7R4p9eJK/0SrgYAb3DRZiJ+q2ZsiTQlCY6D
	U/zJ8XTyy/lAH4LR7n2sN2iptWYlC4PYjxuc/eUIthTlCVPESscWOSGW4KS2XWnJIq9rVPzqezS
	OO7vz/fwancEGkM//DmroQ3xLA+7I6RLdG7kcBBteGuIhH77mw1WSHxIJbES4oFw86J96M6/7Bf
	PEtL8lb0AC3bPkp3clZ4UAzg5xc2aHSaBKVpG+hp0P48YD/RMjnjutJXrPbyiunFYsbn34uha69
	Xo=
X-Received: by 2002:a05:6820:616:b0:71b:1715:7cee with SMTP id 006d021491bc7-71fefa873d8mr372842eaf.35.1797379427540;
        Tue, 15 Dec 2026 16:03:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:12 -0700
Subject: [PATCH v5 13/16] dmaengine: sun6i: keep cyclic state with the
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-13-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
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
index 3d261c544284..863dbe93a211 100644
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
 
@@ -509,7 +509,7 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
 			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
 
-	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
+	vchan->irq_type = pchan->desc->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
 	irq_val &= ~((DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
@@ -626,7 +626,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			desc = pchan->desc;
 			if (vchan && desc && (status & vchan->irq_type)) {
 				spin_lock(&vchan->vc.lock);
-				if (vchan->cyclic) {
+				if (desc->cyclic) {
 					vchan_cyclic_callback(&desc->vd);
 				} else {
 					/* Completion transfers ownership to virt-dma. */
@@ -926,7 +926,7 @@ static struct dma_async_tx_descriptor *sun6i_dma_prep_dma_cyclic(
 
 	prev->p_lli_next = txd->p_lli;		/* cyclic list */
 
-	vchan->cyclic = true;
+	txd->cyclic = true;
 
 	return vchan_tx_prep(&vchan->vc, &txd->vd, flags);
 
@@ -1016,13 +1016,12 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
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

