Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753445;
	b=HFQRJ9NCwDzZjFUWzUssyDIluW4BtwX47gFTwjv4vj7ypaF+BjdiyPuJ6y6L7xEhT5SE
	 5+68UjlcniQzzx+81F07tve9ZySavSh4OLrgWr4FhdyUqUxXbeAH/QHtNjX4nAhhrpXwJ
	 2UF3PLuHPvsf8Da/nVSZKX7xlVugczgJ/wLLDbTcKb/Pv80lXVxGvT56jziy719nVg18C
	 TGUoVby3y7q7uk4GQ3wgzF/gZIPAmqcpygE6IPPZ/jW6JV8MhAQ17OP5JjanFaAeU1Rxh
	 PDUEYauB6Hywps561P0mHJpBxXnUylyo36s6MM4ftlt5XQP7smeNkN25280BWASVkZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=;
	b=Mwmlu814TrxLSbS3hkm73YLjIuh9Utq6f3xeU/VeGXbNhTeKV/VELjdh4DAQX62oqDp7
	 fzHtrq46dRRcJgT24TkPbn9RlLKV2Cx02W6PJ4rgBW1nENUSzZ6zLVqvs/TgdLC9zs99o
	 1r7x3wdNHgxbyhHtVxTK6ULB7BGqoVutgnLNfffl0WxArEebY5iSEU1qg9pmL21rrmalA
	 gH+4806fwbnWZPx8SaCpmOccAndtcw0ULsnFw3EWowu523WeSn5c2VNy8+Yp4YHM6W6MP
	 +n8cuLD6Jsz8i4QYvW9TZSRowXDTQ5yUt899rEXlDdEYYK2+HI47Ho8voKfNDCkyYlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ht9V0ajb;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B92E606A697
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B92E606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ht9V0ajb
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so78985e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753443; x=1797358243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=;
        b=Ht9V0ajbrBH8e5afwzcB7V9OeDyRxHgl3r/CO/I2U7xxz0JLD4wHKZKMIz08ln+VT1
         91GpLpMk9rVh/NPfwkvYqBpK4boTwbqQ05ABm/iGVIH8rRjknwb7gUl6KPA76bS3LC7J
         OdmVyZTgJNOFkU64HHnslwUC4VXGT3+Ztp6Hbd/q6vLKlsgzRanJzgUgk73Ifq3T3y7G
         YCcel7AEu27OrlIRb4x57v2/j1xovk6r3TzRDCu7uMQU1L71s13ZiuOb/vHCcUFc12wZ
         UrTqVJGFeO6Xq2u8ui65MBtZTO5ZG0gXDcWTBJeQdcCOdVGVxHrEzYEG2jjYkaTKZlwd
         Njfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753443; x=1797358243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=skdMSLKGDi224oi7mBmbWFlCLbNz4HRt1pJxWwOCRj0=;
        b=mMOnw5N5yusmAPytHnYXGfQJm9vm7krXxgagJdGEiCfrc7jwMmuSLFcqftZAqdYlnT
         l6FLmMqa9GEzdaz8AzPUZHyccS/Kl68QOkdbd7ZxYHziHhnduec9CtBRvJ20+878G524
         L/pp9KPQY1bkYRQuaHB/B99ZTJPkatGf5NUUoQ6o6BMq8W9igQ9kkE3/eCarRLHxT0I5
         RQ2erc5mvHAiupMOr84J9+8BEe1k5pW6YlOPgz5FPm9ZGdnn/Yznvhk+OarkuCj1VK5i
         9EF1pzTwPKK1LjHyuYGnW++GcD9Vn+aLxraxOnXo4Aw203WnIWiC5NdZVrTfst4S9otJ
         VVkw==
X-Forwarded-Encrypted: i=1; AL+hErFo5I8UKdVe94vXT37tZuVeB1plDYPKzLimqJKJCK3WAF3f8IM27VMW+xRpaJj64pGvtGgtq+f0fPi3rBU=@vger.kernel.org
X-Gm-Message-State: APuU4Z89MykUimWeijpicV7XC+QShbCAyLN4o57t3gVAEJN5ZnCk4Pgo
	zW5SfO2eOeUajI1gqzZSk6JMw+9xMjhVGZ83jDc6Q+4rylDDJOyYfKmB
X-Gm-Gg: AZFdTZfe14QSOOnyzpKRoXdVW0zTzFK04w7N+eDvf+KjDsyfsvUXN94G/wk+5utS5mQ
	zJA2+9wdNxExUWheDAyuRi7RvRSDXoTZiy8O+dXWoQXmhtVkDcFtkx5hpc2xUSh9BBgaj1hJj0Q
	hOYgnineYbiQP8qAULK1ao6mPoHxJ4xgMvIiZmhYmKxvw0hQoG05XX1leSlmWkCsxJUjAMyDH6z
	rYnZgKfYCIIpXWUT5wf32JFLd1LxfQYTTMMsViDFx8u1mx74o2GFu1Diwaf7BG1sDSphYHet2/W
	OpRy2q/EF+Ukd1425EfeizG1nzGKS2BtzTZTEg/hh2rVjFOMDt/DHLgQmYK7TpvaqOvNMmBOZV+
	YoXDjTTRJPDkLoTUBbhibOb4XSAu1CcnLNexfEqAUbVwx86DL4Q8WOGctZxfXWNiaucUvk5xic9
	eucarqCB2dhmT4H5inuRGn0qsppEIR/OGtWEbLr4QJtkI6JIyAE2wf1lXle5fZEv+dmmTsi14El
	lK8g41bGA+0Th1GRTO/qB6oL6vOhnXz78C0txnXuqVxCRBCVvazvZKo/gMY4Z1MMxhWRQVGjACr
	cVWAKhF1lU5cFzEV5/sCwSM3GZJLJpxGz/7We9tsqpOWayx2STj5vwYq
X-Received: by 2002:a05:600c:138d:b0:4a1:777b:8a12 with SMTP id 5b1f17b1804b1-4bc0ed34bf1mr3091215e9.14.1796753443380;
        Tue, 08 Dec 2026 10:10:43 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:42 -0800 (PST)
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
Subject: [PATCH v4 3/4] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Tue,  8 Dec 2026 19:10:35 +0100
Message-ID: <20261208181036.1795541-4-mehmet.fide@gmail.com>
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

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index d8b4b1df2fa8..fbfabceb29ac 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -485,6 +483,8 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }
-- 
2.56.0

