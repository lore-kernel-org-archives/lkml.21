Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733728;
	b=X390ILWTA8wpvR65J7cNOl3tYE0V+8Ypus/qvrC4BIXHEBB91ItOs0rwD5ed3IQUpPht
	 vn69bfVTthNQTESYQJyhL4iJN2KNKFLPxVi3H+tBTt56jfDLiyu32RUXEMnksZcI7bL0P
	 tfhKJoNj8xRrEJ8jE60SX5X/9DO37gM3TrF1Zt6v4T6TV5kmmAbpnny9dJpYEswcCAls4
	 tL7ePrx8CRlH/htoH5ba4JftNdbvcCDF+FPPOkUg/z9L01+s9lMmdpDu/G/Vpmw4JSrIA
	 a13ILOKiDS597mMH3hdEQuN30HCxtPWvbL+PdDikSkzrCIBUyS/F3L1kecorxH5TUGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1z7RmYK1NjDMEO9+xJDI+w73bgLEkLKZ4jmIOyAvUDw=;
	b=lvMMD2bga166LCJMv7owgGQidZx2/RgrKkd00CqAvTusV57L8HQwlp1OxuI92+72FFzf
	 2o+/KCVVZTn3kgKUdI79nss1zskmbWK4ru1suAhU0hiVcPwyfB/mCh4SuS7stU5x048Ds
	 hruuNlu9IkZh2EW67QImKID6E8cB6NYUyp+50yQBASCwXNbH2aoyuGSzuJEgUAwGWzbua
	 gAqapVRIiz1w1Qiu9vWWiuGNAvC1jOsE3f+FNLKNqQpr6WCKmP1tQBCN4wjIZCyIj9O2J
	 /4b2OPimhBWPdCLoOhAyte5d5GDVYOA4Elc67OFJkbkgKAA0z4kvz6ygvUQGNymyiig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltoKRnry;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944C2606A689
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 944C2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltoKRnry
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c526cd606f0so504287766b.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733727; x=1797338527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1z7RmYK1NjDMEO9+xJDI+w73bgLEkLKZ4jmIOyAvUDw=;
        b=ltoKRnryFy8JqH8y6ZNCx6KVZmAxtZzjmKndykiPSzRusmVC7jDI6mytst44rvIlfH
         woAaUbCayX24x/0rcTisYifWqTJOhK9Loony1tAtWzi3hCe3uvcCH5PMQ0YPClCNPV7z
         awHjxHD8QbbX+f/Ap/QrF6blhBHTTE7bCi7p9TGBeWSf0222nM2SUE81tBSHHhi10gwz
         CbCWNS1cNGV0H9F/D/h9w0gEFYkm374YISsMO0DGfRDBkhiZnJGFE4ZaDEpsrHNDGKzE
         IFtI3Lul1Y5lyhUNXC/oUi8ADHXnZ0hL3xqzaUYgE49kLLVzQew/pQ2Fhkcon5W6yWeB
         QuPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733727; x=1797338527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1z7RmYK1NjDMEO9+xJDI+w73bgLEkLKZ4jmIOyAvUDw=;
        b=LkZNBJC1GJWuP9kdGI5/RIEeWd2jvyUoa/4jNsUrdZmefJhUCFDKvP4kN+XD6sfbou
         ViXMQ7BKXYSsrH0jctVNMf9tasIwRrVQqS3vMnJz71+Rmvrsm8rY1SL+SKt1yLSsUgGW
         sAoFpQL1/1l0XQ6bkC6Iz3guNxX87nfxNZs3PxGDW532rC/l8tTK53bU65jLg+xlTeES
         EZuJyqw9QrWKtUTbJzR0WgLHsndN7nKb+ekKf/58sVs8mYtsHG5LlX2kLrX8aUnSuy/f
         Ooya95wjxBQf12dRVKXoA70PCOCCLDTBTOPzZQfMkrFJkGjyQkn3tvx1nw1BSIOVBXJr
         ShRg==
X-Forwarded-Encrypted: i=1; AL+hErH8PzDqIHkEoGKiulaHYDST120CatJsLOCFdIJGAXfIUvImdeIuBLZWuCOySdTJdh3Eko33IDcCA51HMxs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M81I4rJgzw3q8bg89QCvk/ABVc2IW086l2Ya4jDEs2hwfpKKo
	9MtvAIoQew+S//pwERGeJi4sco5U7J4i+Xve5SXOxrtwTimXIqi1Gwin
X-Gm-Gg: AZFdTZen5WPSEZ/DfWFWFDs37LvJj0Gv3lTDVIHFztwUSh/wIhSNAfGMV/xkgKboLB7
	uBSiWmkTca5MYoznoK9vPv6Zy+ddocrYVy0EoUbo8CF3TRWKToORpRSyS97GjEy1h/u7ejVe0sf
	Li8nPfKoJB5Fb2QbIoOCYiH57F9QRplHyzasSJ265tbN70l/Wj1TvWQKgfUtdxscgoTSjGmCykF
	Qa8nAJt75TfzHUKHGGzxyQCVS0V+hABfNmQRhtJGFO3y2aeEJ/kLQfgkuBhbAFsazP1aZzs4JOb
	uHSHbC4jz4Yq0C/mNkwRxQJg1zvh/o9oTGpWdlUluluKUZ7y+11bPb2Gg+Kp7bXMsHuYArjoKQv
	vgXHbz50WVSJRL9YyvnUqG2NMPkIFSLrQVTXxXyn7WhXyEw0xqjXyaqtnKDfrL7qhyQssEMf3VO
	cB0FnQvvNO1CZXeWQfKKJQ4tdKjiFOBIt6kdO7Z1Wex/eA4UQF+eW845f3CyXQNkIykiVMqYFGe
	PBB365vtkvQBsGKV+uv8hn1J7i1F5z9guacLtarvpuCxEdVXIIG81D5293NGHIVF8ncq7/qxeHB
	rJVJ/10MoS7zOsSTUMTv27paLXKjiKBi/8B6s4QuJNosYAPqcO6dm74Hpvy49mvTSVgM378AKdv
	eMogv8Gr7SQ==
X-Received: by 2002:a17:906:8305:b0:c52:75bb:c86e with SMTP id a640c23a62f3a-c5275bbd3e9mr547675566b.26.1796733726941;
        Tue, 08 Dec 2026 04:42:06 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.42.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:42:06 -0800 (PST)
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
Subject: [PATCH v10 11/12] dt-bindings: display: tegra: Document 8-bit CPU parallel interface
Date: Tue,  8 Dec 2026 14:41:40 +0200
Message-ID: <20261208124141.181932-12-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208124141.181932-1-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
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
 .../display/tegra/nvidia,tegra20-dbi.yaml     | 108 ++++++++++++++++++
 .../display/tegra/nvidia,tegra20-dc.yaml      |  15 +++
 2 files changed, 123 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
new file mode 100644
index 0000000000000..6a34202f80765
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
@@ -0,0 +1,108 @@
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
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: Video port for RGB input.
+
+        properties:
+          endpoint:
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+
+            properties:
+              bus-width:
+                enum: [ 16, 18, 24 ]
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
+                    bus-width = <24>;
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
index 69be95afd5627..a014bf0dd508d 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -76,6 +76,9 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle-array
     description: A list of phandles of outputs that this display controller can drive.
 
+  dbi:
+    $ref: /schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+
   rgb:
     type: object
 
@@ -155,6 +158,18 @@ allOf:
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

