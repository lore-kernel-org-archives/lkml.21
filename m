Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872263;
	b=xXQxb8+FNZcUswpfutXTob5mxTUYHTldHmB+6SKGiTc8NTShwNTKru4qHSD1DgTk0St+
	 RhKlQgt3pQCa5WHTKLRHX/O8Dt1FYgsNKT/NTzLfMLRqp9ULwgMsdPO2VIWRayX/zqz2f
	 Ml259mauHsrvcyncszxyXjRZSeMrPe62bxSsdB3Qq+3kFl7oxd/Pojm5g6OW9B9+4mGKn
	 oe5DJ5YTU0vM3z7RMTiC0yXfcliivO9cNBAINj4KKLnkTEok0CD5fv3KTl33bx7byYkAW
	 JWrUuork53oCFZ7lXze8N8kBc+I0FhXfjVLEIUZOrE/jaCN4B6xMGSofIwK79vP5BKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=;
	b=zEwxVgNG9IZfRqysHtxdOQEod2Yuqy2RsSvQwFveShJOjowIymfENke271jnQDYP1cUa
	 63upl6TAP0j86A//bXMaRvvif911dOKPHDdg6fxnerMlUCc+smlAjmaVnUHU+zMs6AmSB
	 M4yfWapmJp4q3PbTbi81seqWk62gH+jxgLsPYJPEtI2S3QYw5XaspwalKzgj74rwndTg1
	 bv1GRruIDiBkUrq+sQF2yOmDsnCCy1xay/pfI9D+swubFSQ/f5iwNjVIBXYFas+w+KHAZ
	 1xCahSSVvZUxRoTI5WqLrcWkKygb/M/srJ1UNdgDAeLdv9UD7vw3oji0w9ZJdo/1O8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dB2SJV0a;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8573B606A686
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8573B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dB2SJV0a
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-721a72788bcso1524393eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872261; x=1798477061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=;
        b=dB2SJV0aKky1koYcRCwOS3RD4ckN8pZYf2GXAG80YWhhDV8u4/Ri/Z3/oHxZVr+2Nz
         pUNOODyYpC3ERTc15xegdnGdzwrTMD5E1hSXcRQcAIrhnns3/1ezdXeDQrtBjC6+r4/P
         IUyTydITDuO8AhkXffg28zWwozMtN33M27RyhzS3Gnr1zCv5G6T8UHaz8+b0ryku41XG
         M9IJfEFGflituD5mRD8/IPjLVjLW7DYDUBMzpeqSlFAIuGw1MKTW3giiN3gj0eWdmUbQ
         CB5mbXWfTX9N/3LKvynjY8LMr6SvGfJj5mW/7RGk0rtydhmhX9PTwRZCJoc+7cm8vbbp
         vpZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872261; x=1798477061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=;
        b=d9pBzMKf6r+GFyN61hjVvtDQS3M7XE0kJs2xVrfuCLNainy5ShNHtp7sGPibnziBbN
         WdJvK30hklLDNMc/Bi9p6+7VbMWMq23FG1Wm/WQw6UvEHsmO9Weo4t+2b0qFhj86UdWx
         XXbGLBqOD4SrdW+a9JZE0MDt0kDHKbtdh82+hHVQ52Lc5b0qvsCK4Ed1gJF/cOrQn/eS
         WYBR7VexdeSQwAcGGxCXH8a5+6dF8iPXQcS0ctG1IvR/1anDcDMQ68HLTdQQM1Deq5ZP
         H8PMcV2CcoaVh9uRgxs4sYfRSguXaxEcpfP6DLeW6GUSy2CPBQFCRfxaFhc8tDdCHvVM
         hyrA==
X-Forwarded-Encrypted: i=1; AL+hErHbr7NMOYw3K71CG6lCpxlT2BO3fARj3on1m2JC5x7OKIvfPdpBAUDAYNoiNlwHyUZeaV6G+M4T/hpOOGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHCCFSCojpRuAWYMc8H4TodBR5snT+vngtOrj7AAX5If6x/R/X
	p67R4nILJxtjGTI9rt7dAl/i8NBKbxqQJIl0QqcAstU2pjXUD4lpCztG
X-Gm-Gg: AZFdTZdUnczn3iX9GGXMxxOl+DV4HUeWQt+B16GmrRiPxWnbV9mfZX2fVeYvTOi3YPq
	ewwu9wY0YpP73QLHdJBPDyNsnaGSsbP7KKfNuYOkds+9hWWyFHocufwgx8ncTSAKJ6no+oBa2yF
	Jt6IOyKRyVe0c8KEF8rS1oFAnlxXUTtclUkp3QNqEDFdgyISi1SjZBV8WOdPw4pQB+VkLZQOvth
	W+UIZLYae2oZNkbxfOK1ZHk/jDHxtiNqykYxt89rLkKnr18xcgeK2gr8lSwUfe5QoY3/t85DR6D
	NPh1iYztYazHubXsrwgWlvYZtO3DDTsiS6iKGgFE2nA6fEwflhdAdCoBpI562+3aeSbHRXJnBXx
	ZAADbOcIMa8QBsvl39d157bXLI3ETXFjlReU2IV9Wq+7aWpK5H+KB0JSgzc4eY+8c/oEu484ci/
	ElN/7zE8Ih8gcKsrfZdIsFYywbHobAmA16adBOeina3wQ/zaeQ2Vufq639K0WuNIPsvYdhtE1/k
	bU7Vki6GlwsHradO3tQaaSwSYcSSDTpvAfkrNXPqf0qBZvWUEubT0NbcKt3uG37S2gLgdL6D9y3
	Sv2xUhrZAhNhxRUK/mEWl3PwiZhI/NDFvQpeoWSSvdF6Wh3tjTRQm/SrhD3HaVPfb4bNtO7Y05h
	XujzLObmkO0bp
X-Received: by 2002:a05:6820:1356:b0:721:7aa6:b09b with SMTP id 006d021491bc7-72ee187ed33mr5557397eaf.61.1797872261448;
        Mon, 21 Dec 2026 08:57:41 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:41 -0800 (PST)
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
Subject: [PATCH v4 1/7] dt-bindings: mailbox: Add Allwinner A523 message box
Date: Mon, 21 Dec 2026 10:56:55 -0600
Message-ID: <20261221165702.2096171-2-tcmichals@gmail.com>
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

The Allwinner A523, A527 and T527 (sun55i) message box connects the
Cortex-A55 host with the HiFi4 DSP, the CPUS power management core and
the XuanTie E906 RISC-V core. Each processor has its own register bank.
A sender writes a message into the receiving processor's bank, and a
channel has an 8-entry FIFO in each direction.

The host bank has 12 channels, four for each remote processor. The
binding lists all four banks, since the host writes to and reads the
FIFO status of the remote banks, and lists the bank interrupts in the
same order: the host bank read interrupt and the write interrupts of
the three remote banks, which every A523 has. Each bank has its own bus
clock and reset, and an unclocked bank drops writes, so all four are
described.

Signed-off-by: Tim Michals <tcmichals@gmail.com>

---
Changes in v4:
- Drop allwinner,tx-done-irq: it only chose how the driver detects TX
  done, on hardware every A523 has (Krzysztof, Sashiko)
- The description covers only the hardware: the text on how the host
  side uses the banks and the channels it exposes is removed

Changes in v3:
- One compatible, allwinner,sun55i-a523-msgbox: the A523, A527 and T527
  are the same die; the A733 entry is dropped
- reg, clocks and resets list all four banks in a fixed order, with
  clock-names and reset-names: every bank has its own bus clock and
  reset
- interrupts and interrupt-names are a fixed list (arm, dsp, cpus, rv),
  all four required: every A523 has the four lines, and
  allwinner,tx-done-irq only selects how TX done is detected. This
  answers the v1 question of how an interrupt can be optional; no
  free-form text (Krzysztof)
- Remote bank interrupts in the example corrected to SPI 181/174/205
  (T527 manual, Table 2-15; checked on the board)
- reg: the DSP and CPUS bank addresses were swapped in v2
  (0x07120000 is the DSP bank, 0x07094000 the CPUS bank)
- Add allwinner,tx-done-irq
- Description rewritten to describe the hardware; "schema" dropped from
  the subject (Krzysztof)
- Samuel Holland dropped from the maintainers
---
 .../mailbox/allwinner,sun55i-a523-msgbox.yaml | 136 ++++++++++++++++++
 1 file changed, 136 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml b/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml
new file mode 100644
index 000000000000..f661f701394f
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml
@@ -0,0 +1,136 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/allwinner,sun55i-a523-msgbox.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A523 Message Box
+
+maintainers:
+  - Tim Michals <tcmichals@gmail.com>
+
+description:
+  The message box on the Allwinner A523, A527 and T527 (sun55i) SoCs links
+  four processors - the Cortex-A55 cluster, the HiFi4 DSP, the CPUS power
+  management core and the XuanTie E906 RISC-V core. Each processor has its
+  own register bank holding 8-entry receive FIFOs, four for each of the
+  other three processors, and a sender writes into the receiver's bank.
+  Each bank has its own bus clock and reset, and writes to a bank whose
+  clock is off are lost. A bank's read interrupt goes to the processor that
+  owns it; its write interrupt, raised while the FIFO has room, goes to the
+  sender on a separate line.
+
+properties:
+  compatible:
+    const: allwinner,sun55i-a523-msgbox
+
+  reg:
+    items:
+      - description: Cortex-A55 host bank
+      - description: HiFi4 DSP bank
+      - description: CPUS bank
+      - description: XuanTie RISC-V bank
+
+  reg-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  clocks:
+    items:
+      - description: Cortex-A55 host bank bus clock
+      - description: HiFi4 DSP bank bus clock
+      - description: CPUS bank bus clock
+      - description: XuanTie RISC-V bank bus clock
+
+  clock-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  resets:
+    items:
+      - description: Cortex-A55 host bank reset
+      - description: HiFi4 DSP bank reset
+      - description: CPUS bank reset
+      - description: XuanTie RISC-V bank reset
+
+  reset-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  interrupts:
+    items:
+      - description: Cortex-A55 bank read interrupt, messages for the host
+      - description: HiFi4 DSP bank write interrupt for the host
+      - description: CPUS bank write interrupt for the host
+      - description: XuanTie RISC-V bank write interrupt for the host
+
+  interrupt-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  '#mbox-cells':
+    const: 1
+    description:
+      Host channel number. Channels 0-3 reach the CPUS, 4-7 the DSP and
+      8-11 the RISC-V core.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - interrupts
+  - interrupt-names
+  - '#mbox-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun55i-a523-ccu.h>
+    #include <dt-bindings/clock/sun55i-a523-mcu-ccu.h>
+    #include <dt-bindings/clock/sun55i-a523-r-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/sun55i-a523-ccu.h>
+    #include <dt-bindings/reset/sun55i-a523-mcu-ccu.h>
+    #include <dt-bindings/reset/sun55i-a523-r-ccu.h>
+
+    mailbox@3003000 {
+        compatible = "allwinner,sun55i-a523-msgbox";
+        reg = <0x03003000 0x1000>,
+              <0x07120000 0x1000>,
+              <0x07094000 0x1000>,
+              <0x07136000 0x1000>;
+        reg-names = "arm", "dsp", "cpus", "rv";
+        clocks = <&ccu CLK_BUS_MSGBOX>,
+                 <&mcu_ccu CLK_BUS_MCU_DSP_MSGBOX>,
+                 <&r_ccu CLK_BUS_R_MSGBOX>,
+                 <&mcu_ccu CLK_BUS_MCU_RISCV_MSGBOX>;
+        clock-names = "arm", "dsp", "cpus", "rv";
+        resets = <&ccu RST_BUS_MSGBOX>,
+                 <&mcu_ccu RST_BUS_MCU_DSP_MSGBOX>,
+                 <&r_ccu RST_BUS_R_MSGBOX>,
+                 <&mcu_ccu RST_BUS_MCU_RISCV_MSGBOX>;
+        reset-names = "arm", "dsp", "cpus", "rv";
+        interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 181 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 205 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "arm", "dsp", "cpus", "rv";
+        #mbox-cells = <1>;
+    };
-- 
2.53.0

