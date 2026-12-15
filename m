Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375361;
	b=bi065l4cHI27fwxbIg31yvBB6tEJwLZWMKYajapIiSvuuNufdWC8C7MjyV7NKw7gCI0R
	 f+nfxPE9iFPv6V7XH4u6CGaI/vRZmhLFGxJWY62bvDXxMXarcopY275uidzLS3P5Tl9Nk
	 3QFcyNPu3NFLQtRgnxvPuALel6M6QafmKAZi5fgdZl9vm1bl675yh5ui2ONAToO99TmJK
	 vqAORZZPQF0D/H0mwWg9h8jQ/cR8vrxtvKJPxOISw//s2Yoc/rU0BxqjJ1v66l7387La3
	 VyLUB7nHKnMKRHl0v5X1E6fdHMjOfXXaZWvKneJ/N6eLJ0bKIP3BTqD7/LhG2nU44gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RxFtvROjd8f6E35BBVNv7h57BbZWcxGM1+bCwTPy30o=;
	b=0qQuPdFAw+c80U1srQdJaeK4+u1eN4pZmu+jnY6R/28Vfye7EMjh6jnLzYg255df4zVJ
	 ebKLfEDy7xNQVk9XSKxrAO1qSbD7CqbdRv0zi2yUdm++/hZDjTV/Yznm26A9pr1nFvSTG
	 I4u1FtOWCqBPEEZKer8WZsKeYC+Tc0Wfv8ldkSVL/Edk8w35r2ytWNXFGzzQ4iev5hv5f
	 3RmtV3V8VNSw7N/Z85dq5DPzOzpB6NcnYtwZl0m7Zguz3yjUUfkGnwPP0xFGgVvhAZCwO
	 RHbN2gxqlomLQJ2pemg9UKFXd9+Ht48croDdDJuC4E8nqJhvHNnNWNtuUg9bY/25LsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WttHnhFk;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8DE606A69E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A8DE606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WttHnhFk
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4d7034a99a9so905297b6e.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375359; x=1797980159; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxFtvROjd8f6E35BBVNv7h57BbZWcxGM1+bCwTPy30o=;
        b=WttHnhFkdu/TcCDW9vdaduWOZvXXEdZA+T46bcHNXD9o7GMA9iX+pMg8ZE3+eQilEn
         W7iWlkPr1o/oZ/IWDcuQo2MF8mbeVQ0abC9GdkRJhxkPRGEZlLMe3duwS5fGYnsiKzPR
         FclCP3lrDd5fvMDuh9RYrji8c5HBJ5bl+uQ90iUXYiBx+Gx5TqeVSacIoIBtiNW4Pnvp
         rLIMQ/Y954szA3GCYpPSnuQzprYljSHe/fy0EeM7LeT/tTHEa8oyVXlUHxKvpGFI+n1N
         a40rCQvMxsnsCFPm9r2oH4FRrHe8Xe680irltuXLTJa0NPO8yljgQZ7X6iPWLYM1MW73
         NySw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375359; x=1797980159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxFtvROjd8f6E35BBVNv7h57BbZWcxGM1+bCwTPy30o=;
        b=Gzl2Fn/OZd5qS2JZY9sYtBRVnANNhBT23juEwwx9+hA0E5OJ2Gbqi6v7T7IpzqPmfN
         1YsX/tlljQjAcsNvaD2i2dspUsoZELwab2N27KLU1F/eM6DKXxqZHiXkDJs817SP0JA3
         SJalbVEoWMKfbqME1C+amC8jfCbvnNE2iiLeydo6nVvchvOXsEkUcIJGnx9o/MzuTK2k
         BJStdsk3N/kyOKk/exQnP05Qw85+VYSbADM4z7HtAl/thUETDMpwGsa9GYJw65wdnvUU
         79NfVQ+JfjI0p0v+LreWlvPmoo8ziiaK6Mv08EekBXGacrFJhPMVaOlV+5Ljmt/QX3/B
         OdCw==
X-Forwarded-Encrypted: i=1; AL+hErGu7Wd1WLKVXOS1IHRDXVoeVi700GDq6qgpeEDD1fpiY6irlh0mVekYdi2VZ7KFIrTrTZsIpk4qrikGEog=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1quYZITBmA9jl6KqDiO8k9LUJP4f8BNuH2EHORHV2/d/7NELj
	xLopVGpLJbjAmbO3UBUhEr7RjBw8/vYM0HBb+bqEDq3iol2g9tKMBbAY
X-Gm-Gg: AZFdTZcq99uLaIm4WMixYemtc+4E6si2pZ//ll4y/7zs3/OtPtSDygeXv45GF3zBjRB
	mOmt5CHbc3F6E9aqQ8oM8B3astuPk8N4YXDkJk41HbyvYt5wlxUV83ADzoSZj9fM+UTubuLKWj8
	9P8oVUuz9Q0yrMrhkYB0V0ww5pXKtDiUKLP+CcUbnBY5d1n8FcjSs5BxRMj8+lIDeTkldgYZ6Ly
	CDk15fi3VL0+3qZqSSIQ8n3tCIb/eolxWbiZh4iezUkrvfdA9pG/AyOkd3Ssaw8gpyemgWGI19X
	SCT/DkZqwobzoAPg++mAxnE31iDg9NF6dPeCJ6IpfOc4XFeMrzFtEREPTwVnsDXv7Sp5TwFwY0l
	N99G8BmJWWTXItv7r2ny3KPF3y95MM8mKhsBj8ZwVoKERh78ycsbpfnNzPkcF+/ZgifzaMM8ta+
	zGA16rqLgt+9w1AU3Z5DWo4NI1FqlFgIBLa+h7hQ19aRaGsJu2aXwlg/9HrCoaLH1zeyhI1EyBQ
	AIKG9raPP+pl9gh1jJbZHGnI/WUF0zyOFW41DIqcK6cnhhC0x+ZBZIMOgq2r8cSBVLuBfi0ewWz
	y5YuOUQKYnxaIx/AYWnnyKA/FTTqt6RFReLARKnLd4b/xrGwWeXr/VFGEDdDwh5PcUKyZY88Ek3
	e2C8oUlZtt6h/w52sm97b1QLVwrmQwxmVRpdlzjnobPvhJapqt1APCiL0oiFpH/WU6BY5sTEN/9
	ceQGPHznVmZT9MkvMwTYVH78BpV9Xjep5QxEwyFoJQb5mCN7kOw/KGdpNF2mKPAPUdebboD5IWi
	R7m
X-Received: by 2002:a05:6808:301e:b0:53b:30cf:ba6e with SMTP id 5614622812f47-582422f3265mr340456b6e.1.1797375359634;
        Tue, 15 Dec 2026 14:55:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:47 -0700
Subject: [PATCH v4 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
 needing service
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-8-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

After a non-cyclic transfer ends, the interrupt handler takes all 78
virtual channel locks to find work. With one completion and no other
work this costs 79 virtual channel lock acquisitions, including the
one to handle the interrupt itself.

Record failed physical channel claims under the device lock. When the
IRQ handler releases a batch, take the waiters and add the owners of
the completed channels. These owners still need to finish their cookies
or start their next segments. Visit the resulting bitmap in the same
order as the old scan. A single completion with no waiters now takes
just two virtual channel locks.

Take the bitmap under the same lock as allocation so a failed claim
cannot race with the IRQ snapshot. Leave the waiters in place on
termination, which does not dispatch work. Failed retries set their
bits again. Recheck work under the virtual channel lock as before,
so a stale bit after termination or a successful start is harmless.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 0f3fe170749c..0a5b27cd5c7c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -230,6 +230,8 @@ struct sun4i_dma_dev {
 	void __iomem			*base;
 	struct clk			*clk;
 	int				irq;
+	/* Failed physical channel claims, protected by lock. */
+	DECLARE_BITMAP(waiting, SUN4I_DMA_NR_MAX_VCHANS);
 	spinlock_t			lock;
 	const struct sun4i_dma_config *cfg;
 	struct reset_control *rst;
@@ -348,12 +350,15 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 		writel_relaxed(irqs, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
 		break;
 	}
+	if (!pchan)
+		__set_bit(vchan - priv->vchans, priv->waiting);
 	spin_unlock_irqrestore(&priv->lock, flags);
 
 	return pchan;
 }
 
-static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
+static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs,
+			   unsigned long *retry)
 {
 	/* Each end bit is immediately above its half-transfer bit. */
 	u32 mask = end_irqs | (end_irqs >> 1);
@@ -369,8 +374,19 @@ static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
 	/* Flush the whole batch before making any channel available. */
 	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
 
+	/* Only IRQ completion dispatches work. Failed retries queue again. */
+	if (retry) {
+		bitmap_copy(retry, priv->waiting, SUN4I_DMA_NR_MAX_VCHANS);
+		bitmap_zero(priv->waiting, SUN4I_DMA_NR_MAX_VCHANS);
+	}
+
 	for_each_set_bit(bit, &end_irqs, 32) {
-		WRITE_ONCE(priv->pchans[bit >> 1].vchan, NULL);
+		struct sun4i_dma_pchan *pchan = &priv->pchans[bit >> 1];
+
+		/* Finish the owner's cookie or start its next segment. */
+		if (retry)
+			__set_bit(pchan->vchan - priv->vchans, retry);
+		WRITE_ONCE(pchan->vchan, NULL);
 		clear_bit(bit >> 1, priv->pchans_used);
 	}
 
@@ -983,7 +999,8 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
+			       NULL);
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -1188,9 +1205,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	/* Retire completed channels together before dispatching more work. */
 	if (end_irqs) {
-		release_pchans(priv, end_irqs);
+		DECLARE_BITMAP(retry, SUN4I_DMA_NR_MAX_VCHANS);
+
+		release_pchans(priv, end_irqs, retry);
 
-		for (i = 0; i < SUN4I_DMA_NR_MAX_VCHANS; i++) {
+		/* A waiter may have been terminated or started in the meantime. */
+		for_each_set_bit(i, retry, SUN4I_DMA_NR_MAX_VCHANS) {
 			vchan = &priv->vchans[i];
 			spin_lock(&vchan->vc.lock);
 			__execute_vchan_pending(priv, vchan);

-- 
2.53.0

