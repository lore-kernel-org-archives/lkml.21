Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889889;
	b=kbljv/pIpI/Wd7cDAB9uXyXHnAhwYTiE67A0SniIeoaAZi6CS/kqEyjYjk4TzWYJQZBp
	 zfmwPrDJ4J8IEdPrGfKsVLTR/lpzb2AtdY5ZFcZsfEIircPjOSjvdhGAZBnWr4UFWqUzP
	 ELjqSxtU3FT55IXIDQVSVGK+Bh2L3TAQCVNevbLZ8nlZeZfQnozGL2/Js3PYT1eAh2egj
	 AjGSlB8vLxKAbSVD91I20twlvbghcpnXgMlyjVO3bolZvexJ9lxz9AumrBhdg+uMemib1
	 OE8DmDNB5FFfaqvKnbDdidlpioR3ZpGya7puUjLuPhqDVEu8szuGuflSmECdra/BGag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
	b=UHN5dcP/kchpn8OefNnuhsju4UCst44+emKqOPdJsWavs1qdhU/G3sQHyEh/mYfI8wx8
	 uKUV8U6bUvVOs7ucz/poohwt9O3+J2s+oMmSLGozbula+9UUYMEAQzFOuiuXxJOEwKU0i
	 7PCM0TscfFQX7kmb7+ANiVmCELqgVIdMjUffgmh2N0ovdF9aejjgM0fpMfhOW2ON6qhas
	 2SzHP8ph51mdo8NYtMOvlpQNRVS+MohLMpuTUFp8XVjz+sSe04jd4cGdyxMHw97X98Ghc
	 ma9xx9rHthRQ4PScwvXEIp8F4AuufQzrvtX9bBcuPcZ5x/8c9nIeFtLnsPRlvzh4eEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2cvjemx;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1006F606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1006F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2cvjemx
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso298382c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889888; x=1798494688; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
        b=d2cvjemxsZc+WGUXYw8333iygaa1n/pnKHPg6eJNkV87LHRfIeBhYozO4w1c+B/oFq
         xUMEC4zWRJ3ZPmZfayIRtHQPTr9euJzPIlxECx83DQ0pl69E5WZQzjouce8TLsLc3JKL
         bPfm5O7UE0XS4GvozGxMUWbJCA+j6vJmfxJX5aCF7bGRewZSSVTBaeDr0q/Hq6hkFrHz
         rJtW7WsnYHla96c6ava8WnrV8kLEVbtSrF5NqVzbx+I+5rpH78DGuJHmz8OKbO+P2glP
         kfJOCWcauWXaGfsJhhWARd6hWqDcEIn2HLRIzLaHnbymM48/w7PmhUszZFfroPwWT2Qg
         KisQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889888; x=1798494688;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
        b=DygwdcT4qp0tr+ciDAj6TnTsSu46eMhI+axCLI5B1XXpIdJ7VSYa2a9d6lisSu9iPU
         EDH1h+ZPMlljatbleKFka5xXk2xFahFXdkST54aIagSc82SN9NudCswrEmKXvBmkpW1m
         wSn6GLCJPx9v3mSQG6ufmWjJODVsaGtQyV0xmUDISiAa0jZ/IbLShwVqs1PExYoHK/2c
         qbiYqfwgBx5q2ILSBN6UCt3gi8fbT85CQnyuZcDJM/VttZKUgna93xVatrrGMV2Yk7z2
         +BWL2E8GV/QaLby/wWxrE+0Ccl8wjze1txiysHqaKV7Qx4zBHKaXWpQna42q/BcwZTyg
         i9Zg==
X-Forwarded-Encrypted: i=1; AL+hErEyLMzg1DboU0WdN16YFsEQo45j6SQBIi5vMGfiTBYkmiL7YRrllSnUwedJkgSQsbwEvADiY0C+NLmamf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVQ3FvZRcmAsshI/X7Wo+yP7s4Y8tyByY1io7EGzIuoGXnulFx
	dAUjxE654chTq6pVnXu6MkpgAKeGSUPLDMzjxoZeByWWxLet+KAfFXbT
X-Gm-Gg: AZFdTZfmpQ1wTVHQQR8yG6rvgGNxQnqMrah6M3JHb29D1d0HnC973NnCvcECPRfg3dW
	HBunLEej7bojCz/xKT82NG/LiRYvAwzQoPCTtwTW0w3HM9Fd5RArHqyPQYRp/ZwkDRPG5mG9fw+
	Cn8uOszqXcj1Wh8IPPbyq6q0BMMnfjTAvgvNuyyi0Ar3/udVABrEoByHRA4AcNoHqXym69x4Jjw
	s0T9BNSHvBPmF0xglWLgJK1okGEb9nhz+3Mt8kivC2i3CGoxUhpZ4v48164Dmohl4JZ09WL3Y07
	8f71xNZKASkmS+Nl0OHqcEi7wR7NJvFZ8epVZ+ASIjuBkCZmZPUOaGyHlQ2QbJuyYIjHX0GBW2T
	CpT8tdNI58NEKmuXZaQWR5/+OEmJv54iGtn/XYT+TH0R4maqPhYgk1qkEx//iD0hZQtsSAY6o3K
	ak1Sbmmjlr8RLTENhlczf+ZssktK6uEnDYaNirI+tc8rolc6Ni1UqMTEJ37sI+GcogmpWvfCRp3
	ZaJevRpb21nakm32FYGJF+eQZygRFC5Pa4TDRjQCq5BdyxJx1WTr6pT9Vx4HKGDzA8Kan4WmMt9
	gImAUAEpT1CscdgUpdhvcQ4IQTfs2kR4/TMw0H31kr/z0IonXPCU18k5Ikc=
X-Received: by 2002:a05:701b:4190:20b0:1b5:d483:8351 with SMTP id a92af1059eb24-1c14ef993cemr8949841c88.14.1797889888032;
        Mon, 21 Dec 2026 13:51:28 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:27 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:01 +0300
Subject: [PATCH v2 1/6] dt-bindings: soc: zte: Document zx297520v3 socsys
 controller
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-zx29usb-v2-1-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8052;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=x4rY7JnopAxJSQSe3ATd8N7/CBBEx38mZGczJ03vQjI=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8c2bnFsPV/96LNWEhbjsSuGHyNneGQWOhg5
 HyVxBlCQ5uJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiI7nA/9E/49BHinosFyYNf5m0kQNncb1shEFTq
 iInciwss5BwAGyyGUK7kaiOeUu6tgX8mQcH+69UNPeQ4MmlKVWKo4bYuwg/spGRS+ZWVSrTlrlK
 H22FIQATEcvFGRlelfd3CmJXV9oIX6iE4MWD5VzhJ/8DZvfYWDz5Ke2h6oCBV9DFxWhBxZeP8L1
 8chqmOsmb69pcU0t2OignP8ETsrmQmYJbLXR2os+Gmj4WuorIq8zoqquoXlmdl3FTeFmmPmPMw3
 qnp4q7ArPOF9ieU7jQiUIgAY2hYjAC2Fnv7dcw5ClkNMttFoJjn3cbJ3f+aXgg03QZTnsmKdJmh
 ZNTukYsadHjsaL8mo3LzMZGlIPMs21QaE3HiJ/XMS+R2n1GQOdDmdL7DHbcSrteuV1geijRIvdp
 3UzRdN0wDNnAMXtgFEk50UlxPZgqkacUQuJO/9auIRr9u0t3c8GMVhSPH/ABNZxDcWvWTTXmsoa
 W97zZIqbkze5qxvy+YimgPn8gKgBx2/XiMcQlUDaFTDQc3OVrN88WcbLFpE4KI+Xgl2HzbENwDC
 l1ZhPi2ZNzMNXM2P4DfIMS1gCYYFJPi+WeEmhrRL59Htdots+r6gH//CyTOTZE3HEKIG3YWp+wH
 WvWxE0U+IrQeBIDB5C/dujF/p/fwvKIXe8wAknswJieND76dgTvU=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

The best way to sum up this controller is probably "misc". ZTE probably
put everything they didn't bother to put in its own mmio area here.
Documentation in ZTE's sources is very sparse and even the blobs only
touch a handful of registers.

The controller contains power controls, resets, DMA multiplexing,
auxiliary USB phy controls, i2s controls, the proprietary DSP boot
address and many others.

For power controls I could confirm that the USB/HSIC and a GSM-related
controls work. There are 5 bits mentioned in ZTE's kernel though and
there is a second register that is used in a very similar fashion by the
LTE blob.

For the Ethernet PHY reset register there are 5 settable bits,
but only one of them produces an understood effect. I am using
reset-cells=1 because it is likely some of the other bits have an actual
meaning.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
Changes v1->v2:
- Add include/dt-bindings/power/zte,zx297520v3-socsys.h to MAINTAINERS
(Sashiko)

ZTE uses the name "SOC_SYS" in their downstream kernel. I am not
particularly thrilled by that name, but couldn't come up with a better
one yet. I am open to suggestions

I do not want to commit to exposing the GSM related bits as power
domains just yet, so no handle for them is defined in this binding. They
are inside the RST/ISO/PWR registers just like their USB counterpart,
but the PWR bit does nothing and the client driver will have to assert
and deassert the reset to wake up the hardware. This is easier to do
with a reset controller than a power domain. The ISO bit kinda works
though, so I can't just pretend they are standalone resets.

The hardware behind the GSM bits has a self-arming watchdog. After
2.5ms it puts itself into a broken state and can only be recovered by
asserting and deasserting the reset in socsys. Like almost everything on
this board it is enabled on boot, so the client driver needs to assert
and deassert the reset before touching it.

How much documentation is appropriate in the binding .yaml? I want to
document the identified registers *somewhere*, and since the yaml lives
in Documentation/ I put it there. I do understand though if the Linux
kernel doesn't want to be a backup SoC datasheet.
---
 .../bindings/soc/zte/zte,zx297520v3-socsys.yaml    | 100 +++++++++++++++++++++
 MAINTAINERS                                        |   2 +
 include/dt-bindings/power/zte,zx297520v3-socsys.h  |  11 +++
 include/dt-bindings/reset/zte,zx297520v3-reset.h   |   2 +
 4 files changed, 115 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml b/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
new file mode 100644
index 000000000000..094409c72333
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
@@ -0,0 +1,100 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/zte/zte,zx297520v3-socsys.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ZTE zx297520v3 SoC miscellaneous system controller
+
+maintainers:
+  - Stefan Dösinger <stefandoesinger@gmail.com>
+
+description: |
+  This controller contains registers controlling numerous components of the
+  zx297520v3 board. It is poorly documented by sources available from ZTE.
+  Information about it has mostly been deduced by experimental testing.
+
+  The device contains power controls for USB and at least parts of the GSM/LTE
+  stack, a reset control for the Ethernet PHY, DMA multiplexing, I2S controls
+  and additional (beyond power) USB PHY and controller flags. To round it out it
+  also contains a flag to bring up the SoC's Cortex A53 CPU in arm64 instead of
+  arm32 mode.
+
+  The "include/dt-bindings/reset/zte,zx297520v3-reset.h" header contains reset
+  defines for this device. "dt-bindings/power/zte,zx297520v3-socsys.h" contains
+  the power domain defines.
+
+  The following registers are mentioned in ZTE's kernel and U-Boot code dumps:
+  0x0:
+    Bit 23: Boot ROM and sram2 remap
+  0x20:
+    Bit 13: A USB control "USB PHY COMMONONN", but without noticeable effect
+  0x40:
+    A mailbox system to read DDR mode registers
+  0x60:
+    I2S configuration
+  0x10c, 0x110, 0x114:
+    Power domain controls: RST (Reset), ISO (Bus isolation) and POWERON. ZTE
+    names devices "RAM", "DSP", "EDCP", "USB" and "HSIC".
+  0x120:
+    DMA channel multiplexing
+  0x150:
+    Ethernet PHY reset
+
+  The following registers are used in ZTE's power management and LTE blobs:
+  0x14:
+    Likely the ZSP rproc entrypoint
+  0x180, 0x184, 0x188:
+    Likely more power domain controls for LTE hardware
+
+  The following have been deduced by testing:
+  0x20:
+    USB PHY and DWC2 controller controls:
+      Bit 0: Force PHY into USB 1 mode
+      Bit 1: Unknown
+      Bit 2: DWC2 controller endianness
+      Bit 3: DWC2 DMA endianness
+      Bits 7:4: PHY clock adjustments
+      Bits 9:8: PHY electrical configuration. Setting them both to 1 allows
+                operating in host mode.
+  0x24:
+    More USB controls of unknown nature
+  0x2c:
+    HSIC controls mirroring the USB controls in 0x20
+  0xbc:
+    A53 mode controls. Setting bit 0 enables arm64 mode, others have no observable effect
+
+properties:
+  compatible:
+    items:
+      - const: zte,zx297520v3-socsys
+      - const: syscon
+
+  reg:
+    maxItems: 1
+
+  "#power-domain-cells":
+    const: 1
+
+  "#reset-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - "#power-domain-cells"
+  - "#reset-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/power/zte,zx297520v3-socsys.h>
+    #include <dt-bindings/reset/zte,zx297520v3-reset.h>
+
+    syscon@140000 {
+        compatible = "zte,zx297520v3-socsys", "syscon";
+        reg = <0x00140000 0x400>;
+        #power-domain-cells = <1>;
+        #reset-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a6474e59d1e5..59fa7f469530 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4062,12 +4062,14 @@ F:	Documentation/devicetree/bindings/arm/zte.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-lspcrm.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-matrixcrm.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-topcrm.yaml
+F:	Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
 F:	arch/arm/boot/dts/zte/
 F:	arch/arm/mach-zte/
 F:	drivers/clk/zte/
 F:	drivers/mfd/zte-zx297520v3-crm.c
 F:	include/dt-bindings/clock/zte,zx297520v3-clk.h
 F:	include/dt-bindings/phy/zte,zx297520v3-topcrm.h
+F:	include/dt-bindings/power/zte,zx297520v3-socsys.h
 F:	include/dt-bindings/reset/zte,zx297520v3-reset.h
 
 ARM/ZYNQ ARCHITECTURE
diff --git a/include/dt-bindings/power/zte,zx297520v3-socsys.h b/include/dt-bindings/power/zte,zx297520v3-socsys.h
new file mode 100644
index 000000000000..fb54e5deea2a
--- /dev/null
+++ b/include/dt-bindings/power/zte,zx297520v3-socsys.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (C) Stefan Dösinger
+ */
+
+#ifndef __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H
+#define __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H
+
+#define ZX297520V3_PD_USB	0
+
+#endif /* __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H */
diff --git a/include/dt-bindings/reset/zte,zx297520v3-reset.h b/include/dt-bindings/reset/zte,zx297520v3-reset.h
index b21d5901a7b9..7146e479695a 100644
--- a/include/dt-bindings/reset/zte,zx297520v3-reset.h
+++ b/include/dt-bindings/reset/zte,zx297520v3-reset.h
@@ -59,4 +59,6 @@
 #define ZX297520V3_TIMER_L11_RESET		16
 #define ZX297520V3_TDM_RESET			17
 
+#define ZX297520V3_ETH_PHY_RESET		0
+
 #endif /* __DT_BINDINGS_RESET_ZX297520V3_H */

-- 
2.56.1

