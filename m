Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375358;
	b=egUhpLuM/jrk4/Y074vc9dPSLrUouktHaEt1+26x7DdoNkqceKS9WujCTuWFRW++AG/W
	 IOB7MIuLeiKT76t4krixd+BzJFxpWk2t6FFBMb5RxK+TjNNC9ZIxAWhqEJep+jY+uxlkf
	 GFpkO58WK2yZGMApZ8/8EK+pscid4u4aPQNQEGg8If1v6F/oY7T/MPw7CLFWGMgWWrfF2
	 GEQx2Krt8+/R8S6S0HAeugJFU5oJiROPNXPT+eU+mJlWKXaziktw3b0i41RaxdEz79iBQ
	 vJsk7efIEeoSJIGWgh4rneclthR0KuQxUz0a2I1TjZV5jt4QCkQFgKwQQ+FujIEis8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
	b=Md+POxljx8Pgv8x8siE8o3zGTvU7gmH2uQSw7C1G7+okOp4/+sMNXMwdIvLa3gxxTewa
	 r0NOZDLcs2xYh9lT4R0rqMCwu3vL1oEZYEGa42HoXTsr+Ud1uJrjmBsbm49lo5Xp3Rgzu
	 DbGuOhzSojxg2UW0P8hIQTDPZkLPC44n4a2CsGr7/khfHRBNDisONyoymzq1J/7PHw9OU
	 kpMVZf+C+J1VOUYxHLPvfBe3RRwKT3MpxOQApDmsk2/P44pGMQFIYBOCUDNvE+5rxbIFG
	 TgYf7Ksh/H4heis3HXSFOfHF65L22HS4AMafiju3KHQNJt8/7Sgb5FWGvfitRqz6uVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgfvkiiC;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1BF606A689
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A1BF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgfvkiiC
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4b28d7c729fso844366b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375357; x=1797980157; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=BgfvkiiC/o9j1VD+EzWPHgXW+W0VcPcDfosJH/w3gB9uEuOSKIpYdsQ2zpdSjIr6RH
         93aUOX3BLO8KU5LsLa7eNqkyQtCwzbLUwwp3x1m3C6jGggp3o562n2rq6kgAhvjhkTPO
         S+yIMdV1NFuw9krQO+HzwzHRA/hzOdW76+uRi1XciDMfVe0OOcl/4pIlrid/GnJA1CKb
         mh0Xr2DCs808eA0O+bp1/HG3gQT7znWiLlxCk9VLISLG8mCwGkG1LXSb4P5apz8DNRZs
         JreRlvrbavV3jEYLDZw5rpreA708Lik5oaNgtlHinEzJpM9INMFlEN2dfUNj4J2shB1r
         Jq9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375357; x=1797980157;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=tfzKwaYLQZNxvo4magQGq6zg8lyzXufAgwAe9bZfbMJJWGLW/USmqrSmMFsZ22zrjE
         7S70kMqZZP6ZXj2EGsLJs1QYUGgyABpkyFZ06TJH5L2T3LQLQGgMEaCznC1jWQMlFTtj
         uXl/p/+2u0kso+9+m4kd8P8rdhDwZ+ZkjFK/ITe4FzOcgFIBhhSSNhJ+j8TbmDLX0RfL
         xcogogIV6ITLfc2CF0t5BWCkC5n+HXFbFhTq6RykjRde11hbC31VWdOXRd2vhMWRPSz9
         Xw/i2UrAR345NGX+gfCr7I9wwDn3EPf9pNwEwEIeitYQjH5gf+CK4uGTaHX9w8WfDR7z
         nnaA==
X-Forwarded-Encrypted: i=1; AL+hErGTZvAggN7d8KKyitTCY4Bz/0SdH/CbistndN3f6hAE8PrCnXGSEUX8e9ycUhoIUtbtq9nEYyDLogNDHkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1wDy86yV63B4e9ya1uCqdaCF98lL/7Tzpa1LB0YH+Tif90JcO
	9pVHPtQMOkQVA3uxaJCEuazxnlOCOSmNe0b+i1bfJIFiFas0Fw57jXX+
X-Gm-Gg: AZFdTZcRvDbqYNlgLfQSnPtn4KXriMUl1zSPMviTEyyvCHp2uDHulSnMOMrojbo/2Zo
	q5N31p9rsvgrh6KeTd4J99rPciAmZOe+liS3KSYFv/P8uE+fT5jAqI3BzH1217XhwFrHFu2snUu
	GrrbO9XhRfTxhi3+F7SFqROWWIpdXrChP2HISc3vJ6cIS7D+EPjxzV0daZDkDzYpFdjlOcHDns8
	krib9Xj58f17SL6tT7HRFOXMrqPNRZzbmRPV2qHLIpUsJkk0WgtXVvaUvc5tvqphTnxEE3B0ZNk
	MUKQxz0s0A3ovlsxUNepFWD2yjDMHxjeQitJwsj+Qg3sENajU7novlssOBbzB5XFnBJngqAPMND
	Za9lVpTCyk8cyfoVv0cXdoi3UXP0zfMjwH2fYk1slOauYTPpVNZyq1UFrkghdYb5Q3SH5Kn/OBa
	z+L19+a+TawXNhkWl62vlR3TVtGEwwVhVXXOo7x3/YyBd5JNb091IpX9zYIbml55y34WArYe6ka
	fKdf3yB+WzgSstPPZDQGFcMWvblsFNFlM1ExWYo7dLlhytKk6AWrMAhC2AWT5ASkDsV75zdLGfF
	DWr9D4QNiRW2ue142x6ATlXPQKtFoBxinztC4s85rRASsdUzBj3wwNAiVopcmU3SQJJcTrxhhXy
	0QaFzUxGmJx+wNWxl5C+ke6QGbT4nqxIaJ6JVGetwhkuVs3iiD1/MEOfDCKAh8gjqVhffZgEw0v
	ZT9lerU1ySt0xWXFUHJzNnphCmPILsbruDnDq4/A06ZoNxCDKqRfn/lD1oOcYJ0dLEKjIaYr9EX
	XRH
X-Received: by 2002:a05:6808:319b:b0:53a:ff9f:4d84 with SMTP id 5614622812f47-5824232d982mr277591b6e.2.1797375357286;
        Tue, 15 Dec 2026 14:55:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:45 -0700
Subject: [PATCH v4 6/8] dmaengine: sun4i: retain cyclic descriptors until
 callbacks drain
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-6-e71a5e5a8994@gmail.com>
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

Terminating a cyclic transfer can free its descriptor while the
virt-dma tasklet still needs it. The tasklet may have a callback
pending in vc->cyclic or have already picked it up and dropped the
channel lock. Clients also have no device_synchronize callback to
wait for callbacks before releasing their own resources.

Use vchan_terminate_engine_owned_descriptors() to cancel the pending
cyclic callback and retain the active cyclic descriptor until callbacks
drain. Reclaim other engine-owned descriptors immediately, so repeated
non-cyclic aborts do not accumulate them. Leave prepared descriptors
with the client. A non-cyclic callback already running owns its
descriptor on the tasklet's private list.

The IRQ handler checks ownership under the same lock that termination
uses to detach the transfer. Once detached, the transfer cannot queue
another callback. Drain the tasklet in device_synchronize so that
termination itself remains usable in atomic context and from a callback.

On final release, dma_chan_put() calls dmaengine_synchronize() while
holding dma_list_mutex. Waiting for the tasklet can delay requests
and releases on unrelated controllers, but the core must not free
channel resources while a callback can still use them.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index d811feb5dd39..8363ecd04ba8 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -295,6 +295,13 @@ static int convert_buswidth(enum dma_slave_buswidth addr_width)
 	return (addr_width >> 1);
 }
 
+static void sun4i_dma_synchronize(struct dma_chan *chan)
+{
+	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+
+	vchan_synchronize(&vchan->vc);
+}
+
 static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
@@ -973,12 +980,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
-	LIST_HEAD(head);
 	unsigned long flags;
+	LIST_HEAD(head);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 	pchan = vchan->pchan;
+	if (pchan && vchan->contract->is_cyclic)
+		retained = &vchan->contract->vd;
 
 	/*
 	 * Clearing the configuration register will halt the pchan. Interrupts
@@ -998,9 +1008,9 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan->pchan = NULL;
 	vchan->contract = NULL;
 
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* A tasklet may already be using the active cyclic descriptor. */
+	vchan_terminate_engine_owned_descriptors(&vchan->vc, retained, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
 	return 0;
@@ -1287,6 +1297,7 @@ static int sun4i_dma_probe(struct platform_device *pdev)
 	priv->slave.device_prep_dma_cyclic	= sun4i_dma_prep_dma_cyclic;
 	priv->slave.device_config		= sun4i_dma_config;
 	priv->slave.device_terminate_all	= sun4i_dma_terminate_all;
+	priv->slave.device_synchronize	= sun4i_dma_synchronize;
 	priv->slave.copy_align			= 2;
 	priv->slave.src_addr_widths		= BIT(DMA_SLAVE_BUSWIDTH_1_BYTE) |
 						  BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) |

-- 
2.53.0

