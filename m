Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036285;
	b=JYv9MkTbEbrtrI5jGwrZvO9ZtM0e+Mjs0NEZb7xTFMsw2EO3pphz3oWhkDADLrUmW16E
	 D6neXponYKsQ8O9Wq0abdDJQszx3HhzOObf7ZIjJP/lKENty41JO1kkIOVYYoz2alx5ZV
	 4029aehqLtIPkQyI7yb7sywocbKyHz5Y4Tc0+8t8sADmG+B0+WBKWK3CUXsnuf+1BRg63
	 Ex3/wGmbmg8BVrXtvdW3FK6bP48VHU/g9lexTEmhVIobO6yWOJ8Pr0pbqIYsiI5Aff2sc
	 N05ltsm3A1bu/ibvGvv+XfMpZYeMTS1syqI+yfJQeCenqNXZ5QznBGi5pVG0eGZMBlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qFxtXmJP3re2jszJ7vsvkeVsQI+/r44n9TnTSqWsmPs=;
	b=l0w6SKs7eM9SI7Q6/4sbGq4drqEyIHSusRQ9dCnbvLfxqjceTV+IvaRFVvia33ORUsEp
	 cdR9olxxDoJl8w0SsTv1snolt5Kp5f8Nrd62wNN1BXCuy0i9BVr+S/Qeou/fKeRoYkYOE
	 hZCVwZ4PSG/R5+tBWp1TZ+UugUR5zP2NTYFCbcoK5KU2F9qkybgrhlNFLuHMkEjUQSbyj
	 d9OgcRsSg1g8LogcFA4qmUS04tNmEc4FhadI2po2jSyMi/FQ4uUWsOt9bdO1t+0Z5eZ2b
	 FUrk6s5BZZwEbfmT1GbviFZrVEsDNeRNJIFyEzUC8F4o9N/D447QPlxb1v+wNWOktAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHIyinbU;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E6A606A331
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E6A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHIyinbU
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so769218f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036283; x=1797641083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qFxtXmJP3re2jszJ7vsvkeVsQI+/r44n9TnTSqWsmPs=;
        b=iHIyinbUii0S0AjF9BK6J/1R5xDhkfeSai+VTNust9zd3YnqAmiGJv6hkFPbjN4gI1
         ok9ZupccwWL8RHrUjnzuDNxuJo9dp45LvJLI3LsnzlG+TNB6gVVTsoEtjQVsm7xErmcx
         zMjVan4VW0UXKM7GRF7KIYQ2j7vlHsS/xLJ3fRWT0lhcyuZZ2jexIBHf0CLUkCi8Y/un
         74msv1FN1pM9u+mJ0L/i3fKocBAnwu/lFXWFwTA9B699quWhZNF7mtSDraZksh+RREsH
         o4IFDYRdEvmY/tLY/x/BaoCto4g4R1vX0/vN8qekLxHdz+U5hwEFaOHJYoP+u7b8hYs3
         Xy2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036283; x=1797641083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qFxtXmJP3re2jszJ7vsvkeVsQI+/r44n9TnTSqWsmPs=;
        b=sAYzp+dh+Tj9B2SLxhVlfnBB5hj9qMTVrAmlHePROJC64OJ9hlhjdhpdSvybO6EiNV
         WlguQ318I9a8XDGGCFjxfFAR1S3mc00P5nz7ynky0mPBrjxKFUYS6HyHzdThGBJtsqgQ
         1z6tG5zXY0BfElzM8dc6rw02WbwtNrHW9t5D5laMcnsPzlwjzznY4bIJ+CPRyIDC5yB5
         9F1w3AjZ5wDZGbXjXM/R7Ap0rNhtBwycT1eXsXRgghnfLIxG5ceSPKjKc9Jcn3Av5Kjz
         yitnxuSs1pRGSJMnhTDq3fkMGvpNFirHKpOh8JcCeRcu901UQWQkp2LCz4YNwKz19Wyh
         gt6g==
X-Forwarded-Encrypted: i=1; AL+hErHaCeEh/NZMhqh7qmsELCmmCY6Hvgxwi/8VsLGJbnQuNH+cccC71iNf3efCeU3L+x0q7/ClMzUw9OPZXcs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3OfAM6TnkuromjE4OvEG0a/YukrPCqgB7Z4GSwB91/5YhxFwy
	WWjDBI410AWV3BA09EX5V7CDZAqenSIefBu3nO0MAW0R2m8rx5Je814=
X-Gm-Gg: AZFdTZc62dMSsgmGZ6WZjMElOZ0OGsQa5psyQJx75kHlk/UjkM+LD5pqi7OoY5oNFZW
	NcUZouN3wDdmdYOqFfPStBT/4/xX40ZWSJCM8x4MDj1uJC1EWo+1T/6UpQzsb/+kU89Mdhzar/Q
	S36A7O9k5P1xsCx0KSCNBuMndsACxk2F/B0eB4Lq9faPnLWL/Fes/YhTAmvSJpq5myrnaKJlwVy
	F0Pv5ITJoGVa6LJQYPFS3g6pANxaeOD2zZFIPK6aF6GZOiWRuz8nE+z/YCHltjV+AIVIZtr1po2
	WsQsMoylD3Wv6bC04kT3TYzE8WxHPar7ZT3ZxBPCdWBKoWv/FwHqENVAghfQ72T/mKIs+HFmpFT
	ffPKHL/ic/emkOsw0ucwHeZhyv1F4t5hiTbfMfrXuEQ1ugL0byWvLh+AbyJIWPG1qkfs/yPSbUF
	m9a7boA8OHs4tp6d7g6sOrNaTEDTJPyOSQvc9o4mgjunBR2rVDh7no7PKFPv/656u7Xk+eiCedU
	An0qVv8QFsf7YzCHDy3FU0TvferaELoh1XBWKHNdbgP9Kag4VVd3vupWXcPu8AjyI/0qrZRi1/5
	jr/GcBNcjI5D1MxbHt7GO0fdj9kXAC8HzKu3VkNzxuGHRtAiHHe0gl6d00DGW/EdhBHPa2WIOLb
	m7UyLgSRMeKOhn3E+
X-Received: by 2002:a05:600c:468a:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bc34d7e6cbmr401885e9.33.1797036283493;
        Fri, 11 Dec 2026 16:44:43 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:43 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Eddie Huang <eddie.huang@mediatek.com>,
	Wolfram Sang <wsa@kernel.org>,
	Liguo Zhang <liguo.zhang@mediatek.com>,
	Xudong Chen <xudong.chen@mediatek.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Jun Gao <jun.gao@mediatek.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 3/4] i2c: mediatek: reset hardware before unmapping and freeing DMA buffers
Date: Sat, 12 Dec 2026 01:44:15 +0100
Message-ID: <20261212004418.25588-4-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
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

In mtk_i2c_do_transfer(), dma_unmap_single() and
i2c_put_dma_safe_msg_buf() are called before checking for transfer
timeouts or ACK errors and before mtk_i2c_init_hw() resets the I2C and
APDMA engines. On a stalled or NACKed transfer, the live APDMA engine
remains pointed at an unmapped and kfree()'d bounce buffer until
mtk_i2c_init_hw() runs; in addition, passing xferred = true
unconditionally overwrites caller read buffers on failed transfers.

Check for timeout and ACK errors and reset the hardware via
mtk_i2c_init_hw() before unmapping DMA and releasing the bounce buffers,
and pass !ret for the xferred argument of i2c_put_dma_safe_msg_buf().

Fixes: ce38815d39ea ("I2C: mediatek: Add driver for MediaTek I2C controller")
Fixes: fc66b39fe36a ("i2c: mediatek: Use DMA safe buffers for i2c transactions")
Cc: stable@vger.kernel.org
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/i2c/busses/i2c-mt65xx.c | 41 +++++++++++++++++----------------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mt65xx.c b/drivers/i2c/busses/i2c-mt65xx.c
index 45d0d7156d6e9..c276a862c12cb 100644
--- a/drivers/i2c/busses/i2c-mt65xx.c
+++ b/drivers/i2c/busses/i2c-mt65xx.c
@@ -1007,6 +1007,7 @@ static int mtk_i2c_do_transfer(struct mtk_i2c *i2c, struct i2c_msg *msgs,
 	u8 *dma_wr_buf = NULL;
 	dma_addr_t rpaddr = 0;
 	dma_addr_t wpaddr = 0;
+	unsigned long time_left;
 	int ret;
 
 	i2c->irq_stat = 0;
@@ -1194,47 +1195,47 @@ static int mtk_i2c_do_transfer(struct mtk_i2c *i2c, struct i2c_msg *msgs,
 	}
 	mtk_i2c_writew(i2c, start_reg, OFFSET_START);
 
-	ret = wait_for_completion_timeout(&i2c->msg_complete,
-					  i2c->adap.timeout);
+	time_left = wait_for_completion_timeout(&i2c->msg_complete,
+						i2c->adap.timeout);
 
 	/* Clear interrupt mask */
 	mtk_i2c_writew(i2c, ~(restart_flag | I2C_HS_NACKERR | I2C_ACKERR |
 			    I2C_ARB_LOST | I2C_TRANSAC_COMP), OFFSET_INTR_MASK);
 
+	if (time_left == 0) {
+		dev_dbg(i2c->dev, "addr: %x, transfer timeout\n", msgs->addr);
+		i2c_dump_register(i2c);
+		mtk_i2c_init_hw(i2c);
+		ret = -ETIMEDOUT;
+	} else if (i2c->irq_stat & (I2C_HS_NACKERR | I2C_ACKERR)) {
+		dev_dbg(i2c->dev, "addr: %x, transfer ACK error\n", msgs->addr);
+		mtk_i2c_init_hw(i2c);
+		ret = -ENXIO;
+	} else {
+		ret = 0;
+	}
+
 	if (i2c->op == I2C_MASTER_WR) {
 		dma_unmap_single(i2c->dev, wpaddr,
 				 msgs->len, DMA_TO_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, true);
+		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, !ret);
 	} else if (i2c->op == I2C_MASTER_RD) {
 		dma_unmap_single(i2c->dev, rpaddr,
 				 msgs->len, DMA_FROM_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_rd_buf, msgs, true);
+		i2c_put_dma_safe_msg_buf(dma_rd_buf, msgs, !ret);
 	} else {
 		dma_unmap_single(i2c->dev, wpaddr, msgs->len,
 				 DMA_TO_DEVICE);
 		dma_unmap_single(i2c->dev, rpaddr, (msgs + 1)->len,
 				 DMA_FROM_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, true);
-		i2c_put_dma_safe_msg_buf(dma_rd_buf, (msgs + 1), true);
+		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, !ret);
+		i2c_put_dma_safe_msg_buf(dma_rd_buf, (msgs + 1), !ret);
 	}
 
-	if (ret == 0) {
-		dev_dbg(i2c->dev, "addr: %x, transfer timeout\n", msgs->addr);
-		i2c_dump_register(i2c);
-		mtk_i2c_init_hw(i2c);
-		return -ETIMEDOUT;
-	}
-
-	if (i2c->irq_stat & (I2C_HS_NACKERR | I2C_ACKERR)) {
-		dev_dbg(i2c->dev, "addr: %x, transfer ACK error\n", msgs->addr);
-		mtk_i2c_init_hw(i2c);
-		return -ENXIO;
-	}
-
-	return 0;
+	return ret;
 }
 
 static int mtk_i2c_transfer(struct i2c_adapter *adap,
-- 
2.25.1

