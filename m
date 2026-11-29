Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963419;
	b=Vnvj0rDdAJyThZCzkCjPQnRYmn4wXCuMDfgkSG4fseKg60McLfW3tiR//5Dj6HbTqIvw
	 u8mvM2eB58jMqZzsyOLC4IA5LkQXhfwA/v2wCD40JSPh1K/xkEkJ1y1fZXCws0rbDOEr1
	 cEWW5QtsELGW0ssD6my1wjgyWVOlekk/zK9M7j0XIOhInQ+PTMmrpFjI6wyRWPdh36GO6
	 WjzO+tCa7OVupbeUozJJVt1P+ut9TD8xtIy78J+T0NhOj5fVulLHnjPApD56uDZVn+FjV
	 8L4at4D8hJv+Jyo4vVsHh0c6xqGqYnWY5Lh0VnQMdM/jnTedKSzARu8/V9AgBSF3Wow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YtPpwqT0RY3R6ujRgb/ym5DFrcjRWn/+cm9aN5vCi9Q=;
	b=5USafxCLB42Me3Z/ujoK/a1ERRANB/p2fSvTW2xIpSm6IlwZuhlB40l59yXmac7cUlIS
	 2xEjzogEz/qramfOW6Hw5QG1pTQCR6PLRNe8hnvi6NmQGyzhDaUKxk4b7phwv6Pw94xF+
	 lcoQREtKHTJyNGF975UfpCV6OCVndR1CmruiciOVZmiXm95q2WvhxkM3e5pFyyUQ4ocWz
	 TNY22+syr2kU+qNmhLTV5JSmzGaCfpQNtZmrB4MPBpwZnDOXcsQ15Sb/rrr21H16wRinL
	 47WSSdjUA/1KXId5RBstrZTypIyLYpVSqRxYvQASCTAGWJLI3aO9QFjbFBGPCLKCP0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMaAEkGr;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3849B606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3849B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMaAEkGr
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso8360451eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963418; x=1796568218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtPpwqT0RY3R6ujRgb/ym5DFrcjRWn/+cm9aN5vCi9Q=;
        b=CMaAEkGr4WpNzgNeQXFe9MYnPBcBkm9XnjC5dEdtKkskvrGE/fYLxHwlRyYBY/Cqya
         3YDdl1KlNHlMb+TgnxHBwXFKMjqjEIO3Q9KBWAwxoOguoVFbdkdbJCumHDLvykz7USXj
         dbZLV5xq5nC7jWrDqIJpYvyUHIryeRzYs/SLE9FU1LuImLe0PNGbqz0Vwg2XnxGiv/zy
         gB9ZedS941IGd4PxAIqh5qH51VFtql6W9GHvM4QBQ8yfOZaK9yEtCM6qj5UbLCqGg68F
         98vmNBr7oDePIy4zvn3aq3Wodg79zXm2JsRW47sxvpI4nbV0smJHg++8/jz/C4tqenet
         l3OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963418; x=1796568218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtPpwqT0RY3R6ujRgb/ym5DFrcjRWn/+cm9aN5vCi9Q=;
        b=i+yi0iTHVbDiqwF3tL+ApsOHSBu42Rw7dnrBbMR3c1pKlqZBOGnDS9SJG0P7CYRycX
         TAYAafs2Ip0aIhdXOut02Xyd/jlZFQG38EYHNFbZI98vnuvml04ugMochCl+6Flr3Hn+
         SkdwNRskJ4OrXOdskIdm9N6oTChWuZ7ZQhn23UNjz5RjnF6QRz22JZ9TsAKp/18llEmP
         tU65qG6pM5sdyaajTi4/6rlZNuq2It+bSmzWpU6eVGysw4fjZ5Fm7GvV02ET1OW/SK+I
         pfYF1fk5CYAYoV60DvCDfUDqOVLygcRQJ4fSPxIqY2KayIp5ZbP2sD9LcCEvFL+ItHsM
         XgYQ==
X-Forwarded-Encrypted: i=1; AL+hErGKNFyyBeIkHEkbCfZIHK/a9qq5p5zDfN2hz31pZQaGYqF0Z32E++3ts3XB8w8lcW7IZSIRLO/oGlsV42o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OkRwpD8X4OlNCTU+QW+KZ5Hk92hO2Ih7/5HzxZUlH6ZO7kltj
	NooUPS24fE22iSRW8DVrExnKS17cX3riFElxyZ/gyrBS1/7nWDqmXc/M
X-Gm-Gg: AZFdTZfZ2TG0YlE9yHa04is3/tAEjQO+fSp9xV/WlTs4dY7SjrxXYUsiaEP24Pb29zp
	kuRzXor4oLLmq3gnz8g7UTqsYeWrY+C9J/pXARA/wjd/fYFFkKTSx+RZCnutSd5ev2HJ/f7vV5o
	cKsd31FO4n4ja6a/rCJiX1RVKffKU3kDHJnwl3Y2Uxz/FJwPl/bJTugsVKI48LgwAMFBXjcaAQk
	Wkg7bkooQnghVM+KtPCZhIzWg5ge8hHr+oFx/dcKGZE8rtGo/UPanM5MFvMYqe/pnab120REjKz
	LGJ1cKflUk3lJYT1jd4IdNIUvUzk1oPqTNHqHMJXLT11XYhH849veVs+84468kyIW+VPJ2CNdGr
	4BHNT/HnhQu3dwbiZAAUFEuNhwE6XNbGVuaXaQfmEcdbn1bZRv2RnVjEy1qAOFUWg042950BFqN
	q7wrrSbRFkqbxjl4zczqUlDamdx9+WI4JKGdMKgBOw3X058IAgMxryDzaZxOuqLAtGkGZKlx/y+
	OD+OivAg6YYEdFcgLD44tMl9sLNYrCXMtBmaxshDXJKQ0wiXqQMrMvUvoDcZwrAbP4WvvSsbmRg
	SBCF6cC1H+1B5fCqDapX90wIB1GWU+g7JLkojC4cIzMDhOBWWtcJ
X-Received: by 2002:a05:693c:8859:b0:386:b494:864e with SMTP id 5a478bee46e88-386b4948821mr16591052eec.15.1795963418311;
        Sun, 29 Nov 2026 06:43:38 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm17465018eec.27.2026.11.29.06.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:37 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: srini@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	me@ziyao.cc,
	aurelien@aurel32.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH v4 1/3] dt-bindings: nvmem: Add SpacemiT K3 eFuse controller
Date: Sun, 29 Nov 2026 22:42:48 +0800
Message-ID: <20261129144250.3212056-2-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
References: <20261129144250.3212056-1-duge1256@gmail.com>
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

Describe the SpacemiT K3 eFuse controller, its clock and reset, and the
bank-based NVMEM layout. Banks 0 and 7 provide configuration and
temperature calibration data.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
Conor's Acked-by from v1 is not carried over because this version changes
the NVMEM address layout described by the binding.

 .../bindings/nvmem/spacemit,k3-efuse.yaml     | 63 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 68 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml

diff --git a/Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml b/Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
new file mode 100644
index 000000000000..a7c27ed1e3d3
--- /dev/null
+++ b/Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/nvmem/spacemit,k3-efuse.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 eFuse controller
+
+maintainers:
+  - Jiayu Du <duge1256@gmail.com>
+
+description:
+  The K3 eFuse contains 16 banks of 32 bytes. NVMEM uses little-endian data
+  and places bank N at offset N * 32 bytes. Read access is limited to
+  banks 0 and 7.
+
+allOf:
+  - $ref: nvmem.yaml#
+
+properties:
+  compatible:
+    const: spacemit,k3-efuse
+
+  reg:
+    maxItems: 1
+    description: The 0x400-byte eFuse controller register block.
+
+  clocks:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - resets
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k3-clocks.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+
+    efuse@f0702800 {
+        compatible = "spacemit,k3-efuse";
+        reg = <0xf0702800 0x400>;
+        clocks = <&syscon_apmu CLK_APMU_AES_WTM>;
+        resets = <&syscon_apmu RESET_APMU_AES_WTM>;
+
+        nvmem-layout {
+            compatible = "fixed-layout";
+            #address-cells = <1>;
+            #size-cells = <1>;
+
+            temperature-trim@ea {
+                reg = <0xea 0x2>;
+                bits = <4 8>;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 46c416cadacd..0a9eb764ffee 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26525,6 +26525,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/sound/spacemit,k1-i2s.yaml
 F:	sound/soc/spacemit/k1_i2s.c
 
+SPACEMIT K3 EFUSE DRIVER
+M:	Jiayu Du <duge1256@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
+
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
 L:	linux-riscv@lists.infradead.org
-- 
2.43.0

