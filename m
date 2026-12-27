Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394504;
	b=nJty9rGcsXeZ+orTEBDPjvQVFRU3t1OP1zk+/RBdaONYlIHtVnCrs8Ufo2aKpW+QmLml
	 qwrbEVog2CX6LMh4W7D+tZcoZAeZbxpFMcqHri41MlEWfGR4p/6HSp6vxjNUbz7W4ryTk
	 ceI+ixi9pjG//p7YOSe5xUsHnvWxVlTOSgCDZQgDqwM4jsxQnHS1tvebsNJYq0qq+wH0v
	 6GL/BPPwEuvvOq5GDHjdR1STZSiQTj6A1bGZfarZm+t/C5bobbep22j+FyQP0SsohIn8Y
	 azLyELfdzQ5c/+VryPc+LF84dTzss6NLJKPTH6aNj7pqAfkgufcyrteoKKfaD6MEN+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
	b=aYfUJ7lm/WqsAUZnTvjvMpkAFPwkKcjyHDs6JcoTAvHkFmA0ha2xhDCSP5UuE/zp6h/s
	 0qRSA9BbrHpizIOjkhVxXz1HhZGz2uOMMd2cZt+H7Fw3lybcb34REBCzIRylxukNCH9AO
	 JLg1vQq7abNW4Sr3GRTUiaqX38THnY7yNGxJk3LiWML9H8Ibf4e/8QU0FhytHwoIu+AbX
	 +RWkES/zbYf2n8xFEZJFr4XsLfbOS22tOAC4VN45wK2Osk4YQl3gfSqQz45c3GnHONwYp
	 2T1Akvj42R5ObtJSfC5Spy0Y1pQqH2lff1KlZHXVEV6QZQqYZRRV+pAekZlhJNqWGJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fi2VS/FC";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA37D606A327
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA37D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fi2VS/FC
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2540181f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394502; x=1798999302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=fi2VS/FCMFP1bKAsi35fYbfpDtMc/W0j7IRK1opH4XWfyb3TBbWlAEzadwLtwNVyM8
         3IrRvm0fIfPO9Q9Phc+v9mrIZYOfxiW5ikYx/onvfgW366xHSnMd25k+XDbWuT475qJk
         VfKr00WEJlAbTzVuapT29t1b7bEIrpRNvIe1aIvCHiRjzpUFjhALqtf7ZwEbMwwypyGp
         XZ9jGERQ4TwZVo8ag0YgEeFhw8hHS2SmxLviOO/R3/KgiBQJmu8MtOwP8+oMluDlM7vU
         kq+znmehxU1P4qc2M8bNkG8B+M217AZtguogGoNyDI6SG02sfr6Ps8h8tpOb80FIvcmQ
         TZ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394502; x=1798999302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=ZOFo11YNFo6QqQKEV1dG7iyLH/TyFyZS4+UeFo3VFkUtSIHSjQ15i+J0kI8sfchEO7
         Ybpb8tl/qtlQhkx9JMEDorhS26R6BI+s1j5jZbmsdW23Ah9qlF6y8zn42zGwsS7iy4Qk
         a56PEb9cJFQkutFoNJ9ueDNyRCaArk6UdxUJvzWzP73fs4y18qwXhTnFtB+nFYD9zP1x
         QqEF7SwcYDahze2lWviBFRwhBrAMJhvL/Jq30iHohtU/qeDqbSnDiu1oOjyyXylLeA8i
         NQY0o1JLZJgIQU604qk09K3vfzvhkur53CJc0n0GIVi4bE1HW+97R+nDn+XiKIJz6fs5
         MfJQ==
X-Forwarded-Encrypted: i=1; AL+hErHBDbNWxJtBQxgs9qVnSr8HucZggqQ6RfWC57MAZNdTfmtBa6i7hpHUrd7uYZO+RWD1zXgrzekvvgXybDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1uiDh3V2exhfjBlXQIUDBxXl8t6wFLwLajXiTQ0sPKvL8Pm4h
	7taD9vtdiD5u8ZBqCGf+WN1YthtvOCjIwx7Z6JbvDF7b8+2PN8jUrpTpiUqR2HDR
X-Gm-Gg: AZFdTZeNtg0TwynfeVRBQaodtGabpMzYQE70R+CHPDggC9KQGKF5Zewosc+cA6sMTnI
	6BgRbOlziiSiwyFNPIbr13ralYaY7JheprjFeXsofS4IatYRGXYfR4T81KGZVnW7A/hYrpck1Ay
	vx84G6/U3bJrQo2Ahwc8lOO4n+k0oOz5cxmoPtVCctyw8XqvNWkWu5n9k2s8mdDNa/j8O/APWCT
	9AtVYCG8gRo7BYolqmF+3+7niEte738qjlhcSH4gvCHasPC7vQdlSkZzAAeEqpRpAAhPIb0UCOp
	p+xUuZyHYw3JGFBPKKaSxKpDDKVDryGXOtvSoJltg7lzTbYZLzPRy/8JpsjV56d9zkj8csWsqPt
	4ny28B0m/+c8mIfABl4o7AkeD9BeUDQ8MsyYhqSZqH+60Au+/7HkMqYtLbmMwkVFML8QbweyEvD
	2sByJmTsH1+BMOplYx/8FiLyUfbeUL6n5tnAH5NOsobx1cY+SGMk/505iVi73B40kHkHb5tgOtE
	a1ONnnWYiYnBc65dnJozQMEX2ZhTNsu5CtwDrrGkS5JKafq+srymAx7IDS8RY0Ef3T3a/Ry7bu7
	UZrJJqyOPhHKZHHwpxWgSByPDwc7QY6NxPfsT4BGoSBA7die2zPO9SQwWarF8rrZxSQPFKRWtLt
	u7g==
X-Received: by 2002:a05:6000:1845:b0:4f1:4df7:5270 with SMTP id ffacd0b85a97d-4f14df752f4mr18695909f8f.32.1798394502087;
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm36512791f8f.13.2026.12.27.10.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:41 -0800 (PST)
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
Subject: [PATCH v9 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Sun, 27 Dec 2026 19:01:38 +0100
Message-ID: <20261227180139.1786983-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261227180139.1786983-1-mehmet.fide@gmail.com>
References: <20261227180139.1786983-1-mehmet.fide@gmail.com>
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
set i2c_imx->i2csr after the next transfer has cleared it. That transfer
then finds IIF set and returns before its byte is sent.

End a transfer under the handler's lock, with the interrupt disabled and
cleared and the controller marked idle, so that a late handler does
nothing.

Fixes: aa11e38ce6fe ("i2c: iMX/MXC support")
Cc: stable@vger.kernel.org # v6.13+
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 60 ++++++++++++++++++++++++++----------
 1 file changed, 43 insertions(+), 17 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..d541c4e4f7cb 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -225,6 +225,7 @@ struct imx_i2c_dma {
 };
 
 enum imx_i2c_state {
+	IMX_I2C_STATE_IDLE,
 	IMX_I2C_STATE_DONE,
 	IMX_I2C_STATE_FAILED,
 	IMX_I2C_STATE_WRITE,
@@ -262,7 +263,7 @@ struct imx_i2c_struct {
 
 	bool			multi_master;
 
-	/* For checking slave events. */
+	/* For slave events, the interrupt handler and the end of a transfer. */
 	spinlock_t     slave_lock;
 	struct hrtimer slave_timer;
 };
@@ -737,23 +738,46 @@ static int i2c_imx_start(struct imx_i2c_struct *i2c_imx, bool atomic)
 		temp &= ~I2CR_IIEN; /* Disable interrupt */
 
 	temp &= ~I2CR_DMAEN;
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
 	return result;
 }
 
-static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
+static void i2c_imx_end_xfer(struct imx_i2c_struct *i2c_imx)
 {
-	unsigned int temp = 0;
+	unsigned int temp;
 
+	temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 	if (!i2c_imx->stopped) {
 		/* Stop I2C transaction */
-		temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 		if (!(temp & I2CR_MSTA))
 			i2c_imx->stopped = 1;
 		temp &= ~(I2CR_MSTA | I2CR_MTX);
 		if (i2c_imx->dma)
 			temp &= ~I2CR_DMAEN;
-		imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
+	}
+	temp &= ~I2CR_IIEN;
+	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
+	i2c_imx->state = IMX_I2C_STATE_IDLE;
+}
+
+static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
+{
+	unsigned int temp = 0;
+
+	if (atomic) {
+		i2c_imx_end_xfer(i2c_imx);
+	} else {
+		/*
+		 * The interrupt handler runs under this lock: from here on it
+		 * finds the interrupt of this transfer disabled and cleared
+		 * and an idle controller. i2c_imx_slave_init() enables the
+		 * interrupt again for a registered slave. An atomic transfer
+		 * has its interrupt disabled and needs no lock.
+		 */
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx_end_xfer(i2c_imx);
 	}
 	if (is_imx1_i2c(i2c_imx)) {
 		/*
@@ -1121,6 +1145,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	 * the ISR, SMBus devices may timeout, leading to a bus error.
 	 */
 	switch (i2c_imx->state) {
+	case IMX_I2C_STATE_IDLE:
+		break;
+
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
 		wake_up(&i2c_imx->queue);
@@ -1172,22 +1199,21 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 	struct imx_i2c_struct *i2c_imx = dev_id;
 	unsigned int ctl, status;
 
-	scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock) {
-		status = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
-		ctl = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
+	guard(spinlock_irqsave)(&i2c_imx->slave_lock);
 
-		if (!(status & I2SR_IIF))
-			return IRQ_NONE;
+	status = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
+	ctl = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 
-		i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
+	if (!(status & I2SR_IIF))
+		return IRQ_NONE;
 
-		if (i2c_imx->slave) {
-			if (!(ctl & I2CR_MSTA))
-				return i2c_imx_slave_handle(i2c_imx,
-							    status, ctl);
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
 
-			i2c_imx_slave_finish_op(i2c_imx);
-		}
+	if (i2c_imx->slave) {
+		if (!(ctl & I2CR_MSTA))
+			return i2c_imx_slave_handle(i2c_imx, status, ctl);
+
+		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
 	return i2c_imx_master_isr(i2c_imx, status);
-- 
2.56.0

