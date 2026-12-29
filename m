Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535905;
	b=xUCoxwKAU+tqgrOxplpKpagsXehqvCQCmB4mDMKDWDcWw2uk3CGteqNmMu1Z+KgphkX8
	 t6uDnn7coZSx9/bstq9sEpD7zcZVmlxWWolK/36PbyeA4FlcKTZ7gXTK0r8swY4c+pEgv
	 eqrYm2j5dHXGO4T1e79W7nGVmL4Tl/Fn3+1Xr9tYU5hMnVjvFaSc60QUtRVScVaHvBARj
	 jipT43N9TL3qW9sjPzpoRqrCRbIgelwfib+moJUuh63BiQdOxTkKcDZ39Lr1J3HJzK4Y0
	 EHKH0VgOoJx++Bj+uT6BuYDHrhI/gyIaZKrfb5jZahsbvvKF8hHVGP7edGva9u2pxfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sn8/oM+aIco7WMMLT9VEa59k4QDWuXX5boUXgn0/MnY=;
	b=zQWNoyX66Tudk5uRMu1iLgohjcpum17O/GaaAfSum9FoC0aRwstlYf7C7XEb24IYLwWO
	 Fy+mTWeXHPnjuTCOIdl49Q9Gm9jlVE+Bme3kMRXXUlVTJz95cRM+qez1lCAUEWOPcLFhc
	 i/P33WtOfWa3wYt922+4+57SmmWuERj1CSuhHyhhtKSxvGt/uvkiDdPQv5S+5J5y6t5uz
	 PWiLRCyzPGfcxlXivxuPG0Vs+SA7XNO7aBwzlh1AWL6pO8kbnPRCEvPdbFOfiTv736vrb
	 smB1m6PTbiGjJaJa144qKgLcBjyWEB95S1RZl4ZCD9hhxebRVzD8gJLOUTPaWyWDdJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LznpwzIG;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28C7606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E28C7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LznpwzIG
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so7564028c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798535904; x=1799140704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sn8/oM+aIco7WMMLT9VEa59k4QDWuXX5boUXgn0/MnY=;
        b=LznpwzIGFT0Vzu3JrzuiinaHpVqF61Ix7xAICAfwjjq3RLtO9PvFXTZitz4ZJ1KxFZ
         uEYWM1HiBTPTuBiylEz0+4LalqGZrfxKivwFgBUVVfUNG6HUWuDXNr74YBbpl1ubctbC
         0BJo5UkQszYq4Wr3P2/bqLwWNxMibPScMZlXjBxh9r3e0nI34upQm0660oNUAvWtwpTz
         UgdLfN9b+RiJSOfsdz0kv7zlMKtPHHwFqjqZXVhqPY/P0a29w4zgbj52dpxksGbBA2hA
         uvByknOQqI+YUWrGnkSpmg3mB78+5mi/UmugOYe5Gn69gJNnh5kP/je6MP98g79Wi2IU
         6PjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535904; x=1799140704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sn8/oM+aIco7WMMLT9VEa59k4QDWuXX5boUXgn0/MnY=;
        b=U9moBplH6X/20/7h5Q/ECZYKHEgq7wNFmeOMrqCGdWMn6rRmUzBtKC0mfL2AIHgOBy
         HLCqUJx+rVNTq7PdktnBVVlEFuKJWURFyALng3G1eT9nXQkimwi0aVx0piBbe4U3YtCo
         n3KS6BWPDusKjsbc8x9lkrmiq1OiiTcGygiaYRlTTKTvlO8kZT3egVFmCgAcBVfmz8C3
         Sl4L8w2tPITMO1atJ3qeO4v+2BXE5iF1UsyHyi36AcQaovEsOGU0wlY5h3v7mrtPzx4S
         ebg5iD5wSH1kLO9/7Ifb4Si9cFo3nJjDAvxX9uXwiR7ONTHpMsRaf7MzIltSPEJ2JMzK
         d7Sw==
X-Forwarded-Encrypted: i=1; AL+hErEpkVLVoJQK5pSl3rg5j+TLrsHlVesDSMePa2SzHmqBDW9jte3plD5Oze9E62ZyYI65c0/smq9bUdxrdeA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOWtEcNo8TtoIhEfCHM6ZRiYOppBwfLCgeZNf7ALXE34w7abw4
	t0d2lXvVRfohql+VWBLfsiXthdfzsIaPYHfhe2d7y04ak2/HdmKKmvul
X-Gm-Gg: AZFdTZcA95pit30qQeUKsf18R8foSncNbpK5P80Qz2PGND661HOzuaRs3ONb22RUIq2
	Ew3zJL34tn1C15NPIA45LiFnF96I6oVn0y/THVVWr8Rk0NUNJhj5Cc0AyDcrwek/1gFD6y7IP62
	9jKNaO1eSKCx4kATiaGW83/MhMh7TYuEtLUWPNB6dHC7BKbCl2Ofmktq95uRn+vv4LEeXwuBil/
	capVy1JnHNkLa5FLWHIIHMXKsks8slvNKdYIa3QjXLrOJiykrFBNhWWIcLfROhRMVsCnVpKgrXK
	MW1CObzKe0ZB/P0Zp9yuoFkFbu/v1Ijl8NqMzqCwgPuw52suE63Tvga4FBIE42TKz5rcT2o9sT5
	5YSBm8SPfSC9Ngs4Sb0RxG76ldZOttXCJq58ooI/VWt55MPj+TwWF36seW67jHsNDDX/s1i2iAS
	0jUxvsC59az1glhBJ5RBJgWml3yF2RoQmRKdTdbsl2nz/xMH4zb9obMb3TnLgIO0I0XJjbAUab4
	65+HHCH+mA1MFM61r/KyCyHc5wPelS0CAaPjvaWYCeWbS0CyNZtkpQMsMmrdk0pFk1P2XF/4AgR
	ayKKCxBKaQdKwatomDXb8eSUSL93ntAJBgWb0o6V/IFigRD51i8RB4/vf8E=
X-Received: by 2002:a05:701a:cc22:20b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1c9b7db27f7mr24751191c88.18.1798535903970;
        Tue, 29 Dec 2026 01:18:23 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm88894516c88.14.2026.12.29.01.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:18:23 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH 3/6] dt-bindings: media: Add OmniVision OV13855 sensor
Date: Tue, 29 Dec 2026 14:47:20 +0530
Message-ID: <20261229091725.345469-3-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229091725.345469-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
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

Add devicetree bindings for the OmniVision OV13855 13MP CMOS image
sensor.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
new file mode 100644
index 000000000000..cefc3ecfbc24
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (c) 2026, Mathesh Velayudan <123v.mathesh@gmail.com>
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13855.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13855 CMOS Sensor
+
+maintainers:
+  - Mathesh Velayudan <123v.mathesh@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+description: |
+  The OmniVision OV13855 is a 13-megapixel CMOS image sensor that delivers
+  4224x3136 at reduced frame rates. It provides full-frame, sub-sampled and
+  windowed 10-bit MIPI CSI-2 images (up to 4 data lanes) via the Serial
+  Camera Control Bus (SCCB / I2C) interface.
+
+properties:
+  compatible:
+    const: ovti,ov13855
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description:
+      System input clock (aka XVCLK / MCLK) provided by the SoC.
+    maxItems: 1
+
+  clock-frequency:
+    description:
+      Frequency of the xvclk clock in Hertz.
+
+  avdd-supply:
+    description:
+      Analog voltage supply, 2.8 volts.
+
+  dvdd-supply:
+    description:
+      Digital core voltage supply, 1.2 volts.
+
+  dovdd-supply:
+    description:
+      Digital I/O voltage supply, 1.8 volts.
+
+  reset-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor reset (XSHUTDN,
+      physically active low).
+    maxItems: 1
+
+  pwdn-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor power-down /
+      standby. Optional; when absent the sensor is taken out of standby via
+      the mode_select register.
+    maxItems: 1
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
+            minItems: 1
+            maxItems: 4
+
+          link-frequencies: true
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
+    #include <dt-bindings/clock/qcom,gcc-msm8953.h>
+    #include <dt-bindings/gpio/gpio.h>
+
+    &cci_i2c0 {
+        camera-sensor@10 {
+            compatible = "ovti,ov13855";
+            reg = <0x10>;
+
+            clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
+            clock-frequency = <24000000>;
+
+            reset-gpios = <&tlmm 129 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&avdd_cam_rear>;
+            dvdd-supply = <&pm8953_l2>;
+            dovdd-supply = <&pm8953_l6>;
+
+            port {
+                rear_cam_ep: endpoint {
+                    data-lanes = <0 1 2 3>;
+                    remote-endpoint = <&csiphy1_ep>;
+                    link-frequencies = /bits/ 64 <550000000 275000000>;
+                };
+            };
+        };
+    };
+...
\ No newline at end of file
