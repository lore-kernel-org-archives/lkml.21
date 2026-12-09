Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823423;
	b=pmM5T/03P07tk3gR8v3jh34LI2lN8Voc+jGxzmwy4/QUR7lUL9dZNi9KDZq6eaFfcxg7
	 Odm2r80baxeT8HN4g7u+c+FezpH0wtg5w4+pU0H3Jc82rxTK+FYEjtWSQcskgCQQJHj8g
	 tgD0xixj63d14v++g/UbvKiq8KZDRPYNb99o7HzaVcDcw4XUPtjfNOnbtZ6mRWGt77SMU
	 tWfM4Xx8ogU+tcp+M59td/9/9FS7LPRzP1WRJcCO4Dpw30J170gGddksLKoSRnZszVRjV
	 hXO8FCcoliASxu9m6afzyFyTkmfBinFA+nl2hGwmaVKG20O4eR+KjasSoJDdWiROcFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kwg+nKRSjQ19qeM8ImW/kTAr37bCKALJQpCe1jFZTUE=;
	b=wDUBdkwRC91qZd/Pj32sPP3Kb1+fteozzHnD4oRjGL1Wrb5h0V37hXsPhhtV6UPILyPw
	 4NBjt48dZSQfISEL57z7U1NSCRQoPAqUE4cgJzY/M8wD3ywiIweqt0ToLW+jlBGCJq9S7
	 hh4Sg+/uiJCUJnBAXSMYtS9wAKJlG4UkgvZTcFiVDFCOcWZdn+xDnYes98aVBGyajGKKM
	 NpbjxqmmaBpW/SLvE0G+Uac9JVFKz4O3vdlz0a6Cu87ECKgJ+PA8mXf3By3Oo+h7SiSBE
	 z2CRaqKLgmS0y9nYDOo9bQ9fHBd8zeiUW1knPMTDMfjgJf7GpQjMVpQ9rwEOUdZy9oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b1Mc9zZZ;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0AD606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b1Mc9zZZ
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso1311668eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823423; x=1797428223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kwg+nKRSjQ19qeM8ImW/kTAr37bCKALJQpCe1jFZTUE=;
        b=b1Mc9zZZp0MrWODvCHJ2dL38ogMcnE1weyeH/hzUGvtupCAk3bxTo7qeARwNWyUvpo
         QrrbRSEqO3Yoy2sZgbV0gjhjlxdSkM8TKvKm4IK+x8e3y36BRGmKycAQpFe2VV8bX4+e
         A9PbFm2LqMRXM4vWxG99eEuYCUM2IuoLuQ2dXDL7oQnd2yaLD2/RQ/KXMSMB+SqjPEd2
         dTzIgEDYbf6GqEw5LCdqzjt2JoKlNd7k6S5KPPt9SU14ye268/Vcv0Yslu72IdHzrZsG
         6Vz1pCGutbOTLT4o+bSCrB2BctQYXVySkS6E9CLHrcHAHg+p0vRWEn5ZVGTYaNrNqEBT
         yrwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823423; x=1797428223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kwg+nKRSjQ19qeM8ImW/kTAr37bCKALJQpCe1jFZTUE=;
        b=vK4bdDKgBOyUOTPfmxhjSPn2Tf0iXhwrKRpxep6+LKEj9kbw93IL3U9Pe9q6KmsOlA
         QiEYAgKG6ffvwJBbaLyubRZSaHymMahRH9DYssXPFu6M7J6h0s5TeHWIjqlvy14yPhhl
         KV7KQl2eCbHRsFEXxmnHU4hL7MohAAj6tgeIY65zp+S0KfmlykWKkxVhJCNFjFcsjnzb
         Y8rDrwb3o2RN6BNoZYm3QSphyem8jb+EEA/QQRnytbaqwwh3bgqua0X4zWA17CTVtmDd
         cKGw0N5Xa3IPCil+K9TdCvfV+TxhHvbOYQM8HTKEcPn+EXhU1NgBYUq5jtzv1vjfdiEp
         Xp/A==
X-Forwarded-Encrypted: i=1; AL+hErEDoUmB6iVuNvcXuM7xT/KkwJdvnBzMR24IWtse5flyF5Q2E2HcbjAr0+FvPiNoKAgwgs+fYD+EG76rB0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdf0hbLkjhv3t94UOxVJOM2CwwRF2T5oH6bS5g97O+bP822eHa
	fUq/+PartTxophsBw3yHibPq6YVnBA95FJ/ZiUAT83NGtFxSE4oUzH4O
X-Gm-Gg: AZFdTZfsXYmYCMAfVE5XAOjtBcX6C/uNLmyv2XRdiw6w5BMov0kHUIsmbco9uWEg2Xo
	0kstOWx/0uTthA8ee43j8NZ9/AnU+pUgiOkRO0UHb9P4KfX790i5ZNDt8aAhgIYIF/VzZPBsFjf
	HyYn5KaWFQgAFTcXi+SsGgKL0i1E973l/PGP8qXyZhSkCzGsjQPfrsONDY5lAsECxkCdNfcMoCf
	+BuN1o/v1Vdavm/nQekd9nTKp64ZrnfhEk6955BltZLRwUFlS8AeVIxaD9bBbMiE24ZRaJ6lu2M
	OKpoJte+PyAnY3Wuz7C2YksLOVpGc52T3ZZKo2YI+Izey6y1qH4tc0zIRJB96M0+dCBuWv/D6vR
	/AeqhBsMavTWFxub2VT3X3iNyZr8dlKdv/TYJwvF5fAVT6MD3VMNUMAYbBSx8Oww39VwQsz8U8q
	YmePcAIBdbnJDt3Tm2AbP3HgMrAsBQm5O8ZnadKlntkG0kJuDwSU1IIJVbdIWn3/3aFd7s/GdHu
	5XCLUw2z3qCV1r1tfDPSxKFMs3XPRq5SDE/jCm6gdvHSe4DWpNN2yLgky8stKi/85A5TpwEmFSz
	lDW1oiVQWqGTqhBN5k7qfg1E03JsTfIpvmc+ZdMU/YmMXzEhSmpaOnai0U2dNBOLHVECPzFfVsY
	xNDkDFgJlRSp+m9DtW06EFQKxbBTE/VejUtYaYk3YfZ4m6gIB+5iWfsZTfaG+qQ9F+OlnMfpH6G
	U8
X-Received: by 2002:a05:693c:87da:20b0:386:fbc1:95ca with SMTP id 5a478bee46e88-389bc3de51bmr2600226eec.33.1796823422626;
        Wed, 09 Dec 2026 05:37:02 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.36.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:02 -0800 (PST)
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
Subject: [PATCH v4 03/10] ASoC: amd: raven: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:36:12 +0700
Message-Id: <20261209133619.1215-4-phucduc.bui@gmail.com>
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

Move runtime PM setup before component registration and use
devm_pm_runtime_enable() to handle runtime PM cleanup
automatically, allowing the remove callback to be removed.

Disabling autosuspend during devres cleanup can runtime-suspend
the device and clear mmACP_EXTERNAL_INTR_ENB. Set it again
before pm_runtime_set_active().

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
Changes since v3:
 - Move the mmACP_EXTERNAL_INTR_ENB restore before
   pm_runtime_set_active().

Changes since v2:
 - Move devm_request_irq() back after component registration.

Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore mmACP_EXTERNAL_INTR_ENB in probe functions.

 sound/soc/amd/raven/acp3x-pcm-dma.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 700c0ca20e18..8000506c9698 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -408,6 +408,17 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 	adata->i2s_irq = status;
 
 	dev_set_drvdata(&pdev->dev, adata);
+
+	rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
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
@@ -422,19 +433,9 @@ static int acp3x_audio_probe(struct platform_device *pdev)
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
@@ -517,7 +518,6 @@ static const struct dev_pm_ops acp3x_pm_ops = {
 
 static struct platform_driver acp3x_dma_driver = {
 	.probe = acp3x_audio_probe,
-	.remove = acp3x_audio_remove,
 	.driver = {
 		.name = "acp3x_rv_i2s_dma",
 		.pm = &acp3x_pm_ops,
-- 
2.43.0

