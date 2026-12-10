Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903323;
	b=ZWyNBzlHmy98tx/R9570qEjjVxw3u5/VVOpAT1Ga1g9TBniKDujuqPHHBf6pcvQ9CpP5
	 bSG1YxBsgrM9a9n+SvnCnxCTbrDEo1aTCTc92iYxB+NHviOTa0OQZ2pKKjmVF5Y2eYqq9
	 bYDXyCaMsSllxSvgWUdrSEDbmxeJYU5ROI6x09VJ/iYy8PfU8Z56MD92JT+slkfW8enYs
	 JX7ag05RvU+ylk15Np+ROPuVzLYxqbLHZuslLNliXGS4u+J9OXnDWUj1LyNdyD5sop7wP
	 U3DhB2jcnL2TrS5h+pGAvxSMlvLlGUW5rg/+vcqB3Q7zWkLyrpLeawsbngN2C9cCz6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsLS34SxoOT5un8u3lkO6KoB6JEGt+a3+TGpsr/zCUw=;
	b=KHvERUAeI/YAQf5YBtm1DoYTkf5Vj5uIHKSElXgAskpVjdXUFBR3eQMk8SVqOmObpuHn
	 dti31BD7PixWys8Vtn6oxMfQx+uZKsHqciEcvmdniNHqpM989m9VeY6SeLSpewBuV+/fV
	 JiaI3Kdgajh9vcRUWC7yExt86deQYZJn1p6J+8gkGdWsnibKOgJwOgzPUOTY5YFUafqL6
	 1YuIHO7/GAhOXmagsXXmn2kLIErKJPHsSDA93b4gvNQ+jjnBlKrF892uFGv71L7/TgzVH
	 yF/U+jlDggLP4lyuhZkcIPHvJuKHCi8J8mbTmoJDt+YicoCcHaF0j9gDxfHbl3eLlqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIJRwVYO;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B516F606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B516F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIJRwVYO
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0426a65e0so12435985ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903322; x=1797508122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsLS34SxoOT5un8u3lkO6KoB6JEGt+a3+TGpsr/zCUw=;
        b=wIJRwVYOBr5bHt6tNTbEYBg8EAmXhzoZhhgjO4OgNSJrmDmsotlUSsV5035DVxwZp7
         94XHRf9YwZ564wKuLgg2sifYadf2qR8UeozJ4BxRfAGNv4vvmKAJLUMMKhBX3dGYEDIJ
         D6xzTaR4GXQc8XKYkf3W9WynwnEFJnZEyVKCJQxRuujuZIIFbuM9qe4sZbajLpBjGVCH
         lt33KshXHYGOXdwuyNR8gMtZTSfUSdW0kZrLe16oyr4Ce21IGhtbXWmtKoEoPALlQQg7
         Wnyb2LymuCQZ0zc+SHlXyAyodjL6Q/zPiYuIDas0Gl1McM2Mu93hBJ2M/2+mMZzjJ6Q+
         +Lcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903322; x=1797508122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsLS34SxoOT5un8u3lkO6KoB6JEGt+a3+TGpsr/zCUw=;
        b=yFjAFP9A3vHn+a8iXS/SC1h8wXOjW3OW0JRocKOqM0szU39z1KUCJg+pTTF7tXVX+C
         dFNupWm+CmqgRifWGdV3NkzYSOSe++85sZmjUJoyBEzH/8BBWgPY0RtJ4z5HIcNro8Bh
         G9i7SXmDLst1dpVBMKZLvPK9fCobC1Rp7C23oWzRaxhbfUaY4oV12+GlstH29Hn3RjzD
         mwd2BXSkvhioMF+YPjOlWc7yxKyUMo5A1nf47HiZOedvPYCM64bRgrmVIOD37QPcRfts
         jv6byzdwUG6LmtxQB3fkrnO05skrKbPIU6ZKa4ewi8c+gBLbT97fGM1FhnbYsS3NnKxm
         dnOw==
X-Forwarded-Encrypted: i=1; AL+hErFw4dlmIp2StE+LX0p3CtaS5ZzHN+6nxuLgu0hhaHpYILqMEdFCrAO28fy6gjmK1CYnwft4XRjmOS2g+Cs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHreqMUAc4SVX3wK6+ETSebnee1uCj7NhaHnoBnfHPRvNUJ/3yV
	Q2Ly5aBsJgOA0DLXTd8HPoaITZuoyBX+OQKKvvrp+SqQhsu96hjupBGE
X-Gm-Gg: AZFdTZcBUgnuAAe+RTcNRWcHxqBMOKelpWXXes7Ztbr0MzYnWzN6RUm/rmsN7VQWDhL
	SJTIUkNjgfnRXTuQxu5FJXinRF/tmOeUrY6K+9Od23EHIRz8VHGKbS4w6pKQ1BtOc5MnSXLjTdr
	0NPm/07IO1wSCefjur1iA6adS4gnhi6Cm++YVqxGzE86oLeBbds1hpt3/GoKT8rsj7hlbqMy2i8
	VoAIEWY9+Wscq23fb8m4yVLqDpwqlWCEbBqD1LLM1LLhHzOPlgwTsnBVob5c50tc7zqfyrU1BrZ
	2ZbUtG4ZghvDyLajEfau58w0modby1q7IqaB3UuaNBO9LP4relRjvl4Fj13eDWfyHCH4DjNm+/t
	8P4sT8m8NyGOCSQS3GLUQDL3OU0fWzsOjeVRuOfzmrPfH2KRW6TViieUYaMuxFVWCtM9ASGM0kE
	dKpgOFUnE+IQQs/h/qitaGq+6MtZiV+AlKhbAueKlJfPeqc5SNKfGgAUUnem6r6MgUERrcz2+Yx
	92FGoKFBD89nLPS2e9UugTZoLMwyJ4rKLS0sY/MJujj5fULj7NukswaLC9gej0XKNyC1iPWBtZz
	I2eFGzfmJy36XMddrOI76LPtIN8UX04wRrbq88PPTo5pRvk8GiSXjl2Qz3RIMOfq3JdUgmjNY4T
	tCFPWqOU8aoHNQJTE6Uh/ZiWoHJWTDlluLZsy9yYTcvVY
X-Received: by 2002:a17:902:e884:b0:2f4:2c5b:81bb with SMTP id d9443c01a7336-2f42c5b8246mr56466295ad.30.1796903322013;
        Thu, 10 Dec 2026 03:48:42 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:48:41 -0800 (PST)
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
Subject: [PATCH v5 03/10] ASoC: amd: raven: Use devm_pm_runtime_enable()
Date: Thu, 10 Dec 2026 18:47:58 +0700
Message-ID: <20261210114805.355101-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210114805.355101-1-phucduc.bui@gmail.com>
References: <20261210114805.355101-1-phucduc.bui@gmail.com>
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

Move runtime PM setup before component registration and use
devm_pm_runtime_enable() to handle runtime PM cleanup
automatically, allowing the remove callback to be removed.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
Changes since v4:
 - Remove the register write function following 
   Vijendar Mukunda's review.

Changes since v3:
 - Move the mmACP_EXTERNAL_INTR_ENB restore before
   pm_runtime_set_active().

Changes since v2:
 - Move devm_request_irq() back after component registration.

Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore mmACP_EXTERNAL_INTR_ENB in probe functions.

 sound/soc/amd/raven/acp3x-pcm-dma.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 700c0ca20e18..879c7b456fa9 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -408,6 +408,15 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 	adata->i2s_irq = status;
 
 	dev_set_drvdata(&pdev->dev, adata);
+
+	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
+	pm_runtime_use_autosuspend(&pdev->dev);
+	pm_runtime_mark_last_busy(&pdev->dev);
+	pm_runtime_set_active(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp3x_i2s_component,
 						 NULL, 0);
@@ -422,19 +431,9 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
-	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
 	return 0;
 }
 
-static void acp3x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int acp3x_resume(struct device *dev)
 {
 	struct i2s_dev_data *adata;
@@ -517,7 +516,6 @@ static const struct dev_pm_ops acp3x_pm_ops = {
 
 static struct platform_driver acp3x_dma_driver = {
 	.probe = acp3x_audio_probe,
-	.remove = acp3x_audio_remove,
 	.driver = {
 		.name = "acp3x_rv_i2s_dma",
 		.pm = &acp3x_pm_ops,
-- 
2.43.0

