Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126542;
	b=L64u1s/wDJ/o9Ukwf1gZY5qF32/TIu27iW/Erv1uOgN1PhFu9YxWfnTvs4bwUyDTygsI
	 FKjWeblXOohpKa8qRElxhzVLnHIWUy8T72CHOxLTZB6pJlA1Iv1rNg9gpKy4+62z0MD96
	 JfmNovToydhw3IZlFc9NH5iKk20nFiuKhHsuVQ+17NZjbAbGEXAUp/BmdQ75DsS1QDlhD
	 moIJDzyXaTiupGM9JHV+HZOHHNUYeM+ds4QDMhPdcrtFISh6uSt/D/m4ImgUhygXiGynB
	 QAUx1zlhEdjoRBm4Y1RTMdocEHJoy/RuShQRo2nTmEDo7PTl3ATkTefWvumQTbFxvJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vrnijfU1rwiA8raB7Fg+fURRHVVXLfgaEPaBRDFBHmA=;
	b=GfkomS0Who7ISJef8q2wzkLtroXzS4bLY7wA9kcasNb55v1U8uv8sUGJ6QHfOOmEhUS6
	 zTVzf4aT9SFnBxYC/gBOeU2QORaaD7uw3+aY3FkW/i2K+vJgmASulXPO/Ike8/PA3aop6
	 gX2D/Dybtkwq6q99zTZEOB4eg7cT1E48JVLsMwu+umzrn4uAmGp8YOD5q6VVLOIdPOYB+
	 zNae/v6gKDJKAJO1SZf2FhfZ19pkvRxHABmQj6mE74It/RI57DATyX2jOh5aISMsV4kJE
	 gD3YDm2dw3EWhOqhB+dZWK3oaxkUZZFFjc3IdgMt+UtGknPaaTo15H7HAyOjHG12B0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDIycWHK;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6D4606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C6D4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDIycWHK
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1008426f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126541; x=1798731341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrnijfU1rwiA8raB7Fg+fURRHVVXLfgaEPaBRDFBHmA=;
        b=PDIycWHKDROYNTDcjb1/MvRN6luo+sKPw8nBbDEdS/xYFxoU/nlyd8Vjyi2DYXrcXt
         rJX1bzBEbNvvhv5nQkw/TPVRquX57IuxG8FLKQPX1WTs/Sy7ncqMB+j+JiIvSp6xz57d
         JxOJ89P4fMAC+24ouNgwYiZnNRogLyi1naCt6z9/v8v9bPe/hW1J5aESnjmM0kDF3jbj
         4kqrN+P4JX3k4Szf2yP+3Xq03YFHr2TCDxm8AVmzoGWMyT3GGCqO2LqqsR5a2TqX80Yd
         x7SGNrMuTmHrIwNgCX96XAsbKyPjY1yl30WXImGdmJrEY7mgjpy5TmQr+Qmi0A9TGs0m
         phog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126541; x=1798731341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrnijfU1rwiA8raB7Fg+fURRHVVXLfgaEPaBRDFBHmA=;
        b=Y8zxuxoL+w1e6vlsVSKIEMEKWJKfAevcusAzcdtaDPArXECXgZTvc5+SlwRELdICFX
         QJO/Gd+jSgq55FH9AarQIod0dsAcV6p8ntE6O8PhBLuymWI6v/8CvHUztxZaHP9LWwwB
         sD3Qu8gPFaCmt1GLZhP3B3SUjGAKqbG9jE5ruhcLnYRlwS4qd0SuXSHZUp2vE0T+cvaz
         pinNuo+8OH11y6SNGF5OSakKo5jzU4ufuma9xUMBuGIn8x+UE4Gm+5U4MRLQ89xprSHu
         odlQplllwHy7RN0+RUe5mvGKbs8Wyqggc0DjZLxn2QVkfB6bcrgbAh8gTBGiywfuzaHw
         FLfw==
X-Forwarded-Encrypted: i=1; AL+hErEQy4fWlZoVlvFb2uPeawvlzEKW2rA+yGj5M8zNKOhSLzEN9NR4yvzKlCkbQtnc8QL4lWrV2oKg0ec7txI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGGiANUqqBDmV+6SB00ng+mVpLyKCd5/gApqteAYg5EsvPY0pw
	WuMgAUD8u9BQmYqAFQ2PIMa8XP9770H+FKZiClS2YT3Tnv4f3BHl+TgK
X-Gm-Gg: AZFdTZeHx9d3LdsMs8JQAYaU9nK4jfPUcQU7vM9j2+iFrWsUOsUjQCjcgRpJsGzRgLW
	7H3A1eJZ4thxv0mFeh6VxVYsnOuXxkMTaXQXBaDGV5/cv4TdEgGAXmPzQrZTWQqFyALvqJ3vKw8
	SNdf9kmLKNlnIiUTfWeyR0JP4KYQC97aD7Mu3uTWukRsgqBolqHCxWDWrhn93r8h/RDlkIpoXBA
	mjR7+hlyUH2kvfDBVDss/rneKHPSQGQgCxVzhPni8VuQmGoEtRdxH8d+bk6xiegdusxigLBG9aJ
	ffP6tzKUBm7Q1SKnNR2UA6RRt7TBMc4WvouFpTZP6iy3hYV86wMK0gdCG/idzJe4fb9YHaIHaiM
	Cet5apQOg4LK3Lo0n1/fMt+i8yFrmjrpSxsfeW/b67omVE3Dy5s8N5zgct7g3AhrUJOMK3urvy4
	OCOw3oqpVN/x/BmSHPZW2FiTlU/gZFWIOhmOX12NPldKGNh7rUFSod+xmBLf9FQgTwXVqkfA7L3
	Riz/ONh2tRGSGuzmt++bD2Mw0Zuxui14+TDJ9P8KWxABIBxbyQe/QjL5Fw4XDWlHleI9ZhZp9Q2
	M5Djuo7ulP1Q9PmyKYdOQX8A5rTbeCYWrkR7/p4SgSRvJnUrdCs73rZf
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr161445095e9.27.1798126540847;
        Thu, 24 Dec 2026 07:35:40 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm17846705f8f.41.2026.12.24.07.35.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:35:40 -0800 (PST)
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
Subject: [PATCH v6 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Thu, 24 Dec 2026 16:35:37 +0100
Message-ID: <20261224153537.321345-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261224153537.321345-1-mehmet.fide@gmail.com>
References: <20261224153537.321345-1-mehmet.fide@gmail.com>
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
 drivers/i2c/busses/i2c-imx.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index f7f7f33d9255..2918851ff8f4 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -479,8 +479,13 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 	int result = 0;
 
 	if (!wait_for_completion_timeout(&dma->cmd_complete,
-					 msecs_to_jiffies(DMA_TIMEOUT)))
+					 msecs_to_jiffies(DMA_TIMEOUT))) {
 		result = -ETIMEDOUT;
+	} else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+		guard(spinlock_irqsave)(&i2c_imx->slave_lock);
+		if (i2c_imx->i2csr & I2SR_RXAK)
+			result = -ENXIO;
+	}
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1137,7 +1142,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1151,6 +1157,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1217,7 +1226,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1275,6 +1284,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

