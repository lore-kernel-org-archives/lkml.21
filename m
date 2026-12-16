Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392246;
	b=2LR4OzlPyBvgAI+z61HTccnJ/L0ozOUYHyZjJmnhlRyptCEB2AdcwwtSD42jPRvzj9Pn
	 //jjoQLV3s72OwJaS2oYzlrbUxzBOk94ijaZh584+i1oMusz3VqEY71DH7evcPn2BOz1t
	 O/eL5iufRKXYuydlX2uJ27aPlQPe7cIAgPT6V7zqWlcL8lJE4ZkIHj+gcOreuhAYPKLub
	 YZwcWdOm8pc+PJPqOm9q2XngASdpkaDeFUON710iS+nMwNe9Jz8LFpO9PU7+iv9tsJ8Cu
	 NPu9dDgSyE5+56wd30LfCSIsRx7RVQmu5vXnLj2Y3jb/5Ctwgo079RW+/hCdIIMsQ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=;
	b=KYCJsAwDU321qCRGucs7OiNRoTe5RqZNF0jgHxsEYC/k0VHV3urAdOZQ4Ktc0n2c5jlI
	 zKchRyMfRilLVUHzGOyI/xfBefmh+Lnp3FH6PofYzvtSM9tCYWoNP9PsALuTH2a/N0ZwX
	 h62Rh06QyGF1m0GJSp8d4cbxbLOP6uDJ8sV/1SnBJpF4jV8S9IYqOgaLhkh+YeCEI1EmN
	 6GkR9DpY/VnSF/Svkg/xKOFJUhBk4Y2dHQ4c1ia6oHVWS9h5ZYdvRdRBNUZlMAVyG6Da/
	 V5T/sECbuOKy65MLuu3ZnVEqsryhrAPXXBMJUXHJNCP0nz8oovzTN0icFU/A9mmnkPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNzl1AaI;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D47606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D47606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WNzl1AaI
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so863170b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392245; x=1797997045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=;
        b=WNzl1AaIqfChU+187RIVnIsp27djhGK+Ppqts7fgXPGu+GeneD+cMBqQ3aaboVWb2Z
         /+dv6ZSMM/w601nDCksjL/Srv3gklWJfOjJA+aC1/+wp9V9nXgwTYWgsWP6/lHVVRYmL
         cH6d4TkYtalPM59Sa+XqJdV7Zd2nJw9Am6UybPwgpAJNa5HJCzk589TXStfMfqraoTcy
         dH5KKcRU7mNbweXTGgsrU4wrV7OXkl4VQxAzD1yFdH4mnOj72guqtJYLK2sGUAiC8gcU
         dbkFSFUYqn42gtQsWoyvtNKAbTquGYYxNKADo2HAYl9mGvADtVM27ao4X5hFz9uqc77h
         OZMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392245; x=1797997045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=;
        b=kk97DSTjh2BuifzdOJ1GFuoL+PFO6hOL1PIWy9Pk0jCM9vmnmRYrghhi5NJsMvUdVW
         gP9Sb8R+NWtdX2rolNtL0Iwacl+wcFhavysp8RBHRJuMnjJxy9icdTNSWpG5AgilAZF3
         TvUBmaqw/PIVY+TkU8d7eyzXcnRHrV22ZLF17TTGWr0Q0OFznzFYwUcCxjG458NWqEVg
         ck5PWeH1Ru55HZA9QWse4m3nPTPxwiI+TJ+HwBS9e1Dr5wGgKo+21oURDZSuFKmjKr+p
         diW+UI+QXaMYZMpSYGJaUDYN969qE6NpplrObune8CI7muSLZngPCpdzgaBdYwY+EoUJ
         tsew==
X-Forwarded-Encrypted: i=1; AL+hErGKF6eBWAFe5dfj7riCOd63VJzEv7Vs0v+RCDJycFix38D9n4dk9BHPLID9cAfWMeJOiSA09jRwgSrRm9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEz4ip/OdDk9v3gi3jJMTWTtc3t4uRcowwW48EnRfzzsN62o4p9
	qWsyCejkMFbaA2mK6PU75iF2SYOgnZEbdJmMLDBH+xoF4ChAwbQYxu3A
X-Gm-Gg: AZFdTZcc7b422x2QPAcRzXZUC2K3QEAG+6BGmDJaZ2UijY+nQQmzO4fcYG12R/qsEWj
	+rQYs1C0mkLtbpOtc5NGlAd/Ryyl0HS+PBHRp2afgJtBly+taWSzrwRBTccTpiUKLYNyTwuV2h7
	ufzncqTyCbJNW7TuPy4KRGFVqOpLIMWmQrWc1fruw/uTxP1Y4GKiuoB+w4UlXU9ZvTwdHEInm6P
	DkO//BomsgSAgvI1hdOm29Q+yWQ7glGmjRtPkcx5K8qtaAz/GsgNmZj2rYC70eJ8QliE6UNiYUw
	YcnGFCQ6Si+jD8niH7n6/XhS6rFH6cetVdYf4uqxiIBklOHy855kaFKeEyFhfIebUAP6/oqI2ly
	3x9TcPwWQA0gjeFE6BVf/mrMPhz+fm/JMnv/eE1/hsEJiAJsUzpg4WLL+JZycyueL7Yq3abV7WE
	xiQmL/SegBu5qWWvjxjcNSlIUb6j70LonD2dwF7i0lEcy03g6ScXJib3D3SL/KmyYs97ML3lYWX
	50vPB4Z1cVR7OoPa0Ndm0ga4FQqnV4EJabqs1sU3qbz0F4sAg1TYffA4WcqDmE/4B+voB7uKaUM
	fXh4ggFe3AoYmmuZoyrJOBbbEcmTOw/daT5h7m8KMsKwheXEFwkUsDCyORom8V3Bx/8p
X-Received: by 2002:a05:6a00:9a4:b0:878:34d7:697b with SMTP id d2e1a72fcca58-8f0a3133378mr730347b3a.41.1797392245385;
        Tue, 15 Dec 2026 19:37:25 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:25 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 1/3] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
Date: Wed, 16 Dec 2026 09:06:57 +0530
Message-ID: <20261216033659.46486-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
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

The AST2600 Secondary Service Processor executes from a DDR window
configured by the system control unit. The SCU also holds the core's
enable and reset controls. Require the SCU reference because the
processor has no separate register block for those operations.

An enabled processor needs a dedicated DDR reservation and uses the
SWVIC controller for queue notifications. Describe the transport through
mailbox references so the SSP does not own the shared interrupt block.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
new file mode 100644
index 000000000000..cdef0b55270c
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
@@ -0,0 +1,114 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 Secondary Service Processor
+
+maintainers:
+  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
+
+description:
+  The AST2600 Secondary Service Processor is a Cortex-M3. Its reset,
+  enable and DDR window registers reside in the system control unit.
+  The DDR window maps the reserved memory base to device address zero.
+  The software interrupt controller carries notifications in both
+  directions. The DDR window registers do not describe a protection
+  boundary for untrusted firmware.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-ssp
+
+  memory-region:
+    maxItems: 1
+    description:
+      Dedicated no-map DDR reservation for firmware and data. Both the
+      base and the size must be multiples of 1 MiB.
+
+  mboxes:
+    items:
+      - description: SWVIC doorbell for queue 0.
+      - description: SWVIC doorbell for queue 1.
+
+  mbox-names:
+    items:
+      - const: vq0
+      - const: vq1
+
+  firmware-name:
+    maxItems: 1
+
+  aspeed,scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the AST2600 system control unit.
+
+required:
+  - compatible
+  - aspeed,scu
+
+if:
+  properties:
+    status:
+      not:
+        const: disabled
+then:
+  required:
+    - memory-region
+    - mboxes
+    - mbox-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    reserved-memory {
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges;
+
+        ssp_memory: ssp-memory@99000000 {
+            reg = <0x99000000 0x02000000>;
+            no-map;
+        };
+    };
+
+    syscon: syscon@1e6e2000 {
+        compatible = "aspeed,ast2600-scu", "syscon", "simple-mfd";
+        reg = <0x1e6e2000 0x1000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges = <0x0 0x1e6e2000 0x1000>;
+    };
+
+    swvic: mailbox@1e6c0000 {
+        compatible = "aspeed,ast2600-swvic";
+        reg = <0x1e6c0000 0x80>;
+        interrupts = <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 187 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 188 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 189 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 191 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 192 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 193 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 194 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
+        #mbox-cells = <1>;
+    };
+
+    remoteproc {
+        compatible = "aspeed,ast2600-ssp";
+        memory-region = <&ssp_memory>;
+        mboxes = <&swvic 0>, <&swvic 1>;
+        mbox-names = "vq0", "vq1";
+        aspeed,scu = <&syscon>;
+    };
-- 
2.47.3

