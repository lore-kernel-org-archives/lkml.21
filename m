Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730022;
	b=rc6kkuEDCzR9O5+n+O6n2Ode7Ood1OKsmEZgSacq+o3ld255ja3rVtIPh8Xeb0HJ2qfV
	 rBhkCRoQqHSKFqkTfuKuIJqdsRQXUVxA/cLhzkZjWLCJhg7EVnsstDKbeBLjX4d9O3+JO
	 h8dNgJqY6nvk2W2kvatfkp2OXWY79Gxx6j3t2l3RjJW7dqQNNyT4xzobJd3lXrj0vKJyk
	 t1KvQbhcMIsZX7X9ONgSbjyaHV63vMMxsGEcSFvBxfQ4z9DO51APg0Npq750N1LNLOvV2
	 Jex12zcKPEl5xnxOqeOgB0YegWruUxXTJ9tQBCfRVeL7DXv900ghDOPR1GlghYlrkjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2V1Zl5HoLBlUfIoMGIspLRZYdTT/tjC/Cttor44Yz/4=;
	b=rcid/gLpgpb/YmRXha/yLR7QSspTui4C67tRE+5Pw62wPA2kDPdC5yuqdQjYHnFKO4Hc
	 me5KSRh+sNGjgohcNzd/EUkZYV2l0k5flb6k3Uv+ER09PsOWubriNo9NJPZPTS61R0LIh
	 OJlQfgjMa/58hJVTe0lYem2kHHrm6/iLcSwtUqWQjMFp/yVkrT1bzOW8yes7bCGDfgtN2
	 33vsOIkD78oopdDoG4IyKJMvJRhtxduGNJZghJFOKXT4ZAHs8m/L3RJBIvgrlKAQxdhHB
	 B5ae43FzxeMV3fXOv0fCq/58Rp+PAHuW5Z4ptWNHgQCMV3+JgSAGNB7Z2fCOGUxrjqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMV9RtZe;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA73606A684
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AA73606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMV9RtZe
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-730d908d5bdso246501eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730021; x=1798334821; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2V1Zl5HoLBlUfIoMGIspLRZYdTT/tjC/Cttor44Yz/4=;
        b=EMV9RtZe1qLh370kTs+i92qNrlhe0Cu9sC3KHA+OGLpUeHknQbMjYM/AUOQuCpFBA1
         tU8XbrKsnOeM+nyvfPZn4vh6FReSJS4vD2JzDu+bDimtyCVwkXQHe2H5W8dQ0KbXhoVv
         MBHO+3Zkt7yqDEqoakhTrbzLpN376GOBLtzwvRwVHTZPsum0Y3DyqkyxWeeSdpZ/xvcA
         ike94Jwr+wJ74llEr9zCL9WCgBxlKlrv5RHZ55ED/sx4PjQQ0lu8SWXThsMD1EFwMqT8
         QfnrlNs0gABHXlGe+jfe2lZqhcaR4ebsacWJ5p2vq+kgpbmXAR8oUTJdvYgWHhxsC5SO
         22lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730021; x=1798334821;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2V1Zl5HoLBlUfIoMGIspLRZYdTT/tjC/Cttor44Yz/4=;
        b=DGd1c+tWNfirlAKcXjzeIEDJT/M/U32BqTf1DTK6UHIzugW90JPrPzsWsml3QfKr+J
         Jse4QpO/Ygs580MmCCD10pc0gsL2xtxnQqBnru2NCrynmwY8UkETH61jgrfi3fgBhqlf
         8EpvlyaYFEfrFvZlvawWD9rSfvvrQk8fjtdmWjjQ9kT74LJIi9m0Mphn1WJaq0rdCtWM
         97HfF7Ot1BO4rzDh5Co4Oq2Zn3Ls3LcCpwoIns7OYSoJLmzmSFbz/h1tycs4DVM5AfQ/
         N4qLbfw/y1CJRk2a/iUJgh8QymcofBHeDJvYYsLvWwr2bu7PLwL+hJeTKNRMry7oJWy8
         OCRw==
X-Forwarded-Encrypted: i=1; AL+hErEGjVdCl24DJiPNiD1qncwvJPG0G6MhkpItjoa8dkBmh9T2a7+amUluWNQ9gvq/+KDPrjomNKnrk57xcFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFutS1YK8r+bcw+cDdBa6fFeTJqR+enPAlWsV2Ms1vikwuDWz/v
	ezIIYInybehkyl14kwnJDls6uX0N+9oiQtWZeD04WKP3P1dbEIPaSRBU
X-Gm-Gg: AZFdTZf8BE+1e1j/D+blW8Iep3WRYF4j8MIqVbyIVNxexa4x9cDqjqymO3PquFF9Neh
	X1lGgAU3wBbg6bDEmqyuEC2UCgN+j1Fz5aUKBQyWp1USUI4yGIONYce3zYrTuU7pvWlWcF4FPvY
	JirtlIb0cOE7z5zSkxqgle8kdgk8UtP0CLv5N+RX6VTboSKctBwYiCKCh3EvHN1VOEvCjQT7USp
	Hvlq9VKRFQd5nbF94g1Asx7wa5HWT5tzQkZzUF8+q+Lb2u1/ViftyeAlkrLQtSvIaLUFPGg3oHk
	R7Oho1fuNW5eNyy6Ecq82mLdLv//ugwFfwJ8plkgDN0TzjmXitNG6f1Fuxk8BJELbsscpjr04z1
	cfwo+TiXaOzmecW955isqdnpOSLqsru44I9hUuwvqa75VN3y5UMgP2oSAlN+09Yhf4iJHK5S3Ar
	HUOp15Frq6EQXG9aYeCO4mh/ocrnOHlB1+svtcYnOE9ZGS3zY5dW9imm0Zr5k2If+bMCqoLWxmf
	B2zcIEyxKNVmToJtuSTC8nQoYQbJj4W3pbkdp1TziZFZb7EX/m4n89f8uUwxgPF0v83ntC72MJ9
	V1mfgQDF0ysYaK2mQ5hLYciVlj5y0d23p/hqAL8fhRY0JjxqXR7SlwNOyXwrjS814OlbChzWxFf
	dwO5uLlfVQnLubxARneuODcqnFTHL6bAXpCoC3zzBKuf+3NyPtWOWY0O3l8iCXvxRCxOaW0TYf5
	avQdikQdJZmkrhc8oLVIs2jm5MSru5RsQRsi/Ppx6u9Ciyz3i9YsdUUeEzGinoKHok7U6PatSXZ
	/rw
X-Received: by 2002:a05:6820:98c:b0:71a:fb0f:810b with SMTP id 006d021491bc7-72ec55da4a2mr1978485eaf.29.1797730021319;
        Sat, 19 Dec 2026 17:27:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:15 -0700
Subject: [PATCH v6 06/16] dmaengine: sun6i: detach completed descriptors
 before invoking callbacks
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-6-46216713522a@gmail.com>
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

Finite completion publishes a descriptor to virt-dma but leaves pchan->desc
pointing to it until the allocator runs. The virtual-channel tasklet may
free that descriptor first. A residue query for another incomplete cookie
can still pass the retired descriptor to sun6i_get_chan_size().

Clear the active descriptor pointer before publishing completion. An
assigned physical channel without a descriptor is ready for the allocator
to start its next transfer or release it. Use that state in place of the
completed-descriptor pointer, so residue queries and termination only
consult descriptors still owned by the physical channel.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index e66ba68cd091..cd5ab3524891 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -198,7 +198,6 @@ struct sun6i_pchan {
 	void __iomem		*base;
 	struct sun6i_vchan	*vchan;
 	struct sun6i_desc	*desc;
-	struct sun6i_desc	*done;
 };
 
 struct sun6i_vchan {
@@ -498,16 +497,12 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	if (!pchan)
 		return -EAGAIN;
 
-	if (!desc) {
-		pchan->desc = NULL;
-		pchan->done = NULL;
+	if (!desc)
 		return -EAGAIN;
-	}
 
 	list_del(&desc->node);
 
 	pchan->desc = to_sun6i_desc(&desc->tx);
-	pchan->done = NULL;
 
 	sun6i_dma_dump_lli(vchan, pchan->desc->v_lli, pchan->desc->p_lli);
 
@@ -544,7 +539,7 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 
 		pchan = vchan->phy;
 
-		if (pchan && pchan->done) {
+		if (pchan && !pchan->desc) {
 			if (sun6i_dma_start_desc(vchan)) {
 				/*
 				 * No current txd associated with this channel
@@ -591,6 +586,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	u32 banks = sun6i_dma_irq_banks(sdev);
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
+	struct sun6i_desc *desc;
 	unsigned long flags;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
@@ -610,13 +606,15 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 		     i * channels_per_reg + j < sdev->num_pchans; j++) {
 			pchan = sdev->pchans + i * channels_per_reg + j;
 			vchan = pchan->vchan;
-			if (vchan && (status & vchan->irq_type)) {
+			desc = pchan->desc;
+			if (vchan && desc && (status & vchan->irq_type)) {
 				spin_lock(&vchan->vc.lock);
 				if (vchan->cyclic) {
-					vchan_cyclic_callback(&pchan->desc->vd);
+					vchan_cyclic_callback(&desc->vd);
 				} else {
-					vchan_cookie_complete(&pchan->desc->vd);
-					pchan->done = pchan->desc;
+					/* Completion transfers ownership to virt-dma. */
+					pchan->desc = NULL;
+					vchan_cookie_complete(&desc->vd);
 				}
 				spin_unlock(&vchan->vc.lock);
 			}
@@ -992,7 +990,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	pchan = vchan->phy;
 	list_del_init(&vchan->node);
 
-	if (pchan && pchan->desc && pchan->desc != pchan->done) {
+	if (pchan && pchan->desc) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
 		vchan_terminate_vdesc(vd);
@@ -1008,7 +1006,6 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		vchan->phy = NULL;
 		pchan->vchan = NULL;
 		pchan->desc = NULL;
-		pchan->done = NULL;
 	}
 
 	spin_unlock(&vchan->vc.lock);

-- 
2.53.0

