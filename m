Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728666;
	b=2dMmOY6Ii+PNn2f15UvrDD4vkU4dRWu4rra04t4TVS4MgA8+0I2Z0QE15J5hN4pCF7TY
	 HXEr2gaI9Cp0fvXR+raIGMzCgfzXxOhvQkHH3+Tp7K683QPt+I4SIhcz1LYfH4iAIxTjw
	 wF8PJYN8BTcjNd+994aCRVoBY5TDV5H1NSzgae/nNlCloqlMWArj7g5dBueXcNQOTT4PU
	 cgdFI2Tl23YVn8ob6TMLPqli3M9S4q9hCIbai3RLyo02nBhXyIF5vAeW9x0vvCRRUBnFC
	 H+yRDPJyRONtFamWvO0NBtfPWPOKxalmZUUFLdD4E9kZRngLbdq5z6hte6mIXuD800g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OSvzmc54lBm616Z0nky7kocQaGOX6NbndD9OjmcUYP4=;
	b=xDsnvs/UdAjg2y0EIF92XR430Cr1Xndsj0a1bqQNv0X+CN4WV4MaR3DIHgSUh7cgRf/z
	 ZuNoMBFfpvu7qfvqG2l0wb71h0nxnNgbR1NFnqSsaOL0Qn1P81dsqJR8xTgWXFYdAQbbh
	 d83nO48pI1SgAGoJXaTCl5Tq+wty60dWQZZq6JD35ScWuIF/IA1/gpw127eZ/LQ4+TPFZ
	 xS4Idn36ykwN0f1YbUnt/jfn3o2MkyGaT2jn7nOfumWLgVFM3uKzu88eHjvgeDh+N7++a
	 8sRqD34j9J91m+eCbBtsefkLnh4aD8/ges/1IfOg6jALPhyM7XBVEyZ9rkvLdPWArug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXj4ynix;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09DA606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F09DA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXj4ynix
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1790383b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728665; x=1797333465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OSvzmc54lBm616Z0nky7kocQaGOX6NbndD9OjmcUYP4=;
        b=rXj4ynixgKy+EnxkqzC0nFfw+YGTHZgJCLJ3YnxoY/vbLbuFtqEAaOTeEh7dtuXDse
         9rdIZ6VfkjsWTBV+npb9fg42lFc4nXb8/oPNwOdaHgDBXWD4XVzSZk+/1RFak+OICBQx
         E8xjCZYsCmMU3rjK0EBndZOGPmQurLBSQ6J8k+ST8tuDgZ88XuOWrGJSb2egEMdl4P7Z
         ex0DJT+mZ9IrqjIbCelLtf2+SxVSkuBiB/AlRh6SeWVflsZy/6pT92U/GTgq0Qx8/Ov4
         x8leu4om2At6CM/voj/P7qH3nltESWnvjO2jLeJo6+dBZR8bO7Scn3fBWpUdyqQUXHSD
         GmGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728665; x=1797333465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OSvzmc54lBm616Z0nky7kocQaGOX6NbndD9OjmcUYP4=;
        b=W+N6lf8A8VlcGLaq0a7ZzWQmZ/EYX1ngjut7RWRxdxcSX/rSG+dK0QvhQd4Yj8v/V6
         gF6/XG9x2xH8QgZuub2lfNXMYM3M8N+ajBhSh4cJeyBanRkkFHtrqeYNSZZHKJRNl52l
         Z9QB1Tux0c/U6VezsVpYiut4dx8AKDDPzl0T4eFi+CjrCja5UxYysEZhtY0B+oj4w/Q8
         NlgeWwE/TFJiU4gp/ojNwbASDnSh88NnT0peu4sTlTGymrFwyR5bPj4njbQzvpxn5/o3
         IlulWN7ZqrHCDVWGkM+C9QoVKsVuZB3XNfEFNzZAMRJqkUKPpnC0OenqF1DqVtZ8fC5u
         MhTA==
X-Forwarded-Encrypted: i=1; AL+hErGTSpG4BrDhvK95CT2rHRfWcKhpyJdQJVE3JLD0JG+CD0VdysOcsuXxEk4a1jnR/UTLkOrGOnU8CiB0wg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+kmtreJTG1+L9Db062mrYPTFHMPgIKIA9X/G+nvw4ktUGaHAJ
	BaH0aDsoiBmmIr2YKsognCQu6RUQD6JRu0WjK4PBJk7FYEPt26gNMtKL
X-Gm-Gg: AZFdTZdztKJPXIKcnnuvyFiYbEb5h2ub0ipPqWkJwmEFw69jbbz6CsLcvMONQKUQCzM
	4R6zI24/uY7HiKP+jmapXl7u+bD7YlfWFse4t8MmY79/YWO/gw1gBxuf2m4c/+VxCPF9dqZA79r
	jqSGX2NZDZ/9jFWEM0w3SQnfQmX6L14PtDHvdAlzxRI5HgcfzD6TmsEqsdnf36oi4mehhN49Kpq
	RYxN+3bSRfNx3JTtD9owbUxTCDfaw/YSY6ER4elKj3c+0jX6sNauV9scQ6tMYylLvsaeNS6ueEV
	IlcEUWjJvA0pPUFLqHNl6PpXT0ZCfsTmXRujVBINCmBvJ+RBbZCg6UfuVx6OyYZr8A0iMN4tr5f
	gsiksJv/L85WaZOH37ajHm8VexhMzsOn/USrgg6m7PaXYNg4LEWiuCpe2/FHzl0avXn15hWvXra
	GAnWrs6VDrzHY/qrkSym3LrJqoJTC3H+3qUJBvWmMpayCW5XV3vKxK992Rwf6YQWBHUAutuTcIY
	eBZ4p7e9Pu7qm4RZYJoQ9TuzQnq6Tu8gjynAganGXfdyxgMjS1XJ4FDRkOVIUttaOniOPjAGtMu
	N+L+57PabbvZYfV5QlqHYf73tQ5KLXDN8Cmh6Q9WxirCVfpGvTZa27sO2kRffbsC/eEXHpWU++0
	HbYGU6tmwR4vFQYK/+KEsAFsadI1GenSbEDAqWguORIKNTE65dOWFED5Wzpvf1w==
X-Received: by 2002:a17:90b:1d03:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b5e06a49ddmr13376597a91.62.1796728665240;
        Tue, 08 Dec 2026 03:17:45 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm3495432b3a.26.2026.12.08.03.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:44 -0800 (PST)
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
Subject: [PATCH 3/4] ASoC: Intel: bytcr_rt5640: Disable jack detection on exit
Date: Tue,  8 Dec 2026 19:17:16 +0800
Message-ID: <20261208111717.1433-4-shyckless@gmail.com>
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

When a jack-detect source is configured, byt_rt5640_init() enables jack
detection on the codec with snd_soc_component_set_jack(). The driver
clears the jack again on suspend, but not in its exit callback. The ASoC
core used to call set_jack(NULL) when removing a component, until
commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the machine driver has to
do it.

Without it, the rt5640 keeps its jack interrupt and work running and
reports to priv->jack after the card is unbound, when the snd_jack
behind it has been freed, and after the machine driver is unbound, when
priv->jack and priv->jack_data have been freed.

Clear the jack in the exit callback, under the same condition as in
byt_rt5640_init().

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Suggested-by: Hans de Goede <hansg@kernel.org>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/intel/boards/bytcr_rt5640.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/soc/intel/boards/bytcr_rt5640.c b/sound/soc/intel/boards/bytcr_rt5640.c
index 623d98f382ae..bb2db8cda601 100644
--- a/sound/soc/intel/boards/bytcr_rt5640.c
+++ b/sound/soc/intel/boards/bytcr_rt5640.c
@@ -1502,9 +1502,13 @@ static int byt_rt5640_init(struct snd_soc_pcm_runtime *runtime)
 
 static void byt_rt5640_exit(struct snd_soc_pcm_runtime *runtime)
 {
+	struct snd_soc_component *component = snd_soc_rtd_to_codec(runtime, 0)->component;
 	struct snd_soc_card *card = runtime->card;
 	struct byt_rt5640_private *priv = snd_soc_card_get_drvdata(card);
 
+	if (BYT_RT5640_JDSRC(byt_rt5640_quirk))
+		snd_soc_component_set_jack(component, NULL, NULL);
+
 	if (byt_rt5640_quirk & BYT_RT5640_JD_HP_ELITEP_1000G2) {
 		snd_soc_jack_free_gpios(&priv->jack2, 1, &rt5640_jack2_gpio);
 		snd_soc_jack_free_gpios(&priv->jack, 1, &rt5640_jack_gpio);
-- 
2.55.0.windows.5

