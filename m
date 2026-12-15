Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308857;
	b=LKMy1V0i8+QIGiO9B8J8A92aNktmfG9hPzj3xCQROsMC/M/iqVJjr78YYvOjHigN5eSE
	 81r89TuShu52VDsVIrOzPkoIjhb3r1XMUTgGwuoCzRwaztP3iMZfPfVQV8Tl4NWzNt4fc
	 B723NJTWtDnQkioNKWyGzmqQO3qZonSHxOsTlgC/Z1lT2vauahesWMaFcbJBDyiifl5r3
	 VjmVIKzJf0j1lQnWuqsYowirdVpZuaJ06v91ga5Mt6k+ZvkBUaJOxhXzOus0nXr5FLpk0
	 lYayqDIj1itFodHSzEM2Yc3YvE5p8qLDTlnWpiSObrFkIUYLf8n2DDAJ20QquxcUG+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=SgR0jEyAThC3tnBtJbB6q3enhqjwhbVf5OYRjCCfmtzjCnvaRoT5qoLgdsGx1d7N1BI8
	 0GQMENcKKyB2mO4Ncx7yQx1Qo8ts/trYaWUVXcgxPB9QRFppFH2F8mQYj8KGkA5ZhgkCS
	 tPgQRpKGYwzTEmeIJTSe+ZI3vfzhaA88dFWZphDYSzueKbCVfQ/7juGcbgQDpjcUBrkWp
	 DVtvkFdzPWyGLywUpfklmwCYy/hFlwSnulDMvhjvWn9MDi0pcv9Kt3WsBVUmR580YxNmP
	 N5iAUBGDi1a4nN/I8AWlQWi3YExuc6gA/xRVONRWzLTReUi8LJGDYtYvNx5DENhTHTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zMNJfaE;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9CA606A698
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B9CA606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zMNJfaE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso2916275e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308856; x=1797913656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=0zMNJfaEAXc5C0F/TXIo/IY4gbZjDZ0o7FVMpDyhGzqMT36C18cpFHoGGc35ZwxjWh
         ZN+cm3TzVeu1VO5iPg0pFvVs6DFcjUM02fDI9H7j27h0aYXdOMewWfwSZFOn6XKj22nb
         OX/7SMH8QtTp+HPwTEhzgLwlXoUNHkpyt+aim/8gHa8IwEv88MADQi8KSd8ej8fcttzu
         E5pYG/jCkv1ZgGwZazhgLEQYHcxiOwp8a1ql333jJSBtvNTdf/pprXk42CBb/UBTOdfz
         52UprSNWIGtaXDCJsEMZPA61jPZ69m+k6rDvJTTf++WRplk93t0NE8sbj41ncs53Tc8E
         HoZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308856; x=1797913656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=UZwxp95ZT4XeghcwwrN6IFrABGMI7uh4zOeno8uX3IaMOoC0BncwU8cTVZ+5KQj9Jc
         bH//fm1kwlHheyF9xd/jvKf1tEdiEY0IUh4w3XMWOZFuV8CUbWmSubFcVPfWomqNAIhH
         LUDBeV4ozjfJFJ99c9V7Qm8yI9x4TL1bmViydKUKvvk23o6A1Lk6cZ3wy3ijkSr5l6B8
         9XlwPVkd13g0CEYRSNFPnVBAAN8FfgQKMxQygia1Ym7Y/J7jjs7UuT8A1sntVhaLHToP
         K+OJaBzLD0WQDk48OwaGBehlfPxwN4Od6dtnTWiId9SK16ENlD6O2XhozoGbptG1F19E
         fG/A==
X-Forwarded-Encrypted: i=1; AL+hErF7Xz//mN3hYHFhaZ9mehGEEIKGTMPGggH49gCGrR7wZzCvc7ThEj81Js4cp0F0uJpEUNNkcgc/EsrXpk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YAMvKO09ECNZGH98mXml7lrmrOlsOzl48dmTQCQDRhpNilEXV
	OCDqb86jvf7MMYoGQOMYTQ62vYWQKOotww3q63Mx4Ej5zwlnMun5pX17w1nf6UZg3XU=
X-Gm-Gg: AZFdTZdiyi4mMVLVTprq8fFlCNgphovbQKEX2/MYOVo1jAab6fYn0HsZ1xcdpbpmOay
	ceAyysW4frj+1A4mInShcBN9sc6Q6G2sIDipNljQp36wrM86NfYnupRljz7J1sgWcXZ+6+4u5Q7
	ZNxqqpRjm6A13o5z1TUlzWAmK/HOPz8G/gi7T7cGxVEDML0+gzkjs/gNWkQhSMwBscqjDfsH9m/
	47vWW/EDKRrZq5JbNoo0TZ8ghAofDwVaGlndDGo8fdcRi2cyeLBpUP0SfLTr7HxulXv3YbCRtoB
	ZtPYPZOBjTGyvvllGd4D+yNEJORyskkO7/E423aD8til9bhpq0ha38jykbDXRHzfzxiVQia+7bE
	hbIc2YXLrN79IEqXwcnuS0UmWIWY+CFgG9RhN0PD9qT7pYDX3Xnin7fELv3eUCe9ufKD40bBs2o
	iaTppxe9YHP7hxY7Fldxyw+tnX0wKC1GyhsGhWjjOSL7As/c0Q4juGnHpALB6RA7vnjGnc9CJzg
	SyswOY9z8ZgDoH+3Wv44Yeo38csvyFC5ra3d+BifszHaoL9RJZlAoZn8Wa5Ns2kyDL1VGfiP7k1
	3WQh8G2KvjHOb801jLCa/ShbCeYAVc3EpM3QOtNKTY6o23gvn42kCiKMUcZB9dF2Qwz9lIwibTj
	+4v6pr+M18DeeyRuSfsmZOxM=
X-Received: by 2002:a05:600c:3e0f:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bd8c2eea07mr12285065e9.18.1797308855541;
        Mon, 14 Dec 2026 20:27:35 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:35 -0800 (PST)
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
Subject: [PATCH v8 4/6] dt-bindings: input: touchscreen: add LG SW42902
Date: Tue, 15 Dec 2026 05:27:24 +0100
Message-Id: <20261215042726.73674-5-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215042726.73674-1-rofikcoga@gmail.com>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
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

