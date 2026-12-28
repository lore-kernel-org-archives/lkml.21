Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469703;
	b=NuYU2zUcBkXJz5U1CMSdSfAxO3MzJDxB7LKJfs07xeMIc+ml6u/NwnqkzLPlcLWZfPqW
	 ZuI56vyFgyvl6gf0X2eq/n7s/TJK4JdyVCGWNGqEbUs/AEDsIcoybf+x35Zt2PvTHbIhr
	 GtoXBhPsPEamUM11rdeJvTUj30xF8JEcJxBr3tLTxtSmDK/M6Bl+7ZmbqOsZ4iHXGtFl3
	 a3dcqW/qjKgqYIsTzrpMHUcqp19ir0mg5+U1G/mdoJL4WZseQCrcDFEX3EkslsW7P7Phb
	 fbvvi0KqPB1Lxfrkf5qNUrJGxnXDVYVS6Gu0rKJEugIAmIfTgeXdwYhLiZmxXQE4zkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TwKWfSrgNcAAY+cFq++LtomArDmr/xer8vj79kjg0Zo=;
	b=fCIu8b3flZXXxgn012jGHGQGfteZVV+YECDmSjwTTHNsyyGwsuOmxWrm2TFg6cBokuhr
	 wVPkx2RxJ88bSMMOOEWX2APRZuQ+jLCddKvt1rrkPHTirhXhlVlvuJJZh8mCJ1PYr2Oja
	 LDhDu5YuocZQycDXOHtcaK0BrFX75957jvfFcqP1Fcde64orHfFv4zRvLaZG87STCVT+5
	 rOcEdOrHGQmXSug4dBEmh94T64ysBMwS1qk2Q8t7SzGTNGSh5Pkkzi79b9FmOkGs62gcW
	 PaQJH467oWlnx4cNiOm6T4QkdxhIIpBC8eo8RswVHUuHjU11SeCjiPTnkndKrkjRZjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRVZYocg;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3421A606A695
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3421A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRVZYocg
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso2289984a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469702; x=1799074502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TwKWfSrgNcAAY+cFq++LtomArDmr/xer8vj79kjg0Zo=;
        b=eRVZYocgdxRlHntVgC+CR3MximaM+wivsd0G0lHMsN07UDprhguq1ldwcHNZ+TBCI4
         u7YS/soPj0jWx0/Mb2nfbLJNoIjH9rhEi0MXFO7815xa2KIFJHm7fkEckOjR9OQBf35M
         iJHb1ajdEDDXm6YZUlZ+XH3eRG7hSjXHnhQ8ZV/5yC5Ex9sCbAzuFHXPkewfhie5cDgK
         rhkZaRPY63Np33He/pin++LllAVN9ZQcwyj13YYiHaQYw6KEfG/s8if/ygzd17KjaHI4
         pmJhibagb3Lovm6cZ64ehpt7ITLwczdna0yPsURmb4exNyEdKlcsGA6ToAffGGEPUO+1
         07nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469702; x=1799074502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TwKWfSrgNcAAY+cFq++LtomArDmr/xer8vj79kjg0Zo=;
        b=niTCy9DAZYsRjh1sUtYN0hDcyV7uMSi85rY2HDdWZlylzDWhwUjPirece8WQ+B+an7
         bcuIyHW4uIIFJ8l/kcMMFpu8Qo9fTz8WzhmLGFNaiV3Z+O87pqe0zvQ0CepSnZlIL236
         /cTPAtxT+N9S4QpmQFvUOw4jnKVfPN6k31YORFUdIDYCsC7W3kaBmwG9b69Frbs3lBzB
         bsVybQ2MZ8n9RG6s8FnrIrlAPsGvcAfp6NOFhGMy9nvbiPIP/soAQJ+jHax1+4uww8ab
         JkqD37C5d04VsEqkicEu4odQASgxrPxpCjQ7g1DdEQGw1xKVj50adzRXTv2LqjGeEbfy
         832Q==
X-Forwarded-Encrypted: i=1; AL+hErG0QaH4nPiTyzePhfKMJdobAk+0jVdIuvO7oP6Q23WN6YPEbnsyhpg3kvs3Zd+0wvVqdJgmt+sMAlM1OXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2Kf64S4u0MQmeBbY2oGN+wimn0vnSwH0h9/TttWEaK3aIfS80
	wTAc+75WnwEip3vOKUtQ/a3HJtmUSyNMwc+WonYNfRZA3hZMvqsOJUhd
X-Gm-Gg: AZFdTZebW+sHcNTBGWAzrebRNR0WpEShpBxIEyJ8sRJWg8JiEqLd/0caLkQfiZwXvkt
	57uam2ipYbKkMpNdlHH18hvNl4tgPGVaFHUCs5+Uah4t81Tm4URbi2bfqKlfFQnqSvXaoPcBJgz
	D/XoNu2IfEiA4KGuR/Rdiz9q7+BHdsly3NoqcNgfhBCEp1sJlJX3s9LW0qwq1Si6/bROOjkUW4z
	WOYcDOI9fEgAi0s15Rw23R0GiNSC14bLbl8RJlNfMNbAXkZQdbwamX/wOUZzTxh1COn8J8t09yQ
	TBiI72NXj+NQJpPK6YZmTATKnYdxXoo1vZPd1cpr8FAu96HpeZKFm7CeSm355q8sHIfJuv6jLmK
	san8lt+l8ikOsynP0LX543PtRU+SeKjQoFcDzSxcIApd+qdmb1T6vJfY4Yx+3RxRzJJkGPT+iAe
	IliJNSCaPMZ6VlNJNcT7j9+wHJU32JKjrGAlIq9HWfp8tRXy0AJ0qRbqzMwzarEcb8aBLhmEKjb
	ve2yFOBPXBmHorp6q8TWl2bF/5vf5mbkFbmPfxcjeousu3ETWcouSgLhqc1WIln9T0uX+/N0eyK
	klLqBL85A7cl3DGcDZa4jKoKa/plUVDIU4fQ14ef8SXojSJb33GlvcSuHe/YOOZVwupl/0A=
X-Received: by 2002:a17:90b:1dce:b0:3bb:ac72:12de with SMTP id 98e67ed59e1d1-3bbbb458ceamr15435150a91.15.1798469702458;
        Mon, 28 Dec 2026 06:55:02 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:55:02 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	ipedrosa@redhat.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature sensor
Date: Mon, 28 Dec 2026 22:54:32 +0800
Message-ID: <20261228145434.47765-2-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
References: <20261228145434.47765-1-duge1256@gmail.com>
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

Describe the K3 on-die temperature sensor controller, its seven sensor
channels, two clocks, reset and NVMEM voltage reference calibration cells.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 .../bindings/thermal/spacemit,k3-tsensor.yaml | 83 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 88 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml

diff --git a/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
new file mode 100644
index 000000000000..17eeeb125136
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
@@ -0,0 +1,83 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/spacemit,k3-tsensor.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 Thermal Sensor
+
+maintainers:
+  - Jiayu Du <duge1256@gmail.com>
+
+$ref: thermal-sensor.yaml#
+
+properties:
+  compatible:
+    const: spacemit,k3-tsensor
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Core clock
+      - description: Bus clock
+
+  clock-names:
+    items:
+      - const: core
+      - const: bus
+
+  resets:
+    maxItems: 1
+
+  nvmem-cells:
+    items:
+      - description: Primary voltage reference calibration
+      - description: Backup voltage reference calibration
+
+  nvmem-cell-names:
+    items:
+      - const: soc_rtemp_trim
+      - const: soc_rtemp_trim1
+
+  "#thermal-sensor-cells":
+    const: 1
+    description:
+      Sensor ID, 0 for SoC, 2 for VPU, 3 for GPU and 4-7 for CPU clusters.
+      ID 1 is unused.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - resets
+  - nvmem-cells
+  - nvmem-cell-names
+  - "#thermal-sensor-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k3-clocks.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+
+    thermal@d4018000 {
+        compatible = "spacemit,k3-tsensor";
+        reg = <0xd4018000 0x100>;
+        interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&syscon_apbc CLK_APBC_TSEN>,
+                 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+        clock-names = "core", "bus";
+        resets = <&syscon_apbc RESET_APBC_TSEN>;
+        nvmem-cells = <&soc_rtemp_trim>, <&soc_rtemp_trim1>;
+        nvmem-cell-names = "soc_rtemp_trim", "soc_rtemp_trim1";
+        #thermal-sensor-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index e0af83ecee37..b852a90873a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26531,6 +26531,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
 F:	drivers/nvmem/spacemit-k3-efuse.c
 
+SPACEMIT K3 THERMAL DRIVER
+M:	Jiayu Du <duge1256@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
+
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
 L:	linux-riscv@lists.infradead.org
-- 
2.43.0

