Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795899521;
	b=hLDA8NmjecNvCP4zFOOhgqQTqkSIqLChVR0uF+6cRW3i7y0/7JL2OAxRDbjHfQ4JPOmj
	 JjHf9l67p8K1zq+CLVnVzbnh/XkXvQkhlSTca6qLZ3t3fKD5An0KFQU+CkKzMVLLDpzQD
	 z3YbZs3SbZmiFAIgxH7RKXrAYvBWjZc0t3ZDzTajpmeRkOwDjOnQqny+pzen17rY7kcTS
	 KZP/EACz8ZYHg7p8zlVeLLl+qdXZyAGoHED2+AXbO62tDxI6lK+Ov30MUwidUyUCQW7OF
	 0bbVeQraYPlBpT/95SX2mUziIuVUhRxVbKYEPnCJE30qUyZ9G7WDdT4MsutQuJUCGbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ohRDh/2fp0FX1M/o/ica+zPbrZ3EdZVD4DzgTrFJ5MY=;
	b=xVDu9uHbznkS0Pl3mxFP3NqLeOtJXdznZiXkjtvKU68Y80uebNgVsZwt+WlirIt4Aff1
	 h782lpOBLzfD6u82xaCqYO4+6ZF56prWPvCu6nCgjib9ukAdxmd7O15BVDmog9w2JuFuW
	 sbIY1UmwADVfP9USr1q0SrQY/rbMNujexJYaPC5AooB8TMjRy2MHrqu1xuDyBXYGzVtfi
	 w/F9x2alga2KfhF3ZvreyCuKgT49tPmH9MydlMBu2GMFhRWNmD6VPfnvQ96Rfl9wXzXYw
	 2JbgtaUiPIGUe3sBdZPLDx6/OiH7acf90GKUJt03WCVBmOSEXBKYT/K1EQAMUcUOu8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCYPBmXI;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDFA606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DDFA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCYPBmXI
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492f0a1b685so6615762f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 12:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795899519; x=1796504319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ohRDh/2fp0FX1M/o/ica+zPbrZ3EdZVD4DzgTrFJ5MY=;
        b=xCYPBmXIrTV6RqiPulaABLpStQC+BIQ1p6RePTPD1FpvXQkh9KY+7uZL5IHLtr0XF/
         sUKkhGCHMnST9ECeMQW/BeSdU4ROTGY4BKL36nIGe6+tQp3MFj+RyxCWqj4EClENEJy/
         LmH9kDFkfYHv9dQC2kfeu6xPuwINkAfjvmaiNQk+N4GRrgloWVGbm5cIFWaEXV5BWHQW
         q4aOWF2x33McwMsC4p7Y5WTamfO25zUBlvL7e2dfKutkpJkrQ9T237MnuVxjDLRFxxGd
         fqg0YJxkd9nmjn1b5s9J49HuX2pSLon37F0l0E3lDEZpoqdrgFEveFpue8lllqbC9+vW
         AM1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795899519; x=1796504319;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ohRDh/2fp0FX1M/o/ica+zPbrZ3EdZVD4DzgTrFJ5MY=;
        b=BNxuQ45000yOir+OXQXWXeNNumZUtslU/Mv7PQsnOWOxwVyhf9rtWd5GvUrXzrtuZV
         6jfgRjBZZ2jgydCE4s6MznRKQHW2y9RzasA0bUAy2ZoqUIk2LPU78b+8z5AEyyzHS0ac
         QF6YN2kzNT88P0dc275+UZXMZ7a5rtzpowymMJ84/npIEnJBGX25MXDko1HQG7YHKnmw
         f7t2BLDeJxTHfaf5m+yk1TmfczRkkCJKxHtbvP+ijFo2o1wamOaoA/2Rqnv0Bt0DjF5w
         EMbbXEVi+TJmKBz82E85Y7fr3eUyRTHVOUFlKEhALdSvuKskPsPjmLfMMlltRn08OywR
         ataw==
X-Forwarded-Encrypted: i=1; AL+hErFv/Ly3azFi1wwUGESeMDf6s9SbUSWbXU4BWV73vpIOK3IM8Sp0rUm3qe97LkNKW+oH4qNVYJXwYHUppNU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DevsnZdBi2LaIlfXAF62lggQ7kCuDKrpMbik40s4SHwG57IGL
	Nl4pUsW4q9qtidILyffQb56NsDxUw42ww6c5XQUerLr5HAOM5zJzZ2zK
X-Gm-Gg: AZFdTZeTfZDQSBU+0Zu+B/PC8CENcgpIkbFXVAXaSJ4RlrDggYvjvqakmeFyrOhIKWc
	6iQxINiwlwnQgo9CdvS8ako3MgLZlt1XRgVQNfDGO30Rx5GlAdYUf4QTGu8rtw1eW0o964r194w
	BGswiaM2BO5vZeoaPpJLmdo1ZR/eos9ELhUz62+BnpK4OqsAelNzcYKDfr84jZohjnSYrAKWCJy
	kpDNo+jFVxCMgm26dJ386/jJ13yHPLqSYL/SSpTqiA/r3S4h5h0OcE2+BQdPFQmrljdZwdFOsOb
	53P5hu3aWjFaYF2NqIgV35tXHpfo+6G08AEmfdSdSqavWXpNe6wUw/caJhzk7EFgHzjfpnDY0Sy
	eC2B0/TvOKo1bJHtTfWdZrwGXdqpmUzUugE3rQok/4R1seFLWGC4nbfxLVHIKP2+s4T6HdjOQQP
	+zpsYJkZTkPRbdujMv4nSVncj7K/D+uQ/t85lBS3XLpz4mVviQm/abCHK8ovaSRmltBbgLIrn7o
	CbatpZLyyzUMw7ECOpru6m1olphpxEIjcyX6ErgvaHa+l/OOvkAa4crlzHfFBDeWPh4VNB0B1mr
	kIKUM7FTXoXjFLxitVFIN/GtdZ9yNRk0Dfui
X-Received: by 2002:a5d:5846:0:b0:4b5:fdc3:33ca with SMTP id ffacd0b85a97d-4b5fdc33455mr35249632f8f.32.1795899518885;
        Sat, 28 Nov 2026 12:58:38 -0800 (PST)
Received: from fedora ([2a0c:5a83:4109:1b00:fd92:c2e8:1f4d:3b80])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm62953630f8f.55.2026.11.28.12.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:58:38 -0800 (PST)
From: Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>
Subject: [PATCH] ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG
Date: Sat, 28 Nov 2026 21:58:32 +0100
Message-ID: <20261128205832.18165-1-jrodriiguezgmaker@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add DMI quirk entry for MSI Crosshair A16 HX D8WGKG (MS-15PL) to enable
the internal digital microphone (DMIC) on the AMD Audio Coprocessor.

Cc: stable@vger.kernel.org
Signed-off-by: Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>
---
 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 1a2b3c4d5e6f..7a8b9c0d1e2f 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -485,6 +485,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A16 HX D7WFKG"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A16 HX D8WGKG"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
 			DMI_MATCH(DMI_PRODUCT_NAME, "Raider A18 HX A7VHG"),
-- 
2.53.0
