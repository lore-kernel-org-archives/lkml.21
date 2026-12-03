Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259070;
	b=iViDFUYmGSuOqO9zpRJKw6sYZY37gInh43ZxODjCBPVp76SVuISFreDxyU2eDkQuWgde
	 b4ZQjlzh9uSGND4CCqO9zV0FU+AOhYEBNoYevGyKzHblhfHLoawY2RyUF9npSYtRjcAQ+
	 X81ITV9HhhgUzixtTh6Whox4jgcWy8He7i3rVe6sRziM4f+vebICIm7jugZkiXAxVlQsT
	 afKwBFSSua6paUnVtlFQWV5CILD8+N4z6YH5CrYY319WSMQjzJUKsLbJoIWYGD8elIFdC
	 gRK7NcPrdp1i0pV7Mv1WF4t1nFzZUZlu1bCM8azEJ/Nz0xJXrRocYYlyy8Hegk6K8pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PeUJN1ZzqDqu2hvkvEeAR1Hb1sDu7PauMiwfe4aLH1w=;
	b=AgC1speYsIEcyZ/OYhyiJBaiUGhHGTvPoE0ZymVsf4HK9ZERCZIs7L8SBcgXEjznXxuR
	 uwYySlETlFSHzc9zEfXdAvv/gFiIOeSM5lqZXSBmY48Wibo/ebdsZZewz9IS5ctHt5G2P
	 Z9NyuFoIO4xkqknIvCVrNmDqipGB9hf31WgUwW812GvsASqv4CgVjkhzYu5UfdbfGgAAw
	 mfiB/MtwjHhGDl1hjyTIHrzgTH/vhStlDzQWY8AZ9iXB0s6Zqtkdbbwc7dcdL1hKvOfuc
	 6lHgY9LT5usAaaNyx0GqPyCK1WAsjzOlvku4NM3WwXXr6dQmnGG7dtJ3+sdFV2Rq8+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+3F4cCG;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE3A606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE3A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+3F4cCG
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-18818daa3e7so246187c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796259069; x=1796863869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PeUJN1ZzqDqu2hvkvEeAR1Hb1sDu7PauMiwfe4aLH1w=;
        b=a+3F4cCG0EekjujOwrecNIz7nfmh9WU1howyZaRNBtyI1qc5eH8wCqFkxLgyZLz3Xe
         d1w4Zc+vP7/nACplAnVZX8Vf2cxvBs158mTaE2yZFMTYwjPYlDifc1qZavew10tXdhmb
         3m5zhLwDSU9CJgAfiqDCgpv+iilkhuwpG9DFLwSZ2d/MGSjC2KoDHBxNRDaGYoOkvhdU
         K9SSONCabrH/xY0PRyvCL9jZYvR2M3q3ORgkZxDu4mlH4PePudETYEJ2T/ypkFy7YWP2
         WR2jNTPIYr5WIudKh5dZu4ZjwFS4IZvr2euFGN4Kzj0A0gjJ2GziUrHwU+JO2jos4oLe
         Ir3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259069; x=1796863869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PeUJN1ZzqDqu2hvkvEeAR1Hb1sDu7PauMiwfe4aLH1w=;
        b=zh8Tatz1/0HY0j0l4UuWBNC8vTJHZ9fZ54dOWSdgAO11nljBubbFQ3b54yGj81D/T3
         ykMyLqsj6a7A/CLRPgC8mJBsW1/A4r+ya8d1B++yXiC5OqmfmlgxgbQ3lf+91MLXNFXJ
         Hh9xyublRx+smt7sDEY9D1P4ieMNj+kHI1/nyGsZJ857lx8dshvm/DoUXGyWnj6gZg5h
         /9qLtOOiSRBFdvDhAApYZojM67hKcKkksAIKALK8Z7psM1tb7C+x2NW3uW3T8EFMPBoq
         IovLZiF3FRQos1EeNluvy4HHhr5dK9YSSOrL1eaf1RQ0gpbFSQP+75B/EADfxEGlO86+
         K5Pg==
X-Forwarded-Encrypted: i=1; AL+hErH8QLUTqP1iyuLPRWw4pBTZztjA4jIFaO2KhxtQ3f6xCjznoSd/oDyIF3gk9GQuvqQ9CQ/eOJifuWTyhBE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/F8C4F7DtzJaCL9NPG/PMWAfhYp9NoNzWS7o2HCBrMA87oj2la
	iQMThZWPlfE98zgjmdNrsQ2ok9jCSvdkq+vm3lIbUuBkQ7ubs6mLJkTBPmq+
X-Gm-Gg: AZFdTZewPA5vCcRTT3YNKvhLtEVdg2hlN+cQQEyfmZvMgM5Z8+lOn7SW3+WPYMeSWOS
	GBqMUCNfBUG8TbWw+MPqbml0obSur/a1VnkuNT0LzarMGgck4mJxVGlZU/udJbE/4T3VzUZ9/cD
	p2ST93SUxvVFBGx274I9CPCyx9GmOA2hFzO5mwXD1rwRXvCsWL7nsKrUGkagu2RdGqnx2sW9/3/
	lvYSlTw2UcCzqybiN5PqVtNp4t4tc/XxjfZ97zK9sgOJQiBXWZ46v2LPnufb97wAu2HhR5CNfy3
	4VxA7/sxblxIFOYSHYYMe8kb48EEfu00FItRESnGnf5SW1EPvwcV1ZMwEu+/fuHWycf6Vm+iCkb
	ceF95STgOqG++IQni4IYth9rUerJgLCQrAvR8Nyq3G0F4TR4og0o5Bd8Hivq7k+fSOrNeE9NEqG
	HLyVz93epo9809OxVfjKb/byj1CMiNK3Yfq1r/Sm172QJb5LnH2vtLj9vJhsRRlx/+m64LRSWVD
	WMTJirGDsBKtKAFPGruMtfbjEtbcZeEyOmpwlr2BBBXcoL4j6PxjkqGnT3umvBvkz4yrSBWXqcF
	ObMjc04Qe5hCuYdkpqFvWl4ZaUzBWZGzS6dDNDOoh+ifPhc+uNbl5gf7wLOMkp/7GoO05AHEgKm
	asN8=
X-Received: by 2002:a05:701b:2089:10b0:181:6b8:31f1 with SMTP id a92af1059eb24-1b5ced83aadmr452745c88.10.1796259068689;
        Wed, 02 Dec 2026 16:51:08 -0800 (PST)
Received: from ydg-Zenbook-14-UM3406GA ([2001:2d8:822f:1401:ab9f:7461:de8f:c16c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm93787266c88.4.2026.12.02.16.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:51:08 -0800 (PST)
From: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Donggeun Yoo <donggeunyoo.kernel@gmail.com>
Subject: [PATCH 1/2] dt-bindings: iio: proximity: Add ST STHS34PF80 infrared sensor
Date: Thu,  3 Dec 2026 09:50:54 +0900
Message-ID: <20261203005055.26666-2-donggeunyoo.kernel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
References: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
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

The STHS34PF80 is an infrared sensor for presence and motion detection.
It has an I2C and a 3-wire SPI interface, an optional interrupt output
and a single supply, vdd.

Datasheet: https://www.st.com/resource/en/datasheet/sths34pf80.pdf
Assisted-by: LLM
Signed-off-by: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
---
 .../bindings/iio/proximity/st,sths34pf80.yaml | 86 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 92 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/proximity/st,sths34pf80.yaml

diff --git a/Documentation/devicetree/bindings/iio/proximity/st,sths34pf80.yaml b/Documentation/devicetree/bindings/iio/proximity/st,sths34pf80.yaml
new file mode 100644
index 0000000000000..a46bc65960421
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/proximity/st,sths34pf80.yaml
@@ -0,0 +1,86 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/proximity/st,sths34pf80.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: STMicroelectronics STHS34PF80 infrared presence and motion sensor
+
+maintainers:
+  - Donggeun Yoo <donggeunyoo.kernel@gmail.com>
+
+description: |
+  The STHS34PF80 is an infrared sensor that measures the IR radiation
+  emitted by objects in its field of view. Embedded algorithms detect
+  presence, motion and ambient temperature shock and can signal them on
+  an interrupt pin. The device has an I2C interface and a 3-wire SPI
+  interface.
+
+  Datasheet: https://www.st.com/resource/en/datasheet/sths34pf80.pdf
+
+properties:
+  compatible:
+    const: st,sths34pf80
+
+  reg:
+    maxItems: 1
+
+  drive-open-drain:
+    type: boolean
+    description:
+      The interrupt line will be configured as open drain, which is useful if
+      several sensors share the same interrupt line.
+
+  interrupts:
+    maxItems: 1
+
+  spi-3wire: true
+
+  spi-max-frequency:
+    maximum: 10000000
+
+  vdd-supply: true
+
+required:
+  - compatible
+  - reg
+  - vdd-supply
+
+allOf:
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        proximity@5a {
+            compatible = "st,sths34pf80";
+            reg = <0x5a>;
+            interrupt-parent = <&gpio0>;
+            interrupts = <0 IRQ_TYPE_EDGE_RISING>;
+            vdd-supply = <&vdd>;
+        };
+    };
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        proximity@0 {
+            compatible = "st,sths34pf80";
+            reg = <0>;
+            interrupt-parent = <&gpio0>;
+            interrupts = <0 IRQ_TYPE_EDGE_RISING>;
+            spi-3wire;
+            spi-max-frequency = <10000000>;
+            vdd-supply = <&vdd>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 02015eaec312d..09318d3f9670e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26594,6 +26594,12 @@ S:	Maintained
 F:	Documentation/hwmon/stef48h28.rst
 F:	drivers/hwmon/pmbus/stef48h28.c
 
+ST STHS34PF80 IIO DRIVER
+M:	Donggeun Yoo <donggeunyoo.kernel@gmail.com>
+L:	linux-iio@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/proximity/st,sths34pf80.yaml
+
 ST STM32 FIREWALL
 M:	Gatien Chevallier <gatien.chevallier@foss.st.com>
 S:	Maintained
-- 
2.53.0

