Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871004;
	b=NRyDB3p3hup9FdW2uuZ2IukAK00A0idVXVRkGh6OmVjnmgTO935swuFfTc5/Fu03eBec
	 c4o9vQd9M0cSMX80VRY+u25aX9uLD7djtKcoJh/c90JsU58QRdphRVHmQTaMt5dyix/8Y
	 2gc2S8z73tYVKvF5GlcFiH0MJIbUZmRHVY8TsV3oQg0WNVl8cLxVzznqauckr2/rsXMF7
	 ylnk6vXmEIXfykdrVUAZjHNftc60KV0vKYooPAgP5rwho2RFb1pHwn4+dW58rUvFl5xiA
	 Pz4HBk8icGOUmXIkrLMxniidG6jivba+oBKwDnruPfy2tZglm79EYhNipJs8V9YrBfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lHGmTRU4bH8hGLS4R8yAh5HsFNrHxdc3sq68DPWQJgM=;
	b=Rsrw0IYw+of01D6BfYWE3m20P/SVvfTt685z0aRn06wOH9D5V+Yj+OsZQLDhxAAFNol7
	 rlU6+9zJ38ojff/bkY1b9lKM4zq9IlJ7WPoWqvYyaG5gfZAVzJAYKCWfRyImnpT5L6Mf4
	 cBdMEixQ138CJUwdcvU5zvFBR57DYBVvhzd1YpnngZr6ibz7Uv+3e4uY1XyujZ2UEC/wv
	 enSkG+XWVciWJY/9mBkEBTN3DoZxAciNSFMtOv32RS6awsUFZnB0yAQMYT49x44yWLF7l
	 5K4iEFdWnV0hhej5oTVSlCCiEEjPiAwztlfQXGKJzLYuw48aF5cGWInYKq6BNQQ/R+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOMMibmj;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480C2606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOMMibmj
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efce28383aso873698f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871003; x=1798475803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lHGmTRU4bH8hGLS4R8yAh5HsFNrHxdc3sq68DPWQJgM=;
        b=KOMMibmjRPc3G+Rsn6gPkxNMei5AAU7uNSCBa2WH/NnTzVNz0n8E0dshZo3Ot+3TdG
         l26gTtjiXqdGG55ySvXttv/pgqhQJBSv1oyzfMk9FTz/LIhLo+bxQVlqo5V0GFZzQAXE
         UCn48CY0P2ozuim4HhgIocg4VcFg7xVAuOJHyAr90ZKWIZjiMmxPEAWbQePUn8+Mnvfa
         wlN3Ux6Iqc1P1yElJDGuF+LEOCaNSuqXuMA/TluTTqBByFoJnTT5gt8Xyzosy5yXt8Lj
         Vc8e7oe8s+ytFLeHh1o6DGYfCm61c2KpUWYMcKEc/vzdp7iYD9k8enZv/15n7kBuxlwp
         5zRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871003; x=1798475803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lHGmTRU4bH8hGLS4R8yAh5HsFNrHxdc3sq68DPWQJgM=;
        b=CjTpZSngRyrytW2hCEQjQtftpYPQQKZv7L8e/AcdEK/nRne0NmW4iXcrLXZc7a01Z0
         phCfi93vAeEc19pnPU8kCuSlpZ9XV/qzNpr3SdrxIUjIPW542zjYn7g27ZJQi0pDmFQx
         yS0XyjYAlByK6qvSRbneYdb2yaqj7pV0du30ABfd2BaBdBIbXyuCnN/5dUZa6NwAHAUd
         xGaeCYIScLqg2yZJCOlKdO9U0jqJWPGtwZgKyEtPhFfASnwLVmrGAkWzg/m3R+14KHEB
         cqAf9lz/y+/IQY/xR4Mo+e25+QHyi/m5NwnjsV8BP1i6uFES+a9s6U0zZKSDhghqdMOK
         1ZoA==
X-Forwarded-Encrypted: i=1; AL+hErHY3fPaPhivqajJFnHwJv722WHgB09hV3f+LYLK5n6PCO1yo3heRpiISswVyKE1aHk4QF4GmKF16yCQbbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaqaO5ICOpo50KRFOU9T4jSIEiTdAVcqAM1Ub4fW7ZaUeYbnX7
	fGgbXtIX17UWjwIMDx95uc9Mu7qQ9OZdC8IKoxu8gszjwjthv0CYBkhy
X-Gm-Gg: AZFdTZfX9aFFa/t5ZviYHpYgvE345IITEEtCT6zzuFSqiiq7VGAfSHzzXIsk80j7MHU
	LNJgza3VTgP2cBXZDmqUGlia8cvapy0G+vUZtAXjkFMhZ9+qf3ZzyXoT8jBTaDtTYRJzjxeEHnR
	OyUsqgHrlYclLjKHOxF1rYwCTAH9DrjAe8J7zpyRtI53DCYk9d9/28Zsvv7g1agY6oRUGiC/aZi
	cOKPpVTMrvNQByMxZpqLHINTyTtFTbfkWg1jgQ4NmPSU8lVzO9Ycs0z9RFzCj5iFPJKitmibfx7
	cN/lIBzN+PGY6Jg5XBYpuHf89UFSe0+06+BDHcHKhVLXg18ZsLorAObi9md/oE+LQFwZP670pNp
	Z5aGmz9K9U8LvmlQqobIITHVOT57qhmnUKly+5cOaFraxm36XLV9M5c9aqOdDkRu86vekg89FEd
	rnGRO0AT2OKXEANT75QR4JJCWnPkm3oZFuGnOhp0yoeGzpCUVRz9vKcr+mdMsPkLbcfoI5TuaSl
	JnFLLI42GTZ5CYYEN5+J/T1j+euMzkul63hpou/wS/fZ2B1YovZ7JvmgdVNUSUe9HeOm1NNICtt
	msWszVX7jN8kOUGqc324uv24hQlolAEqL7ht7jqZ/+Xctx8AsuQSlX3MTh2yRDCBgQj2DdNQv3e
	8o1Vaw5F8hGOUGDV2QI3XB2as3HoVXhz1Qb3hFpRlCYDMXVmRDYoLklwjUU8=
X-Received: by 2002:a05:6000:4510:b0:48f:bb92:c5a7 with SMTP id ffacd0b85a97d-4eee103c632mr9220216f8f.9.1797871002552;
        Mon, 21 Dec 2026 08:36:42 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([2a02:2f0d:d408:6400:496d:f2a2:f82:e7fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm18892975f8f.40.2026.12.21.08.36.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:36:42 -0800 (PST)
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
Subject: [PATCH] dt-bindings: thermal: marvell,dove-thermal: Convert to DT schema
Date: Mon, 21 Dec 2026 18:38:57 +0200
Message-ID: <20261221163857.15774-1-tanaselorena3@gmail.com>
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

Convert the Marvell Dove thermal sensor binding from txt to
DT schema.

Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
 .../bindings/thermal/dove-thermal.txt         | 18 ----------
 .../thermal/marvell,dove-thermal.yaml         | 34 +++++++++++++++++++
 2 files changed, 34 insertions(+), 18 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/thermal/dove-thermal.txt
 create mode 100644 Documentation/devicetree/bindings/thermal/marvell,dove-thermal.yaml

diff --git a/Documentation/devicetree/bindings/thermal/dove-thermal.txt b/Documentation/devicetree/bindings/thermal/dove-thermal.txt
deleted file mode 100644
index 6f474677d472..000000000000
--- a/Documentation/devicetree/bindings/thermal/dove-thermal.txt
+++ /dev/null
@@ -1,18 +0,0 @@
-* Dove Thermal
-
-This driver is for Dove SoCs which contain a thermal sensor.
-
-Required properties:
-- compatible : "marvell,dove-thermal"
-- reg : Address range of the thermal registers
-
-The reg properties should contain two ranges. The first is for the
-three Thermal Manager registers, while the second range contains the
-Thermal Diode Control Registers.
-
-Example:
-
-	thermal@10078 {
-		compatible = "marvell,dove-thermal";
-		reg = <0xd001c 0x0c>, <0xd005c 0x08>;
-	};
diff --git a/Documentation/devicetree/bindings/thermal/marvell,dove-thermal.yaml b/Documentation/devicetree/bindings/thermal/marvell,dove-thermal.yaml
new file mode 100644
index 000000000000..cefb698bcfa5
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/marvell,dove-thermal.yaml
@@ -0,0 +1,34 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/marvell,dove-thermal.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Marvell Dove Thermal sensor
+
+maintainers:
+  - Lorena Tanase <tanaselorena3@gmail.com>
+
+description: Thermal sensor found in Marvell Dove SoCs.
+
+properties:
+  compatible:
+    const: marvell,dove-thermal
+
+  reg:
+    items:
+      - description: Thermal Manager Registers
+      - description: Thermal Diode Control Registers
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    thermal@d001c {
+      compatible = "marvell,dove-thermal";
+      reg = <0xd001c 0x0c>, <0xd005c 0x08>;
+    };
-- 
2.43.0

