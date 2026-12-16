Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436066;
	b=0XJYgxaPJAiDDxzwfz97mlpW3IBKefNPhG72hbP93dbi21PhBREmO+4Dth3TU22NaRQk
	 FVJUckc2wDjc9k3wTj4CxLKtcwGBO15bWZ5JfD/6fDs1P4tw8KZqh7ZO0lzbY1b5mCFl0
	 mirolX1LcwTdNKoDwBJYWnbWMzGv5CmmoMxRHhAq66ZNTHH3TPgWgasYTVzQRRU685C5X
	 witBXQy6lyVRZCyrFVKmneEyQtnvIi3K0jUKAMw4cW/a4ynAJeAWmT2wNQnXj971sZ3tX
	 mNeBBjGw7xWPAAcy5I2Qj2kPCcyS8lKCfKwSFrg4TrG0tjgicaQANY5/HC6kBoXjQ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=;
	b=Jhjs98nFpdZ7wQmLp4Ko8mJ5HBTAPLw31CKZSXHsFAIkVk2AJqU6Qw1UF50byHOdHLpO
	 kg8zW5UfJS5OvG+0PsbXTi2otf37ggRtQ6H/lhgWvVoq5bya4kat08bWIu5gj6ZPjOKdb
	 8F+5R+jWM0L/M7y/tAsSUZMYzcMrxiXx6ESE3RJcWLUlEogzCHQmO8EBMu6pVzDey3sd6
	 BIyi5mVQn4diNP2TrvgT/87fInqiridB2agubECD1MG+2+SFCCSDJ+NNzTb5y/iHXXYMu
	 zb0otQiyEGrgtxg4Q5Lmu8+VeJO3HDHbPYdCToS/ZJrBeYk9VkgpiCpZ55Cxoh9qvgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ORfFYvUV;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABA7606A334
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ABA7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ORfFYvUV
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a32576da88so1410453f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436064; x=1798040864; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=;
        b=ORfFYvUVkTXp8/zsS91zQDvpFnqjDnqZHC1CYJ1RfwkViffSeNbwvEGJ/K1hGuqUKr
         n4qEM5VrnXRj50rT5pnBiwHVNgttw+oeN9t8f9UMrifOJaDcx/SXO385g3ap+AF1XDZI
         iA0UzK9ZtNcEO5a+klyM/q8v3hdatjm1CmSqILQ7GsvYp5eD1+1m/dIn71KqhsGdPJwm
         ty6yoI6yQp0pHnvzgU/xm22to/6dm+kHO5bfCRIpLeceh/cyZrZlvE2H98mEwp+Q7oYq
         EmxIgEBT5wmRN/XJjiZVJFgJU303vNZ50Y9LftvqJ9X0xOmKbFseYl5CGcWe5pxYOi6p
         FGsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436064; x=1798040864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=;
        b=j7ASgqooEFknm76ZxuaxbwCmeNyS14Aru9UlQ7IQY/Tcllj+LMv0+BMUTeUyITR8ws
         /BGscrwZLN/urBLHZILww4cq0OkUbAn+sGWh5H4KojzpDV4tGEupsgp9yDAxJrDNwVX7
         bdU30qZ/2smUQwVmhruhusfyrZQV72lijoNkkqQkwsx4PbVkCTZQ7yzpVp+eLQmEyz3W
         jFARoh7sEdOiboGYln/CeElgFlgQOR58gudg4O9U1zuHLw6oRCbVLwEaupOklkOcFy5m
         bH1mMfWW7n842jYKVGBYsKpwL8yrEeP1Jwrj3npQG7N6u1Jlh/cpGE7Vkj67vMVDZHO9
         kOtg==
X-Forwarded-Encrypted: i=1; AL+hErFeZhOpmQmm9fOii9lg1M6ZqkEJPf5PtOsjV3O6/Qu/+AqFhUVZO9zjmTFEvHordSFe+Lgj1Crf9wHnGFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqK7H8KuoK0quouDEws6uuVt1A5s0cxzRpKSam1cExBcFDhlnJ
	c0XDmn/fXwuUXmmJ56X4hPoOtWhodAgwU3XbrzS8knKIg6605dCWIfyRYbHleq8EfQ0=
X-Gm-Gg: AZFdTZc/XVS+76y2WQYlKpo3pekInngP8BJ4XjVxsYkoeBlm2J0lEmyFNVJnZ7JBO8v
	FqOnxQ6dHFrlU7RKu8JNfHDpaARNuUPoIOSRD6jy1B0/PKs4ffAVdg9RXEssdB1M0eGOAzJ6z50
	XzbLAxCmQVPh9s9Yjr0/nWqMi/rMpsF9K+TgmxqgvoyX94uifALllX0vgoMXxvcO/FVaTaJ/tRs
	Ymh61EKQwRsXaoBLH5LgABRGK912tyWNa6/fzr6te/wiqEJZProOexalqH7B0BY+Dj3Wo9WSi5s
	iUSljX2d9pXVFBtgJpZ9ZLefJ7n1uUH9MqkEMpwas8g0DXv06GXnA9ndd5hLTQSWgzcFAgGdQpY
	Gs7aZH0pLaGiS9aHy9N220qe8I+GF9hFxWN4+ffrwCwlq15GDomRqbrTWGCPHC/3SVx9ru65ZvP
	jmGf4poRCmapx/0PMIczWmcbJMCeFzaCPYF9x0gB2CnQg7dP6GXPLnXgkBkPe9PMKwlHFHIAzg8
	LRzLHVmk6J/pT7m2iUDIXkoBhPuAsBtA5QbsGQ08iCyaW3W7SqtfxYjtY1KOj3wAdF9Qyxw5cMc
	ZmCBKNstg5RIEVyosMt2RW3oZ4uKHj5lJgP7KieVNGQfYD3wVOqtAxrKCGUydNGwngI7DGCHEhx
	UioIsTUJhvNzgRLcFvjvmEgQ=
X-Received: by 2002:adf:e19a:0:b0:4e2:157d:9ec with SMTP id ffacd0b85a97d-4ea7d9938b5mr5036801f8f.43.1797436063830;
        Wed, 16 Dec 2026 07:47:43 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:43 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 15:47:38 +0000
Subject: [PATCH v3 1/3] dt-bindings: power: mt8196-gpufreq: Add
 #thermal-sensor-cells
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
Message-Id: <20261216-mtk-mfg-thermal-v3-1-46e033a34aa2@baylibre.com>
References: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
In-Reply-To: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>, 
 Moudy Ho <moudy.ho@mediatek.com>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0

From: Moudy Ho <moudy.ho@mediatek.com>

The gpufreq binding does not allow #thermal-sensor-cells, which a
thermal zone requires in the node it names as its sensor. A device
tree therefore cannot use the GPU temperature that the GPUEB reports
in a thermal zone without failing the schema check.

Allow the property, with no cells since the node provides one sensor.

Signed-off-by: Moudy Ho <moudy.ho@mediatek.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
index ba7f506dee9e..173a5a72ecfd 100644
--- a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
+++ b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
@@ -89,6 +89,9 @@ properties:
   "#power-domain-cells":
     const: 0
 
+  "#thermal-sensor-cells":
+    const: 0
+
   shader-present:
     type: object
 
@@ -133,6 +136,7 @@ examples:
         #clock-cells = <1>;
         #nvmem-cell-cells = <0>;
         #power-domain-cells = <0>;
+        #thermal-sensor-cells = <0>;
 
         shader-present {
         };

-- 
2.43.0

