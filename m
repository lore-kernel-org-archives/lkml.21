Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007981;
	b=q1HTtnObmQebtbbInTtrTHd0rf1kAhq1zJ9JuLnFHHBSeDIIPskN5qDKw3eTzeo/imwY
	 uB7l3KR3kW6i8AdB1OqR1tuk79Cxi9tKBo9BTkBfRiVRjw+LwT2oYI8OYIqsivxy/dKI8
	 tl1mJ4Nxn+vqA0/Z/cz1fuZ3yQse+UUnWFBKGvGJQkNuyxkQtsehooc4r5keS8oiAYpQ7
	 dFJtw1H5Oti13+Gq5fOoi8T7Vepo4MazVqpijCZBwNbhtZx7SupQ5rxsXQWCinLK1mddB
	 eHvp17KIgDKM3XySnVWKYiJsLPWIuQy4rNxH8pLBiC0y0jMLQ8Py4ec3wyaoYjTQ7gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mqtb9cX5hnfLafI8d4O1LSab9JBlyG4TyNSTPPDANGk=;
	b=fCSda7AY5rC/5ObLZsUS75MXekWyWA5b47OUl9tHm1GDhdtMg4zv4OaDEKQnevmmLQBH
	 DMvvaeguT0smjhxnE92cG2if20CSiT/QGe5r1De46By+B3tudp7mBOgoAAVm7NvYO/w8R
	 KgW8dXex+INm+UBrMAMjVkg3DtWOMMq4e9+X46qgS3VhaSPMs/UHJPMQd335neNQzFPmG
	 8ReevHtc5zT5rYFkqPDGDOn7J5GX542so/XgGZdnBHOR54ZKRlG8jO+kTTW197o/8UkF9
	 /bcpliqx2IoaReJRm3uYKf5PDLNabCi6GBbDeLupJ62atO23mcXybijHsca6odl0hCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=mAdDItFb;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BD8606A331
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89BD8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=mAdDItFb
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8629c7cc36eso518930a34.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797007980; x=1797612780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mqtb9cX5hnfLafI8d4O1LSab9JBlyG4TyNSTPPDANGk=;
        b=mAdDItFb3/oVd1IoMflnA6cxsd4JcliOMTe+4XkwHfO7EDkBLETab2QZ/4G46YAntX
         2upt+4t0+iKn3Xpmcj8geAsCWxM6stC9w3OOHGHVLPN/EWZpPWywqsMCTa5EZtc2178Q
         NWrVosp2c5Dn2Debax0rzhINlDrOMSJPsjI3QuF+MHUodbPZPhs0XJVy1tCkryQ1YhD7
         aDFOulZfpuq65mz7Ea7AXWYfKAez+q87V3xllWhh6FBhQXuxpeIaJnnzhZbejGMm+mey
         0xqp3eBKL5Hb9Iscj1xs9efY3uP+eIslMJQ2T0+cVe4oGoBc8jhiN/hq9+E0cCEwZEtg
         gFyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007980; x=1797612780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mqtb9cX5hnfLafI8d4O1LSab9JBlyG4TyNSTPPDANGk=;
        b=BvlvXbw5t12petlrB0qGMC3pE5/u7qPEbte9eTP8GSE7Lp9/QKC3vjeZf32WmhjIlx
         xeVKK0CAJuXMTWoeT7LfVkx6tQq3+iLq87KYJ+XPmnKc3q0sp0KUpXqvREK3rzqbxLgY
         n/5fUXGztDiGGkilkWH76wDPPZ7SJuX3XfzDaLNSP43kbpbvSReomuJWkIZsJD6qUcy4
         8rKVmG/VpS3E0E8zdprFr2I3TNaJ7NeZIHRhP1Z4y3j6/TEHLvC3TP9RlBLOWXz6/Zbg
         Wwf1OWQAB4csdadT5JY+5mHb29I2WTIqd7CjZND6YwQcvJVwwXXAB/se3qzY7AmSDGDF
         a4Gw==
X-Forwarded-Encrypted: i=1; AL+hErEimQyu088WqsXbTmRYfxJxTlt3FsLFU28fIGC9UBODNSeYWMVVyECm6w6ZRC0NInklUqPmK8eTr91Dl0k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mrx5kn96ALsmG7YZjoGM4uzpZxxaXos9UIvBvlIwcROZuKX1G
	Jb/joGK6AnEtIDzBy3yYuaOgALBmNW5xIJwK7asfZRJe/+M9GXXAihvhe+8ZsfNkSJU=
X-Gm-Gg: AZFdTZfzXEpGU2x3VKdXFZd+kVSHHWw0RRxVXNph4fO/yZzIsikdaMUNek1vwhyJANA
	xXVPwIViUwzC+KYhIwBs9uL/jM2uIGX7hFsbeHtKGHAP7hQMc+sFEdDoWb8JQ8zd95q11eOFAcF
	fQIDxQA+6N5e91a6pXJ359cdqNXLA5g/sevLcygMvnQwhAqr4Nd0P4Q9HJ6A0SKNOMVnrB0Ip89
	lNVdxbD99KFgDuzDc6TiM9BFjZfNLUNJqONfNZrn6Y/qv1CIbJagHAW2oKmjK4M75IXScmYLetT
	KzZBh53f7iNInMJH970WSh592RuyNNDN2j6PGTq01Ai/NXsIuaybdgbb8obmDjMskvBysLEXQT0
	N66be1+nWpkzyv8G6uxGj6AIQJDcSa9XFA//pecR+Tyvo5xANp7Ccb2uMJH/f/HQDf3HxjOm1D7
	wnOAX8LTslbCRGpTt2bayPOESUdJKO1Nx2fegBUGTOSMsbg1ojBhHOc27TSDSe35lJLv4netSNf
	moZyLu0KxWeLtRT2jOJLCqMxK7RDP/z/mmVom/fZ/KGQKSsHzc1vgtJrIZ66Q5JnrnqTEpiyRZG
	ok21DiZyvkoO4O7K2z0o/ENsVIFWLssLOneyO15EYl8xc2Sm2t3zrv0d+Gs=
X-Received: by 2002:a05:6830:905:b0:864:5046:a402 with SMTP id 46e09a7af769-8645bf08a23mr3950824a34.9.1797007980389;
        Fri, 11 Dec 2026 08:53:00 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d577e0sm1824447a34.18.2026.12.11.08.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:53:00 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: tglx@kernel.org,
	radu@rendec.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: p.zabel@pengutronix.de,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	danielt@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Daniel Thompson <daniel@riscstar.com>
Subject: [PATCH v3 1/2] dt-bindings: interrupt-controller: introduce toshiba,tc9564-msigen.yaml
Date: Fri, 11 Dec 2026 10:52:54 -0600
Message-ID: <20261211165256.3050979-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211165256.3050979-1-elder@riscstar.com>
References: <20261211165256.3050979-1-elder@riscstar.com>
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

Define the binding for the MSIGEN interrupt controller present in the
Toshiba TC9564 SoC.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
 .../toshiba,tc9564-msigen.yaml                | 71 +++++++++++++++++++
 MAINTAINERS                                   |  7 ++
 2 files changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml

diff --git a/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml b/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
new file mode 100644
index 0000000000000..fa427a5b46709
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/toshiba,tc9564-msigen.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Toshiba TC9564 MSIGEN Interrupt Controller
+
+maintainers:
+  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+  - Daniel Thompson < <danielt@kernel.org>
+  - Alex Elder <elder@kernel.org>
+
+description: >
+  The Toshiba TC9564 is an SoC accessed by a host system through the
+  upstream PCIe port on the PCIe switch it implements.  The chip includes
+  an embedded PCIe endpoint with two PCI functions that provide access
+  to various peripherals within the SoC via their BARs.  The peripherals
+  include an interrupt controller associated with each PCI function.
+
+  The TC9564 MSIGEN (MSI Generator) implements an interrupt controller
+  with 23 hardware interrupt lines.  It aggregates these internal
+  interrupt signals and delivers them as PCIe MSIs to the host.  Each
+  PCIe function has an MSIGEN instance.
+
+  Each MSIGEN uses a gated clock and reset line.  These are provided
+  by the clock and reset controllers internal to the TC9564.
+
+allOf:
+  - $ref: /schemas/interrupt-controller.yaml#
+
+properties:
+  compatible:
+    const: toshiba,tc9564-msigen
+
+  reg:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  '#interrupt-cells':
+    const: 1
+
+  clocks:
+    maxItems: 1
+    description: Gated clock from the TC9564 clock controller
+
+  resets:
+    maxItems: 1
+    description: Reset signal from the TC9564 reset controller
+
+required:
+  - compatible
+  - reg
+  - interrupt-controller
+  - '#interrupt-cells'
+  - clocks
+  - resets
+
+additionalProperties: false
+
+examples:
+  - |
+    interrupt-controller@f000 {
+        compatible = "toshiba,tc9564-msigen";
+        reg = <0xf000 0x100>;
+        interrupt-controller;
+        #interrupt-cells = <1>;
+        clocks = <&tc9564_clock0 2>;
+        resets = <&tc9564_clock0 0>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a6474e59d1e5b..5be3b76190aea 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28946,6 +28946,13 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
 F:	drivers/media/i2c/tc358743*
 F:	include/media/i2c/tc358743.h
 
+TOSHIBA TC9564 MSIGEN DRIVER
+M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+M:	Daniel Thompson <danielt@kernel.org>
+M:	Alex Elder <elder@kernel.org>
+S:	Maintained
+F:	Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
+
 TOSHIBA TC9564 PCI DRIVER
 M:	Alex Elder <elder@kernel.org>
 M:	Daniel Thompson <danielt@kernel.org>
-- 
2.53.0

