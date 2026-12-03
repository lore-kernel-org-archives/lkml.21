Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287914;
	b=Za35TCNaeGSJc4XsLwWzmg7iJIAIMfvOL3BHPQK2n9K2NVNciQQ7xC6uIQbQxJIdx2Gd
	 yVkXBRQxn/vzPHJirDTBGZ+NYZEKdr7XaCjwyYC7EwnxAe3aIDChbESDrSvLgTUiSkvT8
	 cgXnH5dRCqlJStFdGad839yiVfLQl7qRC3ZkE2OeDlGpR5zUYRMq120us2f5/aSA6X9OC
	 lFdLY9ag6AO/B7sWSJhohRuyffXTq2oubmAvqq8pHXoUhC00TFdDI3jG2ikJm2dAd6E9O
	 C4hdk9T8cq1hhCMWWEx7/6RtmOiAg2j+icsx6+5WVA3oYBff52/Y5EeKyzad1Kv+sww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XoyoSZool1xpO1TrF/dcYjfzZMQ0k3+LpZylELOvZm0=;
	b=jLk5Df30iIMEyUKslMv2RB6oxgL0YMW8liHZMhs4RSmSKRaeolILDAEGcvd85aeOjLh5
	 YpXvtttpunAGB1+dEwCCC7aRtJOezLU2ob0rN6MQhqY2zoDWsXCcBr3ir3NzwM2/WxR0b
	 BSMrHnXLXv0IrQsKFIjJ9XykOmwaDevvbWUKXzaFGpauXqk7Rk8fn+NF+x1CF3ovJNfGr
	 HAwAHwTzX3cPTrwaOLRrOfWbGOtDJqKOlSYR66lzUjNwWgZoSI10crK0pfVKp/JJoK5gI
	 0DvZ6Noz0wFV0lRDzF+ifcGZtpI9imbUmxaaKHJet9EFZhPVRyN3bIXR4wLx2Rt9VOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NPpHdtIw;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7222A606A688
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7222A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NPpHdtIw
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso109151625e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287913; x=1796892713; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XoyoSZool1xpO1TrF/dcYjfzZMQ0k3+LpZylELOvZm0=;
        b=NPpHdtIwMF79E0UCHWbsjMlqzptatLHYsau9vmgG37L3dMMPH+9NAsWczzpfwaEYrP
         j7Z1QU49vebeGNGcxnGFAu4AWSXJKhoqiGvnKY2mFadu2yjFJTaeR05GrFnrPb2jKDiR
         S3pPtnvc+9xBCqXIYLv218rHhLcesYcf32vrY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287913; x=1796892713;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XoyoSZool1xpO1TrF/dcYjfzZMQ0k3+LpZylELOvZm0=;
        b=eTnz5xZ/XZjsYAuZS7KoJymbAY0WEJui2eF+0mCXAwChXbrqF2ySEYJPo09WExpJzo
         UC30oBj5/SrudjH9BwDW/zMwqA9JtatEpLFKP6c59f2BrbMTLFT2VjW/01QHI2QTrU9V
         znBVEVSwjZ5e+TGIDmZ++SHngVb/wKIZqh0J54UI44GNjhVnzpGhSPRn6wRKVe4p1ysp
         Z8ES9YB0vC/BKKp0stq9XfHV9bwjvyWbxjl6Te4cQ+pvAs37A7dOc5RGK80lJEIqBD99
         wIK7vAgh8yVwdHXmbAAfNgjT5J7ZbchDZH4Xiac8QL67T0XD7RlZHHiLMS1jynGQhSjo
         IYKg==
X-Forwarded-Encrypted: i=1; AL+hErGRsYAoWV5QN35mzdcvVXKZASZpvwj1MskhgLn6oNgRhwiUCSs9KyDA365Xz4WzN5yHyWjQIJJwL83Wiz0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HPkCKIbwaMWTrXwL83n9MP4ATox4dqDgqlobi5zNRn75m09pd
	d7iuTVdtOPoyC6pACxbICjy3Tw6b4dI4Tk6bo8bN62Sw3ZdX9HpkLI/lC6DAvhhsaxI=
X-Gm-Gg: AZFdTZdb4i95HEL/Ujn/Vk2rZuqJjwx6E8f2uIMLKUhLhG/j+pUImt43zcZmQfW4SL/
	+OOCy8+ckmWOJIdGSNfT+zEC0ztD4O5g0ttHPdmBJrrUwpP3l09K+2p+0va3//fd9VyUGZLOjIl
	GOibUA+v/DFZIsAsviqdNesbKiEU7fOUDxvnk1RrZi32V7K52otGkxtDY41STdB0d3vKDx/f6iO
	yZgwM76czrSLFCBKKuyxWNyc6OGWWYKoUFp8g1Vm3DomEAaO9tD4nHo1gCVLcVc7xr7ypBFlgyO
	A35nHeAtsx0Ptpl990GKGQ0yapfcz6u8maPLiEzLviq0srF0Lbboij02HJDZuQWolGuAXdX3b9y
	RT5T7dEMOPRzt4/hR8wRHcwYX+C25eU4w9qtm76MPgOs51equD/4gW2Giv5EZt9TqmN2knNqUcE
	MCrSPzaW4KkVBwif20b9Agl9K+VxPvXgDraBrMuTAbaPNYsUVtdqQI5LBStGYuqhk01PGj5hQXT
	WCM+QEU3KIrJY4L85v+YurFNN8GCQJ3vxXc1OWSShwNgBPixthT/pfnuX1oTimgIJzOZopKu6vV
	3LJmsU1VVAhIs/0DUTOrMC30QLl8EcDrPBHRlq8CzGZcIpZ6vdYLlBwLAML3P2vPRnvN9+7Yo+u
	O34N9XISWMQ==
X-Received: by 2002:a05:600c:848a:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bb8880993amr791615545e9.7.1796287913063;
        Thu, 03 Dec 2026 00:51:53 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055020sm112429175e9.4.2026.12.03.00.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:52 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:29 +0100
Subject: [PATCH v3 2/5] ASoC: pcm179x: Refactor regmap value lookup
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-work-v3-2-e8a96f1c44e8@amarulasolutions.com>
References: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
In-Reply-To: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

Use a table lookup to find values for fmt register instead of switch
statements to prepare for additional codec variants of the same family.

Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 sound/soc/codecs/pcm179x.c | 60 +++++++++++++++++++++++-----------------------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/sound/soc/codecs/pcm179x.c b/sound/soc/codecs/pcm179x.c
index c9c4cebf92cc..31083b438b0d 100644
--- a/sound/soc/codecs/pcm179x.c
+++ b/sound/soc/codecs/pcm179x.c
@@ -65,6 +65,31 @@ struct pcm179x_private {
 	unsigned int rate;
 };
 
+struct pcm179x_fmt_table {
+	unsigned int fmt;	/* SND_SOC_DAIFMT_* */
+	unsigned int width;	/* sample width in bits */
+	unsigned int value;	/* FMT[2:0] */
+};
+
+static const struct pcm179x_fmt_table pcm1792a_fmt[] = {
+	{ SND_SOC_DAIFMT_RIGHT_J, 16, 0 },
+	{ SND_SOC_DAIFMT_RIGHT_J, 24, 2 },
+	{ SND_SOC_DAIFMT_RIGHT_J, 32, 2 },
+	{ SND_SOC_DAIFMT_I2S,     16, 4 },
+	{ SND_SOC_DAIFMT_I2S,     24, 5 },
+	{ SND_SOC_DAIFMT_I2S,     32, 5 },
+};
+
+static int pcm179x_fmt_value(struct pcm179x_private *priv, unsigned int fmt,
+			     unsigned int width)
+{
+	for (unsigned int i = 0; i < ARRAY_SIZE(pcm1792a_fmt); i++)
+		if (pcm1792a_fmt[i].fmt == fmt && pcm1792a_fmt[i].width == width)
+			return pcm1792a_fmt[i].value;
+
+	return -EINVAL;
+}
+
 static int pcm179x_set_dai_fmt(struct snd_soc_dai *codec_dai,
                              unsigned int format)
 {
@@ -96,40 +121,15 @@ static int pcm179x_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_component *component = dai->component;
 	struct pcm179x_private *priv = snd_soc_component_get_drvdata(component);
-	int val = 0, ret;
+	int val, ret;
 
 	priv->rate = params_rate(params);
 
-	switch (priv->format & SND_SOC_DAIFMT_FORMAT_MASK) {
-	case SND_SOC_DAIFMT_RIGHT_J:
-		switch (params_width(params)) {
-		case 24:
-		case 32:
-			val = 2;
-			break;
-		case 16:
-			val = 0;
-			break;
-		default:
-			return -EINVAL;
-		}
-		break;
-	case SND_SOC_DAIFMT_I2S:
-		switch (params_width(params)) {
-		case 24:
-		case 32:
-			val = 5;
-			break;
-		case 16:
-			val = 4;
-			break;
-		default:
-			return -EINVAL;
-		}
-		break;
-	default:
+	val = pcm179x_fmt_value(priv, priv->format & SND_SOC_DAIFMT_FORMAT_MASK,
+				params_width(params));
+	if (val < 0) {
 		dev_err(component->dev, "Invalid DAI format\n");
-		return -EINVAL;
+		return val;
 	}
 
 	val = val << PCM179X_FMT_SHIFT | PCM179X_ATLD_ENABLE;

-- 
2.56.1

