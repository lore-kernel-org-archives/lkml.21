Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394216;
	b=D7gfsNs3MMNPcqs4sMijPZasfqP8+mbEDFSY3ERfUIJTuQDA60sDdm/lvKKtO9y22NcQ
	 yDZjzEoIYhlqBfTbyjHvuJQYwgr+U2aTavV/gBtwkBwaNLLcLmGkUOEHWzrfNXH7jHJpb
	 o0NkcTg1BFPAQ8+c4EbfVgyfgQUIRj+RTQdF5aKx0utJZiESIX3zC0JcT5EZKfMfFOIgI
	 +X1qAf3i2hOxvVJ/L2Ca9yKl6zHUXH7vYyIq9zvi+Vh3neTw43+uw5sRNVXddpDOvJAWX
	 WbLsGNbT/A0taBhte45B1SWVa2IgQSJM0gHQuZW/PxXzEWc4eiA1/ZNSJ9XYzwse8Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a6/l4B6rn6cIQ4IojHQMgCpoYNWxYb3PcQy6WckYsUg=;
	b=VXiR42lE9xPZFIxkMxr4/KYR/jSKEn8v3B0eG5v1czlx1qW+8ICjsDgS8RkqEy27cWw9
	 LNbrHqbHZkV5/tiA1JlYXJA/mRH7gz+QosskNl1Vo0fNwFzxbldaz5AZXtOW93vjfFh9K
	 HMr8JsM2MS7rCU6/D0pp4M654XSatSAiwrpslyTkQ5eUEeMVOMCWP6ta1rjcQfUdNI5CX
	 a6eIJkKU+FfU7jsaHj3BrWpSYU0dyrNISby+c+aSYyeBfi4pbNYI+2NSvI6eGWIHORrNd
	 eps5bd09Z4CCgwx8fgWRyqWbGAL/1YMQ1RJHWLzw3iHBXVAvPv7Q/vd/kSAvPk7VlhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8BvBQrX;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1A2606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA1A2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8BvBQrX
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so587464b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394215; x=1796999015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6/l4B6rn6cIQ4IojHQMgCpoYNWxYb3PcQy6WckYsUg=;
        b=u8BvBQrXcoMurie3hZw/QI3aOLnDZBWdQqPmcJtKA92i3n67JStccnr9zETCJfiLF9
         03Dkk6L5udp9935/s6Q3JXxY2StkGrRcEz5nGj3YZ9KL5QTAoUe+/uo3RydlRmKeZKlp
         6QH2WBIy+yfJSvXo6WjIMxy0WAtUqJkTM1/BVHrg23nchZ1vmRTel6CwNvf3O78Hy7aq
         eFyk1o9qUN08P5z/5SiMaHhe/os6vMzlCCAOxcAx77nKqaAisMv4az72FGcQHHJN6ZoM
         9NCTv4i6IVxobxtqfFzkiTVpPnpaLrh4Ldxc7vJFbggBYqP2JID8yt1C9TuTNpscWq1H
         dPOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394215; x=1796999015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6/l4B6rn6cIQ4IojHQMgCpoYNWxYb3PcQy6WckYsUg=;
        b=jpKZIdugYd8E0rz9vYeWqy5DpvXORarUqpqzRSS1SD4w5ZR89WPo2xg63yoy0J/8tH
         jUpF2Ao02hzOJPTuXGpfZl49cacN3AqaGwN8y0yXnH2v8flaDOI4+YXSMIuPDihzvFvG
         luWwsfgNmVR3GZn9snECYD8Mu/PR1dM3Yh0zGreZkW8XD3/wXjYL4Ss3rReAz7cQG2yJ
         ciU1vwuF7lTBpS4kmYGavFFc8BOcdFyVgznOoRme9IUpePomz/fpOD3AdBVI0X0HZw+k
         h2AEZIgoxvyCoGMPkcsP90JsyePMLiDyRd1tMjGMkWMw984GP31Z9Sonrm6QQ24Lw0QB
         AJmg==
X-Forwarded-Encrypted: i=1; AL+hErE6BCgErrb8LXgz/30+YC9u5de2Ie8267R9WQ4jprVEWYBVp1u/UdeGeC+vYJoD6lfAcGtT9kfAyt1cLdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNvQvGf5T0GdRg7Vd7QdDLBAyCCQI0kVG4MjrTbTiyXdp/WH51
	jRXlK639oLA/+zFqwvS9WkQ15WXTszAUSTYaDSD7IBhhHC+nlk+thuNv
X-Gm-Gg: AZFdTZc+GW/gcb8VXxmuFq+ekJv315zhz93F2FWBXPNly8PGRxyruR+GQgL+06QIrZY
	xGdBsv7MKk/H+130iZmGUXHAM7o5QDXbv2wM+KCrT7wnh5tqxV+i3lDogQAr9vJSEZ2dUds23k6
	Ix4JxBBUeI9xyVV2rdajoByzXRn2JDe/+L1Oe/61LqvtSF9TXTUpgwBMlMIV4S7o4Am+kgqRm1O
	4kzU4y9IbG4YUtT4S2KfPCRoZToN3CHd4BZALFSdoWSgJNu7snZpLMXVaKIMfvllRSQu/Y4d+Jf
	aMQNC1aEnt02lm2/g8Bqhw7g3+lhnRbhBJlAtfhZKC5LxPVUg1ZT/bI+ags0fN0cHWpEXjMou8z
	V946BpHEeSO0VTkpmZXpES/RCxquhOJMWgVCpGMSi7x8Rqg1UXK4nP7R4OgJgHMLoIdp9GFC6qJ
	vmw1wxQEx2nXyUzi7ysnks+4bQyAD7boyXdBFJwzVSGYtVFq5mWsuDprMPKfrF1MpiBft3+UkCv
	MH4hFJehHn7zvJT5ir2nWEmFSGV1VFvW/O5v5bKM8qfJLHgWXhzMRsP3j2oZmxakQvtNVGiwsso
	xJXj/iXmxIALfutLl/VcKa0kW74RXStArO6D0RG/0NKq6J1z+vmH
X-Received: by 2002:a17:90b:528a:b0:3b5:a3:4439 with SMTP id 98e67ed59e1d1-3b5e0604fd2mr1879034a91.26.1796394214872;
        Fri, 04 Dec 2026 06:23:34 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeb6e33sm1698969a91.3.2026.12.04.06.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:34 -0800 (PST)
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
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	ipedrosa@redhat.com,
	aurelien@aurel32.net,
	srini@kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature sensor
Date: Fri,  4 Dec 2026 22:23:10 +0800
Message-ID: <20261204142313.137015-2-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142313.137015-1-duge1256@gmail.com>
References: <20261204142313.137015-1-duge1256@gmail.com>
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
 .../bindings/thermal/spacemit,k3-tsensor.yaml | 82 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 87 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml

diff --git a/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
new file mode 100644
index 000000000000..9eb72512bdd6
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
@@ -0,0 +1,82 @@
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
+  interrupts:
+    maxItems: 1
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
+  - clocks
+  - clock-names
+  - interrupts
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
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+
+    thermal@d4018000 {
+        compatible = "spacemit,k3-tsensor";
+        reg = <0xd4018000 0x100>;
+        clocks = <&syscon_apbc CLK_APBC_TSEN>,
+                 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+        clock-names = "core", "bus";
+        interrupts = <61>;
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

