Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639472;
	b=Iup0wP2yheLz4wv9MuQRvQY0A2qdDlS26mIzGIcdjIAqjYm2Phv+6saSIWYK89SVRSZX
	 FQocLf+xNUXDtiPuykU/G+EYuNThJnfl9U65DCDC1O4OARwUlzTg/mX8JMvM3VRJ8AQXX
	 77HP1Ybkn5dFi1H6vWhDpPWTBW7UuPWhesEv1uiwMyFLpmNpm43PDhxt+dHCwTqm2I26Q
	 WGClEhVyBdy9wu8GFCntaPxge+QeZLb24d7Ojp2ic6rxr9OXccq2QLBSqttJfICsQ6y6c
	 Hftruu0znOmTzg7w2EcU74yru5e2eWt9+5DIKvigndoYDxtq1TaiHKFAGunnsj4yw7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CN9mbyjyE4+xYo8yMcTikWZoP4D97GTZgNtQSO7sZYM=;
	b=yXLQaSLPAwOetmz3QcheNLr3zyOcGcvoBc2Cr/roG+gFU/BmrCcQj/A9XJ4ByYhTPo7V
	 HiiLNyHGwMqB6/WUWOyo81uHl9shxcURLzbz6NEpCsrsKHv1GDSG9gokGKtFVWLUmwRnE
	 0vDPfwDnGBd2fqS+K0GEGazGyFmkPlygatrYU7mjBkZcPY6Wo6GNO+so6uvYTo+91U3tI
	 gb6nlIcHHYXh8mJtOV8NITW3Qq9uLh0prXtbJnR0swSMkFGHQlWp7wnefVlqJg6KfUIDw
	 koFyHBDF0O2SFW9gyzANFBpb/JU1NLX2SAzTaMEkIuxHdpdkifk01oVkRTy5JAtjuug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00Ikxzl3;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EB9606A690
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4EB9606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00Ikxzl3
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso56144485e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639470; x=1799244270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CN9mbyjyE4+xYo8yMcTikWZoP4D97GTZgNtQSO7sZYM=;
        b=00Ikxzl3LRa9lrZ36bpd6c3k8qTGLIOMSwR+/fHhdJfXkPALJKakQQu13RnvBqZwOn
         cZdIqzM/kwvmx6zsSXAggzAElgBpQC1GzabQvWYG0M7T6LIfPV6fuCfcukzQVNfC70V7
         W4KLv6j67XtXDuToEOUHt292bWaNsL7lV5xGmravavup5jgEaKsjz5khZwSAPXHz5nqR
         qMvY9TtfQMxcAPcSzmZ426oH/penqTbS43A6sYd4r2r11NkrFkZ2KvTsJBEkDMzxJ5EM
         Uq1fmq9KwGZcizzij1preU2Cv7sRWcCaNTqbfEWvSHaXAnuUh4GTeQk06hZyf0ugGGvh
         Ff4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639470; x=1799244270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CN9mbyjyE4+xYo8yMcTikWZoP4D97GTZgNtQSO7sZYM=;
        b=qLu2F/jc65y2KKX7r7s3TVSMp6XidMRknJi/2qWzgEgpjn2qlIBav/YbEUnYyAJF1h
         XdlhrAWg4VjXNUnUb473uG6FdYYA350s6w1s5WCMuNHcjU9+cTD2/BZwQ3ELx1VbYA4i
         X9HOQIoA66Fm7EhDJmpx3P4yfdwv7TLIMPEUREijBCfZ9keKO21GjC+q0K0Un+Uz3bvy
         edNDQ2VgTmqCJqjDvpK8XZ9NXodQx0Sak05i8BSWXW2rTgkGnY/DJs4MIde938Gkqa9V
         wpVTgEHyo2RrAudcUXB/mwCDgJnh/zJVC6y+cf+khloWKhSb6YBSlSh79Ygh01Y7ezCZ
         ezlA==
X-Forwarded-Encrypted: i=1; AL+hErG9Zl9pXvGZaK7mJG9MyKxjc5OPYpNBA9oZM5EmQTX/B5vmPHTntyRU9Kxnh5932SFixGZmRxH187idnt0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMt4XEJPfqhzrBHAJCwh3263aIi0BG7iKLM9pzDLd8o85fY6KS
	uVJEk8VIUD1RMLSYQVkvBrlXHortazonV7/oflrF0ZHHBBeV3WL4Zxkx
X-Gm-Gg: AZFdTZf/3uebU/2SGut+nvyiw4mC6FYS61GZYIvZ9O9a6D6In4pFW3Du62Ol6C/FXCg
	32fvVGKbKRNOy8PIQWN6zC+zAiaFxQL856TvxI6c/bVnLlmw8kFMgA/kvjHaHM8EFVPEID+fIGS
	Aw0Hpw0/5TiFVHE3q8LfMAoy2blgzrppPBER/vzi6ibZQZcwob3tNmMvIPJXTvNyY3T5LX1C3Xr
	rNUyToeV1bRmavLUbe00fcIczT0qRYNwMFp7qXAw7fikoTnRAl+JAPcWM2VEOOSPWcSDOIffPNH
	9K3cWSYifHTxwPCJyaEUxK5pWOiGH5waVIu37+MfFPGJtxceg42fXsYkyPwxtK9Uej776Cz8kGb
	49ZESlwWnXMYQ3gfsDrAanqcKUwYtbjo7NmeObsK978HHKId7esAz5yh4RzX/gMlFMKH1e1ak/o
	2zUaRR/fbyaYNoY9XqKqPV0hhIWxDgllNv8E2r9rm8KuqgNJRP1TXbtI1wJ2X9XPN/2EJ4W17sP
	cQjkrH8hK+7BX/kQucijJI0jdlF5A0qPy/Y/dONpukne6qERlgmco0mP7D7+oHQi1LXsn9AbMbl
	A+fBox9sqC8niGMQE2unotSbQqQzkbJN30/TRRwiBw==
X-Received: by 2002:a05:600c:e552:b0:4bd:d2be:c881 with SMTP id 5b1f17b1804b1-4bdd2becdc3mr332898945e9.0.1798639469871;
        Wed, 30 Dec 2026 06:04:29 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:29 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 1/3] media: dt-bindings: Add OmniVision OV13B10 sensor
Date: Wed, 30 Dec 2026 14:04:05 +0000
Message-ID: <20261230140407.72041-2-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230140407.72041-1-illania22@gmail.com>
References: <20261230140407.72041-1-illania22@gmail.com>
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

Add Device Tree bindings for the OmniVision OV13B10 13MP CMOS image sensor.

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../bindings/media/i2c/ovti,ov13b10.yaml      | 125 ++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml
new file mode 100644
index 000000000..eb909f6af
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml
@@ -0,0 +1,125 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13b10.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13B10 Image Sensor
+
+maintainers:
+  - Arec Kao <arec.kao@intel.com>
+
+description: |
+  The OmniVision OV13B10 is a 13 megapixel color CMOS image sensor controlled
+  through an I2C-compatible SCCB bus. It outputs RAW10 Bayer data over a MIPI
+  CSI-2 interface using either two or four data lanes.
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: ovti,ov13b10
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: External clock (XCLK/MCLK) input, 19.2 MHz.
+
+  clock-frequency:
+    description: Frequency of the external clock in Hz.
+
+  reset-gpios:
+    maxItems: 1
+    description:
+      Reference to the GPIO connected to the active-low XSHUTDOWN/reset pin,
+      if any.
+
+  avdd-supply:
+    description: Analog power supply (2.8 V).
+
+  dvdd-supply:
+    description: Digital core power supply (1.2 V).
+
+  dovdd-supply:
+    description: Digital I/O power supply (1.8 V).
+
+  port:
+    description: MIPI CSI-2 output port.
+    $ref: /schemas/graph.yaml#/$defs/port-base
+    additionalProperties: false
+
+    properties:
+      endpoint:
+        $ref: /schemas/media/video-interfaces.yaml#
+        unevaluatedProperties: false
+
+        properties:
+          data-lanes:
+            oneOf:
+              - items:
+                  - const: 1
+                  - const: 2
+              - items:
+                  - const: 1
+                  - const: 2
+                  - const: 3
+                  - const: 4
+
+          link-frequencies: true
+
+        required:
+          - data-lanes
+          - link-frequencies
+
+    required:
+      - endpoint
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - avdd-supply
+  - dvdd-supply
+  - dovdd-supply
+  - port
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/media/video-interface-devices.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera@10 {
+            compatible = "ovti,ov13b10";
+            reg = <0x10>;
+
+            clocks = <&ov13b10_clk>;
+            clock-frequency = <19200000>;
+
+            reset-gpios = <&gpio 93 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&ov13b10_avdd_2v8>;
+            dvdd-supply = <&ov13b10_dvdd_1v2>;
+            dovdd-supply = <&ov13b10_dovdd_1v8>;
+
+            orientation = <MEDIA_ORIENTATION_BACK>;
+            rotation = <270>;
+
+            port {
+                ov13b10_ep: endpoint {
+                    data-lanes = <1 2 3 4>;
+                    link-frequencies = /bits/ 64 <560000000>;
+                    remote-endpoint = <&csiphy1_ep>;
+                };
+            };
+        };
+    };
+...
-- 
2.98.0

