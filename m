Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872266;
	b=psSgMwP/9+jf0tYP1V6/g5RGfrNW5ItGr0jAlXzaUcXtPUzPbPrvGfxnWYcM+G6Zx+yW
	 7doGdCP40NwQ2tVA29A9EvGxE3T6G71OAvzhYH5jLH94+JoRY/g/v7BheKrre13EBZAmY
	 bcvN+6IzwHw9+Ekyl1hdM5FVlcC8J8p7CbSVTN6oc5XLAdHkQWA2a+EUskkHuoN4WYA1O
	 HaB2u/e0DXIVOlF3w2ROP10/09hzNxdOwn1UU4qX0fyi2QxQ5bAFM0heTjnlsal7yfjzR
	 uhOgEWLPAjUvDXpKp+F9nzqshoOcKzqWKCqaw/0AVylhdWsbGXgY5k0FTMzNdAgvWLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n8E00KM15RTQcpCON6TA/g9dJOQbEYiBwI1vtW2XUrI=;
	b=BNCSlvvj8dPNcdc7LQuYZhlIzDrr08bQU6jcBl7Abr4WAY/SCfcFIpKofWrw+lrxaMvp
	 HRoz1XnaCeOSGWDytP2dT6yxTfV0DaO9mFqlErkih9x9FzkHyzQorVQrNygcu54li6gcx
	 84CEPKoQpVJIa8d8J/K+ZQ3k+iTwMFdvPZyZVpw/cDnV5e//VhIrTi6tspnFHRkO6spId
	 Q1lcWZgbyVmHbcNzwqwqOhE7/DI4w6YQT3Q79LL+iZsU+Ngwp2fTAZlPein7X/qxgpC/C
	 N7Z/zbru5Ly0+9k1cGPlXroM6QQ5fjseae5O6E9DGs3lHk6LHUypobKqr0n55PK1c/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U9AwH/TG";
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E597D606A69A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E597D606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9AwH/TG
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-70bf1671c21so2961493eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872265; x=1798477065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8E00KM15RTQcpCON6TA/g9dJOQbEYiBwI1vtW2XUrI=;
        b=U9AwH/TGKRibQFSb5g5Hv/b1MNppbNsQ6K7HliWnEPPxMyireOMjsf5v/NU/kkacWx
         Uzw90EK7e8vY7b8h69mAEQ34hCbiNVgRlIlXUz8NnRIo/Y/3bPka9DKNIwYVJniOGZtR
         C9IZEyDd8G48bGGV8VT0tOMe6Q81Lf+B/aRQCa4fL/WbaNckXPJkalUGpwcqKaqoiw3R
         pD7lteH/B91WTzlKlAGIBRTc8dnuKWXK4JLwWp2jVw5L1fCNPGbCIvHxPAaPNhqyoh4n
         b1ksMhO8o7QZoIN+HyRj5YdCr2UzW4u3VPp9qT/NGOkISx8KcGklUKcyOAHv1LIJ+fEb
         YhtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872265; x=1798477065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8E00KM15RTQcpCON6TA/g9dJOQbEYiBwI1vtW2XUrI=;
        b=yFAvR6vGZoWvJY1zgneqRQRXy2p1Vbm5h76Kx14NLrGqKWVteOPFwahoI1v7umSVed
         41oYauTw8nlLi8ieDx3mvUjyiQfTtqyGWkZft+byTxquXKRPFsERcgUo/jYmEgc9z0zT
         rJMBvXDYFVUrN78xF6Uvi8vD4todo2/tl2ZmggfHn9sIB/aAQRMCDT5hjVhEDyjzE7EV
         uvIqspnVRPfC5IgeNqC6fo5QMCmHUeIySSVRt2k9a8wpP7lPxsChJrevzE+AzrIsTVts
         b89vE1JVB6nLVsM36rf9+8xoOF/OUvSWKyB5d5RgT1yOXTFI/Fx2YFv+RCJMFvKibiwC
         FNsg==
X-Forwarded-Encrypted: i=1; AL+hErGWW7csScOKUfw5seMaafu0l0bTl9Xa4+ECKdfkJMGPTbMlUuBk5nWa+tCU0aen6brSEU6NVBcE+cjSric=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrI29wTWcFchEOyFPObySnSqhz/ZRHbW3jA4DdU5OMvoxLxTd9
	+CRsvg1LcJA9pbxG937UIHbm1FABxQn6hoPtgvYnvN5Zb8T15hD889i3
X-Gm-Gg: AZFdTZc9CGtSu2CEAb1t0/EO0JMD3CdhJ0e/vQCPour45dBZkPaHobPM6CY/gdGbwK6
	ohU4e2zx53YZCoXPFLS4p+iRL4rUPAdvUUWJkWlUur/e/q4hUilkQfV8N3PSTWrUKqZLG+FCAy9
	geNB9b2L0mRBrdjU1lq9++mtQw2F3uo2La4xj0sBV2LDv3ip1f+BMKDYly4gwIAanOATI/nmm0g
	xmT7iGl3Cht4iy7eCejjAV91MGltRqhcLhfLVzo5qJGgeBDOfkM//rnRW6WepvL86qL+M9idxqK
	s/rx8HlWyAnRQgphRVPMHBa1ecEkx16Ybe+te1i7dp581jcqf5Tq6QouehGEjlp/Pem4hTtkNJa
	lbPHgXa7fA71HVtIKl3UdzXfvPFtG77NmWHs4BIwvq36RMovVZNaJ5ZZWr00IRKWsD/X7eAL9/j
	sW/zxUpcH9kYjsg50ZDfg79ISObMxVfQLouVbVl+tCZJ/dfnMt17/wiZId/D8DntOabD+ElaIYq
	vk5Zf88fVshC1lciqz305S+c0EW2qvax7BQP7O/AehdUoBEJmmBw4eJZDnQR4Se+metvUIhsMaz
	Roff6n6SKX8yhFpmFaLiKtKPccG7R2QmvH3biBH/X22JOydeySnRBEBuvtACbubGQlflk1yUW6/
	qAjfoGvcV4Q66
X-Received: by 2002:a4a:ec41:0:b0:717:da:ba40 with SMTP id 006d021491bc7-72ec6a37acbmr5172847eaf.26.1797872264825;
        Mon, 21 Dec 2026 08:57:44 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:44 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Tim Michals <tcmichals@gmail.com>
Subject: [PATCH v4 3/7] dt-bindings: remoteproc: Add Allwinner A523 RISC-V remote processor
Date: Mon, 21 Dec 2026 10:56:57 -0600
Message-ID: <20261221165702.2096171-4-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221165702.2096171-1-tcmichals@gmail.com>
References: <20261221165702.2096171-1-tcmichals@gmail.com>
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

The Allwinner A523, A527 and T527 (sun55i) contain a T-Head XuanTie E906
RISC-V core. It runs from a dedicated 256 KiB SRAM and can use a second
256 KiB SRAM and DRAM; a bit in a PRCM remap register shares a further
512 KiB SRAM (SRAM A3_2) with its subsystem. Its reset vector is set in
its configuration block.

Describe the configuration block, both SRAMs and the remap register,
the bus, core and SRAM clocks, the configuration, core, SRAM and debug
resets, the RISC-V and SRAM power domains, one message box channel and
the reserved memory regions (a pool for virtio, DRAM for firmware, a
trace buffer).

Signed-off-by: Tim Michals <tcmichals@gmail.com>

---
Changes in v4:
- Drop the crash interrupt: the A523 has no line for it. Reported on v2
  too; v3 did not remove it (Krzysztof)
- memory-region: the description says why the regions depend on the
  firmware, not on the SoC, and so why the property is optional and
  only the virtio pool is required when it is present. Firmware that
  runs only from the two SRAMs and does not use virtio needs none, and
  firmware without a trace buffer needs no trace region. v2 and v3 did
  not say it (Krzysztof). It also says which layouts are not supported
- memory-region-names requires memory-region
- mboxes: the description says when it is needed

Changes in v3:
- File renamed to allwinner,sun55i-a523-rproc.yaml to match the
  compatible
- reg and reg-names are a fixed list of four (cfg, sram-a3-0,
  sram-a3-1, remap), all required (Krzysztof); the SRAMs are named as
  in the T527 manual (SRAMA3_0, SRAMA3_1); the description says the
  remap bit shares SRAM A3_2, not SRAM space 1
- clocks and resets are fixed lists, no minItems (Krzysztof); add the
  debug reset. The msgbox and parent clocks and the msgbox reset are
  dropped: they belong to the message box node
- Add the RISC-V and SRAM power domains
- One message box channel; mbox-names dropped. mboxes is optional: a
  user can drive the message box from userspace (UIO) instead
- The crash interrupt description says the A523 has no dedicated line
  for it; it is the only interrupt, so no interrupt-names
- memory-region[0] is a shared-dma-pool; the example has the memory
  regions
- "schema" dropped from the subject (Krzysztof)
- Jernej Skrabec and Samuel Holland dropped from the maintainers; the
  MAINTAINERS entry moves to the driver patch
---
 .../allwinner,sun55i-a523-rproc.yaml          | 152 ++++++++++++++++++
 1 file changed, 152 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml
new file mode 100644
index 000000000000..372665b3aab7
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml
@@ -0,0 +1,152 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/allwinner,sun55i-a523-rproc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A523 XuanTie E906 RISC-V Remote Processor
+
+maintainers:
+  - Tim Michals <tcmichals@gmail.com>
+
+description:
+  The Allwinner A523, A527 and T527 (sun55i) SoCs contain a T-Head XuanTie
+  E906 RISC-V core next to the Cortex-A55 cluster. The core runs from a
+  dedicated 256 KiB SRAM, can also use a second 256 KiB SRAM and DRAM,
+  and a remap register shared with the HiFi4 DSP shares a further 512 KiB
+  SRAM (SRAM A3_2) with the core's subsystem. Its reset vector is set in a
+  register of its configuration block, and it exchanges notifications with
+  the Cortex-A55 host through the message box.
+
+properties:
+  compatible:
+    const: allwinner,sun55i-a523-rproc
+
+  reg:
+    items:
+      - description: Configuration block, including the boot address register
+      - description: SRAM A3_0, the core's dedicated SRAM space 0
+      - description: SRAM A3_1, the core's SRAM space 1
+      - description: SRAM remap control register
+
+  reg-names:
+    items:
+      - const: cfg
+      - const: sram-a3-0
+      - const: sram-a3-1
+      - const: remap
+
+  clocks:
+    items:
+      - description: Configuration block bus clock
+      - description: RISC-V core clock
+      - description: MCU public SRAM bus clock
+
+  clock-names:
+    items:
+      - const: bus
+      - const: core
+      - const: sram
+
+  resets:
+    items:
+      - description: Configuration block reset
+      - description: RISC-V core reset
+      - description: MCU public SRAM reset
+      - description: RISC-V debug module reset
+
+  reset-names:
+    items:
+      - const: cfg
+      - const: core
+      - const: sram
+      - const: debug
+
+  mboxes:
+    description:
+      Message box channel to the RISC-V core. Each channel has a FIFO in
+      each direction, so it carries notifications both ways. Required only
+      when exchanging notifications with the host.
+    maxItems: 1
+
+  firmware-name:
+    maxItems: 1
+
+  memory-region:
+    description:
+      Reserved memory shared with the E906. Which regions are needed
+      depends on the firmware, not on the SoC; firmware that runs only from
+      the two SRAMs and does not use virtio needs none. When the property is
+      present, the first region is always the virtio vring and buffer pool,
+      a shared-dma-pool, in DRAM or in one of the E906 SRAMs. A region for
+      firmware code and data in DRAM, and then a trace buffer, may follow
+      in that order. Firmware with a DRAM region or a trace buffer but no
+      virtio pool is not supported.
+    minItems: 1
+    items:
+      - description: Virtio vring and buffer pool, a shared-dma-pool
+      - description: Firmware code and data in DRAM
+      - description: Trace buffer
+
+  memory-region-names:
+    minItems: 1
+    items:
+      - const: vram
+      - const: dram
+      - const: trace
+
+  power-domains:
+    items:
+      - description: RISC-V core power domain
+      - description: SRAM power domain
+
+  power-domain-names:
+    items:
+      - const: riscv
+      - const: sram
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - power-domains
+  - power-domain-names
+
+dependencies:
+  memory-region-names: [ memory-region ]
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun55i-a523-mcu-ccu.h>
+    #include <dt-bindings/power/allwinner,sun55i-a523-ppu.h>
+    #include <dt-bindings/reset/sun55i-a523-mcu-ccu.h>
+
+    remoteproc@7130000 {
+        compatible = "allwinner,sun55i-a523-rproc";
+        reg = <0x07130000 0x1000>,
+              <0x07280000 0x40000>,
+              <0x072c0000 0x40000>,
+              <0x07010364 0x4>;
+        reg-names = "cfg", "sram-a3-0", "sram-a3-1", "remap";
+        clocks = <&mcu_ccu CLK_BUS_MCU_RISCV_CFG>,
+                 <&mcu_ccu CLK_MCU_RISCV>,
+                 <&mcu_ccu CLK_BUS_MCU_PUBSRAM>;
+        clock-names = "bus", "core", "sram";
+        resets = <&mcu_ccu RST_BUS_MCU_RISCV_CFG>,
+                 <&mcu_ccu RST_BUS_MCU_RISCV_CORE>,
+                 <&mcu_ccu RST_BUS_MCU_PUBSRAM>,
+                 <&mcu_ccu RST_BUS_MCU_RISCV_DEBUG>;
+        reset-names = "cfg", "core", "sram", "debug";
+        power-domains = <&ppu PD_RISCV>, <&ppu PD_SRAM>;
+        power-domain-names = "riscv", "sram";
+        mboxes = <&msgbox 9>;
+        memory-region = <&riscv_vram>, <&riscv_dram>;
+        memory-region-names = "vram", "dram";
+        firmware-name = "riscv-firmware.elf";
+    };
-- 
2.53.0

