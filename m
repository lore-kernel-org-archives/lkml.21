Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665005;
	b=dCMoGoByjQM440cTKG3QjkUdh3SFzCPNkH8onGHIlLLGgsou6qdsFslPtZja2UBQp0Mn
	 YXqNTQj1YHSC+MifpoHNVy9Y31Y2tMOQKmgvJre0neDflgbR/Jzo/jLW9o8SEjP5guKVX
	 DQI/iTCtHlBDwuuYWYn7mA+mbLdtQW2k2BP+ElzYvxisuf5O21ced/mK1IhQdlVCFMgM6
	 wknBhF69//bk/rpHngnJCytBLW6izRZElD2+QcIfHeeuapbXFyFi+ZZ3XPVpzAi2CrkXA
	 g+9Ajv6v51jD9293fbsd90wRo1BDFRqwwruU2mhkYGyI7a3gvu0SjyvwQzr74KBcaow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
	b=LLGfeXk5keeLuJiaPgjr2fH1mcWnWetFypm+i65+HRJIuBGP8q1fqrLjUmMQyO2suCUy
	 MoPX3nnf7MeJvuIkNeg8LrAwkpMxjQwGEqV3mYv1lrMAcecD2Iefoh65JYqWcYAE10xl6
	 KSYF50QBeogWESqXK0ZAuhsfkGoRjBmVsDc9Fn7qUQ5tnaT+mYK8+cIWfgJJPHOXKgd+V
	 ILBIAqRw0NFVxmpu522MlpwFDl8S80siVxsbM9Hk3q0gt0g9EXAkIZY+xvYeA5zn455EJ
	 KH6cb6vpNIJvC0/vK8Scr9UgWPZbLk0Yl7WGjHuTPsROLgdgRbhO7V1GurLfFl5RXLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dEau8NYb;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C83606A68E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C83606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dEau8NYb
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86649c36fa0so446132a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665004; x=1798269804; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=dEau8NYb9IUWh2B2JXJqpjLlbH8qVba6I8tm5MRbQovS/c3Q2ByRYYYRvlGIpcpUhI
         eCwY1QwuJBZWjWDoXfNhqXDWkohibic086u1bydf/Ki6kWJYW5JySgU0Bi1hJMuNRT7J
         pTLjJiM++JMICPPrkxbw1r6vpIy8gXuzvpOF3scKuxEvF1FfSp4VYik8N3sU0nvWyFAi
         yiayVu2gkFIidh8DFKw/uFRzhxzcUbkEKRQZyEjj3oajbBN5zt+dXi0w7FCY8PrXfIjk
         dF/E84PyH/cjfyYv/qhsjVrdoZa04kzWKBPVm0F0M5TS+m4vKBK5mgqVKxWXAtnCNDKV
         CtkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665004; x=1798269804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=qQmRycnY9yd+SHIYm8pgDYQeiQKKFWfTRdWGgiStiMK2Mx3Wu7ny6TJ+KxZQqXIC0F
         0ApKwNG0MVx+YyJ/FUDXR/8wCNC6PjeYitKbl/kgj13jNO24U27iVxlUwnn3dOX4vN3F
         xtj/WzVSyscyN8xa97QtMjcWexiPKkpvi9r4iIaHQTNmqQpVowAbsFaMVjlj871IC8KM
         6mGiTUGgEi6974fEhtZS9UVXgwzMkqpYMS2oebgGJ3QfreF2LGvP+4jW2EQVI0gJyXA1
         9e8OK5No0ZUcvKnIjEaodZd77NH9CMtTL+DVmtxp0Cm4eitt90SC2Ak4fyBTldKGoHzP
         3xhA==
X-Forwarded-Encrypted: i=1; AL+hErHPl/pOoZYu+xMO5YZb9V3+MTSPIqsK0XkON1IP5E9FKpnavUIZhgk8agH7ROX5M096EAZI/pVkr+/+YMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF91SP5XVB61/LT48yA0gAVM2LnLA7mDgNZXeO9CQ2DJeC3z6m
	TE9JmrIZXOUFozfLZfLtkFOJ6n8le86JS2Ck8h3Bqn+JI4RUtnUsvVXf
X-Gm-Gg: AZFdTZcW3U6JMNiKGzHFc3x/euWZXZWHG9ilywp8sjA577JRFGUDHLH6HMtwuq3ak7p
	JAKN3xVcnyOext7vnQHG19E4yq6J+0RizYBMwV4rWzrRUMLgxbOsKtBDTSx9CZaLn103MNbJowf
	R2HT79HTpLX8noOct1NV1rUNmYAQ7ka6Da2Fy0Kh3dAEYLNuIp1/i5N4INQQeFYwH/JZMYLXCO7
	3hl6XADJq5JuwWQfqrDjUfV1o+EHYirHu6ddUjqsuGF4diivuxC8DdCipC11+zkx/wlXwZatfWL
	FxXe+fWjayCdiPrh/dWEIcIxoQAAkMZg00B9t5ErITCEj+3xbIi2JkzuyQi2s7aEbsdINMAxGkL
	I9zcFEEyB9pVcYmIb1uDM9Yrgo7+1jvFcGwt+zOZEXoDEbzHebolVANPP3d8QUu87nwBIoAAP13
	FxOxtj7m6tmrkxnA7BFfSnQYDPeWbUhtGARkT+5/W12qaKL2PKZGUehZjsiWmTf84DyPfV0sD1b
	u9wvBWky6xwDOXxz3eIz+vc0TRkYQ/M/Qc2OBmumX2O4AFzyT1qdw5cfuC7onHAjAtFZvG7iF5W
	W3av3finRtipghO+Q+jqmU1sPSXkTm+WrPbGUWDzO4Gj43k8jMVmhDFW0G3GMBP/TbAZ/W+2d7+
	c47PnwcH42fPjkMn1u/wK/dYujVRCwIz/rr0Ab6tKntdTWUDHc7CrwRNp/2B6C/WZf+DGnuef1/
	oDsypKRLakHLa/f5ZiMPvnluBovGhbp4XStyrys13dFedAI6oVvWDDHn1/kg0/Ox/rx8oEnmhgs
	WY=
X-Received: by 2002:a9d:6166:0:b0:864:46e2:1a3d with SMTP id 46e09a7af769-86647a3850amr1466532a34.26.1797665003915;
        Fri, 18 Dec 2026 23:23:23 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:11 -0700
Subject: [PATCH v5 6/8] dmaengine: sun4i: retain cyclic descriptors until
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-6-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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

