Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620252;
	b=2j/x4UPJDkw7qM5uxm4AKJuQ7H5yaSIhbLtE4CB1YzPXg6w+f7hlhOeOUtgWGGU71Q5o
	 PCWH5jo8ujckUjZlH4CNYzOjWnskMunMQ2Z7F8dF3SlaeeAjOaJJmKtpYY5J3eEA2BLtm
	 C+5xpx/bQ3b0QWDzLlL2JSFwFsd6X4aGcthyPXMDaR0L84qXGcrLI1RJ7EQ1v6HdZitk3
	 IYuIaZjjQqF1Mcu5WxH/iakaY7l9vxE5PL3poEzgUqRun+Kn9Z2Lkr+o1rmGsTlCRDjg+
	 zQXW02xpjfWSENJeZC6E62FDKq/PTPLM+9UUoyh7+SrKKJfGx8Q8JvqRh037SY6aP9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
	b=WXkTVxC62Ldjyj3OXvdXr2FcehKqQS03yNUdmHuG+k4KYpFmtVQWsCxzcUFXG7BozTPs
	 m6mLb25hrTJ4ssecpbTFb4keEUINR01TnKV26kBqKUVVpYkmX6SGapwDCmL5D2SdvGX6U
	 dXcuzmsyRx8KAzpheB+AeyD7nLKN6vys3HOPvtm3+YE/xlfqu3esJR9yF8xMnvsLziMTr
	 HGRSaVMnU70oDwzmaDyK7F9jJeg1TD0Cx6TCWW5EukqZjEyUAt007UVjw8rTTt9dqJNUw
	 U7DSIpIMU6W5PF7vjle7fCkeZVfFjZELia1brBMWmErSbV2SZRlPH2mIqM/HlOzuFpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJwcLhia;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73799606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73799606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJwcLhia
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso49159045e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620251; x=1799225051; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=CJwcLhia17UvnZcx6aBUKv5fIYQGumEx7ix6jvr+5MV7LgPL/GRvDGf2rKW7iSVjf+
         d3+uh24Je+rrUKscNVt1Ckisy3/uL67nIKBdyLbPW8n4XL2/CkEqlGfEIOAQ7dk7TdDX
         7DjwsQtyHhTlkLsRXV2gx38q/k/SZzh7WOoPQJVVY/MQLeGFG2wsBqGgcROKtd+ebv5d
         cE49z4bdXliEC1dIqs6uP3PhSxNxtByq/D5vL7MW4oYDz4IZ/vlkk8S/U3BJb9ooW5bJ
         CFiiFZHRTTITAAI91g57NDDX25tF9+LXbiuluM602VpTQw/K3Y5yq7/fKe8ip6q7OcSZ
         fm+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620251; x=1799225051;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=zx81Y2IUgNcUBVwM44woe4ALhWfIxJoReUnUwIeU1iY0HkXUzXVAI0vI1b3j+27cod
         4ZXQ/eSkl7HZxyP67HkF/Y45GRAH0uOnhWDWR6Y0zjq4SV0jiULcikCV7Ju74icM9K9f
         I5NFg9NFJPsuLYT+zB3oQw9JN2mG/lisiyWPY/Tk5jUjcc65pFs4Qxt3CJBCB/3VRGG9
         F1DHaAuh7PrteAUcPzCpTh7iBU6GSpcJT3iZMnTvZK9bNdK5fZOnNqPHUXzScfmvAKnN
         eQ9vOX41dN2ysjbCsSBBjrGDf+JAkv+GWRUu7NZLxq1VqIWF5t5C9PZK2SfPMgptX/Wx
         bhEQ==
X-Forwarded-Encrypted: i=1; AL+hErFPBlagoFCb+u4WG6VZ46bDmpCab00HDbJgIajYXQn/2p45xe2YYadVn1f9umSObp/eE0+hZv2kVCTltHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGosc7q7URgNhtXpHD5zmd40pS2xFRfFNiWjXcrLEcxhPjoQPuJ
	BFrpB2+D+Bx9it0u8hw1dLC2dBHS4YWzi13OqrtibMe9VzzNZxkN1aPt
X-Gm-Gg: AZFdTZfAPNF3GZkWFGOGLvOJNirKsqCTVfTvzGGwENtKRRRL+O0Qjp4RDSmN0wfPEtx
	Ry5pzUoqHc4He6QXNexsn0vpXbZHE+rdzNUMY0fcVIovk67OFjcrUKuoPcEnfeOwnqS/di4iOGU
	NAnGE0r2Wr4nZp3qyoV7XNPbLp/p8lX4LwvEKGXShjyV9QrjRjSEdVLKv78LNRpQRf0ffABOr7o
	valpH3e4EdVrl4xVc3YjQuLAos763Q5fUqi0WlVm4J3reyS6DFVxS1+1TUShiDNvFuSlrKmSVuY
	GsElGs0OPAKMBSx4o/76FGyZoSxT0WjtyIAjoSI0UYcV3Q3RGYlJCR2kin1acxJWjuJvzAjUUHO
	INjW21hpYMshXtF3jDqShV7pQk7rR9oywhJ2ZFKUhdi+nFKpdJexu48A3oxQBuS1Jxf3aCPoHeM
	G6msBXQFA1nTSwlvnnHRU02Bylho/tT1fiYpSETBNZuiOiFEUOA49J0VSMdcOqwMG+Dyy55qvgG
	pnlOg4UHtjA9Z4JSgytgpPIJpxnMzWYPBEUAYdkYHm82i72xB6O6SywHSnZCaEYCkWj57XE4fOJ
	BjUWT8xPHgVt3bpwa7ZG6q3BMC+yz9M36PeBk79UiAi6E7KWOPKM3Q==
X-Received: by 2002:a05:600c:46cd:b0:4bd:d4b0:c688 with SMTP id 5b1f17b1804b1-4bdd4b0c6e3mr464689045e9.8.1798620250835;
        Wed, 30 Dec 2026 00:44:10 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:5f3f:9d9e:f00:5c36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm693728185e9.7.2026.12.30.00.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:44:10 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Wed, 30 Dec 2026 09:44:04 +0100
Subject: [PATCH v2 1/3] ASoC: dt-bindings: mediatek,mt8188-mt6359: add
 WM8962 sound card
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
Message-Id: <20261230-mtkaudio-v2-1-ebe7539ac293@gmail.com>
References: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
In-Reply-To: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620249; l=1117;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=KsOCGNB90cUPFZjCNjwE3Go7gSXUGjCiCDklkTgVqjE=;
 b=aGs+wLG1P9+0vQTirJslXFrdF+tz02F8OS45Iog6+OWkySVgylr32he1ggnY2I3M8iYceMIqr
 0piszllzf80BAmp/J86H9cgKSpiZrSydliFOMWhHswMBIDJYPJrs/MU
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

Add the "mediatek,mt8188-wm8962" compatible for MT8188 family boards
which use a Wolfson WM8962 codec over I2S, such as the Tungsten510 and
Tungsten700 SMARC modules.

A separate compatible is needed as the machine driver has to expose a
different set of card controls for this codec.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
index 539de75eb20d..9e1da39dd03c 100644
--- a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
@@ -20,6 +20,7 @@ properties:
           - mediatek,mt8188-mt6359-evb
           - mediatek,mt8188-nau8825
           - mediatek,mt8188-rt5682s
+          - mediatek,mt8188-wm8962
       - items:
           - const: mediatek,mt8390-mt6359-evk
           - const: mediatek,mt8188-mt6359-evb

-- 
2.43.0

