Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118292;
	b=g3kJu3DGXih5R94qQr7/nL3dEjfQu1XQpfr4dBZtzNbkLhpPK3NnUPBWa0YpcmYocV0h
	 lhoHX/6FZADdMfbV55twEMEHov33+8m+T5TSMnQMgi4T84vjOOl1tQ9iwQwBS1X6ZQZeK
	 qFbJCdXOKy3qCgJ4MsZPatEDVID7ykkWUtNXdomoMlmXbOvuCPiil4TuKUdkjvJdHs57Y
	 DCSbGTlV+5Ej0VDOJTKjcgqlOBZjqQKAICN1g5+MjH8BpvihehCvj2hFk+0nL3/nDyLII
	 Mu5Q4CjnGZjLkPXrPJhI+xWm7EP5bpC1ClgFHVDmGonYxhouZILSFHwYcxpYQRkPOOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QFeVU8LaRLBoAyeYC9oFJbCo36Eh4juGSk2U405mai8=;
	b=zDw9daPAAIsttkZfx+NFLTt91mhZNghgG5YHNi20hW5cknJG33RVaF6TrvQxV91ZJyAT
	 jz3WBHL+NyQTN5ldoKBC8YBGCCauxtkr85PE3o04lYgw4+8YqRM0t39vpFVXez+tJNrIW
	 a5WXYBsoT5zIJyiuYcvTyGf3rP8x1fT6Xw2dsm3cWxgBvlSo7um6xTh6Wq3VWXtTyATrJ
	 hh7K8KZCU2nZKIbd0QAhdroZ91evSWha02ZOC8udCDoWw2lG0gfhMAo8KFxE5+zerGCx2
	 VCb8WSwANOGNyNT86eFA914+Kqs85eHBesDaZ7RFOAX8lQmuOFzXSO1zDamicTxF6jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDsL2yjV;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323AA606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323AA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDsL2yjV
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so6517860a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118291; x=1796723091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFeVU8LaRLBoAyeYC9oFJbCo36Eh4juGSk2U405mai8=;
        b=qDsL2yjVfvPP8PWm5TUfSm1fWqyq+Z6sqyrm7T+7rUGC4O0EDdBVYkl2u0Uh2bzT8s
         mpIBsfJLWw70didUkZqBc+exDDqi6CgH77ZNJEBqI2tCo+3MQeQUGvNbwdpb55VnEJeq
         mq4lkOo+LSiYrX5BMcZPTMUA7ckRXDynXg408uDkAzKWio1IhtFoWlpsPyYhaitnIhG+
         uC4HmJ3Nj8OUG27s5HBx5mAQXOCHI+/zPQZBwKaccntyOs3lt+FGoYjx7d98Een/zIKs
         gqSWZa4jjhlJQ2FcLnuYieMFw6blkeMljG9naoHFpYiXoZkQj+CdBB3s2sk5THxb7BJP
         5BLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118291; x=1796723091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QFeVU8LaRLBoAyeYC9oFJbCo36Eh4juGSk2U405mai8=;
        b=inKNAXRCcytJJzTGl9y65GClhGyT8qQvLyhnPTeCvzszon6jiI6NcpQg+h+gxT4C4r
         DfBu314890Va19SDyZ9qOjGFa1UqVq1+jH9+Sz1TvHJi4iIvNvFI3RgOv113nRB5WZ+6
         hwzMP3IpfhxTwrV2tq03DPb6jTC57DYJdZthQTbbfLdrKtoxDxPJsLEnB5Ysk6Tgj7di
         arqzvnVxb+yzVhSyNgphB+9KogALRfZcmFl2eU7J5dQOYSiZPhZGZqRNs34Br7z3WX7b
         15fg7G2gT1YXgUFFjVCSOkAPufQfm87cZ5aIxPS7INSSdh1m6KL080zYzTugKuyxhuC4
         obsg==
X-Forwarded-Encrypted: i=1; AL+hErH+g8SCIXZQVO8zvg4OABw/zhfBxQ4IQmEMLUJeKxbxHQ9Y7ivpygflo20qhN5z4vpJH2iifXQ9XQOX5Hg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LoRrvt6I+fpp+AD5kJM4hMDBg7sWezZDZo0gakiOa+n7mPPAl
	nj9acKAwu95Wx/oTuIQtm0r7zNINMJk4aj1YhhavfxscSOA6lsOtxDs6
X-Gm-Gg: AZFdTZemRu69EE6OsFygGCmemcn39ztZkLtkwSc+juYiS21DXWsmwRhMeGtgOQ8OprE
	fThrX5eJxEoAG/4kFUv5YKBseRKU/DFTtdhU6p+rngxgQOtNtQDnN9UAwItBOTglip5xROyF9Sr
	hOPkPySR4/sjMJsemoBrgLQlPpiBZp17KjdSP9ELtwtew6GNwgJylddasS4Catbvt9ke0Aqj3OS
	xHxg2cS7wkR2xqjma/wjXraiLddnd20m+z/TsWhoAAEAjGkNTl/Jcpm1v+AMm+Mvl962MhVNVVq
	ZXWVz/olm8xYJE+vMWfIM9d2oB3fPngN+hB5/dtyakaBXuXZ5b64XML2nBPgeucKEjc402a5DsR
	E7B/MByrowbCkXxaYt4xujbGG7A9dnbwHXUhgYiEswl1DnRgNmrNu4mq1YtneCGesLywxvnYVxb
	N7osmbMp0B2DQopjcJeG2WOHCzPWuye8pfhWsVqpMzStGCNJdvVP33v/w7S+sPIUfxrJzfcSIzV
	n5VGmIo3cwr/jbSC1Ifn6ErD5XFYWDeyuQiPakYphdOVxaTlIodJSSR8vPzm8QM9+M2Org1iS7l
	YTiq3foudS/8QGjMvMNlP/qRc0ds2G42AvgO8yjmTE5Pz3DSN7Q9rbeHBzkf0D1IbQViWCwlE34
	cXaCBgz8pGNUwQ+CkhmYtRy9OsLawUpvh50fD25L3f90p
X-Received: by 2002:a17:90b:3c83:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b5aa21c791mr71525a91.49.1796118291338;
        Tue, 01 Dec 2026 01:44:51 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm41309113a91.10.2026.12.01.01.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:44:51 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/2] ASoC: stm32: spdifrx: Use devm helpers and drop remove callback
Date: Tue,  1 Dec 2026 16:43:42 +0700
Message-ID: <20261201094343.26675-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201094343.26675-1-phucduc.bui@gmail.com>
References: <20261201094343.26675-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Use devm helpers to manage the DMA channel, DMA buffer, runtime PM,
PCM and component registration.

This allows removing the remove callback and simplifies error
handling in the probe function.

Reviewed-by: Olivier Moysan <olivier.moysan@foss.st.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/stm/stm32_spdifrx.c | 67 +++++++++--------------------------
 1 file changed, 16 insertions(+), 51 deletions(-)

diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index f6f7d4aaa94d..467c3c583a00 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -396,24 +396,16 @@ static int stm32_spdifrx_dma_ctrl_register(struct device *dev,
 {
 	int ret;
 
-	spdifrx->ctrl_chan = dma_request_chan(dev, "rx-ctrl");
+	spdifrx->ctrl_chan = devm_dma_request_chan(dev, "rx-ctrl");
 	if (IS_ERR(spdifrx->ctrl_chan))
 		return dev_err_probe(dev, PTR_ERR(spdifrx->ctrl_chan),
 				     "dma_request_chan error\n");
 
-	spdifrx->dmab = devm_kzalloc_obj(dev, struct snd_dma_buffer);
+	spdifrx->dmab = snd_devm_alloc_pages(dev, SNDRV_DMA_TYPE_DEV_IRAM,
+					     SPDIFRX_CSR_BUF_LENGTH);
 	if (!spdifrx->dmab)
 		return -ENOMEM;
 
-	spdifrx->dmab->dev.type = SNDRV_DMA_TYPE_DEV_IRAM;
-	spdifrx->dmab->dev.dev = dev;
-	ret = snd_dma_alloc_pages(spdifrx->dmab->dev.type, dev,
-				  SPDIFRX_CSR_BUF_LENGTH, spdifrx->dmab);
-	if (ret < 0) {
-		dev_err(dev, "snd_dma_alloc_pages returned error %d\n", ret);
-		return ret;
-	}
-
 	spdifrx->slave_config.direction = DMA_DEV_TO_MEM;
 	spdifrx->slave_config.src_addr = (dma_addr_t)(spdifrx->phys_addr +
 					 STM32_SPDIFRX_CSR);
@@ -919,26 +911,10 @@ static int stm32_spdifrx_parse_of(struct platform_device *pdev,
 	return 0;
 }
 
-static void stm32_spdifrx_remove(struct platform_device *pdev)
-{
-	struct stm32_spdifrx_data *spdifrx = platform_get_drvdata(pdev);
-
-	if (!IS_ERR(spdifrx->ctrl_chan))
-		dma_release_channel(spdifrx->ctrl_chan);
-
-	if (spdifrx->dmab)
-		snd_dma_free_pages(spdifrx->dmab);
-
-	snd_dmaengine_pcm_unregister(&pdev->dev);
-	snd_soc_unregister_component(&pdev->dev);
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int stm32_spdifrx_probe(struct platform_device *pdev)
 {
 	struct stm32_spdifrx_data *spdifrx;
 	struct reset_control *rst;
-	const struct snd_dmaengine_pcm_config *pcm_config = NULL;
 	u32 ver, idr;
 	int ret;
 
@@ -978,46 +954,36 @@ static int stm32_spdifrx_probe(struct platform_device *pdev)
 	udelay(2);
 	reset_control_deassert(rst);
 
-	pcm_config = &stm32_spdifrx_pcm_config;
-	ret = snd_dmaengine_pcm_register(&pdev->dev, pcm_config, 0);
-	if (ret)
-		return ret;
-
-	ret = snd_soc_register_component(&pdev->dev,
-					 &stm32_spdifrx_component,
-					 stm32_spdifrx_dai,
-					 ARRAY_SIZE(stm32_spdifrx_dai));
-	if (ret) {
-		snd_dmaengine_pcm_unregister(&pdev->dev);
-		return ret;
-	}
-
 	ret = stm32_spdifrx_dma_ctrl_register(&pdev->dev, spdifrx);
 	if (ret)
-		goto error;
+		return ret;
 
 	ret = regmap_read(spdifrx->regmap, STM32_SPDIFRX_IDR, &idr);
 	if (ret)
-		goto error;
+		return ret;
 
 	if (idr == SPDIFRX_IPIDR_NUMBER) {
 		ret = regmap_read(spdifrx->regmap, STM32_SPDIFRX_VERR, &ver);
 		if (ret)
-			goto error;
+			return ret;
 
 		dev_dbg(&pdev->dev, "SPDIFRX version: %lu.%lu registered\n",
 			FIELD_GET(SPDIFRX_VERR_MAJ_MASK, ver),
 			FIELD_GET(SPDIFRX_VERR_MIN_MASK, ver));
 	}
 
-	pm_runtime_enable(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
 
-	return ret;
+	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, &stm32_spdifrx_pcm_config, 0);
+	if (ret)
+		return ret;
 
-error:
-	stm32_spdifrx_remove(pdev);
-
-	return ret;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &stm32_spdifrx_component,
+					       stm32_spdifrx_dai,
+					       ARRAY_SIZE(stm32_spdifrx_dai));
 }
 
 MODULE_DEVICE_TABLE(of, stm32_spdifrx_ids);
@@ -1052,7 +1018,6 @@ static struct platform_driver stm32_spdifrx_driver = {
 		.pm = pm_ptr(&stm32_spdifrx_pm_ops),
 	},
 	.probe = stm32_spdifrx_probe,
-	.remove = stm32_spdifrx_remove,
 };
 
 module_platform_driver(stm32_spdifrx_driver);
-- 
2.43.0

