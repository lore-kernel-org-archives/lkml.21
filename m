Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379420;
	b=o+FDELbgjjLoAEioyVuROs/DAR4iT4EfhoIV2BuXkmqCqr359olTm8ORsY6wX+gy/D//
	 3u+YNHGo7IOPQurpk6qqIz1XMDqBlVJf5pyQdyCyJf/UlM8qukw/t1MexTxelOHaUZaD0
	 2m0LF6e5KMZ5LpHTLyz2UPojNp0glgWxAnDfaJt1sG0c/j/DusKcnJQtuyC2wfJEOKvkw
	 uoO2x4c/1ECEIDiCD8iogNoyJ4bfGuaf2QEBgdOIaAmpxccRSyoYaqpp7Aqv+iSJJRHkR
	 UlcJUd179k4mb0qMnu6RlNAXqXsTDNNT+V2aNTfG99ihU7THfDfTTsouQMi+8KNIBfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bPluMEVsq1fcd/2/kENoSJW0juxe38/N67JwApwlVx8=;
	b=FsFrNUzLwmQPlMdc1yOWF4Pb7y/WtPgKpmxRSglJcpvkNZkbaU3DunUq6aM9gz2Goxi9
	 s8KNu0g9YoYSUG5iLnuMz0fQEJcjszsUOHbJwqtYuCLmB6giN4YrS8+k0UXZ8x6LzBaQY
	 gCNQP7B5dWXM7NArubWYVLgGoZZaX32+Jk5emBrBrJhmj6wipTFDjEpdXY3VCJCulKdsQ
	 pT/5c484Pv5QWqSR1+fj+QG9hWLUnTn7B+TePi18kV69JdrNX0KkVWrVVO6ldh/TJ2t3t
	 Yxs/zriG5VowcDFDsZh6KnssPf5mkuTeBh81SlhSUq9RD+axlg9KJKgTFF88qLMmCiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zyA/1GEa";
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C200E606A6B9
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C200E606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyA/1GEa
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-866154e7ca4so400275a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379419; x=1797984219; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bPluMEVsq1fcd/2/kENoSJW0juxe38/N67JwApwlVx8=;
        b=zyA/1GEaW+MpYf4MTC70HeWIvEpEgkdJeolliiegC5APhTkCkxagYS804GczjlrPNx
         pF2geQbOrxfEDeCZ9EwhAVeGhtxYZyJqnMorjDo7sK1BLSZMtyu+gDabv72IFrPzMtxE
         2VQ5LB+Oj2YeuYrbMcJ5syVqLJWf20/zGPRAP+/rTEzyPK7+exdgFLco/pZGYT0LOHDj
         V8NcxnPFWnNRjIIcjfwiwkUWZCP4neZUE6XzNBIbgoj+I7HdULx9T6p36z3/tD5kbhLa
         zrTPElIsThiGtItz17rmCUmdlGf9pFHVoVTLwIbVV3DfgWkeRwG3E5LVgsIuNr+lE7wP
         y+4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379419; x=1797984219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bPluMEVsq1fcd/2/kENoSJW0juxe38/N67JwApwlVx8=;
        b=ivLVwik2yLpintrtRV6+EMydQldtE630zKEN7NmGmvylxmqcVq4zopZUSm0nyA1Qfp
         Zemu3+Av22EClpcF7t3YFvg4TFqdLfPnZgcvlGmBaYpMbrWeKG/aXQmyjFA/glv0TwhT
         nHIjy+tZGMmHEHSqrzF3xb/zZ4GST5nSsmLrFOnBtFoqrzvBpUIwCD54/Gml0LdX8oht
         WnGY3KyFiCzhvP2NnkgzNpK0zz+mBCXzxqg2f/j/iFLyRgck58kACGPPI+rdb4Z8YiCh
         PjXtFYcpST/rJtPvrWsKZs0qw5TX6qyEGP/xy3KOz0YmZDf96jon/f+u+khUCfLaQXV1
         u12A==
X-Forwarded-Encrypted: i=1; AL+hErFYS87qyjKfKgc683cJ9OL3umDL/210XmSPXTnIrHdspfHKIVeKarZFd5JqOMAVkN/7MJ9T5jB/WzVDgeg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuFzWX4zegorcAI48mlVj1uY/mhNA+uLT/RpKqivlRiBixTixs
	ID41lNm42oYPFYgPtF+YyQ4t52ubBwsoIV/vUp/28IWa7iRoRYSDvwKk
X-Gm-Gg: AZFdTZfIkjehZq9whFjhN5Xavwc3oJoy66RbjJ3Hzn5AhK1hMURQAPtUjD+ekIInz25
	kXhbLdloxmSIi1wIeUoupqmjcRJAQ8+2onxLEyZLmyCmYEb2+tQfcGMs2sfTcEOd1sBAjEpVI3x
	hVkzS5o2YzWAKx9DTAOq5Vpt/B3tpeRhMz7QzwgUiDWeXM3skJOnidmCR/OVKhzLKy5Wdy75ekX
	lLAIn+3fgVO0vohwzMXHLAzMCBcIidhcjg14GLn/gUCvTzLcP9/6IhLBEl7Hu4iiMhh9D6mqi3c
	HVWAvvSSDv+2qP6UOU2E/WIwlRnVcCGd+SkHJ7ukZuE9RL+/A4HOW4sedq3PpsQXwUg6AP2Epd3
	Xm9X22KWq5c9xQzYG/TWIhZc/rFRyPG7Pa0/wQpgzWLsXwQ0pHqPqmO9VWCPKZViUP2ioSGEXlR
	joHB1+s3B0PSGJY7VqcDSVurpoWIJvYiJI3X4+VL3SrL+CsvhuVdCd88ZodfhgZF6jOHu5aDQmp
	SmprgV/bNvr6WlLmPY/JfAUW3Dv0q+1D4QNVr1kD/UttwOWl61ZAa9AS6ct+p7l4a0cJhDt72/M
	gF9BuNV9GqBxSGhKiRejLGxd6LjmIOI1kl89wkYKHbyngPqx1RBPJsqCYxdIaGwRHxK3VzVVd5p
	xNR7ZFW5Vjiz0yukjwPfuEkthc4QsNcCPgY70wIYeLp/gk5UM9RQOkBsYegcKMJc+hN/P0jAXvi
	wDAOqoyYYIP6Cy73OHZyfwKW8klrF5Nb/vpSu4odrH4V7T9rktm3Kl5dS9wBEaeta4H817DwpQ7
	W1S
X-Received: by 2002:a05:6830:264c:b0:81e:b1d2:95f with SMTP id 46e09a7af769-86619755ad0mr945135a34.28.1797379418578;
        Tue, 15 Dec 2026 16:03:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:06 -0700
Subject: [PATCH v5 07/16] dmaengine: sun6i: detach completed descriptors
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-7-71b695390a7b@gmail.com>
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
index 5d39a2c0c2e1..c30e244e50ea 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -198,7 +198,6 @@ struct sun6i_pchan {
 	void __iomem		*base;
 	struct sun6i_vchan	*vchan;
 	struct sun6i_desc	*desc;
-	struct sun6i_desc	*done;
 };
 
 struct sun6i_vchan {
@@ -492,16 +491,12 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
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
 
@@ -538,7 +533,7 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 
 		pchan = vchan->phy;
 
-		if (pchan && pchan->done) {
+		if (pchan && !pchan->desc) {
 			if (sun6i_dma_start_desc(vchan)) {
 				/*
 				 * No current txd associated with this channel
@@ -584,6 +579,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	u32 channels_per_reg = sdev->cfg->num_channels_per_reg;
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
+	struct sun6i_desc *desc;
 	unsigned long flags;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
@@ -603,13 +599,15 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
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
@@ -985,7 +983,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	pchan = vchan->phy;
 	list_del_init(&vchan->node);
 
-	if (pchan && pchan->desc && pchan->desc != pchan->done) {
+	if (pchan && pchan->desc) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
 		vchan_terminate_vdesc(vd);
@@ -1001,7 +999,6 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		vchan->phy = NULL;
 		pchan->vchan = NULL;
 		pchan->desc = NULL;
-		pchan->done = NULL;
 	}
 
 	spin_unlock(&vchan->vc.lock);

-- 
2.53.0

