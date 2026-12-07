Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658393;
	b=1CX7uhnucObihFToaHbepGd5T1Fc419SzQqWUUXAl0kwaqvPNXCUYufginFWwJBuWohq
	 F1oROF8HP1op73xQy1R3pxfjg/8S1ZRwlpVnol7p7rCH2v/DvV5ZBaPinEoLz+alzXOFX
	 dbYoPCTvW6n6M5sHQT+WUdOrSqBzUStF13j2z4cXDbWXuqOyzl6uGAxqMhVr8zFOCTiwf
	 zvm6JggMND+vFPHHS11s4ipUzy3RX2RZVvOdJqF5CERtRB23yZbN/hXB6crIl4gw1knF2
	 hqN5iXjjIX9sdexK+Qmv3W91zSXuBdW64JOwMBxAuV2UApgyZWzc1bKmNHFkC5ti3OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
	b=o7Ww8HhpQsOOjwOCNVHNUrgMNW/axC3wKkA/v+ZIZ1zqYe3zH6TVJo43nvdwqy9lN6SA
	 DY2PKEIq8XIg8P6PkYskzUl8vVe4LVBcbUSMqqsJINXsT4YbGEt2uzFcnNJKd1vnaC8Wr
	 /rO6NvGVNQwOefHwmDxJl23FjTOBulv0mU8g+mQ4LtI7Z+iJKzaiV6xLnXGKMgzXmi0m+
	 rVwEc+zXfCVnBDZvVheA2+hdhx+TE0PosVEhfzWeZi4Ne/vVLllnCLWseg5XLq4sXn4kG
	 orr7kCb/dlK0twJpN9OEx4Fx9u+YUH1KOU0Ig/PzO796e5UNtdG3/VOxH3ojKt1ipJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mQxM+R0R;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EFB606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6EFB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mQxM+R0R
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so24211725e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796658391; x=1797263191; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=mQxM+R0RTFLUXXEoAUHlxaIkD6skvUMBuBLc+sTXNoJB+2wizoc1pv3L4tIrmn3A/f
         hGxJ6yNwKKwMJnKOofRJapto/K/5GebvZes425dhuc5srxbZMJgaVueWa7zQPJWzeWnY
         uUm/qv2X4K3QDgIRsBvTEMrCPw06G9cG0G0db+142rPnXOdmyZ6TdtjzuSnvYXviuaMe
         ysA5UpQOMDYTPayhbDP2dhWHc18cF6XjNT+x0/i3RbhBbcM2LTq5SM3IU1qbuW+0sVhi
         msf1dAayv7AmmJX606ouzkpIOZ+EZxJMb8/2XLCT070TCBvbcZhWwTMPzMsS9GQsjtKu
         CQxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658391; x=1797263191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=hiH+IFhmjurQgMjTB/yfJrZLZfPZulHINLUNHb0NxxNRUjTxCet08+9NVy6tWJQET4
         gfKx61jgwWPBskthS3MC/TtSmjXiXRumBZqeI8rdtCWKo3qcleIJt+tKNVPcfyaD0rlS
         Az2XLN/AAjq5v99jTCGMmL9dJHXyLG/h79ETUz0guP2bMDb6PPcvi+H7v8pR0I1UFJOQ
         WhndxTOdGS4GHdPjnEeDDTNn55OPY3jOu0wzS3iHkdlzB6Akyfg7gB0fyXGuxWv0a5vO
         72UW8NUPjIpTV8sMjHbo34JCCFEIvDbQOdeL1W9Tj60fiBHePAn5o9y0GMIomSI2a1cu
         JGvw==
X-Forwarded-Encrypted: i=1; AL+hErFcbAH8dj9MNNdmB+eSSFlguRh33r2juaS4thKRqmpbTwkVNgWjKuuDzPhREz1ph+RJ5SttWoIc50QMi6M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/utC+F3BlVjQRE70/LTAs+VH34OF1r3x3uig1eeZgTGN3cna9t
	IVv4nyoX7fchrx53YO6vCtZDXIu3KW0XKFf5YNWevxx+fg47CJXd1FucJJ4HHNpR2D4=
X-Gm-Gg: AZFdTZc7MgJa6Do8W47YtZItY6EGEktQ7n4Go/5q8p58CkXsQzKweppWYE6r+FBPzi4
	QGLtUGqRAxfE4euqv5/6FZd7sEGfF4OJZK/UOj8i0aDqnUaF/7Azzw9ha8iRTaxnPsGfLTifdhT
	dR5LiIiXGk9XT+AGanOaIGc18IM+w25PDj6WLj4YWH1fPgGUTgCDXjZcFK+g7JiuHLkl79EzfZ8
	ikyI7qxXKVJQyiX3xMBZ86NtJvC0/6wZPj8eiReGIDaWZbYRItBUJpw91/mabNqESWbwnhGiTaK
	iLtvuVOzdxZn+eh20swRN+hYhzRpaguAwTVKp5ekcvpsrodmdywKS4PCWmp+GQxZSH05FJd0hsm
	Pzm//ve1b8IQE0CvYPDpcsJMzlpYx7fF9hzUZ4Z/serTi91W6GntDntwwpZFR38Xh20jAdJa6bj
	a/CUV89nLoZ6PLDgviH+TXpJPkMxIFLZ7kNXuhl0bThcgvM9Py3VviH1Xapsd/Ah82sbgvaLgKb
	Rn1My9noKF2c2S0RHhPkjkWmStBaUaqYZd/Xo5kcME1CY0s/1cqMt5v3CYB379NjzWXqewcTRGK
	jVO7pYlpLDDrrdIAS4Ru03uIKnYwpHITb2ZN7NF3Rnuj3fH5MhJUPxzTda7LUmz6MqNhr57unEW
	Vsw==
X-Received: by 2002:a05:600c:c08b:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bbeb8d1104mr160174325e9.18.1796658391155;
        Mon, 07 Dec 2026 07:46:31 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm306915845e9.11.2026.12.07.07.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:46:30 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 07 Dec 2026 15:46:20 +0000
Subject: [PATCH v2 1/3] dt-bindings: power: mt8196-gpufreq: Add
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
Message-Id: <20261207-mtk-mfg-thermal-v2-1-794816882aa8@baylibre.com>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
In-Reply-To: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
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
 Moudy Ho <moudy.ho@mediatek.com>
X-Mailer: b4 0.16.0

From: Moudy Ho <moudy.ho@mediatek.com>

The gpufreq binding does not allow #thermal-sensor-cells, which a
thermal zone requires in the node it names as its sensor. A device
tree therefore cannot use the GPU temperature that the GPUEB reports
in a thermal zone without failing the schema check.

Allow the property, with no cells since the node provides one sensor.

Signed-off-by: Moudy Ho <moudy.ho@mediatek.com>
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

