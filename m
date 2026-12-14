Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267976;
	b=avCXJ4cyr0E+D5kjHdTVSjygbbFTgnB+D/AdgRaNNVr+KQzOpw8941rQchYZmewwVqRz
	 QzyA5nlFq6G2xbLp7lJJVCL11Vl6QNk6pC0P+Q81GmzN0fkjvp6DgGXiiYey0wdaZ4kTC
	 UbIvXzUjyAoqbMvkcAahYLib896Trr6NXnTpWKjz7V0qvO//Zcjk2dbTBi2uFCnS4qHJu
	 OCGYCOov1UHmFMmSCqZnPJY5ZMZaeh6iVPp6Z0fiz526CH2olxLsgYobujoiocHxSdCJU
	 AF2PRflX30chBNZr3L05CP3tczV4dj4VZ7Gi0NdhKlDI/dikvR+32Xt642iDBLysiGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wv3alA3kT2/0aZW2qnabkG+uLxa1tjPP/DYWOzFwFSQ=;
	b=3xw8FS6Cc2V4vVABQxINsaGsYfnCHVTL6yqOuSsznR/FxaHOf2B4YWcxLIo9SsmaPT8r
	 RmzzZX+nTPjVV4eHIjG5E4IkEDMLGw+9zU5HEGNIyOIlq4oIkb3TYvBK1vZajKL4SM3O/
	 q43EiZMM99qo672KgrRYOflZGtKezM7kqfFBicXSZYGSsH7bZo3dTNPHBU76u/Cf0RJAX
	 ui8MySRtTobVF5LJ7dhyID/7SE9YEEK3laK5e9++HdjxpUgfp+g70/OImkb162QBJsUgM
	 iN/20aliPWAy3hB6yM89FZH0J4rS+H1qTK+t8RkiHKNEta7iAH3WlybJdsUXExQLHYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nm5Huw43;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8677B606A693
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8677B606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nm5Huw43
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so2166690f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267975; x=1797872775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wv3alA3kT2/0aZW2qnabkG+uLxa1tjPP/DYWOzFwFSQ=;
        b=nm5Huw43Ndi+FKnxIhQQVPfgTaNS9+EZQI+jSb4rtE/Wkt2/e19S+QxiqJBC2T3ylO
         Ey3ALqGxpxa91TKJxmpfOX14zZB8rQuq958FUNeo/vYtqPNw6agqGd3UB47U0N+5xzIQ
         bTQD8Tb5ZJakuHEwSUnlDQG4DE5xLw8NnRynD+e8YS7GLz0uiaaYBkr5MWZvcIgPE9Qp
         tJJuOR5+Mb3hYr4qhp6nS4utPcgQkhaLYDpFn12vkdZDcWA6pEtmIoSBRM9own0NvW7V
         0m9dw9x9PkizOm51TnEiTAIUIbs4aJ6rO6acC9kMrLGcNHX62dyAQxoNMWLisTq3yFtn
         i6qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267975; x=1797872775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wv3alA3kT2/0aZW2qnabkG+uLxa1tjPP/DYWOzFwFSQ=;
        b=0cp52Bh8iWO0jnDDmRRITDuRpc0XcSmNIHBg2iYvqHWM4Tm1af9lr2D9VLfS9qUQ0E
         ECcNcCDnsfcxmi4uy2XjB/jEBfIuEnRUVKx6zycxpV+y26Hwb/HcFjwt+ZOxDsR8yL3C
         u5asZLwmuZwhvJ8L+Zqnapr/BSpBExSx9pZHZXFC4rsxvGZk7fFcV/PCBRWrWkDDae/T
         fjrAWjnvkT7I0v8yqNtX1nhlj0nYFAjQrUTrKxuzG3isyrnJ5C5/a7iQiD4tHS0AV9NY
         1fN95DA1KeChH8eS8Q4gaUMFWCvH4n1yrcrAyhcYKaLBPNTCLb9qbHpVdDzY+QQHULW8
         sCnw==
X-Forwarded-Encrypted: i=1; AL+hErFjFgAO13A2kW+yrRO6CkW7NlT5pCQxxmlO1/mVfv88+sbR9hvD35flYxjWdLk7qWse6QGlm4FktKtzR0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGSaSVR8ZW/7OJL3rt51UJb2MMOZjtC6PbmPMIrqElSvPhXAWu
	0zsAJbOsIv/WuNwIP+n5dTnchgPfSabh+NEN/XwRm5pqL0QrRqegOhw=
X-Gm-Gg: AZFdTZdglqLsLOExjH6MzXxkJe8QiKfxMIBo9qKbM0IlJiFMuWyKRIJGHG2HXthrcaO
	yAIqJB+NuXK2nofl0PnDxoeDr+rU+g9AiGCbcmhX4Y9LsETgnmnLukEFD1TrfY9KLeO+bbqNiHV
	BsopDeYlFinfc9hrOonxx+l0W5/+yT44tCiffpIWFhWWF8a0hEdHI0W88p5y2ag1ECLJFQgh7Zk
	J3d44YSQzegWJmaM1k55ifh7YBO52DkIlGXqG4kNr5/ZsqGh7BeRHDmUGsCUEw0mAwCO0d/vHUT
	T37hITMYV+KRMTL+Ryrxlo7ZMwpfKqgtOBgcD7Dcrtb+tz36aVkOPjPZG4qEqG9m0kjLsF6bOT/
	pP4A2ppUNJuFHBH6rzQH+8n1+U+gxmx6H9ZymH96Q6bXtOpbyHnuNgBTRenPAiYcUPWjQEBZRjf
	zbGHRneVPw6ZdVmrUg5uBRanVgs5Cld0bAi/d5KB8bgtuFEOnDP+fqFP0KkFt2oPMi6YFClV3f4
	XIy23Vez4kznid9KK+P4aGldbZNKsADeJ9+zo/U+cNpdYUSrYxhPiLts/wxVzLslDgfQie1gVn5
	AhFCnvrFftsKS3uGqhMhnkR8vklndF6pBCn+AdE+lDAap887TTA3YkGXZV5v2bZDTuhIEU4W/sd
	yDbGWBkAMm15K10XMGA==
X-Received: by 2002:a05:6000:29d9:b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4e4e69a11e1mr9257744f8f.18.1797267974471;
        Mon, 14 Dec 2026 09:06:14 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm11242040f8f.28.2026.12.14.09.06.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:06:14 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 2/5] dt-bindings: gpio: Split fcs,fxl6408 from trivial-gpio and add diodes,pi4ioe5v6408
Date: Mon, 14 Dec 2026 18:06:00 +0100
Message-ID: <20261214170603.121255-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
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

The Fairchild FXL6408 and its pin- and register-compatible second source
Diodes Incorporated PI4IOE5V6408 provide an active-low hardware reset
input, dual power rails (I2C bus and GPIO port bank), and an open-drain
interrupt output.

Move fcs,fxl6408 out of trivial-gpio.yaml back into a dedicated schema
to document reset-gpios, power supplies, and interrupt controller
properties, and add the diodes,pi4ioe5v6408 compatible with fallback to
fcs,fxl6408.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
Changes in v2:
- Drop redundant "#interrupt-cells" dependency enforced by core schema.
- Pick "^.+-hog(-[0-9]+)?$" for hog patternProperties to match
  dtschema's schemas/gpio/gpio-hog.yaml ("-hog(-[0-9]+)?$").

 .../devicetree/bindings/gpio/fcs,fxl6408.yaml | 96 +++++++++++++++++++
 .../bindings/gpio/trivial-gpio.yaml           |  1 -
 2 files changed, 96 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/gpio/fcs,fxl6408.yaml

diff --git a/Documentation/devicetree/bindings/gpio/fcs,fxl6408.yaml b/Documentation/devicetree/bindings/gpio/fcs,fxl6408.yaml
new file mode 100644
index 0000000000000..bc65903bb3e62
--- /dev/null
+++ b/Documentation/devicetree/bindings/gpio/fcs,fxl6408.yaml
@@ -0,0 +1,96 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/gpio/fcs,fxl6408.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Fairchild FXL6408 I2C GPIO Expander
+
+maintainers:
+  - Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - const: diodes,pi4ioe5v6408
+          - const: fcs,fxl6408
+      - const: fcs,fxl6408
+
+  reg:
+    maxItems: 1
+
+  "#gpio-cells":
+    const: 2
+
+  gpio-controller: true
+
+  gpio-line-names:
+    minItems: 1
+    maxItems: 8
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  "#interrupt-cells":
+    const: 2
+
+  reset-gpios:
+    maxItems: 1
+    description: Active-low GPIO connected to the RESET pin.
+
+  vcc-supply:
+    description: I2C-bus interface power supply (VCC / VDD(I2C_bus)).
+
+  vddio-supply:
+    description: GPIO port power supply (VDDIO / VDD(P)).
+
+  wakeup-source: true
+
+dependencies:
+  interrupt-controller: [ interrupts ]
+  wakeup-source: [ interrupts ]
+
+patternProperties:
+  "^.+-hog(-[0-9]+)?$":
+    type: object
+    required:
+      - gpio-hog
+
+required:
+  - compatible
+  - reg
+  - gpio-controller
+  - "#gpio-cells"
+
+additionalProperties: false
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
+        gpio@43 {
+            compatible = "diodes,pi4ioe5v6408", "fcs,fxl6408";
+            reg = <0x43>;
+            gpio-controller;
+            #gpio-cells = <2>;
+            interrupt-parent = <&gpio1>;
+            interrupts = <5 IRQ_TYPE_LEVEL_LOW>;
+            interrupt-controller;
+            #interrupt-cells = <2>;
+            reset-gpios = <&gpio1 6 GPIO_ACTIVE_LOW>;
+            vcc-supply = <&reg_1v8>;
+            vddio-supply = <&reg_3v3>;
+            gpio-line-names = "Wi-Fi_W_DISABLE", "Wi-Fi_WKUP_WLAN",
+                              "PWR_EN_+V3.3_WiFi_N", "PCIe_REF_CLK_EN",
+                              "USB_RESET_N", "USB_BYPASS_N", "Wi-Fi_PDn",
+                              "Wi-Fi_WKUP_BT";
+        };
+    };
diff --git a/Documentation/devicetree/bindings/gpio/trivial-gpio.yaml b/Documentation/devicetree/bindings/gpio/trivial-gpio.yaml
index fe9b14a72d698..aca42dd1ad20a 100644
--- a/Documentation/devicetree/bindings/gpio/trivial-gpio.yaml
+++ b/Documentation/devicetree/bindings/gpio/trivial-gpio.yaml
@@ -21,7 +21,6 @@ properties:
           - cirrus,ep7209-gpio
           - cznic,moxtet-gpio
           - dlg,slg7xl45106
-          - fcs,fxl6408
           - fsl,ls1046aqds-fpga-gpio-stat-pres2
           - fsl,lx2160ardb-fpga-gpio-sfp
           - gateworks,pld-gpio
-- 
2.50.1

