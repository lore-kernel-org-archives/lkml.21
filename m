Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115821;
	b=N7rEskq5ScrnE5D/vuhbNlIp3bwhhJwQdNh/SpDRcMw83TCtcvctNU8j23JMqX2Javiu
	 Knesgcf1A8BCIU105hFI215+jx18Co8pPSufT7E3XF/5ieIR/TMZTWOQUf8SbSRN52yzz
	 BK+bILSmWVO0poFuoaVFHvyCqlQgPoBrNNlSKXYel1xwcT+WU2+hfW5KXPZxa3f1pGGem
	 4MXDO9EPWpy9ODrN8XCZoWv44dZaAOXxpx71vLfYjP00ZU1RiRDJ3PxhOTi9/Iz15AVJN
	 g6sNnwOf3Obb2BrUk09iKRbNWGHsK4aq7MI5tYqRMAl3SDrEm4qiKOG8jdBgxwAnQjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jy/xv68Aou7wPOPqgFF+Vn78RFNbXXNAmRyyUkn/ZdY=;
	b=XV6iS+QFzDCK+TjIoGab2KAa+HwguYdfIcEEWxSoGYEyzH0BDmiczddfG/ca/7Or5slw
	 VWJvO9LupKHR3Mm6pGt7BryuDFpO2LTbG3LHay8yutxU7yiV11GtLeJ431evBMX3emEHW
	 +7o77ziSfS2ADLzWybEqJn8TqID7Jp8wHR3dOUBIEyP9U9fPwBqVEVWp3Qdw4kq/b+FyD
	 sgqhLe3eFiMFITFbVoN5XJ6AEGo4gtkYvzKwCarL1rOEucxWkQAEnB+EChrnGMAoyFyf0
	 /A/fXLqnFvNwdNIpxZJ3jQF2x6YZSATl4GR6JkTu/sIcNXrPH4QLhOZiWbaaD2UlxLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d5VywF+/";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501C3606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 501C3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5VywF+/
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so17276355e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797115819; x=1797720619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jy/xv68Aou7wPOPqgFF+Vn78RFNbXXNAmRyyUkn/ZdY=;
        b=d5VywF+/KGn+l7bYvOoQN+gzlZSeIl9DP0Kf70QqpYsWa4cmD4DtWL7d6J2wHKMIUD
         pKIZJ8l2VXQevhU8D3gi0EokEASOhOi9CIU08rbDaFeNP9qRXHOLjQWGDRa+t9pVNhPm
         dI+vj6VAQEC/+cPP9hsysDjBFDwvsCdbBnx1AagZ92m7L7KAll+0hhYiwEqyU06CHrGh
         deouCG/xwvUe6/v5T64G9dVDw0h3/zWEWLLyCNclAIXEXic1s478IJNnuo/69Nz3vpZQ
         2O1mUVp9fz0FFeVfTpxxknLnyT5NMY9Xh6VW8whnfRgYL7lmEoX5GJ+rx/w8LAOgz9g9
         w14Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797115819; x=1797720619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jy/xv68Aou7wPOPqgFF+Vn78RFNbXXNAmRyyUkn/ZdY=;
        b=LdjcFCBQWW8FkiP/NE+7g03a902q2quDgZifJXqf/TjzyZJIW0aGgv+sJnQ1dyqEdx
         v1bZK8/mWkYMNC6vdsjsh0g/2QDwOmVc69HLohEQ6UfrYDNOgjwEv1hRXJ67D3CyAb+V
         gzrYm9GMYwwNm4O0u8vm+fI6IRnCeczKP5NNAd6FRLoyRmT/uc9upRudBSz3OWDsqC8y
         nGkJ0hydHuYWeQBKbAktZHyFEtsxgxs5sG7tlbOwTxstg2YLYSIamoe1vT0fl7o0nAl2
         gMc9xEPD52ZgqQG9Mzvy7hK7NdwB6sVkshjjnffpqSx+c/zVlTl4hjE0cYNsWiisOsZI
         E/aQ==
X-Forwarded-Encrypted: i=1; AL+hErHBih4SFZS2fQtLcqntffKjrzFKobZwuF09dHUtJDx/+t/k5OMw3OEpQn9Ue40J3hzyBKhBJAIan1bQ3j0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pKl2MvDZbExPHtuskoUefpGPW6A3DHuPvmfwd/uQfZ3FXje1g
	XykmZ3NOmQy6IRvr259GVJz/sMSs8rqMz4PAmVYYmctuRGVCMT1vXmO/mf/sw3c5gZKWHLe5
X-Gm-Gg: AZFdTZeFwsuldNb7KpSS9tdFp6AAM7KKJdA/ICXUNI7QlRk+TKsyXP1fO3jAxll2m7r
	gdq+IMqGBR45N7qu8z//ScccgIYH/28yp8vJo5aUDL1mCTGiZZvGKcjUzacWoh3YM1CmuIFpEPV
	pp7xyHMrdkxI5Byhf2OLFFXtp9BxbfUAAQhe/YkpF8ck7yNt+feQabhSMuCrvE7PgfOSRqblBB7
	KaqJk45QfM4d/+BzRKU5VXenLi90e54/7MgikluGlOzh3heBsNS+avUtM/Vmf05LeLgTQjSRv3f
	kYT2FWcdwna/7uTv7CSLTjy7Q5NqaeUS1cemnhhSu7g17JD3k91HAd8V2tHAuvgzBat/1HfSccs
	TwbItaL2rFtBQpAkXAQPIfChui+HA2V2UlY/+g0Syt7FtJQOSwHQHUMR1XGaH+QiYxGKc84a2oJ
	AW0ENBbeUqVycOvzGyvRgPRYLME8rlv5HBpyl1Gglb2FInA9O2ntqDZZBLx2ASLGR+43C5EoYJt
	4KFTJJA5psjIFCrQfRCiy+8SFYQ+7bIFow0Tz7099Dk/Ew2Fil1CZGxSfd1JDSFKNra238pMxnI
	ggDM7+YxxUap2cLCqiZIggGnmC9fzB6lmJ5RauS1S2yNBm4s6unh+Lg=
X-Received: by 2002:a05:600c:b8d:b0:4bc:2bf9:ed2c with SMTP id 5b1f17b1804b1-4bc36816e5emr39632925e9.4.1797115818686;
        Sat, 12 Dec 2026 14:50:18 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm164040165e9.15.2026.12.12.14.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:50:18 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: javierm@redhat.com,
	devarsht@ti.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] dt-bindings: display: Add Solomon SSD2677
Date: Sat, 12 Dec 2026 22:48:14 +0000
Message-ID: <20261212224815.548589-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212224815.548589-1-pmazzini@gmail.com>
References: <20261212224815.548589-1-pmazzini@gmail.com>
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

The SSD2677 is an e-paper display controller with an SPI interface. Add
it with the Good Display GDEH0576T81, a 5.76" 920x680 panel as found on
the Veidoo E7 e-book reader.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 .../bindings/display/solomon,ssd2677.yaml     | 73 +++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/solomon,ssd2677.yaml

diff --git a/Documentation/devicetree/bindings/display/solomon,ssd2677.yaml b/Documentation/devicetree/bindings/display/solomon,ssd2677.yaml
new file mode 100644
index 000000000000..3c550a96f73a
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/solomon,ssd2677.yaml
@@ -0,0 +1,73 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/solomon,ssd2677.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Solomon SSD2677 based e-paper display panels
+
+maintainers:
+  - Pablo Mazzini <pmazzini@gmail.com>
+
+description:
+  The SSD2677 drives e-paper panels of up to 960 sources and 680 gates, with
+  2 bits per pixel. It sits on the panel glass and is connected through its
+  4-wire serial interface (SPI with a data/command line), plus reset and busy
+  lines. The waveforms are stored in the controller, so the panel model
+  defines how it is driven.
+
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+  - $ref: panel/panel-common.yaml#
+
+properties:
+  compatible:
+    items:
+      - enum:
+          # Good Display 5.76" 920x680 panel
+          - gooddisplay,gdeh0576t81
+      - const: solomon,ssd2677
+
+  reg:
+    maxItems: 1
+
+  busy-gpios:
+    maxItems: 1
+    description: BUSY_N, low while the controller is busy
+
+  dc-gpios:
+    maxItems: 1
+    description: D/C#, high for data and low for commands
+
+  reset-gpios:
+    maxItems: 1
+
+  rotation: true
+
+required:
+  - compatible
+  - reg
+  - busy-gpios
+  - dc-gpios
+  - reset-gpios
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        display@0 {
+            compatible = "gooddisplay,gdeh0576t81", "solomon,ssd2677";
+            reg = <0>;
+            spi-max-frequency = <12000000>;
+            busy-gpios = <&gpio2 15 GPIO_ACTIVE_LOW>;
+            dc-gpios = <&gpio1 10 GPIO_ACTIVE_HIGH>;
+            reset-gpios = <&gpio2 16 GPIO_ACTIVE_LOW>;
+            rotation = <270>;
+        };
+    };
-- 
2.53.1

