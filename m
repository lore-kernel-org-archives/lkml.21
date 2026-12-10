Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903328;
	b=QQaUdzImmTELUIq+sGQa08PeyUL/uTAcnWHXkoYHreA3xWhFLguNhDJh9P16FBrjnsCE
	 Ne/a150tpCYDPYI8x+AmcdELKeRHisHJ2NPce/q5p1JDJKyOQ0TMZS5/zFEg48MJSbz45
	 KM+vYgsxQsAcl8Ef0OBfLvU87KYf5eJUbZ2m3Vl0OmoDULYpFAzs5TvrVacYr29G9PORi
	 7rb+H6DezZbfLWvm9/ijXvhtuy2VycsRGKklzjnkrc6hHM0nOSqjjlTPSUipOCeAEHYef
	 dYKjjdDR+GOtGTFvQOQtOPRa538F4we/yxgGylnE5qsG79TX9q+sLSM9QsmzFObx7qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hsoFJ6ArIcJF82avJOyhGsOBBBJk/sgXdxW68uiQp2c=;
	b=plnTgZ0QE+27okuVt2JTc467nUYDrk05u+U6qHkyKAR/nC2e8sdflpbxWzqfveCgguGL
	 ntgWytOCd34yKj5DuDI2+aPu/NNWXfBT2gmSxTA7b+8N/8Z8QdECcD09VvmhFK0p2pj8O
	 BIBGUWh1NonXgJryb/+myd0Scz+I0VysFDXtr7z3g85emjj9S0M64ilRJVxUZhWwCPDhB
	 ArNo9k202J1MYb5tKZ0KWrrXO6aq8YN6RwP/NnugMBtLX5HZsaf9dxDjmzYezcgEfsooc
	 p8ZmgCfsps4eu+HOpsSSPSpzHAPCHNY1oAdie/oj7bH7CCXeJmermUy6RTboBJL4k8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWC7D1Oe;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF0D606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF0D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWC7D1Oe
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04ad2c46dso13832915ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903327; x=1797508127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsoFJ6ArIcJF82avJOyhGsOBBBJk/sgXdxW68uiQp2c=;
        b=JWC7D1OecGGEzh2pw7PEZ/lBQWGDawk7bygtcDDnLYVQJZl+vPBizLrf4iVdTNIV/u
         YADcRR1tfmec+jqnDU4CI3+2eMueuJsi0DyGogl9UvrboNuSC/BB5PpTM+aWkh6A0tvR
         97Zk/rUJLcRhAd+WSZRxQWx02phrst+POcrcYJQv/skIs1PWF9yw+rV/mcXJGM2r+C+9
         a3DDLpschxMt2epAoZwmPNmM5vTVNVBTVtcXqmQTJbLG2NWaPIyp9saXlwKKHIXwOFju
         WT6cjn+iCoArRBiDKPw9DvDRBvnQfWTWyhlVBx9z2Xb9YtNrkNXw+rMJ/6QJw9ldbdo2
         xGLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903327; x=1797508127;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hsoFJ6ArIcJF82avJOyhGsOBBBJk/sgXdxW68uiQp2c=;
        b=id5XFV43P8+enGUwHs7DYKT0DzUNOqmKMMPRjnWYJcHMaG0NgxFGM7Ux63Ho4ktjMn
         oe284cG4kKw9Ds+0tEi/yAXiJE9OQycJ8ie6Iqw91GWbN5jeNOMcZCUN1MJ5AShKAbsN
         kQtHO+2R6sqjF8WUcH4QD706JARp7PqK7ySID4sVZ5vxrSrOvzat/rtOH84Uroro+FtX
         BVQRkKhl7seHwmFt16YLjZFn6B+4iULk/V23Hwlldt36hQCSFFFRAGvelSRqWVSArtFN
         hH6OZoR5UiajkeU8joqa6Q2IzK5Zjf62tzRloUivscJuWazsWwsVPDHH7+NySIt31HdF
         TpHQ==
X-Forwarded-Encrypted: i=1; AL+hErHJpwdjue9Ww1KbYyA5QFCwNREvY/s4SaPOVvDK25FSDsju6KhPumouC5tfgePfVEIazPPzY9wIYbQ4ppM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfwzANKxO3pEniakzP7kxBXsZLHhrWFXtXT+LuydRQvpIjlJyP
	NsB2p/UMhqYDbRrstJBqoF3QmNgqfHZH+vV8SX4vIKdY+vXi8DT1HyBl
X-Gm-Gg: AZFdTZcvmfKBSelGsKAvlcHTrrSlqwQw+dA4UybWh5epFTNV3/oC16M7b+WwP07JCZv
	s0sFihHREVzmguiJB486hGCgO9St86oBnNdb8N/RcZ+c9umKHSvbes9fzh4hwPljfL1z2fCRsBg
	lM1kILPhiu2fOrSMo9tSEl8WhSPfYrPzDLgvRl9wjL0Ii+eN87Vw7wjsniQKpQx3un8y9PoHoAJ
	l+nvid7gttJ8xt4j/7qsFeMZ/bSC4FgdZ8kFUcjezoCowkw/u+qaeXo/5+AXO2Qn7Ln7po5IveY
	0JNPl61H9/shbQtavF4tkIYneJTLoomB74jg02PB7WAJMrbbkvdQJXBBdzlw3I43R7VaKbG+jo+
	dPS1JW+8peNz9tokZ/2zk6HseznbsgY7NVEsqHtUXJY24ateHddLF45oIJ98FXOukbeDqK04D3R
	M3TH7pSoY0adVS6xbGl9YByHSkZER8cmSADsRz8CuDhsuPMsDuE/EPXXsml1QDPH9Qn5WIG9bap
	8tXYsdD7zJrGDreFaOPIRJS8Nbq7j6CozNBe++b3TKbykDcQMPl/fQoKLCn7PJ9ccEWIgkf+6ro
	/2YAUe0cZu+1u9ts0ezmPf96LQZkXTPrHpPdm6FhNE1TJadY3K+7nRaN1H+dlFI/9Au/bBAmB0h
	rXpoclZ3Yz/etmWYZFFyt1tFsFwXDT82WMm82wOQpQMvp
X-Received: by 2002:a17:902:ccd2:b0:2df:35f1:8771 with SMTP id d9443c01a7336-2f42c572e5emr54393445ad.54.1796903327124;
        Thu, 10 Dec 2026 03:48:47 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.48.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:48:46 -0800 (PST)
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
Subject: [PATCH v5 04/10] ASoC: amd: raven: Preserve probe error codes
Date: Thu, 10 Dec 2026 18:47:59 +0700
Message-ID: <20261210114805.355101-5-phucduc.bui@gmail.com>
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

Return the original error codes from devm_request_irq() and
devm_snd_soc_register_component() instead of converting them
to -ENODEV.

Remove the redundant error messages.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/raven/acp3x-pcm-dma.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 879c7b456fa9..91a9bec5bda6 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -420,16 +420,13 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp3x_i2s_component,
 						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
+
 	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
 				  irqflags, "ACP3x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP3x I2S IRQ request failed\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
 
 	return 0;
 }
-- 
2.43.0

