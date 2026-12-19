Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695821;
	b=zUysoqefzfLezc7IJw66G9nl04xbqMD95XSqi8/GjJObV9PS1JtyAbo6Aa5JqgRSbaAy
	 ZKFIIMXs3huH4wi2eByx89Pv75SyiMNzIvRLELGoZriQJcCVFvs9fFtGU7qbqli7rrLK+
	 bvA58OMCBM9+4P+czSBrtrdhpgj79csDNrGrlvcXEyqMcF1e0jD+XnJ3P2VICm0AfnIhn
	 +LFpuM7w4C/1aDn1aqUPguuLCtVE+qIEMIN/knpMPZ/ecq6P5IzJ6soSMTQy40ijm3oz7
	 X2wwRZ3s9r85s22iY/NrYE87DlzKUvvXqPX4yyXcuC3t+5bZUB6fbv8pqpIh+Na9biw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7bK6XBFz3prwmSthn2pvCUMb7FvbCqsuibA1u7f1xy4=;
	b=uarYMFBKuY5ujDIJEVCjGoQ3j4EG8FI1hdpZ1cDXPTD+9HBiQ9bFZsM+WiyzTYBzh4eH
	 KBp0i1vzayZtZCm5+dOY2aHJShuga0/+JLvPi64+ZtCLrVpjU0+wVaUqse/hws1yjGdN1
	 nXsRaZYf22tHdo33Ny7eSJBKxvF1O53ZOflaj8/MgeyHhErZDuMIAw+zCYQc+vRNVIQiW
	 BhZDsuS5UTaHprKJ6oozyArJToH0zUwetJuNm1X0f0v6KgpIWgHfA9e/D80/hpPXY+Rpi
	 xQrDcgIIS2GhwvSUfPF7ot8OXba+iz+H3c/aIskwQvEQWJjH7Vfe53cKdcVf+qqC3hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdGiCAKz;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5CB606A33F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5CB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdGiCAKz
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso3512365e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695819; x=1798300619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7bK6XBFz3prwmSthn2pvCUMb7FvbCqsuibA1u7f1xy4=;
        b=SdGiCAKzCYmZ842cMdjsSrAXGQgO+BdfriiEVQyb4xQr0KYwRkUNUBWoj+3sdQLSIw
         Vc61W/ay2IZ+tIMELJSgmAJNbG8ksp7rU2+TrxC1IxWVQ4f7YT9yVIODiGuZSiFNGmg4
         f88yLdE3hJpZex80zugHngbCGzWBKOXy63X1KzWmarHbUbvhLFyOTAtQUbqE/994LyDS
         ZxmzXjibPMEqAjzVxlURNm/nmwC1YyE+IrDVk5QLdR+5fsZGdr7JI4Ds/XLgqAdEqQDz
         8QM4fUL5qc6Qifb6RfVNZu6F/IoRoGmL+MtUxM75zxWxBnemfgakXb54jYTy73s3l8wc
         7xkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695819; x=1798300619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7bK6XBFz3prwmSthn2pvCUMb7FvbCqsuibA1u7f1xy4=;
        b=xgvrKAdIFCLJ51u1BFzmqpOb7abONCAwEpzP1+wt/40CB/6Cx6Qfg2KxeObEm+yKYb
         oGUsjQF104MeviCQ+j1W1kb+BcK/agXaC3MMpM1esHIsWAjBA5fUHKa53679AYegpELP
         5p7Fg6ALpj17ButAVzFi0JJtvYTuHATL5M4r7ELFkFgi9iXkSwgBb8SfTVdag6gC4Hvo
         Dt0y5nKM0C8FQf7KRdo8lP6VTzbyI04t3EoKjHcg9RXCD4ZAOvn1CxtPjBhggEn07Flh
         5TiazWYGZao4yNUIXhsooeZmXtCgqGiTe7tkzneEgIi462kgXi5lRrHflYIgiCBY/WGu
         ey/w==
X-Forwarded-Encrypted: i=1; AL+hErHsiI2UjeHDirPPjNNl88Wf2Ik40BFmQ9CqKBZbb0i8HxSjQRr60+7LEOS+iQMsqChOZwyBbxgf7p/YYTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEYhe5hQh4UgdCYH8kK/acvydzZlqII4iEXF34++Ov5wvTuQps
	1lj1y72g4RcVy3cJyAl4oLgYFZS9sd4n4cY7tsWRvlJ9q6iI+KmAuEUE
X-Gm-Gg: AZFdTZfSa5Qj2y55GqMCi7YxxHUtrbR70DKh8v0RTZfUA8In+iem9vQR2GIS98Bw+QO
	WFnqXHPGLGS8rzFZXUW/URVMPoDKgMKTWp6GtjCXxdwss4q6cSCyd53zMRPc/0jytMFDyoHvej8
	6IVWqLMc9smdMVRWM/5EnVk6WqAorPCbYWd6EgAiEUv+RnkPd5do7tnr+EEvhzH7fPEV7hM4QeJ
	8JteSGQXU8ZG/tQjYAzvRwZMlm6K8v0s0IsUTNhGa3fCG3fqF/wSN8DGldAodGWPKGpQw0UKKPP
	iug4T9uaXgGrk7P8dvK8tXq6MHdocgUpke2ddkvp2gZDZXT1H6d2yzvNL8yk/YeCXf2wLSbiLbc
	SVY+MAWtj1sXh1FUe/9eGwI9mrLvVBBpcc1ZqnbCJxShJpNM4Q/k7DEt9W0q0trNVl/XAsBi6iL
	Pd2CXSaiTju5mccwImOLn4ybA7dDSgXD9/khIYSJ2o+DqTPfLi+FgnISpJ/bVFYYVS/jOUuv+kb
	je21LBUJe3f8nuckn7PYHnD38+LDNWAScS1pX5c6vsvxO61pSOdCP/lhLZsQlwF1gm5/yrV5Kov
	8I8QUW6UjZdq2qyBhK62jE561cabe2OXZZNqZw/P0vqwHCpnbDwaDOZc4tnefE14I7Y=
X-Received: by 2002:a05:600c:8a18:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdb27346aamr25116195e9.1.1797695818893;
        Sat, 19 Dec 2026 07:56:58 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:56:57 -0800 (PST)
From: Owen O'Hehir <oo.hehir@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>,
	Kevin Hilman <khilman@baylibre.com>
Subject: [PATCH v4 1/4] dt-bindings: rtc: Add StarFive JH7110 RTC
Date: Sat, 19 Dec 2026 15:56:51 +0000
Message-ID: <20261219155654.97927-2-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219155654.97927-1-oo.hehir@gmail.com>
References: <20261219155654.97927-1-oo.hehir@gmail.com>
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

Describe the RTC in the always-on domain of the StarFive JH7110 SoC.

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Hal Feng <hal.feng@starfivetech.com>
---
 .../bindings/rtc/starfive,jh7110-rtc.yaml     | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml

diff --git a/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml b/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
new file mode 100644
index 0000000000..ec69203f46
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
@@ -0,0 +1,86 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rtc/starfive,jh7110-rtc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: StarFive JH7110 Real Time Clock
+
+maintainers:
+  - Hal Feng <hal.feng@starfivetech.com>
+  - Owen O'Hehir <oo.hehir@gmail.com>
+
+description:
+  The RTC in the always-on domain of the StarFive JH7110 SoC. It counts BCD
+  time and date from a 32.768 kHz clock and has an alarm, a frequency offset
+  adjustment and millisecond and one-second pulse outputs.
+
+allOf:
+  - $ref: rtc.yaml#
+
+properties:
+  compatible:
+    const: starfive,jh7110-rtc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: Millisecond pulse
+      - description: One-second pulse
+      - description: Alarm and calibration events
+
+  interrupt-names:
+    items:
+      - const: ms-pulse
+      - const: sec-pulse
+      - const: rtc
+
+  clocks:
+    items:
+      - description: APB bus clock
+      - description: Calibration reference clock
+      - description: 32.768 kHz counter clock
+
+  clock-names:
+    items:
+      - const: apb
+      - const: cal
+      - const: 32k
+
+  resets:
+    items:
+      - description: 32.768 kHz counter domain reset
+      - description: APB bus reset
+      - description: Calibration reset
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - clocks
+  - clock-names
+  - resets
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/starfive,jh7110-crg.h>
+    #include <dt-bindings/reset/starfive,jh7110-crg.h>
+
+    rtc@17040000 {
+        compatible = "starfive,jh7110-rtc";
+        reg = <0x17040000 0x10000>;
+        interrupts = <10>, <11>, <12>;
+        interrupt-names = "ms-pulse", "sec-pulse", "rtc";
+        clocks = <&aoncrg JH7110_AONCLK_RTC_APB>,
+                 <&aoncrg JH7110_AONCLK_RTC_CAL>,
+                 <&aoncrg JH7110_AONCLK_RTC_32K>;
+        clock-names = "apb", "cal", "32k";
+        resets = <&aoncrg JH7110_AONRST_RTC_32K>,
+                 <&aoncrg JH7110_AONRST_RTC_APB>,
+                 <&aoncrg JH7110_AONRST_RTC_CAL>;
+    };
-- 
2.43.0

