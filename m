Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728469;
	b=1e5FSJjAzaHyPwsobGju9Eafhp086p+BrMdBvdvOHPDAjH/XzQ1tBNJUr9quKetHrkkl
	 5l1PYNpaAAxXWWQ3UuJSFMVfr9PX1Bo/YvuQzL4R3Ct3O4UTfv1OZUF5yfBB5dwFewG7X
	 MpR+d3Gxu8I1kGAngp05F1QZGwGZpxnrpU6rikXWgsUom09TSBoDIxMgd4mhCYuyZHzPD
	 ggrd5fsFl+rwcax8wpztbpNhgpH6dPs0BJGq2JBh3HNHsXdoT25+3OeWxipXvaM5ylsC5
	 kKe33g7hrHVZX9AR18zZvA+QloDpZC8FZWEXeujQd2NH3q9A2fwdbutp1TriaMR5gAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=szd/RvSUffyKCvOPEryfkBiPv754nEC/vYvLXAXDVzE=;
	b=OX/cCa2ZsaeJ9ldgo74gC1bXZCWAXdzMLXKs7lFfaPQwuEob4iMWbQIUc4JjJzr8aQUN
	 2Wwf9q0IuZNylvXHAqDseXI4ZnFqan2ixR/7pE427ynLF2o0xaKzpbe5CYeSQJFCK3Xpk
	 0RvSFTJA/fJnL5kEb4uLA0UqwE/r3AnVmRaMrk0sHoDOSSpg4PO97MHiUJtNxnHn9RQOX
	 RERRWO1b/f1qjeAJpQu7VJaMFM5Z4leOjmWtBPhY6R8IEh9ziFcGBM/v37DPneyfesRKw
	 SK4e6RIzdiJf8ZYia6qAmzmOJegjPY5NKCnrw5CilSSXJ9Zwovzu9xRPoAHwn8Hsmxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nNYY/zy6";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4980D606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4980D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNYY/zy6
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f07a960666so44468045ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728468; x=1797333268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szd/RvSUffyKCvOPEryfkBiPv754nEC/vYvLXAXDVzE=;
        b=nNYY/zy6CGHhLJKmRVWozn0ay8//6nYgbERxbxSQooPXIpS24W0prrsXTPx/AOcmbf
         eNPPLMWITGYd3MnXladUJez6V+3RzjijqND6KKaBw5wo4PZA72n+sCmK0WLH/dVMni2/
         2XPnRhuDDTggUidviNsfNPFdWSwqYOeUCqPfZcgXnJj6PtKE8nbaukhDgXyO7dm4cGov
         cCC1Ywyzgoi2O/2H68ydeypSYQ7ppYz1MC7g/iGs+fyWKfaQlNf2r4axBsyWhFDqC/yU
         J847Ymp/1u4UOP+4Lb8sC4rEX903pMVVUsJg9HoJ8Xrh4ete2C7pn1E1wydBIR8v5s/f
         19xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728468; x=1797333268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=szd/RvSUffyKCvOPEryfkBiPv754nEC/vYvLXAXDVzE=;
        b=jmQY1+MlaNcxoY48R+ZFvXB0lGrVx0GLQUx75uVIh5MtAx2+Qb0SB6Ucj9lOQ7vu2y
         yGhdRSztDllvp5C5U9I5zNbe7w6aSqrZYSuGpnLP9tb04XTouMvD1rCia1VqPWyPUxIO
         e8rNR8814rlruKWk6a1u5JFwAYaz0+dXAbl6NRK5ludHSHFgQK/xvkCrZ1lgU+PDESvG
         dTxcWNsqPJ03p8XZ2hsH+MEEkJ1tFFlaWLYwDvrvOR7YW8iMCy5OrFWQw2wqQN4PiE4e
         ZFEmcxgXaYgLcWTCKIPqVATWmI5EKNU3fNjN0gNMOT6Cj8yH4zWDI2vm8029CyTLlWWj
         Lhsw==
X-Forwarded-Encrypted: i=1; AL+hErGVFrgBDr4DFzALT1YoGsahCFADmi5c7fo3l48D53MSHNqw4fZroQNHP4dqKDN6yGT7ZL6qPgc32k06huw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP8hZKb4GUG3ahJBHqpt7YqUtnPSmJfcLUDuHEtW3tvLAvmtAg
	GezbYUrK1CCxIEqlAqX7RxyRfQUqx1A27qHcIkEPn5YkUxsuVJsshc+0
X-Gm-Gg: AZFdTZfkSaoJ2dWzQxmEiZjCJQEdmTm76qS/VaDhLhfOQw9schBegNYDB5kX2d9tBMU
	8Xj/YAfuLP970ZXjJ0McYsMU7Wprg5fCCVLKovQZOosYS1zoW6gSh43gfpzodWaUuWoCkMomYRj
	uodmrb/MhlEQ2dIA3frI5ezQ+JB4yWaV7iLNIJmqd0dFyM6G4xcNpfP35YTlDTNxAaUN2e8PyqO
	WuiJ627UUR7NSlwl3NFUDDg9HsAxrW+DsYC7eL9cWVRncYvoT7g7CKW2ZRliQ8SOUPG/KdZMvNh
	SdpSLbmUOurk/8+hSsxPcS2pfZXdjM3HJVlTPqKbCjRHxOI6wp7MbT3SCXv2Nojs8dmhBqnPwFn
	Q7ITYRtrAGIE4soLVo9RNBsZbOua7hrOMwR8Olb9Xw/RFnlYl4p1fNiJfvvTrz/8/BuC72BjGCW
	5zJOGIgkO3EWqlI4Jyxdfuh0pxaM5nOHUNujZYThesJFSVUuAY8WFbkLCqNy+FfC5lC1fzQOED1
	9gfBdJjLXIi8XdFldGl8D4tEAY8QN+aABPOp+ugPWjtjIdycl1MAcnpGBS9PiCbpzcU4RSwvtrn
	s+u2KHVJh/5K03YoALOCMp7NWbjjFPn9/IDShx/WbESbUyDZdSO8UptFsLhaalY2G87wyL6uBno
	ey7QFWUBpVqF7k8kf3DP+lyo54Sai6EIbWVHZWejK2UWH
X-Received: by 2002:a17:902:ced2:b0:2ef:e1a8:ef1f with SMTP id d9443c01a7336-2f1b9eab4c0mr141847975ad.5.1796728468494;
        Tue, 08 Dec 2026 03:14:28 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:28 -0800 (PST)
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
Subject: [PATCH v3 01/10] ASoC: amd: ps: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:14:00 +0700
Message-ID: <20261208111409.59054-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111409.59054-1-phucduc.bui@gmail.com>
References: <20261208111409.59054-1-phucduc.bui@gmail.com>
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

