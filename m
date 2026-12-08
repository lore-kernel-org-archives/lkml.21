Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728478;
	b=KTGpp4m4Mw8XOjFVgUWe7SO8QKfd2QNqbXwK47ImoNIYE28qkOqMCYi0NSv52cu4Ymq6
	 0R7lkHetcJwS/0k2e47Sh7yMWI7HnqSxriNZxGnx8A2CO7G/EVOyaFqOCU2k7B1ca6aNT
	 WEtJSc5d1QKnZr0YVxuvmYixA/4fnY1+3Hya36Cb6I3NPNXIRfgQ0+w5TlBoyZ99maxja
	 xGz185xfwlrkKIpLDBwLpLrhxC/LyN1WyJVO1b3bam5RmV8LWny4++siOIpsBueOF5NZz
	 snMFxPYRZtmEj4GW1Ftu4kMK6oeviWxosLQoFPQOdhvxMUZoXv1Z1oJEhzPEaDZBZCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cbJOUAdqoRZu6mhMb5m/ICwYVHFga/THVxMetIIw66o=;
	b=Hvcv5ZcBd/mIyFprU25AA6zUwazBQYaA3bf58jCbjE4l7Mkzr4d7ORD4uDiAFnYzh7C5
	 OcDlDVhyBCx3bFuzYlMejpcmzpfCSbgsXQGHiF5T2u7YhrWJVOI1yKk5eoEZbM3y9Id4G
	 Tei3zXffkIyB1Fa0NxkcF+hN2pVrHFWDOYCSmIm/NXLxOByZX42xxWDdAY2Hh75V2FgTT
	 6yszbArr+mtkzzTf0N47gm2mcEkFTwSFtDnqB/lGmgXYggw5bM0oV7P3ijblTNS3Mq7EX
	 RAKzHeyeqx3HL2DbLjypzu/XC/mSUjRnEAFlpgTZdAfVDHESQMae8/btPG4TWihOmVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IISSSAI6;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0850D606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0850D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IISSSAI6
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2efe591a1f6so15928345ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728477; x=1797333277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cbJOUAdqoRZu6mhMb5m/ICwYVHFga/THVxMetIIw66o=;
        b=IISSSAI6OBv6s2k1fs9zCk+i13XjAftYSuY/O2OeEq0UlpgNmzTQ2jrWEeuL91gWbO
         zqGpY0ViEcPch6Qx7psQJpds+VVk1Ywfg03IL7ERruDaXKdz1GRRjpfdvnaIHvQuVPso
         bceegkkqopMC57F5BkwKCO4pN24USKcbUS6uoFED+0XiMAFqdIRfM/6InhiuVF7L/pln
         7fFy+V4nj+dUJ9Det8o821KO7SDI4XG9Q3N1No5bDG5EFzoAqCWXIq6mDSoSBrPLCFkB
         YZNTEUaslpMZx+JNg928qdR/WPyqG1hUiGdokhWj/CRp9zo5Fj5DFMpKQijkWV1obNRV
         ZxGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728477; x=1797333277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cbJOUAdqoRZu6mhMb5m/ICwYVHFga/THVxMetIIw66o=;
        b=gGeAgDzimCNaWL575EYcQHbJxU3l6XG8KhMc3anqkIsSJSCI9YqaknDYXShWpJ1hqT
         8o+6xm0e2OdcZA6vLJXJPDkoutFm4z3918TmP8Mam/8rT7f/wwjLSXyNdsxi+khrXr1d
         2gKF09oANiBUhdSsSbuSyCgIDKOqTInyOZZzLHK4asuVc5zVh+/8jMc6Iqqzz6/PodcT
         qkOwWIGJBi94mzAu7W5xgMl/OfjEStKT9oS4zgo07b+0ZSaNheQqmBBaJi/50gdjFDMf
         J9TywINqYIKURhUgIbKVeHswMGnP6XYKzdijha1asBqeTAdUYznGo9jYCgjS45vxVe4f
         dY5g==
X-Forwarded-Encrypted: i=1; AL+hErHdBR7VjZUm+R1Cl7f747w84sr88dEZd9VeuBUMR3TptV2fIguiBOTokGlPe0VvQHXnz/TdLmOSTFDjKMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY0Z+9LVYiQiTj2YrOe4lTtgGH+0h8GR+2y+rV6JDPrSPqvtPP
	Yaxc9T4MJJZAIvd498lfP+NVdXaSZK74oTzkEG3YILoFxOrJyNIsn9bOi4USOw==
X-Gm-Gg: AZFdTZcAwHLV8QP9EdINP4N1N4qbJtinviP90FELNBrmAdz63rR9Y6xcG5bS0xU0CMn
	gXKRXP7ylyOlWe0wF9KiL7swAvk0aqsfG6+OSshYnxcOn2c4FMyvoZJjtKGS4Boi7BU83wrv5U+
	MEFwvx0Kc3tlbOhMM/pZC7dxziqLCmJogRAaAuITbLTzTzclx1dCTmYLJBvFaw049i8lSDfufC1
	nIEhpOEDXc2Jc2BvhzJ+s1y2isz6St/iiXnKlsJZjLaOKXNJLnB6dIXI5BgVTAJ7xd70Br4FHXq
	fJ7AKNv+uIobPCcz9sQHn1HH0TAKYFjToPjqkjKDcOQXY3q3GQQAEyOHOHoi56zTiwK9NU7XxDy
	pfE1HJCXG6VDr29tERUWYIlACKOgxMsvEN3scfsCigYZCxRgG0ZNVeCa4MMOPcByuhixjPFmbjA
	Bl7xzDu8qBjfv5NtwX81SgxZfD74WTEkfSSbyK6jE+vIw6grJ6+jIvikufVn9ao4/ipK8+n8nEc
	Ft4chs8maxjC1lpHl5MnfYiqSkQ+yxKZd+4v0HS5rMRu+luoErGxu3YgFRbPRstfsQ85l4ab0P+
	sXs42E0L1unElSQozO+EiDbJj009SdY38AZu/0kF/ims1XPv4d9ENsLSSSeANbqDZeSESVvQRdh
	1k2R1qwEJA4AI3RqrI8VcngzUB66kNZBW32v3G7Y+f8AADMwQ3BY+X3EACt4AoOwCeg==
X-Received: by 2002:a17:902:d54c:b0:2f0:3a37:c12b with SMTP id d9443c01a7336-2f1ba15bcfbmr132425925ad.25.1796728477380;
        Tue, 08 Dec 2026 03:14:37 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:37 -0800 (PST)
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
Subject: [PATCH v3 03/10] ASoC: amd: raven: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:14:02 +0700
Message-ID: <20261208111409.59054-4-phucduc.bui@gmail.com>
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

Move runtime PM setup before component registration and use
devm_pm_runtime_enable() to handle runtime PM cleanup
automatically, allowing the remove callback to be removed.

Disabling autosuspend during devres cleanup can runtime-suspend
the device and clear mmACP_EXTERNAL_INTR_ENB. Set it again after
requesting the IRQ to ensure interrupts are enabled.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v2:
 - Move devm_request_irq() back after component registration.

Changes since v1:
 - Enable runtime PM before registering IRQs and components.
 - Restore mmACP_EXTERNAL_INTR_ENB in probe functions.

 sound/soc/amd/raven/acp3x-pcm-dma.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 700c0ca20e18..b397559143bc 100644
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
@@ -422,17 +431,9 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
-	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
-	pm_runtime_use_autosuspend(&pdev->dev);
-	pm_runtime_mark_last_busy(&pdev->dev);
-	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
+	rv_writel(1, adata->acp3x_base + mmACP_EXTERNAL_INTR_ENB);
 
-static void acp3x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return 0;
 }
 
 static int acp3x_resume(struct device *dev)
@@ -517,7 +518,6 @@ static const struct dev_pm_ops acp3x_pm_ops = {
 
 static struct platform_driver acp3x_dma_driver = {
 	.probe = acp3x_audio_probe,
-	.remove = acp3x_audio_remove,
 	.driver = {
 		.name = "acp3x_rv_i2s_dma",
 		.pm = &acp3x_pm_ops,
-- 
2.43.0

