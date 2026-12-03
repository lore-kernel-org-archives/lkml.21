Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291184;
	b=j5HFNoejhUgFBoz2d4v6C/Lv148lPQVapS6fnSi2blqfpE4RbHpUUSNOEVOQ25xkBgf/
	 V6xJAjzvxxg1Hhu3xzQIG4n1APA7n+sztNldvG2UKKfOXL4hNLMIi96NpPx7bmvMabQFp
	 JiknvaG5WnJ2WoMIc2B1Ru4Y+2HOjoD+cNg4L/c3zRX+2VEd1Zmw5/5GSFCNcVhMr1FmK
	 R0DTIrUCejhiK79fUJnyrOZZeukvN5GI0zMA0/eIPADRbaYuJ8oKHGrpcPDcKuIXsqbI3
	 fSREjbFdmxQ2VZAvxYBriF9MQUwQt9MtGCAlD+KmhG7yD7ds/QIZvZXdjyJXEHC2Ufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GN7aHmtU8B+b4zSRlaibOj25W5eVMAGiWYoFBHrMHAA=;
	b=sfAV27DZY5mtxvVSYGvVLYm8REl5OB2uSKxjbrGvt7Iy+T/6QoipnkCy8iDxmqzsQYMn
	 YoXMxuAMVsLsd1LQQwus6YwHt0T4D+hFvxZTBYR9pJ8PKdUrsSsj4rac+5JsTz9GbTCxk
	 +d2FvHEYWqDaNuvQjVoC0pGY6RROmJnfmzTPnTjOSyJwP2CNIsk+5BPBcDyD2gyVp4IMV
	 g6Xdc1hdyaLli7WBhtapPcBc/JsuXC31EEFOaxfDd9iTuBHLtmSNGfch23ZbsxMesdHeM
	 D75lYG5w7OWy4DgM9S8YEAutaQMeOKaaKrVx3CEshWHl54IkXVGX7TlpSfmOzuK2a+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvN8ElAO;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1A3606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD1A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fvN8ElAO
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce104b9bc90so1350854a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291183; x=1796895983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GN7aHmtU8B+b4zSRlaibOj25W5eVMAGiWYoFBHrMHAA=;
        b=fvN8ElAOtud0AGq275xKp0tMSjjdsZv2KQ6vbCmsczou1hwxU3m2V7FVZ5U1P255lk
         HZjQ6xmvhbwGhci6y6/Mcd8+5/oIhOt2nkWrBETAUHC4SPwkZxuhdIs+JQ0pS5xNUM7L
         IMoNyBU64Rfzv9b9tTWscTVE7rGnGZ/nxdzGsx7g+HIKneis/i6GDl29a52DI4h8m5hu
         l+EwONKB+mR/VRTTbRQmxDPCkLab1hMzppI/IcJYG6bBqp57lSAAPuQAQoDjKurE/3bd
         n/cZgg1Qi/8o0Hd4PnLK9uxHYSO3NJ7APiNdFsXnnGydcEltZVizvngQK9ruJyWdTdTM
         PP5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291183; x=1796895983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GN7aHmtU8B+b4zSRlaibOj25W5eVMAGiWYoFBHrMHAA=;
        b=UPc5BEQfGO0fE2NIP2qDX/BjjT8N0TKyF8JzYKxGoqdrsGJ7cGfKT7fBOqbzMTAqMC
         gr2xlM9VszUObMpTRI5ocukRb7GloIrWer/z+uuK0ylr9eXFIyG3NOCJp0lKBRR+Az2g
         f+0A6WsI14wGmdjE2Ce/Bmy7Db/eEqwF2Pd8UUdErb+bZrMU4JP4KBZnBGVzizJP54Ko
         HsTeOf52L6ROml+CCbDN/5hmqvT+aq1Wc2gfSHA+gTv6oyuE/y6mCWo7yokpktcEbUkY
         hursw0XWKa6wBHwjC2UEQg+ouHzqCjDdOyBUOyw1FWTRrdxFGoI6DuZ8H5Bp9i0IeI9I
         xMIw==
X-Forwarded-Encrypted: i=1; AL+hErE0b6V6d4Erw7sVA1ERvSoBiMl4TD4oPiN8owkwbPlXyItTTxhN6Ba36v7WpH+HKH4zP/3RWlTejIetg44=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iI6dc1FRpww8LcJTQ9ig9bC7vCst3+bCo9qnOdZjOvDjtYeDk
	PhiB47sanKWcmkSYZlFjAqmCyYBqTlMVmKpUUEsJTjhvRoXFilZhj5DK
X-Gm-Gg: AZFdTZeMtb3MHApXsJhzUDcJ3cz96Phtm1K5WZqm3CZ3JMIrr19GuTRkDCQKgMAdriW
	KzQG5t7Ha51M2aUTPdQdAaDbODjEeH2c9YcNEouQXOLzHpIzid3rxt08ubBwNosuMN7Hacqcji+
	ivAcfMgyg88owewMVfMniCzjk7iNLOQsSrXKsnAGn+JVAvgMBFUBaT5559B078yutlG6cwcpwL/
	sYsssmYZTjYz+ZS+Ia6oENu9ODdTEmYsnKrUPJ8Vhehr9Y4ieUtbb/SAFqYAUW3FKXyuYDQWv6G
	jOxeJfR3YWj7leVt14M3vekds3JZa7LrorR2XWZhhLwoLmeltotX1EfDK68hkl0+0P3e0U1YMAw
	sTQJ9NTvt2IXYmveiHwof+biYDhk+kbQf5KRnaCC+7jmtzykrvBxLx30gq6SFLTjBqgLIQwR8pF
	k7ahLZmXb4LPIQeMTRLWn19zg77VEmXKv+VO+gZqBK6ZxXtXeMGAOc14EKr83EZzzH7jyf9YTZK
	ZiIQOEmgNOzPo9gsDbAgbomLRh6VGrrOCmlJXbdRKPlWqrJ+t40TlIEOVDK1XAOSzo96kserac6
	A2szM5tVonGT38H2Iy7eCjHFn25Bqwhf7Md1H9tqWHUjjv5MKLt6oAQAwdCKntCMKSV5TT92TgO
	pksrlvdRgaAv4bBBvGNaYK5uq4CVGhcFI+ccbUhnHEdyN
X-Received: by 2002:a17:90b:380e:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b41c9493ccmr43616161a91.50.1796291183000;
        Thu, 03 Dec 2026 01:46:23 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14875158a12.20.2026.12.03.01.46.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:46:22 -0800 (PST)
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
Subject: [PATCH 2/5] ASoC: amd: raven: Use devm_pm_runtime_enable()
Date: Thu,  3 Dec 2026 16:45:55 +0700
Message-ID: <20261203094558.26423-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203094558.26423-1-phucduc.bui@gmail.com>
References: <20261203094558.26423-1-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() to automatically disable runtime PM
when the device is removed, allowing the remove callback to be
removed.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/raven/acp3x-pcm-dma.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 700c0ca20e18..da8ae707a04d 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -426,13 +426,8 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp3x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_pm_runtime_enable(&pdev->dev);
 }
 
 static int acp3x_resume(struct device *dev)
@@ -517,7 +512,6 @@ static const struct dev_pm_ops acp3x_pm_ops = {
 
 static struct platform_driver acp3x_dma_driver = {
 	.probe = acp3x_audio_probe,
-	.remove = acp3x_audio_remove,
 	.driver = {
 		.name = "acp3x_rv_i2s_dma",
 		.pm = &acp3x_pm_ops,
-- 
2.43.0

