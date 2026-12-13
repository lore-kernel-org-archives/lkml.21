Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189464;
	b=MjRfWQ4ftngiIRTlSGE1uiJFyj38IrvaALHeb5LrW5Gzs9TEYv94z8XcXccQzUJmmtf0
	 XLF2qaU08cBjEH+8BjDn54h0Gc1l1bbEvuMB2QzT6BtDpo0SeMJnylAqggo5Bdsyf+QGY
	 OjgHIBBkF0EEP3MvOAvShtr+GS5F/eI9cU94Es4O0MN9v8okk/BSxT/4iKouMk6ozaeBo
	 TkP5rAEjbRNhysRv4ewI8H2BMGi9oZZBJCkeFT9VYsHjZWWndPs70C/kaC+pYwavvXKGn
	 n7ohl9VgpJXIJZx5iwvn85kfOUbqaHCIv3ZLB6fIwABqOIOuho7mR6UbpmlRIqg16Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=rICDKqhIv8o1CeF060U3KxkSf4Rfbtpq5vFTFt7j6qE=;
	b=Rs8Fr+UZXoAhbHIyhVEEK43HUQkzzoO6sT2UvWhv/PvoVIKADDRtt520qXaKstsn+8jz
	 wnNZu/2xdmYaTbZ4lmCIGYrAiNa8RgYZiwjDgqIn/0YBQdEoDVmrM92SK+rXMhFx2vd+E
	 CmcWjwwnA6J/K6WnWjPdgUZ07jZsE5t6590ozLSZyn7ZgRzYY6WVptcCSyP/LghKaiBOo
	 O/Nu9evdvev0leaZWumvGT0FwOtbjqa0v2vLhB9oRCaizR7pGxU/suhy6kkJE1xoWg+Lc
	 2DR0T6gllapjKJBtNSbNisYiNbkcDFr2YkGrgKCXDxPxS0pl0ZUKWJ7yG3OWRlNnVUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TedRS8hM;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE2C606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE2C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TedRS8hM
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3875618ad88so191106eec.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189463; x=1797794263; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rICDKqhIv8o1CeF060U3KxkSf4Rfbtpq5vFTFt7j6qE=;
        b=TedRS8hMQTlBkiw8+kFBMT9sngQIB5R4Vh9OsVhUoO95kMY2OiEK9XYeutzt753B9h
         iBf1NGYDTAKro9wDStKDY5hw6R+DZMNOdjSshpYmt4Ys7JbfAKPSZ7vN7RImS6Q0WkeB
         SYcRSmE4rLr0B/vlFCdJU6S339I1yzSxQNqcjf224Xu2meUXpBQnBwR8kyqiipvIf+PN
         mtHm2LEy9UW0lNgmkaApZvoHXfpO5DUDdRDEp21xWo37wv6IAUStpTKz8KCJEfdaRKvq
         TezVxzw/QbOPAieXNTqATL1vyJ2B4kmP2nYO69ALcCJ0kRYK8Ra7GTSaKd/yNsLIqc60
         v/xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189463; x=1797794263;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rICDKqhIv8o1CeF060U3KxkSf4Rfbtpq5vFTFt7j6qE=;
        b=VsnI9Eiz0mlAEkIIJYTKe9elOG+iAcvP+SxSyNNmE2Iie8QD2SjWoE7szohA2E+G8I
         YuKuCU94jSCWXryWEVG1VbEUbyS3kpYd52ZufJm1eEAujr4ewNbOiei+vYyrZxQe98X6
         +f3P7zjaIUD2qmJ1wljr+NMFohtCyEoAtCVKsEJ0tcgfi7TR2DnVYzR5d/C6OnoCSr9c
         SBuxRCxc6fEYiBSVqj5BG47HQaPMUXcx26i3RbvPFIHkgb4VUwHiyXBn8P0kvrFYvTgl
         z8UtHE2/VVJsmdJHXOpWsOj1fkdrr5osZ5ppcTn5HXSIxhVVdu0VXZa+EMwWlbWRL0kJ
         5NQA==
X-Forwarded-Encrypted: i=1; AL+hErHX46N3nHLokg08hSLjoccQKWeySJXiCaR6qkGWYbu8vjQP1t+ZwBHCfsgAPxHREX++TzfwLCHrHci3qHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk3YdHicpLNa2xucoV/9NJDu/E/DkMfqt94nObvK3IkUxXVgL/
	H9WZc/bxk9Ic04YNgmyTMzEd0XvCZVBbEgSD/+uL6wUxZGbrgHOOU4Ic
X-Gm-Gg: AZFdTZe6nKi4t3bPCA2cvQm+l11CzckUhXj6OCyXl0WYMZ1iAKm3/ivKlcDaN0K8YNy
	ga/RUOpmURJDLwYnDhK1KeLpQ/lhQLNImhP8ANTQHM+W+xEC6nY7RRqNfuxwMo2M0zhmf4fDbqh
	yMq7ZJWMLAXsWA3jTYy8iCb7euGfobLxwNPZaX7fR1aYVZ8GfcQjjVqta/M+pltecz3yjEcUaKO
	EfQDQ7HL8tUH1+ctkkpxJTM1SMNk6N0/jJAus6xhl4TJZ2NxlzjaH09WJ0q44ZL5QR0UesMdXaL
	2TQXtIujLlHK/IpF7eFfOKCa8goU5b3JX8nUynGuCxlQdIG7yyA9rrpupGngLaWASCNro7nJG+4
	7tdY+l6D45ltYq5uQ4hdH0cpUrcajSsgaQgcG83Wut0zVFX3BV/sDrU8a7IYiS85m0c6jCsMj7G
	veX6I8epOCYxSHHLpyikgD/KHtiFiGALc55rp+xiThpoXFYyS3AuwWyTmCttX2i3PEAsuXMzQMp
	zDc2X8LyjuWVIuRwU1GmThmpd7yy5E6hG33w1Z69AkGb99ZYLd7gQBrRZnLJRJgrmWl3vgacgAe
	CiJzB1Dryf0LBcboP6/0OkmTt2qNXmHqXLKOu+UcbQ==
X-Received: by 2002:a05:693c:a7d6:10b0:38a:3c9:cd18 with SMTP id 5a478bee46e88-38a03c9d106mr4693981eec.1.1797189462945;
        Sun, 13 Dec 2026 11:17:42 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:17:42 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:47 +0530
Subject: [PATCH v3 6/9] dt-bindings: arm: omap: fix CompuLab SBC-T3517
 compatible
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
Message-Id: <20261214-ti-omap-dts-fix-v3-6-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=1587;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=d1LeYgrjn7SCfYbMlaXxAGzkjmtkWfJPrN+/8ordZVI=;
 b=J1vv2OMHN4tUaSHjy8yS5FWsEY/kuPpTKhJvsBH7HtMIhmCd41azVzUUs2q+RmuWpdQZj0mR7
 IthmnFpy4avDpQ6UYrRHWSVWmmft2tJ9gY6jXwPxbZVLnEERnuZHd7c
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

omap.yaml lists "compulab,omap3-sbc-t3517" as a plain AM35 board, but
omap3-sbc-t3517.dts uses "compulab,omap3-sbc-t3517",
"compulab,omap3-cm-t3517", "ti,am3517", "ti,omap3", so dtbs_check
fails on it.

Drop it from the AM35 list and give it its own entry with the CM-T3517
fallback, like the existing SBC-T335 entry.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index 0a6047f1f85b9..86c68f118c5a8 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -133,7 +133,6 @@ properties:
       - description: TI AM35 SoC based platforms
         items:
           - enum:
-              - compulab,omap3-sbc-t3517 # CompuLab SBC-T3517 with CM-T3517
               - compulab,omap3-cm-t3517
               - teejet,mt_ventoux
               - ti,am3517-craneboard     # TI AM3517 CraneBoard (TMDSEVM3517)
@@ -141,6 +140,14 @@ properties:
           - const: ti,am3517
           - const: ti,omap3
 
+      - description: Compulab board variants based on TI AM35
+        items:
+          - enum:
+              - compulab,omap3-sbc-t3517
+          - const: compulab,omap3-cm-t3517
+          - const: ti,am3517
+          - const: ti,omap3
+
       - description: TI AM33 based platform
         items:
           - enum:

-- 
2.56.1

