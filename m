Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355755;
	b=s1wgJ2QdszUWAwZF+eIZC5A2Cx+5eulDSU5AjdPX6+iPrc3rvyP/u//F+csBPjwZ72AM
	 6+qUqQGKi40BDdVuTMQ4nEGec899Kp7ZI2fsxvJ/4ruhCVat+48zCv4rFXq8doXgfZahO
	 Ys6TPaxtpC8M3EO3DFQaxLjyNMLqQ1SVMO6cchTieslTIr4PhkvVeDGfXBstiV/SrnZ0J
	 PcQYaEkow7kjBK38OuRLCAm7iLlqHCITHs0AqDgQeC1dtGiCD2Tvb1IrhtU3ABh03iGz2
	 HVHoGGWYo9rFumuDvN4q9da4suih5uw6ZwJ0KgJyfYZVXGSxy84Om9GnPgt/kSnwVeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=cQUbFPGq7/CTm2Qo/In+tpGCyO/AS5FdAbp+ngorNF385JMbe++0Dfk5ySiovduZcd2w
	 Li8hg3h3w4MfQ4QpddZa3rjEXVFNUtXzqG+vPkmhfsK+sGjN5cDTPPNzY1zofoqGfQ8/p
	 6VXtwdKIV41gKWZM6FkJRcTPBCfjwLNfFwRbChZzF/q7Hai5hrFE1sGdy7MmrTBQJVo0U
	 6ou1td0wG28yusOLINftbZUScZvQEYheGtFy7tAh1EZAKppyEy6X1+bL+2iqgCP1BXEM4
	 3KCjjIIarkFeiWfgjyDO6y+BRjNfLVJf4NPrZ4l7c6poJbVjyzl+Vm6VXV+OVRqmZrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXcngflu;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D617606A684
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D617606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXcngflu
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so32746945e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355752; x=1798960552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=cXcngflureHr7/4eVrzY1iohXg+ysFq/+nX8sG3blAoc0npOQQNyzSZk/YrltqlphS
         9agfGu3XNh0uOmUY6WRk4dP0DiAmKjpXlL/JTLrsyg1Oeyx9x8xdk72DaFbTQcWXm48t
         F44mJqWV6bWr2jS3lLjsTts1s7AAhs31/kfM2ewhk8URhOvfnDasjb3M7vbJooJ1tt2A
         iM5nu54k8sZZlUaihO2oIKtFTskYbK1+Sd8S5+DhH8Q+fX7z53NHqUoUGgjsBB8Pfpc+
         PkEK+XI1PXYFW+9/KGk77uGFU21uBl1va9P19mUINIAaRjKUpd5c/TtXzeV3vUT/lD+E
         is/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355752; x=1798960552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=RIbEot8UWBvD+aV8WC5dRbcGPX7O4K5p1mwOGhw0zKhD36YFrUT8vTDewu6kdFixlY
         WtxUYSk+dyW919Xvy332vB8LriSyTS8J1UnJpZHypFVD0UTnTpcJpPySBr5fIxe6NXaG
         nC/1w1ObklRIF9mcQFrftRsuMgPlqXLquJUgiamUUv7n3dNn6LrxzVUJt9JSKQyn+s5m
         t6BSoTIGTb2H9XQfFoTWWG95zW0RsSrS+9QcaB4MSNSxqT2aE/TMm1MypIV1YZ27vGUB
         2DRknouOvSxDFZ+7BcjV+w0NtXnjmAUszJZdLAw/01XMe0PIsU8LU74vjlSDVzrHS0gx
         lmBA==
X-Forwarded-Encrypted: i=1; AL+hErEsjBm5lybHpjjO0rsY73vDt+CSt/FDmUuxYM42PKiwpYq1gdluR/kD5ZJCtGeBe5Uo4m39Wl28HibsQKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoniWTQl9atK8rAtjtluucSbauSx36+zsT03D52Zq7+vFtdVs3
	gCCD9NVvT7ezx6Or5kNm0TTAHNLTIwaHB32rAtqZz6lwHiRr2lj9wCih
X-Gm-Gg: AZFdTZfQMKGHCY7lph/o04tFKP94uVi4mSt0PjVFRS9en7McYFErsnzYOyCV/QALPlh
	lyXz6wzZ4FviD21A6ynuOO8/rJ0W63NqiC4Zy3rL+DiaFW9L3g/bmi9cyJ4B/Gtd6O14vbHfVv6
	69OFhm4fowiTL3cYt+pCiFgcymVo7C3ewK6dsi3lLEVJkgBh4nAqDq2F5wgmCz9it47/IMpx7uV
	jspxgT07TigeViFDiUkvUEe7V4kzY2MMUYDqwI6tR96SsOE3CfvIOjo1jEeR7JWhK4OEE9fYAlu
	aFfBfy2uHnL22XDpIXUYdf5igvGdMBfDsKmSMuoaba36e13H1fAr9wpU45C2OpyxIl8xJEPOSOB
	Jb/YV+WbWCO5l5SdczdV6GeBSeqd0GGyjKxZUjP7SZnupI926hIt+RIckybcqjK2dAQ/jK8fAhj
	VTbHYizdAk0cfI6eWRQhxMawXiTXDLhh9kQ2mx5My2XCno88RLHs+ECEU4ivVxrGdjIuU6my1SG
	2woK9DJqSA04m/0xaed/lGF7MGjmPyirBvz0y3mcamLOBQrvrKi0GvzJapeoUAFlYyO3DqePiNe
	+SV3n5TtUPU9vIMYozwdygKneFGAu+5QoZMfDgzvhzPSqPEWinVBT7ghX1GBiIiAJVE3XbS65ZP
	cyKvKiA0neyftO1dREgu2yoeFPaX17Vy5VnIfWzHlz0C5
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id 5b1f17b1804b1-4bdcf85bc2emr250668785e9.4.1798355751758;
        Sat, 26 Dec 2026 23:15:51 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:51 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 4/7] dt-bindings: input: touchscreen: add LG SW42902
Date: Sun, 27 Dec 2026 08:15:41 +0100
Message-Id: <20261227071544.11513-5-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

