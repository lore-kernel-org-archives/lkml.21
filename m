Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704854;
	b=J9l7k8sDzHVuuRrEVwaW1SBD1h1PLiQ1+yxiEfLGeWW7MGUdinh8DsgFRUIAjt/PyF5C
	 L1mNNQW007+ZsNG3tzDJLn3RiQtISXaXKHzH5YyzNBjIsYHpF39O+q9V3I7gk1XFSkel2
	 49P7X9Eha43i7vy/cdgsWxMtnFEhBpY+UMQDNRZ9TGxkT3mT53doYRK0uqydEtywHvG94
	 fCbp9odMgIFBPyjwB4IDevdOlQIhpi61BKOtF2gW71dh9tUbE0s/Hoyif5ASwHNXjXtTw
	 pXYmTpk7pGOTAX0+QkJsq2EKr9Op4wfvT+CVkL/CYAfv/prp9t82KOprbreKsvQv+0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=btvJxy7oEoE1h0OnRYQJauh5BFLWY+1qaPEmMi3wEYs=;
	b=TTJtNvZzkZ/rnAQzA7fpQLB1y7MUVAOG1PJLw+jHy9vvEGY8TToCwNT99Rz7vSP9CIgp
	 Epi689RKpXy3EIeUUXAq7w0/DiWomrnXPw5t0MWpjooB/MQRoZclnF7ZPP8Du3ag+Af2f
	 RVFHy+GlL6bvcyY9XhGL+n7rvCOZp/uRLqysH5B3U16BF7Dnn4uztoHyOneFNwOXgorto
	 /c3sXK9byYs50Gia6stU7kIzyEtlp4/C3cqtTECneuG0uaqjrKxI3hCiqx6FlkZl8IKGN
	 uIEWizG2xdEqoBQC7+XQlcrskTfLQ/D3R9iuyA5/uH7BToj3dcc0hVHWA25/DQew3aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=R59jNT7p;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE93606A6B0
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFE93606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=R59jNT7p
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso8814887a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704852; x=1799309652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btvJxy7oEoE1h0OnRYQJauh5BFLWY+1qaPEmMi3wEYs=;
        b=R59jNT7pCchkn9kHp+9N5x1jr7c5zxZ2ZAnpDwzGExnkhwsX6Bcv+cqyKh6SVAN2U1
         FVetggnlKHSySCUkm33O/ooB9lFmrNfBb9YMXdRzzNwuCWsIw/zz3FBHRuF/jb69O0mf
         rukqbaK87NdvFXMGdxAWhQ2Ge7C4IfKL73hQKhLmV+ZkMSrrAiNGqMp2vnZXxhOgolrI
         +vRgoO9sL7rJYCmDcI4URrE4eRt0zLnGWM8N21UAy3mFbsDFRIhPGAIdxm6N6r5svI6p
         /7Wz9MNQ6eoGbpEo/FCmPfnOv5rmlA5C/WddFo1xEFjU6rZ20BzAC7GpJKaKZV8nXawE
         lmUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704852; x=1799309652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btvJxy7oEoE1h0OnRYQJauh5BFLWY+1qaPEmMi3wEYs=;
        b=pjwTiLexfbgTZe9kZDNvj/SncpHJcpyjREYaK8Vi3IBvAiuHW0AIPYk9ob2znJkeSZ
         iElWwNBWzGjey6s0luTEG9/J0V3LM3C8bfXyho66klVXKCPcs9ZzYkgPl/gu0HhJFH4B
         7qcNAy6V5WqYofvQBf5FMafVcQenc3M0ycqChAzVz9ufcym5ZJQCY/jtPTlqJCetDkrW
         ZHpGDhsb+2f0lt8Q0ur0I81VOYIZdJv+lYShWxD604mspuRAv4BZxi2J92YOLbk34a82
         nS93rYGo3gsV4vbytbrmm6kCZ8xq6yIgpoKfQ37GQr6J90r6ENe+NjBbo8nn/uQ7w0MP
         GEOg==
X-Forwarded-Encrypted: i=1; AL+hErHrs4aefajLLfMdGK8KeJyAcmKXDJ3nNWuj+ysuE+KvLK1vpQo3vNlNbGNtBkGk8QHwbKvvf6K/XNfhYTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGSTzMydcv31O7qlZUZcODKZNehdv/cJa3gqAZlB75Jz5LBJTk
	2IB6oBMuiqis8YYVgJn33g0+EPcCUwl4tcBmr2TTbRz+NTyNGNo4atUp/LdQjYERmaU=
X-Gm-Gg: AZFdTZeZi76ROtgfNCqJJj414AJbrvO1TLHnGW6c2bcqZcuP4lKoBNKUQ9Rk02ErE2s
	POIZEL3XtkjxB3JX08rb9fD5+GVj1WLwsEP9LseZ54omKTpcMPoUJSZ9t5KrAWcdG8qp0H1t1S3
	MENHJCOvmFGGH9mbnUt7F1NEpQmJdh80pE46FYdyV41tZ3cxD/zXTRrszgzgwV8a4SE3yC9uk75
	dYQUSfSN1NNNtjxjUmDj0exhSBbO0gHnkewCWWYjp3oiirutptq/PVFeImzddvFVqtsCTWuoPAa
	deTl6WCD9CrXf4S6e299aLbCEpr/sAnF4UuwRJlifMCQwfyJ2wWvBaL6P7t/0GY6ofez1XLmdz4
	HSgKakK/iBhL1lm7qy9VauGZYqaKDcY4YeDflThMK/83l7jRUUC5RcEzzbofK2GBpjVu3T67F7y
	/ZDDo4g2OOWMXYI8e4QQ7GlmeoHOApyFKI7cYPax1+VOB2+1fQGh+s5NMFovbQltF6PMKU82MjR
	tiy0o/JenrjhhrsQDdNrti5vvUfnmQL4kfJcHDxhIh5HKFzsCEB1lojDyL555UICGmAYWjkzlSe
	IzkIJZCr5lVJGXauW10RE8x3TXCX3mjq0msWq3qABGkAM6Mq7MXndhMpMLAh5FxDSNCJ8YmNSNW
	qMqc3+Glgerxra9rKHOHlWXookpodKQXQmDWAOgI+kT+wrB2e58Lei9TEbUhEtG9UhHAhFFw=
X-Received: by 2002:a05:6402:a6cc:10b0:6e0:c64f:7ee7 with SMTP id 4fb4d7f45d1cf-6e0c64f810bmr1447801a12.24.1798704852239;
        Thu, 31 Dec 2026 00:14:12 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:11 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:02 +0100
Subject: [PATCH v3 4/8] dt-bindings: display: bridge: Document Pixelworks
 PX8618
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
Message-Id: <20261231-px8618-v3-4-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=3483;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=t6DmSFlB1U+CMAz9SVQvs4kecGpKJrPOkNg20a7gnBw=;
 b=TuLY6OKPJ9K7rJM4NXbE7wBPb2nCMwyt3leie9R9kbvj5o+0flo0hmdfi5qScW5cJ+QgUhYP0
 bScQaxWz+I9COaHsB2joKKyUpKtX1ujRidyqdIPs/r36LON/NWLmzFy
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is an IC that sits between the SoC and the panel to provide
adaptive tone and brightness, color accuracy and HDR upscaling.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
new file mode 100644
index 000000000000..34334fcb9896
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Pixelworks PX8618 DSI bridge
+
+maintainers:
+  - Luca Weiss <luca.weiss@fairphone.com>
+
+description:
+  The PX8618 is an IC that sits between the SoC and the panel to provide
+  adaptive tone and brightness, color accuracy and HDR upscaling.
+
+properties:
+  compatible:
+    enum:
+      - pixelworks,px8618
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: Clock connected to XIN pin.
+
+  reset-gpios:
+    maxItems: 1
+    description: GPIO connected to active low RESET pin.
+
+  wakeup-gpios:
+    maxItems: 1
+    description: GPIO connected to active high WAKEUP pin.
+
+  ready-gpios:
+    maxItems: 1
+    description: GPIO connected to active high READY pin.
+
+  vdd-supply:
+    description: Regulator for 1.8V power.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          MIPI DSI input port
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          MIPI DSI output port
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - reset-gpios
+  - wakeup-gpios
+  - ready-gpios
+  - vdd-supply
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        bridge@26 {
+            compatible = "pixelworks,px8618";
+            reg = <0x26>;
+
+            clocks = <&pmk8350_clkdiv1 1>;
+            assigned-clocks = <&pmk8350_clkdiv1 1>;
+            assigned-clock-rates = <19200000>;
+
+            reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+            wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
+            ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
+
+            vdd-supply = <&vreg_px8618_1p8>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    endpoint {
+                        remote-endpoint = <&dsi0_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    endpoint {
+                        remote-endpoint = <&panel_in>;
+                    };
+                };
+            };
+        };
+    };
+
+...

-- 
2.98.0

