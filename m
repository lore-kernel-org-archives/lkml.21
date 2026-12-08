Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728423;
	b=FrC4mAGKLA6d8gf5EDO24sodiAAI+sQU2/scte+e6Kz6GTgMIsZ6RKUUou282QEnhcyZ
	 UAiZZQeXBXt0q5f6+SAB9bPL/NtAW+UqY3B3kzTSnnQyYorDl4PZWawVKT91IcfkTeQuz
	 8fg1W5Wnbp2yGLuHgkIkR7xFRe+f/vJEYCxlET6pxAZ/CIcoRzoaBwr09FW1We2pRBdHq
	 6MrLzIB8AeufJFG9/vyMEVfQh0s6HSP1obTWv3byjrsSFFv8WbDLgqxAe7DZDMOpV1sQH
	 63A+NfKBil3DzywkWKXGYnu+MA0x/HV9ZuWrazZeZnwSATh7s+jlAB1nhsvgnZ6EGcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gr0PTjAMu6P4Y3Eo+Ul7BlazGhzywRDyPmks4J3MB6c=;
	b=aSyoSDS+S6HC/d0DpeQIu0qop9q7hF1swhnpTZeuHgctNkTuOPsh0OPz0pES4nL64ve1
	 VrDl9V8t7CxC2KRgyB41DqQyxTVDUibPXKk7llrdQuF3kR8PtJiRA16lorSviCCUQp24X
	 ldJp+xQDOqnc1k1UtnStuo6knSmTM16rf7b85rtHkP4U8npQWZsCeaLaY3aCOozO25jjh
	 E+x8bcHG3roMGWzmFgVI7mmDwxzRCfo6EDY1v3MVgOQAIRQQPIjd5e3vvfc/M75wuC1Fk
	 3Rr6GK1HvUPa3zfpHi+nBmMaVwjYe/kGNRrz2HpGd5Im9JPPDd2OnlRbH4V0U37T+4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iySn6LND;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948E9606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 948E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iySn6LND
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so296611b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728422; x=1797333222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gr0PTjAMu6P4Y3Eo+Ul7BlazGhzywRDyPmks4J3MB6c=;
        b=iySn6LNDI0rqHrTxMDHfoJH+48i3AazgXyIRDVkDZsYF455cQIp1Lp100X3XE9sR/r
         PSGxUjnyWQ61tlleOVF/cfp+wpq4k4VhyT/saymdCJsnrfP7d5bT6Az7G5gcabh9ipkn
         pU3AuBo+EzE/WVvZTo03qTuNyxoJdmDjgpXNSlTWrs8VNONBbMB9ZdxmuTV1iS2yr15W
         k1wf6tyA3M9gLJdcfxhUqukYu8FZyRUeUf5V2XV5igcY1mS8UJugLe0AdlyQ2l3xDgl7
         ptgKRuWWp2uJA+iN6BKQQsr7GTc5J5hoRiwWz3UN8LMoUQCcx0HHWOeiaq+SjsVLPLFn
         nESw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728422; x=1797333222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gr0PTjAMu6P4Y3Eo+Ul7BlazGhzywRDyPmks4J3MB6c=;
        b=uaYmUdSUi/z8km4on3e/gMHflTyewlgJouTtJnWG50YA14mvPWDZQc8mpvwfTvKIXw
         nwCQRwn0oOlIIfd4FR5lKsbGqHY9ZfmR01D6JuPtFu/nJm/HYof2+MLj5M7EIiz6e6MM
         fYY/dPqs6Paypw51TVaE/nQbBBF9eGXSSAtPbr4AYiLfuPGHclqD1ualHzttbDqE2kmh
         Pv/nH0dgFmCbFGkfEGAQqQHY4vZ3yFFJ0xjzsia+dm2EKiL2CoaE4/mJWP/bYjm0VCuF
         djIP6o874SzfAiHMtWpmlQx7lRK5YxBV9mWmT9/8t8PfgelriJ+9K1AyHNho75Odu16L
         EXXg==
X-Forwarded-Encrypted: i=1; AL+hErHv/Aokb4MNGlm7p1wDWclErSBXR/Z4i50leoJQn9/Pmi+CG4k7878LcDm8Y90pZA5m10cRYxF1KbJi+YQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+hCvDp1z5txfWMgNUMHAe6YptJlk4HI1FD7ycaJJQdg97CXlV
	yaXk/HesvJQoxKmR/PxUV2BJddOTFElkGcYA/si00QqwYcC4cTtPqOcd
X-Gm-Gg: AZFdTZdCfJ6F0v6uY7YTeRFIO+z+iRym1dyAgwmHbgWbjR5GEhNS8mVPdi3ZM2j9LA0
	9ExkBfkoy1EGFjG8JGguW9nq6dTqosqeye6T1MKes+Z3XrHufv6JfT4tBNlDwCqVyHoUuv/o0+2
	zd50NDCGGZmWmgdWpUPZKkFHH2E9kk2I9B+2e5SIz3rybSuqgO/65xD/A7Vo0FomZKLgHWxkCOX
	lj1TT794LiT1oBaFGLAUuPG8D6v1TJWhmFB8fFpH+sYsTmju8vceDsqSmIoco0jImZmwy5cJgLZ
	B/NwXefrsjk2CrKIdOFGcRxNzkEJg2TJZBwouWoTNFiQSGWWEDPC5X9Wts/L7krS3gH99pURzPP
	71iONLPdrXC6ytEnfM0Rh9PSwhd4EabX0g7+YbUY7iVNFbjfMPl59oC8oWssG9+N418byNLoPPm
	1HYtMQitBDeTovFZsGdziB3yQ8lJ4fEkOY+yTYavPhOLRcHVjJ1urXk/ENQJjIgAVMW9cufEs+Q
	0b1q/lupYEFo5fLn5NxQUJ/7U6y9J3nsyJIVoq3Ghoi6+O/r0/A+mx4DS14y4eZt7ewXVgu6h0f
	kBiHvLs2wzcvkD838wTAXZt6LNU1HVF+nulUTDklyEDduo0Z2nOzj6wKLOLmFQynxlEteMH8kLe
	qQnOZWHbA6JzPdqdq3d6SZaDngiXIzFCv7hkRIcq3i3uI
X-Received: by 2002:a05:6a00:a83:b0:8e1:9dec:a1cb with SMTP id d2e1a72fcca58-8e19dfbe6abmr5974022b3a.39.1796728421884;
        Tue, 08 Dec 2026 03:13:41 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm7614011b3a.9.2026.12.08.03.13.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:13:41 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	u.kleine-koenig@baylibre.com,
	Arnd Bergmann <arnd@arndb.de>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	amade@asmblr.net,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Tristan Madani <tristan@talencesecurity.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/4] ASoC: codecs: wm8994: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:13:12 +0700
Message-ID: <20261208111315.58981-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111315.58981-1-phucduc.bui@gmail.com>
References: <20261208111315.58981-1-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/wm8994.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/sound/soc/codecs/wm8994.c b/sound/soc/codecs/wm8994.c
index 8134be7277f6..77bff17147c2 100644
--- a/sound/soc/codecs/wm8994.c
+++ b/sound/soc/codecs/wm8994.c
@@ -4738,20 +4738,13 @@ static int wm8994_probe(struct platform_device *pdev)
 	if (ret < 0)
 		return ret;
 
-	pm_runtime_enable(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
 	pm_runtime_idle(&pdev->dev);
 
-	ret = devm_snd_soc_register_component(&pdev->dev, &soc_component_dev_wm8994,
-			wm8994_dai, ARRAY_SIZE(wm8994_dai));
-	if (ret < 0)
-		pm_runtime_disable(&pdev->dev);
-
-	return ret;
-}
-
-static void wm8994_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_snd_soc_register_component(&pdev->dev, &soc_component_dev_wm8994,
+					       wm8994_dai, ARRAY_SIZE(wm8994_dai));
 }
 
 static int wm8994_suspend(struct device *dev)
@@ -4789,7 +4782,6 @@ static struct platform_driver wm8994_codec_driver = {
 		.pm = pm_ptr(&wm8994_pm_ops),
 	},
 	.probe = wm8994_probe,
-	.remove = wm8994_remove,
 };
 
 module_platform_driver(wm8994_codec_driver);
-- 
2.43.0

