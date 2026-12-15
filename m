Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359397;
	b=TfMEFkZBGPk0hP/bXm27VVmy5t0fHYI4y+JBbqo1fOoRX9h5lXvuUKR9ZhCiihYEgsEA
	 2dHT2FS3MpzWrxjXmcSRjh0vr1hKsjKmrtbNyzqqGaEQxlk20SAJ1QfzQC/0EZ9VPWDa8
	 8L1oe/tiFsjV5/lo3hgFbNM3AX5JT2y9rikmWhpDAqWj6ywBZ8ulUm8H5aw/owIlxrnLW
	 HHTdJSbZlbsjkLaP76McDzZJqRXFFQ36V+Xkn0NY/WEkp9qDswjvC4NV8t5+VHUvg/8ju
	 aXOebRQKx2LpqdmBSGOycowYbzDFGuDmhvQSrZd8AUtaYE8IXzFlOqw69tWz0PM8AkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=;
	b=0cOgjKfbzaRDOwlq2oekjihPUYAgLsrIg4ISnVEv999GcL7nrEcDAXULCYsRKbH97TzR
	 Y+mc0TXKy0DlV8xPcULKZYdVNs9MdIUgzk3fJpnDQ/Zys4f/JJwY5a7qKwVH2G669Kyyz
	 7XjyzZLZndNIIPibzkfQfxuZGuaSEloeievx0i0YywID0Fppok+xEbPqmeNYhKbMe4zYD
	 zDpVgiaq2DMXEgeN6ZtaQgPh2FSlU2+oSTxxPUo4IHP0YWzPDwZUW8UlI+hrWjlXu6C2c
	 X6lPgYBY4bko9RVgmYxldhoUuSDdO6oKRywHCYjpne+nso3Q0H/f+nVfxxcoGMY0KGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTGMttvr;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B70606A334
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B70606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTGMttvr
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so875122f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359395; x=1797964195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=;
        b=HTGMttvrXZ6Ub2q1Zhr8P3zDtnYOuHGd4wyFl26EEceGcK2+9ZLjuc+qb+Hq2qVgeJ
         PAg1iynhkU+vKo6tU8pwZAbBZSJytSkVJallGXBSaq96BzOf7WtMCa2C2bgudeQz2n7b
         SQSvEwsjNpOCA7HMb0bPHO9hLlZVXjar1rRPngVplEhdvN+ZThqPTcY31mMBBz3+xRDM
         FeOlSd0/GA47QnCGnI89rDe9ylBsCzxBDbQGz473W/Bjw2tS3NWVr0IvKYuCG3a+SrVw
         IKrX6iw1nILSy8gjFD3sP8Twce8I7mV8ttbEZzbLOm7JzmnPQJGXB4YmXmcB2DDlo0+r
         ESCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359395; x=1797964195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=;
        b=JXdOVhzuiZBerTQPviqZf/bubEUR2TAEx0iMd5PqVDpl8no2xQbjl9Mw4BuBGbRqbf
         qGivhJUly047gIn4AuXh9NtxxjNeveaW/5xUZ0Rv+otaAG9/qsuS8/G//M6kgGzW7iz8
         z7xioKmBY9mYFrhbteEfuKcammOcz8DQhRzCWwlmNI9CuYSadIrcEnEgT9KGtl+om6fj
         cf40tkuboF0kXuTVPxTM7JJgEyHMR9FGj8IESMWFBin2Xpy4ZTcXPpRIs0SK/UPpd+Kg
         BhfQvM1PVKi2JvIt0tHwjqek2sFUXn79lNE1YWTRqDh7VKHLBRE1aqUWjwfiidOtTHmP
         713A==
X-Forwarded-Encrypted: i=1; AL+hErH3EDcC20im4gLSc/gzJLoaiRAsJxLtibKUDq8egA1bBFRHw5vArvPkt0TY/leN1TPQ5h58iPC53WjrSMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCzg9AB8IcWiuMw8ocXXTf5V8XS+oPb8NSyTQus7yAICBgxutm
	Ehm5MMAJCdbi9/PwRmNdhwOBd/BDen4CfOWrYBT/qknT99gvMqfJzIwv
X-Gm-Gg: AZFdTZeWwC1ySKx8jCPwi87bUd5hLM6CUGiBJDtZOIWh+0qFDIDCyA3Q5DTTR3lzVJV
	oZZwO4hqEiBiFeAdnc6GCB6dkkbSD5L00bhmDoyjCJpUioDT9q40MMa/zIrW5g3NR6wdiDu1h93
	GpsTMst05i9xt5tkUL0SNiNXuWyVZ+pPEU6hjJ+pcj9HQj3oqLzF1+tfMXJM2adlPwpzy2O8cMI
	dj66X8/DTCm3Mbitl76raPss2T0qyNyHgaKijLKBCJ8l860UUHIpHo7nBCQs7z6kxZaxklXXzqE
	YAMAvS6hgPYLNxQvY2yU8omxY6P2LUSiT7OXr3rLpfqtK8OOF3r0tO6FbQX2dvOvZcvTU5AqqMH
	cwq2BF1rHo65X9sQNHcdrRGXYg8156aOE8NwJC9NChNmeVTxjbrtj+1Ri0AeMtB/chf4jmKcBxL
	JpJiorbYoxnzITBRTeSDpw1P1ySwXu3GgFfBLNS/DYpNn+5d4GAdWKnaKWM8Se7g0pOo8LIKVvT
	UYRjKS34EM7SJI2k9pd+og+So394P0vMQmunh1iGBT2zNjChxCjle+xC7VlCGzyZxL7uGMG2tJS
	YdtXiMVmruEfqo4pJ5uUmye6cK21PMfI5Is=
X-Received: by 2002:a05:6000:40c7:b0:48f:bb92:c5a7 with SMTP id ffacd0b85a97d-4ea5d09630bmr122500f8f.9.1797359395463;
        Tue, 15 Dec 2026 10:29:55 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm119337f8f.32.2026.12.15.10.29.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:29:55 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v5 1/2] i2c: imx: wait for the interrupt handler when a transfer stops
Date: Tue, 15 Dec 2026 19:29:51 +0100
Message-ID: <20261215182952.2883404-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215182952.2883404-1-mehmet.fide@gmail.com>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com>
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

An interrupt handler that runs late, as a thread or on another CPU, can
set i2c_imx->i2csr after the next transfer has cleared it. Wait for it
when a non-atomic transfer stops.

Fixes: ddee1e5c8c39 ("i2c: imx: do not carry the interrupt status over to the next transfer")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..ae2ff8689435 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -240,6 +240,7 @@ struct imx_i2c_struct {
 	struct clk		*clk;
 	struct notifier_block	clk_change_nb;
 	void __iomem		*base;
+	int			irq;
 	wait_queue_head_t	queue;
 	unsigned long		i2csr;
 	unsigned int		disable_delay;
@@ -769,6 +770,9 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
 	/* Disable I2C controller */
 	temp = i2c_imx->hwdata->i2cr_ien_opcode ^ I2CR_IEN;
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
+
+	if (!atomic)
+		synchronize_irq(i2c_imx->irq);
 }
 
 /*
@@ -1848,6 +1852,7 @@ static int i2c_imx_probe(struct platform_device *pdev)
 	if (!i2c_imx)
 		return -ENOMEM;
 
+	i2c_imx->irq = irq;
 	spin_lock_init(&i2c_imx->slave_lock);
 	hrtimer_setup(&i2c_imx->slave_timer, i2c_imx_slave_timeout, CLOCK_MONOTONIC,
 		      HRTIMER_MODE_ABS);
-- 
2.56.0

