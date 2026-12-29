Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558061;
	b=dVP+bUrZv4r7r/58Qb5ehFL5LGMI4DbqpXXASh+iQ3HA1RxdEqP6tX7e2gTBLhMFR/E1
	 CkdTSulENKHzMzkdwQFwbO/m1TjHk6tWseetl226qX5wPCuVPTM8RhajaFagUJpg5TVVp
	 VCw5An8s3QE6GLyeoNV0Axxy29mfleyHSa7/2fUdrik5gj7avcXzHUJ5I6E94o0IEgon3
	 W9idA3fa89c6SFzkkMfsvi664+/zMHjLvvmNyM+Wmh4tA+80U0xmB9ksg9zHAEAIvLLPq
	 9BaVw5o7lEz4zLB0h85DKql7U+glVErYZy2Bn8cj9rNl94YkKVuIAY1fFRPrjxx58CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=;
	b=1LyAIRDpdYxHMLrsy5uiCqZHuuW/H0IsvZNZlmMy6W8Ew6II7Bz7xFlEjHh2dd90VJnm
	 YouUooEW0soTRETkfmOKob+v6KB0EFonFkgdoaLVXgDTzr9SRv6SaxWwFpRK/JUUMX3Bp
	 oryZXzAh8c2KSA9ZbY/q8qpYYX4yXMpTMj50J5KWKIYMbg/X8al4Lcd4kjXg5Ogr2rqTz
	 cFFU7sCTvZ9ZzXtUdfKwog/mDB4y37f5zbMNWI+SqhI7B5hAh4XnhE80BCm58/PmFfudE
	 yzIclkQ6TyxT3ujeOQiGQddyYExQII5bfTza2R//JebZXy1f8rJ6gJTeNk3bHI1B+lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVDxCmdW;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA00F606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA00F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVDxCmdW
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso14188045e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558059; x=1799162859; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=;
        b=hVDxCmdWhLN8c1ig9XRNoI+JHhHMzy5Jrxz3u5TkuNXJWzBCGJmx8LgjFzc4ngge7Q
         RHzo80SxKF2l4w56P6YY93q6fdOIFubsG1LUKJk9sCVoEmK4ZDiKmafTKbVMM3GRMol0
         DpToEDIDHv1W+xYby5mcSesydWr3wAw50f0SxrZxmgs/EM9YGu9mhW/SLpyFEzTVpmq2
         cg0jw8f3K0o/P90jjfX09mvTR1L6bqrQTk8mLipwkMkqiOWksniWxrflHB0BQ9/Zu/L4
         dNOQMZKT2vomFSTLvcuxAAq5uPPZAsn9ijOLtuHfaPKIbhOWIAV4dyW845BtTqnpznco
         2/zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558059; x=1799162859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=;
        b=JNKQKSmdFC2SD6DwE9EAy2brU+iAGfsyppd6JPX20mucMLYM96B40QPIGdIAfqvlo6
         Wx+EmyH6k1mAIFsesRpKI8jCPzF6wFggMiRo/RGQFxkj0AixIHdxJg13xyYMYGGr3NYj
         IcwECWYGfXmM/21uwCtLxAh4mjsIGtIZ4W9sCo+9JFBkb8eaHHOGmo4+58gfHvCATOv0
         kfpOBZAJEBZiVGgXwsrTRvnAVrcvfjC7wnZGE22qyQYISLrzcSkijI/X36mnvZJnVBBN
         cCcbRtS2AwIfoqfGDPrC61uyNNS6/c0IcgjGHU2QA/Dj9bbXt5Q7RSBmveJqX7ML7B1J
         NpDA==
X-Forwarded-Encrypted: i=1; AL+hErE0Gwx93T0I8vtMvx2H+U3hQymiaR7/0IVydqem7vhM30bymSN7REBXd7PvTpGRD2sdsSq+f8aEaqRfMx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmYd+9hBNPQ0DP9xbpHYT3CevaJiNf2jG1bK5q9hv7ILk8VA3c
	kOD9KQiD0N9NtYDZBd12NYQqDNtWHKpE4bHyL9XVG/lqCVcgNLpFuuAVbiK7KkXC
X-Gm-Gg: AZFdTZdQ2FlX0ir7KuJ38klJvccUH8wsaQRvwpA0OrozjpqJhYUxQfw0Ze24crLIQ4/
	f5SQze331cCudC4u48vgbW5JTGSdhUGnyRD63V/19B6BIpu/gf25wisTvv3RFxwpUwvJXOohcx3
	3Y4Ogf6a2nO2IJKNxjZYj+uHlaDZPB/mT0taa5hO82Ll3impMwh1LMZBujC41iIAxHbF97mahE3
	UmaQ2L6yh2cGJMoiY865E/vGDZdN0cYvXTrfb7IKQ3F/QPAUx27t0PpMbdzF7MbC/FfSOAEwM5Q
	hQNqQMIYEfphAVJRm3lEGgMiJC8mTg53GesOJrfumV4Zw4Zll44w2u94G6quXZJ8hlb18u7qcYb
	vzbkTbwbG5M5Af6HYBenRCYgd7evozoc+q0qHF7VjbzVySHClJcAmFVgy0M6O7yNwqgyE5Y6fWD
	saXxngjrmFNZivFaJLXq0Ao21Ai6IaolbWhwhHdgHCHOUHKyd17xndXl9aDuKmOWDwPQLiRREzX
	kpYiFNQxEDmQFadGN0j4yWFHGZyePeh/C3bCPIlfRjx6pytAG0UFp3XJsL470+tZtOzixwF5iyW
	p9f57uUcNYEr87uo6WRNMBN0JJAAc15MhyjdcE1TUlgOGkCiX17Z0L4=
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr378026305e9.28.1798558059381;
        Tue, 29 Dec 2026 07:27:39 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:38 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:21 +0100
Subject: [PATCH 1/4] ASoC: mediatek: mt8188-mt6359: drop SOF links when
 there is no ADSP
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
Message-Id: <20261229-mtkaudio-v1-1-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
In-Reply-To: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=1381;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=FGM291YKTUC4/p6ala86yCQ74yKRS0UypsUqZpKPHAk=;
 b=8vpE0oayZfK2pFOZ4tFLOw/e5bzcdrAjBuuhNYZtESVUSj7taxZCQ4F7p87W6KAiJGdvwJswk
 3vhxR7XiataAfkJzGXFitOmVjqoQucjyq4nXXyMBLHeUERKgJsUqVuR
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

The "mediatek,adsp" property is optional. Before the driver moved to
mtk_soundcard_common_probe(), the card was limited to the regular DAI
links when that property was absent. The conversion lost this, so the
AFE_SOF_* back ends are now always registered.

Their CPU DAIs (SOF_DL2, SOF_DL3, ...) only exist once the SOF driver
has booted the DSP. A board which does not use the DSP therefore depends
on SOF anyway, and its sound card never shows up if SOF is not built or
its firmware is missing.

Restore the previous behaviour.

Fixes: aad45b8aa973 ("ASoC: mediatek: mt8188: Migrate to mtk_soundcard_common_probe")
Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 sound/soc/mediatek/mt8188/mt8188-mt6359.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
index f07aeb637108..0406e3bcaa40 100644
--- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
+++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
@@ -1336,6 +1336,9 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 	if (legacy)
 		return -EINVAL;
 
+	if (!soc_card_data->sof_priv)
+		card->num_links = DAI_LINK_REGULAR_NUM;
+
 	for_each_card_prelinks(card, i, dai_link) {
 		if (strcmp(dai_link->name, "DPTX_BE") == 0) {
 			if (dai_link->num_codecs &&

-- 
2.43.0

