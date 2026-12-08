Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728500;
	b=DL3ju6xsO6V7VpTd14A8xwG4sllwKWgYncPPRfajOpKG64mn8OQHPOuNcS6yi2ce6oas
	 Ep9FOm/rDcrjRK9/3ODDO5wf8MNavFp6LgCfkmVFu3kWygXUbiFgfjyssUTuK5pbJouHk
	 yTkRPZIN6Qo/LxlTCiwHj7Pv5ZJWEYzP2BqfTeCFweTivS74sjlz/QR3OnmhmQaPULvQn
	 //VQJ69j8POHWA1edNnToMR0iiHth07kaJIOaG3ABTPQ138ApI3rmhaxdMAC3wIus48ad
	 gS392V8Ief8x0IMSWdCD2ekwqKFGKqYHWZzGz5enWhNAUOvi4b3bsi5vlaBGOi97UQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ia6goFOQXVeV6tXRx60MxU7wN8g+LDcazvnI3UQka9c=;
	b=5oppHSTuCVxORQJ7n1tcdtcvsrGrPPchdOpAuy8i0HaahByEu/K+OKwSrOyFKO2YdSJ8
	 LwgCCADvTuh7VvosdG300oHEz03a3NRw8RxonXTR8zbTA3Ia7julMbU0RYlsUo/JhvhZi
	 mD6qpWou8OW/fM/dtXts0FccKiMJlOJEF+x742Zce7EfaPCLxLkfTgKs2xB+nt75ioJYW
	 tG1DyD6lKnaAbiJhynjaGzziJGTBCb+mgjzsok6f51PmJ8hnXlCirYQm6nt++c2kkbc7Z
	 y/jpN7LyO3QUJntQ/iK/0ZvoWrXe5VduTkGoGpvVIpBVYaAtzPZHE3ivkXJ4HsdSK7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSzBVsSv;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CB7606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CB7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSzBVsSv
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f01f296937so32246045ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728499; x=1797333299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ia6goFOQXVeV6tXRx60MxU7wN8g+LDcazvnI3UQka9c=;
        b=VSzBVsSvBiN+GciXbymjhlkpJFK7FW8rpIAi/KL/v1ihLim1/dMCR1EOoygoHuh7RV
         SODSHiV6tgOK0mQPN8yAluCIHe7JdPNtW5BK84GOErS8anvoX6Rh9/ce6LXDTQSKnlPT
         cDkYfe9Swa7ROKbIrsWs6/QwZF+HCAWYK+Qq9fL1KX2vDweU9/OoKLkAbp8NiEYVr/Ux
         ciUbfpZW4fLm6mU8w1vOaUXmoW1BJxMINFpfMR79GaybONtzJeMRoDw2hoTUikoBM2u3
         swV8Yy3Ag9F9N2mLJJUkaILXqe/ykXWHi15LmDX866jioCefTdFO0kVypfs2lPxwV+e5
         TjPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728499; x=1797333299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ia6goFOQXVeV6tXRx60MxU7wN8g+LDcazvnI3UQka9c=;
        b=nM4fQ5vqVC4omHyN4kRhDVk1derFCLn0hBe+bbI0CtqK5e2RJ+A3fvUPSHvh0Afqe+
         gaQgxUuXmQKRIdmTMFhPjfkSmZDv5pLwG5q672zNDQwYMaWgydCeZD6hJ0sCbj9hQ0Qo
         Wt+jQEkx1rvKd6aVATrkDVGfjiXSTh/cQ+JIiVzG9zkHcnsAyM/37w4um1C8pNqFn7Ob
         c8OYGU1uIPsGJF2gRUEtIBI4MGATcYyLkgGYGM8AzXMIUTr/5VO3E2LXZ8MpLY/x6jOV
         iMgfdtB0Z0Y72A460tqDgzsIZwqIxTdMWg4hJ1VCfB+72lhVGlOHNMgA0RTbMssn5i2G
         tiHQ==
X-Forwarded-Encrypted: i=1; AL+hErEACs5MYYu7iCEv1WOMG2u9dcrYlhWT0d31KRcthO/fELcFOQJNFvjB7kX7oJKyMQ56vK5VE2DJx64XSjA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUXfmL8yN5I7lF8isxo36E4ofwEq6dcTG7Qr8X9qswnP3aGSyo
	CWchj7TsGjTLFt7n7jLqRAgskwZaLLv/ie+BhXFTRih1rWb3PjvnWRd7
X-Gm-Gg: AZFdTZec7JJSP/oVlh2NqSeGYQ+kTr1scmdZulZCVsAcYoRky9mWiLoxUS2CkpmmAs3
	eKgViGt9T+otllYPlsg95yOV0fY4BSFgBS82Tavkf5mtZ4ArZ1sl+2j3pRkVnz88D/vYd8AuB8S
	pM2iSfdoGngoKbwx9vXR2xSncKJtPZH8k5HhbYiIkfx0yCbTfvF96P5Ik28ycrO2u63xRJBqIbS
	+Twu6Ik/tJ1gShp9qM52oqu65UKr3/chEYnN2L2xoOsVnwyAWihO0BQKEGCTc3XEeQMBwlMT/5Y
	hjMHrafD/5OVH1+YFH1NxqCxqT3QT6YzdH8Y94thYYV+TASK5RceCtyInl6ELj68hzY5C+QO5lE
	OVrcZ/kwb836WjAKspQozn2kQ995JXxzoaOkdCNl7uB2ZjKQDDEyZyfizqatFuurO5vd1zzFWJ8
	DOXDJHWgucgUuSP+97GRxEG7BFvRXbJaEd8JvOmlRUDj65y2sZ7rl1MqO2lYLzfBX+ltBeuuIjm
	L4tcQJJZF/Mc/Zpz61ppESXm1L6+T7kKE7dpcSnmAXZIrcGEykgV5dFLkZUI6qIy88RzV3Xf7Wp
	HYKt2eqBx1OeF82OnYoLIRmQPUdqjIEZnakl2Y/krdc5YN+ilbU6GCuPmsPaIVSDgc3Tkv2Yfvr
	PcytAYgvvYYB0LsskYAn7aZNRAuAJ0MVsIAX8BCr638H5
X-Received: by 2002:a17:903:468e:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f1ba226089mr122674455ad.55.1796728499339;
        Tue, 08 Dec 2026 03:14:59 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm28326125ad.59.2026.12.08.03.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:59 -0800 (PST)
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
Subject: [PATCH v3 08/10] ASoC: amd: vangogh: Remove redundant error messages
Date: Tue,  8 Dec 2026 18:14:07 +0700
Message-ID: <20261208111409.59054-9-phucduc.bui@gmail.com>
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

The errors are already reported deeper in the call chain,
so additional dev_err() calls are unnecessary.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index 01c1e8c8c18d..acbc9248e50e 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -412,16 +412,13 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp5x_i2s_component,
 						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
+	if (status)
 		return status;
-	}
+
 	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
 				  irqflags, "ACP5x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP5x I2S IRQ request failed\n");
+	if (status)
 		return status;
-	}
 
 	acp_writel(1, adata->acp5x_base + ACP_EXTERNAL_INTR_ENB);
 
-- 
2.43.0

