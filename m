Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823437;
	b=y5WEsNzHpVek3QGBHdYA2m0aRz8JyYRHisz7mQkIvI1XJcOb7ZMAzsVqW6w8UXX2Q9QX
	 bz3soVsfkYs9ER2Lxcdny+v0dAolgBec6l2/HdqlcDMxp9G4vvM5OaCECyYr16zYwrM56
	 5CH6GrHPCFjF7J4224yH5jl5bdV+KdnFMqnBMGNa9MWCtb/OiVhZ/xksygw7QDWjvGjeg
	 9Bj+xf5JLdn68qxXYTMpbFWLrfePNRX/AlSyI9CxHF0OHyyOT6A+HVoIh8tlQXuoGUysd
	 +Q6JYYuVyNTos5qRRMkHhcF5DkzSiw3zH3jcf4pDfpAsZ0/P6omDIWu0++6rJnsDGag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QVUejzN+qJnVNwnktdnd5Y16i3r+hUtOn2wEoexZW+4=;
	b=AIHR+CDSAd/9MmVAHjMyq2TRbMNaEmDOt6G2LhJRmemnMvvmiuTnr9miaiymRJGrNM6F
	 mJHCdlXHRZRytJAaYXaazf6gJaNOMb1Lh//mLyYO4tyJluJglgp3cQ4wHE/PCN9yvDcbt
	 nu2xWkyZW2cuEK+oeHiLSdZYnaxbJbbVQY4o1Kgfib6/I2ij6EC8CXC4VBA2n2ugrTiC3
	 R8BaZmgQ1uEv9P6lOo2RmgK1B1GRvbgv70r42D95Wvef8I7K1zLEGU4OOFxqunyDdg5h4
	 mZrGET2pRQkPiYqX9S3MQi1GsMWakTu/NLO9KOYSbIc656t59FenofDlZRdE6ra0ZxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WeEhy0Ss;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6EC606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B6EC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WeEhy0Ss
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3869f03af6aso1229455eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823436; x=1797428236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QVUejzN+qJnVNwnktdnd5Y16i3r+hUtOn2wEoexZW+4=;
        b=WeEhy0SsU0AbA2fVP84HHAeaL0/f1tLBkD9f2ejPS4xlDBXSj16rRMlvyerAwIk2+k
         scbA+ePPtwPKSw0IqBhtQJdsLZunlxdKJ2JqWdBihpy1Z4y+lNcNZ23/m+cyhCTqWL8Q
         iTlYv5vrkWzTFJqrxiIl3TcbdONAA4cOQI0IrSO/EcJwiXEzg7Z9Rj4m+y18SEPYVDBu
         vAWJiCPAT87LUsDaZPjUzfYiENYNM5YuUJxN7YNzboYFwjr8PpxNXRshrm3uaPfQoKtg
         39tZZ59wStkF9LocoIPwJyfv1rwD8YtHnzW+2sDUeOWkw4CNih98dH234zQ/z2NC+Scq
         tcgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823436; x=1797428236;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QVUejzN+qJnVNwnktdnd5Y16i3r+hUtOn2wEoexZW+4=;
        b=xgJ0rIBfXRrQP/+lxNISMCkvLacqe0r1rAAcNCM4EIwPstsQTciF2iABd3k+g7kf3c
         3OeDHqgWryKh3LuJV5rvWRNpezCV4Euc565ZUnKxoeBc4NeuMXmRgbHIDxQZntGKRTPC
         ztHPS6DZ4IejMUVbdzvg5KRrv9JWNHBrvmRIRWe0Vb6vslEXXeKDMbO0LihJEHxWU2mC
         eXlnHKZhJ2o5h0WfN0D93SPphLQlAMsW0lNKtSkqFnFiD7mZSA0bECIG4/OE4EBHqAR+
         /pDQ5VDFqpQ6z2ggkYQes74blyjmL+lcgNDjh11ZD6vDWcU9XeqY9TBSNKIz/Wy4FZG5
         iBMA==
X-Forwarded-Encrypted: i=1; AL+hErG/UiLB4hF8L32TjTnhsvlYct5Kux3IYOj+LdwNXzwHcLgTjiJp6XGJyoTaKTbyNiJJJjubc9f3zSmea+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq3ZexAFLEc6BbCGydLbezx88Twxd44/elfnb5bxsDuBpVWdeL
	0dJIYk4zgq3i1wUuf7UJmIcgylW2Y7FnI8LMKvp9iIaBSoiyLk2i5R3seRwGuQ==
X-Gm-Gg: AZFdTZc/tWqgP/7TPZVFB9xE8e3ZB0I0Jne84mDLHikpy0Yjm76/JRCHl96TiBVPwy1
	UqmPBOGSGSIPZxul1XbSgIPvx5zpBbacDnMbrWAA7+vqS9j+Yx6mPdQvZwkHmZ1iIV5Z4sc7yjz
	gwCBaueVZFL08XJCAAaqyqm1DecMSeKdRoS2KvD0ZINQEf1m76xz9/HmYKQSERWqFPPvid6Ll7U
	2g1DFLAH5m9Pgo6rCcaz4fYhvPTUkfXbfr9QNWT+PHeIx+ZFP27TH4ht3ClI9MW2Tmrrk/dPNo6
	Pk88np7y+qUQVdpeFtP5BlPx9BRq6aqzgv/bOsQQtpXeFmNLKXweCfowHsn7AhasueG1ta4X7wu
	8EbwPDKnz8Sy+rWz5a5AteM94H3jthX+K9wxGsX+bQmmjKs2jxN633PFOsXKwOviMXEry6bpIyt
	YA+NNNrPS2T4kZAwkF5TjiFB6ODooiKhcm7dyEfslwgcxwt2sTKvs0eJ5LLX/os+9XtoT+2c2Ao
	9nEPvKKhnD60VqOddZEFGVIrbasHvb9HFYe0E69d8rfogaqSVrzQbas0cHNdE2AlIS30dX2rEkE
	u/WyF/8LqZnxiuVbbjexc+cSTtuDrgqmsiHyhZS1UPmZAqyiXxXMSmHfYtTennf9vtA44Z9Yb36
	/XvpHjkZuIHPXXB8H0MIUgRco4SYh4kXgFDD16MQWSdOOUVh+H+bzT3su/NvKf6f90uC2vg4CgM
	i1
X-Received: by 2002:a05:7301:1a86:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389abed3750mr5871807eec.6.1796823436138;
        Wed, 09 Dec 2026 05:37:16 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.37.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:15 -0800 (PST)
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
Subject: [PATCH v4 05/10] ASoC: amd: renoir: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:36:14 +0700
Message-Id: <20261209133619.1215-6-phucduc.bui@gmail.com>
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

