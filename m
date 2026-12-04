Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399613;
	b=PAde3s5O+/6ZagMO2iGGupa6IxpceUZfNm95NGrFRQShsuzJkCXl0KE+AaibugA+sOcM
	 V9Ilt2XgTor2nUNgrT9ISacb4NIh4gSsKTQm6RNSOmXl3zqkLplfGmRToniHgZt5gpaur
	 jAyfBjj/ys9Lx+iYh7BQ/7YTQ34D/qsU5UnkuXvOVFroyNzIjgU21gT/czqCwxSviEKu1
	 rLAZbofz6Dk4lMbqxUCePT4u2gRvuQyM9GHVXsxT4jjh0AcJHXnoaE8wZ7jHFD5CRWMea
	 owLdoP/GW89+cu1u5iKRKCWI8ojPAkEC7SpA2n6WlNLK86wojFJZd2oKJePgy1ugwmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pU00y6ZXZp2/m5IiYMuEoa3EZ2Cw1dtKHvVqjAksugM=;
	b=hET28zzo+cp/IZcwgcI5jgsOO0scouvheOvWvo9zFNapc2iP/QDl7Vo4J0jgZPZL75H6
	 9nBPN/BFUxnOA0Aw6ym7VTj46KV04xfCe5rjRhRiPNXujnzKbyabc+Nzw7KG3QH7yoPBb
	 l/S3ZDhhJCG7WGFNd1A5TIQMDe9m9t5LD4dWxX2nRtijvKae+7OZklSidfwaozHzoUMpM
	 ydCnJPK628WOTUEngmOOilUoqtQTZC8XX6/KuDHLDbl0IRH6eGrS/SwWWpMo++NuPcbY/
	 0yoY5XqQpUC+G0ch2gWmYbIryYykY+0jN/wFrBx+11kvq162ONuveKbK/ef30AuTAeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PlYEJUH8;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76213606A6A9
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76213606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PlYEJUH8
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso492831f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399612; x=1797004412; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pU00y6ZXZp2/m5IiYMuEoa3EZ2Cw1dtKHvVqjAksugM=;
        b=PlYEJUH8EVw5Q1/9RnFPrcvf2yOZhXQDq99edlHSd80gA2j27iYQv5JhsqSs5+wrGg
         KgSkzl7oCs375e6shKpOBTuFfs2/AAA1u3fmrQ2cszMEXQV7ZBHTD61N53XGVo0r4k8E
         K2sVA4tU5a25qh4iaV0IuLoeogkWEXasKoqi48tF6ymNhM+1JT834/pKJhee6tQVhk11
         xuHUJpN7J4k2laK5cwP7pb9qgR13xFWYVDRkge0oaLEqk6kgNMruIlNe+BPCqaoYXZkU
         LlWkHGYjXIPKPo0bWola1TvOahPpL2H7coH03X4KqIYdvK3WI75uB0dJNI4nlyggfNsF
         hjzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399612; x=1797004412;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pU00y6ZXZp2/m5IiYMuEoa3EZ2Cw1dtKHvVqjAksugM=;
        b=RPQ1lqRoLWvdk87xgYgGHyoOXdSwTXsz94w2mezt3J8I6a76Hw2S9CdXvLrDNHbr6/
         9cN/1eOUkhj5/1SKdUQQUpPx1+eJYfCD50T/vMbEgvjNyX31ncRLDniKR7cY4+Zl4ShO
         G2qiIURyrcyjoDOFlZZKAtd7TmnL3hE5jWVjhR8YoW25h/zsJNBKNoD6rSKZypZyX7/g
         PgmJz7px82hT+aI9dxmKrMA8u0DFWV5VF2L6m+GC1S5PblIDU6KVb80MTdDMpfbh9jcv
         s7j1nkSUM9LPlW6DKrqQi+mpJe6l5vn8c/4Qer7JtMEz4dzQCBk7EbNflv3hi7OZ5x7L
         fFUA==
X-Forwarded-Encrypted: i=1; AL+hErE6jhhsuGihx6usB5x9ZH1ZIc7x+YTAdFRDv7bsWK3GO2McX2kcVtLS/NGTiUj2jLojSMfKOxxBKz4BGkU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtYMfeuxhRoZbRA4voqj6jI2f2As0f8fs35HU3ppppEgOzmgpb
	aia0e9CbwKPiRNCvJ2rX193S4u2g7q36qRM1U2JhonqSU5vR+aKJJ1G6TMG9+/qgZtk=
X-Gm-Gg: AZFdTZfNXNFw97x5yH2P938S3BLW5iZH3V9m14Gbq3vVUml7wEoaTngsswGkEQAGcVK
	dj4Gwiwa272OYxaC0qryiVKZnPaLLTsCTkebk3sKh/LksHSszCwbPS0utyIB33mYyB3BbKcyYnl
	fHQiW/SEWhtJTDfG36gqGXc3Ao5L1WK8zWFmCWnY+KU2fNYsCMzDiocihAMjj3h1l3bkYuZGH3+
	ZZV3hEQkT8mBMu9yXkdShaS7CSJFix6Wgup+l1onPW4nUJBLvlZNH+oN+KYoVDpqkUYqi2f8lAB
	FnLdRo2slZVwO7tQWeE/XnAnwKfY4w1TF+cp85ZLbb7Q+IfvpP4vxXZYWvL81Sj5KBBSwzSuxZz
	ApMYVjnfdRvVhvLlTJripnbIdciCiV1do4KBy1c4+xyc+mPgQi8wkV69g5yVb0qbGkp5HCsZcdT
	SDHYGpH8XxwfdyvuWCyne+Mo+PSyo2REjmeLx/t76ZZLE+W4PqHzeuMl3Ect31RyYIlf5dvuUsh
	THruR2srXyMlRs1gQfAEVFJNPAbRTf+FJz5QHEapSGAbqpZL+mrhSZ4KHFluyVE54WqmlDISOht
	KCuIWc0hInDOll0r6I0mHFRz+j+siIvg+sXIF0FeYirodRTyQA==
X-Received: by 2002:a05:6000:2b89:b0:4b3:71c7:42bb with SMTP id ffacd0b85a97d-4d1e8dbce66mr3096847f8f.19.1796399611831;
        Fri, 04 Dec 2026 07:53:31 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:31 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:18 +0100
Subject: [PATCH v3 10/19] ASoC: qcom: lpass-cdc-dma: add support for WSA
 codec DMA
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
Message-Id: <20261204-topic-sm8650-el2-v3-10-8384ef0ac751@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4127;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=/ovRO+UOcxnf5QLSf5azXxbgOEDV96r9W1Eg013mBDQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHtQ9w7bOfrRium9xJPq2v9CN3pK/P3xqrxdCrf
 qHDK7x2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7QAKCRB33NvayMhJ0YWVD/
 4szrNsEuWzaEfWVn1XqpuYuKczTSmW6Atj6vOb6Ah49FdzLegNRxyZtaMkkh+8ngHycfZjNuIUPvV5
 QkUyHvlzSDqSnEFq/2YXJKkxLFshKjtKJDdhwSZMY1owgMFDPE0+a8Psyr4SlUw8WR/QraqZ1sULKf
 F+JBUV5vmSWIrVcVNfo+WDBvoc8+39ILH9YaXA4reYo9SEl4Lmo03xZnTjabu6k4k2ECy1OquTlW34
 mcF/ypVmAInavJVrCxPe1q/LrNb4zmGKd2Zc8EOdG49S2D+QItf/Egd0D5d4lmtiT+CTFUi4DuRN0s
 ylPcV/oYRAPn3cEasBCH+JSvpytYNhzGQaPE3bf4z3vUO+gUtOWrcNJvoPBBv2h3l0yOiEbiYtgDQd
 9D8oHWF7b891OH7mdkJKVrsv4aPlTRAIgfvzUI/b2pgaHNB9f1ES88BDbAioS/s/sPcxG/LTTeUMgi
 i2XoS4dyLgPQ75ppBv21aQHmhLcTwRebLZWXVl5azsgg8AE6Bjq7K3uFTP6BhlPz1QH7QpdsXopJp3
 P4YADKDgjpRo4KmVD1ARzTawirmY2nteY5dsKVcHZswUu76V5muA6H/GsYygs5pgCBxCIkfkZDihKK
 oRQokWU6SSKDMpxkkW8045W88zu/DMvOyllpEkW6Ikwf9gNGYbab+W6oVRfQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the plumbing for the WSA interface in the lpass codec
DMA driver.

The WSA interface uses the same LPM buffer as RXTX and
need to enable more LPM codec mem clocks.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cdc-dma.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/sound/soc/qcom/lpass-cdc-dma.c b/sound/soc/qcom/lpass-cdc-dma.c
index 2dc8c75c4bf0..d7f85a4f9d99 100644
--- a/sound/soc/qcom/lpass-cdc-dma.c
+++ b/sound/soc/qcom/lpass-cdc-dma.c
@@ -54,6 +54,14 @@ static void __lpass_get_dmactl_handle(struct snd_pcm_substream *substream, struc
 		*dmactl = drvdata->va_wr_dmactl;
 		*id = pcm_data->dma_ch - v->va_wrdma_channel_start;
 		break;
+	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
+		*dmactl = drvdata->wsa_rd_dmactl;
+		*id = pcm_data->dma_ch;
+		break;
+	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
+		*dmactl = drvdata->wsa_wr_dmactl;
+		*id = pcm_data->dma_ch - v->wsa_wrdma_channel_start;
+		break;
 	default:
 		dev_err(soc_runtime->dev, "invalid dai id for dma ctl: %d\n", dai_id);
 		break;
@@ -68,49 +76,68 @@ static int __lpass_get_codec_dma_intf_type(int dai_id)
 	case LPASS_CDC_DMA_RX0:
 	case LPASS_CDC_DMA_TX0:
 	case LPASS_CDC_DMA_VA_TX0:
+	case LPASS_CDC_DMA_WSA_TX0:
+	case LPASS_CDC_DMA_WSA_RX0:
 		ret = LPASS_CDC_DMA_INTERFACE1;
 		break;
 	case LPASS_CDC_DMA_RX1:
 	case LPASS_CDC_DMA_TX1:
 	case LPASS_CDC_DMA_VA_TX1:
+	case LPASS_CDC_DMA_WSA_RX1:
+	case LPASS_CDC_DMA_WSA_TX1:
 		ret = LPASS_CDC_DMA_INTERFACE2;
 		break;
 	case LPASS_CDC_DMA_RX2:
 	case LPASS_CDC_DMA_TX2:
 	case LPASS_CDC_DMA_VA_TX2:
+	case LPASS_CDC_DMA_WSA_RX2:
+	case LPASS_CDC_DMA_WSA_TX2:
 		ret = LPASS_CDC_DMA_INTERFACE3;
 		break;
 	case LPASS_CDC_DMA_RX3:
 	case LPASS_CDC_DMA_TX3:
 	case LPASS_CDC_DMA_VA_TX3:
+	case LPASS_CDC_DMA_WSA_RX3:
+	case LPASS_CDC_DMA_WSA_TX3:
 		ret = LPASS_CDC_DMA_INTERFACE4;
 		break;
 	case LPASS_CDC_DMA_RX4:
 	case LPASS_CDC_DMA_TX4:
 	case LPASS_CDC_DMA_VA_TX4:
+	case LPASS_CDC_DMA_WSA_RX4:
+	case LPASS_CDC_DMA_WSA_TX4:
 		ret = LPASS_CDC_DMA_INTERFACE5;
 		break;
 	case LPASS_CDC_DMA_RX5:
 	case LPASS_CDC_DMA_TX5:
 	case LPASS_CDC_DMA_VA_TX5:
+	case LPASS_CDC_DMA_WSA_RX5:
+	case LPASS_CDC_DMA_WSA_TX5:
 		ret = LPASS_CDC_DMA_INTERFACE6;
 		break;
 	case LPASS_CDC_DMA_RX6:
 	case LPASS_CDC_DMA_TX6:
 	case LPASS_CDC_DMA_VA_TX6:
+	case LPASS_CDC_DMA_WSA_RX6:
+	case LPASS_CDC_DMA_WSA_TX6:
 		ret = LPASS_CDC_DMA_INTERFACE7;
 		break;
 	case LPASS_CDC_DMA_RX7:
 	case LPASS_CDC_DMA_TX7:
 	case LPASS_CDC_DMA_VA_TX7:
+	case LPASS_CDC_DMA_WSA_RX7:
+	case LPASS_CDC_DMA_WSA_TX7:
 		ret = LPASS_CDC_DMA_INTERFACE8;
 		break;
 	case LPASS_CDC_DMA_RX8:
 	case LPASS_CDC_DMA_TX8:
 	case LPASS_CDC_DMA_VA_TX8:
+	case LPASS_CDC_DMA_WSA_RX8:
+	case LPASS_CDC_DMA_WSA_TX8:
 		ret = LPASS_CDC_DMA_INTERFACE9;
 		break;
 	case LPASS_CDC_DMA_RX9:
+	case LPASS_CDC_DMA_WSA_RX9:
 		ret  = LPASS_CDC_DMA_INTERFACE10;
 		break;
 	default:
@@ -184,6 +211,11 @@ static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
 		clk_set_rate(drvdata->va_mem0, CODEC_MEM_HZ_NORMAL);
 		clk_prepare_enable(drvdata->va_mem0);
 		break;
+	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
+	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
+		clk_set_rate(drvdata->codec_mem1, CODEC_MEM_HZ_NORMAL);
+		clk_prepare_enable(drvdata->codec_mem1);
+		break;
 	default:
 		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
 		break;
@@ -205,6 +237,10 @@ static void lpass_cdc_dma_daiops_shutdown(struct snd_pcm_substream *substream,
 	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX0:
 		clk_disable_unprepare(drvdata->va_mem0);
 		break;
+	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
+	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
+		clk_disable_unprepare(drvdata->codec_mem1);
+		break;
 	default:
 		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
 		break;

-- 
2.34.1

