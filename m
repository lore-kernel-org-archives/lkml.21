Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046696;
	b=AbYvL3tYAO3pqcDhbidRjt4KMP+QKguFc8vPVdm/bvX1xjRxV1SGZ4aUIQ5ZBT9KujbI
	 KFufv50BLU670Cxik1S3tgvLvz4nNtc6k97Y29foNyiNpsEpmLNeMW3ZcJFFhsFdlYsYP
	 yF1c3PQOGpvxjiXjqcbjvhTH6H2jd3pbDT7wCky0ZuCiRBOnccOSL+t1jG6RBG0BQNpmI
	 PffMxOZ3u2MGMj2x3SOpFUkxO6UVSsouw3EwKRQf6SdsRuxX4n7xGcAiUx26VvH7aBff2
	 bMh26XE56RTahZTNSf5+ESzBIW5irE+dtEYyPkrT2zlIZfPAH5CXLYfRw+JVUoGljaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=PkGUQ8H2zty0kZ9Rjv37C6Yf0VpEdrzT/uYFO6Spc8Rv6SnYeOPTkM/l2GlAJFx349GM
	 hvO28cP8DvRagZs+MhVmGBx7OV4oIZbFsmmQxzLjQ6SAGuesBt3tVfgM9jIdK66Til5O5
	 vBq74w//QcZLd57z2MPEUxDRmV8QOFE4WnrNCliQ5negRj9Cf2wvhiG6vx2P8IRB+LZ6Q
	 n+/ZC9JXEOBZyy7Vfnq4WVSreNo4hc6s9jMQjyGYco8bKmHgN1u/bYIErysprcgKRkcXA
	 OyNteNwQO4IrPiQYLvW3+0LZNu8sP7T+lJ6cKSA7V5qcqa4TjvXCLJzQqgw3TSb1hpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CcRdu7Nb;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EF4606A68B
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53EF4606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CcRdu7Nb
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so14783965e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046695; x=1797651495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=CcRdu7Nb6uHCrIZxLRTTLGiFDFtWS1h84i6x31zVw+ORdk38V7vNFHT34IQ+vuw3pm
         KhOedWkZs+LYSmx+k3J8RGI5rYL8YqWukDzyYtoRsIB4fTbLHRdthCdT6dwLNfveW2Bl
         1xfFQWpc+aRDoA5XyDobsAbur/BCzvkOdBybvmBrNfzPA9VKXXOSEJkxsb1bcNvsT+ep
         Eca15Y4u9MDtFw+A2ZQtbt/5zcCvhDEoGU7w2I0a9Mt4kUfSw062lYmsmaIsebrCBECW
         arlaNW0vENcCjR/Wm0adPPDnPVg+sZ1eOKuEDiz59LUtL/hqnIINrmhCPoJHWzzDisMX
         9MMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046695; x=1797651495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=Xzj4EHvbF7iTsxsYv6ETA5+C05IEb4eSim94xK9Zldy2EvLsZDrfVko+GgpRHcSLVL
         lSesDaKaSP/wNyZ0v3LtRhfPFzmocDFdTjDOPlHKmgBUWffvs4fiJ39meTQdgjYXvhoP
         u6xIWmbFvhp+EbXKLXrcptUXXDLmU4WwYmHcCIsW4RSVokKB/HHgbqnTTRk0QnnnLkgS
         VjPDyqiFZNZqGAcyR2rb+Az39YADfN5qp2j7qQ+Fd1TMF+EfzymgiYNjZdAdWXJbBI0G
         9HhxJaYwigXc4ec2e6opWA1JoQLk4B8bRvzLzJ56TV0kZnwYTIXXyduDnJsxqNpaBib1
         Jv2w==
X-Forwarded-Encrypted: i=1; AL+hErGZypKCr2Y53SMgyxYJLDiDKFjAKajfLXs0yDR0GWHI+wl9V1P0movlNxWK8wp2mWL+09CchiV2iMIPe+k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+E+/KOg6UFO0i+RjwxmTM1XIBovF8l7/ACnyC5hG6S6IC3rE5v
	zfTJv4lIikB77LSC1FwFtRLoruKKQDpifdLzB3ir9LwxcQcrTtg41bNH
X-Gm-Gg: AZFdTZe9YhxKkr5vclrVHGubyaT8SBtFjrvukhU4eBFxB3OA2zFTw0jCNFK3q6g+neh
	5MqvP/4wmT/AvAhRghZXymHcpmnQy4iy1Huu5pwps/8DfDdyzSBChEUQco71vDoon/R4sXrFsaF
	h9Q9oXAn9oj3gUTxMmDXwdFRU6Iz1xWthBVUWEZ1XmjBL1JyKyDomsFe/pm0Yx5nyK2++nw5zs0
	tMpnfx2bc33pxX+6F5k8O59a0zNaq+SHFGU1hXIeeyNUQh8X6npbARstXnah1EwrqUSBfnztdSn
	HDEZqnB8YXpDQkrKvv9y7MgR03l5IItopH168aqWZSt0NHLxmk7Xj6ZnYvC5LdF7VfhqwDJ49Zf
	lC18OoRjENlJSzXL9t/9XG9jtEYKRpUOW/Wr84ua/WloziXqyBYUNNI+MdoS1QGxUymmvVIORZK
	Zd3YHeiHG3A9DUO2Ym5KfpdanfS+YhZ/rinhzbOILthFmaMmduefNSALW8g1X1cU+XSWWwr/seW
	Xp18leFH53Y4HW9O3/zBxIBlJHZfJQXSP2313AZFOXGyrRyPidB/s/tA4WlTkmDUGawNGqloxkn
	AP6ORjJHYIj5tsSHmaVa7Fl9lv0DUOdotw6hFN/EiqIGKi9LqK6p/lzQROusNVDHS6D00pG0X4m
	SrVHjv+Q5EV25R3VVQRs1VUUXYg==
X-Received: by 2002:a05:600c:a110:b0:4bc:1aec:986d with SMTP id 5b1f17b1804b1-4bc27a0d90amr83605535e9.7.1797046694826;
        Fri, 11 Dec 2026 19:38:14 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (91-83-111-125.pool.digikabel.hu. [91.83.111.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm71347855e9.3.2026.12.11.19.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:38:14 -0800 (PST)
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
Subject: [PATCH v7 4/6] dt-bindings: input: touchscreen: add LG SW42902
Date: Sat, 12 Dec 2026 04:38:05 +0100
Message-Id: <20261212033807.32422-5-rofikcoga@gmail.com>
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

Document the LG SW42902 I2C touchscreen controller, including
its interrupt, reset GPIO, power supplies, and panel touch properties.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../input/touchscreen/lg,sw42902.yaml         | 72 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml

diff --git a/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml b/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
new file mode 100644
index 0000000000000..e8ef2d325635d
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/touchscreen/lg,sw42902.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW42902 Touchscreen Controller
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The LG SW42902 is an I2C capacitive touchscreen controller used on the
+  LG V60 (timelm).
+
+allOf:
+  - $ref: touchscreen.yaml#
+
+properties:
+  compatible:
+    const: lg,sw42902
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  reset-gpios:
+    maxItems: 1
+    description: Active-low hardware reset
+
+  vcl-supply:
+    description: 3.3 V power supply
+
+  vdd-supply:
+    description: 1.8 V power supply
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - reset-gpios
+  - vcl-supply
+  - vdd-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        touchscreen@48 {
+            compatible = "lg,sw42902";
+            reg = <0x48>;
+
+            interrupts-extended = <&tlmm 39 IRQ_TYPE_LEVEL_LOW>;
+
+            reset-gpios = <&tlmm 38 GPIO_ACTIVE_LOW>;
+            vcl-supply = <&reg_ts_vcl>;
+            vdd-supply = <&reg_ts_vdd>;
+
+            touchscreen-size-x = <1080>;
+            touchscreen-size-y = <2460>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index a7dbaca40de64..b64e3ab9f81e3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,12 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW42902 TOUCHSCREEN DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
+
 LG SW43103 PANEL DRIVER
 M:	Abdur Rofik <rofikcoga@gmail.com>
 S:	Maintained
-- 
2.39.5

