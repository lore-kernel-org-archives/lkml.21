Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302158;
	b=IPJFQ3WWSqixqdOXVkXBJPHCdGsxAIflfHtXlEaYyFM+okik9VsDChKIMOSgfv63QNXI
	 e6jaJSGIGmTolEX3wvnI40ZirinRS6jeJvQpYR94D/sCe246XxrNES4GQiFH+FHD112I1
	 rmlYawAG5pABm6Z07HcQZqwFPiHmtJeWCdHFc0Bsbq6sY5jJBxeEv1q9AlKkS86enJ76U
	 ud0TXU+jMhtm3UQXBaqZ5xSAU2/fZSaVFaoNJNDSoZb4SFx5KrmwPBYZxl3lKj2pfSMKV
	 Ayj5GRjfU3tqypBvChBIeN8kghDUPicFDciNbWuExvTt+LMHCn2MgGqlcDTZGmkelDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
	b=l3+TvlwLdfawXOjx6oyOoEu6AZHChOHtQu5HjSmnSOwijHfZC1QiF99oJCYYZ8kaqdxm
	 AzhDz5VnVzC5oRurihw8KUfNG/XmMAv0MMRVq57bLeVbunu0tvcGRhRnSD20ZHY7wjvAS
	 9x8jKkUm3tawfQ7qvoL5FDotOWqJkHbFe+gGD2RLxc5CoyUWxWMbKGb74ycoCnAq3gNQ6
	 /vspZXr0oe0vp0FTswS1D3D/FQRD1EicHYIEHefunNcICHJLLm1/L0d6kriXUDSryKhbC
	 6D9AUogINvAHLxiuXVcMAl0BYj2Tzl8G4he6EyvgUHCM8ouE4QK63pM85i4sPEDsz1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MzpTuoMz;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE910606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE910606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MzpTuoMz
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so21676005e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302156; x=1798906956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=MzpTuoMzveSllXQVZXIHKTRhLzj1nD3OGjAjQauWGCLe/RH3Wovgg30y2k+yvjhieN
         I4UWEtWZd0LUfep/zY3EbgFMBNch2ZW5Wy9Pd6e4yRMBIerQIuisVtdBfRjEmSbTTirp
         1cio8iJzJLnKege4pt3J4gCA3/QpwjB8hK6rKugqTJF7inbUGKOTR0YIMB241tnf6OZE
         +LxAYoqm+diHKxMfpwi65/cnYMTuOces2yU3uKgpTcbyaalOgyBG/9SUPpOjboGFJn+J
         mphTA/idhKSLrAkTeU6hUMhoY/c/tSLDk4Ri6mwYSLOx/FPvPQ6HGHshShDZZwlZd0VE
         pdCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302156; x=1798906956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=njIBgaEUprWKy5H1YKfOWG1kdmnwggQd8vtoyYkBJT1T0IPggItY8gkCJLJS4GvVbp
         DwXnhgjpYoqMdYclUZI2E21JS7pjE+vO1y+9wH7o3XEXLxC0HDnfmbLkm3A7t+QgpgT2
         fAt/ij95v67UTO8k1JaPwLx7byGcwxtHpcHdbqJPCvDZB3F0khKChf0oefYkRPjCsPzp
         KD/PgAHCaDQ2NqpX7c6JRnt6tnfYjUhZwi7RvHPOjDt3d5/2wpF+JnEk4OU3rxA8JdLu
         hJeqCVY14RkkR/CAD5i4bkJBx5nB7NNCiswAFTqxDrkzagPvRhogVkEDypYWoaKoBmEM
         ip9A==
X-Forwarded-Encrypted: i=1; AL+hErFY3TUJwjK8fOtixG/tFC3LP63q77GHTDNpBRT6oraSw7JCGIzNpKmjwDKh8115Snk9pvUdrH5VxCrZUl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB+/ke4+kysl/7Kc/q119ySCn1TJg7RSEiGZy80hmXoOTtVEHc
	LSfY/LKIwN1i8k5qKTJGuQr998CYWprPMi+BzENWxzz0e2uJ8GrfwW/Q
X-Gm-Gg: AZFdTZcdLmLnAgF33PPKv8mLef4yg47ZHUpzRWytHDEDLnC16yoRD5rMV9C+VrXfKi2
	XlIhm64CPa53/sv8/7DOy5YmsVo5DGrOMksdw8zVcPl1PMaYFg2clpYTnFIss7FuMmt/EkINuw7
	f4z90NnQ2498idmZfhLN2VzlOfvhOADdfa4XZTMfFhGhFIPuI3B2ygLUY4Yhk/zo5xNMcuxzuEL
	1246XOsI5Ub4KnXnFEWJvLz30jvYAkxE9IG69DD4xJDMCMlokRY5JbtQgOKdc8op7r6uU1cyttp
	ztPLf3wEXZrJU36fIpU9txIwddw8U+8hxIvyflFUWwrcxeQhcdTmejQnGIRFW9zX/cl4NbsywcO
	vMqBCxr/nfTD3179IxKHmMkZzRncMosIOgSXmaNEVE2oVGLGRIwdnJosiRVbzsBJvawGN8gjSWf
	9lOF5UTJZktMVvn83jhNqELMNGc8AixVm25Z7xKydSIWVEswCl6sapblBj5TbDQmcA2n2CBcatr
	qBY3KDfoXpH0ZCSwG7/pH7dDW68VGpPuKf7VV1rRY6ahfciMiaCwswLjLDTsM0/hvhRIkq18E1f
	ekHyOeSdIoNw9sY3sQoohc7aphCkMTNBYZoStyowSU8Gr7JdiPdELmtnMg==
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr234067085e9.26.1798302156199;
        Sat, 26 Dec 2026 08:22:36 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm604486795e9.13.2026.12.26.08.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:22:34 -0800 (PST)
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
Subject: [PATCH v8 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Sat, 26 Dec 2026 17:22:30 +0100
Message-ID: <20261226162231.1483233-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261226162231.1483233-1-mehmet.fide@gmail.com>
References: <20261226162231.1483233-1-mehmet.fide@gmail.com>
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

