Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796868;
	b=oSl7KPURTlNyD1XlEOOINsv80hyfh0XD8rL9OzeNkxOIIaswP45JoOG9OgvhhNGHY74w
	 uzoYqxEdYmR+rQtK38DsWeotvrvfiHkgaFvGFNKBJbABBdbsoA+86yoD3KWJLQxENDOVv
	 kG4pcwxvWhPU6gCskWg1rK7vYaHhSbOsdoy6DBN0RFP8Irr8kC5OFI3CdRhOHZpOTdU3s
	 XnUrIw6J7ZGFyoKngNky3pzQsqJ0tpZzg7rkpvqofuJsUGr7wGhw1+QxGvmpR9vYZXT6k
	 3Y03vO7KqGexj+zBNUyceVmG9iYPsyvF1iPlIv8T6n/5U47h0/26a/oNrcrA2YpXPDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796868;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=ayIzo2Wc3g5fJllmFwMCP1Xy4j9c1Op2bdvU5ix+oQo=;
	b=rfilpdERlxvvthM39LDPiIUOyvEKxCLGy67lAVdxsrCs0ueN9U8233A/q9a7YvbBOdUl
	 IT8G4LRi0Xpd/4yCxtHpxmigzJGilUhp3Sbv4Wpf371XhOAGiIY2Mz2fSqGy15CC5naNq
	 zTiM8sODvFvnL9cU3mV9KmZ/hnL9ZT8YkNlH0+Zb1Ywy9FAIvSqc68WiApNvyKYgGsCnc
	 UYT0J1sPMAlYsvdPY3LQZ0FHK4vbyAmDTpia1s5YW1oUhQ+LfLnszm2BVP7SZamoQ9pLK
	 96RovSKWDhRD+YAtBJbP+ZEEx7AfOkwY3hStdsuC6pf1hd5SBI6NGDFlEUAWdZi6J/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=odaWFDNN;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6CC606A335;
	Wed,  9 Dec 2026 06:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6CC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=odaWFDNN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796796775;
	bh=ayIzo2Wc3g5fJllmFwMCP1Xy4j9c1Op2bdvU5ix+oQo=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=odaWFDNNIBupxKC5rsGHd+K81RHYMi4059N8aEgQbRigtt2f1LflhE+qB55u7/KUw
	 2otQSxHsguSrVBJWhbAbCp7wpyfNhHEWIsNddEmuaqqfcnDJrNQLsSlT4ZX/AgVhF6
	 YZvjFxPjfITP6tCjcBiy7FkyGrnY4qV+cQvCL860=
X-QQ-mid: zesmtpgz5t1796796774t2f258afc
X-QQ-Originating-IP: x7EmivKHr4x3zL8dKaF9fYRipd2TInG8msR2u4asljc=
Received: from = ( [183.48.245.196])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 14:12:50 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14186793048291445957
EX-QQ-RecipientCnt: 18
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Wed, 09 Dec 2026 06:12:45 +0000
Subject: [PATCH v6 1/5] dt-bindings: timer: Add SpacemiT K1 timer
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-spacemit-soc-timer-v6-1-88c540359468@linux.spacemit.com>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
In-Reply-To: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3236;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=RaLkPYeH5LWPT3SSaVjK01hMY+f0mpwOacYJ0+Ek80I=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNkSH2MN3nc6XqxXcLx9JMhM09ruwe7yey+fhCkv3pcf5
 nerdQZvRykLgxgXg6yYIkv3A55tBT5RtgUChb4wc1iZQIYwcHEKwERuNzEyvE8V/X7qT9REDY+A
 l/W8901D1Z/MnCW+U33BUYdV1n8iZRkZzrR1XZIwsZucbsgZodsV57xf2jH2oOQrJbebFW8+zax
 lAAA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OZOAzr6jUwl4cUjvJYJYq8V+pCB+de97BfASDnzEBBHD4N8lCBUYGRqj
	wX7cTi/jbZrnYhhUCYGryqty9Rq4zWwSb6CvbwzqnRphHV5PiWimuD3fjV9veZsBJhoP/x4
	p9X2tcyU8aL0NhW8+4+kiLDw2oo9+VpcXHxlniq1kIX6pk8N9dx8RorIVSyvU8amo+L6WjD
	b4POH8vQISLmDzqcvszOBdcouYi/srFGdU1fqwQvj62yKX3gtFNqDCi1WezjxnwTY7WMgIC
	UOUp7zwwuecczrUSautEV0oFu34xRZHHyV/KOC9Q203iHrCnIpSHzS5YQ14vX/na7Pef3Wl
	Vnqb2M9Cw+YuofXfJTQuuTCm4r5ka5L5jy/jHN6c0Uk9BVNtR+hzaPfNe67Xsb8TRLnlE7N
	mwFW3RDSGQXmttCRx0iBTpmJZmYylkLpfpUOM2LZ8pLwsQajxdo5Ak4TOEiUrQ70b6EjV07
	r/5bAMUx+FWTS0Pl0h32VnPJ9RTh322okCcmJJpM4h+YJE8FG8X30yRD9d2t1epWxDKIvrI
	ejEQoCpkxaS2cLcgir6c14GJdpP34xzrG3g8TJqGCfVnJvfq6NUPbu0K1k2uUfDAUl+aWL6
	E0mAgMUR3FPOPIEtXbk5K9wKk3boTNo5c6E2Pqt0eJlmO3gmEIWvGoFq8fwD/ogsa3LJhDj
	b/8TKJWDentl9lwIVzibagSMymBjwNlEZFilOjyUDQzoUQ90GScKNC0fnpgow04m+gnBR9e
	RUS4KTCPPCCP2GjwFVxRCWjPgva+vz9XtkjVv/++hrCJzXSvqHXcHr8Fu9OWkyopsP+2K6X
	pu9DVbvVSDXI7Lb4/8Ex7i5xKA7EIsddCoOukgSZsyH8JrG54XIzo0N1ar/CJSN+t12qgrs
	cORJdUs/47l1HZ0KvccpEsbpWkH8IPHU+bwoBdCFdeJQWYva0qIrv2YLd0JuLlK1c1VhBpY
	fQ8zVVkK7ESrTWeL5erjOY7Eym8mSK6uX/luFkOEx8v4m/oEMt1TtzwfGB7Y5cs3P1A5XtZ
	RO4lNVaV7XnZKdKKaITn8NVqCulUdQTz1eHCYqVowYWEXf9eL6HeAQNOFbRcpXtB6b3N6kK
	I3sQH5ENxVRY6NGywI9iTTxszmH29l2f4iJ4K0JwjIICBMRbEUxu3k=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

The SpacemiT timer block provides three 32-bit counters with identical
registers, each with three match comparators and an interrupt output.
Describe its register range, counter selection, interrupt, functional
and bus clocks, and reset.

Each counter has its own interrupt output, and the three match
comparators of a counter share it. Let a node select the counter it uses
with spacemit,counter, so the node has exactly one interrupt. K1 and K3
use counter 0.

K3 uses the same register interface, so describe its timer with a
SoC-specific compatible followed by the K1 fallback.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 .../bindings/timer/spacemit,k1-timer.yaml          | 78 ++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml b/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
new file mode 100644
index 000000000000..9ff4768e93bd
--- /dev/null
+++ b/Documentation/devicetree/bindings/timer/spacemit,k1-timer.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/timer/spacemit,k1-timer.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K1 timer
+
+maintainers:
+  - Troy Mitchell <troy.mitchell@linux.spacemit.com>
+
+description:
+  The timer block contains three 32-bit up counters, each with three match
+  comparators and an interrupt output. Each counter can use the functional
+  clock or the internal 32.768 kHz clock and supports free-running and
+  periodic operation.
+
+properties:
+  compatible:
+    oneOf:
+      - const: spacemit,k1-timer
+      - items:
+          - const: spacemit,k3-timer
+          - const: spacemit,k1-timer
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Functional clock
+      - description: APB bus clock
+
+  clock-names:
+    items:
+      - const: func
+      - const: bus
+
+  spacemit,counter:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [0, 1, 2]
+    description:
+      Counter used by this node. The block contains three identical counters;
+      each counter has its own interrupt output, and the three match
+      comparators of a counter share that output.
+
+  interrupts:
+    maxItems: 1
+    description: Interrupt output of the counter selected by spacemit,counter.
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - spacemit,counter
+  - interrupts
+  - resets
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k1-syscon.h>
+
+    timer@d4014000 {
+        compatible = "spacemit,k1-timer";
+        reg = <0xd4014000 0x100>;
+        clocks = <&syscon_apbc CLK_TIMERS1>,
+                 <&syscon_apbc CLK_TIMERS1_BUS>;
+        clock-names = "func", "bus";
+        spacemit,counter = <0>;
+        interrupts = <23>;
+        resets = <&syscon_apbc RESET_TIMERS1>;
+    };

-- 
2.56.0

