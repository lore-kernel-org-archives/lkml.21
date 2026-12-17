Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501764;
	b=jVHuJbu2KM94D4WYF1GiYY9LTnX/JSmYGeXYirFBMBMAF3VUVm8+vRGwMVsJ+55zCHSl
	 4LDZqOqAF3yLM6RqWv2Zlz20h7esJGbm3nCKRg+c0byfWrVlC6RIlRckjVRvlNIyT+z3u
	 n6E60xeYXKOZHCYJ9IhJ7GfZi9gZglLMnW/5u0Cz7Fg0ZqrUNorLoAlXZ36XyESk0ZauQ
	 /m5GM4Cwbfp1TWnql/bvJLouRGmI2ijbOJaTolZ/ZT3nwO3zno3rmFHSUQcj031h2j7Ec
	 hf1BnFJXZsHCax52a2LX6K2Dfh5hZbA5/eZPJRWYIBLeqeAFVqFgHrwJlo+pQPYYTeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=m+oUyP3Ql4xidTJZL4+uQyfwMSSCjsWClF6VhEXSLFw=;
	b=y6IKta1IyCO++gdKOFn9olgcBwCufizAkRdDMPeOqfHyP9rehWiPSDq/S0SLfRE45qjX
	 NaeTYEvqd0Xv5Ue+CIKfyUCovoWTJqw63ROPlPYv6oZdBsd7E3/FfhmK4BKmHTX2gddbD
	 7gWg+fC7RzbvTYV9qdnrhBluUOAkoPat3EDw1CqRHq+F+MbkC11SWfFdQSB/fqwLIccII
	 cLq4OmBkyMyyfjtlfmMlrBlEdNVf4SYDUKIBOHRts3Ny+G0BhdRu4TSPqLAhD/S3CjcbV
	 HxUNNqPAhceBCwxh1AwaXwtnGdWjVKZhtyeE1ltSRp5vNKJC9CtAnZTGCa9YuDw4+7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r8bIRH1S;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D185D606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D185D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r8bIRH1S
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec721089f9so206135f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501762; x=1798106562; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+oUyP3Ql4xidTJZL4+uQyfwMSSCjsWClF6VhEXSLFw=;
        b=r8bIRH1SCqpGG8qkPfCazJS0h1bGQbL148fK1z6FkWokwSoH1Ro6W3hOpLYZTfTdxO
         75fT5zk4BcdRfL2TXkyVMvGJhTzGeVJMerMJ5k6Et4aVPFol/PXe2m5wHqOdywpA9T6O
         tKZe3l580tW0P9rs8TB0FKakBoKMZNbAiJQ8+nPC5y07IGcbiX/naWlirm2FXCJxGX1s
         dmObXNVQKGKN6aPxAMyl0wokwDr1qJhdOqG+um8Kb7UcNhRNzFbytgOXc0B8c/1wezMq
         85p/y8IjMavuoaIB7tLo9eXKyuND89UdL3Xd9KNAI1zgg3kYH6+HUgRFyfnbVXnQAotq
         Owrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501762; x=1798106562;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m+oUyP3Ql4xidTJZL4+uQyfwMSSCjsWClF6VhEXSLFw=;
        b=spyP6FoLsTZ6NDh/qGDybtG8ZGPQh2uYOVD4SKcvHdJqMmYa+gCuOL03JC2iBkCvkC
         GlSVbtHnp9Vc+8Tm5zM7PKH3YWMrl7DcrdxMT7eJWe9pXaHXZ1LiJhjhssEK/Ntp66PA
         /a1Uj4MPUdhggvrzwJKjPtZuhoMN/f+qKB6ledN8jwTF1kdqRZ95JS4zMTSjOEI4hNo6
         VoC+Of2IRXe+GYMDCmh4Jai9a4O5AKAlATp00jw08YGe0tc/6u+B2CY46/p273r5DKoQ
         LsyVgkwoWFNBIH/Lg3ZaBdxJuIzGjj+i/DoNCoh5DQ6mM1kW9lhg0sCq8V6a7aprv+Tf
         A8Zg==
X-Forwarded-Encrypted: i=1; AL+hErEUuuuPWve5qvdaorTLnQQqvSzHRIiabpvJDntJQJEvp4PQ8GsI/NS4baY/AoSR3YedWeG2Vf0v55Rqn5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQBIgYi/uxgn4QIWEr5B96Xl/GY4WPSXOY556Nk0jd8VDD4jEP
	przeGzB+4zKw+tEyJ3G7TLDHyHV9qxVuoWJl/Rmhqup4UDpf/tAcptswVcGH+qhnzFg=
X-Gm-Gg: AZFdTZcd4uoAOiIKzbz3VzqTkMSQgJ1NgR0pPYVxe5Dw2eI0ZnUbcVrUTXtfiCa6Of0
	S/M5/4mD5TkDArvNlQeExWKNoSXktJlieJ6YE6BC9GHgKLGRc1XxnV1WBpvvZWTJrALVdDB8XVO
	cECa3fVcWT1Og+Tt5JrOKT3wFqHE47baXfCkEMzzldEviWhVZdsWyWVJy2CEk1Gv0SK6am+2FC3
	JRxtYWR3r6nVsCzXqvZ2IJqXFWk/UplIY5//5T/IpOAIB+6tJ0QZYjQpv3ApZUjEXq1bYMmRR1S
	n+6jJlw8OFhVNg7gPqlbuD80TUpAAJ0ChzSsFCTXg8gMZB/M4MKs3jqmUlmfjUfvZ8yH5BhSDuG
	cGFmAcqSwkk6kpL1mBQOJsoMPoKS2a3vDJ0gJECWuP7lQ65N9OTJEHE4MyNWWcx1WGhrmP5AyIG
	SWJNWGNeVTkou3wPGYog000sXVnlte3bAFifNzac9U/HKC7HZuOIhq5rnvbBtsr01WRIXWSCBps
	i94eobd6f11crb/ihFRWiUJELewEVOlQTLmAUzghpR1shwKBXSYzz9eh5P2S6fHPx9XnpcbqC6U
	BBZ3/uVKGzyvE5gFAlS9/n1IqE7OyZnUdODkJmCS3CkqbwB1zvjuWyH+6NMFkqD19/YMZ8g=
X-Received: by 2002:a05:6000:220d:b0:4eb:63fb:c5b9 with SMTP id ffacd0b85a97d-4ec1dc6d25bmr2443938f8f.14.1797501762001;
        Thu, 17 Dec 2026 02:02:42 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm12174645f8f.51.2026.12.17.02.02.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:02:41 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 11:02:36 +0100
Subject: [PATCH v6 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
 audio clock controllers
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
Message-Id: <20261217-topic-sm8650-el2-clks-v6-1-1007373cf031@linaro.org>
References: <20261217-topic-sm8650-el2-clks-v6-0-1007373cf031@linaro.org>
In-Reply-To: <20261217-topic-sm8650-el2-clks-v6-0-1007373cf031@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9067;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=FTUDC6SWbEM4Akatrsoomr+SkqQ5U+VSMsBWHskXA9E=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI7M/K6f/PEsoO/6yNVGa08+ye8ohfIac/7RFGrHt
 l0u//R+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOzPwAKCRB33NvayMhJ0ZUVEA
 DH8rh95DII4h+8CaOEx1eV9jHPpQnBcQ5L/Ix0ga6/GZpjG/vT1McT6JK+6WMurRliSIEBbcqwN1nS
 JyUIU8irgptZBBRtfb3fe9LJONXFCtyF8oXv89k23VOBzXrNwps2NKo52WjmhKQ0Q8wM35qf2u55c0
 80odqa8L7kQQgBwr0mha5dB1FZ3vDZrZIuNk685Km9LsTHshFELeYZmEpnoHqGxXX0w/TS3UY0aGxe
 klC0+dDe5xQwVSuBH+XlLDSv5HtHewXiSRgC5rKQOOLHwRpnyHfmi2I/vkfA9+B/y0zaBVo8RtDq1y
 ZeXFvH+Ip2Ekz3JkkPdM88/xA0IuJMadaZuTnPtq7dFlnyVJnCaRNVHJos613CzLcE4W1cQay6G5hT
 3L9TnINCxEUVECt4bTabJ9wQhCrVWLKYlRThlGRaO1jSqBYV1ltl2h3LHrcrh0HVaG/oFPYFRf0cq1
 eKHrYFd21/U5VXnxvJ4KPlWsZbiFuj5aXRpTDpUCT2MiyoEeD/V/DGWom8kMpka1mtvZzQvsP4yULE
 skUpUdr5pd9cbdT6WF+oePR76238GnXu3u0QyBnes4uiwUJKnYMVdJsJ4efwCfzlsxaROMdZqh2a2k
 AKarnVmIGqN1B5l89c1OhtZP1igkpJsyCqAOD2qzTYC5P0bZJ7zim5rwOBwQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The SM8650 LPASS HM, core, audio and AON clock controllers need to be
described to drive audio from Linux without the ADSP firmware.

Document these clock controllers and add their clock & power domain ids.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 174 +++++++++++++++++++++
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++++++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 ++++
 3 files changed, 251 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
new file mode 100644
index 000000000000..deb51ba4c7e8
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
@@ -0,0 +1,174 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,sm8650-lpasscorecc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm LPASS Core & Audio Clock Controllers on SM8650
+
+maintainers:
+  - Neil Armstrong <neil.armstrong@linaro.org>
+
+description: |
+  Qualcomm LPASS HM, core, audio and AON clock controllers provide the clocks
+  and power domains of the Low Power Audio SubSystem (LPASS) on SM8650, used
+  when LPASS is driven by Linux instead of the ADSP firmware.
+
+  See also:
+    include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h
+    include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
+
+properties:
+  compatible:
+    enum:
+      - qcom,sm8650-lpassaoncc
+      - qcom,sm8650-lpassaudiocc
+      - qcom,sm8650-lpasscorecc
+      - qcom,sm8650-lpasshm
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    maxItems: 3
+
+  clock-names:
+    minItems: 1
+    items:
+      - const: bi_tcxo
+      - const: iface
+      - const: tx_mclk
+
+  power-domains:
+    maxItems: 1
+
+  required-opps:
+    maxItems: 1
+
+  '#clock-cells':
+    const: 1
+
+  '#power-domain-cells':
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - power-domains
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpasshm
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+        '#clock-cells': false
+      required:
+        - '#power-domain-cells'
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpasscorecc
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+        required-opps: false
+        '#power-domain-cells': false
+      required:
+        - '#clock-cells'
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpassaoncc
+    then:
+      properties:
+        clocks:
+          minItems: 2
+          maxItems: 2
+        clock-names:
+          minItems: 2
+          maxItems: 2
+        required-opps: false
+      required:
+        - '#clock-cells'
+        - '#power-domain-cells'
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpassaudiocc
+    then:
+      properties:
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
+        required-opps: false
+        '#power-domain-cells': false
+      required:
+        - '#clock-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,lpassaudiocc-sm8650.h>
+    #include <dt-bindings/clock/qcom,lpasscorecc-sm8650.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    clock-controller@6bc0000 {
+        compatible = "qcom,sm8650-lpassaudiocc";
+        reg = <0x06bc0000 0x38000>;
+        clocks = <&bi_tcxo_div2>, <&lpass_aon LPASS_AON_CC_MAIN_RCG_CLK_SRC>,
+                 <&lpass_aon LPASS_AON_CC_CDIV_TX_MCLK_DIV_CLK_SRC>;
+        clock-names = "bi_tcxo", "iface", "tx_mclk";
+        power-domains = <&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+        #clock-cells = <1>;
+    };
+
+    lpass_aon: clock-controller@6e00000 {
+        compatible = "qcom,sm8650-lpassaoncc";
+        reg = <0x06e00000 0x30000>;
+        clocks = <&bi_tcxo_div2>, <&lpass_core LPASS_CORE_CC_CORE_CLK>;
+        clock-names = "bi_tcxo", "iface";
+        power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
+        #clock-cells = <1>;
+        #power-domain-cells = <1>;
+    };
+
+    lpass_core: clock-controller@7b00000 {
+        compatible = "qcom,sm8650-lpasscorecc";
+        reg = <0x07b00000 0x58000>;
+        clocks = <&bi_tcxo_div2>;
+        clock-names = "bi_tcxo";
+        power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
+        #clock-cells = <1>;
+    };
+
+    lpass_hm: clock-controller@7e00000 {
+        compatible = "qcom,sm8650-lpasshm";
+        reg = <0x07e00000 0xc000>;
+        clocks = <&bi_tcxo_div2>;
+        clock-names = "bi_tcxo";
+        power-domains = <&rpmhpd RPMHPD_LCX>;
+        required-opps = <&rpmhpd_opp_nom>;
+        #power-domain-cells = <1>;
+    };
+...
diff --git a/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
new file mode 100644
index 000000000000..1e37ea2cbef9
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
@@ -0,0 +1,47 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2021, The Linux Foundation. All rights reserved.
+ */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_LPASS_AUDIO_CC_SM8650_H
+#define _DT_BINDINGS_CLK_QCOM_LPASS_AUDIO_CC_SM8650_H
+
+/* LPASS_AUDIO_CC clocks */
+#define LPASS_AUDIO_CC_CODEC_MEM_CLK			0
+#define LPASS_AUDIO_CC_CODEC_MEM0_CLK			1
+#define LPASS_AUDIO_CC_CODEC_MEM1_CLK			2
+#define LPASS_AUDIO_CC_CODEC_MEM2_CLK			3
+#define LPASS_AUDIO_CC_CODEC_MEM3_CLK			4
+#define LPASS_AUDIO_CC_RX_MCLK_CLK			5
+#define LPASS_AUDIO_CC_RX_MCLK_CLK_SRC			6
+#define LPASS_AUDIO_CC_TX_MCLK_RX_CLK			7
+#define LPASS_AUDIO_CC_WSA_MCLK_CLK_SRC			8
+#define LPASS_AUDIO_CC_WSA_MCLK_CLK			9
+#define LPASS_AUDIO_CC_WSA2_MCLK_CLK			10
+#define LPASS_AUDIO_CC_TX_MCLK_WSA_CLK			11
+#define LPASS_AUDIO_CC_TX_MCLK_WSA2_CLK			12
+#define LPASS_AUDIO_CC_CDIV_RX_MCLK_DIV_CLK_SRC		13
+#define LPASS_AUDIO_CC_CDIV_WSA_MCLK_DIV_CLK_SRC	14
+#define LPASS_AUDIO_CC_EXT_IF1_CLK_SRC			15
+#define LPASS_AUDIO_CC_EXT_IF1_IBIT_CLK			16
+#define LPASS_AUDIO_CC_EXT_IF2_CLK_SRC			17
+#define LPASS_AUDIO_CC_EXT_IF2_IBIT_CLK			18
+#define LPASS_AUDIO_CC_EXT_IF4_CLK_SRC			19
+#define LPASS_AUDIO_CC_EXT_IF4_IBIT_CLK			20
+#define LPASS_AUDIO_CC_EXT_IF5_CLK_SRC			21
+#define LPASS_AUDIO_CC_EXT_IF5_IBIT_CLK			22
+
+/* LPASS_AON_CC clocks */
+#define LPASS_AON_CC_MAIN_RCG_CLK_SRC			0
+#define LPASS_AON_CC_AUDIO_HM_H_CLK			1
+#define LPASS_AON_CC_TX_MCLK_CLK_SRC			2
+#define LPASS_AON_CC_TX_MCLK_CLK			3
+#define LPASS_AON_CC_VA_MEM0_CLK			4
+#define LPASS_AON_CC_CDIV_TX_MCLK_DIV_CLK_SRC		5
+#define LPASS_AON_CC_EXT_IF1_CLK_SRC			6
+#define LPASS_AON_CC_EXT_IF1_IBIT_CLK			7
+
+/* LPASS_AON_CC power domains */
+#define LPASS_AON_CC_LPASS_AUDIO_HM_GDSC		0
+
+#endif
diff --git a/include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h b/include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h
new file mode 100644
index 000000000000..2849729a2e56
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h
@@ -0,0 +1,30 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2021, The Linux Foundation. All rights reserved.
+ */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_LPASS_CORE_CC_SM8650_H
+#define _DT_BINDINGS_CLK_QCOM_LPASS_CORE_CC_SM8650_H
+
+/* LPASS_CORE_CC clocks */
+#define LPASS_CORE_CC_DIG_PLL                           0
+#define LPASS_CORE_CC_DIG_PLL_OUT_MAIN_DIV_CLK_SRC      1
+#define LPASS_CORE_CC_DIG_PLL_OUT_ODD                   2
+#define LPASS_CORE_CC_CORE_CLK                          3
+#define LPASS_CORE_CC_CORE_CLK_SRC                      4
+#define LPASS_CORE_CC_EXT_IF0_CLK_SRC                   5
+#define LPASS_CORE_CC_EXT_IF0_IBIT_CLK                  6
+#define LPASS_CORE_CC_EXT_IF1_CLK_SRC                   7
+#define LPASS_CORE_CC_EXT_IF1_IBIT_CLK                  8
+#define LPASS_CORE_CC_EXT_IF2_CLK_SRC                   9
+#define LPASS_CORE_CC_EXT_IF2_IBIT_CLK                  10
+#define LPASS_CORE_CC_LPM_CORE_CLK                      11
+#define LPASS_CORE_CC_LPM_MEM0_CORE_CLK                 12
+#define LPASS_CORE_CC_SYSNOC_MPORT_CORE_CLK             13
+#define LPASS_CORE_CC_EXT_MCLK0_CLK                     14
+#define LPASS_CORE_CC_EXT_MCLK0_CLK_SRC                 15
+
+/* LPASS Core power domains */
+#define LPASS_CORE_HM_GDSC				0
+
+#endif

-- 
2.34.1

