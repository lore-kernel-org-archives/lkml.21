Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558062;
	b=E+KVHJdbkpJzxZeqWYaQ7PwqO7889AxylSls2I0DxC8ib69u50yqyVQd7EVZJ8G9nirQ
	 kRIToPrHPGKqglBox93RTNSAYsNc4eYE8NBC1Q34LoGy//dfqs6wW4y/jIGxzjws4KnAE
	 Iv/hQ1SfrWxsgXhbYk0AwXHK4o/LLp5ella9qiqzlIO5GApXtT+CltbcAsDQLacHlSyY4
	 py3rzAiG88sQAzStJdYwS00vO6lSUSDxQ2y5rb2HVK6qFwrv+kPeUlH/bKfz5t600R2N8
	 hQLwQAF4Cl0gc8b4FJXri7o/OCvGxpiE+V4N75bO1nhD1g+aYFB+ebiBqgRC9mTsWIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
	b=kRpFV9Uy2HfWC4FMeTBdLOf3rovQI/ToPxd1SOmyjOBhTC+kghPCt084gBwfUhmUYPtU
	 wIuRwjkkrpkrXehOxAtW2IN469/IBhoKNWkmT4DirdmNHesPaauLre2rZPuV0lxpMxSF1
	 QgFxO8xLqTk/Bzw+VGxdPxftUWe931fW0pScKAw3MMDu3+NbdQmzOIyrOJICIAoOak5/H
	 4+9Zucyi2Q1OesbBxHdLV33P8Brkw+J08sMo0pAfdaBA6rFWpeEccTJPKQ0eWqoKgiPiD
	 WDAo2J9sftBKHvHyvm64tEeYPfatZpArIgqz9XIBa4fsHW3WzTkwj1TMIQKZ+xoOH2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myXyN66s;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84B8606A692
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B84B8606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myXyN66s
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so4080635e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558060; x=1799162860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=myXyN66ssB51t3GZ02jnh9qg+cp4kV866XBZ5bX47asTAH5FSHbA9AT1AwLm4woNVK
         4ikXhw5QYoCutMVec1GjrFpQmqm3RQD8PithdTdUAmrVYFPELkWZ8MyfvmC+5OGhfv9Q
         Ckx7ZqtKn0QMEQbjfQeEjds34PvCo7iEMOPa29F5uzyY/btWT7mOmHZabLRsv3t6NtBM
         UNYGkygN2zztYmYvAZa8/x9lyTTiuAS5tFj2xqZAJx5yB+dPQgSXWctY7KgFtWNFUA/C
         ICb4y6j/AxqS7aZXMYeP5bHn0NgzKCrnLeD570bcRZAjTF8WW38ZmpG+DalrlyY0ibit
         UD5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558060; x=1799162860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=hm64f3gPNN7nt+rhvi88I3y8nnKS5POlaSaJzoOHX0kB8BCMOgvmgFup0CM/ZfadDI
         9uMzys3KzK00EEVWGIwnIAoLDrReQlVgqDec+V8X26duabwEMa0TZIWRdRR3diL0nkCN
         CuJHTfXmDtdewwZMBv96nx26jm9gB3BlgmGMbemg0i9l0FZo3hMgug1FVgbXHN2YZ4Y5
         rE/cmbP+nbj6Of8b637EDNnqGis4WsnMhcV9CIYcufYyIHnDx85eAwBaozNscLTS6xlR
         ZGSKW/ITlf/qwg3Kyn8mB1lUbRDYK8Jeh38eqHw87OXdUXLWlv9sxULYVYpRq0Ajaz/N
         WgjQ==
X-Forwarded-Encrypted: i=1; AL+hErHbrcJHl6XDGgGBuixwv87CwwlYjvId0uK2VI37aO/pEZQpE7dTDH4QHw9uwtMa7QGkhjDgaM63iaLT5ag=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYH5d/htdswliEnb/XETg0rhimZOjoNznLOTOmZ1ZZupRCNoqp
	4WjNXbX9nL0GSS24KhQxCqJa9SHeve+iZFgFYeLpB1WM9DnYCEFQkgFt/ZYNQJZN
X-Gm-Gg: AZFdTZdWqTWWByVSKVU34m/UfObnHL5k/p9szTOJkQMr9OBKHUAcWdnk0i/lBdq0kSd
	1u3/kUoolslX4yTUZAJp2V9ol0GdHcMTNWaaSXh8moaCuezW2tfJgZQrdDM1BgLl0WTwjh3sl8o
	WMg2CKA7w3RnSf23vpxjK3LQ57GnwAJrBWj9LS57oh1gyQ1LL1Y4/uuX1dvAvpKvU3Qv771vIIV
	jZKr/koW122kxbVMwrI+pxHOpfszofRpnC5/pZnm6E+2TVm6dIf2SkUojH3ttdPnvVjWCWxfMAN
	T5dGYPP+cr4/U6vtIapqPLciVTlb/nsnq9+ITGp2U9qVi3upVP3a7kpEfFiw/tUNyRyvxPo192f
	ccF5qNjq2ysRC9sVH3hHGZbywONhqokFElINUihGhEVQtcUFLDFuU0HJ9/58YO04ArebsAZKqXC
	WByQ+j0xHd83ziwu6li8AuexIPqjNmi9bs7C9iUR89gwlxavoSsqKu2JYH1KgWRzz6erLr0/ShC
	E1IQUyDlcCNCWNeqG/7vFKZ/Ty4Mv67T466NAuO/Srk0Iwe6zppLjl6P3awKOXK/mLv9fFXHjMs
	tMrubgiLRsE0UeDdDsNDg7sKXCazGYNl0hBA+ymDfqbxkdGblS1E70Y=
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr379426035e9.3.1798558060154;
        Tue, 29 Dec 2026 07:27:40 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:39 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:22 +0100
Subject: [PATCH 2/4] ASoC: dt-bindings: mediatek,mt8188-mt6359: add WM8962
 sound card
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
Message-Id: <20261229-mtkaudio-v1-2-07b0e52667f0@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=1117;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=KsOCGNB90cUPFZjCNjwE3Go7gSXUGjCiCDklkTgVqjE=;
 b=zviIjP5RUiTPN8oxiMMwMwouPiUH6ERORVYCnj0XwoIdsFGj9b7k1qmlfE7tAlhk0FkT/9QKu
 TaRsrmfCkiUCEbLNqbZk0XyriB8kAfKN/ziPsl5gm7QNB6AtVPNIvU9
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

