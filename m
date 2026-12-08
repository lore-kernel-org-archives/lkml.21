Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743371;
	b=a9SnWQw9JV0aVVJ95ORmqAzb6uJkdfMj1I3HZokBY56CzQ1hNnJZzGCEckSduqydVpky
	 BL7PC1NGLMwGolzSo/+e/oTxGXzHK358bry6g6dB3psPfUrQLd7T4NOYzFpKC63ZmikWL
	 It+IYDlYDk05PFtCG/0AWopiaxdFCrFU5UBsIKZR6CBmYUxM0uxOuTz4QvXQXPgxmFfJu
	 KjonM1TQgzdeKpJoKoOytCvhMqTPIgfRgxbAW8kXlRvDhsiMwm3DyOHpcWB1RViABiemV
	 A+zTIFC13rUg9YxtVcil/Gl3/IK/cTQQiQi74+yJSb0qtBFkrgzlS2F2Heln0IkYhyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XQZTzGKQIAyzv54L0eJsZH1lDA/9emJrLepjr51qiSg=;
	b=MmV7309JDcnDUurDBVUwf2MdrDLO6WujoqJVy/xBqrvuy4D7+AQZb3bdqCxW34th/Qcf
	 ibnwYznb/EcskZY5yBtz0n8vR6TFtRyAFtVnOAdCO8AAXit+up7+Pc+0Mwb9eBOK0ybcb
	 ZHyGXL1EBpq7PC+J5/JdCUlooaHL5G9OfZvfnFGeqGSyi+fCZenRoAKvkXRjIM1CumxUV
	 mMQW15kEXplk/wc0aL7w+wfYhI8MNnlcpWeGBBhX4mXIazzkGfTgQBkoI6/bRhPYiRczN
	 Ga5/9/TUWLUtodWfN6h/aZnTsU9dbSmeH5VtKQXQuLz2XYSoULMgMznG9FWgGB9BTEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b7zHZSq+;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8168660A3803
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8168660A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b7zHZSq+
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso1519203b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743371; x=1797348171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XQZTzGKQIAyzv54L0eJsZH1lDA/9emJrLepjr51qiSg=;
        b=b7zHZSq+eLDd0dZ/VTHtujxQJ9IkjJ5GK6sLFl71FXfkHQsP7plkR7ayWVCvq1ezd7
         SHDKyr1w9n9h2MYWWhRHOngasr/ecd24zUn2Nwx5dBG6My65n+cMXwJFV/1GwYZj6miN
         cWl7nAuCwuC8xv2mOiYHeZfYe6EXgTgZhAGoFlnRk1EJpunGeNR1tEdWHZrx7hPv9C78
         iXVwDiKvlLejP8AiCrIvzeRwL5SXbNNGQs+M0pLDTguDkHjLdDabNvyeAAmmlhQFz/dr
         nLp8ZAJqQByn5ild9Y/QEqvYDyGkXgPp0jxrvt7qA0Hlkre/Uju5thpvu0Ev8UigTOc7
         wEGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743371; x=1797348171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XQZTzGKQIAyzv54L0eJsZH1lDA/9emJrLepjr51qiSg=;
        b=H1oweTGQfMapvFe3zzthz/Nar7XmjOBC5nG5nXF4twYtMNDUmz7N3lM1H4L7N0qHcR
         3KwiIaMXjomGp7XMwDzYOIZHvTiod29WYSXJ5Np5969qWx1vL126pYzspc3WT6CB6ygA
         um7+2JOZusptKygnyklNsKPxbK3PiUS7ul7ror7vx+Rhl64TjR/abKgFYrkjxmZJRe1A
         47YWSCoI9O+Qrioo8PDkXKdnPCr/KNkTa8UDUpIcixhJLhTVpnHdWFhp2GOJwVIZB2J6
         TCHpjoLGWfeOZGHpgv8L/daV/R3r/aSM3WfUqllPu+/E0YPgdvsR4crX83qiYeShPBjc
         RdlA==
X-Forwarded-Encrypted: i=1; AL+hErENdKs3sva7nFO+T9lICXxkk09h3joEoZBejsP8Nl5GcRcOuJTZ/YHDcGsXiwDRa7B/j5lTj+zvsGFGdN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGny11OKIQlBAyVMyc//Qxr7i4NU1mEH+kDuWlhyJ8yjRbTdbIg
	wzxJOB0JeMyewJbzvlVQUU8Xwsqw0qFVDUIggXMx77Txnb+pMNW92EzD
X-Gm-Gg: AZFdTZcW1kwLFfIvdj8wzeR7KysIELGzsXRlq4DGvW22A4Nw7ILgxj0hR9h1RP5DQ4n
	bypzGXa6bg3G4mVo3v3CX2vI2vAlHC+HL/SMcj2nnGx9oQ4CbmUt0cPUALgZhBIgw0YFXgHSWkr
	qhJvgC7kQDeKHf8RS6qRsUTPE8r+YbeTlKdZ6jg7l8vs7nOQ3VZDoxef7gCpP0D6/KyVmdHBDim
	Y8/VGyIxus5dHLC0tPuZlrsP9qtylEdTevjkvD+jBHUcpItlD8+lc6tMoqbUEuIQqj9oPQc9zwv
	Qw9mKkMUx7dXDoAD1YvuK82xoGLzQLZeiy7fp57CC7ChR92BCL4t5gIZZJrMXSEzEejrsvMhI87
	sIJaMBmGJ21nROuIz/oKNGztrbtcPhth59TYEuHzsWwssY9VcvdG4nESEeYtyoZ7PXLBBntj9gF
	nOyb+oTJhhVmnxs0n5W58vL3K6e4FkEtzzcK9rJf/7xTIcMcxGfUrBPgXjyPMHlIAvT9vooB8CC
	hOJMH4WRGD5H+s7jKyEj/vn2gZBaFmzCBR4W/EQwX6S740SP7CrUSzEuTuF91XmWCcPhIbUt0V6
	zmkeMpP2HuCyCUl218ula2uYNQsFY38=
X-Received: by 2002:a17:90b:3ccf:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3b5e0697bf8mr12774324a91.40.1796743370832;
        Tue, 08 Dec 2026 07:22:50 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:50 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	Stefan Roese <sr@denx.de>,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 28/30] dmaengine: altera-msgdma: use channel BH helpers
Date: Tue,  8 Dec 2026 07:19:45 -0800
Message-ID: <fcdf4608c8994bb4442e45dd5e4ca0c2d840f329.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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

Replace the device tasklet with the per-channel BH helper so completion
handling runs via dmaengine_*_bh.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Acked-by: Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>
---
 drivers/dma/altera-msgdma.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/altera-msgdma.c b/drivers/dma/altera-msgdma.c
index 412f4bce1d4aa..c3194291942bc 100644
--- a/drivers/dma/altera-msgdma.c
+++ b/drivers/dma/altera-msgdma.c
@@ -170,7 +170,6 @@ struct msgdma_sw_desc {
 struct msgdma_device {
 	spinlock_t lock;
 	struct device *dev;
-	struct tasklet_struct irq_tasklet;
 	struct list_head pending_list;
 	struct list_head free_list;
 	struct list_head active_list;
@@ -684,11 +683,12 @@ static int msgdma_alloc_chan_resources(struct dma_chan *dchan)
 
 /**
  * msgdma_tasklet - Schedule completion tasklet
- * @t: Pointer to the Altera sSGDMA channel structure
+ * @chan: Pointer to the Altera sSGDMA channel structure
  */
-static void msgdma_tasklet(struct tasklet_struct *t)
+static void msgdma_tasklet(struct dma_chan *chan)
 {
-	struct msgdma_device *mdev = from_tasklet(mdev, t, irq_tasklet);
+	struct msgdma_device *mdev = container_of(chan, struct msgdma_device,
+						  dmachan);
 	u32 count;
 	u32 __maybe_unused size;
 	u32 __maybe_unused status;
@@ -748,7 +748,7 @@ static irqreturn_t msgdma_irq_handler(int irq, void *data)
 		spin_unlock(&mdev->lock);
 	}
 
-	tasklet_schedule(&mdev->irq_tasklet);
+	dmaengine_schedule_bh(&mdev->dmachan);
 
 	/* Clear interrupt in mSGDMA controller */
 	iowrite32(MSGDMA_CSR_STAT_IRQ, mdev->csr + MSGDMA_CSR_STATUS);
@@ -766,7 +766,7 @@ static void msgdma_dev_remove(struct msgdma_device *mdev)
 		return;
 
 	devm_free_irq(mdev->dev, mdev->irq, mdev);
-	tasklet_kill(&mdev->irq_tasklet);
+	dmaengine_kill_bh(&mdev->dmachan);
 	list_del(&mdev->dmachan.device_node);
 }
 
@@ -847,7 +847,7 @@ static int msgdma_probe(struct platform_device *pdev)
 	if (mdev->irq < 0)
 		return -ENXIO;
 
-	tasklet_setup(&mdev->irq_tasklet, msgdma_tasklet);
+	dmaengine_init_bh(&mdev->dmachan, msgdma_tasklet);
 
 	dma_cookie_init(&mdev->dmachan);
 
-- 
2.43.0

