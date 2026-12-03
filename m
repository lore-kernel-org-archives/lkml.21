Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291194;
	b=mDjaTtjJG5d/rBq/3iQRgUk+dzXE9sQ+wUGnlpoF8EeNTG26TQUXt6K/vR2sadyPCW9T
	 tFn1hylvUGXlVn31c+MWaDa4uWN4VXdByfdSOlxqWVJy8SWhQVUQHpYo/2O8/JYIeYeZx
	 GVG3GbVFVwOzKK3RWA/yby9UVEySY8XMiPW5Fcia2WpnfzyhaV3dEit09RlLbI8/Vf73h
	 RQMKDev144daoXh+qw8guka50bUI1qH+lFSrHJWr1ZA+SMIbg3S7YcJE/OoEjvHm9nfLu
	 pOOjRdX2TLUII8OA8jqez0yFaAbNyImLYGEAYTyHDomAPLQf9Oom517Fn7a/RhxBCUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A6zEVrz31iVmfkpDBByHbIhOMXs3l93nc8tpoCALGCQ=;
	b=aks2pset4Es55MGrG4WzCwqY4rSnX/LreQaNnol0b5tf6h08rivDQkqTDXCxM/uPY55W
	 olYusGxTmkAsoz85Qs2wxLRMhidPEasunT4H9KNGIV5kU1COL1ruOkEz6VU5t++9tFeq7
	 7YuzH2Rr5tOryeiZ66PjdXrKFGQLN8bTub6dBjeipcJ4e4+5khoO4I6oOYbm85UpfgoZo
	 DJOtPMJx++4JCiVR9dGDRDmA8qyAxBz0T+Cj8SkWzmJsacTFUHw2m1ihIN0QD3BbYQgKv
	 HC47NutzT7DuhvhQcnhTeB4xtUEi7Z1UDWRwOJii3okbMDsSoWcU1c0J3tXlt6F4Y1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHPg7VSg;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44109606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44109606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHPg7VSg
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso5974167a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291193; x=1796895993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A6zEVrz31iVmfkpDBByHbIhOMXs3l93nc8tpoCALGCQ=;
        b=AHPg7VSgRMSDiF0K8LxA06UY/bti6aoqQE8QOeyAhkxsfd5F4FtCer+5UUWlZ3du8/
         5Xth4c/sVVepb6pclDkLmP/HmyPzoXPipvcN6wErjg+HO67VEW+FVO9tgpVLBRM5E4w8
         wo8PG8QoH4yCSBVWmkxdjHDVCuL97lhmSbhu4emEKY6CvPvoBpzbOZJznrWnPvMihS8/
         qcpRKG3Nd9qJ+K6krKk5vLQ3U6KxhmXbeeLuy3fJeUAVWQOF+1KsPbCPkW+1JUltApJK
         Le42k6Zzv2091ikASkWM/xRIq4EnHd6lyGlTxD+SjKEhhlrRs5RbC5XrahSkQcwhHGFF
         ngNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291193; x=1796895993;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A6zEVrz31iVmfkpDBByHbIhOMXs3l93nc8tpoCALGCQ=;
        b=pQzAdjhJP4CaFzZWiL5FOGNLlsRm1E5FiEGfvOhYOi1Ln4ovv4eGVXnmNGFD9g0aTN
         fSxHFHJ0k/u4ew1POH1XbYyMI8LilTtoxK3ijPM6AYoBLmkzWhSJGyU4EgfKrvjtNJeJ
         e8verbZNanAVZD3mOUX5BeQKoeHkcE3M4aNDCiDQbb4tBdc/BCWi7VjsbQPVeARMaoMX
         8uQbimPhNfgda59NOh5dSfxNs4FOnRauCqYG3+J6l4vbQQFzYDR0LDktpYKgNNcmY1uu
         Pdevvjl17UVOaS86hO6aLfH5Rryb7swlZX7JY9PArvZv1Y5SeETj82VaCVQXsp3da1Bf
         0/5g==
X-Forwarded-Encrypted: i=1; AL+hErHYRpORN8WYDrtrG3sTkmGmh3e/WBMJ3VLxEkUMsMg5NZrBYAkGzu3+ggJCNjpHME1Hq3NitKeeGh5lHC4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ug8vGYJMXpPShp7lq2zvytKKbtD//ojySTEP11HZnahWdBb3n
	tAWmdzihG4faxneGAP81VFrsg4Jq55phfTUBBMLM0u1NSnz3ty3x/fLf
X-Gm-Gg: AZFdTZfiZrx+WPPWiMq2fw3sL1Nr86Qn5Y73qicAApJPFCeE5WJwFWxTRrT3bcebZxS
	WyIeJhc4Ygi5W5OOZKQYa7Pml9IIRifTmR1xCuTnoOHNv7ni1VSihP0HIKa5mh03Te8hRgjYY3Y
	HY1FYSAO04NNdYPQAn0eirDQyXgw7vG+Js4IKEkUJYO0RqPGo3qzczwWlnQZUVzSfRr1rDHld8B
	bjeKQu3swgm21bSjJLDKiPch2T6qAq4VPRZl6MQjm9SylNFPktRRXwIGgrhHOaeY03yHrijTCht
	/PxhFO6GPOR5Co0PxGr35UJHe/qHgYaVrd+482Cedviy0bNxYtsEGEkoHDhlafKS+0oO6nxA6ga
	RPOGcXAAmqcZRiL0MSkZk9H3DcjPjvYRIBA6WfQVoTf0kbST4Exrp77TY9jn8s086s4wj4oplWy
	lZjZF2uByAGCzF4yHtxd7BFpdDhCYSvS3D5QhhiCHevDBEG3KDF+UqMvvN6RjLu+15Lt+WobzDM
	bPvJNzBhgZ1lHF7LeZC0mw92DwNTo7cBvJJ9+OyRpWSWYHMUMoYXG7Fd6GCeQ8BR8oZ49b2/+bq
	kM03Mqi4FE2IunaRSWcF9cKFhu5unBlrvchR+SzO4mhKR4XykFbKIuH1ze1TysDkHiNzfvy+g3e
	MosCgPVv2PETKcuMVFC4ueBQR/u+qJZEX1U44cyNkYT+8
X-Received: by 2002:a17:90b:2683:b0:3b5:348b:9322 with SMTP id 98e67ed59e1d1-3b5348b9341mr21175418a91.30.1796291193504;
        Thu, 03 Dec 2026 01:46:33 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14875158a12.20.2026.12.03.01.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:46:33 -0800 (PST)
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
Subject: [PATCH 4/5] ASoC: amd: vangogh: Use devm_pm_runtime_enable()
Date: Thu,  3 Dec 2026 16:45:57 +0700
Message-ID: <20261203094558.26423-5-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the ACP5x PCM DMA driver to
automatically disable runtime PM when the device is removed.

This allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index 8b09e66610b5..c52288c4c9a8 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -417,13 +417,8 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_mark_last_busy(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	pm_runtime_enable(&pdev->dev);
-	return 0;
-}
 
-static void acp5x_audio_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_pm_runtime_enable(&pdev->dev);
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

