Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728662;
	b=3rc8z4rJNyMp/4oCfL7uYOzcsFxX6kTIGUEdd4vvswAFZfFG4zQbS+dPVrtzr8uzjVpD
	 ZnuX4/0C+LMCBQLKaKW5Bpm8bUVh4ZUBKiIXpPrp01NeRj8BgARSxDV8yvBsCUHNyKpeB
	 Rvv9cSbmHfCC7W3SL4ABqEyVRTfai01Jqygzv/mmxIX2//lXj82FkKym7TT3yHCKzUWoA
	 Oid7KKKeULB2ovkUxlbMEaQQHcodFrJQh1PCoLIGMxGqJmOPANZoMAupLnYxtyutkFLUE
	 6YFL6ZdbZzozsc+Yg0+OBGW0lIQ90ccJZ/CiYS2If9fOq4A1LFt/Tl0crmDGX/Swh4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JxvstXd1BYLoMvmchvrd4NLJklglZfnTqfd33NzRuWE=;
	b=N3eONdjib5uI8/pULauIn3E49TuwsoC5zdoY4s7iLmqoXqsQf0zE6e04AMdZrYjP2QYg
	 pQwMN5169xQXZYc4mx9DMMVFLnMsRjmIklQgDd3YHnOV6jnhoFbtQ4D3lNO2Pic9Cp0el
	 noZSxPIxFmLLldFVTTo55th8YIJZo/L4XhynPDojYQc7J87iFo/gWnVarCDl0Fv67tSK6
	 ecpa4Z4w0BG1C8Ud8Sxrx1Z7lXU1JQ1aPpeKeK4kFN6HytBSRbHDXiVOZk+8rncqvGOPu
	 4hlJabLLnKAugUzBc7VPLbk+8pWrBAeujL5fy1fy/e3wXxlhv3jHnjwwoAAT4yxfJTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwzEdjga;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BFE606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8BFE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwzEdjga
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b271e573adso2025858b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728661; x=1797333461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JxvstXd1BYLoMvmchvrd4NLJklglZfnTqfd33NzRuWE=;
        b=BwzEdjgaU4ytHYiyA9vVw3rsyoTO5Oedaax9qxADvpy1F0ibeK3EJfMAnaEKwLyjQX
         uKEI35F1gJh0rICdtWeuYVgxXlh0M2OwGfZ+nq9W3pavKJVzx8lR3UmQpxLuJrtDx25N
         8pg4Yh/2GqJbNvn+EU/q2h0sCvJW2qSzlYV2o/uKvtbsyIwNCJqvdHnZsfxzCCFcnwYU
         YhjIhejcaAG3MJdRP4zuh2vuG/n6+kRJqIuVp4/uumNY6BxnMuB4Pl2hr2OjoTl3gcy0
         RLLD5FjvlWlKe497FgrpWsgafkV6cOmhOQ7UCLJj799qOcuac7K5CXYr/SeB8tSpAtGr
         CPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728661; x=1797333461;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JxvstXd1BYLoMvmchvrd4NLJklglZfnTqfd33NzRuWE=;
        b=sAaU+7Ep8gwz2bGBRmxKEZC0IGoHx4c7H2RNzZz5Rv1DZXlMXfTNJAG71Hia17dyHp
         qn6aAlTotx8den4t1vH2OC/MbpU1KiF0h2e9MuJqLILXJgOE7Sgmp/rJMZ5Gb4fFMoMJ
         2YOV5gmAo5EvNsSHCecDsFQi7AcFgdRXyXwtDWVVEUWJhJ8NwHGxeZeV+hPln8gPeFQE
         SHAxZ51wMIUKw60mwXO4jOjABcR/9+7JZAu4V8p7MfPnBxT0vo2pWrVZ74qn8H2hU1co
         9z8TErSfqU8a+8itH7KMKJZBWhHTWsqmwOo/7OdAavHBV3pmLOPcgIqqaUDgucuoJcVx
         2Thw==
X-Forwarded-Encrypted: i=1; AL+hErHUpmJtQ4NRVzmPFkYRW7QzXwRAgoyhf0pvMdMQmn4+ZsRcnghE/bKU4Y8lmjC7JCIfouQg5qDp3k7rCCA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QriMgOaOP/v2oYC8q+wayxCX697zq2m6lXHe8TMa2+Ilp/I9M
	XufzkcUT+Ld7X9jdeCg9IOQp5zgD95rJLoU3zKCP6CCWEKQWwx3oQ6tK
X-Gm-Gg: AZFdTZeh0pu1M/Ywvbz6OauFTbJIHTeDPh3Y18WaNZHcHzex9ZGtFY75zuvmb8+ZIUy
	igXzPY/kX9r9pCizz/P4JenadMWfFPQ1JpCxTEpRSQJZKAA8Y8qaG6M8qD7yqqIScdm6oVZCtbL
	QM/XVaaNZYD2DZQ6NYcEhu2QQvweMBM2pYOANHKOflPtUhWdZn+cOCwO4QSFgZ8qgJSiRRSsOr7
	Q02bX97OPELcghmcTLfOzCf3C33Rer9Qdii39KE23kmv+dTHh+GulT9vk1ln+8hmQVePiuuThFl
	hbEdz+u7NFpl457w077aD2inEzbyZ7hKtg0V66FlFh1iG/JLdsVYuGf9t0uN27B2CmEMLk8uVBM
	EJP2WIGo5YW/EFUw0995msUQ784ofUL0kJXIaHqOHj+cdD7Vh6d5Q4SJS/E4K3vsyAv/FJE+st8
	9xG1F9NdnR8jYRaxS+G5Oqklsm6QoTWBMuArHCuI7a9HR07ERpbd9BXnMk+jEFoCmmH8Sk1P1pD
	SRWbVt7MjIfguy8bLuoan+lYyAa9cEok4z3lPQYhwEBSVHi0kA2fVhxlgPZZ47ylW5lfJMRyWaF
	sy/1dc152471s5jkd4XdKwAy+MflfBBGW673jEDKSOSR/Ft5s9KmA7fT+eDzLPbmhgSn7+IcgLy
	EOLhGqH2JyHhas1HD3ww/X3iFPXaRWtxvlVePX1TobKHrTShA64HZKssE4d+tX8z8D4kZhrfJYO
	geMpypEAk=
X-Received: by 2002:a05:6a00:4f84:b0:8e0:467b:9b2d with SMTP id d2e1a72fcca58-8e0467ba98cmr7792883b3a.21.1796728661039;
        Tue, 08 Dec 2026 03:17:41 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm3495432b3a.26.2026.12.08.03.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:40 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] ASoC: Intel: bytcht_es8316: Disable jack detection on exit
Date: Tue,  8 Dec 2026 19:17:15 +0800
Message-ID: <20261208111717.1433-3-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261208111717.1433-1-shyckless@gmail.com>
References: <20261208111717.1433-1-shyckless@gmail.com>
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

byt_cht_es8316_init() enables jack detection on the codec with
snd_soc_component_set_jack(). The driver clears the jack again on
suspend, but not in its exit callback. The ASoC core used to call
set_jack(NULL) when removing a component, until commit 7db53c21b1c3
("ASoC: core: Remove invalid snd_soc_component_set_jack call"). Since
then the machine driver has to do it.

Without it, the es8316 keeps its jack interrupt enabled and reports to
priv->jack after the card is unbound, when the snd_jack behind it has
been freed, and after the machine driver is unbound, when priv->jack
itself has been freed.

Clear the jack in the exit callback, before MCLK is disabled.

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Suggested-by: Hans de Goede <hansg@kernel.org>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/intel/boards/bytcht_es8316.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/intel/boards/bytcht_es8316.c b/sound/soc/intel/boards/bytcht_es8316.c
index dff8c25e5c14..9759af0b03e1 100644
--- a/sound/soc/intel/boards/bytcht_es8316.c
+++ b/sound/soc/intel/boards/bytcht_es8316.c
@@ -268,9 +268,11 @@ err_disable_mclk:
 
 static void byt_cht_es8316_exit(struct snd_soc_pcm_runtime *runtime)
 {
+	struct snd_soc_component *codec = snd_soc_rtd_to_codec(runtime, 0)->component;
 	struct snd_soc_card *card = runtime->card;
 	struct byt_cht_es8316_private *priv = snd_soc_card_get_drvdata(card);
 
+	snd_soc_component_set_jack(codec, NULL, NULL);
 	byt_cht_es8316_disable_mclk(priv);
 }
 
-- 
2.55.0.windows.5

