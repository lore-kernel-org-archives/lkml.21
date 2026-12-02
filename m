Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240154;
	b=XMw71X952bE+JzsFR0nuQdUS8uizmz9Hljd4dy6xga2rPoQ/rd6atSOFdHru8HZV2CgP
	 SDkQc14qh8+2nBxrjNPwAocLc2NvrW/6gfwaptdo3VhGmb7FIZVM5bIF88qW8OZWJIXwr
	 gPtpmXbPTBWHo3w6Ub2xSeu3GGTvraFY4A7VYNSzacdPfqh8cJBo2hwWXOTDhAZrrlYp3
	 Lp8emXxxR5ndZNT+gKI+O/89YbjCFvqzHsISD1wvV7DseQR+6UNWZS5pWUar4ArRNh8jN
	 WH/IJ3KplU8iCCJDS17h7I+teT19ZvJFr+6koOgFZ2nHBDj86EWaM1yxdko0uunmY+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ETGk4/e/N+7rdm0rPyXWqm2Khh9yZShHkjneLoJkU+E=;
	b=ik/0ZifvBrEyoGjjBoPSmooHD+WJAEor5bWYKucpELKAjwl9m7/ePybPb3F751uptxYK
	 3Pqi6ReMT034dxP7NpD5OnPanQZm9PRz6PzcevR4Sgnoj4Bprhl9WGVcuitBPPAFT7h0F
	 xTtwtDjK5fRrePzbmJQo2ius6VowDhrt3X69qIBKetDAPxgwxFhXA5GhPqf3PaMkV4iIw
	 uPoD9HjnLtc02xYaJe32egjIEjg1KDo4q2mkI8jv10OwGrEZRsuUZt0dKKcDKq9zSCUKo
	 mfG4ajCBYxZogNVq9FcTO69cSX4tCBKeFmikAtfLEJWYFAqyNFUPdkgAdW3R51jQrhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J/SvqJqG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9984C606A322;
	Wed,  2 Dec 2026 19:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/SvqJqG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1DD1F000C1;
	Wed,  2 Dec 2026 19:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796240154;
	bh=ETGk4/e/N+7rdm0rPyXWqm2Khh9yZShHkjneLoJkU+E=;
	h=From:To:Cc:Subject:Date;
	b=J/SvqJqGoQEjQhw6tRuA+fI9dq4iG4s9WyNVYs3dl8zsHKrrUOaDXD+hALGUNswb0
	 Jm+SPIK1qtRqHz/Npgl18f8DSkl45NUM8GFFVWgcwjjr4COOYSrGfUHoY6r6tSBYe9
	 aGmlEG7B5Z28JEAU0kRLNzfJxaUgLrWYifd2RC5ioqPEvYP+a6Ju8PNefVrmgYzdHV
	 AtqEgGJRRvbiz28K1TV0C4xVXUgqqWU/QQPAD711hT9pkuCdglwmRkeAlOxBfFoUXf
	 ZybpknhEPcOsVkJLcvT61qvUSUtXFGiHTc1f9D1O7PjVAeRLpJ25tFZlrwvnF+pvwq
	 kZ50prPXGStDg==
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Sam Ravnborg <sam@ravnborg.org>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: display: Split out simple dual-link DSI panels
Date: Wed,  2 Dec 2026 13:35:32 -0600
Message-ID: <20261202193541.499280-1-robh@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Kingdisplay KD097D04 uses two DSI links on RK3399 Scarlet. Move it
to a simple dual-link DSI panel binding that supports 2 graph input
ports.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../display/panel/panel-simple-dsi-dual.yaml  | 72 +++++++++++++++++++
 .../display/panel/panel-simple-dsi.yaml       |  2 -
 2 files changed, 72 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/panel/panel-simple-dsi-dual.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple-dsi-dual.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi-dual.yaml
new file mode 100644
index 000000000000..71400833fc22
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi-dual.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/panel-simple-dsi-dual.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Simple dual-link DSI panels with a single power supply
+
+maintainers:
+  - Thierry Reding <thierry.reding@gmail.com>
+  - Sam Ravnborg <sam@ravnborg.org>
+
+allOf:
+  - $ref: panel-common-dual.yaml#
+
+properties:
+  compatible:
+    enum:
+        # Kingdisplay KD097D04 9.7" 1536x2048 TFT LCD panel
+      - kingdisplay,kd097d04
+
+  reg:
+    maxItems: 1
+    description: DSI virtual channel
+
+  backlight: true
+  enable-gpios: true
+  power-supply: true
+  reset-gpios: true
+  ports: true
+
+required:
+  - compatible
+  - reg
+  - power-supply
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "kingdisplay,kd097d04";
+            reg = <0>;
+            power-supply = <&vcc_lcd>;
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
+                        remote-endpoint = <&dsi1_out>;
+                    };
+                };
+            };
+        };
+    };
diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
index e1af3cbddc35..ae191bca494a 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
@@ -43,8 +43,6 @@ properties:
       - khadas,ts050
         # Khadas TS050 V2 5" 1080x1920 LCD panel
       - khadas,ts050v2
-        # Kingdisplay KD097D04 9.7" 1536x2048 TFT LCD panel
-      - kingdisplay,kd097d04
         # LG ACX467AKM-7 4.95" 1080×1920 LCD Panel
       - lg,acx467akm-7
         # LG Corporation 5" HD TFT LCD panel
-- 
2.53.0

