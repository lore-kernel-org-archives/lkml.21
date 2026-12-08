Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753446;
	b=qzCnENnM3o5nChGQeCknDe4qowWkzagSu/h9qqD7NBxyvDQoN8G3S1g+bvjc/FelOJfV
	 GXi9daLlZ1im99KtZyElCLu/YT5I8qG3Wc2SLfkA3tz/RxSQjHgtUO+NGm6MwePNjcvXC
	 tVZVVkh4gkYRaKt2lvFmUMNYio4jfe/QhMv4AzdI+lAokJcP1e7XghTg72eFfKZ1/vDXf
	 uCre6ASxisICzw8+dGOrzqmBKBsLbAO++sd3OUJCaC2OOncG+g52A+xXQlbYB9r1YAuf4
	 8Vq/F+iA0S/UYmLJgicQ2b4VkjhktqFM3qFeXyzYpdKbaikV5pRAG4qounsdKJKKRIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=;
	b=LHDOGo3AUz1qphQ4iHl2IKemlZ7eSJIxQMGu4q6jfwgZwHsxkWDEvlWMxQu4WQdZAks0
	 nlf7nv82qTwyJ744x8+3btQHAs21Fve/0MTrOLziAwhvUjvWdgObbbMOlSYv+ybr2ivXA
	 dA6heUO4Isp1Dd+fVG05g4df6Uz8oaEGaf7T8EJARWPglDRcb7ry5nTQzAQVW+iBsbbAu
	 jfaVQJi2woskxkS8jNrpc5K9SGaFCB2ERTltlGvk+z7vD+5bed7xJOXU+NMcq8rhF9jBG
	 cVHb+ncdt5S2ln/NI0R6jdeKjgMEXKDUmIkzMmxsbh4n3Hd2QOGtNhc0If+Z+rbib6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QdCe7j2/";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3D1606A6A7
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3D1606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QdCe7j2/
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so25235e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753444; x=1797358244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=;
        b=QdCe7j2/ml1l+bO1T3/ihYZNJH7nIMU0MG+CdS7du0MW8smZ40Dp9+th8UX2ftU9KE
         VOWzoUbEex2XZxhSfOMEd78e+z14sI7NYqIh2D8AwKuLKtzKkUamLB8PKPCFIC/vvrMW
         otCl/E/agQxxgAMqxT5iXdTs7T9w7e+XKEbqOTM7DZZznC8XdsmppBxyqWyXhRQlFbpv
         m/lEdzqLMJnlUWQ9Hobl54mPbY+Jle/KEhj5xj701KQbF1OGaKVmSFs+OZ5yTB2j84Ot
         q074ubQ+Jq0/2oc1U3va5Mbpix7J4hJ6GoccUsEfUUpx5FIWjuP44bqTWYNQ4gy6/KDe
         SUwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753444; x=1797358244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=;
        b=cg+XSgCZa9ZZ3bALr3ex45gDglXs2dWptYx0aBlUPfqgFdozQRZ53Zr3mYYD1YPg+a
         pUKHGvPC9mtxxns//vphubk64dre9zbRLnq52YTEO3dzgHI0VkbLFXAQnB84f9F35vCr
         rILXusdXHqFYm/ezN9/wUfs5UswYCpC8IxMEZjpp52HL7KDURYR75aakhO7E0hhvQ8H2
         zWt0bLAH2GrL5RhUv6zXK6EFeY2tw3KBL0K6AfPkxP6knizueuE4EQsXIt0jeKYhHQmP
         UdoFw0LW65Z+bxQuQ8T+8yMqQFnywoD/92ysZ1o7NGnWG00swRny8YE2nmcGer1BUIJW
         pfrw==
X-Forwarded-Encrypted: i=1; AL+hErEtv7Kmvr/HzgONLkeD/FjlKlD/+M2UTi4AqEbL2PPMpGHmI0ZjNXDxNK2wpXjdfSjXHNyqpw1F4cNM6sA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UEOzTnp5ozvEKLSLcJ0Hunn0U0o1nq+60kyvWXQVrfO1Nxe32
	U9osWgMbQCicv4XOLq9dGxQSBlkfyDZfuZoyWs3Gf8Nk8Xc4ubu2O4ex
X-Gm-Gg: AZFdTZfDHYwcAYGzvz2vzpYy9OVscc0/p9FnPlriFOVlfvHZHu2+wGL3OlZ2HD36hCt
	8iy/xiioKduSbDPBhzOdB54yheG8jewec2LhRYBh0fTbrRW/2Xn8qCWZrC94ID0CAdzzxYUF28C
	ZYJ/O47cdEjYY66Ix3Yuqlr67DPsFs6VSZWTcG5oqaQqYgNDnvcIdAlr4Qio9EmprPZsZ9Bpgdk
	IkdOWNjFq8ulf3CUtH7tBG0A9aDhvOY3ygfEPCWU9drfqquG5p2TiJwl+61Jz6+ipeybzjHIsYU
	X9EjZ6OvxEkGxC2xPYMq+MtUpYeq4xYqEdhnJ9YbyNDEJGIasNLlwsIs9ANAKWG26kCoc2yX8uF
	hqOt3f3Vq+le3l/itfLd7rYXGiqinCwwYPeZ+7YrxwsmWP6CG8odE4uF+L1QhHpH2PA/Ikvq+M5
	cAec99IgOBQfLT7yVlrt4aw4/oBIcxTvwVvWBU+kw3j7hGU95Uv2Lz8mGTh3jC0FaU/Jg3gXr3u
	gjjr9Y62oz5eJmMP0dNH//O0ubxjvFapEI9IAJ24tKmDJV9gOEeK8IYjK5XpIKABRLoVYIfknoe
	JyxghyDKHqyqF2Je/hBViOqX0uWkbSB5Jld6
X-Received: by 2002:a05:600c:630f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc0ed114femr3090635e9.14.1796753444349;
        Tue, 08 Dec 2026 10:10:44 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:43 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v4 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Tue,  8 Dec 2026 19:10:36 +0100
Message-ID: <20261208181036.1795541-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

A DMA write whose byte is not acknowledged gets no DMA request, so it
waits DMA_TIMEOUT (1 s) and fails with -ETIMEDOUT, where the interrupt
driven write fails with -ENXIO. Let the interrupt end the wait on a NACK
while the DMA runs, and check the acknowledge of the last DMA byte
before the final byte is sent.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..59aa9240eee5 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -480,6 +480,9 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 	if (!wait_for_completion_timeout(&dma->cmd_complete,
 					 msecs_to_jiffies(DMA_TIMEOUT)))
 		result = -ETIMEDOUT;
+	else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV &&
+		 (i2c_imx->i2csr & I2SR_RXAK))
+		result = -ENXIO;
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1112,7 +1115,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1123,6 +1127,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	switch (i2c_imx->state) {
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1190,7 +1197,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		}
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1248,6 +1255,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 		schedule();
 	}
 
+	if (temp & I2SR_RXAK)
+		return -ENXIO;
+
 	temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 	temp &= ~I2CR_DMAEN;
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
-- 
2.56.0

