Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909002;
	b=45/hbMORVmaHpMboqp+Hvly4Yhgg4ct5gWksigOynFPjTv9zxCAuPfYo3/Sw+5ow+Xh6
	 lkh0PJeFhmiw8REVRiZRo95hvTGLSuszke8MhyajKCn0plAC0a7mHhqa43BfyLdjgElB0
	 jGozJ192x7jnP0vQUHJ4PZAX3jbPcvfmBxJrgTCP+IRjhY/k/iBE8Yj+yWsnwsbsxVVRr
	 v1p9v608aePb6uelBFuw48tfeM1/tPN60+ESG8qrFTR4E16zFCScQFLkQEd+loydwa4KT
	 dyK0PU88Uis9yUNmwcNBE3lnomU28bcFn6kjYCDgDylj/U9SKT/9k6cIXEBk4gbU9Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BedPE2baU/5zpGI6+ww0LnajF8WsivmJ9QCLlpuFWQQ=;
	b=zWK6MNGJ0Cb5fDxxwM+Qy0YKgix/b2w3gQfCZqZpgGJOrr6rMWjN73hpLSGWwKnTw/FY
	 j5s46/q1pzlHL1r8XBO46CUHqGxb5RVeZ1fJxnDA4Pe0OVEQyUGx3BcbSJeAQoj8ZiVql
	 /oRzJ/7M2mMFIjY+zpPAbeZsa/g37mNssNMwfy0ok6+qOax6lwJdrl65AJi9K7iU2RDo8
	 Qa9+n9a30IyzpzTFrytCKLxTGsJLE885NeBBzwxJfnS4HakhPGmKbQ0cjaJgedqZuucn3
	 uC11U8adW6lc8IV31r1Fj+2Q8yinSNIUAn9SrSO512W5iwDHM3+76GhE91R/XKPBEow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4sr92Tu;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1042606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1042606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4sr92Tu
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso8431515e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796909000; x=1797513800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BedPE2baU/5zpGI6+ww0LnajF8WsivmJ9QCLlpuFWQQ=;
        b=G4sr92TuX6ddBejncQBbN9/xPbDMIYNOKnD+IozHessFPlsKWZpQE+IYgkzaIY2MR6
         WIkZDYGl7k+I8VNpqk25+CjNOhr9TsACzAk5X4gJWfPfICSUBY4HGaMjypx1PyW88/eX
         mPFIN49EGC9DkF3T0Q4VBBHIrOTXNerttNHSSP7N4kzLQFLsdbrZYyQu4LMcVs7K6QIh
         53Joh/8oDz1nmGNst2p5HMH+fLC88otRUHZ+9krV3w9IpDX376PYHAekVu/iLDO6ra2T
         sB4FSsPmdswjgzi0KOiz0MzsQAlzwhX+Tvcl2u1E6ADMU/z02DIbgTlyuZAsspgmwbAg
         R+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909000; x=1797513800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BedPE2baU/5zpGI6+ww0LnajF8WsivmJ9QCLlpuFWQQ=;
        b=tkWC/3Kciouix3QbS17YEHrnzky3NqOnHAammrwZMp6w0EabH8GOmeU/vHXmLKrQ6O
         cvs4mz0/eWeokuerF7tbpkHHGVkNbraY3Tox31wB5mz25A+Tvgj/ptbOs3KTns6VlLgS
         wU4+srzZ42FVbNchtP9FdSNXbBYPNo3DXy0To1+j8j6pg/Naychs6dzOqEa19OKKGlaN
         Qz7kpMQlxFBrMkmSSNUvVZLz+gQl7ly/ry6rBv47/BlAsEeX7d3yRgeBTx2PkywtnKys
         mbt1UGNqRehPRexqtURsqKncQyRGOEgIS69Br2YYF2uNuqmdZQK/h9YlqT2Uiy3HEqLq
         AX5w==
X-Forwarded-Encrypted: i=1; AL+hErH6XTX6tiKsALmjJI0qpTtxDDhu1zChXaTq5+ep8u3aJqHLf2DR3qTMfclKlSBTR47l/1WYrRK0dYmpu8Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9zKigjBBPIFEAB4OUCtKTgUuzkGMb1cgm8xH2W9nuG4NGOmp5
	kGV9z4qCRDm2/rx7P0G9TXeLG6cJr4XDJiXXUbeW/SsDPpV0/WDeRxhz
X-Gm-Gg: AZFdTZcamXFnzUNxK9bK/MVtcmMFOpLI04dPug9aqFWeAwVi/vNRVcVtAUBxvujugs3
	MyonYPm+qEtxpcPzNxe4PCxSu1qnUOK9KY7wy1trOO+Kddc8mi5JAttgNrM3XQPVhUAmiHSM4uY
	xmbiHBA1LbiM25hE9rfbse5n8bfK32BGmx8sQw4DZHjKlOrKCD+MUWi9O84loDthdjPe9QU0z4M
	vL+Am8uEk/5NwNKDPkcV6lCjBm7++DAKrgjQuITWDPwiHQEMCu95abwQkHG6CMPibfC015EgaCf
	iCyqY8r+tdz9lx0jSOFG9rqddEx7h56hk0fGN5fjBbSIJM1peoUEcLW7zyntZm9++tJqGf4WwRj
	CjrA44SG4GUlqijtjLKZk0lyAMulra0M1wzQ0RRSwfTHkJgP8nx0yr25CxiGLcqI8a2iJb174pI
	tSouSMbSV+1G7xU4QYMYEcoxFlo4nZJDh2kx4TjP6g/Z8CzmDAWKYBY3nyG5NJ6NlFsqepVz6qQ
	cQnsotUW64vqDVr94ZXe3hAIfDuwKSNz8zMugNGLqniKa7ygVF6tZgBbOGRmTPuuZeMHNKyWObK
	eoc6sr003ZMWpkmMAo1N1g59MRtvMRD0wMc=
X-Received: by 2002:a05:600c:6216:b0:4bc:237b:f2aa with SMTP id 5b1f17b1804b1-4bc237bf432mr19379465e9.11.1796908999978;
        Thu, 10 Dec 2026 05:23:19 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551bbsm58157695e9.2.2026.12.10.05.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:23:19 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 1/3] ASoC: nau8810: Turn the PLL on when it is programmed
Date: Thu, 10 Dec 2026 14:23:15 +0100
Message-ID: <20261210132317.3605139-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210132317.3605139-1-mehmet.fide@gmail.com>
References: <20261210132317.3605139-1-mehmet.fide@gmail.com>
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

Only the PLL DAPM supply sets PLL_EN. With pmdown_time the codec stays
powered after a stream on MCLK, so a stream that needs the PLL and
starts within pmdown_time runs from a PLL that is off.

Turn the PLL off while its dividers are written and on afterwards, as
nau8822 does since commit aeca8a329502 ("ASoC: nau8822: Add operation
for internal PLL off and on").

Fixes: 04618f0ed2b1 ("ASoC: nau8810: add MCLK support")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 3 +++
 sound/soc/codecs/nau8810.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 311dfa8eea74..1b462042a110 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -581,6 +581,7 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 		pll_param->pll_int, pll_param->pll_frac, pll_param->mclk_scaler,
 		pll_param->pre_factor);
 
+	regmap_update_bits(map, NAU8810_REG_POWER1, NAU8810_PLL_EN, 0);
 	regmap_update_bits(map, NAU8810_REG_PLLN,
 		NAU8810_PLLMCLK_DIV2 | NAU8810_PLLN_MASK,
 		(pll_param->pre_factor ? NAU8810_PLLMCLK_DIV2 : 0) |
@@ -597,6 +598,8 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 		pll_param->mclk_scaler << NAU8810_MCLKSEL_SFT);
 	regmap_update_bits(map, NAU8810_REG_CLOCK,
 		NAU8810_CLKM_MASK, NAU8810_CLKM_PLL);
+	regmap_update_bits(map, NAU8810_REG_POWER1,
+			   NAU8810_PLL_EN, NAU8810_PLL_EN);
 
 	pll_param->freq_in = freq_in;
 	pll_param->freq_out = freq_out;
diff --git a/sound/soc/codecs/nau8810.h b/sound/soc/codecs/nau8810.h
index c0f81402f293..2f29a5d12a9c 100644
--- a/sound/soc/codecs/nau8810.h
+++ b/sound/soc/codecs/nau8810.h
@@ -71,6 +71,7 @@
 #define NAU8810_DCBUF_EN		(0x1 << 8)
 #define NAU8810_AUX_EN_SFT		6
 #define NAU8810_PLL_EN_SFT		5
+#define NAU8810_PLL_EN		(0x1 << NAU8810_PLL_EN_SFT)
 #define NAU8810_MICBIAS_EN_SFT	4
 #define NAU8810_ABIAS_EN		(0x1 << 3)
 #define NAU8810_IOBUF_EN		(0x1 << 2)
-- 
2.56.0

