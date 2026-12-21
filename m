Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870888;
	b=rhZJJet0e/UQ9/e8qab4DuDq0LE1rQbOR1/cugtYYGB8qPo8/GrjB+tRs+UxKBpQHxIu
	 8gTBT9t5kCbHlvjV76d2hjnT/2Nlu/dEIn1YFo/OZ/OS6itt+KLg3Km+vjchofUhFhygU
	 3ymXiRi+Sszw34u/yxv/3MkRtGYxgGa6YY7wHZayg6Uefg39N0xoLIUEQeix3hGxNRwCf
	 MFx8IBRO4s7d19fsy+J/pqHjGCgTggM7aW2INogZmBaOimKp5W68TCnl9jBo/tTN7VTdM
	 3L9gfzeFmx1eL83Ux/biJhcODuviu51aWKHkOzgi85y+r1XaV4STipxmhDeEf4yWw5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YhSQFbG4Sm6DxoW70nSchiY8w+7FGcR8Y4eBZrsOBrc=;
	b=YoCIEfkuktsFgwENyzRlZ6Z3HOuuDPMzkmMhGjMSoBEn8zbnhb2sLY77G1I7Z/QlfHoO
	 /b2ZfPl1J9jdF5qdS/gH4RIHZgEyD7B2VnmNUljBoBFqFfsbxgJwsTPrUn+bDxHMOx0JV
	 XfJik5pB0HekFxskOyNAx6jbZsJXTondtE6nUM7eZH0K0ey0tzSbdqMfS9fU0ocCiFFUc
	 o1vdYKuMBOLKMMGI29aq+rtzVwfwnjjS9bEOtwdD4o6lOHRSGI3nz612z9IOvalj5BwCv
	 8tuR4Iqk0GizAOUlDIQdtHCHbUceiKoZzqGzH8HH3BLb1yoghdXu88mu/wXy8pNQz4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p7zH/Nn/";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE8D606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE8D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7zH/Nn/
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso223990f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870886; x=1798475686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YhSQFbG4Sm6DxoW70nSchiY8w+7FGcR8Y4eBZrsOBrc=;
        b=p7zH/Nn/XtDoXPRF1nviwlck6rJ+xXmHzN0z1NnppL4c6tOi76wRqQK4dJRN8dN+FP
         0pdWAXq6DZABiPqLCr9jorjtGKZ25Bb6PzDPBEv4FI/V8lEKE5alWAEl0NFmMlwvIM7i
         04688dbBbPwQiLU4ev4Otk+iNu5EFlhrCGSaxYgqt8+vEuUizjNIPUFKHiccw13e4aqk
         mrhLWg6ZCA7TXMMw8YW/+wD+uO9UDfChxtoVD/MtAmEvLEvtZ7/mi/tDiroMnSKlk3JD
         EMb2EdVH51oPgpHZJOlU5JRltzulOT8qY7EvG2IjYuw3MR+V+M1VDh5prdjn2cHDfQc6
         ZRwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870886; x=1798475686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YhSQFbG4Sm6DxoW70nSchiY8w+7FGcR8Y4eBZrsOBrc=;
        b=K1YLjcrQta06av+RP5pJsDo3RsL4HMRrjNqF2Mw712M1Q4u9/ACO3zqcMaSLOJShwa
         lH6s1ygrLsF+LCOOMkMNxcz8ssEJ9Mcuqlg4a+0JAraBVW5G7ECWSKuK1FolKuHOuvbr
         39PrtPU4EqmGqMleZ8Tn/vwHi3ewLCb/F5gQ5YYlpb1w+ms7iQ/8M4i45Z3A3QmtuEv9
         xCT3YJTQRBU5DsASmClEI8SsGtFvPHtoMy8qD3LT0onfK/t6pU+JCx5oAU0QFkSHLlO+
         SLZqR4qPzn5bUSYzqjggQ2Rj1ptB7Grgyp0Kxda/zAXFgy5KqNRaFyvYQzMgY4dlBvnc
         qS5Q==
X-Forwarded-Encrypted: i=1; AL+hErF8pgGgfk36ugzDdBcFOV9CdnAEohrPdQvOIOB1ZzxU7YuUSr2uldUGfInE7mjZcXQE6yy9z4Hk81EDGo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkVd7Zaex2awJPILcM1hVbuIwwsyv5ylZV2YGtDAvXJ5HmO1Qf
	PONjB9OHTRJxK7Yj1D0lZdtiJZGzDoGkLRuF/u3LwBDL2yY1QorLkTui
X-Gm-Gg: AZFdTZebxID/jAkjlir7I7xOdzPyOhbKr4jsh0kq6CqHxoR5FWGgPRr+si6B6GAFAUL
	h79qwl94gU4zX7ye5+bipdr7Byf9mNMGvym3A7Lzvt0b7jUN28RlHxquSLQyTiCSZUr2ByB+ben
	OkXUazNvXS0Uw/EsVgEifGXrT764QPiE3cXViZRQKy3hWi9E+2NXQqQ6j4O5FGmcBW+Hbb0LNWG
	VQcrUqksFcq3fgfQP4E0c6XjF8XQJ9PHu/OsY7Io2cEpbq0t49znJo4vkfBLu22iwVutydUB+wh
	GkUCm3YyIi8cU7Ala/oLQnq2t+Qa8j0GbKSBUCb4AqWe3uG39mgRoR3HQtpf0ZjMb7KWlsbmZkZ
	yzagJ+0l2benbuzN3UNCifJufvDToQjV2LkiOZvFBfe6J0hlQjna9oae28O0E5RCE8XVecFEtNb
	Qam2IyQgmBwkIs7WgcrPqKIXBzzauh7SWWwKash+pXKccHUC+5CEHxKYvBIC/9pP812Wlgc7mm9
	PnhwmdTT9IZWSnPWEXunNG0UJ/uOQfnqqgbERe/OeMC2zfq1809cd/Y9QsN09FZ/NIyLNprBKI6
	VG8lGXUx2IA3AObK7QUpEakghgg9GzfGnJz2LcUpkxmLoZSOx3MeU5CqPiBJaWE30UwhrNTN6SF
	gKi6Cij+dah+tyFGazlvA1NZPCsoRgYsFDPGI/iZyl8Gfjv3YfejFxHed/M91
X-Received: by 2002:a05:600d:650f:10b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bdcce39365mr7983985e9.14.1797870885466;
        Mon, 21 Dec 2026 08:34:45 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([2a02:2f0d:d408:6400:496d:f2a2:f82:e7fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de514sm17762483f8f.35.2026.12.21.08.34.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:34:45 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	daniel.baluta@nxp.com,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [PATCH] dt-bindings: thermal: marvell,kirkwood-thermal: Convert to DT schema
Date: Mon, 21 Dec 2026 18:36:40 +0200
Message-ID: <20261221163640.15639-1-tanaselorena3@gmail.com>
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

Convert the Marvell Kirkwood thermal sensor binding from txt to
DT schema. Also fix the SoC's name typo (88F8262 -> 88F6282).

Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
 .../bindings/thermal/kirkwood-thermal.txt     | 15 ---------
 .../thermal/marvell,kirkwood-thermal.yaml     | 33 +++++++++++++++++++
 2 files changed, 33 insertions(+), 15 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/thermal/kirkwood-thermal.txt
 create mode 100644 Documentation/devicetree/bindings/thermal/marvell,kirkwood-thermal.yaml

diff --git a/Documentation/devicetree/bindings/thermal/kirkwood-thermal.txt b/Documentation/devicetree/bindings/thermal/kirkwood-thermal.txt
deleted file mode 100644
index 8c0f5eb86da7..000000000000
--- a/Documentation/devicetree/bindings/thermal/kirkwood-thermal.txt
+++ /dev/null
@@ -1,15 +0,0 @@
-* Kirkwood Thermal
-
-This version is for Kirkwood 88F8262 & 88F6283 SoCs. Other kirkwoods
-don't contain a thermal sensor.
-
-Required properties:
-- compatible : "marvell,kirkwood-thermal"
-- reg : Address range of the thermal registers
-
-Example:
-
-	thermal@10078 {
-		compatible = "marvell,kirkwood-thermal";
-		reg = <0x10078 0x4>;
-	};
diff --git a/Documentation/devicetree/bindings/thermal/marvell,kirkwood-thermal.yaml b/Documentation/devicetree/bindings/thermal/marvell,kirkwood-thermal.yaml
new file mode 100644
index 000000000000..4e8e439f89d7
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/marvell,kirkwood-thermal.yaml
@@ -0,0 +1,33 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/marvell,kirkwood-thermal.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Marvell Kirkwood thermal sensor
+
+maintainers:
+  - Lorena Tanase <tanaselorena3@gmail.com>
+
+description: Thermal sensor found in Kirkwood 88F8262 & 88F6283 SoCs.
+
+properties:
+  compatible:
+    const: marvell,kirkwood-thermal
+
+  reg:
+    maxItems: 1
+    description: Address range of the thermal registers
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    thermal@10078 {
+      compatible = "marvell,kirkwood-thermal";
+      reg = <0x10078 0x4>;
+    };
-- 
2.43.0

