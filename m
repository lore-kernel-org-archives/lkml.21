Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419793;
	b=3jNdvIWRwhJ08mYyGxey8ji22QdPu+kq+FEgvKLrbg77HvK+K50e+dTg5s7AIJU2v7ly
	 KpH0nbTkcwHKd3opz7AbQEpZwJYA7r7Ta+10w2mAKDA9xN6A/Zn5hU1zjhB+gqOxRrbnW
	 Xs9rTDV25IgPhITtiBSFZZqRAKNKWa46Ez5/ua6dDukrMqe0QbZjVFWJHsEcBgjATYTQo
	 h6QtId3dbnMUhcGli2EUNS34ic6mogF3mN5P+fA6Dud69rbfqRlbgv+hBj7t1BUWsZBBh
	 +M3xJn3epSQOuM8lonQtGCulKePsXyHMDEcjGqByWrNG5zV53u3qR9OiS8kUsJbfeXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ZCteh3DscuwZOkM73ubzyjSu9sqgdgCwW8wGjzTV5AM=;
	b=JQEOUnsC6ClIJyqILXPk/0bAleDzHgB40X2AssZo27s/6GdgcJBiEDtebfTrrSYMzCNw
	 koFJwCK99Wlme5hopIRq7giFECAe2rFCZUQO1nnEyfPCIwA6tbOdWIdcxa+usZxYt0nWe
	 8Ok++L5ZKtSGuXZGuU1rdQmvlrqe5or6JV7WXutb/SE8FZAf1zNmtfyqUTYx7eFYK67j/
	 9YPZMFiYDLBiYOA78xYRFBooJ+0LmMvRwKJNMnKsfCQiYBDixDRnM9Ln266CAaKVJxxEw
	 RAXrrbGjiEW1+i+E4p64qQTe/5rCSLqdttWSVvv5X+MElSxv2YW66S2Xbpu21RBSF0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T7ZefJ4v;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D0B606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D0B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T7ZefJ4v
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1326283f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419791; x=1798024591; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCteh3DscuwZOkM73ubzyjSu9sqgdgCwW8wGjzTV5AM=;
        b=T7ZefJ4vrLgMZ3X6XiKx8RATiHBCd0n6xT3BLPWtAX6VvlNrledMv7dGoV0OyhG4Ya
         bvL3gh+WbYKJIBiYMOgH/OpSn85E9QGv585eec+yP/g4h7dVFf/HtzfJemJ38q7V1Qgy
         Dq4qEX3aw+EOM4ClYH35YptE5u06yArob69G6hRH1WYEthCzUCQ6xlT94ULAPKNhNPIb
         njPJMo2a7BPat64gw7nai6dQEC5q05OInNrAy+rev4Uq1ctrBmkRqSt1OtAyet+/1703
         fbNtm38xtSGvloGAQfypL40UuEN0MrqG+dVy+l6oujvgTwKETfz7jF8P4lXWJKDFBOWS
         JH/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419791; x=1798024591;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCteh3DscuwZOkM73ubzyjSu9sqgdgCwW8wGjzTV5AM=;
        b=zqKgzsXe8bb/lIn/ne/nIsRnrOS9uFa06jGL5NRx5WQjxze+G5l2nZQTKts9eFHXub
         KmtTLVCwB5an1uaMiRy6322BfsJ37YHShTrBG2WE/CEplc2kG5mevJbA10IW5zxiCDlN
         h1OuoeGbdVLzOAs8w2SytMWTw6EK+5m5l42+ARNYv0usjQI24If1/odFnN45kM4G9awL
         aCwYW+O2HR647WUU84hWZahk2ARv/u0t2Tmy1AbGEUFWBTDNd2oNYR6ONCr4GHenKDcT
         aqoc7vLdWaysJmtTQNwZGU+H3X91RwqE+A/1Tnz4wwRaIf4zI/zemXsh+Jh+ie4mmo7J
         2BGA==
X-Forwarded-Encrypted: i=1; AL+hErEudrHMUnH/Tz5zdTowLOcZJJebdovpljuPZhZD51x42glDrd1vO1YGdoaH12QObh2e9SDPtfyWXWZsOiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8poAhEyGasGzTzOPHZ89PAtgwqHfZKCYletseBOFyGY7YkJWu
	qyjJ3oudo5t3xFLt3YGAXMChWAe7O3JKO0OMSnM0hKED8seE8Rgv0VJgxrDkiL6i440=
X-Gm-Gg: AZFdTZeqrwosJuTyf0c788npWOgrs5MT8r8YEzF8qPWjdMXTEMmp4TdGo55FCSm5TVV
	spBfAVrDr/48MPGzaZNFWsnXuT3M8vzUidSBdghm5xGzrwyGNnRS9/nre+CxXwG4Py3uorsc1+x
	KS9i7tgnsUnt+TvK03K59CMDCnrURmt2n/REwyjNssELBPS5e9s3aGa5eUBIQccuXlbxUlkxAzY
	Dre+hkWO4DROUJ9SiksaruBscuRKeAvDdMcAxWZ98mnmTk5QHFTjfvGTURvvYg1ECbxKVv2J3CM
	kzfQKoqVi9y4gusf3oFEndsa7yOR/TCpjV0UrraLQ1yelkrf/r1kGKnbKGAJOrwHp2UZo/I7uYa
	eS9xpMbInmu+XKSBmNXH/JIu58zDtiLgSNWm8I8pQwfLdLjVRefY7wzW05y60JB9MFNsIdUJp+F
	0MUjXmSziUUBHMAY7a0cTMxMlg7A45L5765X8oxUhu6tYRDEmR4Lmxmtzucypu2aAYsVw7/Lpa2
	62S1kK9o8ky0qlxBXXdaUCug6MpWBK5ghX4/WcCM39L6JK+fY/9yYZ81hNMpioAChQPPRQkB1bS
	yiXaLMMaa/NymEomyHiXw0+04n8UfCEvmtBe0mz3Z/czjeE=
X-Received: by 2002:a05:6000:288b:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ea5d283219mr3795984f8f.30.1797419791217;
        Wed, 16 Dec 2026 03:16:31 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:30 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:19 +0100
Subject: [PATCH v6 1/7] ASoC: dt-bindings: add amlogic,gxbb-audin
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
Message-Id: <20261216-audin-v6-1-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3684; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=ARkz2qe14kdTUIl8XiIJtusjVMgWCLZJUnJgvRR70lQ=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdzumdyCjOfvJV07/2j2raqd91+UzI/ay/R3wdsLD
 ccb72xf1VHKwiDGxSArpsjCMv3e74JStYfGCScLYOawMoEMYeDiFICJzDvByNBi+4bxALPG34o9
 P/J++jcHThZqafbcKeYtvS5r5d7kOX6MDL+c98wT7zKf8/s/x7F5UnsmKHJ9t7G/YFG71zVP7rd
 IETMA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

AUDIN provides I2S audio input support to the Meson GXBB and GXL SoCs.

The AUDIN block on GXL is identical to the GXBB one, so "amlogic,gxl-audin"
uses "amlogic,gxbb-audin" as fallback; the SoC-specific compatible is
added so that differences can be handled later if any are found.

Add also a header defining the indexes of the AUDIN DAIs selected through
the sound-dai cell (FIFOs and PCM IN/OUT).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
Note for Krzysztof: I kept your 'Reviewed-by' because since the last time
you reviewed (in v4) the interface is basically unchanged:
- I extended the AUDIN register range to 1KB based on an offline
  discussion with Amlogic engineers.
- I added an header file for the DAIs.

However if you deem that you want to take another look please let me know
and I will remove the 'Reviewed-by' tag.
---
 .../bindings/sound/amlogic,gxbb-audin.yaml         | 69 ++++++++++++++++++++++
 include/dt-bindings/sound/meson-audin.h            | 11 ++++
 2 files changed, 80 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
new file mode 100644
index 000000000000..19f40ffcda4a
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
@@ -0,0 +1,69 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/amlogic,gxbb-audin.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic GXBB AUDIN audio input controller
+
+maintainers:
+  - Valerio Setti <vsetti@baylibre.com>
+
+description:
+  AUDIN is the audio input block of the Amlogic GXBB/GXL SoCs. It supports
+  various input formatters (I2S, SPDIF, PCM, HDMI) feeding three FIFOs that
+  transfer captured samples to memory. The sound-dai cell selects the DAI.
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    oneOf:
+      - const: amlogic,gxbb-audin
+      - items:
+          - const: amlogic,gxl-audin
+          - const: amlogic,gxbb-audin
+
+  reg:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: AUDIN peripheral clock
+
+  "#sound-dai-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - resets
+  - interrupts
+  - clocks
+  - "#sound-dai-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/gxbb-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/reset/amlogic,meson-gxbb-reset.h>
+
+    audio-controller@a000 {
+      compatible = "amlogic,gxbb-audin";
+      reg = <0xa000 0x400>;
+      resets = <&reset RESET_AUDIN>;
+      interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
+      sound-name-prefix = "AUDIN";
+      #sound-dai-cells = <1>;
+      clocks = <&clkc CLKID_I2S_SPDIF>;
+    };
diff --git a/include/dt-bindings/sound/meson-audin.h b/include/dt-bindings/sound/meson-audin.h
new file mode 100644
index 000000000000..3003e83c920a
--- /dev/null
+++ b/include/dt-bindings/sound/meson-audin.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef __DT_MESON_AUDIN_H
+#define __DT_MESON_AUDIN_H
+
+#define AUDIN_FIFO_0		0
+#define AUDIN_FIFO_1		1
+#define AUDIN_FIFO_2		2
+#define AUDIN_PCM_IN		3
+#define AUDIN_PCM_OUT		4
+
+#endif /* __DT_MESON_AUDIN_H */

-- 
2.47.3

