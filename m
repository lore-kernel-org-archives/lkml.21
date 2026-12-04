Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383056;
	b=bfew6XK7tUPgwmUgXXfJy2qZCrzi062kiqGoH8gdkJrcuWpB7ePK23zTIc87YYW9ympj
	 S4KxO/oSF2EqjSm/2UvWGivzWjR+uGYNjzLauB6goF9irikDSMOpv6aKJoj3e9iMxpaKn
	 axnVwJukTKBcPTd+r7VeRaguW1H6TUpZAV2UlEyROiIMAeRBCGEIrsTMmRmc1HfralVUL
	 EBuEQiwDusStDewFzpwSKmqUqN5SVkpH+G1RrdmqEIwqFZr/d8Ox0RMDiARcYLyoYeBkc
	 pvT0MUOQUKl+fM6AXZkG4eTfkN/w2kD9nJChOmumg0L4o6GROb0EfBdSFMYriDyu6ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6VeahxL0k8HXsui77n6euN4suawZKZw/Pd9MiiY/cFo=;
	b=NxSyI4bycR+LP5L1GKTpQhPxEWiLxc34caEj8X6LlczLjYJ9QbK3lUnJrAv4f2+BstIb
	 oaz4jEWTMfWO1idBtX26P3h05MGLSF+rtBlkADERqZMNVn0n+wLh84hD5Z3ncWhM0aamH
	 qpHc5Asm30my8IzR7HUM39yFl2EdJW0zFCLxMvFGV4qUb3IVYLlEiugnzxBGVb3mxYDnO
	 abJ7ex+cVYMCDk+xVluxGdqOp52Jm+K7U2rXMLqxMSF3GwtnBVlA6d/VXRtQ+vJM9bjA8
	 /eM5Ilp094nERcZnNhwBWGx9+JAOwEfKKRvMzY0mfKEG4coQCBhkip4E/xUHtRFGW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfqYSq2a;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B89606A692
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B89606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfqYSq2a
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a05b210703so453301b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383055; x=1796987855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6VeahxL0k8HXsui77n6euN4suawZKZw/Pd9MiiY/cFo=;
        b=OfqYSq2aXRvexBuMoVVuMXvdvD5Z/U9OZCr2mSPrjJEej2p/LK3/ZTwbWZxF3hO3my
         HlelN7yOe9wPsNTRW73kkC93vOxJBXUKGr1huDMqRKFEDE84ri50/r3mrOSaiZupggw9
         VmSDwYiGmKJIV+0VvXOln2hG3wpvcj3GiEa9iZzWwGM01RGDyOCI9CgwC22rJij1+CWX
         pR9hgP12U9hJ4oEQ9LniyQ53rYNJWcQj9d7BUpEIo3KGp4n+1aHbQ1BzSpLkSPN0SVJX
         fBBPzA7BSOrVQCvjXokdxfhuUOiAHxqaDTbjgi6Mw1ncNdZ+jWT8VYWotNXHT3hQI0JM
         fhTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383055; x=1796987855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6VeahxL0k8HXsui77n6euN4suawZKZw/Pd9MiiY/cFo=;
        b=pFR18xjNEFT9teBA+di4Bi7B+SIu2fJmt2kkrVy02PAtxzBPlvscmwIE3N6HkSnN26
         XSsCVU9wOFNrq3Zl/iraTkQTdtgC0lcVx0yf/FiAbdCJS0vK+mw4mJKpWQlqwopb9Qp0
         ATtDDkTwA+iWLjf5PUI8olVrZI/wKFbAAInpUTifHFJAlHYvdmcG6byAD3lj8wZcAzuL
         CwQDIt7OGJ+Vr0a6uLLsyhFL0CRWgnKch6Xci5eiiFipbiKtJwzM3xRSeqgE27W2Jk2V
         K6D3g13KbvN59dYJeh2sKF4NDFrMy8MB5o7IKUot1YrjhkeMydLagvWYLm9kvyyiWN+r
         xItQ==
X-Forwarded-Encrypted: i=1; AL+hErGLuiUtdR4wG9Jrn8cb7rdY3qIaTVb2Ht1CDZetJ/0qR0CJ+1YB1Pl8Id0H5xW+9l6GyII69mHdtc53lBI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/EAaPNQS8xyWb/B6WLnM6J7L19upMdLeZTLRCst8O4NlIOGkQ
	lugDZMkGseAHrafki4fmXrsR/qOrR09HPadCKnTEraz1rLaHj8vYr45D
X-Gm-Gg: AZFdTZeJUK+avVGNmsDC3l9RSTrl4IpQQ9AZLdjy9EHrMiCHyxvjRkVeJ0DawrRhXHR
	CNrkdI3HghUIVxz5geYP1g6GMqnU0AWLnGmqrn3SLVw54lMZd+VolrEZM13nKx+xaigO5lUWLao
	f/TRppS3PpvSqtZ0IpmIed+m1ijqN0wr4flfA0LBvkeMMVyEKx8bxU8wu2r1Povg50CCvSj1A2n
	aZdDjA4X6j7YspBmn3YkPKxeXde9ywxiz1ff4iqiB6PxnxYxqejrdlYbtmwpU63puFTWDGjaYi1
	6yBaxYeZDhniFj/ZJqkwhyww8UMm7U3aGyruwrB772iUavOWmZ/BuczIndUt/A4OVq17ey08Xg3
	pFac9iGTl5WYrCok8LqwK/Klu0XVpLMuG7XNLEj3TaDBvaSH5SFC6ZO7JbjNLK3AhhVy/DydK7Y
	8keg4huBfkL3KLObnKpU4STO4EbewOAef/pw0SddjD2RXFJ6Jz4vF2p/RHN59QggyysdvRItRVn
	kunxm9qt9Y6ZCiuMDIgR0WR1qxieLL63hLasBNltQyY7aj20JbXbWJCIfyLN3EFsuolpDr5lILY
	2yzL8dg2Fz9l3Ybe6PtWOcNh/ekIUoSsXpdH20mTTZuFHkn5sla8gYqMLAPQVQSIJ5pUYRlyuGt
	Fx3lMhn4iZMRgwMaynUTJxEZY019OLiZZgztPKCckh/tI
X-Received: by 2002:a05:6a00:e0e:b0:8dc:e532:d65c with SMTP id d2e1a72fcca58-8de2ca51acfmr1740461b3a.17.1796383055022;
        Fri, 04 Dec 2026 03:17:35 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:34 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 8/9] ASoC: amd: yc: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:16:43 +0700
Message-ID: <20261204111644.63432-9-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204111644.63432-1-phucduc.bui@gmail.com>
References: <20261204111644.63432-1-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the ACP6x PDM DMA driver to
automatically disable runtime PM when the device is removed.

This allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes in v2:
 - Enable runtime PM before registering components.


 sound/soc/amd/yc/acp6x-pdm-dma.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/yc/acp6x-pdm-dma.c b/sound/soc/amd/yc/acp6x-pdm-dma.c
index 3f8c73a1f182..99977b44bc9e 100644
--- a/sound/soc/amd/yc/acp6x-pdm-dma.c
+++ b/sound/soc/amd/yc/acp6x-pdm-dma.c
@@ -381,6 +381,15 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
 	adata->capture_stream = NULL;
 
 	dev_set_drvdata(&pdev->dev, adata);
+
+	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
+	pm_runtime_use_autosuspend(&pdev->dev);
+	pm_runtime_mark_last_busy(&pdev->dev);
+	pm_runtime_set_active(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp6x_pdm_component,
 						 &acp6x_pdm_dai_driver, 1);
@@ -389,17 +398,8 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
 
 		return -ENODEV;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp6x_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp6x_pdm_resume(struct device *dev)
@@ -448,7 +448,6 @@ static const struct dev_pm_ops acp6x_pdm_pm_ops = {
 
 static struct platform_driver acp6x_pdm_dma_driver = {
 	.probe = acp6x_pdm_audio_probe,
-	.remove = acp6x_pdm_audio_remove,
 	.driver = {
 		.name = "acp_yc_pdm_dma",
 		.pm = pm_ptr(&acp6x_pdm_pm_ops),
-- 
2.43.0

