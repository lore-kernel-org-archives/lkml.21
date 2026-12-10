Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903312;
	b=aFm2uEFfj0O3YBxA4fRcIEsGdZ79YBhA7diqtov8VzHvTYSHzYenp2Ekivvlmp84jcuZ
	 uof/GVUAb6TqMdVw40OA/V+nnELAR89SfRyXmPMCixULF6vQkURvSzkuyn4X3SNQTppEl
	 PMWt7ImPukL4k3CuqHaIDhuHPY5hw46uaLEVw3lrpjXr7uFj+wDejS1iD1gvEJUbG87yr
	 H885qQy5eA/qo0Gxb2VmlGQxjrHouPfKTYWwfMMsHpDN2H66TqJSXa0zLhcet7sZmCm8q
	 hJdqBMzeS+dh1sebbmdxa8M6aVZAtgGA+Ry7dh4W2yUcYLRDXTGqt6ouy8XnvexSKaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7LwL9NNqWdsmFTCydvqsZ80RyNGs6bmBzerP+UdHdQM=;
	b=kCdPtr/sEg0YkKWAcEJXYnpt34bMXOVuBtHbYF1x0MkZjAF4YY1WLN+ULYFwMQSuWKe7
	 2iYg1nqwucfO3yR6sYNrK8dW/C8s0SeE1MK3BU4WSWuIyELnEVsmsf5inf5xLbjW8ab33
	 9xDXxvWDLJLkf01NFtg4eagb3sMxErdVF9dMOvFYVDbPsrmZGImXs+PndWBFJ6sIa83IT
	 IAaZQ6BdXrvJAFZAsUcp0E1pL6ankaLiX1x2VPv0UqjHbhLs8tmvx9Siqigl8RRZXNfwB
	 Jvwn90HCTngdFZQ2pkaITXD21NKPSa4ac/lBPtDya0d0EPB3USKBHc9jVvSB4apQgDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbPgMcqB;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D6F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbPgMcqB
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04e3bf46dso5190545ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903311; x=1797508111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7LwL9NNqWdsmFTCydvqsZ80RyNGs6bmBzerP+UdHdQM=;
        b=SbPgMcqBSIkyv14GKw1DeOg46ziRFMp/cZ2nZiB+FVJZdYnIIWgBj3c+kuK+cmQjck
         ASvyAw1hYsgkA8Y6hKMyukGfE6U0r7tWCoKudh1SpgR9ZEbrVzeCp8xssXw7s6VHgcCP
         HyBw6KPi1vI/2FT6XxUHed/n7lPl8dcfqn6o0X3P+uM388FNDR9J8wQ8+ekB3hRgtblY
         /Y/hqsEpsYG7ncbkMjwstL86XGrJvCToY+N7kQ5pI2HENrG9vchaHisSSSUr0XMGKkgJ
         FV3bukXEYoUKSoaBBbiAsXLaubsj+6Z5GRRtbyYnvV2vR9hHJLGPu/Nx7JDX3yVquYg5
         ojKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903311; x=1797508111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7LwL9NNqWdsmFTCydvqsZ80RyNGs6bmBzerP+UdHdQM=;
        b=nlt+An48ioNsA9xbFlGaf3WA4oS+yhCdpqRSC/bBrDmR6umE9z1yDOmRyiXSMus+uT
         mb47HvUKD6XymhyWc5+Jqk6+tMrr0wBU5JjtsaGDKh5lFeyE2xvuafS6VLFq0AoHdk8M
         +OA7CypK/qDID1qfDzFLwZFrfAUyVGhNjXh4Tuf/QN7laaYKXjwoxqmSypNEzWU4vLtI
         6lDD14GeLDZro/ZOVOaKLiy5n/KZ3CyYarx6MpENKY8AMbc6nrH2larlojXzYms+KR1f
         fjDKtEkh+Lc1SgBqEs66LuDieJFKjU6E/JlctkLWkYMOIiWSyY1LaESG820fkLe8mouR
         L9tA==
X-Forwarded-Encrypted: i=1; AL+hErHXQR1hba5br0Zq6B1KH4WIzS8y8Z9BAJHQbaHCJV93W3XKfQB1oHMNXG2m6bH3814bsmxKjI3JPZTu5oM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnNlITFARKoFzcfZrRgl00uttGGsTiWM1LdIfqQvt60xAZRyPa
	kJGY/IN/QxC3rSVfmSCBw76P6iW0bfFNHl2mvVk/wb9CfswVoo2OTv/G
X-Gm-Gg: AZFdTZdai156Is//OxjWNCpICBgnqc1+5QguLJ07V3Yt1372UYpIvfudPK/Lh+oJrP0
	W2D0GbSqejVFBFTdE9G1Tj6lhUx7OwOjvkU8T4lWHdJ+a41jzf1+Xpcd7llhJMm3/DjEXGiPB3J
	x1JqMPglf2it+lKZIKm+8+RbqYCbcRZ/+TY9i179pXT45CMayLv4d03ScQUqduQuPGHQ/0hf755
	9ZCBfhhkzpLXh4izC+OFIfcqbN57C18HpapsKVLDjYypwdoXwsknn4u6QxCVSUhA2DsDTlVExbL
	soui8HRg41aMTlBqJ1eawrTfc+/2HpWi1WiRNgU4mRpdq+ps/cBjh6jbQH/B+PD2DOpkO0b9Oyp
	14fVpwsA9yCmE6E60Y7wd6t28zY33lnOczLsOEj5hs/jlc5uFDUSlQxWcVi2I4WApGy+pMYoKRG
	eBFIcqI7yIUIJQFVtZP02oyGi2jNHQzsm41XW4awSu+DinGCWxuk8Mg6ZwxreXekgC8waMJIY+W
	PioVb6gyGile8tD4ao7SoywLVARFj/sOMw2CbpatYtM+4aC/kDHJIkTrJlXsAS362E3bBu1+A/2
	CqHspxJA8plXisOWM209TxyABskhQenb4dfRexwdoGmjLR8iYYHJmi/m+aekLKUX6TOtSPNWFns
	kGQmywvzttk2BwAJTXCD6G4pBE4IA5Xfj8orElf27ZGtW
X-Received: by 2002:a17:902:e54e:b0:2ea:e084:332a with SMTP id d9443c01a7336-2f42c55432cmr67317075ad.56.1796903311253;
        Thu, 10 Dec 2026 03:48:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:48:30 -0800 (PST)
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
Subject: [PATCH v5 01/10] ASoC: amd: ps: Use devm_pm_runtime_enable()
Date: Thu, 10 Dec 2026 18:47:56 +0700
Message-ID: <20261210114805.355101-2-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the PDM and SoundWire DMA drivers
to automatically disable runtime PM when the devices are removed.

This allows removing their remove callbacks.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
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

