Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664232;
	b=Tmlwl9uEET+DMdt2fsjJ229q/O7/9YiAMhf8FeuqIDzknKYKzuzFcQuuSuSY7cWTWesn
	 Rx12aIbp5q/x9NmMJ8TavLxQ3hCognpt9dX56gGoyrIAm/Q9ciqMG3FHbf4kC9r38dzFR
	 ozg2iIvutsQVemqCddSQw16Aw/UWJNmp7hqQN6KGD6L/iB285x7xJhcnz1s/Oc6N+uElv
	 tAbNSiSq2//10Mii++JozQCbiwlVKtwW7Qs/D4zm2EdMqau//wfrKcv3Eq5DmQzPkdH8S
	 oMsIutOlwlMwgapdy6HjNBkFCw7dQmZGWUdTNrqQEIZitgqSAW8U9qzeB5UmYhoxLlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=;
	b=HUfPvwfWg9Mt/EAv8Cqe2mMwHGVuzzA+eDbX6g6OOvgBxBw9sFgk2+5GoUeRBZgTOW+6
	 QkSpXINOM99/rYnBU0nf7LEqzOTyGiftHj8kCJ5dy5M106tW/pdzE+37nqKPYy8OtX4a9
	 6CSKzsoxw1oOiKpRzD5W5pYr2e0jZz3NRpf2obFPhrxfe3CpVhzJmYZuZCAaI7Str7VIj
	 x2911L5qI6XWq3SbA52WLzP9mf5+DT7YATXpLkswOLuIh6qUVfHkINOfVlh4TDjeyu5Jr
	 lLXQjo7ilNb9tFHWNjyfZEtInq/4h107wHP+ShGNgt0LG5Fh+HTws1yXiTZIhSWkP/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0ivCNWV;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C22606A681
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C22606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0ivCNWV
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3043868f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664230; x=1797269030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=;
        b=K0ivCNWVHQZ1hQYf3kjqp/zIY87JQRrMSybEQastDoLd8xtcAVmd4Xia8Faor3Jd5u
         ThT6/xSa4GJVwlhXxJM9wC6R8ibPbqvoW3YCk2qPSc3RFetKb3W9AMbG8wap73sKfuec
         cmpZbflTrm9FrwJ99M4JDzMSCUfqQu69KhW2HXIltqeH2CNCmGqsSNukHoDIWqihL1y9
         RI/84YlhMea4yGKrGOFOmhp2ZuCyzZhHMoZO3c+SV8HHtrVKBQB0uvj2X0U6z2Xe9DGG
         lvTGvApKifJnhYuU4kN/0pZhKHcNTsOrI14CTAb2CPlDCfyl2J8rbqbFhUSraaNMvuPq
         PmSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664230; x=1797269030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=;
        b=1K22LWQoHv/ASD0qjYG8A1NwQjMW3mZRKfNAWIcSI64evT0J5rZRLxSUvGAG8nGsWp
         UA0MPI5/k0BFhI5E6eICWF/uk4ukBFaN6nzClKAHwaBXx80TvxL0V/kFrBZg+sXfPakv
         OhAles2SrrzlOGTeaNi8Y1ieej9+WeYNphJUcSeVxuWSf1t6BMDUVrCc6SWeC0XCqxCS
         lWVOKkEQ8JxvMxb5s+62ggM42eGUlzh2pL0iG+XpiBOYflppywe30jh44581CNQihwNV
         mUbcyTykRJVZ/Ce+RxeobpsKIXHgVsrpWXoUYbh4pij8gnlbhpECVI61xtYiC3h9zDiC
         MoiQ==
X-Forwarded-Encrypted: i=1; AL+hErGe84EdsCSZ6XjBvrPGbLhYdBFYjNQfDZrU9aANCcOoyX2cDw8UbFsRTQFDvyuvwSv/6w8v+eE5BJSkxUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLZa5Yg0tBrUnTabWEQnDO/3ACTEr+psZljTrbADrKOqF+6V9D
	bAKS56+ioBhNWzBHwGxaSR/xnPwWmURDmfJKiatVND6qTgD4OQ+n4W1+
X-Gm-Gg: AZFdTZdcBClw61tjCRgyx1/l6HObj59OC0Gj2eTqeBBpHgy9f4ShWUtwpOnCBkAW9kF
	4mkjdN4PpxfKXQ05oySSbSkZWUapP+B99AqunF7f6X71/Nwf9yhxAqVvYnCTRYEAuyfJOkhoBdk
	oXUAevWntzfW4OuuIf82xMVEfkvYhrHvKlOPSpaxYD7oZLKPtaSEXmfws04T41X0Qo57BblumqK
	I1tY75zrCGWGVJwVcD5cVXi5lvb9h4vkCY0jx1NNFHwtWG2wQHUleL/ZHHNCQXFKWnx1YwVLHtb
	4XWOOZKrumld+OzncnWObfuh93PBvscx1vWSxdL4pl3x6SG+jt0aF6DLJQGREbw5hgrBB1Y/ZMZ
	ojyGcKao2TKK/+x1orWflwvCNdqR1WdlHfHYEITWqGRNG4TLY36cJ0jB3snYlYeV5cIVm/J0vwR
	yzkZGErFmesElqJNaHSEwY87iCYlgV4/9Iepis7tPfr8aXIafpC89FAic8y90FS5FntjHduFBeO
	ehCu1e83W3pt2ocdZkEAdguRXBnjMWbhKVw0OGo6+f3Rv1HGjKcWoHlzDEyT09uei+70l6WjwQW
	Hrh9fZSQyD9fkkIjY5ge70pItFlkFQuabng=
X-Received: by 2002:a05:6000:4518:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4d1e2a133cbmr14763058f8f.4.1796664230091;
        Mon, 07 Dec 2026 09:23:50 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:49 -0800 (PST)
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
Subject: [PATCH v3 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Mon,  7 Dec 2026 18:23:44 +0100
Message-ID: <20261207172344.3616028-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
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

When a byte of a DMA write is not acknowledged the controller raises its
interrupt and no DMA request, so i2c_imx_dma_write() blocks for
DMA_TIMEOUT (1 s) and returns -ETIMEDOUT, where the interrupt driven
write returns -ENXIO.

Let the interrupt handler end the wait when it sees a missing
acknowledge during a DMA write, and return -ENXIO. The last byte the DMA
writes is still on the bus when its completion arrives: look at its
acknowledge once the byte is out, before the final byte is sent.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..06b082c677a3 100644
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
@@ -1123,6 +1126,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	switch (i2c_imx->state) {
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1248,6 +1254,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

