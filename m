Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469535;
	b=4N+g6vE4YRcvUVZnD+WhfojT4mWnLpyPlTcpGu1wV3igErtQiGPn1SRptlaClPtTi//z
	 I+g0G2V9JjTYs00WV1KwJ/YxmlMUi9GmCui6yoi+Lpb9xTOG7jNKNdXsEMPpffu4Ivi+M
	 TKIysRbcQBVXJk/zsJ9jQVJu/FmFNHlXc4hjkmIQRMK6WwF27/82AFcdpsR6TkD/MhIlN
	 GH3QHjzftDXx7kHzlvNU2OluYlQW1sbHHXoCMapwchbnLteAq4GfoBh3Vs4zz1q+HjmVN
	 WF2pzYponNGHBjzyhDYwH817HOs8RJE6r5pSfQQa7XJ4qV8xdZeVziW487cwMFcN7hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gK9M0N+M5T8eWiKC6s3WOH8d/y8v8tpBugHPEDGF1mk=;
	b=jmExkPjGWFCo+ik+gCs4qmfUyewuX1kPXLk6ZEgrNmqzQTozIIxgDZdUnt7t2a6klsnd
	 SueN+iVueuOgON8DkiFKXeuPmtxUcMehci5AN0zzIjY4RqPh3ZJLZ/yFywAVNdaWzsH9S
	 vrF9CopahLEFyUR+0sNqkxJ1r4gB/Mg+Vl+DmtIfYCmXLflMBM49ew+axVmjOOPd9rXSI
	 WKp/GJF2riS3eLEXcinB1qndUYkw+QEqCFZucHYYWKsGQSxAMo0QGh1R7L3hVD69CKqSg
	 l8aKanCW8tOclLfQKtO3HuL/M3zC9FzJAXLjBSlYTPByl/tN+U2jBRI43GRYKCrpqFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cVzjdZ8H;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41EE9606A689
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41EE9606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cVzjdZ8H
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so37825175e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469534; x=1799074334; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gK9M0N+M5T8eWiKC6s3WOH8d/y8v8tpBugHPEDGF1mk=;
        b=cVzjdZ8HDM+aOJJOoWhNVYb1e6noSHKBJtjMSfOLbcykRrYrj6bMqv0/DeBmLFOrK1
         grWOBoLLUtO2meNFMBQIplSJBp/xfsxUs8c7ZfGbtBl1w3wWhEq9Y6IH6REHjRrbIguV
         dLR/AU60wStGOvyJ/uld+yTZINjSL4cQ5tbYncpU/3Pfs81J+BFOMdfC6iFD1PsVTqFG
         t/suxbgDD8dTgIOs/bTji8QhDcKXY0rc7Omt49dBWbbo54A56yJvB7ulbR4YJDsPkear
         bF7qzLBIVejxqnPde8Rn5pCy/eOTHERufggSNt5FGuc//RVFhZ407FhLYh9ATJ0P0dl8
         soyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469534; x=1799074334;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gK9M0N+M5T8eWiKC6s3WOH8d/y8v8tpBugHPEDGF1mk=;
        b=uFi4sHfCJq3/G0Ayt7cnCwaNlFHssrIUEDuQ4MYmCoH+KUBowf48iND8PEpicSqpP3
         lMs5fdSRWfCV/z8tf1SiTtHMPMhjJT/dA5ePRMLd9lAsKjZRx200gbAYE8ekC2Y9Ahcq
         tsU/ap/AzZGP+AOH3SGSGLY0y6b02KlwebNGyLrqaU+pwuB1HRrSvSv9dT8RQOlD1b08
         jVQ+ni7N+nJmLpofuIj7FjLr4VIGurmNkmPJuI9RXBMW+lldkI6+dAylTrHA+BkzuDBB
         Ym56zO/ZDvR/A4NBmMD0IIwd4yEJ5xP4oohrNdac5r3EL8EvAjfZXvsr33Wdu6Cpr5RD
         gpVQ==
X-Forwarded-Encrypted: i=1; AL+hErE75utFvcNoTkMuFlIFa6yvqSluX8Gb0gDVXsoc5MkK0Uiplq/Kh1Je9iMY5WAa4EeiePmFpTpN/WQTCiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlLZQVGs5wXqzMhvz8Kn8v38p3VMcja6cQRHC08u5g3I867YJ5
	f0i+qaPxILddaSk5Nd/7rQ/HucfItbo8gz3mTceeDw962d8Ut5mzSRGF9U0sv6hgkqM=
X-Gm-Gg: AZFdTZff3R/RD/iL7U5s+IWC09tBjT0X/jJ0Z0vRs7iQhacDSF0U9XCvaBwbM+vh7It
	GxLi/tUxWVOue+EmAll4wHa0nnHDrk4ZusvEzy9Aw1pMuiVgLeg6sn+UOQM89q0xskVbaKmZY1B
	PomycutTwcua+5uLMehCGRcFPIN2fb91mhsR0G6vVChMah8EJf+Ku6R98o4KP5rUKIeqNrXPWsH
	a7dCp4OgUt6MQhrfArbkSRySwWQPuXIqLO+8YQZpE2riQyPzvb7cCxOJdHjfCkxvwequ4anKW1s
	g8v6SxbNaII7R/vwOpblEI3Vq8CZWFYhTKuyf65Klqoozw1jRvcfvE7gpfno9GD3P+Jki3XGEV/
	ooFW7W4bf61ygW0IhX8BnbPkzFMrRRtCUzvfPr47hDtlG9tu6CDOMiz8f11LLfSJDEcUc9Eir75
	A9Mc5m4PbW7XQMkDE9a+nvGSxoS9HNejqQSBsyudEqYU79vPHWGwQNx1REl+dZuM23/8Yk/dWDs
	vGRd6cCXdl8BVsslxTLowSgvGmGZJgis4Ge7frqJbXi+DAhb0JHJCp2IygO2C1tW0qTFOUFGFby
	wvTPW/DXblu6OEQP5KBF3h9C4LX2R2CzR/Zvgpz7fnXwwcyKAQUu31ejbCc3SDpR+5G71yz6/i/
	KIU92TQ==
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id 5b1f17b1804b1-4bdcf8d0975mr337534605e9.23.1798469533830;
        Mon, 28 Dec 2026 06:52:13 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:12 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:53 +0100
Subject: [PATCH 5/7] ASoC: qcom: qdsp6: q6routing: Add PCM port mixers
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qdsp6-pcm-v1-5-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
In-Reply-To: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

Add mixer controls and DAPM routes to allow playback and capture
through the PCM ports.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 sound/soc/qcom/qdsp6/q6routing.c | 66 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6routing.c b/sound/soc/qcom/qdsp6/q6routing.c
index 5e532b8336df..b776c9ac5b56 100644
--- a/sound/soc/qcom/qdsp6/q6routing.c
+++ b/sound/soc/qcom/qdsp6/q6routing.c
@@ -70,6 +70,12 @@
 	{ mix_name, "QUIN_MI2S_TX", "QUIN_MI2S_TX" },	\
 	{ mix_name, "SEN_MI2S_TX", "SEN_MI2S_TX" },	\
 	{ mix_name, "TERT_MI2S_TX", "TERT_MI2S_TX" },		\
+	{ mix_name, "PRI_PCM_TX", "PRI_PCM_TX" },	\
+	{ mix_name, "SEC_PCM_TX", "SEC_PCM_TX" },	\
+	{ mix_name, "TERT_PCM_TX", "TERT_PCM_TX" },	\
+	{ mix_name, "QUAT_PCM_TX", "QUAT_PCM_TX" },	\
+	{ mix_name, "QUIN_PCM_TX", "QUIN_PCM_TX" },	\
+	{ mix_name, "SEN_PCM_TX", "SEN_PCM_TX" },	\
 	{ mix_name, "SLIMBUS_0_TX", "SLIMBUS_0_TX" },		\
 	{ mix_name, "SLIMBUS_1_TX", "SLIMBUS_1_TX" },		\
 	{ mix_name, "SLIMBUS_2_TX", "SLIMBUS_2_TX" },		\
@@ -156,6 +162,24 @@
 	SOC_SINGLE_EXT("SEN_MI2S_TX", SENARY_MI2S_TX,			\
 		id, 1, 0, msm_routing_get_audio_mixer,			\
 		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("PRI_PCM_TX", PRIMARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("SEC_PCM_TX", SECONDARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("TERT_PCM_TX", TERTIARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("QUAT_PCM_TX", QUATERNARY_PCM_TX,		\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("QUIN_PCM_TX", QUINARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("SEN_PCM_TX", SENARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
 	SOC_SINGLE_EXT("SLIMBUS_0_TX", SLIMBUS_0_TX,			\
 		id, 1, 0, msm_routing_get_audio_mixer,			\
 		msm_routing_put_audio_mixer),				\
@@ -573,6 +597,24 @@ static const struct snd_kcontrol_new senary_mi2s_rx_mixer_controls[] = {
 static const struct snd_kcontrol_new tertiary_mi2s_rx_mixer_controls[] = {
 	Q6ROUTING_RX_MIXERS(TERTIARY_MI2S_RX) };
 
+static const struct snd_kcontrol_new primary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(PRIMARY_PCM_RX) };
+
+static const struct snd_kcontrol_new secondary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(SECONDARY_PCM_RX) };
+
+static const struct snd_kcontrol_new tertiary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(TERTIARY_PCM_RX) };
+
+static const struct snd_kcontrol_new quaternary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(QUATERNARY_PCM_RX) };
+
+static const struct snd_kcontrol_new quinary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(QUINARY_PCM_RX) };
+
+static const struct snd_kcontrol_new senary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(SENARY_PCM_RX) };
+
 static const struct snd_kcontrol_new slimbus_rx_mixer_controls[] = {
 	Q6ROUTING_RX_MIXERS(SLIMBUS_0_RX) };
 
@@ -838,6 +880,24 @@ static const struct snd_soc_dapm_widget msm_qdsp6_widgets[] = {
 	SND_SOC_DAPM_MIXER("TERT_MI2S_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
 			   tertiary_mi2s_rx_mixer_controls,
 			   ARRAY_SIZE(tertiary_mi2s_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("PRI_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   primary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(primary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("SEC_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   secondary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(secondary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("TERT_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   tertiary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(tertiary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("QUAT_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   quaternary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(quaternary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("QUIN_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   quinary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(quinary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("SEN_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   senary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(senary_pcm_rx_mixer_controls)),
 	SND_SOC_DAPM_MIXER("PRIMARY_TDM_RX_0 Audio Mixer", SND_SOC_NOPM, 0, 0,
 				pri_tdm_rx_0_mixer_controls,
 				ARRAY_SIZE(pri_tdm_rx_0_mixer_controls)),
@@ -1052,6 +1112,12 @@ static const struct snd_soc_dapm_route intercon[] = {
 	Q6ROUTING_RX_DAPM_ROUTE("TERT_MI2S_RX Audio Mixer", "TERT_MI2S_RX"),
 	Q6ROUTING_RX_DAPM_ROUTE("SEC_MI2S_RX Audio Mixer", "SEC_MI2S_RX"),
 	Q6ROUTING_RX_DAPM_ROUTE("PRI_MI2S_RX Audio Mixer", "PRI_MI2S_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("PRI_PCM_RX Audio Mixer", "PRI_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("SEC_PCM_RX Audio Mixer", "SEC_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("TERT_PCM_RX Audio Mixer", "TERT_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("QUAT_PCM_RX Audio Mixer", "QUAT_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("QUIN_PCM_RX Audio Mixer", "QUIN_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("SEN_PCM_RX Audio Mixer", "SEN_PCM_RX"),
 	Q6ROUTING_RX_DAPM_ROUTE("PRIMARY_TDM_RX_0 Audio Mixer",
 				"PRIMARY_TDM_RX_0"),
 	Q6ROUTING_RX_DAPM_ROUTE("PRIMARY_TDM_RX_1 Audio Mixer",

-- 
2.56.1

