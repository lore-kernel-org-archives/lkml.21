Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903333;
	b=YZHELTKiHnCpzla+LwS9LxdeDXH+YVGgB7QpoJmQ0hTESJR8wzDYQ42ZHatDXb7hIWx1
	 u4OQg71MeLnTp3kPKi5hzLsVD094EioYrr+xufhe4ok4D9iLI4jFopCMxfzVP+3A495S6
	 UdbCEz53VQ0dUbUa+Z2/XEtdj7mkCW6AVvy+GuDphO0MO4vA/axyKF3vX/tPH3trhhX66
	 01feXGs6YL0qg2FaOXLFakI/klcA/2inhxOoZT5e363YLjLj7XwhZLTaqQFoRIpzllOic
	 oC6+gCctTHZCOBQYrKHcmZ3DxsGINvgsNXDpZ8zATqZvp4RoIj1HYSvzqbtEBaZWK6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jvBtrYEI4U4MMEXbZDF28l+zR9WYknIwqRmsoDQyQfQ=;
	b=no+5gaF4Y5jMehLKEX5+FmfudF7oe3Bt9ext5pNKQjFqPn4oAgZSVE8eBdH3vy084EMl
	 cSUaLGlz0RmR84ieL3rU62EwD53YBaAYrrJonsgjs6ulUuk0n1iGYWnqOP6F3mxyhCzNh
	 bZUUnPxxxeaMwnI//0nf5Y1gDwkANhGW4wW5dkfsQ8B6Sewd83PFx/51JfOKnAid3tlW9
	 P/Q26xEmsTx3Ih+Az6RwdxrwFqOHW0yg4oanNumc2FrMs0pJWPHYRLom96C8nyUHMyASt
	 UIFtvOqvckVqglTwerTuiOWo1/ClQkvkGPsn8Mn4M3bbgsxnrbvGd3o/gNgxNs5XsOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gW+8w7WK;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DB5606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DB5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gW+8w7WK
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0481b35c9so14806845ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903333; x=1797508133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvBtrYEI4U4MMEXbZDF28l+zR9WYknIwqRmsoDQyQfQ=;
        b=gW+8w7WK/06iXGd/jWHivoFIrVL1r8EPDnw8eKxKr9b/HNEzSEqTPDGY5oUyNkcaqr
         CMpfU/TtvfF93ykadrJAc073+o6q+b4ZQ/KabHPJcBDHWxJKNRfYLuULSKuy7/bwuvlR
         X0HTv7Zfj1E4GHAzfccn6AE5FGBJ6m8jx4Eq9bjeS0qlDGHYR5ZzG5FIeir+j55uNmMB
         RuQqjcRVDbFM71dG0klVmIG3oehxpPnjm4NrMtDF66VZY2ewvf6JtqFIC7h4j5NJJBZv
         tqFbKCDy1MmhJCNN+1cCIZo9FXeTs5SnHkUjiE4+fcjcVxTDEDfupURTRU88JuPVi4ci
         Tyww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903333; x=1797508133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvBtrYEI4U4MMEXbZDF28l+zR9WYknIwqRmsoDQyQfQ=;
        b=YY9TqaYlEo5IzD589I+zbsH+j+Cd3XGhuteeUaoHEtpOmyQkwTGxAzj/8zRd1ZlZc5
         9SoN/r+ROjSauOSR71sadUYZdrCaE7q4/RJhGuLu74hO/xcpWYY/a1A3XNUhYM6KnRad
         2eAPJ5xPBgbxG4jKN6ANHTWprQxC05acd769TvbfZAmBufsrPLqHq7+U9RzyfRd/9g1W
         7O5ef5D8u4GZmMest1pQ+I81EwecgYNyECF9AcvGFi4LPsYTSbquJ2UvsMDChVskSMge
         lsPnzkP09KUnOSZCZphtDa05+WZfRBYVZBL/XuSvkvldY0/RDpnScgM17p0PugsMGYUc
         IuVg==
X-Forwarded-Encrypted: i=1; AL+hErEWVTNV5Av2TSldc24TBaitRs8kVEXuVdPKqrY+1PlTzXV+t57hwFyu0RQ1P9lWGcN8pHhyi3zmP2Hqbvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWzaahDDVkyqDMB6yy9p2dkXCFNoe6As//HcmdMBp/r6Bf1O/m
	LH2PBdjVkUrhjonJFXMwBkH4i+41B8p3ZLLXKYfHCW7BG+6ctfSVcV4v
X-Gm-Gg: AZFdTZf72xN7qHQdOXaceB6tltSR3kuFe65nwfuA/CPVsYcAiJRPnl2GS0Cpp33qCKq
	p7tXWkk2VE9OT/Bx9xYwdkayxK7u5s+I0RM3FGkJqZEGLNiDQg4a0S9zJ1u+Rcv4PDdXKub4OGn
	lwZxpThjvEDZIb/8p+0wZOYpYaCMYAa7sGNaqaY4/NOcvQ+duyp3JyKhBgMmXo8Z/CyY9rtLTqY
	TzZ7kYVSI0ctY216P4kXxoMZMUm2wk1uxRNvXE500QMJBaUpdGM9Nw9J39UInroEsYv7UQCTjTm
	b0EwRMv/Bi59qvmmz6sCv2TFOvsFU6LuI0108TsgpkBQ5ZiNrgS3mkYz3JhGF/wqHlD1bMmOpWM
	5Damh5Zr93z/rXuPO0UF3zSk5n/URNzI0bvz6Y4MPxxKCcv7RI1Szm/61YN2JPHAIkx6HFZh+mZ
	pdKzgUc+UXW2J/gITYYM3U7E9zIHgCvHHjUe7TuKCro70hBhhRyDO5PLK9IjRqlU2Vj8LmQpmJ/
	hD7E2Dl6fi8C18o6+BWibUVUw/eCUJ9PFdUUTNkErqP+ThXYTSRsTBZDvQXXbDrWi3t/l79KSDP
	68OFM9ZHI7zlL7jy4qbNEPJW+QUYzPSonuXl9DvtkSGBb6PietmHE8dK/DHN0x2cE0mYgZ7+pKE
	mdKrUZtRYyUlAjxz33FBrRMc4V7rMmIwxSyqwSY5bcL8w
X-Received: by 2002:a17:902:e741:b0:2f0:a814:80a2 with SMTP id d9443c01a7336-2f42c550c51mr58110305ad.47.1796903332552;
        Thu, 10 Dec 2026 03:48:52 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:48:52 -0800 (PST)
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
Subject: [PATCH v5 05/10] ASoC: amd: renoir: Use devm_pm_runtime_enable()
Date: Thu, 10 Dec 2026 18:48:00 +0700
Message-ID: <20261210114805.355101-6-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the PDM DMA driver to automatically
disable runtime PM when the device is removed.

This allows removing the remove callback.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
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

