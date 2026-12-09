Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823409;
	b=X5MU5PoeLTRkecI7cLDc/ANCoPihHhzXSho/kdaI4skyUWrQoRwEa2cc7h+3xf9P0HFf
	 wBDjtmiDka0HPFCOVR+/ONer0VNcykwfYz0rxPKX4Apwz1I5/CYq9h/7wtIRdRWrLUFr8
	 zKqIdud/qAVmvanHrsg7EweHWZ6ouj5orj5g7LPoxW2pGaicBVPLljDSZxaL/ZTm+Gmur
	 qkPEWjaGEL8dYGqErcprCKja66UjX9qnEfXcb8n/qyJimE00BXlFBeo5Ww/EDNyS7H0l2
	 ljKqyZ/8whovUy1YYk5MTIC8eUdKW4+Rc9kKECs5Ys3Bc3LT6srlRKRIXEyqJkmwltQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=szd/RvSUffyKCvOPEryfkBiPv754nEC/vYvLXAXDVzE=;
	b=0+qwuXUOR+sV2Tga7eYujHiyjpVx3kTFqufoxE3aoXgyApA/yFjQxR6oysGqJ8u88O5g
	 w342xmY7v43UBHqzwsGAdSOvwu97RoKsFS194voQcK4NfXhHcUrr8MNe4DdrQUhGf5ngL
	 gbpBSeQ6pLEnO5enXVE5Y6YeT1UXZGN0n8VvkB0A4RVTbyaN55gyJlPt2BKKtS3DsbiCF
	 1yZym1jN/fD+235g6UifUAraq60u6jmfXmM2P+v0SdbFUdS5wpelIpPh1VRo4CH9rFLsH
	 v4JT+/tEtfdGrE/kwPRZUlEUYoV/c5UcS7EfF4dvXM1s2xJHw5JT7uXL+zFeYVV3AdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyUu3RpN;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4000E606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4000E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyUu3RpN
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3869f03af6aso1228727eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823408; x=1797428208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szd/RvSUffyKCvOPEryfkBiPv754nEC/vYvLXAXDVzE=;
        b=kyUu3RpNGQMfnmoFvxJoAuJwpyceF7hnN+CF2Ex/S67aXiqpV430oBEa0Ks4MFBQ/1
         LAoX2aO8noU8NJ8r4vYDdC+gkBsadB+RsUTidlp/9TRAWPK9Kfn8RaH9YsoQjUY0oy8w
         ijIdSEmMpk2b44VVQ6JwmemutOIvhNXv6b+cyIFhizFGsglI2A2fkifetgOwH+TtceIM
         Q2UDBr7dyxPXz1LaHLAM/MTwFibQhPWoxtwWQPXU5rLfuqtj9kJaB2tEnAPAobMaDAZ/
         08uIfBfdKrMAe5xdSX21vwSaMvGgBBunw996tEhUkV0FdcZgW8XPlq7BDnovEyxHAEKJ
         5KDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823408; x=1797428208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=szd/RvSUffyKCvOPEryfkBiPv754nEC/vYvLXAXDVzE=;
        b=zI9+06HX0/Ht5REge5gCOD43bEk5/xww0DXwlDzmdnBMS6o0wyxLWJYkztLsGm1X0y
         Vv1xg6aYh4fvcGxJK08z7VSN3wZMJ1QAafRmwsACF0KEJvxEC55uxImm8Te6rasVBcY6
         KMxz5biFPs/rG1Tr3irca57g3zqsFVAArnEABt0bPpmlbYcvmFpcSIzR3ZS50pGkcLcM
         W/rZowBf9LtcXQIDixw6ijYbjz5bWgJ+JcTIhksEDuSSvJQxKJLfOLC2ocUZG93/vcl+
         DCRPn2SZJqU5c9bLC/Bq9o47DO9E33IEFjeZuedVvQXWRsR4I9V3P/oiZuyT62Ueg+7P
         lShg==
X-Forwarded-Encrypted: i=1; AL+hErGaKOTzzDYmNCZy+KHNuYYP62w5R7Lk7/78Kc6GBaMFCxB3X4S69CN6/I7oA9wZh0d3fxXLv1UEHskgTbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGncDB6qipCzb3r0M8atOop+huQmjxVFjCqCBLyVxuh3rIjYgP+
	iC01Zjzb9E4zHvmXUwhb8CsBieCWVFAnQKHS7KcrxOtWiyWBK8Vv/9D3
X-Gm-Gg: AZFdTZdsQUnlDtcr7jo7vkSCQKyRZP9ug5RDVwYuj5BQrxORYlQuhawhNin3LxtBKoE
	GKMFAtdQGnIbJHk9Lfch4ccWQYRnYvgEEMQRGvT8K98xuWYVNnTG8rQFA7qyJiJCmputPhtDFKd
	hvwY28v/IH6paeJAupKsXvTkvScu6E0TSYsM/ZV/EQxrInEZ5EdHjj2vK1grCCqTqZ7ikC8mtoT
	qZhsRr6ISghelZblZSWQLHJZUyy4cDTT1UNgBD4gHVpM+uwxVMNqeTA4fDT7Gwt3/Giyie21KN9
	K0S3/CxmnCIM+tYw3ac5509qtgIoBo+zTWqAGa7APVE8LrJTIk5OUaCXmUdbyjVH+EQwS+LAcel
	xal8fuhpH+UhH9s/hGlfkxMH+AUwbMVNa3r95qcgR2m5EAw0gEgXECMT3Re3y1kg9dHShiTl+oo
	jOaLhI6Ua8C913i/dgWl1JFEzb1lGCXW/S1JXSClcGnStZtT7wb5vhtax4U3x8TzIIGP25720hj
	U6qolGii8bnxgjn049du6fYoR0IufGqPYjqeY+vFoJONdkOTiyy8OALOT9qgosQ2Du51xt5o+I6
	p7hY2XEAx/+12eROl98oomWcubfonkr9LDjoEfN+snnfyK/j/tciPg1xY1CdHIj6zcoZtrFMAue
	GbeIx2kBerPFu0VgR+8FkzNl7Wp6R72VKtUFb/F5suCNQMT7Z8Gy0MIMQegsWVadAZYaIz/x6eU
	hN
X-Received: by 2002:a05:7301:1c16:b0:386:a416:6c91 with SMTP id 5a478bee46e88-389ac00eea3mr5722179eec.20.1796823408296;
        Wed, 09 Dec 2026 05:36:48 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.36.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:36:47 -0800 (PST)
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
Subject: [PATCH v4 01/10] ASoC: amd: ps: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:36:10 +0700
Message-Id: <20261209133619.1215-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133619.1215-1-phucduc.bui@gmail.com>
References: <20261209133619.1215-1-phucduc.bui@gmail.com>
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

Changes since v1:
 - Enable runtime PM before registering components.

 sound/soc/amd/ps/ps-pdm-dma.c | 21 ++++++++++-----------
 sound/soc/amd/ps/ps-sdw-dma.c | 21 ++++++++++-----------
 2 files changed, 20 insertions(+), 22 deletions(-)

diff --git a/sound/soc/amd/ps/ps-pdm-dma.c b/sound/soc/amd/ps/ps-pdm-dma.c
index 359ca10b9ba4..6e2e08c097a0 100644
--- a/sound/soc/amd/ps/ps-pdm-dma.c
+++ b/sound/soc/amd/ps/ps-pdm-dma.c
@@ -388,6 +388,15 @@ static int acp63_pdm_audio_probe(struct platform_device *pdev)
 	adata->capture_stream = NULL;
 	adata->acp_lock = &acp_data->acp_lock;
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
 						 &acp63_pdm_component,
 						 &acp63_pdm_dai_driver, 1);
@@ -396,17 +405,8 @@ static int acp63_pdm_audio_probe(struct platform_device *pdev)
 
 		return -ENODEV;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp63_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp63_pdm_resume(struct device *dev)
@@ -455,7 +455,6 @@ static const struct dev_pm_ops acp63_pdm_pm_ops = {
 
 static struct platform_driver acp63_pdm_dma_driver = {
 	.probe = acp63_pdm_audio_probe,
-	.remove = acp63_pdm_audio_remove,
 	.driver = {
 		.name = "acp_ps_pdm_dma",
 		.pm = pm_ptr(&acp63_pdm_pm_ops),
diff --git a/sound/soc/amd/ps/ps-sdw-dma.c b/sound/soc/amd/ps/ps-sdw-dma.c
index 6c510e6d9a18..6b78b2d49b12 100644
--- a/sound/soc/amd/ps/ps-sdw-dma.c
+++ b/sound/soc/amd/ps/ps-sdw-dma.c
@@ -672,6 +672,15 @@ static int acp63_sdw_platform_probe(struct platform_device *pdev)
 	sdw_data->acp_lock = &acp_data->acp_lock;
 	sdw_data->acp_rev = acp_data->acp_rev;
 	dev_set_drvdata(&pdev->dev, sdw_data);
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
 						 &acp63_sdw_component,
 						 NULL, 0);
@@ -679,17 +688,8 @@ static int acp63_sdw_platform_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "Fail to register sdw dma component\n");
 		return status;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp63_sdw_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp63_restore_sdw_dma_config(struct sdw_dma_dev_data *sdw_data)
@@ -795,7 +795,6 @@ static const struct dev_pm_ops acp63_pm_ops = {
 
 static struct platform_driver acp63_sdw_dma_driver = {
 	.probe = acp63_sdw_platform_probe,
-	.remove = acp63_sdw_platform_remove,
 	.driver = {
 		.name = "amd_ps_sdw_dma",
 		.pm = pm_ptr(&acp63_pm_ops),
-- 
2.43.0

