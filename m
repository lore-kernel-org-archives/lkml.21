Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728624;
	b=Fn/rwraMS9yHsWcg1G70aE2/qpJ6soa23mWIrsTOzZH76r9gTRiss8ACJVtyoY6Jc4az
	 WPgHNXgZVCFUahSr+gcU/uoJ7UPq0iFUCoodDlYo036dCMjOsZmRNyGo93Mjcegp5K+1r
	 4+6iWqygssRceFfgk3VJJSSFWs8QFeNVekvYiu/nXL8GklfbPj2gJ12iy/QVxUnfRpcBN
	 THpEy1EHidvF5eQFg0/F8dKWD5LBySGTIf+/FUOq62Q5qN/lRvN7v9df4LYYfewIMnpfJ
	 pldNvrPDjERnZL6wwc0iuppeL/VFpu8J7NZkdyL+v1Pc4P+OeqztxdUdeybLvzG+Krg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aR69t2fhmu7rNpwaRI/HDTybPbDoxy1SVFfT+UbdVWw=;
	b=GcP35LY1W/v0Z4ESDcB3MPTutqdjuPwbgEhBxMNu+HiNnjnU5lxBdUvIrJLQp2sbSWYR
	 HPEWDhdaqYe4woTGXHLa+uvIA09wIhXHsQMZ+DI/22iXBkaum3uCSSLHFUMQ9KLb/4PAH
	 Kd+kcUdlzB1ddKfoeZkhKeSGzpkJ4w6zLmUe7AD7/igGSVbOtmaV+8wZ37Bn+KClLprsq
	 8kfw2It3fn1Wt0Wa7iJD+drIGyZXRN+IRJR9bZZbVcdH/t0CyyMcMpeqY/bm8IoCiHR5M
	 TxH46LEZR0lxFaDylWbDXo8uO7ZcLag5RaDNDlvUW3Y3bIXDXb07vX6u+5Baui/siuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQwhGdZJ;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D36606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D36606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQwhGdZJ
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f020d0169eso21367715ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728623; x=1797333423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aR69t2fhmu7rNpwaRI/HDTybPbDoxy1SVFfT+UbdVWw=;
        b=dQwhGdZJy+hAYg5v3jzpgrvdH9EDci7F6YLv3tGuSLybR4GDEx9MRGtXNgQm6TVn5+
         5EA2BFIWmvGhF2aHInugdWc+2tDjM4/hlkJfwXNobRoXq3kV8SIBpOE/OzCLPf9BQ1fl
         u4QRXuhsg/uiXriYa3sx9BxQ9Gw1gEgP8Eg7zEBu0uFfcAZPBT94prty7LxffqezEgp6
         sW2Ke9IZ8py4KpaZTPL6o6y5ISSBWlB4GbInf5z9v2s5mAbFlCivorvVBa6am+hSR3O4
         PLWKNJ61ZTd9k7Rfa5E15d17Ovz8LWP1XZ7Wb8yv5Br+l9wC3kQxiZRVRtRH57cAH+aV
         9sGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728623; x=1797333423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aR69t2fhmu7rNpwaRI/HDTybPbDoxy1SVFfT+UbdVWw=;
        b=DPupeNBEpEUfsB7eSZdiWQLd1R2prnvREoYObdQ2/042u6MUSs98GyeFZ+PFaLDzsc
         tKzRJB8lL5A1Ce2rYCo4OUDroQv2OnEhj9RLYpfIkVr1W9dfs8UshfLwPD90B9fJD2WF
         cO8nPGgjrBamKLKRZxV/JO0uytvYxEbAo9XYs/j54VPw1N75kU0rmB/kqQDEkF/X0sMt
         lBrpj3m2RQIFD2IBrTXh7U2DjmxwbAAHaxlIRLOiiPmbCrXKKkwzl5UVn3LcTOvNoA1R
         ZA7xEFKWZS0o4LZyGjtJcr3pqaJs8Kz+jBxcdCeOpRP7vtz/F7Mpch0e5f7/VeVnw8ND
         RiLg==
X-Forwarded-Encrypted: i=1; AL+hErEReFqysZK8x4MN2PexULRdkxOipMG3+NjDun9cTohOQBVS+j0DigsRqq788eYOBqRUxI+zaweUm8Jlw38=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFkr++eMwCfwhIBKEWqrc7l/O0Jbb+k35A+fZo+OVMu2b5h3GX
	s77rsBOtSvRUSblGwlzRdhUkKOlrXf5n1qQd+94bGhnKmhoVbXRmQbIN
X-Gm-Gg: AZFdTZdvFTzsNmKJkDSY/KETqxfD6ezJ5U2iBYsaSabmxmwUIW4ubSG7Nj38dnMxslm
	3quX4rLcrHS7chjVH8sI7x1jk/aqk5jm/v6cZE5WF6mWm70MGwm/hchZJgFaoqiFMM2mZXUUtaD
	+W7hhmz5HSCLmAZYGyoy2fVg/8GQTZyWHu7AKyyMbMzO6CXR99kjlG6zdpS8ce/dq74G12r32sY
	yYj0aWhhBnqlGAhOGeS8kMb7sJDBc7GqkjpOZxXfEdkNOeSkyW6449OD/FxlplPAWFL0cQdsVgA
	Nj5MupPWwv3cTCOdBcGIQdVcC9UBI/KXueuos1t4oYdITM4TZpA7dNRy/pIQeSgcwrk/HnWFfau
	Rg7n270+7z2Zz8ToN6RNu03pfnkloYsOF7XyTgYruWcPk8Z9R1XD+f8ojHchmlJl4ZneDAJelKg
	V6Crj1OqcmMHGr33ILLg7mWVrvIN050GZgQsUyEhfFtQwLyMB67ZeRszcix175dGifCSHhf3Dv3
	82WWj3LFo2FBJnYtmJrqlq6mVzcEJatl5YpONgdNsp7X/IQNLPpliMav3UUerOMSJogycWVcwQP
	wqmEiixDqFxh8ADzOddi2XddEKHryy8Jx4JClvOYZtAyUcfswb9fLp0NkJKkjkFIMWasjMHpOpF
	Ugmp4uTktP2i8YuU+niNEqNAMDJFYCI7VXuXmC9QQF85xbY7kzusGECEyCHHaYw==
X-Received: by 2002:a17:903:2a8b:b0:2f0:2c63:69b2 with SMTP id d9443c01a7336-2f1ba146755mr137671255ad.16.1796728623298;
        Tue, 08 Dec 2026 03:17:03 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm66621545ad.13.2026.12.08.03.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:02 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	ckeepax@opensource.cirrus.com,
	patches@opensource.cirrus.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 5/5] ASoC: Intel: bytcr_wm5102: Disable jack detection on exit
Date: Tue,  8 Dec 2026 19:16:22 +0800
Message-ID: <20261208111622.1453-6-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261208111622.1453-1-shyckless@gmail.com>
References: <20261208111622.1453-1-shyckless@gmail.com>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

byt_wm5102_init() enables jack detection on the codec with
snd_soc_component_set_jack(), but nothing disables it again. The ASoC
core used to call set_jack(NULL) when removing a component, until
commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the machine driver has to
do it.

For the arizona codecs, jack detection keeps the jack, MICDET and HPDET
interrupts of the MFD requested and reports events to priv->jack. When
the card is unbound, the snd_jack behind priv->jack is freed with it,
and when the machine driver is unbound, priv->jack itself is freed too.
A later plug or unplug event can then report to freed memory.

Add an exit callback to the dai_link that clears the jack again, like
the init callback sets it.

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Suggested-by: Hans de Goede <hansg@kernel.org>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/intel/boards/bytcr_wm5102.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/intel/boards/bytcr_wm5102.c b/sound/soc/intel/boards/bytcr_wm5102.c
index 9bccaccd6a7b..8a93282d2ed7 100644
--- a/sound/soc/intel/boards/bytcr_wm5102.c
+++ b/sound/soc/intel/boards/bytcr_wm5102.c
@@ -375,6 +375,13 @@ static int byt_wm5102_init(struct snd_soc_pcm_runtime *runtime)
 	return 0;
 }
 
+static void byt_wm5102_exit(struct snd_soc_pcm_runtime *runtime)
+{
+	struct snd_soc_component *component = snd_soc_rtd_to_codec(runtime, 0)->component;
+
+	snd_soc_component_set_jack(component, NULL, NULL);
+}
+
 static int byt_wm5102_codec_fixup(struct snd_soc_pcm_runtime *rtd,
 				  struct snd_pcm_hw_params *params)
 {
@@ -490,6 +497,7 @@ static struct snd_soc_dai_link byt_wm5102_dais[] = {
 						| SND_SOC_DAIFMT_CBC_CFC,
 		.be_hw_params_fixup = byt_wm5102_codec_fixup,
 		.init = byt_wm5102_init,
+		.exit = byt_wm5102_exit,
 		SND_SOC_DAILINK_REG(ssp0_port, ssp0_codec, platform),
 	},
 };
-- 
2.55.0.windows.5

