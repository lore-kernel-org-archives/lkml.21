Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823466;
	b=kKyBEZ5P0bHkta0cIwN7GScfFtZ3nh9H8t7J68XeJjrbAJ4gAAIt6wu+7Yr+F+7+HtF9
	 IJ3+37lT7D2bBvDKhaSFgM9uHLpt1tTpvUFbO+thWAvskMM+Ket2uT/XTZzgm3HRt0TxR
	 FYfNaRsJUmLNZyufYh/+fRYRE/z1SRIngw/D3zkARsBZcms8a86BUA8VdwArAWBt3A5uI
	 sFQR3TsnJDby6ZA5xv/+f9Dz21FGOyNPpW9SWQNdnPHWGDteeD87uCcPIZlYzb0uxM04R
	 zeKt9Jk1f8/3mXils0SS0iGvO3zeh06VAJKzxejmaojJ5q9f43rlrS0+FfaTd8Egdsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EX3Zc3qjbeMEsmQXlQvuc8Q/DCsnm2XWuirn/2aeLc0=;
	b=I+DCanC+ic5RxwrTjRnCDcXB/QfyFXM0kD928vV88OTFeJg0mTed2JvvY3pzRktpqXfa
	 b0f7ADyoRuYk5j833OnioThcMOCajITy9nHitGkHd8WHM1MZTy5RumC+yYItHFK8kZln6
	 Zklc4AWX39oWs3gNL26JpOweOyd3QoT8JErESaaTABXsLK5RHfqZ3arlJWTzXJ+TEEYvL
	 j1TpU10pIlLErhw1VXCUCfhoYoYb8APU8azdZtrpSkYBzThg/VRii1PHut6mkGHujZlH3
	 pWZ5cqzLMDp0j09HwUBJ/CjvTuGA2G4lLl39jg0EK4eJBLfV1qhJUiP2Yg+XZ7f7lHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYL2NjaF;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A40606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3A40606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYL2NjaF
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so2065718eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823465; x=1797428265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EX3Zc3qjbeMEsmQXlQvuc8Q/DCsnm2XWuirn/2aeLc0=;
        b=MYL2NjaFw7c/cKCIZT0RBhUVqVRq/BNcOT4HnFaKC7vHi1Ddcrvy282afdkw2H9AoS
         LRT0H4UpykQ8cwJgg5zdkjXLjU0EhMAZbJ4xZSlcUv1yOzjStJnTLJTrC8OJNRvyXD6Z
         DNQFKwgvKA1s2tfqDXc+67EcEeO+sfftmqilgkoc6qE85f8uIQdIX7jklz87MIn3d7G6
         S8XnuveYmKgVaq6Tq0pQtsSDKyUtjOM5BYki421XhVzzVkv/lhJAiDuzx09LDzGuMqBf
         fIgIFpGuN+sDifZ+ROBdv9Pi8D+PJAOVuuzOjdsujxpyNevf0lyl/dj7MWDS9p/zC0uS
         V19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823465; x=1797428265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EX3Zc3qjbeMEsmQXlQvuc8Q/DCsnm2XWuirn/2aeLc0=;
        b=wqwKi/O7uNzxpC56X2rimUsV4GtsHWt8+ug28FQEbACKth5wgzga7D/+nmeF7K2KPu
         Ikltp/VQwUX/TPaFiLLefbDAR1oBX8Jek46b42XFn57Wx77BBj0t85q74Eur09zR4TWY
         wQxyZXygAv4E3N4jwyvDYUFsuh5WA2nExA06/fnEbRKsqsmeYw58RL8HMcyLHLCWuVnX
         40sDV0Vib5y5zLgT+6/MKlQD9y3pb2wmmtDZ8dwrLhJuqMhG54jp2LRR1reKtWsbOKpE
         CtpG/oxA0z2HJQSlZigw8lcQMCqoBxZWVcWzbiNaEgOk9pnVRZ3UjNigqZ7YILaoYzhA
         Sy+A==
X-Forwarded-Encrypted: i=1; AL+hErFbwQWH6cpzMDRmAUxBjl/t87GUh5Kq/hVGRuUEqGZsO1Z01mOS1+MX/WcsIIbdqHhg2kGFYbykD/pK7fk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbEJYqXZTpO74co5axwh687XksZ/uXIF89IwtsJSUROR2+E3SK
	mfYhsMYkSbBSEqsiKYLym834SPfJXFJHaPcP6vVIGyKXn8TQ3IexHiG1
X-Gm-Gg: AZFdTZfdSxAyXSlcPkJ1lFQ8DySd/39kH98ja03UXlINn1Jhtr3KFG0G47ggeWv6ZQL
	nmLNXp6RXzTAL2GWdZOfpVTIak3E7ExBSHsIZihYoUPzN0mZ5A27fQKRH9UgbdC6ebwp5sAE2NZ
	g4urerzqBIH7e5NDRB9wOVZnti9p6R+CzEgg+X2ai8D6P5utZbPw6S5Xwc9+xtflrVYIKee06hC
	Wq5LrfE5CqqOARZUii+0awVOZU5LW7rBmvs/kgHkn6iDU0gtO58gfMjTnNvLDibEWG1bdGV5zUy
	vSe/1/B4gKvKZbMkJNuRIoTZDav/HsjHvdIrwG/L0ZtIuYixtnZdybd75UI58JdoFCcG0OqyFKd
	Vs+9cqYa0HJyAVmXo0TooP8kEK40PwbKWGXrDw9SI8YAGdpfV6W5jniboSda6UHyLP0nr9BbD8E
	vTNuNXXjyImXND+HjfYXKKas7ye/aTDS1/0Y1s9r2v9eoqDyY+ZmNCnqdr1t0JWLo+x+PYQpdjK
	YZrKRiNKoF8Y75/Cda6ywIgdw2U5oIoh/N52nVjZVZHKz2cS7EYmgUuHspLnXnlDaXxbcPfd+2y
	8XI2C6C0++U5zAR9UMct7+ZB8G/5+3EjEW+JgiBHeg4BnDVui687ybi0L82ejFR70MmiHYZKODl
	qPneN0LkwCx6v0KcEVd3kXo9A2bF7vG6NWymJC4CNRNhEKreMNYXL6anPdGJQD+nq14NM2s7l78
	oji66RsiRATij0fDhY1eYvKQ==
X-Received: by 2002:a05:7301:1c15:b0:382:8358:9e03 with SMTP id 5a478bee46e88-389bc344b58mr2927041eec.17.1796823464902;
        Wed, 09 Dec 2026 05:37:44 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.37.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:44 -0800 (PST)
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
Subject: [PATCH v4 09/10] ASoC: amd: yc: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:36:18 +0700
Message-Id: <20261209133619.1215-10-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the ACP6x PDM DMA driver to
automatically disable runtime PM when the device is removed.

This allows removing the remove callback.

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

