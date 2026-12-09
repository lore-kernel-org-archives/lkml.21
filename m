Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812836;
	b=IC7KfZ9rfRU+iXaLvS1bZwf88CS+1B4XOkbJJkQ52jpHq9deAs2YrRwXEBD6nEluYnZp
	 qUJJup3bFURWelYXRgf2BGxkDJAskfz9o/x8hNQZQclJ6AeqeqSe85TCHYITNgbjPkRjp
	 D2iSEkf+u6goJHW9Nz9DdUYsZ+JGGcFX9jumnmaC7DUp3ykJmrpon6nqyK2Im5ODITe1Y
	 11lirL8yCZFuLQ5cxjSwJy+e0vk6RxTp+tgkSZzQ8Oini6XqMwnL+4KGk7eCSX+8Wb3di
	 mwtQp+8PVxvKAUz/R8UlAQ6JEc8/KGss7z1RBge2qIV7Al6dYVA1KcNT5PEHfC7/SHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ye/1lxo8ap271nq8PZRvNpWap3J2zTr40lhY9WPhxCs=;
	b=uH1Pmv4LrpeCuuqFFji4FLc2Wt6s08AzPvnXaV0LRnYnrtvSItYdipG5pEpXjtj/UHa5
	 RlLXIloMpoW0qyAUn5mP32s9Xgm9VUdiCSG7shdzCnNyOh5P2RfKUgkgjlZqomfyrklz2
	 2VXSpxHm/aRLrdT/ttAyuVSBlNtwl3rY8sA5ZPok8c67lxuvKeAnDdc8HICJtnNqieFRx
	 oy1dbgMvK7PBPXNOWvSTdmm1YVLK7e8Xn4v52i8aRqI6A6wtdpU1Zbwix+vHnPpHL61Ug
	 7qkCZ96TR+K8/1u8hiPAhFwDmAWxeVK71G1F2hCZNqbmt83DwT+gZfSjJOnGYzxP7WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=UjaVwxuG;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A67606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A67606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=UjaVwxuG
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so401670b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796812836; x=1797417636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ye/1lxo8ap271nq8PZRvNpWap3J2zTr40lhY9WPhxCs=;
        b=UjaVwxuG/32TubnEgS+vC910qFA3HO5PTcBZjLkROjBbfZQC9Ljc0ksf2f6j9pLBgi
         qoCzFY4e7mt41YO8KmyyTHNAXUuv2uBv5Yn7HFo9bz4SGlYaVO/CzP27sJp0dLz4BfiS
         tRJL8qWOglLawQ/GyXlP5dwhiI3hmTCVlQgt91zcrvaE9rXT28+ig18mHhLa443MuMS1
         p6ozPNPP2qOOgoDz0AFMYmbkTK6HSzxx38lFCk15y/WrG8D94Oy0cSpGmlB365Wq+Qfi
         yL7rH/IPHfDzX4ryfHa3Gui1DX9Tk+ahOmV5ZGzlZsD4el/0uC0INqdMuLAm3KXBIf7P
         Y4ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812836; x=1797417636;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ye/1lxo8ap271nq8PZRvNpWap3J2zTr40lhY9WPhxCs=;
        b=zPwAa2giEdP2CRypIOWNXPUIvxtKnLMLkw9q784oiq4UjHE5xJfZOHNXvlyQ5MzwR/
         du8NAoFdwDOkR6OiAKmKEtDkIvNpmlQwFoa8+y7bOM1TZHXJpRjojNdCT/wtyzqwVXWa
         5kAKpH1gnuNQU8gaPVe0eRC006Zd4U5C3IT0ZKNH+KRXaeHS2DcVJsqiKpg0k1iq3ilq
         cGpbEUAUhIOJlUHZa4cyUDBnRxam0XGzZyPRjhpSI/Y9yX5Y8IIoMwfgRGPMiWQwxOc8
         c+N49GEvCz+j7S58HdjuJ1L+1tglUHDdOzxHK0N62ljKOXvZ1MpAiWnnce/+8v02IK8b
         OsCw==
X-Forwarded-Encrypted: i=1; AL+hErEXmy11De4y6uJb48ilPERGc1ioVmu/2NJunbakRpmKoic1j+5ZSESSs4TT9l4j1xwIPha3LpFfgn+ZKmc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCWRscSZPwlFMwTtyJD/XQ2jQ6MNnQywuM4/DnGjFaL8wPjghA
	HkHTboVd5d8On2sVkPRzY1D9GERAMrLw65g2BQnITG+aa+pCgi6bSy/DZ02IvAJIQ6Q=
X-Gm-Gg: AZFdTZfotG0PwS6+qxi1EqjPmosY4QcIW4EJWjKGyXK/EB4LqRVAAtzy6hlRgJ743jP
	ZboEe9cH9zwBDwJzDY6rciSAlMdeqXaoD3+7IMuTN31nZIahR8tIs8NDuf2vKbqKlTNlUv1rOtD
	AHaoFa5X5ZsWikrOg1GVmIBKCIlakV7dunci/dxTcV1kyxOw+O+9Gba+0ZGjFsiPOXPGGkpBqNd
	l1y7n8Dx5geWrakAsEVJKPfAaUqNWxJlqlKioZk25mTZDEDxyrn83bYGxILgoJiFrOj9pL3McQR
	X93GTvv04T6k3ZDcrFct8mockEshetUJK0DhEeXlbhZ+laMfZeubdZK4V0UuxoCELinV+1nLen7
	bO9HmQldcMR1gnKj85ZhNL+AkUJmkTHQ9ei2Y0Ne+XHFA25PvkkSgeJzQmMBUpKPZ9HvFW8KiY9
	SQKOGt9Laz81M/Ebe/5Co6KxrPpDomgzCCcm0pEti3HPszsCilBae4eZJJRKj1WRIpp8LzXEVGy
	gNOHUAditY8KeIvRIg/qtyZMRHolLqvwOGBMAQk7R/4xHKcq6q1XuHxztRanBPszzB2haMqz8Zm
	q7dJHEuiNeHhgF1v623UzzV6628=
X-Received: by 2002:a05:6a00:92a6:b0:8e0:5374:19a8 with SMTP id d2e1a72fcca58-8e4ff0fa9efmr2871446b3a.9.1796812835773;
        Wed, 09 Dec 2026 02:40:35 -0800 (PST)
Received: from localhost ([136.226.240.181])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc378a16sm1395339b3a.39.2026.12.09.02.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:40:35 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	samuel.holland@sifive.com,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	peter.lin@sifive.com,
	jim.shu@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	robin.randhawa@sifive.com,
	raymond.mao@riscstar.com,
	anup@brainfault.org
Subject: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard Checker
Date: Wed,  9 Dec 2026 18:40:31 +0800
Message-Id: <20261209104031.190581-1-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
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

Add binding for the SiFive wgChecker, a programmable access controller
integrated in the interconnect fabric of RISC-V Worlds-capable SoCs.

At this initial stage, the binding is designed for M-mode firmware
to configure wgChecker partitions during platform initialization.
Linux typically runs as an untrusted World and does not require a
wgChecker driver; instead, it operates within the constraints enforced
by firmware-configured partitions.

wgChecker acts as an access-controllers provider, with consumers
(protected devices) referencing it via the standard access-controllers
phandle to declare their access requirements.

Link: https://github.com/riscvarchive/security/blob/main/papers/worldguard%20proposal.pdf
Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
Note: This patch is split from the RISC-V Worlds and SiFive WorldGuard DT
bindings series v3 [1]. It is submitted separately so that the pending
RV-Worlds ISA DT bindings do not block the review and integration of this
SiFive wgChecker binding.

[1] https://lore.kernel.org/linux-devicetree/20260812122131.1534906-1-peter.lin@sifive.com/
---
 .../access-controllers/sifive,wgchecker2.yaml | 178 ++++++++++++++++++
 1 file changed, 178 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml

diff --git a/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml b/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
new file mode 100644
index 000000000000..a43dc737bfeb
--- /dev/null
+++ b/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
@@ -0,0 +1,178 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (C) 2026 SiFive, Inc.
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/access-controllers/sifive,wgchecker2.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SiFive WorldGuard Checker
+
+maintainers:
+  - Yu-Chien Peter Lin <peter.lin@sifive.com>
+
+description: |
+  The RISC-V Worlds ISA extension defines World IDs (WIDs) as architectural
+  identifiers that tag each system transaction with its originating context.
+  System integrators assign WIDs to execution contexts such as privilege
+  modes, trusted execution environments, or other isolation boundaries.
+
+  The SiFive WorldGuard Checker is a hardware firewall positioned in the
+  system interconnect fabric. It supports up to 32 WIDs and inspects every
+  transaction, evaluating the WID against access control policies encoded
+  in checker slots for each protected resource. Transactions from
+  unauthorized WIDs are blocked and reported as bus errors, interrupts, or
+  both.
+
+  This enables spatial partitioning of memory regions and memory-mapped
+  devices across execution contexts. Different address ranges can enforce
+  distinct policies, allowing isolated workloads to coexist with
+  hardware-enforced protection.
+
+  The wgChecker acts as an access-controller provider as defined in the
+  access-controllers framework. Protected devices are consumers that
+  declare their access policy via the access-controllers property.
+
+allOf:
+  - $ref: /schemas/access-controllers/access-controllers.yaml#
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - qemu,wgchecker2
+      - const: sifive,wgchecker2
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+    description:
+      Interrupt line asserted when a WID access violation is detected and
+      interrupt reporting is enabled in the slot configuration (IR or IW
+      bits set).
+
+  "#access-controller-cells":
+    const: 1
+    description:
+      Specifies the partition identifier to reference a partition child
+      node that defines the access control region, WID permissions, and
+      access failure configuration. The special ID 0xFFFFFFFF indicates
+      that the consumer is not associated with any partition. No partition
+      applies to it and no access is granted.
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+patternProperties:
+  "^partition@[0-9a-f]+$":
+    type: object
+    additionalProperties: false
+
+    properties:
+      reg:
+        maximum: 0xFFFFFFFE
+        description:
+          Partition identifier. Must be unique within the wgChecker node.
+          The value 0xFFFFFFFF is reserved and must not be used.
+
+      sifive,wg-region:
+        $ref: /schemas/types.yaml#/definitions/uint32-array
+        description:
+          Protected memory region encoded as a base address and size.
+        items:
+          - description: Upper 32 bits of the base address
+          - description: Lower 32 bits of the base address
+          - description: Upper 32 bits of the region size
+          - description: Lower 32 bits of the region size
+
+      sifive,slot-permissions:
+        $ref: /schemas/types.yaml#/definitions/uint64
+        description: |
+          64-bit WID permission bitmap. Each WID N uses two consecutive bits:
+            - bit[2*N]  : Read  permission for WID N
+            - bit[2*N+1]: Write permission for WID N
+          Set bits grant access.
+
+      sifive,slot-config:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 0x1F
+        description: |
+          Access failure configuration flags for this slot:
+            bit[0] (ER): report read  violations as bus errors
+            bit[1] (EW): report write violations as bus errors
+            bit[2] (IR): report read  violations via interrupt
+            bit[3] (IW): report write violations via interrupt
+            bit[4] (L) : lock this slot against further modification
+          Bits[5:31] are reserved and must be zero.
+
+    required:
+      - reg
+      - sifive,wg-region
+      - sifive,slot-permissions
+      - sifive,slot-config
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+  - "#access-controller-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    // Example 1: Peripheral device protection
+
+    access-controller@c1000 {
+        compatible = "qemu,wgchecker2", "sifive,wgchecker2";
+        reg = <0xc1000 0x1000>;
+        #access-controller-cells = <1>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+        interrupts = <80 4>;
+
+        partition@0 {
+            reg = <0>;
+            sifive,wg-region = <0x0 0x000c0000 0x0 0x00001000>;
+            sifive,slot-permissions = <0x0 0x000000c3>;
+            sifive,slot-config = <0x0f>;
+        };
+    };
+
+  - |
+    // Example 2: DRAM partitioning with multiple regions
+
+    access-controller@40000000 {
+        compatible = "qemu,wgchecker2", "sifive,wgchecker2";
+        reg = <0x40000000 0x1000>;
+        #access-controller-cells = <1>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+        interrupts = <82 4>;
+
+        partition@0 {
+            reg = <0>;
+            sifive,wg-region = <0x0 0x80000000 0x0 0x40000000>;
+            sifive,slot-permissions = <0x0 0x000000cf>;
+            sifive,slot-config = <0x0f>;
+        };
+
+        partition@1 {
+            reg = <1>;
+            sifive,wg-region = <0x0 0xc0000000 0x0 0x01000000>;
+            sifive,slot-permissions = <0x0 0x000000cc>;
+            sifive,slot-config = <0x0f>;
+        };
+
+        partition@2 {
+            reg = <2>;
+            sifive,wg-region = <0x0 0xc1000000 0x0 0x3f000000>;
+            sifive,slot-permissions = <0x0 0x000000cf>;
+            sifive,slot-config = <0x0f>;
+        };
+    };
-- 
2.43.7

