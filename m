Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071463;
	b=4t1lcQJvkvhJnL2GGwEcvdjXLZenR8ZL0cFB62FhLLBmyMmJU1ENaNJmWo0fytOKYQT7
	 bGZe8NNPIc38k7ZHweG9SWKo2F0QCeEpqzM9dfRorfEpNvuDy9viJ0uvJlloGImbonS9S
	 yfDzqoXhqnVeK+xSZsLyPoGTDvGsOIXDeqsj+3wMuQMGkrCtjfxC6LGCDanCMT31OLe2M
	 ZFBhaHtx3fcyTiCYF34wJZA7ZJHPU8BuC8Dd2hNTMps0pgZuVPK3aET5mdZw4qNyM0zjx
	 h4dRfuvXEsbqhnzhh1AgIuOBR41ioTjR5sof1pYEkEdrWDZeYv6s2fcbv393BwF+RPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071463;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FpAlRBMRDKSRi0uz7D/mc6epSaVKTXJzb+zYJVd1eiQ=;
	b=CBtUAdORhD0it6s7qDlyLLYs0S8jH8hSQJzKpzq660jgxv5hmdolJFMlUE9JFioMXO9P
	 13E6ts/dfO1XlSKGB8zk7KRT7LQp055v6Qh7R6MH3zF+2rsu/CsWbyi/qUJFZ7qdZHJa3
	 9zc/Dj2hGmXb9Minz4KNODWWZWZJi6ApTO7EXHeTMDqQ/wWf9/eXd4kHGWDZX0+69OGpS
	 lwXMopwIbT9ucBBuG/h/6jgKqXeEVy+IBJRV7Kn3740e7Dg15Y5O+NZ1stYS+us8Tt1Jv
	 QNUDPyTI9QyTUM41L41jtZbewgG+IBFd0aj9TxZ8snabbQ1rrbDDOHQSXY9+08eP4PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17752606A68E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17752606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc36c77c23so606855e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:31:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071461; x=1797676261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FpAlRBMRDKSRi0uz7D/mc6epSaVKTXJzb+zYJVd1eiQ=;
        b=OWhSIB0GcHt417wg67fH3AU4i0LXW8eLMq0w1vw2J/ShZrleeCPTdxbcVVcGTYKDvT
         /LZbeCrhtS3EoPzsV5COCAxgRySNHQbF9AMZexk3MJ5Ewvm7QtWYjjVVh3yVaiYm+3MQ
         LcLIIPXiLcsLutNM1ay+3gyxlJR2lTD7u1EbUV/sNV68sGwiKtiWetH2JntngvyPCPG3
         pLog8vHoprh7sE2rJvncMmoxHdguSS5zeVN4v/ZMqOx3Q84pVul4Q5eHYT172Y0KpcJS
         ZaIe5I2mAfmHJscaHngDs+5iQXj915HupsQboqr8ilitzEjiTeKwZanD0RCx94cCeYtQ
         t68A==
X-Forwarded-Encrypted: i=1; AL+hErEyoxX4US4aiGocX3a0JSt/pUlTVfCLP/7Ss18Fvbr9OtAr16/VfirT9PSRJFxjlE+cNZv9YixfztY+cTk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tp+fvXg0vpeL1ZPtl4OkfGB1o3j53a3p5xjjjxORVV9YD4nSR
	8X4PwV1r1P+byAzU9mMRpRnB9RIsZX6PbTRiE2Jz0/5kbkCAQ9bIVyC4
X-Gm-Gg: AZFdTZdbWFpmT5Bf8SXbALrG61g+r0NOZ4MCijyyC28fZlSXYMS3r4noKtsbjYaUyUT
	McPRh9XJxuxSyFL7Y2myIr4IZyloeEHNb4HI2UunEwaQJfxlpcOVYyVRmvqJVnsMcTeXQY2yswf
	/tvYQGZuTOolfK7Jg3WnHCgGGj1xs5Qc4lNYK7bToiYi0/Mvs4vHgdtIfRBH36wXhDrUZSxDZPo
	5opU7JyUL+EoSn0W/S5BuHe89QcVex296DaTcxz0voH7wSXWPw2KUoWsMWNYBxzNvmT1ei/7+GV
	GYzsu3BqOxaVgAG0HZcqgrVdAmcWtW9SD26qgNI0FvnJNvEqksribx/JOov/eTXrDsaYxZHGcMD
	GpCco5PDKeI0n+elbBp8DVsEW6q8NP92KR++JxGSgg7uQj7ykjOazPLJPv42d7t1f8FF/PNQYjs
	wiwuV8qdyEuRx8eRomLW9GMxkQ90DsJz/1FQF9qK0OlcPkjRTXiU4n9woRzB9s09rE+VDLBmoUk
	NBtrq1RtaViy9UzA21i1IpbFIeoVWjb5MCEH8pjxbvHEG04mKrf/shzfT+tYn+HnoSu4E9DW/d7
	2vd091AmwjrNRASuHdZkDbwmcAybvjeWi04fb5hGh35s0zwuthWzoGeQ5q3VT30o4lbHch1b8jz
	1WE6aVUbZnGTphlQ5oqoqwfJI
X-Received: by 2002:a05:600c:1d0f:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bc34d69683mr20398195e9.34.1797071461418;
        Sat, 12 Dec 2026 02:31:01 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:01 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/9] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sat, 12 Dec 2026 10:30:49 +0000
Message-ID: <20261212103055.170862-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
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

The Amlogic T7 has two USB controllers that are not described. Each one
can be a USB host or a USB device. In the host role it is an xHCI that
cannot use addresses above 4GB, although it reports that it can. The
driver must know this, so the controller needs its own compatible.

The binding allows both roles, so that device mode can be added later
without changing existing device trees.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/usb/amlogic,t7-usb.yaml          | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml

diff --git a/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
new file mode 100644
index 000000000000..a84e1218d1c7
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/amlogic,t7-usb.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 USB controller
+
+maintainers:
+  - Neil Armstrong <neil.armstrong@linaro.org>
+
+description:
+  Dual-role USB controller. In the host role it is an xHCI.
+
+allOf:
+  - $ref: usb-drd.yaml#
+  - $ref: usb-xhci.yaml#
+
+properties:
+  compatible:
+    const: amlogic,t7-usb
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  resets:
+    items:
+      - description: USB block reset, shared by both controllers
+      - description: controller reset
+
+  phys:
+    minItems: 1
+    maxItems: 2
+
+  phy-names:
+    minItems: 1
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - power-domains
+  - resets
+  - phys
+  - phy-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/amlogic,t7-peripherals-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/amlogic,t7-pwrc.h>
+
+    usb@fde00000 {
+        compatible = "amlogic,t7-usb";
+        reg = <0xfde00000 0x8000>;
+        clocks = <&clkc_periphs CLKID_SYS_USB>;
+        interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+        power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+        resets = <&reset 4>, <&reset 6>;
+        phys = <&usb2_phy0>;
+        phy-names = "usb2-phy";
+        dr_mode = "host";
+    };
-- 
2.56.1

