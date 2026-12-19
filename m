Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712357;
	b=YRkXppuMK5wpB9qhr5euzX+iQ4dfjswzIQfYG00NlmPsb3Yf2wRO/qRVkFZ92XFluYaz
	 2fKYQT5foVq2dyXIi+iEGTIYiPg3DJU26ek8sJk8Xz4VdBi+lJnI1206061jeNCJGSwxp
	 fMvJyvTg6unupGHr8tdbXDOgZC0rER8Sc4F8Y1mtIEMOCcRnlGBOrjGAJUnKG+zeZRfDc
	 cv/D9yzLgWb+ZeSECt+tbtrrkKZt6hLn8FIvp/yuYoTpckvI7w3BQPev3nLLMZcmhsI04
	 NgAAWuoXAB7zTcaHwOh2mdVw99ZYzl2sQ1X+qdeu2SyWH6i3NFq1UmAyVwWHX7AveYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=;
	b=TRtliD8bk0MzXrn6cIdpKhxSBwQxyuP/0BRup3UZ/yUpyr/u8hLURbO9t70amVqpHFFP
	 rIWjDMe7KT3IMMPhzSEd+Ni6xzG1VtMQd3QBt1Zm/8iLOK1dubAAM3jTgLysj3/KU80VT
	 ixlgzeA8qvxOcMfbp9IV3LD4XZjz6lYK383MOgtbM2xL4bePOs8WvGprVQo966LjfGyP4
	 X4F2wffzPrKhZ+wSJ4+ZvMJt9YOTERqFo1vzuSIUTB8fiSHkEL/UsXyGB0I7hBQ7gvvqk
	 qH4yhznvDnwJpcma11lgJe/mcGUctuJTeXg7ZoBrnF5kKswjp6XWLKxgFnNfdJ/JY2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epIZUygG;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4FB606A33E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A4FB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epIZUygG
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so25534975e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712355; x=1798317155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=;
        b=epIZUygGl5NZ3OSGsE53ZxXhXchlEXzyVgwngkYRLsXGdLqA+1aVS5rXvY+JVHKq+v
         NzwYtHq8wabQIQfglk4Oiv07/2gn2PT1AhrLTXDH7s1IpGuhXo/2guYksaIbTP50R1h2
         bCYwGc6mc9XpA90hIyS2blipsnrFRlD0xv6aTuu2MjZsCO02RyeT40f/FmcHj4j6cpuw
         Rp6fHn8WXwetNcR/llCbgc8MF8OT1Z70ILiA2tYIoR9pJYiQBjq/txPCbIfA3WVuylkW
         luzTJp4Xn+qYFZdn4KYxP7ODrYrfLN9aRCO4KqbTz0uEwI4SPxhxkdhe3h1cQGdEEzGN
         PW5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712355; x=1798317155;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=;
        b=cCLN6xfcCkmN1hIGdMnhXtPq10GsMdJrU9qJIGNxIPNLpl2Od+cFqI1LfH9NFn+jxv
         RJjJipZDNlnOO7VjKGx83CQlZsAaGc/XRRwbPb8Jrp8pUGLlAdj9R7yWdnhVd5/fiUqp
         jUnHs6YLUaTdb8N0zOdXRjkLVi/QMFRXP6XpaOlnrMl+Cn2N9UL16qJZpIZRI6IOSmq/
         oP2eytETz/1F2zHuZqDaMUWqoJ1sEPFiUkQ987iU6oJIcVD+M3uHU/qC3ubhTc6C7gtv
         AXUXzTCp2zs9Vn0BpyE5U41xW05Y8C2wmqG1R+Twyr5y9MEPq7tNDwdZWV18zYhmv1YO
         9vgg==
X-Forwarded-Encrypted: i=1; AL+hErF8TqLJLv4px4AaWSBzPRI6JhJGT5rChQ/0jxx+xD3kgndCQRgDjSc7l6KWT87cpDR0EfXd7GWqHDOV6MM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHK+dISr6nWSgIH7G8B4Sck8QXNUk5puBR9rNXtwLg0Y0Wr7lU0
	mdtW6mhzRtFyinc3JFmu/Ut5eLbkNhyKIjgBx1Rl+9d8e8m9qWDML55A
X-Gm-Gg: AZFdTZcIqhXzHHTf63ppJyFe+E/jnFG111Zua6FM/XHbL00NoGNbsYMxY5XmYjF9/iI
	4BScPoowrCElMX7b22CWbBUNAfuhv6F2evC7tmZyBSv3XTFFpoVXVyiRPfym9ws0P9PGwsz02Kb
	TL2SbVvLkj7nbUpl0sOachnzefFJXaN1fcvd2exw5Kex6vVpncKT+CB8aGzmqJAWbMM7GDo5Y+b
	BP9ykIRyD/Lw+kxS14zloSGXnB/dJMcNw5hqnLMoCWjkp3Yg5E2CHT0KLFs4PWJfnAg0UhHy2Ww
	1+2G0M2t06MIz4C+2QfqEH77Tu8yjA4T+pXFBa4SgiNF1z2ATi2iMZwtb0UCDe99wof2d1qqIvI
	30iqUdwmlbVN59cLx3ZSIbU0L7PqTEbYBzz/r/KCWvTJH0s4g/WpTnVmFrMbcuAo4Qt3ZwOOGYt
	QCMM0soTa4BUH97wGVSPH8NSeqx86OThAL8h6A1VhcM0PV2T/ZOeWDdHKJN4Z0G9tAS8bm9nzQc
	hANHQUh8EBvndfovm0xsD2hgdMG3QXlywnNR+TY9dgmTcMhd4Im2qz4LJeMWpI2uIDyOSRqbt8W
	NZIdSBRZhmq0s66lPc3zyj6tI8iY/BUxVJW3xrMFzBuNso6vNFfrhzv/Ve64rP+kg0wT+8SH7tn
	agL+n7MV0VYo0a/2f0Shwuv92BRni9EYZzojYq33QFi8=
X-Received: by 2002:a05:600c:474e:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdb254e359mr48938425e9.17.1797712354882;
        Sat, 19 Dec 2026 12:32:34 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:33 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/6] ASoC: dt-bindings: Add Allwinner A100 audio codec
Date: Sat, 19 Dec 2026 21:32:04 +0100
Message-ID: <20261219203215.343285-2-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

The audio codec embedded in the Allwinner A100 and A133 SoCs contains its
own playback and capture FIFOs, serviced by the DMA controller, two DACs
feeding a stereo headphone amplifier and a mono line output, and two ADCs
with differential microphone inputs.

Expose the FIFO interface as DAI 0 and the analog codec as DAI 1. The line
output can be wired single-ended or as a differential pair, which is
described by a property.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 .../sound/allwinner,sun50i-a100-codec.yaml    | 125 ++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml

diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
new file mode 100644
index 0000000000000..a4e0aa56a3eb5
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
@@ -0,0 +1,125 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/allwinner,sun50i-a100-codec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A100 Audio Codec
+
+maintainers:
+  - Alexander Sverdlin <alexander.sverdlin@gmail.com>
+
+description:
+  The audio codec embedded in the Allwinner A100 and A133 SoCs. It contains
+  the playback and capture FIFOs as well as two DACs, two ADCs, a headphone
+  amplifier, a line output and two microphone inputs.
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    const: allwinner,sun50i-a100-codec
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Bus clock
+      - description: DAC module clock
+      - description: ADC module clock
+
+  clock-names:
+    items:
+      - const: bus
+      - const: dac
+      - const: adc
+
+  resets:
+    maxItems: 1
+
+  dmas:
+    items:
+      - description: RX DMA channel
+      - description: TX DMA channel
+
+  dma-names:
+    items:
+      - const: rx
+      - const: tx
+
+  "#sound-dai-cells":
+    const: 1
+    description:
+      The cell selects the DAI, 0 for the FIFO interface and 1 for the
+      analog codec.
+
+  avcc-supply:
+    description: Analog supply
+
+  cpvin-supply:
+    description: Headphone amplifier charge pump supply
+
+  allwinner,lineout-differential:
+    type: boolean
+    description:
+      The line output is wired as a differential pair (LINEOUTLP and
+      LINEOUTLN) instead of single-ended.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - resets
+  - dmas
+  - dma-names
+  - "#sound-dai-cells"
+  - avcc-supply
+  - cpvin-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun50i-a100-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/sun50i-a100-ccu.h>
+
+    codec: codec@5096000 {
+        compatible = "allwinner,sun50i-a100-codec";
+        reg = <0x05096000 0x330>;
+        interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&ccu CLK_BUS_AUDIO_CODEC>,
+                 <&ccu CLK_AUDIO_DAC>,
+                 <&ccu CLK_AUDIO_ADC>;
+        clock-names = "bus", "dac", "adc";
+        resets = <&ccu RST_BUS_AUDIO_CODEC>;
+        dmas = <&dma 7>, <&dma 7>;
+        dma-names = "rx", "tx";
+        #sound-dai-cells = <1>;
+        avcc-supply = <&reg_aldo1>;
+        cpvin-supply = <&reg_eldo1>;
+    };
+
+    sound {
+        compatible = "simple-audio-card";
+        simple-audio-card,name = "sun50i-a100-audio";
+        simple-audio-card,widgets = "Headphone", "Headphone Jack";
+        simple-audio-card,routing = "Headphone Jack", "HPOUTL",
+                                    "Headphone Jack", "HPOUTR";
+
+        simple-audio-card,cpu {
+            sound-dai = <&codec 0>;
+        };
+
+        simple-audio-card,codec {
+            sound-dai = <&codec 1>;
+        };
+    };
+...
-- 
2.56.1

