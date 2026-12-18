Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611174;
	b=HMzpv2+YpGgih6PaRLJ2Z2DO6h6ICrNS6ZzIx7Kq50ILedUmBP+fmnbNEJisWVl7+Mhi
	 kR09lMV7ng/qtp+pGvIxxXiEYd6WK5Q6g0sPE3PM9KYd/EvYhzsk0jTIWtB7S7K28xtqe
	 mb/2QDBEpfLD2JTrcvKNhPxUQvXJiek0Cx+ExWegDfII0Npfg8zW6jv0lm5Z0BMVvI2qe
	 8lQMWe2+TUDukT/pfMshEfeTI7NnNuUwsAP6gZW4acysbMrp+pVVpmSl60R2PGl3QSvMG
	 LWcU5OZVo+Bj3m6dSxd6K5KePNA2HKK8ZLOPraWsNQa5MSa9cYXnPkUqpURFadmi2OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UaknXzyRgWK9mSUoAF9j+HngEq6GFjVjxP7KzIammDQ=;
	b=Djvws1FQvXeC4rSkVMkLgXi1OIAHZ1zCyre/5Q3lBETJnSQ3IYRplCjRqy5Y311EKJ28
	 kK4mrLba8q1zCW1gkHnAxQ1EqcdE6pEA8oFVP0RLuBJPc6PlGW7xDCOMs2TGAKjp2bpFX
	 m/6E2sYAEXf0ooK5HAX8mKE0v+EuMcABf1wfLi94FHd0e2bBw2dEpOB5g4qDnmv/RAkDx
	 SB1kQ1eHLFZtdq6evG1mDTWartgADsV+tTADum+ZIEBkL5g2l5WsrYf8dwSgG5Bt4Njw/
	 eR9+JcXekMQI0JYuw0UZAQ8SxrRZaroq+CPzKWF2FyNUnQwFPuveRjhNOsP/xs73/eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTMPfcdQ;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04BF606A6A6
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D04BF606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTMPfcdQ
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3bca49451cdso11470361fa.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611166; x=1798215966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UaknXzyRgWK9mSUoAF9j+HngEq6GFjVjxP7KzIammDQ=;
        b=hTMPfcdQXssaB7r6eofvBa+isSJTL+iYc/Ds3kwTKfNAlp9AWjpDJ2J9OlyrtGmwXI
         8U4+5N8W/LroiLHc7QsOX7mLcOZmcGJI58kDfOzTPWv6QtQaDO85nh9ga2r2r3L96wy0
         WrpHQcX2jIpoE9lBdPdGUV02y/HS5x+mxU8bNdLmO7MMfzqF4RyStBCi7dPriXVPJ/Xn
         3MhQfmDGy8sDz1MyFQ4Mezi62pvFXWcaHJmrVo9nXTTtwv/sWU4H41CXZOQKBHPBIfUA
         SRnci0GA8lsvqN4cktuaAgH9b0x9A3gfuvju76lKXDsS+B1N++rKW3+Ukw1Iqy5TvQ+t
         56Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611166; x=1798215966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UaknXzyRgWK9mSUoAF9j+HngEq6GFjVjxP7KzIammDQ=;
        b=mxhT/9jfylc8jtjGUbMFtk06TCLESavsTylIQdsxV/0oGTZ6YXrFGd+jN5CcI7eK/7
         GRw4ZiiDXpR/roIhZC1sYjCpc7gI31maDonKaZwjZi1rkHeTS37m7MBXkdifYOGXj0X4
         loY9S9DNsvJApXC2WP5cqAI9i3mzIO7Zm1RhEoWMHgUikjSxCI7Kiop9tVbN6iJD0IYj
         IraVMeAW0+Vs85q+aVNF7dv7npXr1aLU7AjiayOBc/n2elpLpdZyJdf3xkL8d8Nc36jQ
         vD5De2YjYBghF76ajJpdU/HhcLKZO+hMtqc/vq2ZdDk2T44l8+4wFIiAnLNyWRY0HdxR
         v0EQ==
X-Forwarded-Encrypted: i=1; AL+hErH1B8V0tCQERv18bPzwVt6/sPm4y3ITnCKNhMoxY+8YFpO9yMKZt0lfvJZrbLrgDFjrekJArI7sXcFftfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH1i4/J87xHXt1lfZcSIpFNTH4Xk9j+xoDWprhIIrD4yBm8QWO
	2/i5TYrF/TE7F9378WXhIYzuqAvtPtDEbxFiUFVYxYsKvRs5fJnhYyuG
X-Gm-Gg: AZFdTZdLmAdou6BJu8sIvysGSBX7OYE/FSsVI0DuFtjKUTmdYbLETGcfhKYzCvFS5hX
	m6DFOayHGCgti7M0e3sJl7c1Z4GLJsMTIDorfW++4ymtndeORrr0va2u1ZswYONWgm1Esi5sNkq
	fo2eNRusywct01LjbaS5hohOOxUr2Q4ccWaRqjNYpAhK6zCOTblG7wgJHwczb1Jk94Nzjz66HTj
	ycLTQGxUyTx8f0hgUQfEOHYKrASRBmZnpjAliOgX4JfUTC6qaIcXAO6UYgyrmb3VhkUQK0+nPRT
	Q/09qlk29r7HRyn/FEGpYN4NEr7iV+usHYMXx/dz4NjCGJFdqDDRDYP++4RSJpdHnQcBPDdHdtE
	M/rqDNVzkjSWaSD1LN2KP1oGMFwObS2sZFMWJgKVgLxgYxJAtxgdUuk0u9W/w3PrFhiBwHIxIVZ
	rJzwV2Pr/OOaKTlmXBmBs94R0AJXc/RM+6xUg5Wiyyl4jWrtxK+4yga+YkGCwOizTmS+8MiM91B
	8XYD2PUEUvZamW+rqI63A6gQqy9um183pXDQY6CGaaFDdZ1td6qSJLXz5oLRMWN6BEeWruBdcpZ
	np2Y9nKdhjrYnIskoyj8AQtvOIEAVvmMfLa6v1zi2e1qL5V0jGpK4kdxatVcSzoUG7wzbbob6cF
	W+0xBsWOJH2lLoj6MFVNsyqTkGm5B5Ho=
X-Received: by 2002:a05:651c:3135:b0:3ac:a2b0:ac56 with SMTP id 38308e7fff4ca-3bcdf897114mr8122541fa.29.1797611166042;
        Fri, 18 Dec 2026 08:26:06 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:26:05 -0800 (PST)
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
Subject: [PATCH v12 12/13] dt-bindings: display: tegra: Document 8-bit CPU parallel interface
Date: Fri, 18 Dec 2026 18:25:06 +0200
Message-ID: <20261218162507.144870-13-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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
index 0000000000000..e657c9eb3b744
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
+                endpoint {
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

