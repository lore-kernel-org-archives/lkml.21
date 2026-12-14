Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229398;
	b=2eScZ2Pluf1fiM9rlNw7VBO8nXEMQc1VL+/hdsdxV7tBXIKLFjVaEqx89fCHQNun3k+i
	 fuee6q0I0308y9tc9/uRMK+AIMUF9a7MD+0AB5QnEmgNPFW8dJR4vQ6sjMWC5zeULiVi3
	 /1rYqXiiLIBIPmnfK1Xc4LvKMCQwrRzbJUgv0wBY1/EY/2E8N9fHmRk9xJgEAI6UQIubS
	 16G4IXka7jV5hBEB+0pV9R/5xBF6UMcDUf55J0ADHau4cBTe3HYq56ie7RVf4SVD3uwbh
	 APn/HVhum2CJiwVCkYJXtB0EoCcFPTMI1HYLn17BJbA3Bqzhtdy2YIilVQTzeLHBDjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
	b=fBiufof4UlOs+XaiD5eroJ+jcNoajNHEao8Tdzam/3jJdCAu1MxvREBVCL4yKZzzftQp
	 bBlCTKslN1wmCiOQFNGEbmiepwL+WT5h/gaokuDoUdHzb/jWcSnu6Ih+ZHLxpP7+Qjfjy
	 EAcva7r9MpKKU5T2Fx2o9iYjv6SGczr0ydd90umpxyE3u/m+wuCcJDlhOL1+rQHg85lvZ
	 jm6XOJWm86U0R3BFbjDcCZ6lqjVOMXri9bFzH48oLJHUSodYHXPURr6poHkesWmXgQMMG
	 fzPGnnIkmrqMUgRRs+awf0ZRoN72mx0Us7WobKD0oMdhP5+SIZ59wVL8Yhmkr7n8lFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfdF4b9k;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF2C606A68C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF2C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfdF4b9k
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1206476a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229397; x=1797834197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=qfdF4b9kfMNfcB1CdC3THUJW0xUd93IjQ86ZAmy/HXh2ynC43RNKb+bq6ikOFuIj3g
         iUdBhYrO8qlJbLXwJzqIB5OkWJnH/eblqDMpS1ZC02SO9jYBWLyTofa5CtiNhHKF/IIs
         NoIeqzwZv+zh/i/dgxuVlgPLx3tqfV4i3jQkvKO3vROykS0mH4nco6KeA9WauxfX0ao+
         a+ds9vU+eLPDG4cmR8SjA2T+CruL3dJyBd5IV2ZTvIX/5AO22BElPTKWI6GtyqqNNon7
         aCY1/o4RJ3tJ3BfkUJj8bk9GCwvKLMrGzhW1WbSQVXdehuWbIDWSbj9HtYGQMxlmjHCh
         Ch9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229397; x=1797834197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=AWR19WdFW884KFCOSiMxafHhEOfMdEVNyTEi0JAap0sgx3Z0O9DBBVltTvB45z0xEw
         ATQ2SeiIf9Bmfc0PHy2lhGefogb2Im3TKAU8SSukMbhJ+FF77+lJkaTLYSU27CB7XFtN
         rAm47/ZizGJ8FMn9M0+AqHFAu8xo642+JZDudQ8+AjYGWIeQsNepahz36/PxiSJ1G1NB
         p41n5uHaGiXeNxC/L88/e/FFgMFRJzhtC+twMW042EGgN+br2dO9kBl5nAgZ80JOL8Ds
         +rpppaSuDdXj9RJ9qMlr7u2utY7iTyzfwKkGlPd1QbehSxtNITB28PC7gNaFkq5fcVC2
         ITQw==
X-Forwarded-Encrypted: i=1; AL+hErE9OeGhyYbpRVEvP1ppdM+h1SH1M6veNoBbDtn5eKuGYcK5bCNvDkNvoejLEI/uyY/wnhqDuqSk2zdz1Pc=@vger.kernel.org
X-Gm-Message-State: APuU4Z93/T1zFYEonBNChCaWwRbVPhhCgGj7ezAIc3soOAsF1YqNVpuU
	n49zpWYPj3Wrk/Iy3tiVhKMgOUp/ePjWSFr1ix2PFSvHw3TsvkQPy1oH
X-Gm-Gg: AZFdTZf+HfCwxy6F5c2+J0GsuNDus+d7wRDmHTIJUv51iXbowIPUBVv58jsD1wiOwSx
	ladiJx9CMj9VMN1DoCYPKj2r2TLgvqJUfkNQTrxaEkYVlIp6oRs8Tzzc1ERNleJ8HFvJ/P2txxd
	pbkzlUEhzFJpGPzzHOUQYDpEUKUdih+osHhi5DId9u1d5ae9q2ZeyLQxmGWbCfAonuv1giWtMjd
	xPuiVwgKEsc2vflTEtO1mzCvAJlGyMDJ6YKiKuHza5++kZQdX+2uK8Ql7cY6AcwvsqTM6xM99I9
	uivaH2mpc4JtgufEd2UtEwBtDBWryKIhUQB3fAj4HwOjrFkVIfozSUCj+K8LcVBvTE7MDOzR4C2
	fy3+ajUVeLaVfI51sKm6J0Zpk03H1KOnQFQQWQWxitAyztyY25ZhxJoEMf2C4gy05HVZN0JmSZo
	xSjizaT8HUdYQOZmgzPgWWHlm5MFIYrFUF6/tIzG13jnjq+ILh8NGjYgNcjVRgxo+JpGOqRckY0
	hEAKRI/mHe9+jbppikvDMenOeZf8eUGObgB9i0GOraojb8KNqz7MZsDN+DrWleHnLyp+bO/ck5m
	W0y56AspXR3P5muOu3J+jRpRVPmk7A+cTUwQTZeYF+vh2ZBCt7/W7ekwt6mrjWwec49kXo5tI6r
	xYbBCobTz5MI9Uuk=
X-Received: by 2002:a17:902:ccc8:b0:2e9:5c55:c46a with SMTP id d9443c01a7336-2f4a91f3325mr39065315ad.7.1797229396655;
        Sun, 13 Dec 2026 22:23:16 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9586bsm32261725ad.56.2026.12.13.22.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:23:16 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: Shan-Chun Hung <shanchun1218@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v5 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Mon, 14 Dec 2026 14:23:05 +0800
Message-Id: <20261214062306.1936887-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214062306.1936887-1-shanchun1218@gmail.com>
References: <20261214062306.1936887-1-shanchun1218@gmail.com>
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

Add binding for Nuvoton MA35D1 PDMA controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>
---
 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml

diff --git a/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
new file mode 100644
index 000000000000..d05971662a5d
--- /dev/null
+++ b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/dma/nuvoton,ma35d1-pdma.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 PDMA controller
+
+description:
+  The MA35D1 SoC has four Peripheral DMA (PDMA) controllers. Each controller
+  has 10 channels and performs memory-to-memory, memory-to-peripheral and
+  peripheral-to-memory transfers.
+
+maintainers:
+  - Shan-Chun Hung <shanchun1218@gmail.com>
+
+allOf:
+  - $ref: dma-controller.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-pdma
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  "#dma-cells":
+    const: 2
+    description:
+      The first cell is the PDMA channel number. The second cell is the
+      peripheral request source number, as listed in the reference manual.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - "#dma-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        dma-controller@40080000 {
+            compatible = "nuvoton,ma35d1-pdma";
+            reg = <0x0 0x40080000 0x0 0x2000>;
+            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+            clocks = <&clk PDMA0_GATE>;
+            resets = <&sys MA35D1_RESET_PDMA0>;
+            #dma-cells = <2>;
+        };
+    };
+
+...
-- 
2.25.1

