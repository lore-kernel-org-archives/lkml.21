Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047127;
	b=sU0AfBMHCYdNMtSy2iGZFVoTJuwjgLRF1seyOKAUi4rvG9fSWofJzHzB4Cwi2KOfV616
	 s74vqc/Jb4YelUdG50eu6ZYLV7MrWO58OnpckGSQVq2IiIBo+BvlAsDXEBNyKZBzi0aDq
	 Cd++S93r/1NHmuIbNN38tWX2AIHUEIrYMuIABZx9okxUjWByKDEecNA1Y1hwiJ2YyDTzY
	 /vIyBprvd1NV/nuq/VDrFIKgh+Wi94f67s/QoptyL8apN3lC/oyWMfBhF/CUXJUobqYd/
	 sTtM/XFObYrQBvUcCT3H8oO8eoteP3ddiYEE8BZZSvp2CrSaZ1sHdAYzechzovDgvlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V6+E8IXuq+19oZuN523yc2zzPz7Vf06iRAQJiMyYMOo=;
	b=pKpeD+sr3pgMkNrO3IdGrfwTJ8l47IrLcCD4VjRHbsqFObqWXL88BWDUgjG3ypx//OUN
	 PanWW2WnxU0eK+PiOn0I+Rw4srqYSXHDq27EqLGEcB3rKnQ5HnG5d/45UmWz9XSuFinao
	 xCf6yvvwoHu/SmXf+HD3CmKdH8Sfr/pGVu1LOK96O7W9o2l+FeIlJ2i6/ISO+uA5k27Yg
	 MuZ3SBVJLqPEqbHk6P31orWVa5OL55KKrUjRYWEhSdOB0xpKMre3DmevF2XCckYF7n/tP
	 WvxY3UtcPTSXq6S9eSJDGujzzayIADroiYFOEZbbMSAdAejZnZ8BVe3BHlur4LFuEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0MXayC5;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23564606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23564606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0MXayC5
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d03109f4cso2992658eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798047126; x=1798651926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V6+E8IXuq+19oZuN523yc2zzPz7Vf06iRAQJiMyYMOo=;
        b=O0MXayC5hSS+Bxh8sg0z+wL96CRPOhk+CGtu4pz3nRsq3o1UX4mr4RyF6VAlZcZWIz
         wRPTjyfphAlet0qEHHkPVP1rokkg2WzrPNEAuKJtQMcC6wGpi2FD6777YXnP0JVuQKyY
         VhpVrn5Jc2S+TCPX2vh+mKC8DQIf+lgj7sFGrD5fzGatfTw8gj1pKNbe0oJFBTWXobAy
         +50yDcPixWhNmHnQOOUT70JtAOfa0b7bDqrisXqBAA/StR4RAjUbgOo5s4ULJfF4B++z
         5RMWqj5Wm1BsD+dvd88rYV98ZZEJvfLJOH6V2xqbHhj1mowICtbStOlfOOWTibDQP2/V
         8OBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047126; x=1798651926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V6+E8IXuq+19oZuN523yc2zzPz7Vf06iRAQJiMyYMOo=;
        b=0tinTiwB+dDeou43r2HTjRvd4t5HZjc/IEL6A1Ta33Xl5gPlIWHp+Oa5iuFE6p5iCG
         xPJZfKH71FQmRx28M3zSjwRTDJ572wat/0vhVq1lSgtRx9FRXTmX3EHjT5dJXk4g2oPk
         6DWNxC6sVNLCW3tt0khacTx4it0QJYPQBYrrdA6nJTM/3Gx0db5qvXS+z83ZjHMsU56d
         aNHB20oqFGxKjNFdoHhQKgiQ+OtxHW21XGrcCXU+owmr9VRvTB4rW3+rXsMJRrt0rulT
         EmXhyhbp+6SR/UpfodqHW0tQfv/cF+sGqe4lydPGMaQYC2Xcofydd2VK7JX+E00ygXF6
         E29Q==
X-Forwarded-Encrypted: i=1; AL+hErEx/u/n6ovFocE/vvm4VNjRpVMNC8VsBOAMtFcuI2H2hBVehUzuepqPsD6SAhIJSLd4+lyyxHE63rZ81bg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEek2OP4Tw3cXoV4+nV4mIvEoUUysy1NIf4AW+QwPPdb/jLrfOk
	4hzXj6MKuMIk1/GMdCsAIkabNwhlb7GcF45umUJWItZzH5bqu8Iu9VlgOm/wSbPO8JA=
X-Gm-Gg: AZFdTZcxQ3K48ZO9Ktx4XbB+9FbxcfxwI/XXuNCLK4YSi2dU4FYudVXC4LM8qSdefzi
	6N1aUFqewtcD96ZUglIH26cCKVLLk6Vpr1zrtzS085RIdF/OXz0jmPpo2l+37QWur2ZQ7AzxCTi
	lebDTlMByF8Ka725OHLPjVGkWtT8j8o6kZKzWHOrkZg0DraEDTNbBrjmdbs8paH3ZeCXpCQTkuF
	nxu4Mk9aPspPcwcG9YdrhJfIx5BbGo+UeMQKbNCDXK51f7ZVapohlsl0omVsK6NpPIsd27ea7aH
	gkDEy/nQYBAkNui7s7S+Ssg37iI3rafdtYXFYnr1S9fOEY27o4fcARbONrycgfRGxG9YJXIVZ3P
	tbdnUwapUrnZ3Nb8mBzdOecgVyueBxS90AqsELjKpzk5EDBMCjD/L/V2zvDkKaLi/9y8UtRfjQM
	Ts463d0B9XyxzyC9SVCqCb7CIeDgTGbiVwiM2qJgOM1Bb1W4vqpjV3IuQ6U9/iq6lLPPoATMxeU
	YxzyvLlvWlf+2GxcenMrWiDV8BUaRz/64bPUuHquqFY/Ss5wzBPgH5Hvt6kcZ6gcOKkhXAaBXNs
	paLrUyXILMKY+J9izIgw/OH6RC9RVgA0q/Ml24PXd9PGQBzw6UzFqzY7OhTVsRzQTNgPHqgnjfL
	GpMVMBOh0SYGFEgnajQk9r6BusNARHOEgSbH+pmjr6cjwJUykA0stPpqDt0Tu4A==
X-Received: by 2002:a05:7023:e47:20b0:1bb:4ee3:95cb with SMTP id a92af1059eb24-1c9b731ba07mr5916551c88.12.1798047126103;
        Wed, 23 Dec 2026 09:32:06 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:c46:a473:cdc:7e2b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm47621922c88.8.2026.12.23.09.32.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:32:05 -0800 (PST)
From: Franco Biasin <franconbiasin@gmail.com>
X-Google-Original-From: Franco Biasin <franconbiasin+kernel@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Franco Biasin <franconbiasin+kernel@gmail.com>
Subject: [PATCH 1/2] dt-bindings: media: i2c: Add OmniVision OV12A10
Date: Wed, 23 Dec 2026 14:31:38 -0300
Message-ID: <20261223173139.3673586-2-franconbiasin+kernel@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223173139.3673586-1-franconbiasin+kernel@gmail.com>
References: <20261223173139.3673586-1-franconbiasin+kernel@gmail.com>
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

The sensor needs an external clock, a reset (XSHUTDOWN) GPIO and three
supplies: analogue (AVDD), digital I/O (DOVDD) and digital core (DVDD).

Signed-off-by: Franco Biasin <franconbiasin+kernel@gmail.com>
---
 .../bindings/media/i2c/ovti,ov12a10.yaml      | 109 ++++++++++++++++++
 MAINTAINERS                                   |   7 ++
 2 files changed, 116 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
new file mode 100644
index 000000000000..834a7c7ef75b
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
@@ -0,0 +1,109 @@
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
+  - Franco Biasin <franconbiasin+kernel@gmail.com>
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
+  - reset-gpios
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
+            avdd-supply = <&vreg_2p8>;
+            dovdd-supply = <&vreg_1p8>;
+            dvdd-supply = <&vreg_1p1>;
+            orientation = <1>;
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
index ba4249428e52..1279dcbad463 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20689,6 +20689,13 @@ S:	Maintained
 F:	drivers/media/i2c/ov08x40.c
 F:	Documentation/devicetree/bindings/media/i2c/ovti,ov08x40.yaml
 
+OMNIVISION OV12A10 SENSOR DRIVER
+M:	Franco Biasin <franconbiasin+kernel@gmail.com>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+T:	git git://linuxtv.org/media.git
+F:	Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
+
 OMNIVISION OV13858 SENSOR DRIVER
 M:	Sakari Ailus <sakari.ailus@linux.intel.com>
 L:	linux-media@vger.kernel.org
-- 
2.56.1

