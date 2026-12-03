Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291179;
	b=RzwFQZ7OcHFNMBTvvVUGoH14wDpULR/p0H9nyXc/O7xQx6FF+8qo1iEXCKFCgU0f/Eke
	 zfB0NArxlzLRHhJi/ZoCLaiF5raKLScXXcTM29D71WaTQXwUejhdE1u4F6LmO858TZoxs
	 GlKlsf27uPOC5vG172YtYT1wnpLrsL4mLW53REER5EHqgaq0ZJE18Ka2TEuUONQWYbSj3
	 oLPdLJhGZSzLG6zHdRhgzGIpZZeaWspcjNaAjehwsqFlSMNEXGP2tAG1tUDL9wgjYcDxX
	 pvMLn3OCKYGuYJC1acZZlxZp6s8532wEwDvaxX6MjTepGtC/9J1KkxrD0MFD5LhO3bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4v/c0Hjnt8S2Z5KHEpAaF/fMRQ186hXNQuL2ML9cCxE=;
	b=ONsptLpAWC4QXGwj3ScHJFhr4GiWfmFVJ7JRLUSS/3axGAar5a79CJdamY9mSPdAlBrr
	 91G90gjCnOqit9bZEHYo0DSTtXpKWZMDxAEvv/pOweZ/Az5G3wNg5nRiwrzXrBUn8LiPx
	 jdoXpIbO+30nHsl1amr18w9/9TMiu8QKKG8egOa06KOlph4KAN5r3Qy7Jc7Ros0YitajA
	 CfGDJYNX4Sydfr2RV1UY9aVkHMJlceh0kT8uhRNVjOg0wuqisuEXKPqdNB8D6rPJVidhC
	 SKhHVy+0mHYcKTXcQCZq/kloFuAD7HELIbBar82kdCzfR0kxn9fl+r8EYnnehn+mN9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pMnPJC2/";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 436E4606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 436E4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMnPJC2/
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so7587831b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291178; x=1796895978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4v/c0Hjnt8S2Z5KHEpAaF/fMRQ186hXNQuL2ML9cCxE=;
        b=pMnPJC2/JA2StHleOtSTmXQmSML8c6vK+JVxzz9+klRyHE/LFz+3VggupqCB0gL6+X
         NSh0EtstDHYANEios5+JqzmQ+zvns+kkQq8iw4xrrhAo/6Cy+MAVQGIZwVUWTQF0hPFN
         +1vkl178urDhiiU/BhwWqvGbZkCzDu+dwL1pz7vYEMY8P3Vsv2jbHxoAgPKNAS7egzWy
         SSABvBT0eANt3KCMMFIs+jrwrbfCQh9SpNgZfkq4baUcHa6DjOagH4vS2mqzpqiseDha
         H/VaP0UCTyGd3BfjFrvt3xfwmSJL1eJFY5VtHr28VfSkT+GVdvVXSlqc2rhl4bzuIpZS
         30PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291178; x=1796895978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4v/c0Hjnt8S2Z5KHEpAaF/fMRQ186hXNQuL2ML9cCxE=;
        b=s5IFNS9yOq7JZkhI28qoahCQJGEuWBwCIPrlE04nloE72Wg7Dlrv7wfEy5vk7SLC5T
         qfJRy2jDdoGhXwU7OTQu7okbGjM6lK3GRzF4bB6qouyLhUg5kwxq2DV2g4BG+rN9sYh5
         oJxyKTr9nPZKo7ABDC2nLFyOhTsXjh/qZdtpGQr3YvVXBSoFE9+Hx+WW6aVal77/IH+Z
         KivZfwfunERp6JGX1cXut11HTu6iPubJ6+95KVW6XB+5gL1PNSh0xb34H7FmrdCm/cGJ
         X/2DwyVaRa1/NnWFjoeNwpFBfNm/fufEYLCYjCiGpJMyi3YjiGpIP/6sa81PmrapwxR0
         D42w==
X-Forwarded-Encrypted: i=1; AL+hErFE/5O1T8ttOXLi3eoe20xoeMiP01Iow9SIioUr7maRwTw/6YV1ZUUqnmRRq9g/aJMtxMLYGXyC6fBx6fw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WntPUANLtrmMyvFu3ppfoqDw77ZU6qKwQrI1a5nHo4bFMOGBl
	qTBXjBLaoi7xbCH03KQTn8/9p1guTLQxHr7bjHiP/6pcVbqyO0KlFEnm
X-Gm-Gg: AZFdTZeMjuJylvBnJtBfKJSt9+FfoEvjTVVrlYjBAocbfQXqNlymFbJOXx8OVOTCqfO
	boePjfOHy9hNjND2GbFUPdZNceOM5nyfcuBjKbe3z9e7A8mokddw+ThqFk3HpLZF8Eu2p9z9drE
	WPpysQB/KyiR2bNww+hNSarq2KUpnnbsedjKpfGmR6XKRgWasJbdtTN7p5STK46r2/jNdZNRT+g
	NbEksEoVgxKy2X16UhlkcFgKNrM1GFw6HU5zXwwB7JXwByH/RjGSQF9HFFWU18RWO4EemO56okt
	zhkciqM52MG41ls2QoLcaXFPjz9Qu+YQsubguFFYECaqU4SCyULssn9Cw1hH1O/NYLGiyGeZGXE
	UyAlFS5R4uwJ/ZiDZfafA/zQOy5I8ho3DQaSPlNbHBwSbK1uE0I0sfLZecr+8fNX06CVlsYhRen
	Wewfai3qFZMIKBQNdKk2APwDYK7MTrViRMzWwZLRO2J1B9Ky5oBtfrS/DTih+7w3i3ZWZcRcbPu
	YKmOsPgg6TjhhCEJCMXHTySss15PhmKRozh3ZFkUEHfJYlRIsJxxLCFhEGxZWJ8lxhdFR3uRaa9
	cqztzQtqSf1dtSpoijiXQgPEHGGPGtI3NPQcBVOkk7r8epOIbhZndrX3bT/mXI+IrsU3yZPObpn
	r6G3sq0IVwt1nwXc/zJh2Vi6maWkgy1wndlWvb2NS+BdG
X-Received: by 2002:a05:6a20:c915:b0:3e2:e341:8a55 with SMTP id adf61e73a8af0-4014d4559c4mr47448525637.71.1796291178378;
        Thu, 03 Dec 2026 01:46:18 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14875158a12.20.2026.12.03.01.46.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:46:18 -0800 (PST)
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
Subject: [PATCH 1/5] ASoC: amd: ps: Use devm_pm_runtime_enable()
Date: Thu,  3 Dec 2026 16:45:54 +0700
Message-ID: <20261203094558.26423-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203094558.26423-1-phucduc.bui@gmail.com>
References: <20261203094558.26423-1-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the PDM and SoundWire DMA drivers
to automatically disable runtime PM when the devices are removed.

This allows removing their remove callbacks.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/ps/ps-pdm-dma.c | 8 +-------
 sound/soc/amd/ps/ps-sdw-dma.c | 8 +-------
 2 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/sound/soc/amd/ps/ps-pdm-dma.c b/sound/soc/amd/ps/ps-pdm-dma.c
index 359ca10b9ba4..7a894e8688ae 100644
--- a/sound/soc/amd/ps/ps-pdm-dma.c
+++ b/sound/soc/amd/ps/ps-pdm-dma.c
@@ -400,13 +400,8 @@ static int acp63_pdm_audio_probe(struct platform_device *pdev)
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp63_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_pm_runtime_enable(&pdev->dev);
 }
 
 static int acp63_pdm_resume(struct device *dev)
@@ -455,7 +450,6 @@ static const struct dev_pm_ops acp63_pdm_pm_ops = {
 
 static struct platform_driver acp63_pdm_dma_driver = {
 	.probe = acp63_pdm_audio_probe,
-	.remove = acp63_pdm_audio_remove,
 	.driver = {
 		.name = "acp_ps_pdm_dma",
 		.pm = pm_ptr(&acp63_pdm_pm_ops),
diff --git a/sound/soc/amd/ps/ps-sdw-dma.c b/sound/soc/amd/ps/ps-sdw-dma.c
index 6c510e6d9a18..5bf712bcd8c5 100644
--- a/sound/soc/amd/ps/ps-sdw-dma.c
+++ b/sound/soc/amd/ps/ps-sdw-dma.c
@@ -683,13 +683,8 @@ static int acp63_sdw_platform_probe(struct platform_device *pdev)
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp63_sdw_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_pm_runtime_enable(&pdev->dev);
 }
 
 static int acp63_restore_sdw_dma_config(struct sdw_dma_dev_data *sdw_data)
@@ -795,7 +790,6 @@ static const struct dev_pm_ops acp63_pm_ops = {
 
 static struct platform_driver acp63_sdw_dma_driver = {
 	.probe = acp63_sdw_platform_probe,
-	.remove = acp63_sdw_platform_remove,
 	.driver = {
 		.name = "amd_ps_sdw_dma",
 		.pm = pm_ptr(&acp63_pm_ops),
-- 
2.43.0

