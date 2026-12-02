Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796224904;
	b=Xmpq4U0+lmT9/XZ+E/YB+eTl4vsKBcS4VvfLlpkTo2VabHetOsKIbURrSONvdT0JrBz9
	 un7T1rtM6oqPgQxY4shhOefY4p4YmyoiehN6Vp/ezcJJaQS/J3tz4RJE5c0iG3E6u2/ec
	 fZz7yAeicfYkp1R81tXgSpFDMInTr/BOgpRUnjGWXQDexCKxLqdlRGrwmr6lRafSYvaON
	 bLPU4CwVH3Xq6fNAimvwztmgehXct96+0cTfjfKHEkrgQC1k0hJIr0giOeCwp+monngVL
	 Tj/sAlmxsu0YIN2Wp6xZ1pmdWqQykMh7ggbsRRVhItMh0nm8gunP0bk6ZqKQnDaM3AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224904;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+u/LMR+68R3fgeGC3uXOoW103LA72nPToZD+CrKv7lY=;
	b=X7Az6gh9g1hVcHDRch666EfxwPJn77IYA+7RjQEYdy/PEJhOCZkwutW8we4GAOfmDLRT
	 JqgljUTfo2/J5oGOMEodbzEOLF/pYFa9fI46hBmmbBSoNy9UhVplV34RAcu+BbFlRHttz
	 1T8+TlrnIALP/VbCcxxHOc/TKU+f/cU1N84r/RGGzTq6igYzGsWEk6JiqEJdooK37fRWN
	 kcdL9ziDzAT3c8cI1vFXYxK0y24H2WzvgK5rQoZJLHr/Lh6tsWcDYeZxUJdSORJp1hi+e
	 W1FPay+Bsg/Ceq8dwOTbFiawMTUUoHkn7X3f0urFQi6RcwpcKpCJLh447CDifgm/INg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c58lG22g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFA3606A322;
	Wed,  2 Dec 2026 15:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c58lG22g
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796224903;
	b=3IS/BDN6sw8sYbWTPNXSJ0ch/l3XNbislGH5Wew79cCKUwDLayE3jWbOTcNB4GFm51LQ
	 9CRnygGhrgUI05ws6hqljfG5ZUptw8KwXtys+0Pn2+Ve/9E+Q5K4zvyRLtX9DqRLsQWUt
	 c76q72ULRDTh79oKoMBg+Nk3y/y7hOclc9vUOQydjn9WzIPvdy0+XuxrvQ1uzLPPaR/Oh
	 n5/AWjfjIqGSlmOJySxuN2A4iIICDY29QRFTY9jTAH/gmQWIGmV6lWUEccnzb8XIv+9t8
	 vlm/OHoU4DWTX1UhI4xohuFwC+7ROAA8IgBPeJtmNZibJKdfpMjFayyP9CGpDSQtzaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224903;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+u/LMR+68R3fgeGC3uXOoW103LA72nPToZD+CrKv7lY=;
	b=hyuMRyxqmommkPKZK7h2I1GbS3Pf0oqxT5+MZ0rzlOlmpjDhRGJLKObjdXUUOuMsONlj
	 DsCYu7GQmiyx9t1JlrTzJjnbYyi34ex31GdHU9yfGb98wH0XsvJOS/Fyes+AxD5VbpdMy
	 cUvFHKRAmnzJ2PdDiAZItzitqr6jahPjdU5HAPL2HGl8RZgFhgtaJabA6ElpkvuK22CAq
	 HJ/peq23qRN4A/toK8KXmwVeXgxL4lEIAx+YrTHtC0RYzrSmePTY3nm++6PBfjtabSEyS
	 vZ2+1KgHQN9b0u9lE3+4wzgApjAniga0+lHKhseL/o/TQ27/GAlvB+EZwSlYDScmbJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C25741F00925;
	Wed,  2 Dec 2026 15:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224903;
	bh=+u/LMR+68R3fgeGC3uXOoW103LA72nPToZD+CrKv7lY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c58lG22gRNNrP22HXq8mPlBV09IxRYb3oXl1SQ+Xise3IUvFmVivCfKy8a/QySGLj
	 R1KSPp44DBYuY5pr/EGjeRrVtgsR/9y4wnefDqvKQ3vMXirYVhXeziVVKE9B7Y2qTC
	 FXNXVUJJCOQlbppYA4LXSCWXw0NgZPXq/pdj6uM0wlLgl95BZuQmoxRsWnqObO+2fL
	 PmqOKQFhwlucyE3lhZ6QsMADkKHvarxssJFwY99f9fYru6kY+o9VxWF7I/VXVFFcS0
	 hKIHnSLVDcSBfjCc28DgQF7wnl/dAXfkbjrgsX2KdKftRTa8S9wpHS/Y6MbkpPD85t
	 qS9Xf8hlItAbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4EA194F4B5;
	Wed,  2 Dec 2026 15:21:32 +0000 (UTC)
From: Aleksa Paunovic via B4 Relay <devnull+aleksa.paunovic.htecgroup.com@kernel.org>
Date: Wed, 02 Dec 2026 16:21:22 +0100
Subject: [PATCH v5 2/8] dt-bindings: riscv: Add MIPS Boston board
 compatible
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
Message-Id: <20261202-p8700-dts-v5-2-9d8829ef4841@htecgroup.com>
References: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
In-Reply-To: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Djordje Todorovic <djordje.todorovic@htecgroup.com>, 
 Anup Patel <anup@brainfault.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Conor Dooley <conor@kernel.org>, linux-riscv@lists.infradead.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Paul Walmsley <paul.walmsley@sifive.com>, 
 Palmer Dabbelt <palmer@sifive.com>, 
 Chao-Ying Fu <chao-ying.fu@globalfoundries.com>, 
 Aleksa Paunovic <aleksa.paunovic@htecgroup.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796224891; l=1692;
 i=aleksa.paunovic@htecgroup.com; s=20250806; h=from:subject:message-id;
 bh=5xVOseiOua96OFvJrDMkH+ySfMmO2vu4mBB4SPO9IZo=;
 b=okEF2uOeI91DzuFGURhootDnBzak9fFmQF6eP/2q8VOR5TiDCUB3JkX0CkmNVpPmpXGRdsOXJ
 6thINHZFaaIACjlK7RslbdfMIZhwSV5HXPTgjK+TMxNHBkRM9Zzr/9b
X-Developer-Key: i=aleksa.paunovic@htecgroup.com; a=ed25519;
 pk=Dn4KMnDdgyhlXJNspQQrlHJ04i7/irG29p2H27Avd+8=
X-Endpoint-Received: by B4 Relay for aleksa.paunovic@htecgroup.com/20250806
 with auth_id=476
X-Original-From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
Reply-To: aleksa.paunovic@htecgroup.com
Content-Transfer-Encoding: 7bit

From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>

Document the MIPS Boston board compatible with a P8700 bitfile.

Co-developed-by: Djordje Todorovic <djordje.todorovic@htecgroup.com>
Signed-off-by: Djordje Todorovic <djordje.todorovic@htecgroup.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
---
 Documentation/devicetree/bindings/riscv/mips.yaml | 33 +++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/Documentation/devicetree/bindings/riscv/mips.yaml b/Documentation/devicetree/bindings/riscv/mips.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..bb251a7b1bcc762876fb94f0b636415774024183
--- /dev/null
+++ b/Documentation/devicetree/bindings/riscv/mips.yaml
@@ -0,0 +1,33 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/riscv/mips.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MIPS SoC-based boards
+
+maintainers:
+  - Djordje Todorovic <djordje.todorovic@htecgroup.com>
+  - Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
+
+description:
+  MIPS SoC-based boards
+
+properties:
+  $nodename:
+    const: '/'
+  compatible:
+    oneOf:
+      - description: |
+          Boston FPGA development board with a MIPS P8700 bitfile
+
+          The Boston board carries a Xilinx XC7V2000T FPGA and fixed
+          peripherals: a Xilinx AXI PCIe root port, an Intel EG20T PCH,
+          a UART and an ASCII LCD.
+        items:
+          - const: mips,p8700-boston-rtl-5057225-202410011144
+          - const: mips,p8700-boston
+
+additionalProperties: true
+
+...

-- 
2.43.0


