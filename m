Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436246;
	b=K6XfVRDo7zseuATMtyCHyOW2Tq9obrijE/XQIXSYUbK3mTrvNNH9FbUbPWQBOD84Vu90
	 HIvYMRkB0arO7DcMVzACXeUKCBX7M9mcf3BbGvRnMK80ycx7yzBhXD9EI76c7D60GXHUw
	 jCZbB3YjZUA9w2vYblY+58CzP1hKh1E4he+mzaSlb+jKKitBeAq7EdXXeKKNTiNnGVUJ4
	 L9GT+SyJOANkdKEB8D1mEE/vIpT7yahDqf/iEFqOnPfFgmJriaBInxQGXxr6BjD4PjO6o
	 3qsGazvvf7jGFK0joKWs80OtWXRqb/tjjOI2ST8/Js+xLZVqp5zRqHX4YoNd+C4BL2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/W8h/WdNXYIq71T+D3GRJv0e6o/o+mviQSbDdupt0x8=;
	b=AuB2BLtmA9DF8Gdb7bbOroW2v84YxnpX9vW6fNsOw1676/aw4j/BX1WKedkzvJ8ORt0j
	 G6Q53CBJxvMDtjIeMVhkMiJ7FV57dXefAvZTiQhgQk+YKLPAAqwYk9drMA17RbogX1IKs
	 zefrzg8hS9IEJsyDC9sFdjpkiWeM/QJUkI/4TyNyKMPxpLUCOJnpiifYtDfoZIv3ZMEt9
	 YLo9njqz/dSB8YOmHwR29aJpOZYZ+ZiyQECozD7tqo0T8fhGQJ6dDIhVQp6lGjoKYSfxu
	 qop2UPaAvNuGXbPRDmRxYUjJ4cGjJ57+af4I9F/64uuEV9gm1jyHe4vNN3pskqXZKSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rdt9uTSg;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22CA60A2605
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A22CA60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rdt9uTSg
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso1541198e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436244; x=1798041044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/W8h/WdNXYIq71T+D3GRJv0e6o/o+mviQSbDdupt0x8=;
        b=Rdt9uTSgMqGmFPuaBCREn/H2C7AuaLx/EGj9k8U1hOVioE8aJsNKxoE1mTQ/8jbPK2
         5Jj6Liyv+OHoiL3nTcB59vRa138zbEth9i9bRX5PPfFMLyqPmy3PC9cQLBzPZK7SJsW/
         3kxVkeUe+bc1Uxgnie/HsGDCzJrYkT7Na2LCXj6QwjWz9V0BvBW+F1Ja3oK+E50mMZLF
         VDOdAzSepXQQqbZErP69IGyboa+XPvDCmVkR3FFBta5VnP2PP5YhwnwFDz55bM0HzoR8
         aI+03v0MF293xZjAFtydTjlUsD33Ayo+tuqOaxr/GBXmEV2EOGnRPClYsi0JhNOS6VGE
         YjDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436244; x=1798041044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/W8h/WdNXYIq71T+D3GRJv0e6o/o+mviQSbDdupt0x8=;
        b=aUIw9VARqiK4ItWOPYv2Bvzr36YQ/aZGM0A2KBg05CORkeH/ob8mV7J5oAWC6OLacW
         MYIQNqyy7DXXJytRKaufJtI2E5tGEvczob3GdUc/J0tJ/HjTK03/WeBd2kjB5EqYKeJY
         YT5qNp9McRQIBhtXofJZl4c+7KkK7nsrdABQNX3c/7vPrQiIuMm+AmO28UNCccUKuM9C
         LH3yuO7kc1HKXpHn5hXjeWDTmebvcnvnS3BpjWHVUn6UhhMuEHZ5Gj9B1PVzB5KMZmKj
         ChUJY3ZQ503HS1kjHhQ5XytCbwItR/3dWPwvEBLiqod3sfrieMFfQvI6fRWNEFokAWb4
         L0OA==
X-Forwarded-Encrypted: i=1; AL+hErHYEjB8vQtNVqmlpbNs8J4tgZQf4SqbeUBka8kOmCmUnAu7f+b27yj2JmvhHJCdKNDAobi67NlUbeBxfWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZsAS23PPJddMpqX0vxXkKloPl5RpNStU6v+o0dNarp1yNQS6z
	ZvjNTjrrjgQIZbVaRJWrNm/05DVZK/gizv0KfWaTMD3fStsdQO/e0OvM
X-Gm-Gg: AZFdTZe2yn0Nm/0AImx5RvVsN/UcbstXzWr7uZRJ7CXxsMxAwp8/qkgqohLsQgYEo/0
	PjRlVPR9k1e+LyJy/6N2F2K4gGz+yxdpwoGT0xNQyxKwzAfvm1iVDefRaosurnV4VCcgnHM/Y4S
	O+xfNsvpUW1NiKw5cNK4RWO7yTOPHaA2F2bP4ZmggmNAvveQx6UrHhp5i3slXsaJWjLsD7PNP2j
	mW6wRikCgy0yBajvvZjI5T/xplCs/fXfNd5JZifqazoV6HUKHwXup6VK1Dz7wwyxLSz47e+5rn/
	Cvripf6z2WE0ngx6LD2114GvetWzpguDKsHWfurT4GOsa7w2XUInF1ajtpZy85ZsAmeKeXLb1Zy
	x/lXngY8aqKwzPDPHJ7N16raUch4hgU8aCPrM0K2AnrwhairnYVJP3KdnCCFhX3PppqX7J3dVgW
	TmuFTOBITgG+kznvhNBBJmztQk4Vv5tAaBnWUBuYQ1tyU0Pb0kxdz0jVP8IA3W6qZ9aRbu+iKd+
	INqkIWdtdwX3d2YAlYAHQEGL363v3JBaWYX/2mlHHSdQhkESBPXX7fZi20IhdfeuPTz4FDhtqOc
	YBh0eE1BK0pjfFpCNKtjVoKc8IUhzL48+3nJ7YH3qaExSG2s6pXjrzB5km1upHzdLVO9awiMVLL
	mqYqRD4My+UzeMxTW55TsBYZJUzuhRbg=
X-Received: by 2002:a05:6512:b92:b0:5c5:4a98:6b6a with SMTP id 2adb3069b0e04-5c54dbc1eabmr787627e87.8.1797436243786;
        Wed, 16 Dec 2026 07:50:43 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:41 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v11 12/13] dt-bindings: display: tegra: Document 8-bit CPU parallel interface
Date: Wed, 16 Dec 2026 17:49:55 +0200
Message-ID: <20261216154956.405944-13-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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

Document 8-bit CPU parallel MIPI DBI Type B interface provided by
Tegra20/30 SoCs display controller.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../display/tegra/nvidia,tegra20-dbi.yaml     | 97 +++++++++++++++++++
 .../display/tegra/nvidia,tegra20-dc.yaml      | 15 +++
 2 files changed, 112 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
new file mode 100644
index 0000000000000..fff34e58756f2
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
@@ -0,0 +1,97 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nvidia Tegra Display Controller based MIPI DBI Type B interface
+
+maintainers:
+  - Svyatoslav Ryhel <clamor95@gmail.com>
+
+description: The display controller in Tegra20/30 SoCs features an
+  8-bit SPI interface that closely resembles the MIPI DBI Type B
+  protocol and is referred to as '8-bit CPU'. Each display controller
+  provides two such interfaces, which can be used to send MIPI DCS
+  commands to initialize and control the panel while image data is
+  transmitted via 16/18/24-line RGB.
+
+properties:
+  nvidia,interface:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description:
+      Number of DBI interface used, 0 - primary, 1 - secondary. If
+      property is not set, primary will be used.
+    enum: [ 0, 1 ]
+
+  panel:
+    type: object
+    description: Node of supported panel driven by the bridge.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video port for RGB input.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video port for DBI output (panel or connector).
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - panel
+  - ports
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dbi {
+        nvidia,interface = <0>;
+
+        panel {
+            compatible = "hit,tx10d07vm0baa";
+
+            reset-gpios = <&gpio 175 GPIO_ACTIVE_LOW>;
+
+            avci-supply = <&vcc_2v8_lcd>;
+            iovcc-supply = <&iovcc_1v8_lcd>;
+
+            backlight = <&backlight>;
+
+            port {
+                panel_input: endpoint {
+                    remote-endpoint = <&bridge_output>;
+                };
+            };
+        };
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+
+                bridge_input: endpoint {
+                    remote-endpoint = <&dpi_output>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+
+                bridge_output: endpoint {
+                    remote-endpoint = <&panel_input>;
+                };
+            };
+        };
+    };
diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index 77ed36ae881f8..f0609624e2fd9 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -76,6 +76,9 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle-array
     description: A list of phandles of outputs that this display controller can drive.
 
+  dbi:
+    $ref: /schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+
   rgb:
     description: Each display controller node has a child node that represents the
       RGB output associated with the controller.
@@ -170,6 +173,18 @@ allOf:
             - const: wind
             - const: wint
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - nvidia,tegra114-dc
+              - nvidia,tegra124-dc
+              - nvidia,tegra210-dc
+    then:
+      properties:
+        dbi: false
+
 additionalProperties: false
 
 required:
-- 
2.53.0

