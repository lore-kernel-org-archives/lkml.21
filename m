Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045210;
	b=qTnhndYYUWyZDZATFwnOEe7bDaGp2lmfRgJ25KTmeWukzHS8cIV0ZQ7Emh2VHtxu4Dhu
	 YWIKYXUfCewhlQn6Z8YyZAvqgsnVDMdz//2hOw0UlR2L/MPBvRd2flhs22/e7YmZ6YQfN
	 rCC5BuiCvTKgHBrbkBOR7boIsrm37BymZA+QySQpw7xx1FPc3zyvu0mOVE0Th6ZZtfOH0
	 dOlU/SyZbZCwzkvE9zUDNMmUcAPpbuyaq485aiZsmyePJcJM0zTw2FlShpNtog1zM87Zh
	 xZ9c1Lz9UrOBT6NaJN/97V6ImtF5uevNfS5qvZ55xDZu9+t0F0SNLzKF/IdV75OpeQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045210;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XkGIcc4dh8CEMrbkjM/HVEuUrEfoxDf55ad5/HTwMcE=;
	b=aQrhMXohz5Sr0SQOcMTy4IO3uppHIU9cXdX8M7l2wdnBn7FiMXUCiSjsHpMMVQTnCTMJ
	 wJI5i+FRdybDMPm9CwzC4Urm4S11xoxYowKxXab0lPX4LtjpZf5RCGuQnDmqW9APwRxWs
	 3wlaJuVZA/JuXI3GYjDjnxu7NwHXFslJA6UxQFAkh8e9Ojk0le6S/hODAhPtUMh0Uf/2L
	 7m9lZrWAlc4OKacUQAsgUFRUVSrm0c536TYrTLxWrXf+Cs7tzN7KpZgPTzYbQwARsmAMU
	 ioGMSVkOYXGu3edp4CaT+ksHFNVDTK00hEQK7C7MKqFd1zn8rp+cQ5fEdTPzPkJjdBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USDaEZ7h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0339E606A6A9;
	Sat, 12 Dec 2026 03:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USDaEZ7h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 339AD1F01572;
	Sat, 12 Dec 2026 03:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797045209;
	bh=XkGIcc4dh8CEMrbkjM/HVEuUrEfoxDf55ad5/HTwMcE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=USDaEZ7h3ZZiFd58N+sasYdHY2thbSGNtS3JmUQJa28iXZrhW92CigcunPUflokRw
	 nbCXQXHeHWYszGavRk0j1zoemSVXcmd2Ykn67oXYCB8YVkOzRbIqlQpflYEfLSrQbJ
	 VvE5A1hehCT6F7S7rBozPwAHzLJRtyeNDmck0bW8swq50DrCoTPUGdL55hZbLVEdfH
	 Vtdh7QpjcAnlPmPyov34u9D8O401zrPuhRcwwC9pTlodSG3NxcHqYplcLbTU3Jk1kQ
	 92Z4NcT8R5ZXP+S2+5gCtiNOs4gCImSvpJgbLNMN64wyZRv3a84VAvvWPpMkBYACUi
	 +mnLqHGeszgzw==
From: "Drew Fustini (Tenstorrent)" <fustini@kernel.org>
Date: Fri, 11 Dec 2026 19:13:19 -0800
Subject: [PATCH v14 4/5] dt-bindings: cache: Add Tenstorrent Ascalon Shared
 Cache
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
In-Reply-To: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
To: Adrien Ricciardi <aricciardi@baylibre.com>, 
 Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>, 
 Atish Patra <atish.patra@linux.dev>, Babu Moger <babu.moger@amd.com>, 
 Ben Horgan <ben.horgan@arm.com>, Borislav Petkov <bp@alien8.de>, 
 Chen Pei <cp0613@linux.alibaba.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Dave Martin <Dave.Martin@arm.com>, Fenghua Yu <fenghuay@nvidia.com>, 
 Gong Shuai <gong.shuai@sanechips.com.cn>, Gong Shuai <gsh517@gmail.com>, 
 guo.wenjia23@zte.com.cn, James Morse <james.morse@arm.com>, 
 =?utf-8?q?Kornel_Dul=C4=99ba?= <mindal@semihalf.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, liu.qingtao2@zte.com.cn, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
 Peter Newman <peternewman@google.com>, 
 =?utf-8?q?Radim_Kr=C4=8Dm=C3=A1=C5=99?= <radim.krcmar@oss.qualcomm.com>, 
 Reinette Chatre <reinette.chatre@intel.com>, Rob Herring <robh@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Sunil V L <sunilvl@oss.qualcomm.com>, Tony Luck <tony.luck@intel.com>, 
 Weiwei Li <liwei1518@gmail.com>, yunhui cui <cuiyunhui@bytedance.com>, 
 Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>, 
 Drew Fustini <fustini@kernel.org>, Conor Dooley <conor@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, 
 Jonathan Cameron <jic23@kernel.org>, 
 Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>, 
 Zeng Heng <zengheng@picoheart.com>, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, x86@kernel.org, devicetree@vger.kernel.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.16.1-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6361; i=fustini@kernel.org;
 h=from:subject:message-id; bh=JCjLMRy4xmIcW4oJQaqFZXZ0oaDRFZ3z0w/wZaSak78=;
 b=owGbwMvMwCV2+43O4ZsaG3kYT6slMWTL7L72l9fqBd++h58TDeYX1kveXqq7yztk8TQ7vmWBx
 2su20WWd5SyMIhxMciKKbJs+pB3YYlX6NcF819sg5nDygQyhIGLUwAmcm4Zw/+spNKqcMFHD7JD
 87VmRVm/fHLr7POO3MdvetsuFp3LkrvP8D/2aNo3O82aY4v38/toG08L1Q0yXif1geVv/yuNwxz
 iQewA
X-Developer-Key: i=fustini@kernel.org; a=openpgp;
 fpr=1B6F948213EA489734F3997035D5CD577C1E6010

Document the Tenstorrent Ascalon Shared Cache, the L2 cache shared by
harts in an Ascalon cluster. Its register space contains a RISC-V CBQRI
capacity controller, so the cache node carries the registers and lists
riscv,cbqri-capacity-controller after its own compatible.

Describe the properties that CBQRI controllers have in common in
riscv,cbqri.yaml for device bindings to reference. These are the reg
entry named cbqri, riscv,cbqri-rcid and riscv,cbqri-mcid.

Co-developed-by: Adrien Ricciardi <aricciardi@baylibre.com>
Signed-off-by: Adrien Ricciardi <aricciardi@baylibre.com>
Signed-off-by: Drew Fustini (Tenstorrent) <fustini@kernel.org>
---
Dropped the Reviewed-by tags from Conor and Zeng Heng in v14,
since the binding was reworked.
---
 .../cache/tenstorrent,ascalon-shared-cache.yaml    | 76 ++++++++++++++++++++++
 .../devicetree/bindings/riscv/riscv,cbqri.yaml     | 58 +++++++++++++++++
 MAINTAINERS                                        |  2 +
 3 files changed, 136 insertions(+)

diff --git a/Documentation/devicetree/bindings/cache/tenstorrent,ascalon-shared-cache.yaml b/Documentation/devicetree/bindings/cache/tenstorrent,ascalon-shared-cache.yaml
new file mode 100644
index 000000000000..98243ef091ee
--- /dev/null
+++ b/Documentation/devicetree/bindings/cache/tenstorrent,ascalon-shared-cache.yaml
@@ -0,0 +1,76 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/cache/tenstorrent,ascalon-shared-cache.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Tenstorrent Ascalon Shared Cache
+
+maintainers:
+  - Drew Fustini <fustini@kernel.org>
+
+description:
+  The Ascalon Shared Cache is the L2 cache that the Ascalon harts of a
+  Tenstorrent SoC share. Its register space contains a RISC-V CBQRI capacity
+  controller for the cache.
+
+select:
+  properties:
+    compatible:
+      contains:
+        const: tenstorrent,ascalon-shared-cache
+
+  required:
+    - compatible
+
+allOf:
+  - $ref: /schemas/cache-controller.yaml#
+  - $ref: /schemas/riscv/riscv,cbqri.yaml#
+
+properties:
+  compatible:
+    items:
+      - const: tenstorrent,ascalon-shared-cache
+      - const: riscv,cbqri-capacity-controller
+      - const: cache
+
+  reg:
+    items:
+      - description: Control, status and configuration registers
+      - description: CBQRI capacity controller registers
+      - description:
+          All other registers, such as performance counters, debug and error
+          reporting, and the registers of the other cache slices
+
+  reg-names:
+    items:
+      - const: ctrl
+      - const: cbqri
+      - const: misc
+
+  cache-level:
+    const: 2
+
+required:
+  - compatible
+  - reg
+  - cache-level
+  - cache-unified
+  - riscv,cbqri-rcid
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    cache-controller@a21a0000 {
+        compatible = "tenstorrent,ascalon-shared-cache",
+                     "riscv,cbqri-capacity-controller", "cache";
+        reg = <0xa21a0000 0xc0>, <0xa21a00c0 0x30>, <0xa21a00f0 0xff10>;
+        reg-names = "ctrl", "cbqri", "misc";
+        cache-block-size = <64>;
+        cache-level = <2>;
+        cache-sets = <8192>;
+        cache-size = <0xc00000>;
+        cache-unified;
+        riscv,cbqri-rcid = <16>;
+    };
diff --git a/Documentation/devicetree/bindings/riscv/riscv,cbqri.yaml b/Documentation/devicetree/bindings/riscv/riscv,cbqri.yaml
new file mode 100644
index 000000000000..901699425bba
--- /dev/null
+++ b/Documentation/devicetree/bindings/riscv/riscv,cbqri.yaml
@@ -0,0 +1,58 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/riscv/riscv,cbqri.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: RISC-V Capacity and Bandwidth QoS Register Interface (CBQRI) common properties
+
+maintainers:
+  - Drew Fustini <fustini@kernel.org>
+
+description: |
+  The RISC-V CBQRI specification defines capacity-controller and
+  bandwidth-controller register blocks that allocate cache capacity and memory
+  bandwidth to resource-control IDs (RCIDs) and monitor usage per
+  monitoring-counter ID (MCID):
+  https://github.com/riscv-non-isa/riscv-cbqri/blob/main/riscv-cbqri.pdf
+
+  A CBQRI register block is part of the device whose resource it controls,
+  such as a cache controller. The binding of that device references this
+  schema for the properties that are common to CBQRI controllers. A device
+  with a capacity controller lists riscv,cbqri-capacity-controller after its
+  own compatible and names the reg entry of the CBQRI register block "cbqri".
+
+  Allocation and monitoring share one register block, and a controller may
+  implement either or both. A driver discovers which at runtime from the
+  capabilities register, so no property declares monitoring support.
+
+properties:
+  reg: true
+
+  reg-names:
+    description:
+      The entry named "cbqri" is the CBQRI register block.
+    contains:
+      const: cbqri
+
+  riscv,cbqri-rcid:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    minimum: 1
+    maximum: 4096
+    description:
+      The maximum number of RCIDs the controller supports. RCIDs are the
+      resource-control IDs that allocation operations target.
+
+  riscv,cbqri-mcid:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    minimum: 1
+    maximum: 4096
+    description:
+      The maximum number of MCIDs the controller supports. MCIDs are the
+      monitoring-counter IDs that usage-monitoring operations target. Present
+      on controllers that implement monitoring.
+
+required:
+  - reg-names
+
+additionalProperties: true
diff --git a/MAINTAINERS b/MAINTAINERS
index 1ba75a57c77b..f1f65bf15f57 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24137,6 +24137,8 @@ M:	Drew Fustini <fustini@kernel.org>
 R:	yunhui cui <cuiyunhui@bytedance.com>
 L:	linux-riscv@lists.infradead.org
 S:	Supported
+F:	Documentation/devicetree/bindings/cache/tenstorrent,ascalon-shared-cache.yaml
+F:	Documentation/devicetree/bindings/riscv/riscv,cbqri.yaml
 F:	arch/riscv/include/asm/qos.h
 F:	arch/riscv/include/asm/resctrl.h
 F:	arch/riscv/kernel/qos.c

-- 
2.43.0

