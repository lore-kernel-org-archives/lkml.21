Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302063;
	b=rSHa8SciSZlEtSMfbQvNPGSnAxtkCI4HXAGqZkjO/Z4tIFgPwsp+bYaV5huEMYusO88j
	 QomYofKvKZ10rpMZ9zBqAPKu9+jIDnEurvN7HuF9Go2MSyETJa+76DOFEsyXypUl2Os9x
	 cuz+I5uMJVJyZLrcGyaeKe1zPdufMesUmsq0XDKftMcfhubd1IQmTFC4Ir7Kp6cwGryEA
	 rN1GftWn5+FLJ5o7y3ME5HFX/33/FvnyChSCjAM+pA3tkz5D6x0Br7bpBIl3jxiv9aoui
	 NMqwRPYo368bmiteCtAMGXsvnFkVsPxe97ENIdqXYKmw1SRKKBKruWKVPFT54HagGJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YNu0EvafrzHxrrCp3PkXBWZQHW7taJsfmj0v+JAO0wI=;
	b=DVeepnWLVKEn7zxkU5t3kMDui9sDLXf9+FsnQFJMEr3gDyaChzB/f8PwMZbiFfOYGj0O
	 ZV1ch715+yhn4L59mvgeGdKaGp/MoKfns8AIoKvbkrjXAtJKBtdxOLQ/w3OlagpPzuIYo
	 D2KWnAYbzui0pCkOyy8ZgoFzyMepCUCNm4aHACppT7SR0F0/pUxWPF/YdMHelDgO5l6tN
	 QnfXfJc2DZK0HLdKYRcKlqVrdnu+GDWF3b4i9o24ZNzfl0IkUDAaVeFTC+oxcxoDkS6cn
	 fMSbjBb6s1NEIbbc96Cq/4mj6FsdX1rpzq62yAm0QUVccfJnSMZYDFGJg1VZQLfqfNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srHY7tPR;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F4A606A6B3
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F4A606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srHY7tPR
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so10868680f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302062; x=1796906862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YNu0EvafrzHxrrCp3PkXBWZQHW7taJsfmj0v+JAO0wI=;
        b=srHY7tPRNf3zUyetOtiGFHVwiXPeyjl9xQ9A8EGnZahXZvA/UPh4YGG8nnFrxWAt3D
         tjDVwpfG8OgPJmAu4OkKrbOWGmKq35hJWCLcgttTgYshNwCYpNlwa12xG4PxHR+BnUrG
         fPbee1mnQrNxNpxfULrzh94+UL49yii3HkQ9OBGmJDBV7tQePbx4pGCVoqNqhKr6tD4I
         EHg4qL1EGJ/Qz9OURrOsmoulr3RoCGy1zduYdC4oNWrilZlWElPzxVr/Bo078VzpCG6S
         qI6jzjW6YEZCat6hMxCaTtpuqXMEHADNpL//EbV0RwHnAJ0ehHTvVds4S82+LyaRuDFW
         u6/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302062; x=1796906862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YNu0EvafrzHxrrCp3PkXBWZQHW7taJsfmj0v+JAO0wI=;
        b=luJ3+KpufNN/Lk3k40RsOBhZRRSeFAI5QZsYJbsho8uJSJ477VFDmk2lqiT86oyrWa
         JDshSyxVR3G7xbltVuf01jLmYEOTBK41vW8anhShd2mHF8A+ERBiVEIrjqATw+MC8FG2
         1jboz4gtPMSX7Psd0dB6XDYbLohBaj3mRKgg+16WWk4TiuO5UZxlg0cG8UI5J5vQJ26d
         rMt9zLLfk/RbsmjkJgKb7PmpAn9Ai+aqXWgFJd95Ni01U/ghxucgUpcZC8i2s73rfvgm
         YrEf1WRojSvjhy0cSf1n5AvYM7hl6opW1d6VUcX4wrDZcsxuRTuco4nMBP6jmhTihZRS
         kVOQ==
X-Forwarded-Encrypted: i=1; AL+hErGOzL6d25A4tNsL9pZbiujpyLx2xJA16rMVJ/Ph4x71jiKLZFTVdF7SW3OBMxz01Qi/uFeST4UgShEUjSo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uflP8REGmlb8FckPDOAVTPzWtQWaRc8qKT2l7QguwV/VE6XMI
	KVSns8lsYtpZbHJHV1bZAUjjFjC7LQ5tWm11Fknuz1DBZDe1NHJfppdo
X-Gm-Gg: AZFdTZfYn7fgejsERAztcRNWr42p0uuc9wApPNc/ZPVFrHDdBBo6gYoKxZRjEdrUCsA
	wEtLFcqUKDLREIPDYRysNChd1ELWuAVCmJLRD5mDmob+GVn2uWrA+QsjYq598ZuwoXfG3KCEieC
	8+mKo2V3ruH2bydKNqYd51G6o8n3xSJ1x4xuJbR+w6DfeJ65+akTP6td1RKPck7K/oAUn5x+AwH
	c36dCH57PvhPNWSgIUnjugwsr/HgY9dOtbKQehdROAVEzdeAaPBCgUTFlL0Z+HelniZZGvZZnGK
	u2OTUFFuw4WxvXItvjW5QTvV7j3i/byk/m1kyoymu8+pNbG42vFkM8b/hDf85O4Yme6LYedBiNe
	PibOMSOqc0j9QcrhdEoyzMKMmaK6cy655ickuoSsIcrjRhqnI1r2oi8BWhAtJj0490WgEc0DyNB
	N3fveI6WGDrnodRpbGMHFVgnIi/hGSsK1Z8UgITyNNtL5sSskpLApC07nBjRJVyUaU0r5FWy0zt
	yyPpccC8rgWoNEoIRsa4TyoHeIAJ56Lx6FMzagdhw0yTkCWemGGto6lICQFvq6TvgoVS0Q6i4cv
	1+8eE+vm+PFiy9Yc2BSBp1K6LvWxkOVPpg4=
X-Received: by 2002:a05:6000:2990:20b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4abb0e46a25mr63334154f8f.18.1796302061886;
        Thu, 03 Dec 2026 04:47:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:41 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 6/7] ASoC: nau8810: Don't reconfigure PLL to the same values
Date: Thu,  3 Dec 2026 13:47:32 +0100
Message-ID: <20261203124733.2101884-7-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Record the input and output frequency of the PLL and skip programming
it again when asked for the same values, as nau8822 does. As the PLL is
then not programmed on every stream, hw_params() selects the PLL and its
prescaler itself.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 14 ++++++++++++++
 sound/soc/codecs/nau8810.h |  2 ++
 2 files changed, 16 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 1a309d5c7454..a27fa63a2887 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -561,6 +561,10 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	struct nau8810_pll *pll_param = &nau8810->pll;
 	int ret, fs;
 
+	if (freq_in == pll_param->freq_in &&
+	    freq_out == pll_param->freq_out)
+		return 0;
+
 	if (freq_out == 0) {
 		dev_dbg(nau8810->dev, "PLL disabled\n");
 		return 0;
@@ -593,6 +597,9 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	regmap_update_bits(map, NAU8810_REG_CLOCK,
 		NAU8810_CLKM_MASK, NAU8810_CLKM_PLL);
 
+	pll_param->freq_in = freq_in;
+	pll_param->freq_out = freq_out;
+
 	return 0;
 }
 
@@ -772,6 +779,13 @@ static int nau8810_pcm_hw_params(struct snd_pcm_substream *substream,
 		ret = nau8810_mclk_clkdiv(nau8810, params_rate(params));
 		if (ret < 0)
 			dev_err(nau8810->dev, "MCLK div configuration fail\n");
+	} else {
+		/* master clock from the PLL, through its prescaler */
+		int sel = nau8810->pll.mclk_scaler << NAU8810_MCLKSEL_SFT;
+
+		regmap_update_bits(nau8810->regmap, NAU8810_REG_CLOCK,
+				   NAU8810_MCLKSEL_MASK | NAU8810_CLKM_MASK,
+				   sel | NAU8810_CLKM_PLL);
 	}
 
 	return ret;
diff --git a/sound/soc/codecs/nau8810.h b/sound/soc/codecs/nau8810.h
index 6a7cacbe044a..33cf0d599c17 100644
--- a/sound/soc/codecs/nau8810.h
+++ b/sound/soc/codecs/nau8810.h
@@ -273,6 +273,8 @@ struct nau8810_pll {
 	int mclk_scaler;
 	int pll_frac;
 	int pll_int;
+	int freq_in;
+	int freq_out;
 };
 
 struct nau8810 {
-- 
2.56.0

