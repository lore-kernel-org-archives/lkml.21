Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195299;
	b=J8pxLoLxTeAJfDG8ZAxLChcnjPE5oUehJfqocWlUtzC5EN8U/id/QiTct/yqWJVZ+SYs
	 5ikWOB+xS5JK2sTdYLqSRq9JXfhowfswH+PgbTnLDu+SiaHvZVRsNaryFEgvf78Bwd6cF
	 cMZCvUvDi2alswBAZlL6856U5Oq9x/MD/4TAFjeV2IeMYRK1VMuV8oNAxScnDql27Z6hJ
	 CZdyCW4naPjRachKlnpvlCPSDSQM8lzTeiiHLtFpXhiYygCOOaw8DOfLWpi8crrl1ig3w
	 vSm+QjPaILdOpGuN7Nd6z6P9WfV+GgbWxcHHKIU8FyvQ6Owzpei2mpAyiXo38Azd45g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=;
	b=Pom0fwu5iyHz8KLDnhntOT0C2qs7tBtqeNCP7U8cz0/av8G6+uB5h/kG93LrkeXB0KFP
	 8Plu3eFCFgs2z4Fe1Iz2znqmjx2IWKgM+i7CcOxs0gnEuJk5jI7cGnmauR3vnPCGbj9nH
	 w3pdA8sscLsk/ipeZ0KYAQLUppUxwSgNdC1ewU9B+V9HeQmQ9rqr8Fc5E5VRxYhNiq/ds
	 MS4R0N7V1JjOMfhiNA953JdhvTrk/AsNdaFbWXaMUrM3sxCg17XjsMWpSNgMdvxJmNSpz
	 tWJx4ATOcgU7LgnIsglRrSSrc5cQpBkMpxwCYLZIv5rioCDCFhcOqCjzbpYmJxndWRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWO0iASH;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0454606A686
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0454606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWO0iASH
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so31590635e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195297; x=1798800097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=;
        b=hWO0iASHbtAXKUZhyRfO5YBDagP/Wl6hOObs/GMpnVklSIEs9zTXlUSgeBas+JRrG5
         Wz6JEZnWnhsxk4xEvoMeqow8oJwCFVJan0+oAr7i8GLaYX33s0urN7GNsnWScR+7Ok67
         eKvu8R5OGqeED4RHYiRrdLdjdR77c+3FZVi3mskWE4kGHmXZAF7/wvAJHpi+8aq5Rvvo
         O5fXnDHpzhj+8yIwAvsJo8Rq3Tdt1smIkE70rM0WIimo+aChjBevTdoE3Olq906vPOwx
         R5aybc5kvTd+s6kPsL6Dvm9gAMJrHbsVHBvBrE3S/yPrivbtQeWAggSTrdkqusJSwm8a
         i9SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195297; x=1798800097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=;
        b=g1CKWIDlVsclzBZZti4lIzYWE5ECc9q+/2JqbuMGGtEEhk1q9Gl5gCCkj/nM62s8vZ
         NBsTjVBLS0CrVtu56BRsJUpw4mewPiEe1f7Y207p2bhLst14tm/f69BccX/ipmVfcAHl
         pkL0z5F6MUjjL6CHD3ti+em1CjNBWnXZlUHAoAQhHd29Olw9algezcYoqDb1rAYwzogI
         rkJOZn6uOwYZ85yO4kL/dQo+BUmhyD8S79VtqXkZjul8i1PIjR13n/12AWtBlIx2vSSN
         y4NhlLG9sHskTbpV7+e5wWHK+P57QNKJYayA5XmN95/N3pbtZZ4nn5z7tXQ0HS+BN2yj
         RM3A==
X-Forwarded-Encrypted: i=1; AL+hErH8wiZ9FV3IENQXna6NiToHs3l4NDHJJaChbKllETwOIrHIUP1Pl2evElD1sc77YcxGvgFXHzv+XuVGchg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKzp/mOtWkzF3zFVCeEnHks4GlD7jVtqV0TzK5r5VPDUeCzdLD
	TvDom8atr7DQ+bKNnuudJL/11WnRLJjYIAmlfh9P+xAmIz6nc/70GBSx
X-Gm-Gg: AZFdTZcp38R4GQ3zlvwCmlhlWxbkYNvARmZ8ji6oZQG8ZEjMg6ljUYc3trGOOTwPdjq
	SIY95ArFd8za0chEpb8EK7ZYt1eho+sRp+KijSwWbM53oVXF1RQB8sTKszHX11J9rwffoPIq+rw
	ogOIR0MHwtJBay/wvBqbJK+AoXF0HjCCyeTfPGipJaUB12Mz+nxJg2N6eo5yjVTm9lrmMPEbiUX
	YGsgD2KE9Eka+IIAjdf81f6qSCe6Zh4cQGlGzPNSrJ8W0+ZVRr8kXn6debZgxkKXMXxltRzUzMS
	G8D59PpjPddVrFZFpt8W6YGLFe+I1jDpaNPNg6xwGkPm2dwtrB/jrsfXJrnRLcnKcYZ27f8xPEy
	ZkExbP+s8YHcMP0/ggf/WFMARg7jqKqFMSvInh96L/IkcHob9gjqVUmhsiQ0AojGiB8vYiWANi/
	8y7HdrNlV2bihcsHlQEiE7xJ6mX+5W4KZZJsH2cuk0L3O+0F7xzNF16ZgITZ+njdjX1VPhCWv4A
	Pg6cdDLMeJw0U/dm57kVSRU/kSdMJKa6DtTuu+VI2cfVugfmvBIfhPVg3k6o9diuB+9+GkTj8ba
	ZuRF3gZwcrFaNnYL7vfpO+olsaFRZuuEvWUDdKK/i1FQtm/gwhNQT80Z
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr184125995e9.25.1798195297136;
        Fri, 25 Dec 2026 02:41:37 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm57155215e9.9.2026.12.25.02.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:41:36 -0800 (PST)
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
Subject: [PATCH v7 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Fri, 25 Dec 2026 11:41:33 +0100
Message-ID: <20261225104133.1249134-3-mehmet.fide@gmail.com>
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

A DMA write whose byte is not acknowledged gets no DMA request, so it
waits DMA_TIMEOUT (1 s) and fails with -ETIMEDOUT, where the interrupt
driven write fails with -ENXIO.

End the wait from the interrupt on a NACK while the DMA runs and check
the acknowledge of the last DMA byte before the final byte is sent, so
that the write returns -ENXIO at once.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index d0e2b5d2edbf..7c0359a8a087 100644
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
+		if (i2c_imx->state == IMX_I2C_STATE_FAILED)
+			result = -ENXIO;
+	}
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1135,7 +1140,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1149,6 +1155,11 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+			i2c_imx->state = IMX_I2C_STATE_FAILED;
+			complete(&i2c_imx->dma->cmd_complete);
+		}
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1215,7 +1226,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1273,6 +1284,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

