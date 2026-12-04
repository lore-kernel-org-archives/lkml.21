Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383052;
	b=A5/sepDyLpMm2lBloXz0Kwgvq9QqfQmBA7O60Xfs2iaM8kyBJ85R63O0GtGYFpcieRKV
	 kRqNlp63KnVSdPLpJYUZngx/OFohhT6KV+z3u5O4SzhQfXae/GJNFrRkTEDCYhGuVCxJg
	 abIqxyY10eXYhbS21kiziLuIxPKmHI0nBHAOqyesQbGM8JiO078/C+q1ffl7O1653QzCT
	 iQzKaoppT0Iel4uSgO/OZsfJyGLy4iqPR+v7k6Z4rR8DR6HhyRHS9tx+MFoOraFqZUahk
	 pc/p+MvCtGsM7cIk6B618XEi0jXGz/yA7hSxzTuuiMGiuPWUYBA2ybCPkKTWMw0BRrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SPfg2zUSiNHJFjP8VYHjV+BpNRxFxq3HE82asuijqi4=;
	b=mECqqAhyBCtqsvJe5CXRa3BAKZDQTpmHZNt8Jj64EuE1paoV6bSGCGxwnTZKCr1yq7tm
	 4ttnnk8G9CUmNLbBb6uJxsws/tx5ukRm8Y/72oV3YgiDLhqpnDAidXvVKVG21tUbBIz6f
	 28o9s5iieCpmkbRA06bzufOpLGQoIr3+qlaQaU/KiUVWhPASt0SAwoJsYpMznJ6vr+NZ/
	 n3+wknIsE+CHg7fV4ZG+pxX8BcEFxp1SF7AXbThlfZtNQPOO6+4rJjjMcDpkLTopVA01s
	 57VAlJefw61A16+oLghq4lU+1O16CtJmoDs28ey22ywFaqYXuA4W5sB3W6QD3bnDGxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1l7afcP;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D299606A33B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D299606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1l7afcP
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1119051a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383051; x=1796987851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPfg2zUSiNHJFjP8VYHjV+BpNRxFxq3HE82asuijqi4=;
        b=Y1l7afcPeH5PCUzN76j7ZDG5mF//mbTpYnfBsvDfJ5kqKrUBjrxymldd3xACJ6u6mx
         qyICzCgSsDTdM69mNjlskCePPbyjANr4y6sloZMtKcWsWjM8+2oeA7Eh90b3WZrntURP
         E0yqFZZLgxXlmJsh+yXoAqI4Y9qIGSpIq5+N/GXcxCw9DzDjAK9Ojk29dUlwaoMsZrVS
         SNLmwhVoD5qPDNgbNktejuEqtZR/2QwUqyLKLjkZGvjyLRt42vMe/b5+uzJBAS1QaAft
         swNGivENpGnhegcF5ICwbiBc2hOUzMGuSc65ercC/+kEKJm/SCU2vJOT0Oqdu3wtyqaD
         NIJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383051; x=1796987851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPfg2zUSiNHJFjP8VYHjV+BpNRxFxq3HE82asuijqi4=;
        b=pTeA15oNoMDWDuLWR6o6CITvrGhUcyylNkoKklc+PyT0m2Jo1/wWfMhJcFce32wgAp
         bwgrv36vnvUvAY9opss5zeNmfPuyrPdhJPIiGtIMyJMfilqyJWla3/YLumin3Z5eSvFi
         9Tj6Hkw+kSzEI1CkWCLaav4/ymyhAD2uwOF9XMVex2KuP1HUlwt+OaB/U5kdt78Bp2AZ
         UBkDLSJxdFYtensOCnPGFKnoLoe2FHnnKOwGjTVD0zGVH7aAoY+wMmz5Dthng2dZQsIn
         3YMfyF2iktnFJJN9Fbd6pL0bzer/BoqBLafTuEv71Fe7WDO9vkik3QU18W6suL/WIvmA
         EQTQ==
X-Forwarded-Encrypted: i=1; AL+hErEE5EsQEDYx0O1a2ybgWsSXUz/TvqFrMGpQ6LW7A+sxKOaGs/9Zm4+xhQ0GqwCLpkeciskbN8OKFt03iHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDQBB7uAfi/Y6wgy7huzIjIXdy46+rhwYEWzhbL1NiIX9Fly6q
	fIpn5YaYxwMFl7V40nnrqSiwg/3X7UGwUp2PBM60SkOJ49ZM5dtwW2u6
X-Gm-Gg: AZFdTZficXvPVk3huN21PTs0TVFSPc69n8zlRCCCeMe/UkiBUY8Ep8jErXpkqJQDrSI
	kBTAPsXPmyHtO9vS58geiQGp3OjiC4Nx6aTTfKDN2dv4G6EDxXyVFd1DjYUdNZHQiH4JF3KV2ea
	+NDgtDmHiY90OU4Ank1IIckGVohrNkfQMlqnroGEAyZot0Aob2GRrqnCqMV1VW0qITai4PPxnwY
	cAcHQ8K/ZDsjFsFa6uA9XxzzDEigW29Ocn9dqKmet9vfrlNbrKXsXbIXJ66O5zj0tUNbkhKzkT8
	sGZ8ig6GbdKG4U003NSMSp0TE+4dag5WTdl7/nlW0AR4AOMqp2+gpAm9HQkrLG6HDPRSp8w19jg
	pjPidjED+MvKsfiqiukTjZv8iiHx3mcSNJMMYxwxzAiCFNIVKyxdWSO28LsGv8LG+iD/lEU3p3p
	4jwnYIN3f+Ue4oxeVR7vdA4DYCmeV76JH0Z0QN0d3ZSUAgzO47uJSjjtAvZK+mv3gahOhxXBMNR
	xrzkbI2fruiHsno+k/P3URKC4hbJGbBbxvlW7qpKWYx4AhLfjJbLmXAMgg7ZufnTRxYVTGgIDPp
	FzBo4IvHG9NxBTczPzupB8Ys9B0AbplBhuKOtZrRNYpbzCPNy47SRF7+hT+Irc/g0wH5zeAp8nV
	1zqMJGD7/Ui5ySZioBjrUk0LniJKhh6O/bRRevYL88m+G
X-Received: by 2002:a17:90b:1d49:b0:3b4:4024:70ae with SMTP id 98e67ed59e1d1-3b5cbd2b4e8mr3918890a91.53.1796383051271;
        Fri, 04 Dec 2026 03:17:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:30 -0800 (PST)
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
Subject: [PATCH v2 7/9] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:16:42 +0700
Message-ID: <20261204111644.63432-8-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the ACP5x PCM DMA driver to
automatically disable runtime PM when the device is removed.

This allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes in v2:
 - Enable runtime PM before registering IRQs and components.
 - Restore ACP_EXTERNAL_INTR_ENB in probe functions.
 - Remove redundant error messages.

 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 34 +++++++++++----------------
 1 file changed, 14 insertions(+), 20 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index 8b09e66610b5..c6a247efe8cf 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -400,30 +400,25 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 	adata->i2s_irq = status;
 
 	dev_set_drvdata(&pdev->dev, adata);
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp5x_i2s_component,
-						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
-		return status;
-	}
-	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
-				  irqflags, "ACP5x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP5x I2S IRQ request failed\n");
-		return status;
-	}
+
 	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
+	status = devm_pm_runtime_enable(&pdev->dev);
+	if (status)
+		return status;
 
-static void acp5x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
+				  irqflags, "ACP5x_I2S_IRQ", adata);
+	if (status)
+		return status;
+
+	acp_writel(1, adata->acp5x_base + ACP_EXTERNAL_INTR_ENB);
+
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp5x_i2s_component,
+					       NULL, 0);
 }
 
 static int acp5x_pcm_resume(struct device *dev)
@@ -504,7 +499,6 @@ static const struct dev_pm_ops acp5x_pm_ops = {
 
 static struct platform_driver acp5x_dma_driver = {
 	.probe = acp5x_audio_probe,
-	.remove = acp5x_audio_remove,
 	.driver = {
 		.name = "acp5x_i2s_dma",
 		.pm = &acp5x_pm_ops,
-- 
2.43.0

