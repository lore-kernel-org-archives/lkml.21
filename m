Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379427;
	b=f+Io1UgEQun64JcmY28RJdS7aVAr5aeFxFis5o4+31w1fHSBiygTd4vYSC2ujkgGanVX
	 D5tTVM9nnjUfKwx59sRdyrxMlVZ+rUpxN1BQ4g+y6bC0Gxs0rSahTmvpI3Pri9CziekAA
	 cn7jXYd/jL6LAjPo9uLK1ykOTe8fwrV1z/cePDn5RxqHzktL6tY5EsIjVfxgqMvfK+DdV
	 fPjvh4zPXQHVlvAYVTOzoYAhoj2dXmWgvKynWMNBD8j45reB2GUN10eriGc9ron9cMQxF
	 XNbHNo2MgM0gZq/6PAahb/W9VQ69TcjdSvkkaHHKiht1WGFjWuO/6nf94R1JSbxF0xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FUEQ2yufDlEU5AM7bNLj51xnzo+Yxg1UtIgaLx2u8ls=;
	b=pPNI4zanSKZLtQ55SaB5e70ynyEd5AUCHa2ZU1MnnBxLSb5NrfTlYgNxCTX2rhEW4U2j
	 KnUQP8S5njaL3rsFBY6OKyYQziSMMLfdm8N9wSL1UwqFeVFNMEwYfJu8ADCXUtrIcKaMJ
	 22iDr9mcUyIjYpdwkTVGahXgnlrvf4JTLTW9lqE1IAK08Z8Rb9VyyzFm5fsrHr1VqKHfh
	 LL5j2Bz4JC6kk4qT2GeS+9LKIq9tjYAo8DtIP1iPabs7PmAnbEs+eDSm8Peq/OaIRjjCf
	 gpT/meJ/ZSOEblgTLb1KdWY1tX+4sG3CcXSPJGGhRDY/wgbkytvqTYQx3lyPdG8Gc0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XUl1p+Vn;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B3B60A3811
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9B3B60A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XUl1p+Vn
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8654b652497so844122a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379426; x=1797984226; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUEQ2yufDlEU5AM7bNLj51xnzo+Yxg1UtIgaLx2u8ls=;
        b=XUl1p+Vnyx0yh1cT1rzoXnmPqxl2JI5QCOIiwAzxq6LN4Eattbnhgw3wQ0p8NQsGCd
         oymF0o1TQFpxG2M+0LeHpp22bJy/trlK0DUGUni8okZqstVCUxxKEYtcG8cVJNyna20q
         pS9hpKZwqeq10HezyRGefHtLuVuuMXqD9PSvadzgNHoIwUk/3jqKdxKg8X1NQy9FRS5f
         +bZHzkCS6SvIZryNpzrHup+is6VL6dQXmkwocjPPEQRW+twExTAZEPebAP36Jf2COXEf
         CsTQw+kHB9dcsdlX8koQ2CM+r1q2T10n5uqxYAywXlsVd3QFjIGuglWU5tZv34bCSZ2E
         tODw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379426; x=1797984226;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FUEQ2yufDlEU5AM7bNLj51xnzo+Yxg1UtIgaLx2u8ls=;
        b=wy7veNX+hAUsXp0yBOPlrd750TLaEtSsZEc7PDAUrHGJ5upv4G9Y4sl/mCZLVOrt73
         J5/UkPQStshwtCAH6UBYqQvRBh7W4PKOtGutFNS3W4Kfa9KZKIlMyt9HESiB7GMOC0Ct
         m6c/cnemenkNJrCpiVZDHnRSldXCHd7oj2Sh/XqXKdAe+IVG3Az0AQsanXd+YHjWaRLR
         faw4tWNFd6kQZQDcyK9UGWaHqpOxMX3CwZZHo8BMBiHle2EvGek1lushfARRHxjdQR7n
         uK60V2bigrq3F9sOCdARmE+IWW9csUQQOaPJvY4ICOdtNGjsXcBlI0+3oBvpxBcor340
         x+Jw==
X-Forwarded-Encrypted: i=1; AL+hErFGRismhZwbcUQ5oI48VLeXaj2G3Rrn9bfT/ra5qLmwmsQlfwWyXyZvxSEH1go941Vh4G/eMwNuRhw2bJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8MdNXfjVJ1BKxX3xRlYx+EIELnRKf0yRNgByG1OoJpcHi09pd
	xYSPjOTeRP1fnI0vV3kpB1M9cWSNgAvvWZ037hwSilbfna4ohJS5E++d
X-Gm-Gg: AZFdTZclaIxjD0494XqdDmSyX7wCmrGfwEF5ZzT6Fvl78+UH4452rO/TKEobR+iViZq
	D2W3NGa5n1Ekv0RyXm0FWLLlLuA1dSP2hxukF/GiyPIh/3WzRT6JyZkagnTTmkWWoGHdBq29qoC
	5eBajiBxvP1SutScMlT1J7vEav3Lz8L+XYjUkYeX0m8ZekAdajTzOF0+aVeQN2wopfICvWdqC9F
	Nhq5mQFCi9S0fP4qIDv3icWhKBOiWa64QYAIQmj1eu8ydYgOhWIvLTjSktwBtcMf6F3+UYfwnbE
	GSXdXcAr/U7f6r91VkDDCqbbdtjC1IPz6DQXCuMbuqlJJlc+bDasM9P9t2O8ADQ/+skFOTDfvpa
	a9gUNdzueMTSC3eBR4ERi2+fechHnj7uLuIQhSKFWq7ZqorC1hV5vcihrOxSy18JtJg+pF7F+gj
	TW6fzirdy6U9wxFZ7YSl+kQXGlevBQ5HWagLww6e4t7CU7YI5VPqDh6c85KVmVr7eppQncC2DUc
	Yk0pFIdaNc/jC4xFTLD17+PhicvxblhRSujJLHd45TRvZPQ5cQTT3mlu7N18/RKcAq57zFXdNnT
	HkXZSoI70Csn2F4SlHIcjEtHNy1BlzGXPkJ2Yoz2ppNAabOKp0RC4dsMh4Qk7dG0J5fupnRClrw
	ihAMWLyplfSWehJ/eT9Xtswy+Jx1HABANvPf++6e1dcjvFkbaC2wo1SRwvncI1tOombJd5IbZTx
	5vdqy26UtU3kdVGFe3uDGc5opK0zwjkPhBVxUAFULEjk7l77y41q9phEzmI+wKrCf1wQGxGR6qK
	SI=
X-Received: by 2002:a05:6820:83d1:20b0:71a:ecfc:4434 with SMTP id 006d021491bc7-71f6cc9d1b8mr614936eaf.61.1797379425691;
        Tue, 15 Dec 2026 16:03:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:11 -0700
Subject: [PATCH v5 12/16] dmaengine: sun6i: synchronize callbacks before
 releasing channel resources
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-12-71b695390a7b@gmail.com>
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

The driver has no device_synchronize callback. dmaengine_terminate_sync()
therefore returns after stopping the channel without waiting for the
virtual-channel tasklet. That tasklet may already have removed completed
descriptors from the shared list and be executing their callbacks. For
example, serial8250_release_dma() frees the RX buffer and unmaps the TX
buffer immediately after terminate_sync(), while those callbacks can
still access them.

Use vchan_dma_synchronize() for device_synchronize. Channel termination
excludes the interrupt handler and allocator before detaching the channel,
so they cannot schedule another completion for that transfer. Also stop
the channel and synchronize when freeing its resources.

Keep terminated cyclic descriptors on desc_terminated until synchronization
finishes. vchan_complete() may retain that descriptor outside vc.lock.
Ordinary active descriptors have not published a callback and can still be
freed by terminate_all(). This avoids accumulating descriptors on each
8250 partial-RX flush, which uses the atomic termination API.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 892db173a061..3d261c544284 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -1015,12 +1015,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	if (pchan && pchan->desc) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
-		vchan_terminate_vdesc(vd);
+		/* A cyclic callback may still hold this descriptor outside vc.lock. */
+		if (vchan->cyclic)
+			vchan_terminate_vdesc(vd);
+		else
+			list_add_tail(&vd->node, &head);
 	}
 
 	vchan->cyclic = false;
 	vchan->paused = false;
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* Leave terminated cyclic descriptors for the sleepable synchronize. */
+	list_splice_tail_init(&vchan->vc.desc_allocated, &head);
+	list_splice_tail_init(&vchan->vc.desc_submitted, &head);
+	list_splice_tail_init(&vchan->vc.desc_issued, &head);
+	list_splice_tail_init(&vchan->vc.desc_completed, &head);
 
 	if (pchan) {
 		writel(DMA_CHAN_ENABLE_STOP, pchan->base + DMA_CHAN_ENABLE);
@@ -1117,14 +1125,10 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 
 static void sun6i_dma_free_chan_resources(struct dma_chan *chan)
 {
-	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	unsigned long flags;
-
-	spin_lock_irqsave(&sdev->lock, flags);
-	list_del_init(&vchan->node);
-	spin_unlock_irqrestore(&sdev->lock, flags);
 
+	sun6i_dma_terminate_all(chan);
+	vchan_dma_synchronize(chan);
 	vchan_free_chan_resources(&vchan->vc);
 }
 
@@ -1498,6 +1502,7 @@ static int sun6i_dma_probe(struct platform_device *pdev)
 	sdc->slave.device_pause			= sun6i_dma_pause;
 	sdc->slave.device_resume		= sun6i_dma_resume;
 	sdc->slave.device_terminate_all		= sun6i_dma_terminate_all;
+	sdc->slave.device_synchronize		= vchan_dma_synchronize;
 	sdc->slave.src_addr_widths		= sdc->cfg->src_addr_widths;
 	sdc->slave.dst_addr_widths		= sdc->cfg->dst_addr_widths;
 	sdc->slave.directions			= BIT(DMA_DEV_TO_MEM) |

-- 
2.53.0

