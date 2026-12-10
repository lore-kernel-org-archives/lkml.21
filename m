Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903354;
	b=hq53QFCSaKeDY78EbL6SJjpC+0RLYhkcog1vAENst/zkeeRZrzluLEHwJyJsygh+K5fc
	 oRD/TfK7SzYnjtGKiWOANSSN1VUWkRDkDqhT4gLjRAdR3N6CWVM+SIJmL2Zi5jy1P7h7q
	 Tca6dBmfcZ8g8ROGh+ESsDkebmEwwFAIpHCp4efH9uGP6cDQmCIwsmfNDRr0QtlRfM7U8
	 CRzIFGLiA8XyC+RpZUKMkNNBn+IlSNRTsOVRQjDvic9zvRarRy4emof5rCF9qcADATOLO
	 6eia8hJ1R9qS4s/Np3flNc+9Uy/EPbDDP3UPQmkt7r+nW7NF3Yk9/GsHYP0pOynWqcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XgVh61H+RTdd9t2g8o2YITWUa8ptxIO31XDvVmpmgRA=;
	b=NlcuySgHqB7vwGtad/lbLSN8M/JzovzpT4wb8LcDOrjy3Jv1PF6kG/H9KV+MujrrP4Gt
	 UTAgnMVFCYFJxzR1Nyz1iz7P+o+7COyK3gV63kDMPSKYfK6z7qtZUB/+SrIwaIeMa8SdC
	 SmW+Zsw8rNdivK0YEBk/xF4AHFXqcvuJQgqS/kO//ijND+gL/4a2kTPBqQDyc74s4jlhX
	 Y/cuwtx9vH5dVcK/xXN55+9YKKjwVgExCAt/Un2NbmcJc+CfEpc0BvvPcF3HHZv4mYzxf
	 RLXo2Vn1l/7SFhpzbvQ29JuiO7MyVsk36n1tny+FJBYsJiV/KlAxBa9g9Qg1RRhJpRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWzDXJ86;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4D4606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4D4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWzDXJ86
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0426a65e0so12439095ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903353; x=1797508153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XgVh61H+RTdd9t2g8o2YITWUa8ptxIO31XDvVmpmgRA=;
        b=QWzDXJ86SaWI3nr7U+rBouw/c5x33IeTzJPEisegBl146sj64h22eCDZOlI4gi7pH/
         +TrQLT+lcKmLGPkS45BYmkhbor8oI3Za6/U7u57W9Nf8oJZ6DvsprB9NI2nvFJI9UfbS
         xJ0/fOCEFcbAhcOmdkuAsWG6JnuwwVlffi/K50Zm1K3ht2iaPKbMawzWcBvugbKQmEU8
         QJdBfjPHJOkFX1/0NrVS10MLj9DgY8x+BMbX/7tDJrmZZPBmzQ0ZOZs6Vc8y1hsC5y7R
         LuWEsUUTHH7ok4cGHPuGUVbstJbzQecOTwsVYLeg3rGNl2Ycya+NUo9Tu+gERcLzKux9
         bw7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903353; x=1797508153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XgVh61H+RTdd9t2g8o2YITWUa8ptxIO31XDvVmpmgRA=;
        b=gQZ3Zbw+Ufpfpx4lkA7J4a9NK8tM/sRL+sHglVPPi6tJe+HFKj02KChJPgarxecOc/
         KY38njkFIF1EijJYamulyL1gMoLLFsqMH+kh4wnaa1wlz1JUWCqG+3Ev7eYxwA/iqLbm
         78xtWcyMt1YDingPpL5hPVX5OQVuQWrbs5ZRqXHT4p8k3WnIHMwV4MTbyn63aQigaWCI
         3Mpf1FQRBghtjI9W8ElczgyYBBBoPt2QkjSjPp4H7LelKvJdx+G4Rxfi/tqgfzygsVtg
         vlcNIq7gLA6jHDUxqeYGof8XHYoXhcp1NTvAvi3FwvkN1uEhBvH5+FxKLqPTe44uVRSD
         jqDg==
X-Forwarded-Encrypted: i=1; AL+hErGr2/35mHv3NSD2qhF61GHhv9Jv2ge+yNv87yyvxyED8QHRdhuCZC1tUi6fEFvcD8/cqNhYpyzBLAMArOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBjJd89w+7bbevPP7sN6CSHUCF/w7vIPCuf2R6HvdMYLa60hTN
	yHPfHsOmSa3GiiSiGAfosEuvDgJ8bkgXGzK1ZzoNqW/3UmPOhRp8FX4O
X-Gm-Gg: AZFdTZcO5KNpMCYUgRSSpFWpqpSagpAsVgCx6UzEnQ+3ppEBhFeoqJpa9kSG1FqsBJo
	vmDrSip89ZTYlzKTWont2ehehUyeHQhe1PvsQAJX7+5i3IU5PwDA6h+c92W6R1lxuPSFfeV5+c0
	DdlwclWwFAJ+25sBBDqi9W/9DeYJW4WE0fFwFt9HL1uqOfU/lxCcwX4BHi7ci7L8mpkAbTs5vY4
	16MgX8S2X6iGo8UHDPM4MFGNCohOsYq9Y9C5kUcb9MtqT4Wj9nMqhNnXQqEqa/bCWQiNII0XrAI
	K6hcu1Tkr57MfDfO0gArl2H3x7Z1nWDEMov1H5ChfD0AUNozbgWRai9FSuoNx1gUQivkqLWp5IQ
	eG0SIGKDXL+MdO1UuCFHOeKMDLQ8ZiCzVYn8rkCXrLZuvzxnnmnoKSvqrJ+gwOhcxEjX6ddM3tw
	Orh48apAm7P5H6yQnYwN9CkZ2dyOexMEBc43U0ySaduXSh52YhjkpNDfIJjfyh2ue8I/TP64jbp
	hLuHUNIC7mhQ1m+GttznLRJb3GM1a65RfTs+pybHPAXzoGWFxfhY+fv1JzA7nU92TjxKQ7YM8ex
	5ma6wSFbjwnl2ADBA8MpPBlpOMDQbxFeEcvAeY577X4SR/4FFQeYi2OOHl5fhYMgndW+c12vCFw
	HgJkdIkVspRZWXLEnY8QyKLPnL/AdRqiKH5e4wL/ERiHXZcBEh1+yrfYPnzVPBj8LPA==
X-Received: by 2002:a17:902:f641:b0:2f1:5c05:f967 with SMTP id d9443c01a7336-2f42c56a354mr54700775ad.54.1796903353593;
        Thu, 10 Dec 2026 03:49:13 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:49:13 -0800 (PST)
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
Subject: [PATCH v5 09/10] ASoC: amd: yc: Use devm_pm_runtime_enable()
Date: Thu, 10 Dec 2026 18:48:04 +0700
Message-ID: <20261210114805.355101-10-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the ACP6x PDM DMA driver to
automatically disable runtime PM when the device is removed.

This allows removing the remove callback.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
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

