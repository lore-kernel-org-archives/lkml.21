Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399615;
	b=C7PKiviAtBVLPRCQW9ET4Lq2AUqQ5+T/6HF8ccwkuNRy2vUvGxU7zC7O1Ug2E7Dp7x61
	 wKuouGodXqY2DLXczSogWahXALS7auJy36s88dBhTTZnaaP9kuOusC66lJpyYldLdPLcq
	 whSOauRnhBbs7UBsnSaWdJY2aDRSKkyrixLYSfBbYprLKLdXs17z40MLtBaFWiKd8JM+w
	 dh7pJ7sx14G/a+SMvopzuUXm1WJRIerkb/ZIeEWx6vO2jyuJcOA6rlyf+3kNk4eXiO1cv
	 uWWKd2cuRhVXglYiwEsotEzZFbnFJ+JWoI+8pp4Bw/NOO/K6pUc29kk16MbbfW0HiQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=PSgD/W68YaH7efqr8taXp8ELBnYE9u43mcbHYxUuxMs=;
	b=I/U1+bntxu22SGj3kjA9lnaQu5bP4IFy99rITTD5M8iG5x3CXW/GgkuMcTqkpswdrrPz
	 1XRTTleW4pZC7Fvby98QNDWGlKNP0AiFVE2DBVZm6HcM0VOkaO6b1/NvIk8qJuEfoXnsl
	 EE+gNw3+FjWj4nSa3zaz+tCeOVQoaMARLnXK3d5GyXD2swDcjLejK7G9Xm+2wGrCjzSLn
	 iZoAZ8PCQg6Gg3GVDQhbUvPLfciaz9UUCEkd44g3s0z/cNiAWHHzKDdDeeNMTIdux2z7k
	 f79FbQGd9nnw+Hy9ggmj8Dsa4xOwYyhRex7iB7HuxHEyrj996vnW1dJtXuvc5MB0Ygg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GYpNNHsh;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406BE60A5BFE
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406BE60A5BFE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GYpNNHsh
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso760712f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399614; x=1797004414; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSgD/W68YaH7efqr8taXp8ELBnYE9u43mcbHYxUuxMs=;
        b=GYpNNHshUqwzbDDJ45HWKIM6wLtKZlTRP6jGEdlO0Ripki1kZwOIQxOE0p5ACwPofq
         aurIA4KDm3EpSFbvrwT9S3ca1AcDGH28CfCb41WSZeX+7lVMi/lT1TVxE6EoWoMkknP9
         PlFDbNMXtiDsfpQzqruTMDohw8LARpT8OC1tzGO0jO9Omegrv6qa8x4UfmkUp7u/cGDz
         wPvJZO+PkO/kKmba9PHQcziVRG2KR2NEB4+MQNQ3bnCWFAqMZdTW6odeaXuyi7dIHUhB
         9IjQW03T2sGAX+6+acVLyOGgEKd2CQUt79QnIYwsCpVx6haK5cjC1BIIb7hDsAUywMxm
         e6fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399614; x=1797004414;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PSgD/W68YaH7efqr8taXp8ELBnYE9u43mcbHYxUuxMs=;
        b=RDbcVRRDzCR75tHScCyGtnmQNwhpJRDC6P3XABDexkM02jgwSpYJaMk5vn+Wm1FlgJ
         wPq3FDza71cIzsb4V8bQRxvgtXN+FskKV/pikWWMz1coftkNaqysHIkQJZCWMotrBT1j
         H6rB9Hq6ncF/xu2gk8seIHH0KElwAmVELui4A1qbGEU1gYoozUDDnNHzE2yqOcejrg/8
         dv+6qXmXSUHYIPiSyLBvNBxHfp++1ICpzYjhsmxP9LuUd0W8CstLWtOZEU8IahgiwZvk
         L6WdOIAQFvsLA0ArSrPhTZtBzXEzW6f2owz2qBQt4flvOCwdT+d770XuKn+UYy7mf1qc
         kBAg==
X-Forwarded-Encrypted: i=1; AL+hErFmcKid1YsdIKSeSSlNsdOX9zAuMyvA1v5fSknGl54rvyds7wrXudIB0e5WVqNK2I1lcDUkQEKTZEko65c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3JHQ+vqOyrpHJZ/VFGPZpxsiKVSPlriynwpYYj/MKuQKMVl4q
	AJB3r0jKHU1sqaYRRKh7DD/w5PjR2pabbrEaslzxdVCAv0q+gS3UuB9VvZ9SriXKEcs=
X-Gm-Gg: AZFdTZccKgN1Oy7y3xbl8RJu8uqLmqStZU9a5FhoKD4OtvgSac56tCgSs0K+/zJ8sqQ
	H2spRUBxv3JErGuxjdcS8lXZG6rEcttC+cZtURRTthU3iE7F7riD8SYZThzv92DTJtxKOIw2xfP
	vOqsR3gQMDtUpKOXTtb1iXj1G1UFuyJqZAi6a1kmhWMmYSoVCAWQRd/hGtkcEo0KTRTYPoh95Iz
	YWTbC2Oakur7yTu1ODSP5rLAxw8UIV6RmsZ8xGMRFyVxLyggF1XngUU9/P3mkbOC85ZAKsTTIBm
	KA9FQ+RdxHVEoD8u/2Vejj8zDprLB3kAHUA05ZH3HDDNXEd5SHo7/a91pgCyupfYgwPJZYnvBZO
	w+8tqsAL9P23LUHkaaXBpgStfczZ0xGtZRpYKW8ZZRjf0gKwAX7Z7nuJ1zJj3XtjAibd2DNHhzv
	LmnewRA0yYQ1BiRHKzoHBGAM+zTVsNZuo8bL44haVNxg5ULFKms9Q3v+1xM6eM0pFko/5Q1zduF
	Dx/SEwlJ6sQ/1AWpWXtm10pZOOtEp4hx1ZNqUQ2vs6LW1mHqblUIEK48k54g3jKK+2NTSAaOy2Y
	wECs8/anX2bHAj6ant4wX2grDglV2ZO8BSoYoUcYB3dHPQf7Eg==
X-Received: by 2002:a05:6000:4a19:b0:497:9e2a:b1e with SMTP id ffacd0b85a97d-4d1e7999141mr5145342f8f.9.1796399613488;
        Fri, 04 Dec 2026 07:53:33 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:33 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:20 +0100
Subject: [PATCH v3 12/19] ASoC: qcom: lpass: add support for MI2S_SENARY &
 MI2S_SEPTENARY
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
Message-Id: <20261204-topic-sm8650-el2-v3-12-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4946;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=yVnb29DE2IGNQ7oDvcYRLuCZxgQifYpU3d0rHMopktY=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHuPJTsVwAst4hmibJ8jJ51i3giHDIx24JIbz+a
 pUbp7LiJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7gAKCRB33NvayMhJ0REZD/
 4+ZZV6kY+z5zJPt+O4zmKE1w/0LOB0LXL8zQsVwTL5dDKVVxIT61OuzqKpVekxvsEuBv4JmfKiPmKj
 1CGNQvp+vpoWFY9NicfQ9oUiJZ1jgfS64sq2SO7nfMXG7M90SDcwmpnE82H1uA2sfXvWw5QceYAa/2
 mLdJB+dg8dnnOsGNAHAAclF09pJqkgVH3vZ3idVfBTcqu1xBc+XCt5UMteP7rLj/P6+NYsdfeTfako
 T4Bd+KmnkNtNndLwW82gOgGDWvdZGyIn/TiCyEEjKar5mDhZo0e2JwqWwRTJfBdT6YJolqsxJ8TZwf
 AV+ieM/EdgyNHMbRUGJM+tooiWqsrPbogI3sqO310EwfUaEMxyfRhNi/Vk+8BoYk8Gjg7fhxUUDmfw
 1bn6NHYmIhmxH8h4Z4s5tAtX0TH1OEgqSA/BF7FNpss/+c6TaxuvTHzqZyWBdExsfBzfvH8Vcyjck2
 ledEBT5XoW314096C8hKicieiCjOA8Z84FL4vwGNdcy34rKwoqWE0g50vmaFamBShgpk8NsSMS45J3
 hMZHL6RdHrPekHE4fFhdoZtgK97yBmYSIe8qHjpqKHvNo9/TgZ0XXZMktXWFjgezu8uzh5T+APq67o
 4utrp6UrAramVRhL5/ccbxbc0mFVM1YkVYSD7OmpXAuuwEIFvaDlKaw1mVqw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Now we use the helper to translate the DAI id into a proper
MI2S port index, we can add support for the MI2S_SENARY &
MI2S_SEPTENARY ports.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-platform.c | 14 +++++++++++++-
 sound/soc/qcom/lpass.h          |  3 +++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index 1e4fd1396b40..e2e1a6992871 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -274,6 +274,7 @@ static int lpass_platform_pcmops_open(struct snd_soc_component *component,
 
 	switch (dai_id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 		port_id = mi2s_port_id(dai_id);
 		map = drvdata->mi2s_lpaif[port_id]->map;
 		drvdata->mi2s_lpaif[port_id]->substream[dma_ch] = substream;
@@ -303,6 +304,7 @@ static int lpass_platform_pcmops_open(struct snd_soc_component *component,
 	data->dma_ch = dma_ch;
 	switch (dai_id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 	case LPASS_DP_RX:
 		ret = regmap_write(map, LPAIF_DMACTL_REG(v, dma_ch, dir, data->i2s_port), 0);
 		if (ret) {
@@ -361,6 +363,7 @@ static int lpass_platform_pcmops_close(struct snd_soc_component *component,
 
 	switch (dai_id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 		port_id = mi2s_port_id(dai_id);
 		drvdata->mi2s_lpaif[port_id]->substream[data->dma_ch] = NULL;
 		break;
@@ -400,6 +403,7 @@ static struct lpaif_dmactl *__lpass_get_dmactl_handle(const struct snd_pcm_subst
 
 	switch (cpu_dai->driver->id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 		port_id = mi2s_port_id(cpu_dai->driver->id);
 		if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
 			dmactl = drvdata->mi2s_lpaif[port_id]->rd_dmactl;
@@ -442,6 +446,7 @@ static int __lpass_get_id(const struct snd_pcm_substream *substream,
 
 	switch (cpu_dai->driver->id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 		if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
 			id = pcm_data->dma_ch;
 		else
@@ -481,6 +486,7 @@ static struct regmap *__lpass_get_regmap_handle(const struct snd_pcm_substream *
 
 	switch (cpu_dai->driver->id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 		port_id = mi2s_port_id(cpu_dai->driver->id);
 		map = drvdata->mi2s_lpaif[port_id]->map;
 		break;
@@ -518,6 +524,7 @@ static int lpass_platform_pcmops_hw_params(struct snd_soc_component *component,
 	int id;
 	int bitwidth;
 	unsigned int dai_id = cpu_dai->driver->id;
+	unsigned int port_id;
 	int ret, dma_port;
 
 	dmactl = __lpass_get_dmactl_handle(substream, component);
@@ -568,7 +575,9 @@ static int lpass_platform_pcmops_hw_params(struct snd_soc_component *component,
 	case MI2S_TERTIARY:
 	case MI2S_QUATERNARY:
 	case MI2S_QUINARY:
-		dma_port = drvdata->mi2s_intf[dai_id] + v->dmactl_audif_start;
+	case MI2S_SENARY ... MI2S_SEPTENARY:
+		port_id = mi2s_port_id(dai_id);
+		dma_port = drvdata->mi2s_intf[port_id] + v->dmactl_audif_start;
 		ret = regmap_fields_write(dmactl->intf, id,
 						LPAIF_DMACTL_AUDINTF(dma_port));
 		if (ret) {
@@ -811,6 +820,7 @@ static int lpass_platform_pcmops_trigger(struct snd_soc_component *component,
 		case MI2S_TERTIARY:
 		case MI2S_QUATERNARY:
 		case MI2S_QUINARY:
+		case MI2S_SENARY ... MI2S_SEPTENARY:
 			reg_irqclr = LPAIF_IRQCLEAR_REG(v, LPAIF_IRQ_PORT_HOST);
 			val_irqclr = LPAIF_IRQ_ALL(ch);
 
@@ -910,6 +920,7 @@ static int lpass_platform_pcmops_trigger(struct snd_soc_component *component,
 		case MI2S_TERTIARY:
 		case MI2S_QUATERNARY:
 		case MI2S_QUINARY:
+		case MI2S_SENARY ... MI2S_SEPTENARY:
 			reg_irqen = LPAIF_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST);
 			val_mask = LPAIF_IRQ_ALL(ch);
 			val_irqen = 0;
@@ -1064,6 +1075,7 @@ static irqreturn_t lpass_dma_interrupt_handler(
 	case MI2S_TERTIARY:
 	case MI2S_QUATERNARY:
 	case MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 		port_id = mi2s_port_id(dai_id);
 		map = drvdata->mi2s_lpaif[port_id]->map;
 		reg = LPAIF_IRQCLEAR_REG(v, LPAIF_IRQ_PORT_HOST);
diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
index 78125048b064..4407996fb145 100644
--- a/sound/soc/qcom/lpass.h
+++ b/sound/soc/qcom/lpass.h
@@ -45,6 +45,7 @@ static inline bool is_mi2s_port_id(int dai_id)
 {
 	switch (dai_id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 		return true;
 	default:
 		return false;
@@ -56,6 +57,8 @@ static inline int mi2s_port_id(int dai_id)
 	switch (dai_id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
 		return dai_id;
+	case MI2S_SENARY ... MI2S_SEPTENARY:
+		return MI2S_QUINARY + (dai_id - MI2S_SENARY) + 1;
 	default:
 		return 0;
 	}

-- 
2.34.1

