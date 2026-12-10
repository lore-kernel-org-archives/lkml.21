Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916401;
	b=RwHlydNmwM4SbxC6wDlMGD8pwQ/dxgG1qTnQvbfUb/LjZqmeQ+jNLk5OvssFTxZCLdQL
	 j5KCV2nv97xmF9MyHTe0eU+NN0sV5ODMc2+23cfh/Z/xKW9JVwyfPqLu+/mlUv3m47Gjr
	 MHYX3IAOnZ9Y2TsRk+I1CtxMwtjvyzdoMP4YpSpeMs0MkJ+HaK6Rfp0xzjUpP9WfiG4ZW
	 dbt4kvP8gc9YNHZOjNWbCIZRiItRpEwCgy2m1ZrUr0ZYin74g+gDFVZ9JiVpsPPQu2Np0
	 1qCwkq5NmnE+b8gvyBtpEG1u6TmFlEl8/htsB09l6DkyviyFiMqb7JAnFOqRVZ2Mo5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aaYYH0U8wBj+tQloQ+XTHZPXo+UJDG075aC3sSwfHqQ=;
	b=19f6VU+r1PUBhd1o9Sx49plMNY03blUWdoT6OexVwt7EOcH9XXEmvfX6fjff+ilyHL+Z
	 8Ncxs4IZyftDJZFwNABk59X216I68cvG5pBfivUTPUnZp6oyybhkJLbDNTni4lp2cdWQl
	 Fm7mtTcefJA3Rjbeba4gf6SWkT/AQF8OHPqh1GflImld2oqdVyIuJuHZ2A+pEmDZsCwyf
	 MMmOtF/AIr4PqrzKcPpvMZpIEYrluZDbjEMdcwHzhJRnAcOecV6LgP+x8LC72r03DW6V9
	 y/Wx8gPpAW7FD/MrLGfTlXJSbv/ZDlRL8/EqWxxu9+ijnicdxBiEAs0GNonO9Ap+cww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3bvui9c;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB51606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB51606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3bvui9c
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so611346f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916399; x=1797521199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aaYYH0U8wBj+tQloQ+XTHZPXo+UJDG075aC3sSwfHqQ=;
        b=o3bvui9cSS2pkrjetaeCqmr2iTnulnueCW05ACBxVdE70tdAA11qgZYiUXvuzJGRSK
         1q1dFOkz/JbUpGjQW/XsETVW0l7/Uikt2q6N6pI6kytgNsacQdmIJXifwoiOJ9f2LUs6
         1f0jUDEKB+yGd63zussu3jYjiqSSgU6ph47kXCCORdidshQwN78i1kpyPaSyJxlHWxrB
         bQOXe0ekjL9GxhY4C9eKC6oUI+QjUcqIusH2SfsFh9FSoORGoMTeiFEqUe9xkfeF/uXD
         4amTQU8vV+Mq8YyubcYoeNPysFWRK/Y4LWoB5WKjdnpwkNMK3NaOIV4HQQrxBeknzD52
         qTKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916399; x=1797521199;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aaYYH0U8wBj+tQloQ+XTHZPXo+UJDG075aC3sSwfHqQ=;
        b=tifb5X4+7zNtNMO+4zc56GVdM9KqVrOQfXPKCFppeVXLZBm+dCX5P3tAlQOdgh5+P+
         h0a/PLnt+6gzx9LRXcF2NvK+elPyt7Sma+lJDtsRGYqJo1EDGvAncWIoY4f6S+BkwOsM
         XTyBD/suVhDUCl85+GAZwHPKQWLWMCBLKOYmK2E7JoQGdoFPf7tWI+Qw7v6MzlonT2rG
         gijPFo8serSX+MRTmCcAVnFDLEkx66Dvjvfp3iaI9mm6hxO2uJs1KJfx+lAXfR6r4xY9
         5told6ifj2mvmsyEp7C8hhLAej6FyjrTUuGspx+feQS7J38233hy9XwJlArJNz5U4g5Z
         KCSw==
X-Forwarded-Encrypted: i=1; AL+hErHjKgldpl/dLVsxd8hPDy5Pxm4LKPBYAMlRHFYD6r8f6llZ8QKOSrTpB7UBVOwjEQA+FMMZXKA4zv71a3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHS6+YgOYaGWCsKIGcNQrUyXgLbEpL793XNopITQ++qNTeXSU3p
	xoO7oLGq0X5NOrqEZcZ+uaiFcLNHBv1ahA6bgMC14p9pk8Lx4qrgScG8
X-Gm-Gg: AZFdTZf9whgu4H6+YGTO0izDsYea7mBaKUcoPdRs6+apvAt4QsTzbPcPs6kvSACg9Pd
	/1kZKahvI2wNCdSU8WzkJBMilh91o5lNmnhQC+67iWr13+Ztr+l4uobUIQmRZvjtSKqcYVjOlFZ
	veh1AZ8wia/ug6TTQa0E4b7utNKpry0cx4mzPR12567vUVlVcCx9r6IFw3G/NXe/DIlPKSDm517
	/kVjGorViNo+x/DI2jFh4kBtLI8hXrLwV/BWxm9hl1W+jIxhVes/4ZI5pMdPNW0DpV9+HivM2By
	Ivc8VfYRHF7u0/Hkch9u3w+xDf8us+vQvzBRoiM7HjTemfnhK7f8ArrufHcXlWlSfDmqc6MKq7U
	XYMfQeR0hMp2nkqZAM4kDHJsAeQUYF11iN0YpVysWiAyl9UkR2QGW8RjhYu/jtVVL+PIDYZXMVz
	E68N2AgaiV8yZ/VFCqAfS7bgJnBOeTnJT1ydAOpz1jcYR3zvsISt7rxHi5SVeDjc1gCn6OH1QiN
	UFsFeIAZhv73dTFsXEu+PpHA87ZCwLX+LnlBbM7Et+AkioiwyDvekQnDrktsu4AkAO7TPeBFF/b
	UljtinXDqE8IBKVJqTRsejXRK0O7BuHPE/wLPyMC27nqbaxTk5BAMrKSJm+Vg/C+XAUqYcpgcJj
	n2lomq96Czq4tnHksC791o9+s7sxF4kFoRA==
X-Received: by 2002:a05:6000:45ca:b0:4e1:3add:2d60 with SMTP id ffacd0b85a97d-4e13add2d69mr5433549f8f.56.1796916399228;
        Thu, 10 Dec 2026 07:26:39 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([141.85.150.43])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006aa2sm13975001f8f.37.2026.12.10.07.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:26:38 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: lgirdwood@gmail.com,
	broonie@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	daniel.baluta@nxp.com,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [PATCH v3] ASoC: dt-bindings: wm8741: Convert to DT schema
Date: Thu, 10 Dec 2026 17:26:20 +0200
Message-ID: <20261210152620.11885-1-tanaselorena3@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Convert the Wolfson WM8741 audio DAC bindings from txt to DT schema.

Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
Changes since v1:
* There was no public v1 so numbering starts at v2 (sorry for that)
Changes since v2:
* Fix .yaml indentation
* Add AVDD-supply and DVDD-supply, used by the driver
* Add #sound-dai-cells and SPI peripheral properties
* Drop the now unused sound/wm* entry from MAINTAINERS
* Fix errors reported by dt_binding_check and checkpatch.pl

Link to v2: https://lore.kernel.org/all/20261109165522.6663-1-tanaselorena3@gmail.com/
 .../devicetree/bindings/sound/wlf,wm8741.yaml | 77 +++++++++++++++++++
 .../devicetree/bindings/sound/wm8741.txt      | 29 -------
 MAINTAINERS                                   |  1 -
 3 files changed, 77 insertions(+), 30 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/wlf,wm8741.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/wm8741.txt

diff --git a/Documentation/devicetree/bindings/sound/wlf,wm8741.yaml b/Documentation/devicetree/bindings/sound/wlf,wm8741.yaml
new file mode 100644
index 000000000000..299d1f1ee668
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/wlf,wm8741.yaml
@@ -0,0 +1,77 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/wlf,wm8741.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: WM8741 audio codec
+
+description: |
+  Wolfson Microelectronics WM8741 audio CODEC
+
+maintainers:
+  - patches@opensource.cirrus.com
+
+allOf:
+  - $ref: dai-common.yaml#
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+properties:
+  compatible:
+    const: wlf,wm8741
+
+  reg:
+    maxItems: 1
+
+  "#sound-dai-cells":
+    const: 0
+
+  diff-mode:
+    description: Differential output mode. 0 = stereo, 1 = mono left,
+      2 = stereo reversed, 3 = mono right.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [0, 1, 2, 3]
+    default: 0
+
+  AVDD-supply:
+    description: Analog power supply regulator on the AVDD pin.
+
+  DVDD-supply:
+    description: Digital power supply regulator on the DVDD pin.
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        codec@1b {
+            compatible = "wlf,wm8741";
+            reg = <0x1b>;
+            diff-mode = <3>;
+            #sound-dai-cells = <0>;
+
+            AVDD-supply = <&avdd_reg>;
+            DVDD-supply = <&dvdd_reg>;
+        };
+    };
+  - |
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        codec@0 {
+            compatible = "wlf,wm8741";
+            reg = <0>;
+            spi-max-frequency = <12500000>;
+
+            AVDD-supply = <&avdd_reg>;
+            DVDD-supply = <&dvdd_reg>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/sound/wm8741.txt b/Documentation/devicetree/bindings/sound/wm8741.txt
deleted file mode 100644
index b69e196c741c..000000000000
--- a/Documentation/devicetree/bindings/sound/wm8741.txt
+++ /dev/null
@@ -1,29 +0,0 @@
-WM8741 audio CODEC
-
-This device supports both I2C and SPI (configured with pin strapping
-on the board).
-
-Required properties:
-
-  - compatible : "wlf,wm8741"
-
-  - reg : the I2C address of the device for I2C, the chip select
-          number for SPI.
-
-Optional properties:
-
-  - diff-mode: Differential output mode configuration. Default value for field
-    DIFF in register R8 (MODE_CONTROL_2). If absent, the default is 0, shall be:
-    0 = stereo
-    1 = mono left
-    2 = stereo reversed
-    3 = mono right
-
-Example:
-
-wm8741: codec@1a {
-	compatible = "wlf,wm8741";
-	reg = <0x1a>;
-
-	diff-mode = <3>;
-};
diff --git a/MAINTAINERS b/MAINTAINERS
index c5519d67b6f4..62b7bf6e684f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30053,7 +30053,6 @@ F:	Documentation/devicetree/bindings/mfd/wm831x.txt
 F:	Documentation/devicetree/bindings/regulator/wlf,arizona.yaml
 F:	Documentation/devicetree/bindings/sound/trivial-codec.yaml
 F:	Documentation/devicetree/bindings/sound/wlf,*.yaml
-F:	Documentation/devicetree/bindings/sound/wm*
 F:	Documentation/hwmon/wm83??.rst
 F:	arch/arm/mach-s3c/mach-crag6410*
 F:	drivers/clk/clk-wm83*.c
-- 
2.43.0

