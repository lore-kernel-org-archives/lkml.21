Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046694;
	b=a/2LLMlSCaZ4C9wKFE8lk0T4tEE3S5jf5yPZQXWlwg4DyKP772ec8YZ8XjwJBgN9gKCB
	 WVKDQU3oQlbx/YszzVL0p+MVx5JSSNvLKZLvYLHdheUBExTKDc21Mt+gwHaeiU5mbjuPn
	 vaE7KdOZ4rDqhk1EgI2DZ+3jhcpO1r3UvCo9LW2dJEIvUM8iyOptqtOSBmYZ5uvv6GOEE
	 7bsGMW7uMNl0dNhVUbKyya0k0w19byEaPfIfhvy/uUE9HvFj9EGkP5MblA7LL653GFqL+
	 IMq6ycUJFhpuQ8vzXaqReIPqK6zDHmUrdITA5FmB0q66wHUBb4tTbjE8AnycgX80R4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=wPxv47XAtzFHagIhkeHIJK2mjZX6mzY/D0C4vREe4sM0c711x1CwH7yCJueTjtu/xmnY
	 mvcc76M61Mbvo9hVmNU+IVmK5h7zEO5dsp+7xORX8YSvcZMwwYiqK7UZDYvD2nmrtqltm
	 tL6OKjRlSCMxlA7LsOor9k7HNQlrs9+fXGPFra5ZuFRWBeSEZvZW1xnP2bqvGxoSz13He
	 s6g7qAHFDgEODBjC1Vqh99vv1UfKlJuZSDs9P8NooAoOGCoLNDn3kfci4H4RCa/BAidw+
	 TUVUec9Qcpm8omwhwfNza/E2w3XFCqspwnqO2Jm691QoF5nm25yLN6EZOrNYWie7J/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uROUsi91;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE46606A697
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE46606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uROUsi91
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2bef5e0bso8934435e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046692; x=1797651492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=uROUsi91cp3qUP4lQTF28Hz7Lc1IMjH03czO8ioO5uectJ1TLWlv0jolamXCN5x8JU
         41ct7g4toXo7AWtMO4K6lbnt5Taj0QZrVjM+4IlBOVEG6haPZOGs2NuqA15l0CtEBI5n
         DYV2/AtWNJawO2o/NxjBWgy3C0hCO+6q7egKHgKeIk2riB2CSJSIHCZWBks4Hnj75SAW
         qR77jqrgeAveuBQSxoQ4C5W2w8PFAeqMyuSKT9oSbCINp2LVmc4bnNvbsfhGxSQVQLEc
         jwN483e8hGkXsg13LeoMlvbb+egCXMlZ6FAuyFDoJaOqacwYvSWtd0KrWKEQSVqa8WZn
         jJBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046692; x=1797651492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=vQQtvsP+N17NQJaIb5vcZvLxCZZvN++CnLOlB6AExAgu1mmKBvrf4JGz9SbZxma6i6
         6CaQRqRq3TMRGwdMtPCdLm7SDnAfHaPXav9UxvsZQ7lsqhedlQ8AKjZ26qU4YbDadjMD
         rAn/BaD7m2W9dZLdGI0baZMWjut2GADj+7G9s5Vp853nS2yIHqJPjJlmxH0I2W8dOMVm
         UabO0BaHtM+6YSwaO3rsv6pdMs8w0rCp9RoeuE4az+cIyTpKOS0xPaPhm3W/HgsfahEl
         AXIUHPuVZN+86ZxQBhZJhD+suhTPLxjwerOT51B3bsFKPXXonZgDhCRkZ+mHOtMZJG0f
         Q4jw==
X-Forwarded-Encrypted: i=1; AL+hErG7AbK54PnSyhSbYhFS/pc574JeTJvj30XeLA/W7X3zFJtkbKWm/mFcV+RpIDp/Hlx35490Af2dx4u7H4c=@vger.kernel.org
X-Gm-Message-State: APuU4Z80kdcIQom+vGRO76l5FGEt4kDISZmQebw3qBztgiDYlfpsaVb/
	XGeYJRLwnTcbdnv7uiTV+FNZ5EAjZwlJL6+EFmCBSFeUx+gerMN6kZYO
X-Gm-Gg: AZFdTZfz+pyLY6STPP5mA8G8ni5kUv+TQejEj4q1efWVf6Vdyf65Xrdx9rurj4Kgfvk
	dSQpbjaLRJWq4AyZjAfYgQkQTJLL1Bz9L5CkWz9aKM9/a4+95ujIgQ0MIA4yqrgBET0SCyXkIhm
	1miXgBVOobmsIJUZvwX6Othi0Re1di1+Xt5JIuo5xIh1WcU6cq89f9QyRxb1CWKFfMM5k9UGnBJ
	a46ZXfO4HXH6po4qFA2EtCGba4WjZfYt6cyG90v0doHzGLMwqzp09ntVGkANFnvLDyTvYL6g5VD
	wGZu+tF9/HqLLfngloq7AFQM+AFF52nltRQi8VVfu+m8AuhDeWQ/bhe0wuyWsCTJ/KQeOeqM6Xs
	/Zw4ne/Rq73J40ADzFQaqUPKBDqNdUXJaabrV5EwYEaJ2+Er4dX/RZ5Kmlt7AN5jAyXt5OwyAve
	N/k8Ru7+mPeobxMQGCPmCfQN6c2Wk9kyA65zMQviggVZ9Xue/v2XsgJHzBZ2vCSJEAHFZPU7kaK
	3MW7TLbPF4Fg4zf4ec88dOMVqQFulBwStA2JLOS/8MyCk11193XtVe29m7yDIxHv9VNhpemlvsI
	qhihRW42z848NSsUIjMl9lEqkbAIRpOUndoWROIaoI/tfYEA9b8DRupdLLbGP9i6f+TBwG+SvIZ
	7E1lPdoPmvXdELY7ibOZp1RN2sg==
X-Received: by 2002:a05:600c:468a:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bc34d8c542mr5698795e9.29.1797046692411;
        Fri, 11 Dec 2026 19:38:12 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (91-83-111-125.pool.digikabel.hu. [91.83.111.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm71347855e9.3.2026.12.11.19.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:38:12 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v7 2/6] dt-bindings: display: panel: add LG SW43103
Date: Sat, 12 Dec 2026 04:38:03 +0100
Message-Id: <20261212033807.32422-3-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261212033807.32422-1-rofikcoga@gmail.com>
References: <20261212033807.32422-1-rofikcoga@gmail.com>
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

Document the SW43103 FHD+ AMOLED panel used by the LG V60. The panel
uses DSI command mode with DSC and DCS backlight control.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../bindings/display/panel/lg,sw43103.yaml    | 67 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
new file mode 100644
index 0000000000000..971547c48bd6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/lg,sw43103.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW43103 1080x2460 DSI cmd mode panel
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The SW43103 is a 1080x2460 command-mode AMOLED panel used by LG V60 (timelm).
+  It uses Display Stream Compression (DSC) over a 4-lane MIPI DSI interface.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    const: lg,sw43103
+
+  reg:
+    maxItems: 1
+
+  port: true
+  vddi-supply: true
+  vpnl-supply: true
+  reset-gpios: true
+  enable-gpios: true
+
+required:
+  - compatible
+  - reg
+  - vddi-supply
+  - vpnl-supply
+  - reset-gpios
+  - port
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "lg,sw43103";
+            reg = <0>;
+
+            vddi-supply = <&vreg_l14a_1p8>;
+            vpnl-supply = <&vreg_l11c_3p0>;
+
+            reset-gpios = <&tlmm 75 GPIO_ACTIVE_LOW>;
+            enable-gpios = <&pm8150l_gpios 4 GPIO_ACTIVE_HIGH>;
+
+            port {
+                endpoint {
+                    remote-endpoint = <&mdss_dsi0_out>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..3b8ba73aa2bca 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,11 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW43103 PANEL DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
+
 LG2160 MEDIA DRIVER
 M:	Michael Krufky <mkrufky@linuxtv.org>
 L:	linux-media@vger.kernel.org
-- 
2.39.5

