Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730033;
	b=aFRH3MZNQ6ezSfPgNcCyEyFkU+XwOHuEkSw7DKtbnSYatz48pf+GbAPI81rk3e1iYTcC
	 WjlXQJDjyM+UYfP5Ifg3MgfYqzJi1gJHZhQEJcGd3fH7FD4KU0gLkaNnauu44Kdl8o4tQ
	 1OwTdnGCWMn/FSy3jR8eWlSWFFst/SDTt5W8nzu0ElbtM3Mib9rbKvqFM9mIW6a22nDZZ
	 9Uqoynkci13ad+m0H9ioXRaOEZLbqRKSDX57LF5vM9V+jJdbWzXRp+l2U/BSlA6Xwba+p
	 dBtvYNgKT8jeD8vucY3YIv290YMt07K5mnbpW95DFVqEeenVcydGfMIrx9dbjq4vhKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=h54rcNttePJQnd7xvHSwA1ga++PIMF5FQSCqjOL3/rA=;
	b=b29wzYnT92qYwh0kvH4sgCRZ0ikpOmTm2ICOjJF9Czc8q8o3abvVEM0jNRS/fjHb144H
	 PJkXQkD4i6tlJSXQPz0XcSd+KTv/n9CiCmRAOymn8TNJquxjtCV+rR9S/w3vxUJ2qLr2y
	 PLdInFQqBWAyvpUsvpMGJuLuxlsUJX782s78dwKzjnF1x9nQtRCaG/a8t1vtTJRLVCdz4
	 DgEgqcdacqpwOpI0Yp0eWM/1/Cj59pay63sZs4kKgLCY+FBayVmTvkM/JAtojXKSKxIkm
	 M5oYknpPg923eMkPikWoqVwLusnOX4V2Acjoa6AyJTvMyKRfvMNGMKRiSD0iHzkfONA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Bdb/eydX";
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9AB606A696
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E9AB606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bdb/eydX
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866146dc791so1244047a34.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730031; x=1798334831; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h54rcNttePJQnd7xvHSwA1ga++PIMF5FQSCqjOL3/rA=;
        b=Bdb/eydXFLuc7cELAtITWENIJvFu4bNZ5IJlexH4uakNsSUvVTMThS4725QvmK2WM1
         P20AIGh9iIXEEV0J0pK18CN0fn1s4NMljRyKoZQGEk8DBBfvCOoWrjBbNE198ydUkl8/
         p0jdohusqCGyjf4CESJhaQQHbkSFZ3h2F4ZOJE6V+KSPjjrVvCwPfBrDU2mujZ0xCRBw
         y3+3bWK0n+JtIa/5A6A0CyOOkaw+VyV4f2MewpNqLUTNkKqPOu/R6kZnlINt7IOMzB3J
         P8y1F4QYXZxaZtC6kOjReYvfHIXME0wdqCr55gcsxXFN2ypn0m4pV4esiEGvFOZ0BV2v
         j85A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730031; x=1798334831;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h54rcNttePJQnd7xvHSwA1ga++PIMF5FQSCqjOL3/rA=;
        b=wBZr4rM+3bHGtlkuU40aY7OpRZAwgC+2iNaSZxx/ZDL3Ln6HVRPZLbMl1GuS8F4UGT
         4LQSlVcYGlYFyA8eXeyVob76WYJ4BTRM46iNzkOma7Lm2vAbUj23MhjfmQV781p/xx+m
         4h4fXR73si32WzfZONxwasjZbsCPHO55Vht7TW+aGpULx7jUGrEcDLV2SThzLmEG2WjM
         4j//FCeq0VavuM2n0hwAltLONAZJWXGqp31AgZcOG+EBZ3E+rRR7AUaXcDgxzc7njwtM
         jHxTVmgOhdWYIyO5P/pz7Hd5V+Fqgg35xhVzR9irYRycXZ8a1ve0kEJrQY1MURoxbZzg
         J//A==
X-Forwarded-Encrypted: i=1; AL+hErHh9unn7s+Dd4GgZpzNIaZiiKZ/CdW3UeL5bsYMYNQPQRvSyTFewpHa1OUsgJg9GHZL/fuSr4gN9184NWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjc7pPERTIPOsxOcVPdj/b7ge/E3Ht0q9eHVNaCibs6pZfBedz
	YYc9zIePEeBJL3AxeKyWsNMOgH103+whkZVPQa2PP+d3uK6ESEa8x9U3
X-Gm-Gg: AZFdTZdcpK4nZOJnCrvgDSBEKTY98QD4vS5ofO3s4c77cE2+PjTeAf6Q4lSbU3FNJuA
	IJbBrrJP169GSpSAlzHAYcGot6Wymb03SAM1K4YziKnOgtUEhdo1VtY+93js8PyMHt2LWuOppuH
	WonZZ3f1Jod87kUqqvTvK2wqGyjmTaCS0fsJ0FNqtbj+hGeDWVPu9cmzS/UkcwnT3BOvnVi6ZjC
	7PKMRHng36vIwftwCoybLu+wsAEe3nIvaBcvRz2/1BjbA63CwDeUL8xv4JSmSlGEecK/ig/VKGw
	+y03aMhisojATI8r2WfvQLSR6xzGA5Ei+YiMN5xWZgDF7BQIfWLnSvUPMWSW0KYaZozLQ1bWn9g
	EvHypmImhXtbXMwUfG6fnyd4f6Sv2jxh5WZXuS8RkP0ec6UYB/Uz6UPCxS3OBavOO9pNstfJWcM
	o1DqV5O5WaagCXLHp5clX6OrZAtZVTAPE4njNcocmeEbmebA1rqMh9O58WskF1vxyOeIw/89JGk
	RuZ62P+U++v9zQDdCQek5td2c4FHpEGvJyxbY4jErp/gM0JxI5RbcWaXyI99uJ07ylALT6tYnaC
	2/nVzqcFmR4FRBK97Wg+2uvw7+i0wNEAoADwGIJ3GNt4bmh6gCZF4+MERcfD5TkNnez5Btdqn9x
	SJLqwFLOWas1lQp24zOOrXBvOElVKP6vVzvH7fVPdQ9LXJrC54C23dHh+zzP7Q0H4LrwMBDlmmN
	wynP2v7+gYWe2FjLGjP+9wWEaIKUZzYm5ESI0CYHYLx3JzuV4y0J8SdfLbHlDzX2DG6oS7xOOii
	Vg+mkW8+81gtKBRodWohlxLbnc=
X-Received: by 2002:a05:6820:a06:b0:731:b8e7:7d12 with SMTP id 006d021491bc7-731b8e77f4dmr538866eaf.27.1797730031596;
        Sat, 19 Dec 2026 17:27:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:24 -0700
Subject: [PATCH v6 15/16] dmaengine: sun6i: report paused transfers and fix
 initial residue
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-15-46216713522a@gmail.com>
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

When the 8250 driver flushes RX DMA, it pauses the channel and checks
the transfer status before terminating it. Reporting DMA_IN_PROGRESS
causes the completion helper to ignore the partial buffer and leave
rx_running set, preventing the next receive from being submitted.

Report DMA_PAUSED for incomplete cookies on a paused virtual channel,
even if the caller does not request residue. Keep returning DMA_COMPLETE
for completed cookies.

The same helper subtracts the residue from the buffer length to decide
how many bytes to pass to the tty layer. Reporting DMA_PAUSED with zero
residue before the first link is fetched would therefore make an empty
buffer look full.

The current byte counter belongs to the fetched link. On an H616
channel enabled while paused, the link address still pointed to the
first link and the counter read zero. Use the full transfer length
while the first fetch is outstanding. A cyclic chain also points back
to its first link during the last period, so keep using the counter
there.

A submitted cookie can also be waiting for issue_pending(). In that
case vchan_find_desc() misses it because it only scans issued work.
Only read the hardware for the active cookie and check both queues
for the others. Accumulate the length when building the chain so
neither case needs a walk over all its links under the lock.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 44 +++++++++++++++++++++++++++++---------------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 19b0a4f5632b..71761f549de2 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -191,6 +191,7 @@ struct sun6i_desc {
 	struct virt_dma_desc	vd;
 	dma_addr_t		p_lli;
 	struct sun6i_dma_lli	*v_lli;
+	size_t			len;
 	bool			cyclic;
 };
 
@@ -406,6 +407,10 @@ static size_t sun6i_get_chan_size(struct sun6i_pchan *pchan)
 		bytes = readl(pchan->base + DMA_CHAN_CUR_CNT);
 	} while (pos != readl(pchan->base + DMA_CHAN_LLI_ADDR));
 
+	/* Only a cyclic chain can point back to the first LLI after fetch. */
+	if (!txd->cyclic && pos == txd->p_lli)
+		return txd->len;
+
 	if (pos == LLI_LAST_ITEM)
 		return bytes;
 
@@ -425,9 +430,10 @@ static void *sun6i_dma_lli_add(struct sun6i_dma_lli *prev,
 			       dma_addr_t next_phy,
 			       struct sun6i_desc *txd)
 {
-	if ((!prev && !txd) || !next)
+	if (!txd || !next)
 		return NULL;
 
+	txd->len += next->len;
 	if (!prev) {
 		txd->p_lli = next_phy;
 		txd->v_lli = next;
@@ -1069,6 +1075,21 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	return 0;
 }
 
+static size_t sun6i_dma_queued_bytes(struct virt_dma_chan *vc, dma_cookie_t cookie)
+{
+	struct virt_dma_desc *vd;
+
+	vd = vchan_find_desc(vc, cookie);
+	if (vd)
+		return to_sun6i_desc(&vd->tx)->len;
+
+	list_for_each_entry(vd, &vc->desc_submitted, node)
+		if (vd->tx.cookie == cookie)
+			return to_sun6i_desc(&vd->tx)->len;
+
+	return 0;
+}
+
 static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   dma_cookie_t cookie,
 					   struct dma_tx_state *state)
@@ -1076,30 +1097,23 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
-	struct sun6i_dma_lli *lli;
-	struct virt_dma_desc *vd;
 	enum dma_status ret;
 	unsigned long flags;
-	size_t bytes = 0;
+	size_t bytes;
 
 	spin_lock_irqsave(&sdev->lock, flags);
 	spin_lock(&vchan->vc.lock);
 	ret = dma_cookie_status(chan, cookie, state);
+	if (ret == DMA_IN_PROGRESS && vchan->paused)
+		ret = DMA_PAUSED;
 	if (ret == DMA_COMPLETE || !state)
 		goto out;
-	pchan = vchan->phy;
 
-	vd = vchan_find_desc(&vchan->vc, cookie);
-
-	if (vd) {
-		struct sun6i_desc *txd = to_sun6i_desc(&vd->tx);
-		for (lli = txd->v_lli; lli != NULL; lli = lli->v_lli_next)
-			bytes += lli->len;
-	} else if (!pchan || !pchan->desc) {
-		bytes = 0;
-	} else {
+	pchan = vchan->phy;
+	if (pchan && pchan->desc && pchan->desc->vd.tx.cookie == cookie)
 		bytes = sun6i_get_chan_size(pchan);
-	}
+	else
+		bytes = sun6i_dma_queued_bytes(&vchan->vc, cookie);
 
 	dma_set_residue(state, bytes);
 out:

-- 
2.53.0

