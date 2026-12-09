Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847846;
	b=jO1+GLVZ0VWxw8URB/bClT4kRQ2d//QKcKL4Qa44J7bMTppxvUa0oap3NjGzGF2ygHbi
	 fPia9Whe0umTT4CAXJpj3atuuO6gbmQjDfBIWLdgmAgW0eQj8vfC0tLr2m1c3qOdLbQmQ
	 2iLiRirjtalIQa7xAkR7QskYymqaDF/Qb8zuW2NJiZ8ckOGuhkfIySmXvFihmSpUqVziE
	 g4Xramf2CbsGrFZ5ChzmzO5V/7Ga4Ny0C2peq2415mfQh34oMx5G5imES6/lUlc7IUCLc
	 FNw0odH2DsJkm7tbTWgRC6t3B8X2z9fZnP68144qeOKMK6DL0iHY2fAsex/CENOSeQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BGnB48v67u9tQe+j4Mr+BMDiuWrPao6U3m8lZbOcaew=;
	b=4hn1LhKOH0BMbQ5nbOKqvE3OE/J9A1qWnLIJkJ/ME+CVzRtmxjhvv3Jw1NCnJGZ8xciH
	 54DWoWezuZLfMfFwduDG3igLIXDk92clgW70moqmjnBTVcmWM+hYI8m9lVureneiaUhA5
	 xEoQqJ55RsFtsiR6kSoPl/e+f0uewEwI5ThR6z+qA/qMMGBRNkqTXBughvU6Sw9ZB6uGh
	 Vh6GukWsuTNu//w1QqCuA9hdSbnvuCG8eb6VzBhvlW88iaDaqcYZFmTk08w67+QuGowMm
	 Q9uDVAYIyn8kboRjMp7aym7oaWeU0UFSlxuSzxs/RS5kJgnoEJQmRP90hxqkBXkgM5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=wVfsvWgt;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAD0606A68B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EAD0606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=wVfsvWgt
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4b8587b395aso908179fac.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796847838; x=1797452638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BGnB48v67u9tQe+j4Mr+BMDiuWrPao6U3m8lZbOcaew=;
        b=wVfsvWgtjc23wgAYE+OVjRcY0ayqPXKKjeFhDYuaGW84vrKOa6l2IQrKWMFAzoOw2H
         dsOK3C1IctJyhXGCoWViidHOchC13N3J65Yvual3sjysCCOwW/pSnjh62t1l6Rl73aFu
         9Mmijooj5FnQrL5hSQXd8wM6paRgtX2Q9Y9hkZ6XodVGvNI57WFJmAg/DtlmJEEYwZ9l
         rCUtBo/3wJD/+PlUHpwwSK9X1CFJNX7b2JG+f65KocyAktHa0uku4iH5C9RnGtxOMCIo
         HmN5zL7jlDqcXAzqq64jjJ3nd6Ber4CR0O9eHUE098Jc+NYYu93+jKv+83WVK4SINOPX
         K6oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847838; x=1797452638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BGnB48v67u9tQe+j4Mr+BMDiuWrPao6U3m8lZbOcaew=;
        b=Ey67juUtntdswJ+uoGNSUPwCNQnOLVywWibT1toi4H23I9rs8RIEJz3Du4bb7zpeS3
         4nNuTLr9rQ+3BTelOGoQLvhrwzB4s9A0bQk5xjuA/BwOA8GcHtiLxXKfsB6nDvTKr7Pk
         LYstkFqxH+ma9QNG1lK7HIKk1V70cdkZOtl4HRarly947ksjyWjLfSXKx+bAsWJ6nt7+
         5QtRbbn3Z+SzO/7o4+kTvcymd+99A8r7DH3WwPNjs59xUFxobQrP83oBUb+3nWlbGPN3
         VQa/5JlqpkP6v5Wv9l/YFKjwJLVbHFG1NgadzJnuvkna1gA3M6r0x97DRS2wUIgU4b0g
         lbjw==
X-Forwarded-Encrypted: i=1; AL+hErGiK/dZ34BYwp/MFqPQ7SQpWCGlwuh9UAhoZ5yrEFAgjPc4W3pJA+5y0MPIDjW73aiyO7sF7aMzibEaBbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj3yslNs06q4e6xIF70aWl/PQ4kNX/G7hqXJExvIQz40d2Rhmr
	+GgQOiJqNc0xYGncUXnHVquq9A1Cxe+SARyZc+/s4FHyEiAelAfy5qT6HLu2Yu4vkV0=
X-Gm-Gg: AZFdTZexK+P+HdMrC3nC1ZPWB8/XcO26ZLk5tRi94GJ/Ebt/m5FHHfawcfPcOlBE0Wh
	0LmIHERxU7ZMjFgPtUIRyCQyf+jOAI7eAx17jwfWfVjL2LWrc/ikYHa/1b0yPyjLtO5PNvWpkxt
	BXcZLcaNhqXWmBOAdjo4FQLfYZgQsi87xfkA2/k8NRmQajmY1150vtrEfm+OPT9K+UURw8t8oS1
	OUXoZsqbne2KdorM53Yjh8we52/dio7em8zYl/X41yyQcJ6GrkwXQWaeoEvDZIT7IOCiCiFk+n2
	8lU68XIped2RCD1hLikVGHXF3oImt3Eh45uzzzZu6GtgslD7yw8p2OeMS/3XPvxaO7IxNGREb8v
	8+j9rl8D4ATDwC3tiK+AurgGMS4lEljDtNchx3BVCJMF9+7roakdrBticH2gRpi2IGD6nSYwoO1
	/rOvJw2+6PK+q48d6qpHRCiOkyusSgCEJb8o+1gzLqshBiOeHianH/H8eZGs6BCu9H20jKmBGk/
	rIhLRiw7CqBeYAIj6qnDUFe+N4gFebq12xgGOkFw+eltvvYLW40iwo+gPCgs5bZqZnuBv3/KLs8
	jkD3q5NdT1w8T4HafKKgrmmp57VCdB1FJJKN
X-Received: by 2002:a05:6808:6ec9:b0:57f:bee:8f37 with SMTP id 5614622812f47-57f93af84ddmr3436806b6e.4.1796847838370;
        Wed, 09 Dec 2026 12:23:58 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0647f2bsm2743147fac.8.2026.12.09.12.23.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:23:58 -0800 (PST)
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
	Daniel Thompson <daniel@riscstar.com>
Subject: [PATCH v2 1/2] dt-bindings: interrupt-controller: introduce toshiba,tc9564-msigen.yaml
Date: Wed,  9 Dec 2026 14:23:52 -0600
Message-ID: <20261209202354.2239914-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209202354.2239914-1-elder@riscstar.com>
References: <20261209202354.2239914-1-elder@riscstar.com>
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
index f6574caff6e43..9c0dc4d77bd46 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28886,6 +28886,13 @@ F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
 F:	drivers/clk/clk-tc9564.c
 F:	include/dt-bindings/clock/toshiba,tc9564.h
 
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

