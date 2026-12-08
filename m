Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728487;
	b=Ni4BCLr1yJKC2eP6ptanMAdyCJnEwjO5/aemc9gbIW4wQ4dAwGKUFHZQzOdE/g5Ypx/e
	 VbWgHqtqO5saUbK3s/QuEMCTC5q4+908EM5NYUgI4J2uiP2v6mfDNW2pEyP8OC9Yh8SVi
	 e3o8Z1PKAQUxiAyK7nPoj1um/muIKDVVNgcUj382hgpJkT5cxxjuOZH7thc4yVolGPYY2
	 NWKG2gnRWWWZfxwIDDQiBjE30Q7chp5c2vJF7X/mg0gVoUzFTuzWb8/2z8Fp9DSxPcv60
	 GeNdA863K7Rit86TfuAij98LDlyiGiB+gLMvstyoay5FRY3eTHIaMW+5crsuVWQzfug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QVUejzN+qJnVNwnktdnd5Y16i3r+hUtOn2wEoexZW+4=;
	b=qP57F/zuuXDsL1jV9hpkWCOMQIteSZqljmLtBkO0oK1GyJ4lHgw8nJfQFatTvmA/fH1r
	 I2MRViK5eUh8HAlBrUXAIHe8dlw0B9paZtCzAy5jpJrnlsvxGKnrC7k7FYGBuVZpzdIRu
	 GHCbK6Njd1SAQJykO7CTlrhQSiapMlNA4UTRLKHOn3jOSgFbNcK7jsX657T6Zo73HuJvP
	 FTEgBT6Tj/1hrxbbeq8i09amDibkRG3kQseM1K8T3Uz1mwmf/0VPzFs59NIV3FFOIIRfE
	 ZxN+5Aj1T5Dr/XoMHjkVRr4oTDR6Pm/3S8QgWyYJBidvo0U5w8RfS3xEUduJfJsLRVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pjzsy6lh;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C51606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pjzsy6lh
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso5462675ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728486; x=1797333286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QVUejzN+qJnVNwnktdnd5Y16i3r+hUtOn2wEoexZW+4=;
        b=Pjzsy6lhNeAjaGvkd2rdSbNttIoK2wTDzSI7e1Y0LClGs1Aqi9/QUEg9bM9fkarEk0
         vtLciVN83fHtOm72JO477CclRSMe4nl6bk7nA5CMIMwnlSoR15px3rsiFpMFZt6TSPkL
         Qstgv2Ftd8V7kGrmMN+O2n9nOI8mVbBxRj7z4+PkhatAtboQmpbRsj20AWe/EpLi0JH/
         AAexXm3ww9DNguH4RIheuP6XIUcbKh6hbA/H2B/BaYgu0rL6cRBISG1AaqO7hp5kDRyh
         xhHBk31QgzOfNMR0ScaOOFuNkIS/wIPelp39tIPpkx24JfkDaog7LHGQRooQgN+uXSwg
         +1cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728486; x=1797333286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QVUejzN+qJnVNwnktdnd5Y16i3r+hUtOn2wEoexZW+4=;
        b=l5RwAuxgoUJX+SfquIy7olS4A/k9hMaHnaOMVk11E57Hk1oKI1SJWchsQKdjrcMk1T
         SEMzS+wKwtvproilRMeoeYH4E8P094rCnzVDTYQmuxlPwGsVU0UDpOV4BbuS7jwdMlmr
         cgJtUz3mcN8QCFoCTcckZAkxmco7C/y/Ny3MHrM3fIDrsefA1Gznc5kXojcmJbctpXFg
         PmbPOTF2UUNNbwM7IGtV+VpcIfnP6dB9Sz99soI8OWYqeC0bXKPaJFW4PjwozEzOJI9c
         VX4LG81Vo8r2LqYlZSjXwYp+Kpof5mrwoM0lC3a3lB45U9rRxoojdDyW0kbso8E8GDPS
         y4FA==
X-Forwarded-Encrypted: i=1; AL+hErHL56uJGktP3TK8AmC6+48vTRNVsHfVHDOCcUHmLaifOITuP+4yI8B8Bv1ubsAd93FDUYtmWJS0tdEDzNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgUDpRT9MGokak6tODPyOb4Ahw9zRvKm8GSvq3C9Oadx/MCo+D
	iPcBVxJSiXBKOevhvbyPT6lRjq5OVZLzC3mohAlqoQvef1W6aJSQ4l49
X-Gm-Gg: AZFdTZezAkQcYwe1VpzvutbDPCHrJKZ9harw/CBrLekj+JgBqDK8bctSr1iB+wCmCaC
	fqvV9HDVxEkPpiEGzxA/iLF3F2to8aoh9n+OzfXR4hSSjWld+guiBYSziZStd0MpaS0v3709i9f
	Ep+u0Gv4OB9OKaa02Z100xvUEayRs3uzg6ULvQHZcMnpcbsODAZOkmXqh5n/p+wWA6EpozIPfh+
	ySYQfDLEhHzz1JttLk459uDbJIFIiZ59//Bc9nJXcBNCccl81oWntiAubfZd86Bopom+bhyppIG
	VzBiyRjRGQS8hiH7QE9tCjD54TPzXdXDwoJpKpGq1JnaPjB+KWMLH+5r1kpr4mZ62I5karV7Dmo
	9rDsNlRfX7n8xtsIkK2UMiM4H15tGISr1ET1l9QWZnEHh9INOJAzEYM2lv97baZVWFGqO5czmFg
	BsvffLD1TpW8fo5QnP3nVj/pJ+EVK1k08OyACNeUwE3AmRADpgjMsDxhwZpbzPDQAUcSHpiQ5ff
	ia/xQrLhIq5qeFDZmXtwqqOA2YzQ2Fnij9pZQkuLJcVn47RNAz+CLvdppLdrKig7yVHDCVcI9ll
	cZ1v16mLISnHIBehAh5ytlrEx0cyDjVd2/R/wlIEpQSqIGGr6ijQtAiTYLvemBCq/nCWfWy/IPc
	gN2X3EcQmprTdc8ooyhn9BcHmMExL/FoE4n/UIOXlTNPF
X-Received: by 2002:a17:902:cec2:b0:2f0:ea79:1280 with SMTP id d9443c01a7336-2f3fe788819mr18976205ad.41.1796728486193;
        Tue, 08 Dec 2026 03:14:46 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:45 -0800 (PST)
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
Subject: [PATCH v3 05/10] ASoC: amd: renoir: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:14:04 +0700
Message-ID: <20261208111409.59054-6-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the PDM DMA driver to automatically
disable runtime PM when the device is removed.

This allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v2:
 - Move devm_request_irq() back after component registration.
Changes since v1:
 - Enable runtime PM before registering IRQs and components.

 sound/soc/amd/renoir/acp3x-pdm-dma.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/renoir/acp3x-pdm-dma.c b/sound/soc/amd/renoir/acp3x-pdm-dma.c
index bea1208f1702..7a3e8fa3c191 100644
--- a/sound/soc/amd/renoir/acp3x-pdm-dma.c
+++ b/sound/soc/amd/renoir/acp3x-pdm-dma.c
@@ -422,6 +422,15 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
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
 						 &acp_pdm_component,
 						 &acp_pdm_dai_driver, 1);
@@ -436,17 +445,8 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "ACP PDM IRQ request failed\n");
 		return -ENODEV;
 	}
-	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp_pdm_resume(struct device *dev)
@@ -497,7 +497,6 @@ static const struct dev_pm_ops acp_pdm_pm_ops = {
 
 static struct platform_driver acp_pdm_dma_driver = {
 	.probe = acp_pdm_audio_probe,
-	.remove = acp_pdm_audio_remove,
 	.driver = {
 		.name = "acp_rn_pdm_dma",
 		.pm = &acp_pdm_pm_ops,
-- 
2.43.0

