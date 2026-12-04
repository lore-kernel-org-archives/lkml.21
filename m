Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383044;
	b=zNqg/LH51XCOrZHWOWrODKjJP8RTnxwu+LzKmZtdlFqYc5QKjBZqc/+SaLkjH2xntqj0
	 W1pyTSmqcOU3iqLMbbRsc+GY+7zv82TjKvOG5kRqDzkOm7z7AoUQIZCFZ6D+wLRizi/mZ
	 LOvsj/GeUF7yfrKW98hzCzIgN9cODQlGeKVjuQqZeuWc2Dpa2lZ4FLWg3si2hGr+RPkrk
	 XeTKVuwMIFUSPxQtKgTLUX5SHRH6PWYAVUA4IeKf64MtzAMAnA6S4rfWVPUSESqaiNW0E
	 I3iTMJzDWbqxFO6jFPO9DwOnkbLbC1zm2/SilqcvvY8QnEtiXkmQ+7XZmsRTCnbiXVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TeB/zh7GidxTBI7VzsKTnurxDpEznghm4i9BT/yGfVo=;
	b=4AS+/mnzwUqC+mjxn6tIYKBp6m6nIEmtmgg/fSCDymZlpDYDVEAL14GKswy9IRI6rEwQ
	 50MHMwD4FBDQDlV2i480WJ+3lf7/LEemgYydlvdGytT02WoXrHuvJfpsr979qYsMN5TRZ
	 +5Hk8VdMnOGZpeUGF7zdIQz0r6bt42UvTwhJ/I8OOGUUZwUfDXaQ8o96XScv+YSEgcco6
	 Z7f+LZAC54rwuph/xRZFWjG51mIfYPURuVIXd/87Dw+J1AeN8a3I7AceBGnnDxLgm4D+3
	 gSU6DJgYhIdogeC7vphuKWK3/JEvny3Qw95KVi+riqKTk3o04HZNoqvxj2CMQE5Wx+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hax+Q1Bm;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4722B606A680
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4722B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hax+Q1Bm
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f037bc348dso5058045ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383043; x=1796987843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TeB/zh7GidxTBI7VzsKTnurxDpEznghm4i9BT/yGfVo=;
        b=hax+Q1BmbLmj29ktatIEH+6jUqmifqnFO8NuOUswEEnv+O2fCNRNmKb1LgXF7uySo2
         N/MH5sCtqo7S9DBZmBOqAikN/J2MDCef8srWizlyhfc3kC2S31WujBSC/d8Ygt8pnZeo
         S/FzEmSPBoZUQsTmq/1v6wfzYXWeTf7geEGLpVSCb7ABcMf7gf/LqdWug+3d+9L94gAY
         mTzvL53Pdg3bRylRK9Ca+gw+xjDK+0m85KD35/kw3zDDgWzyD3nzb/FaswDEAnVtgveO
         lxCgHFlYzWYiHx5G+NMiig0oBAN4Pgr0EEXkv7vCrAtZSbOWjqkabF5Y4jvDCbNovNMi
         zSeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383043; x=1796987843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TeB/zh7GidxTBI7VzsKTnurxDpEznghm4i9BT/yGfVo=;
        b=Z6LEXl5gwNoZ7J4DZo0qHG1+fi49BbFGQLXrD6u7K9e8jFNYaEvrlg3z6S6+37VkBC
         PKaN7e1Xfm6k+E7Hg+t0q1tZjNW/ac1DMcGINQiZs4JuzwUy9xC1qiaKpOHcMwnc+q0I
         BXBtz/r3Zblu7Y8V7TyUWDkRZQ4QjsKIBc7AWiNBpJozzTqrF4naRUcJJmZTQWSZzLoT
         74Gwa0ZHTo3HgItGEvx9pGS2w66WmvB3gjwEACUOFRo0ucRRMgLWA6kls8AmcNUUY0gv
         H/fb2qQ3LgzTC1cydDoGzY8lNfnWThBj76H8Oe5g372Muqk/POcpwGi4nxTdwjrDyIFZ
         8JfQ==
X-Forwarded-Encrypted: i=1; AL+hErHBLnuOO/ejXYLOkj6kD3OrkAzBBpmPq/Ku1ef3hIuVgmTZxYoHEivgs1GrueR+qA7JH3aXhGiR4af2PJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwI/0czYzrbReorSQP4nvBiRwK1BeWWHJ5UlFOeJhU4WBvy1/V
	eZrIfbhvY3k+j6IhOMKgh6on7pRGB9u0gPCpkNbU0ZAPBI26HpjLP08U
X-Gm-Gg: AZFdTZe07cuZvJwi4LGU1bR2tlI0dLXGWJixjSFPkCPZcnM31LHxxPoVLM8pf5RgLiJ
	4hwAvpm3lQF8EdrMb8SdRFvarEyRtsJHLGNSo493hf7Th0ddpROcbCtI/19CSFeHn1WqEHPsqp1
	FE2eS4oRyhOFMS+lANu2Y0lF9w8NdUUDy8CICaV2Kz+4eL1u16Q5ASTRJrA7KC9HmR5g7EV4pPy
	GCDO94Ma5PgJy5NztrW/rztpt5s9euSQHA/wbV6rXD/cHivYDCvlqlAbWJwgkPGUalyFoW/4VFS
	ZHIcVn7im2x7VWfKzh7Dsz1MwqxLYHiuAOT6rvoRrkhBygOAkPxUVZnQYygDQE0FJBFBTm4uycP
	9L5KgSd+pXu+ExzdNpa+vzjl/hdV1DEGstvVtoHrQAd5jl7EdvxJVFuo4glsYk6k0rMsWJ97yxm
	dph8SZCHNm4ppf3m7+sIGqDibzk3DC0cp6m5LSgqk8dtrkKTA8M4sCmGNycWTu3gakvw3Ka5iqy
	EkU77HkkjAklxFpmAjit3m8yiLeyAbWBry07oCfINIZy5QmvdLoUPldaWxuhmff7YzUasQe7rJc
	JcTBK4OoCgyYphDbRMmaLH5uqtdsvZTKNiDSOj6d+7ocGQUtm+exAOM2od05yUaTpaeBPUwx7JU
	Ib2mKWv6GTJOx6HsOsfJnsDFY/K6vmlrZ7gMxgkt7JdWzLjMqh1VPOvwiSfPBUmja3g==
X-Received: by 2002:a17:90b:4f8b:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b5e06844c7mr1511554a91.40.1796383043637;
        Fri, 04 Dec 2026 03:17:23 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:23 -0800 (PST)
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
Subject: [PATCH v2 5/9] ASoC: amd: renoir: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:16:40 +0700
Message-ID: <20261204111644.63432-6-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the PDM DMA driver to automatically
disable runtime PM when the device is removed.

This allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes in v2:
 - Enable runtime PM before registering IRQs and components.

 sound/soc/amd/renoir/acp3x-pdm-dma.c | 40 ++++++++++++++--------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/sound/soc/amd/renoir/acp3x-pdm-dma.c b/sound/soc/amd/renoir/acp3x-pdm-dma.c
index bea1208f1702..84ee9b931858 100644
--- a/sound/soc/amd/renoir/acp3x-pdm-dma.c
+++ b/sound/soc/amd/renoir/acp3x-pdm-dma.c
@@ -422,33 +422,34 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 	adata->capture_stream = NULL;
 
 	dev_set_drvdata(&pdev->dev, adata);
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp_pdm_component,
-						 &acp_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
 
-		return -ENODEV;
-	}
-	status = devm_request_irq(&pdev->dev, adata->pdm_irq, pdm_irq_handler,
-				  irqflags, "ACP_PDM_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP PDM IRQ request failed\n");
-		return -ENODEV;
-	}
 	pm_runtime_set_autosuspend_delay(&pdev->dev, ACP_SUSPEND_DELAY_MS);
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
+
+	status = devm_request_irq(&pdev->dev, adata->pdm_irq, pdm_irq_handler,
+				  irqflags, "ACP_PDM_IRQ", adata);
+	if (status) {
+		dev_err(&pdev->dev, "ACP PDM IRQ request failed\n");
+		return -ENODEV;
+	}
+
+	status = devm_snd_soc_register_component(&pdev->dev,
+						 &acp_pdm_component,
+						 &acp_pdm_dai_driver, 1);
+	if (status) {
+		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
+
+		return -ENODEV;
+	}
+
 	return 0;
 }
 
-static void acp_pdm_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int acp_pdm_resume(struct device *dev)
 {
 	struct pdm_dev_data *adata;
@@ -497,7 +498,6 @@ static const struct dev_pm_ops acp_pdm_pm_ops = {
 
 static struct platform_driver acp_pdm_dma_driver = {
 	.probe = acp_pdm_audio_probe,
-	.remove = acp_pdm_audio_remove,
 	.driver = {
 		.name = "acp_rn_pdm_dma",
 		.pm = &acp_pdm_pm_ops,
-- 
2.43.0

