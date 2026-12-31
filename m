Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741374;
	b=mVH5XigiDaZewYhYmRF3BvSdysDe6Lk8oR1H4AOeEUBkACllU0n6hGXgfZlSoyKL0YlT
	 Jp6Nm7CUbNSEgZjCrX9KYfKMp5jLGFOiCldkjjaH+l846B68wczRCIraT2eyLOsLkzZY4
	 UwRQV5MsxNvxSAnEwfoZbOe3DdhkU9oVwucyr1NLYZGqYpG2rp5m9qXwkVXj8Dvyt/jm4
	 JGdo1cgdQqASLXB2TxDqgLuZIjjeb347Yv+ZWphplJ5pWu0kOKYCDUGHN9VkAe5XkhUA2
	 vJGajdbBcqG/Lu4xwjrbw22NBXRVYkA7JWosws1OpNLR3r1eRwDMJBevvtrMMu5xCYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
	b=hjNyrliwbq7MpnN04LqNIG1tOBw4P6IsrvRCxPQtrEGYhMxXtj0dgI8cFjXay+9LPiPR
	 MEPQkMKu2MgawDvgTNhvUAF7NvZjCmBE24Iw3r+GwRu8XPToZ/G355xinkqbq0T3JZ3Yx
	 SJAFGGoW2u9RBFRXgkhzJjg9Gqp4d8nE3/QJZ35n5tPBke9esMU0993y7tkQRlRxjoooq
	 ydDBtEl6LBESY25oKV3K4KoXG8HRF9+Za7e2i7IYRgVzQumv9LlTprZJ80CQkiwwnD51a
	 8bjicSb3AWQAi14uEH05dAWA3J2AqYMHk0buYunIeHaI/WRGfC2GRvnFXbzDAkPDXOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Smc8SiHL;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053B8606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 053B8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Smc8SiHL
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so9954996c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798741373; x=1799346173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
        b=Smc8SiHLeR37kyD/jNTpDle2FJ/6AghGbuw++G3qYItIKzeTu3uuRS6oIhc5eOV4zS
         GJRQlJFYy/FJenMpdKQfAKFUzGiWvawj+SAuoFLzDySfcsUq+eCPBnvSQaaAiabjwYfy
         gwXSfwJGo+uwDBUS1Jc9xYfRr2XNJitTqudoXJwbvyR5OP01V4MUo2H0UDWkNCp9gPJN
         +oxvm7oHkM2bwHYmY78AGEB+HJeFCwnwn5EKLJ5ul6Y+Glt5ZfZUNAr0qM2MXqHoCezv
         6tIwj3xL+KCeepTM6gc85nVLyHaW7TKkB78Pmn6lknu74ODKSPsE6bsk9qQDEU+EFblU
         ibkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798741373; x=1799346173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
        b=LZeXXMXIpXOD9XJk4100jliCkNS9cfrbmccKypsbLOgTvZLVFV/O9RAlBosMghYLHl
         p8+Hvxxb0MDDpgCLVCqxekBScfCuMlpGTic97B7aofQC4+buZmKxiEB+feP/uB4tQq8B
         nRGr39blf/QGt7mz3ehv08FpyDDQMZUeqRzAP5YNWP/sEOY7Yxpw5ZmN0vX2Atq208Qq
         sjUjKD9Tjb9ziQ5k0/iROX/XpiZcd71Zq4PwmiU1i91XQv9QkffurV4OcfW9V+rx7azS
         P1amV9bmMQb2IDyBtOgzD/z/MI2zJQLUuPXup03xzMVvOKqp6GT1LgPlYCFDEYix6Nuv
         UXMA==
X-Forwarded-Encrypted: i=1; AL+hErFM9JYHAYWtCoSmo88XVAUF/WFXilnZRP33aF8U9/0f1ijbBJRsmYzAclz4xYXAGb0CwhPRrg7Dxqp7FR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXqdE2HfRX+mo3t8fCPQFhO0mNVI8QLkuKi53x9pf7xhB5wAqX
	Z57aLbeSp3gPM5h03OYzqBuGw8AmCbBXkWolh8zeJi15gOvDoybeY8kC
X-Gm-Gg: AZFdTZddu9jufZD3FFmhdVo4RXOlqV2UamHXEstVHXnPNJH9fWootoaUWKyOyXfLntD
	XIM3otoUkY0bqnPd8Naes6Xt/LPCKy9E805u7fJbq4SxqlW7Mv/omDsOu0qEkJticYqpgcaMZ+U
	ssEw4F0HFPHcL5FLQub3YGpydRYVhqUe49fkIIoNAnJjI8s5NoOBACTauPr3vxsHWnfkeqkbAU9
	7TXXmU+a2C2R+T7KvmVCN0OgcmzyWqngQ9gdHLVPLE34iXlEa46guKBw9TFEd9F5k1jz6NgYd9w
	qtSAsclZmp5ppzE8YKpFVGpX0SxpDKqE6IABO4tXmKyppvlOm90KxaQ3y+O8uOxOpcW9kQe8F8p
	wre3Z+E6MwljFxjbrxXfbm3vARpNx4WGOvmCbKIDdeGg916APnEIFZJTkF6g38BiGlC9Vb6iZgB
	NgE/+zpdhbo7KGI6YdQYsr72pj+nkie1IversXrqClpHcl/t6PqT2fIbdHFRlU5ty4Z4hJcVEuQ
	0RYmhVqErxnZi0iY662CI+fh09ZLDXgGR7zH5+SnD7wj2ws4SggCqnTcPKVEeBE37T35wN++8oN
	OUtUs2kwBCFo605pAtgHwcXOMJ98JYJ+1lWumdZ8OGujAWPrjuOiHqHWAmVu3VbbKriHFc9uzJl
	3An7sjHP6H7u8yaagXP73tFrW45j1Vy0mNQ==
X-Received: by 2002:a05:7022:283:10b0:1b7:78dc:ad96 with SMTP id a92af1059eb24-1c9b893e7e9mr26575587c88.30.1798741373056;
        Thu, 31 Dec 2026 10:22:53 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:65b3:7295:2197:5836])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm109287368c88.1.2026.12.31.10.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:22:52 -0800 (PST)
From: Franco Biasin <franconbiasin@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Hikmah Gumelar <hikmahgumelar@gmail.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Franco Biasin <franconbiasin@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/2] dt-bindings: media: i2c: Add OmniVision OV12A10
Date: Thu, 31 Dec 2026 15:22:30 -0300
Message-ID: <20261231182231.675655-2-franconbiasin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231182231.675655-1-franconbiasin@gmail.com>
References: <20261231182231.675655-1-franconbiasin@gmail.com>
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

Add a devicetree binding for the OmniVision OV12A10, a 12 megapixel
1/2.8" colour CMOS image sensor with a 4096x3072 active array. It is
controlled over SCCB and outputs 10-bit RAW Bayer data over a 4-lane
MIPI CSI-2 D-PHY interface. It is used as the rear camera of the Xiaomi
Mi A2 Lite (daisy).

The sensor needs an external clock and three supplies: analogue (AVDD),
digital I/O (DOVDD) and digital core (DVDD). It has two active low
control pads, XSHUTDOWN and the PWDNB power-down input. Either can be
driven by a GPIO or tied high by the board, so the reset and powerdown
GPIOs are both optional. The Mi A2 Lite drives XSHUTDOWN from a GPIO and
ties PWDNB high.

Signed-off-by: Franco Biasin <franconbiasin@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/media/i2c/ovti,ov12a10.yaml      | 114 ++++++++++++++++++
 MAINTAINERS                                   |   6 +
 2 files changed, 120 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
new file mode 100644
index 000000000000..df9d229c73e5
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
@@ -0,0 +1,114 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov12a10.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV12A10 Image Sensor
+
+description:
+  OmniVision OV12A10 is a 12 megapixel colour CMOS image sensor with a
+  4096x3072 active array. It is controlled over the serial camera control
+  bus (SCCB) and outputs 10-bit RAW Bayer data over a four-lane MIPI CSI-2
+  D-PHY interface.
+
+maintainers:
+  - Franco Biasin <franconbiasin@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: ovti,ov12a10
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description: XVCLK input clock.
+    maxItems: 1
+
+  reset-gpios:
+    description: Active low GPIO connected to the XSHUTDOWN pad of the sensor.
+    maxItems: 1
+
+  powerdown-gpios:
+    description: Active low GPIO connected to the PWDNB pad of the sensor.
+    maxItems: 1
+
+  avdd-supply:
+    description: Analogue voltage supply, 2.8 volts.
+
+  dovdd-supply:
+    description: Digital I/O voltage supply, 1.8 volts.
+
+  dvdd-supply:
+    description: Digital core voltage supply, 1.2 volts.
+
+  port:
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
+            items:
+              - const: 1
+              - const: 2
+              - const: 3
+              - const: 4
+
+        required:
+          - data-lanes
+          - link-frequencies
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - avdd-supply
+  - dovdd-supply
+  - dvdd-supply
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
+            compatible = "ovti,ov12a10";
+            reg = <0x10>;
+            clocks = <&camera_clk 0>;
+            assigned-clocks = <&camera_clk 0>;
+            assigned-clock-rates = <24000000>;
+            reset-gpios = <&gpio1 33 GPIO_ACTIVE_LOW>;
+            powerdown-gpios = <&gpio1 39 GPIO_ACTIVE_LOW>;
+            avdd-supply = <&vreg_2p8>;
+            dovdd-supply = <&vreg_1p8>;
+            dvdd-supply = <&vreg_1p2>;
+            orientation = <MEDIA_ORIENTATION_BACK>;
+            rotation = <270>;
+            lens-focus = <&vcm>;
+
+            port {
+                endpoint {
+                    data-lanes = <1 2 3 4>;
+                    link-frequencies = /bits/ 64 <560000000>;
+                    remote-endpoint = <&csiphy0_ep>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..21cde5f4f49d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20689,6 +20689,12 @@ S:	Maintained
 F:	drivers/media/i2c/ov08x40.c
 F:	Documentation/devicetree/bindings/media/i2c/ovti,ov08x40.yaml
 
+OMNIVISION OV12A10 SENSOR DRIVER
+M:	Franco Biasin <franconbiasin@gmail.com>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
+
 OMNIVISION OV13858 SENSOR DRIVER
 M:	Sakari Ailus <sakari.ailus@linux.intel.com>
 L:	linux-media@vger.kernel.org
-- 
2.56.1

