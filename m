Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383033;
	b=MWg9UdgR8aUcMZkWF4XnGNyYyT/IHm165UsnDXpCmfxnJiXqZZu5fhQNOqt7jtk77jkG
	 rJnuqf8WBDv8UXFE+Vy89xJB8nWcQfT2VT8uerOqegNLDobshcNbS1u/3NJSsjBbWkNdI
	 yMaAFdknmomicrkufixmcX3/urd1iiSxnnPrvEzSEq2FV8ZXQ1W7DjtjDzgAymK4Fy05R
	 hj+BQyCWs66iInOvNFHTHSJintrnnYjsAkmZAbafdRpbCcwGhAywE/oU/Ku2kuK5r5UYN
	 S+1KTCEzr1w+zDQPyfUKhOA9jucusvTSm9NAuNOx6ThDR9j2ZdkiWjcJFd2zJSgpxCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
	b=Gsy0R5UVgNbFyJ8zPH07cHqryG+cY9jmkwXDyvmIi3wt4c7WwbCFvDRDJqnwOpXdjFci
	 oCYL6Rna/oHE0f+2svZ+rShJQ3jCH/y7oE+z2BxOlvgtUzYnlE/5A88srNR/2ncHU9Krx
	 Hpku4DbzYQql7RWvJNnCxONNLYvtTGVh7bTgxT4zXG/Ilu1uOh3xwqpzFdYHOh0e1ygVi
	 7jYV/rzc9BJqz8mD6kAz/E+2G3vytAxjzJbt3daQQr9bgstJ4CKk66TT+Adcq/XJMKQkY
	 fmAsxeDXR3sgCwmbecKM6+z+VClzlvO9pTfdyAgP1BVIUVCYXeXJhpYUtNGFcis7Ayg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z+gxB/sr";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3FD606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A3FD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+gxB/sr
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso371730a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383032; x=1796987832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
        b=Z+gxB/srqNk4Yh05V7/UfevHhjYUBCUq5VjR3KwpYVOE88jMFAUoTJbM1xhYEVSja/
         NMDAfdblgf0v7jGOGons2eiiuoyeR/bmPr3ZgnH8miov/Jf+4yg3m75XQebDKGEghIRq
         lf9qyyg/VDu3m9PXwmLZC5sPjaHWst7IQX1sFCJVcv90aI52tarm7+gACZeBDy9JBUTZ
         Ckq05ELs0d4m90t2vX/wLLqj3ea1FuqbtY74EogvHphmEyxv2aAslMuaTs6crmHH0rTz
         TojTL3ercYhx8tWEn6pp7uCxD6xmS9MvF7d7sgZSIx57OvpxPCxbpb79FbXv08UL8S40
         dg9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383032; x=1796987832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bqzNUmN/AWEkMjmKCaZYkhzQBYUFFMBxoApfaXel4ZU=;
        b=kjejbqBJUU54cV20HEdLb6u43Xn5nygdriVQ9WeiiglvG4qOpMVewE7RNPflbpEGdR
         sd9qx0w4epUdWhLf6rCANe0B7YZm4WeJDLvyvVoTEaB14SK7Om2MqJea4YogsopY/j9+
         LEhoq2hzU72ChNmaCrmS1rB5mSbIAPrOUITgiHjbOfbySRb3a8IUyk2iqUVl0aXoJo3A
         qwf6e62VlxDx4Rfm9G9a/CjTYJV4xL0WI6I9g7DBjMunDnqDx2HGhzh8jX15ncFkZ5sM
         /Tl53o5qzopUsloOo39XEfKjm8FaqOTwzM2YQHU0FhwRsVj2oZxMLlyRRrvMd3sZ65SP
         ZQtQ==
X-Forwarded-Encrypted: i=1; AL+hErGTOlkC+nZscuTpwSX4oJz/UTixWUHwbN1kViV8bJN1kjheKHFvPayqfPGtdagcT7lyDNip2q99a6lTqv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBH72b/GBrW/K/+KeHu/DKegB8S50owqnzSRutOsBqRcsRxZft
	O1FQsFpRL9uW1gJyL1Wp1OgnBPh7XMn+u+yY/R5ei7BZnkhHVok12qYJ
X-Gm-Gg: AZFdTZfB1d7lUT1tOsQ9vK6U6kAorFRkWfbmRMtfQbJYgHLq7v5uBAkjbpu8Wcl3j7F
	ARnBe03d6qBLVPACOBGjbrNFuMFTItrmwJ9XcrG98YEcR5jkX7zLjSIERuIXueYsKF9ePdy/epk
	6u8TK2QPJj4htFt0qyom8Mkf8PI+9cSkKVA4tVDuyUZAar9FXn6QN0cEFQKcN548mDY3oJiJLaH
	Sry3HVQubX0dP7hPo2S9iwP51yXc2+D7mxIF/hIod8Ug/mzCN4NpggN3gysmblYyKJlBsO61kfF
	YUlHfA2OXA9dr4VaQnH0O0j6XNApGOrjk1ga6FrYnqJWi2l7bzWwgCAS+jmWE6v9yYPdp2Mv5Xh
	ZirUBNsu0bcDK7ZE2KyRPZ8ENRAgo7/Q5byTGq0tWBOVCnTj4PXSZbFtoPs8vBxY3TVeN3ooV5B
	jTgWLMKbCgozc5JwyKAz7wOSO9J8GJhwY3Zeufg6eX5ldI4bxMK9petB7XW8qG1f3gr6SbFJ0PA
	zijmEsI8bWUJ1khm62HcG8jdnJx0K5TBj+QDAxdAgmII4JTCC3FjR8Py7IZyPdOkf+DTSyMHKL2
	26CHnUBfDa1XmkFhiEdNXerrsqF0j8oPD/A1oIpd43idHW6mvVIqtrdrcgyAAKwaUoMMMMt/GqH
	VyuesY/wZNoHW6/N7kl/d2+9I7asHRRonbS0lCs/KnXoE
X-Received: by 2002:a17:90b:1a84:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b5e069989bmr1537821a91.53.1796383031957;
        Fri, 04 Dec 2026 03:17:11 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:11 -0800 (PST)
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
Subject: [PATCH v2 2/9] ASoC: amd: ps: Simplify component registration
Date: Fri,  4 Dec 2026 18:16:37 +0700
Message-ID: <20261204111644.63432-3-phucduc.bui@gmail.com>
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

Return the result of devm_snd_soc_register_component() directly
in both PDM and SoundWire DMA probe functions.

This also preserves the original error code in the PDM driver
instead of converting it to -ENODEV.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/ps/ps-pdm-dma.c | 13 +++----------
 sound/soc/amd/ps/ps-sdw-dma.c | 12 +++---------
 2 files changed, 6 insertions(+), 19 deletions(-)

diff --git a/sound/soc/amd/ps/ps-pdm-dma.c b/sound/soc/amd/ps/ps-pdm-dma.c
index 6e2e08c097a0..bb5e79c6f519 100644
--- a/sound/soc/amd/ps/ps-pdm-dma.c
+++ b/sound/soc/amd/ps/ps-pdm-dma.c
@@ -397,16 +397,9 @@ static int acp63_pdm_audio_probe(struct platform_device *pdev)
 	if (status)
 		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp63_pdm_component,
-						 &acp63_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
-
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp63_pdm_component,
+					       &acp63_pdm_dai_driver, 1);
 }
 
 static int acp63_pdm_resume(struct device *dev)
diff --git a/sound/soc/amd/ps/ps-sdw-dma.c b/sound/soc/amd/ps/ps-sdw-dma.c
index 6b78b2d49b12..94f5264d5c89 100644
--- a/sound/soc/amd/ps/ps-sdw-dma.c
+++ b/sound/soc/amd/ps/ps-sdw-dma.c
@@ -681,15 +681,9 @@ static int acp63_sdw_platform_probe(struct platform_device *pdev)
 	if (status)
 		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp63_sdw_component,
-						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register sdw dma component\n");
-		return status;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp63_sdw_component,
+					       NULL, 0);
 }
 
 static int acp63_restore_sdw_dma_config(struct sdw_dma_dev_data *sdw_data)
-- 
2.43.0

