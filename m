Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729110;
	b=Q72CYlD9BN3TGGqHQfi7p6KmpFwKKftjBxd3dbDBO5boSdjf+kYv1nlyoulNG8idSQvq
	 3QvLevTmIMqLrTKuNWAw9REIqlxlQMOFDVOnD0jZJSRwIrsRC2TAIPoRLpbSFLk9ds2Um
	 Mtvsafw9sNgEY3PprsCu/gpQ4hBkC5ol23C8YaNa6AQaGljI/tz5bNmxqWTpfGyrabLXU
	 iRo5aKK2vyYYyoyQcS0GhMTey8Mo0mJ+SLhA5OPmHCtTrjoNFvFXkv6lCJ2rWXG50YwBN
	 mXg6Fnubo1PBirYB0UZ3bESGEa0Epu/prxLlEpFK4kfDNfWPcC5k382Zv7WksDpxssg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=azy1PTlJ+3UEc7RB7zN0tGDarJ0dR5igzp60QmhzBTs=;
	b=hrzpj+/crJ2JfV665Yle2FcE+c9Qt0bI50iPPtDZ3iVUwGXNgmMd//C2/ylKcNLn8Jeo
	 TSWQN0zFZB8gMjjaRqd2HZEA7SfILhUFuGMnpoGkO1Y6CcL648EJHoIleXpUP5YPkEtCw
	 4x3UKUcWinXASwiz9F0lLYkcxvE4KvkDGgnplv4wLaeO93Woo8W+WgumMzxz+3V3BH/K8
	 gM0t+h30qc2sqpAd522CMM/WBjY7UM9Wrk3xEelehCNLT4VZtbTeitx4kIhxh9gNKECbd
	 24nToCN8n5jc1Jan6etg5qI8XVWrW/QjdSQuXPAWQ0pUQUJwfXL0VKRTGWPk8zNztsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GDTKmSHa;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D26A606A685
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D26A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GDTKmSHa
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so45552945e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796729108; x=1797333908; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=azy1PTlJ+3UEc7RB7zN0tGDarJ0dR5igzp60QmhzBTs=;
        b=GDTKmSHaC7aRy/Bxzg/fdbJiHZlre0zC7DRjWMaPTG3HEj6PmTa09cVSMCGULhrglL
         LAaCs1zA446e2mp0FzHPbVRM/PfYwfXKcZokPLgpiZCqXAdVux6AC5Z2o7jLnuzs7pEJ
         iZv5W/BKXIOU0BRv5ALcFtTvjxh2e97MTkaILrSEQ8gA7SIfazDFs5XLqMqDhA1QDysf
         9PNyt6VV2jYrHHnBzFrmiOWQ3QM4upSNyCgJLhCrD02OkXglJaNdsBmIR6qG0EMas5TS
         TH4MEUibJHUjszeULvj8x199StJxQvh7JDo3UmnLHAIPdRNupd11Y5RiE46sKgDzdxRK
         Y9Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729108; x=1797333908;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=azy1PTlJ+3UEc7RB7zN0tGDarJ0dR5igzp60QmhzBTs=;
        b=EO/RXOLB2Phc/tann5/ADM7sbwTrcq80VtzKhZSHw3p3vbKsklGrHLnTAq2IMeKvRP
         +Ho1JEuIigtwcjvntOdHpabOnHNfGWUD1lpyNU8/rqZLXkc/94q2zJDBx7Ex8TpetnXB
         pmuZFaNKdJ57ED27SVcF7c0h7RrWr8e2L6vKGkUx6yrelgU6Qbd2+6ZYHmI+8AqCGZhl
         PKNsr9Y+IICP12aYFticZ8KGUdD4gmSqVQA/J6Is07k/0zVU5IC3Leog6xeuN5qTf+yq
         Erg8lXr7nhWB561iANR6NqW1bCn9O1vEEiSpKo4XEMBDcgLYPmvNWMuo9+6RvQpGqd/s
         HOkQ==
X-Forwarded-Encrypted: i=1; AL+hErE9niF6BBE9PP6iA/EJkkRGndMigQ8OwQlbCGYmw0rRo9LL2q7Qgyy8mYS4ToKF69gGHfm34fsv5hmzCAE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/v1sVbe9TgCbazqqWl0gxvS/8DD5vtfrfQDK0wIyuMwsT08vlx
	8NoC50OLveaMuVD45D5n1LoRSZbmrbmUtjaCMW0TMrlVRO7hbw7N2/06vCJxDHkkcV0=
X-Gm-Gg: AZFdTZcwxvHbgkx0uUWIqxnQ2GSnPK9VjF4GHwWILGo/ieFRT6rKvl6VCgC80aX1cuT
	mxMPFaGaXTZB6eCh40QgS7kCxLoSWDWwPUKHKRVorYsXW21fy2JFIIX3pbJiXUU0QvQTXs/B2nL
	QecItgir04sP4f+Xyv96t/rwjBx0tZXj8f4JHTgT9ZKL/YI69Ell9LtTndDNq6vWXnPg8tHERgk
	fPeTDJ1zjhv94+DPAbAj2M4FkcS6z2WyPTu8i2cbRquA2K31r8KQLszZMIacEwmv0swamIfPibK
	TjyrBNvYBpEK+5dIQB5EepzK4EcBebfD91OV4EHer6NcoePS4V9yfk2+z3lkNkAb8+t8ZwPdpb4
	IGGXGowzrffEg8N0BxlAqAKKDa4kTcl4Gs6refQpFx69etrXIM9Tm9+VjOb1W3Zra6s5isBNyM0
	U1AaTLTqkSjslzo/ycuYkIz8eR8Ghmmxg02/t5C2YwfxaJ1FtYPrmW+Mwn6sJFuemSoHTNMIJLw
	3KtxKSSNLj0Ez6+8nC+hWsML02tXBCApfLUlUiOPNd3t+MvlSCeXSj1cJDTxkZH5AB4aibxnn+w
	SfVegVpr1Xe628adl8hXg0mR/K0Tyj67syfN6CjCoAq0lgkCgkY=
X-Received: by 2002:a05:600c:a4e:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bbeb879e53mr267324385e9.14.1796729107308;
        Tue, 08 Dec 2026 03:25:07 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bf67acsm72085615e9.13.2026.12.08.03.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:25:07 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Tue, 08 Dec 2026 12:25:03 +0100
Subject: [PATCH v3 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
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
Message-Id: <20261208-topic-sm8650-el2-clks-v3-1-04b203eaaed8@linaro.org>
References: <20261208-topic-sm8650-el2-clks-v3-0-04b203eaaed8@linaro.org>
In-Reply-To: <20261208-topic-sm8650-el2-clks-v3-0-04b203eaaed8@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9075;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=WhAQPRXXqNn5YO6PKNBuZSP3wpfaXrrd6YUAtaviOoc=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrF+kQ39n2jMctcNbonNpH1WLEAo07dTmU1U7Kr7sU
 2gYcoQiJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxfpEAAKCRB33NvayMhJ0RQ7EA
 DNtKD7UMhknSlHd8QrTj7a/s5HHDhh39p0cymHjzY3rD2Xu3CVEY9wncIbHjQiLGxS+j/0oTp8tkCK
 W4CYNTplVGd30yLxYRldsOfeWYj3btO9JI3LtOb98VTmwujN7g4Zmo4m0I0mYjrmP896pZN4Mymg8G
 RqaHwNJ2twsneF1tIePvNdMzb8PBfkoQLpMc4Y4zM2IQhPn1LaMGhIwSTlRWcxiNNkpAfXgmmTG8lu
 FpBclNUmpKfDxaOcspz9ptPzCGS7AuDgDxugjsbNhsYHOM0hgu2g2DKXs37/JMJPdX+LiXRpDYa1Eb
 svqQBZnKEK9QinFDFkoAPuA6YGg3nfst2bDCXaC/RPmrnUncTkk09L8AEoCsLDtECKWfS8M2mWMKeZ
 6NQCzwrjwkkHNrpYa2o1Ak6P0bV5UcvDm8yvIoC2WO5RHtMXzTqMcZGg2ZUcyVSmHYz9hSJEFJ6Z+B
 1BkQJOn7pnwplFcsdc+mmMGITSj2D6B+HPfBntSqW3bTtkmVx7Ll6bahIoxmtaIENUk4fJsq+Fzsle
 nVevbkQgtEi1Kq2SCkBSQZAiNn93zBlVO25AxjiLQ5P/WM2VlLs39HjacfSXJN0Ygr+3WsdozCpcc7
 su1B7n9EP7P0GcmXK7uu48rw/M/FDbLRMCIzok3QilvSCAVaRZ6dMQI1jBmQ==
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
index 000000000000..87178c4f29f2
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
+    maxItems: 2
+
+  clock-names:
+    minItems: 1
+    items:
+      - const: bi_tcxo
+      - const: iface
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
+  - '#clock-cells'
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
+          items:
+            - description: Board XO source
+        clock-names:
+          maxItems: 1
+      required:
+        - power-domains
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
+          items:
+            - description: Board XO source
+        clock-names:
+          maxItems: 1
+        required-opps: false
+      required:
+        - power-domains
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpassaoncc
+    then:
+      properties:
+        clocks:
+          items:
+            - description: Board XO source
+            - description: LPASS_CORE_CC_CORE_CLK
+        clock-names:
+          minItems: 2
+        power-domains: false
+        required-opps: false
+      required:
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
+          items:
+            - description: Board XO source
+            - description: LPASS_AON_CC_MAIN_RCG_CLK_SRC
+        clock-names:
+          minItems: 2
+        required-opps: false
+      required:
+        - power-domains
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
+        clocks = <&bi_tcxo_div2>, <&lpass_aon LPASS_AON_CC_MAIN_RCG_CLK_SRC>;
+        clock-names = "bi_tcxo", "iface";
+        power-domains = <&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+        #clock-cells = <1>;
+    };
+
+    lpass_aon: clock-controller@6e00000 {
+        compatible = "qcom,sm8650-lpassaoncc";
+        reg = <0x06e00000 0x30000>;
+        clocks = <&bi_tcxo_div2>, <&lpass_core LPASS_CORE_CC_CORE_CLK>;
+        clock-names = "bi_tcxo", "iface";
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
+        reg = <0x07e00000 0xa000>;
+        clocks = <&bi_tcxo_div2>;
+        clock-names = "bi_tcxo";
+        power-domains = <&rpmhpd RPMHPD_LCX>;
+        required-opps = <&rpmhpd_opp_nom>;
+        #clock-cells = <1>;
+        #power-domain-cells = <1>;
+    };
+...
diff --git a/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
new file mode 100644
index 000000000000..c10e2a2639f1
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
+#define LPASS_AUDIO_CC_CODEC_MEM_CLK			1
+#define LPASS_AUDIO_CC_CODEC_MEM0_CLK			2
+#define LPASS_AUDIO_CC_CODEC_MEM1_CLK			3
+#define LPASS_AUDIO_CC_CODEC_MEM2_CLK			4
+#define LPASS_AUDIO_CC_CODEC_MEM3_CLK			5
+#define LPASS_AUDIO_CC_RX_MCLK_CLK			6
+#define LPASS_AUDIO_CC_RX_MCLK_CLK_SRC			7
+#define LPASS_AUDIO_CC_TX_MCLK_RX_CLK			8
+#define LPASS_AUDIO_CC_WSA_MCLK_CLK_SRC			9
+#define LPASS_AUDIO_CC_WSA_MCLK_CLK			10
+#define LPASS_AUDIO_CC_WSA2_MCLK_CLK			11
+#define LPASS_AUDIO_CC_TX_MCLK_WSA_CLK			12
+#define LPASS_AUDIO_CC_TX_MCLK_WSA2_CLK			13
+#define LPASS_AUDIO_CC_CDIV_RX_MCLK_DIV_CLK_SRC		16
+#define LPASS_AUDIO_CC_CDIV_WSA_MCLK_DIV_CLK_SRC	17
+#define LPASS_AUDIO_CC_EXT_IF1_CLK_SRC			18
+#define LPASS_AUDIO_CC_EXT_IF1_IBIT_CLK			19
+#define LPASS_AUDIO_CC_EXT_IF2_CLK_SRC			20
+#define LPASS_AUDIO_CC_EXT_IF2_IBIT_CLK			21
+#define LPASS_AUDIO_CC_EXT_IF4_CLK_SRC			22
+#define LPASS_AUDIO_CC_EXT_IF4_IBIT_CLK			23
+#define LPASS_AUDIO_CC_EXT_IF5_CLK_SRC			24
+#define LPASS_AUDIO_CC_EXT_IF5_IBIT_CLK			25
+
+/* LPASS_AON_CC clocks */
+#define LPASS_AON_CC_MAIN_RCG_CLK_SRC			1
+#define LPASS_AON_CC_AUDIO_HM_H_CLK			2
+#define LPASS_AON_CC_TX_MCLK_CLK_SRC			3
+#define LPASS_AON_CC_TX_MCLK_CLK			4
+#define LPASS_AON_CC_VA_MEM0_CLK			5
+#define LPASS_AON_CC_CDIV_TX_MCLK_DIV_CLK_SRC		6
+#define LPASS_AON_CC_EXT_IF1_CLK_SRC			7
+#define LPASS_AON_CC_EXT_IF1_IBIT_CLK			8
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

