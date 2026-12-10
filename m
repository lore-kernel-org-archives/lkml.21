Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871416;
	b=ObyhLEvbS87hRH7YUva/eGN7vvDqpRTyPkE8oyafOhRjw/V0D+zZew5nFJVzT8ycptms
	 KZfo1Ecla/Xp+OvTHyuRuJdCsSNgf7ONddBHN2VLUQLCALipDNQBCaDVUookCxp0GKQkC
	 JhrzaVcNNckBZzqU1ingSKdVNHbaVH2HiTe3q5QO6ejyCDEDHmEljf6g+54vSQsDI7h9F
	 gbHBeE63kd/9ckji0rUW4MwV2FPPH4JZ56UM5OpMNEiJ3+UhB/9DzE1Paj/8oERQ/FASC
	 JP935YVmrSMc2RwRTj/5MHZGzQuP/V+s7XFzkneIVKSPNURPRQgyLmAcl+JT/CkWYYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
	b=WSRrxb0xkR2DZ+j453GyZ1U5ZBUd/awD2Vir5waYdvZkmJTo0oBpeOMtY8aFIUAexub4
	 wEWU3o/jeCvCEUeZC4K8NM8sYq05rA/c92QXzBYOlGwLv9Ve/f/5XZrZDzEKREh5F6az3
	 FpLXLD+OCqDRnHdilVXMRkl6Wi0Xwr4k1Wu8UVwKWqd1u5pGR4n9dOSpYUII0XVrIKM0H
	 vbRr8yxBG77U8hoabqnirYM6sKG6dGQDoxrwtdHr+V8BbXgWjvoEC3A3gHutd/xgmi70M
	 BZEkelEuoh2XkVWqG21LataSCBnUNHXVt3xbQI2Vm/PfoROu12V4va008wWJXydsnuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM9Yq3CO;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1882606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1882606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM9Yq3CO
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b43d6c3485so279496a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871415; x=1797476215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
        b=LM9Yq3COC2yZxsiruV+gyDEHFtgx0bDCKF7oYln56DBGvoJq+NUW/dEY/TKQfWoeL5
         A/9+W3uG1Iosgsllr+gMVCvT5aXgUBgdKhaqYN+ykyXDd5JbUq9bNLe4efJlFQEtHwep
         IfaCenCBXJc7qPai94hC11iavf2gWJECEyoy1FzJVqvdL7h/peF5U7vXQQkEAdIVH9l3
         Y9jAuWe9xuzKauH4Fa5j/mJLVrEPzs1vVX8JYHe9VVWNtsSdZAaNGDDU7tQEM0hc3ABu
         AgxByUTVXHveFzAxDUeTS5Di3ir11KFw8lpYU2o+p8YioQX2z25VKuGGbZR9lPXTQidu
         /2hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871415; x=1797476215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
        b=wPfdAoOIdC30Kp46GTDN5pyWOjD3b+OMpOTyBSD6hp6KYtoYpW5/MsKzt04ItJjuOk
         hzkDDtAF+8unl7GmBJRPTh0L4M1Y07vOR4iAdM2NbaLaP0iLIlUGm40Sp1pferw+aNgG
         VrFz7/ua8RYqjwZr2vlN7jQsB+i/GJiULqttUwZ8bnbHjp5fie65TectIdWITk8LgUSA
         H/fsWBNBQNZjP1eLVy1KSUykW3Hk3BpWP6f0ig2kiw2TpnqaGEP8XKPl4Er5sYGkaF5a
         JGfFbAvPfJGaZtWgcfqi/m6vpWGZ5/YeLucPrIwzwAkrV34GT51gQ9RXmlDCeQRJivYn
         FpbA==
X-Forwarded-Encrypted: i=1; AL+hErH8pWnGRtJyDjLGrDtdNeojcn+0Q/lZwhkTAqLpCyc09AfZlcgjbHToKqP48WqTFJSj65WIkMTuTwfs434=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX6t5oqDlFkcJju8sdo9QfMfNFdlZgQyo+q8w3YnYsubO/aFAn
	KetZ8+OtIzcdE0oSd0NyzVs0Ioq36I8zDpXWaq5BiwXckBfWaGKrTOt3
X-Gm-Gg: AZFdTZczXMeTGDcFIxqUQo8PiKFWg4flLBLWcX8yfMOnd1NQulfoGsdwE+6l4RBkDiz
	P6aAmg+bL+lJh00oyjmZdeXIosWv49KebVlocV7Nmqa9fQG8rS++bUH0+5jYkrP+H0Gvd/DHzZ6
	XZZn2jdF/Kl0SduBeFNKrf/DRyJMGL3t1SEKKQNn27imFojTqqYWLU+iqj0PNGLeiD2dtHR9g1j
	dBIjlyPHgzmiZuOfhdI0wlfg55o7Hpf2acuDmlBLHPf8P5XDz8UvhQOdJyXb8giDNoZpls20T5A
	mrI6/eahTyysdA4P3s2zdwzZnxZ5Z8dvfgY1s0p88ZVBqGOigOq4YdSZbzP0xBM7mqYtBEyXLhI
	jtc2zkFXlnKpQBPTfM9DXbh3IJmMxDHZ1pdSWu5rXbIV/lb3/LDyl+QhZQXK1H0gQanLStRRmx/
	g5UkjORh8rpAX96dEztEtpkZNYDZ5fovZI9+Zb2NP7MwXb6VTRc45ChQgXckKx3mHVO1L47k6Z8
	T4D4iKQ73HxgH+uZPUJ0ATEbyRBwOTNg3KrMRGomJ8dEVokI7oyPvGfzBWWKxcefdb3f13TU62B
	/+ERG7MxWhR2RJOe5cQKcrkC+gQOYUvH
X-Received: by 2002:a17:90a:c2d0:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b88144af01mr4755365a91.6.1796871414944;
        Wed, 09 Dec 2026 18:56:54 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm610627a91.0.2026.12.09.18.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:56:54 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
Date: Thu, 10 Dec 2026 10:56:09 +0800
Message-ID: <20261210025628.3190701-2-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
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

The Xiaomi Mi Pad 5 Pro connects its detachable keyboard cover through
a WN8031F MCU hard wired to a USB host port. The generic USB device
binding describes the port but does not define the MCU's supplies or
board signals.

Add a binding for usb3206,3ffc that documents the two supplies, the
default pin state for AP_SOC_SLEEP_N and the optional notification
interrupt.

Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
---

 .../usb/xiaomi,elish-keyboard-mcu.yaml        | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml

diff --git a/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
new file mode 100644
index 0000000000000..9d675197f2887
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
@@ -0,0 +1,69 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/xiaomi,elish-keyboard-mcu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Xiaomi Elish keyboard MCU
+
+maintainers:
+  - Jianfeng Liu <liujianfeng1994@gmail.com>
+
+description:
+  The WN8031F MCU on the Xiaomi Mi Pad 5 Pro is hard wired to a USB host
+  port and connects the detachable keyboard cover to the host.
+
+allOf:
+  - $ref: usb-device.yaml#
+
+properties:
+  compatible:
+    const: usb3206,3ffc
+
+  reg: true
+
+  vddh-supply:
+    description: 3.3 V supply connected to the VDDH pin.
+
+  dvddh-supply:
+    description: Switched 1.8 V supply connected to the DVDDH_BE1 pin.
+
+  pinctrl-names:
+    const: default
+
+  pinctrl-0:
+    description: Default state that pulls up the AP_SOC_SLEEP_N signal.
+
+  interrupts:
+    maxItems: 1
+    description: MCU notification on KB_AP_I2C_INT_N.
+
+required:
+  - compatible
+  - reg
+  - vddh-supply
+  - dvddh-supply
+  - pinctrl-names
+  - pinctrl-0
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    usb {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        keyboard@1 {
+            compatible = "usb3206,3ffc";
+            reg = <1>;
+            interrupt-parent = <&tlmm>;
+            interrupts = <83 IRQ_TYPE_EDGE_RISING>;
+            vddh-supply = <&vreg_kb_3p3>;
+            dvddh-supply = <&vreg_s4a_1p8_mcu>;
+            pinctrl-0 = <&keyboard_mcu_default>;
+            pinctrl-names = "default";
+        };
+    };
-- 
2.47.3

