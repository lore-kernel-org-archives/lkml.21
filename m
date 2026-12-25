Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195298;
	b=xKuvb28+As7uis343bIULypjdKx2tRR5Wp87YXslx8RPP0jw8Yuywhf2glASwEbyFpfp
	 lM/x9VD9rFkcXsdEQRj9t8z5dBtmDUHiqb0SjTwLjlVm9tAGTsG5G5mrGd3sbNODr7MUR
	 7avX5Ywj0E+2tzmMTeLJ4pWwoJ6P6bmA8ZIoDrc3q/nWScKn7WCPzM7QcceAVVeSGZNWX
	 mM7/pvgnzSVN6uHATOVZXFWYjlwPUulpXxyvvV8EgL3clu6Jxpzr6tz4AV9qkYt07HfWM
	 secbZoAuCC7Vjazfd88iWGe4FCsFbnSHCjCLCSM948PD2N+8jrPZQKixRv80L32HCKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8+93aNCcyuF/qa+LcNTXFEtOp3ok7J0bziZ87ZDW5XQ=;
	b=XR1hTCGctWRAV5K82M5b3JDRHGlMb4ivNKkqyLgODlHhLL0PF+66WoM01xBvt5pW05+n
	 2g0m4byDAEemgbkvfmJHbHH33oHOCXhtPjFbwOXwY/3lNEZv1eOfKtEVgVlzULdXcdh1t
	 RVVgovzIyukj+3ciWojzmKcC216CYY7/C1YqGDCejc9Momsp4E8A5HhSZkQkXfe+ICvht
	 XdcyuBKkqvZQMx45I2IGnWtQwtV+O0jJ0jEZcPtmc43G2hBz68Pf697EqiPbnvfs8OUju
	 GBGOHy5Vy7vgI2p7hB61p+8whq9ZAX42EJNNkfVqvY0ZsAZ/xRVpwOFjDDOeTGQe0yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=shwb6I5i;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD49A606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD49A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=shwb6I5i
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso31942705e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195296; x=1798800096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8+93aNCcyuF/qa+LcNTXFEtOp3ok7J0bziZ87ZDW5XQ=;
        b=shwb6I5i/gTczzSZgMuFJLXi/Q0OPiqmb3puNhyWOiCSOkEHx6jZlOVhpwsFGPUvgs
         nKG+q8LVsLs8UBsUbAm2t1aHCYT/DReDmg4il/h6i4KT/jreEaZ8qXP2W7YX/YBmhmfM
         NzQnU1pDUYLEle8NDgBV1p9HKQTSZJ2WI2wYU5gBLw8YTS14BRRLzug/BRph6ZYmrNtc
         30PggTHQHSdpbNQMhhVXPerV5Heke8kwNVjJdwHcBq2npFj34oHG3P+0czhixwU7klFe
         gUFUJznnot8ADgie0LJ+IfUy+gf+Ty7ZEkZ7KsT33jzz85r2nlXodJzscanB+pA2G3LZ
         935w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195296; x=1798800096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8+93aNCcyuF/qa+LcNTXFEtOp3ok7J0bziZ87ZDW5XQ=;
        b=c9KTAQE1zA1b9/uJZpa6CSteF5daniWSvmZ/A+XByQC+0p9qkMIXTGgsxhTBeI0DF5
         AGs2kZ/I11KQ3Njj9JP2Z+Br2plDTNHn1/6lBK5nt+eVdzgcavkzMc6o1Bwy632lOzxq
         gX+0/biNg2naaJGPP7zWKqMPcwVylFdgBJPRPaUjdbFX3pHDYPAfrPLwr/m2tUqfs0ys
         45h1vNNeF8sb4rXePpwC8qWtv0/bFY6i+0DxlOibHlzqvQLOowBplXRG8gcIdSygDtXa
         lSMWKW+JSvJL3cPBGnDUidAgc9ZZm5acvv1UDXMrC3Q+anh7RNq3FEOe7P03PyJJet2c
         pm+w==
X-Forwarded-Encrypted: i=1; AL+hErGzLg4FZAyGqH/AlzT/DMU1NgJbAMyqJnSMkOYQz/eVzct8pqf9b4Y6hilMt7AKcM1+HiFHQ64u5Hgsx+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/c3u9XulY83tDB/QueyIEYmx1sZ5icA+JsIM6HEEDqDEcplKY
	Z3UDuJzhpGC9Sm8bs3utt/K0SshEDFGHmif8EaD6YOyCVDFYbAHIZVDj
X-Gm-Gg: AZFdTZfDBsYE/ZK/y+1Kpx+5lJoX8yMp8viShvqHCynrEHeGBuXD6pPoMTkqULkrjXD
	LAol4kYOHNMhKhDYK69k1i2MKbtm27z5Am1SG+f6DI2Bzikgg09kdSbUGYM8GrP+K8XYH3C8HyV
	jgzFataj7atYogb2gn2SoO0UDeAC/jjJyxes90G2kPITFH5dy1CZzYVA6O58e6KCehCiOMPEJYo
	pFb1wQoPX4spXdtbRfRxVxVKwU7wZkJkvS6zaeJEj3F+G9MM+YGEbjzSJJMl/t3afjtqPq8BaV0
	MVta6ZySxNSllWQ9oQWqX9F06uJD9KUnWmQ3XyrlSfaeQ8KMjwP6loFtFh34n6RjJmaPHPeJVT2
	/mZ+dAZ8vELDuFxuGAZh3wDnY4TmYSPx68QEsxWmXH0tPS2nEBAML9E2QaGuqfuADRiQGz5196Z
	Ae/dU9QOWfXvA4SFM6bH9E5Bdzpcjz03UFFEajxVYfcyhp3ALHCuDwJ6P719HHkVfw0End0JlT1
	yTvGKVJSBCSjAjtTXJeyOCVWJNQd+zMRJXPjhoeqfwXSbykvTVxSB7U8qD1C4t/pcEjeqXLyL+2
	1X0LH2jVi3uAmdzaKx8UZXUInU3yAn9VcBbVYtML2m1hv42ihXCxQbmw
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id 5b1f17b1804b1-4bdd38b463dmr181174425e9.24.1798195296148;
        Fri, 25 Dec 2026 02:41:36 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm57155215e9.9.2026.12.25.02.41.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:41:35 -0800 (PST)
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
Subject: [PATCH v7 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Fri, 25 Dec 2026 11:41:32 +0100
Message-ID: <20261225104133.1249134-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225104133.1249134-1-mehmet.fide@gmail.com>
References: <20261225104133.1249134-1-mehmet.fide@gmail.com>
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

End a transfer under the handler's lock, with the interrupt cleared and
the controller marked idle, so that a late handler does nothing.

Fixes: ddee1e5c8c39 ("i2c: imx: do not carry the interrupt status over to the next transfer")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 55 ++++++++++++++++++++++++++----------
 1 file changed, 40 insertions(+), 15 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..d0e2b5d2edbf 100644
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
@@ -737,13 +738,14 @@ static int i2c_imx_start(struct imx_i2c_struct *i2c_imx, bool atomic)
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
 
 	if (!i2c_imx->stopped) {
 		/* Stop I2C transaction */
@@ -755,6 +757,27 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
 			temp &= ~I2CR_DMAEN;
 		imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
 	}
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
+		 * finds the pending interrupt of this transfer gone and an
+		 * idle controller. The interrupt stays enabled: a registered
+		 * slave can be addressed as soon as the bus is free. An atomic
+		 * transfer has its interrupt disabled and needs no lock.
+		 */
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx_end_xfer(i2c_imx);
+	}
 	if (is_imx1_i2c(i2c_imx)) {
 		/*
 		 * This delay caused by an i.MXL hardware bug.
@@ -1121,6 +1144,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	 * the ISR, SMBus devices may timeout, leading to a bus error.
 	 */
 	switch (i2c_imx->state) {
+	case IMX_I2C_STATE_IDLE:
+		break;
+
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
 		wake_up(&i2c_imx->queue);
@@ -1172,22 +1198,21 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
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

