Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728671;
	b=H7A1X//x+afVTFFpbTPMlKyi/o1VcRqGLkwGn+QiCxtHIiWb6IIoL7yQy7lQ6Ypf0+uT
	 RSLvqGm3KNhHd9gG5D4G+45dEuu3z/SalwMu+d4HVNZ2cBcl+9PJarxvUUIignPd5duoy
	 Hy2TIwq8kJpiE+yiW+hhrB1w29u5A6asjPKCDMLpU1ZaMfdeTQtSUwYeVES8M7RdnW7Un
	 JsS/n8c30VNUaIkcNjsjqqkPVD2XxUn28UFxJEBj+cDMT/uDMOpsJts6kmSO7G9adco56
	 oDwokeWScxHcgBwMEX6i25ZeqlKYOLoAGTkA1jAOy9S7Zv7MLMLJfhnoJ9HPl+v8lHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RN4St47ISQ3xdmEXp9gXys9BRMGmpqzW6b5rz8YRir0=;
	b=rH+e17CPmEFQq3skRE/fEu5Mp+CiWL+8ncVLo7/+yoEbwG66k4Wzc7Hcp8C4/4g5/PNc
	 9F3J+XAjLOjM9j5oKOHN/XPyWe7jp7bDD6m19uHr9bqHAuTvPZFalDXH05MSLJB1pQZVO
	 VxXkc4rAOO8p9v4bWxmTLb+2dKATNefMrnSUcBtV2i9BXM85Q5+1jJknV0L8mGN6dcleP
	 csnrhIjd6J5WCaVUo+zSX9Wq2DfIAt4VeUhdNkXj0pbi/EMbeurNUtYTkzwwLoS/vthKC
	 M5l0vbsnIhJ5xUICfp3yE/8q2J8d5NxPJPjKmR8kJktDh4VDme8rNu2yDMjEUbaFLZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XV669wfj;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74105606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74105606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XV669wfj
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so1035001b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728669; x=1797333469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RN4St47ISQ3xdmEXp9gXys9BRMGmpqzW6b5rz8YRir0=;
        b=XV669wfjlfitqL9gFgehCzPph0FT4fMbEZLincfMYfKZP9NGW6d0vPUKUYxkQqwSnx
         WLKTN3fTql3E20+9R7LycQ/t/49r4IImoobbMv4TnYv8DUgJMouXLiTNfMj2CnI0QmVC
         WOCZGqMT/CgDa7okTG3i9LkfQzcV1cScFRr/WjAFAuu6JF2jJGwch3RoitEcX/YBQwXH
         buGL16rLRLkVJytTHMQoytvepSLszuovGQ4CpYUyxK2khB0pp3EfP8Pqht2o0a0ymnfd
         z3QcgJnBTTWkuWNc1yDtbjNUlMtivsJJQ3WGwaJ0tb59cjxbW2yk5n4q8HAN9hhV0sBP
         eDLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728669; x=1797333469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RN4St47ISQ3xdmEXp9gXys9BRMGmpqzW6b5rz8YRir0=;
        b=0cKrnZTVUUyN3J3Bheoe/apoQeEK3CHxTUPt3y730xyoHudnSnUkKS8bbQUymnQT9h
         3xlPrCkpypWVjNHMFxpcoCSf6OzSzCXaXXSSGolT26c7XWMupUvCl0mSHaop074AR/RN
         OKmw6dREZXXjbFLTLkP2dAw1SIifHMMptVusuHUfgKyHC3N0YiI8NPBVsWHNWqQ+8dqm
         EjOGfMNY+DZpK9ocWAEQKTHQ8/jmJO51U2SQTXnzFYu4pexe3nroaPagiPGDCmRWd7wL
         75zsSxvFrko0awUukjBDmhg6ft5VaAQtVPQyJDOpbtvWEdIPw4TlYq1BcPM5TRTA19w/
         bQnQ==
X-Forwarded-Encrypted: i=1; AL+hErFHdX1dacDihEMdobx5O5Adg+sYLn2w4wjbQNCPMzthCwgpOiU7r8YiY5cN60aXHT50FUmKyVLqFagXOaA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+i0S09Tc62h0Qgfxc23WO3DJDTThEGAzT0tS7uZIVtAmNQbUCZ
	5r12KY7+MYAseO9gbfHy0PDjP961zpI4yQ2rktynerqeSXuqXRRRCqGG
X-Gm-Gg: AZFdTZd+KtC8g1MFQP/Ghp8d5KSu+TiHOd/0fMr+E5rS7WQ8hpiby9vfmFmuiu7v2NS
	IHQzKwqBUurvvfTTa1uv8q3LBqLU0MTOqQ+qRgzDsxuRgF4PzwdrbUhKTbcudSGqASUCsXbIT3B
	ZUmhpSceGmjdlcKAIu+Il8TmtelSDS4MrrIo5kjeQirx/AlFzMv5N15g9vnbIuW4vbX1qJ0MYZa
	k5Y//yAFrWfVTvZT9vc7VJ7FdS1w5oj1XnjdTy+gSegWfTa3LEehsP2NT+T2Yd/LDECN3bGcSwI
	yWPGGDCyBp1XjqT2/SPxAyTgRmaPYJlpL9YyEb0ZWqNun/IKR0bq2vnvvAdCaqgYxcVf1FaLG2D
	BBlGegarl9eZLHAnzX/tyZcigTyf4fOQfaeKjsok7eG7zGpb7qbaSyakRdko03O9bCBuTrxZEL/
	duwzjf2+OqE3l6I9d8H4L8QBrS3v22BqSCf7E6cj7HwJY1M0iANcZj+TakZaJBQE6YD7hqSZJ+D
	kZ+UsdO6EDqrum5G4GKhlU/bb/OqYmvmWUsMbqsJIWqb+zComkF/jNOQDHyaLRSPfvgwIhHh5EF
	RjjrHetQS0sVFXFwQMU2+G2DbunV20utWFpeZxvqtGu7iP1L9A/6AaTp7Q/8Q58PAx6JIk6uc4q
	fUUlhAK7zLgP8oIpIF/7PzGk4K4Mcd8dWoTt57R64x6unZMxKT83/oZNzJ3uxamA=
X-Received: by 2002:a05:6a00:3924:b0:89a:19ae:10e7 with SMTP id d2e1a72fcca58-8de2def1bacmr12722451b3a.42.1796728669394;
        Tue, 08 Dec 2026 03:17:49 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm3495432b3a.26.2026.12.08.03.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:48 -0800 (PST)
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
Subject: [PATCH 4/4] ASoC: Intel: bytcr_rt5651: Disable jack detection on exit
Date: Tue,  8 Dec 2026 19:17:17 +0800
Message-ID: <20261208111717.1433-5-shyckless@gmail.com>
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

byt_rt5651_init() enables jack detection on the codec with
snd_soc_component_set_jack() when a jack-detect source is configured or
an hp-detect GPIO is present. The driver clears the jack again on
suspend in the jack-detect source case, but the dai_link has no exit
callback. The ASoC core used to call set_jack(NULL) when removing a
component, until commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the machine driver has to
do it.

Without it, the rt5651 keeps its jack interrupt and work running and
reports to priv->jack after the card is unbound, when the snd_jack
behind it has been freed, and after the machine driver is unbound, when
priv->jack and the hp-detect GPIO, which is devm-managed on the machine
device, have been freed.

Add an exit callback that clears the jack, under the same condition as
in byt_rt5651_init(). rt5651_set_jack(NULL) disables the codec IRQ
unconditionally, so it must not be called if jack detection was never
enabled.

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/intel/boards/bytcr_rt5651.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/intel/boards/bytcr_rt5651.c b/sound/soc/intel/boards/bytcr_rt5651.c
index a307053fcfac..91534febd332 100644
--- a/sound/soc/intel/boards/bytcr_rt5651.c
+++ b/sound/soc/intel/boards/bytcr_rt5651.c
@@ -709,6 +709,15 @@ static int byt_rt5651_init(struct snd_soc_pcm_runtime *runtime)
 	return 0;
 }
 
+static void byt_rt5651_exit(struct snd_soc_pcm_runtime *runtime)
+{
+	struct snd_soc_component *codec = snd_soc_rtd_to_codec(runtime, 0)->component;
+	struct byt_rt5651_private *priv = snd_soc_card_get_drvdata(runtime->card);
+
+	if (BYT_RT5651_JDSRC(byt_rt5651_quirk) || priv->hp_detect)
+		snd_soc_component_set_jack(codec, NULL, NULL);
+}
+
 static int byt_rt5651_codec_fixup(struct snd_soc_pcm_runtime *rtd,
 			    struct snd_pcm_hw_params *params)
 {
@@ -827,6 +836,7 @@ static struct snd_soc_dai_link byt_rt5651_dais[] = {
 						| SND_SOC_DAIFMT_CBC_CFC,
 		.be_hw_params_fixup = byt_rt5651_codec_fixup,
 		.init = byt_rt5651_init,
+		.exit = byt_rt5651_exit,
 		.ops = &byt_rt5651_be_ssp2_ops,
 		SND_SOC_DAILINK_REG(ssp2_port, ssp2_codec, platform),
 	},
-- 
2.55.0.windows.5

