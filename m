Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233816;
	b=5SmiIP0PMdBflWFqrOmK7wjgeYt2pQGN7SC7ytIRTU9W94JeUPPWBtIUKDm+rvWjm0Ew
	 hmM+CzPRkIpqmz/D7hkaSxlPtDA/6+m/B4jU2l6VNCCjM7Gkm5Mvph3Q1gt9YyKN1r93z
	 fBC/j3IHlAY77Q1UboNF0uRkmSDONwZ2hkUmna6ZDZJ6+2YLALtxt5eiacroL0KBXAF0R
	 UxKbB9LhK9ecbt8cxe06H4Ax9po9aw6Z6Uy5P+wVHukoIQUFmaqVpFa2sJulLWsbjl/yH
	 bhFIDDebPmQHKrWDZWZJAYoSsXX6QE0eE708hk9lg8rgwpDk/IX9EXyrwgn6l50caIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233816;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=omQO9gNxlw2m9+ZXCaX+TDunoxQl6zSicQ8VDEqVOYY=;
	b=UOPpXd5WnBsRjP7cHwYA2XF7yKbvCK5jtjVHGGNeHY6Q/avpZvVW8pF8vo4PbnAnBT4/
	 BBrEbXlyqVrtuMx+06MlXozKE6HsNruh7yx5iTWEuMAnSS0P90MYh1l/REuVHfZ0f6SfA
	 x1rY87rR1a373YH2bGPiTXcgxmPKUgQY8G/20xWHLnQUrVAFk5Y1RYtM1fCNG054WfIM2
	 cr2RUwE6RkIgz7MUeMy243rjh3ehp4dHmSZA5g6wbjWtrpOeFbsPPV106qW1PsdAZm9jl
	 D3Ozy7NcmsnKGUmwdQecREt8ACY151dcGDOynU3wG9CZC06Ww7osHuiVJj/3C/wp9/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.120
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2120.outbound.protection.partner.outlook.cn [139.219.17.120])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E264E606A31D;
	Mon, 14 Dec 2026 07:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E264E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=C1DyC9nkf+bv7Eed11G+KLL38d0Fr03mP2MVKxDrdxe/9nk0fCyDOJg4DbuC27whaZyiY7YNjd69VoS6n1rJcvAbxkO+HlSvJsy1Dh2gwJTgiFNRrLOEFCSnljLEoWiGs+0YPzZs276F+B8NvDtCzkkNcrSPCX25Xsm06oZ0phAMUcKrpsNxomvi4YlxzbOo/IWlnTFWdh6dGoxg6n0FmrlJMjI5YrUoem5uWhfdOuRIFRLazm98gpIZi4QruTICtqKCgdCcqDwi/Rf5PNbIaW9M/K2HQr8KdzGkg9YF+nY3LS5jjb5E4oJuPyJdJ6t/3O4Ue4mecd8g1BcNmw+Ojg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=omQO9gNxlw2m9+ZXCaX+TDunoxQl6zSicQ8VDEqVOYY=;
 b=LM2T77BJdUvacvM6opVM9ptXbzj/dd6WtzV0O0OTugnMALztzNKXObm0LWBodAM8yJWlvwkFUUlHdTYi3xQNrlh8yZB55wXqE/BFAhEDSkcwn+uzqNIPMGXT7Jjltl5X1DWEaE/Nguq5v0pJYeU2H6Um6dkd5unhCER7OCMm0VlApObc4oMVS+WubyL1jnemkZFx0WslpvEAhCqdj4fR/LVIKwGm0DSYLJvHT8pI1FGsIVFGyeZ2tBmR2q9zfcfMDOnT7UBTttSsAUP24b1Ct1KmZ31bvsWuoIoLUnS66cBOa16s9fW4B9TmhXFN8N6Q+N5+iw8JhvXVaeHmLvYlSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0484.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:10::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 07:36:37 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0688.013; Mon, 14 Dec 2026 07:36:37 +0000
From: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-edac@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
Subject: [PATCH v2 1/2] dt-bindings: edac: Add RISC-V RERI error bank
Date: Mon, 14 Dec 2026 15:36:28 +0800
Message-Id: <20261214073629.3042-2-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214073629.3042-1-lianfeng.ouyang@starfivetech.com>
References: <20261214073629.3042-1-lianfeng.ouyang@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SH0PR01CA0021.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:5::33) To BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_|BJSPR01MB0484:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e3ba999-fecb-4e82-0686-08df59b4fc90
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|52116014|376014|22082099003|18002099003|38350700014|10067099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261102123227099003|261028144727099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	UPOTlsMF15xzfKJ0xeGH2e0k3OFOO768X889tWVvCC8QLlyKdqk+E8+qKwu27uipNb/Q000g/0i7HtyI49VIMmYj3XncUT9zcv0nICxGyg8fJ3gD6GC1r1mGSONUjGC8h1fdh9vlVFsvW/Z8vULsCMkDyGHFbbm2jz+Rm9dzDqm53FmBhmHvHX7OQWK3T8WJONolur2LeKslUu1xFdDBNsn+VOA627Wpfcl+y0FJ4I8ShiSQCnBxGxNKiBKs71+p6fuB6O4rHvJrd6AVzO1zN5OCChAPD47oOnHF2LBSrPVIaB3TKUzO0+8ehc/jiHAlSQqiIuJyeCJsigYnM7ATyXTXGYt0Eaz9x0xmcYMYdiZfh+kcK3n8ifzY3atqok8K4QsHcRz/S+AR8TL+YcjU7ps34ahGdHlOWG4eivKCc8VA57BVUCelSAq8Z5LK3eOSh4hwSrYPPd8EKuoZ7WCyffAL7V6X5k+SF0vp5rH7VBFw0ENPcFplDJdC8YDrdi5cAA0re0Bzyv1Q9oeuS/cWxhL0kPG6UAeXdClmQe++fC48klUh8MTzlJKih8cxZ8oN
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261102123227099003)(261028144727099003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SmvZ2RCoQUY0Cl/baZgcCtS9ydvYs7RyTno2zmZaTlyq+b9iIpgGUh2CChet?=
 =?us-ascii?Q?XhIqWiJTRuOP6waQbHEqwd5J3tdMRhPjIJxNQYNYHKn7cxanCZ1O8rf0RXL1?=
 =?us-ascii?Q?U6VvB2X+1V8mNpS4HifRjb9cM7Vt8PdJ69S7A6+nSTaaSaAhg+KBI/n0PQQA?=
 =?us-ascii?Q?4hd/d0Wz+vNS241qDUAdF5+KTrucsDhAO0lfgk2HKtUwegwsMAfan5UuznVx?=
 =?us-ascii?Q?c0Ypfqtitr0eV9HCuMNodvoKvMmBPIrp2b5pwbRcNmSq1lY/mTVkePiuYnKd?=
 =?us-ascii?Q?Po9cimhPyBPSAXvEu7N6/N56UDNBbFtTvvaq5vTmXX6CTHHt4d9DJd7wlWB7?=
 =?us-ascii?Q?aN7LCqc+adxcc8ap3l+OXoEz9ymzhMyvKVHxqaVWlEFr2+qrLRL5fQ+ex7LU?=
 =?us-ascii?Q?22uuznowFzxdC4PZgop/nvnIqwawyjeO+bwuwoXZ/6z6sQNtPJ4OT5DQ+0q2?=
 =?us-ascii?Q?tP5REOZVeVbPkNNZ7xzeraj2crtn6hcx9n8nTTJxDTXmilmrMCfG3OTTcuAR?=
 =?us-ascii?Q?B083d1LPzqNT9Kx/nVEWehpwfEfYI6YehI0SFzH55WC7C5TxO6zPD+JNqJaK?=
 =?us-ascii?Q?cWU5ZBg4TwgRYef0TCZcD9cPZesZu/RGQUfseWbdaBfLo0W9fhmwKxYxdeNZ?=
 =?us-ascii?Q?1dnG1LS4j+lJbzoe82GmxMM8diaCihoVOliptfdoI3Rhct3U54SVKq1ThIzz?=
 =?us-ascii?Q?TLNFD4XLnIrXfvtJ882JCS1Ot67LmJnVi7bkgJY42HD4xuy3pUY/ROq9aRBK?=
 =?us-ascii?Q?ZpAoPD42XwPe4XTeQ7AOADrcy6Z9X15lZ9bkj1H1BXOn8RdeX3kQ/hR10AzA?=
 =?us-ascii?Q?pepQzgr2F1nrdA3dX/RvwBwv4+6KZACCwYeGUcGb4NP2tBIHV3KUXf6Yw1An?=
 =?us-ascii?Q?l2D/SsUnNJdPj57qyifM5yTlTZNZzBx5zFXZ94nXS9/w4MnM28mVjvLDuOkT?=
 =?us-ascii?Q?dxK2RceODpejRVV5yV6JNjqJv0mZgAovJu7ctBVpMT4mHOIBq0dRQOno9t45?=
 =?us-ascii?Q?tf18h+Qkij5y5mCbpgxzrB3gabFMVz0c5xHw1iqC+PvwGC+A8e3m4j6sTmXG?=
 =?us-ascii?Q?F6RxmXbjE4QTpOn1riIVCimdVowoXBzXnN4EM457vkL6aIRyTgqdvZblDaEC?=
 =?us-ascii?Q?0rdyXi8/nw1ooJSrKlqSba+MGa5ZwO3yA5dOA/MErW6bAJwkGk713w9axiy0?=
 =?us-ascii?Q?O21l1jfsncM4aq56+rBCQz2tr9A0ho5cYwFsDYWn904RrBob7kCMkQqFyJoA?=
 =?us-ascii?Q?liQrM0Sw1D71oTpk5ONHjMrhwZ9x4TtcTygwa7dhSzvgmaidEk0fm9FhZMR4?=
 =?us-ascii?Q?KbHQE/zmVkLWlExzuh1gSjrHwrBHqiWjPBk4dpX7lERwyA51d4IvTPRIJVVz?=
 =?us-ascii?Q?q7x/00JacvyA6ZQXm5RzyIiYlCEPROTpR24FL59IiPpDkijttUrcZtOF9VcR?=
 =?us-ascii?Q?A0i00i7aMKBODpEpfywZYj8N4g3TvCzaftYygKC8WIPTcBM3WvvVM684TDZM?=
 =?us-ascii?Q?K3D926aYGM3xxv7LIh6SO07nQKwbBQ4Yj1n7n67vb1q1jTneEod46GzS0+bx?=
 =?us-ascii?Q?BsqHwZW2N9cE2Nb5KXnb7cADVfeVCx9oIU4NQGz2xYZoYNUeZvAnFldYik29?=
 =?us-ascii?Q?3qaEpf1BKvU4htfYD9DG1CEB+apeq+dcULgUQGQigTjGT4bubuVakmk4XBVD?=
 =?us-ascii?Q?CFy8oDyzHQYQhX9G27IeSsf6bZncvD9U/jXBEgZVX0d8EvgkSUhaMYEr/WDD?=
 =?us-ascii?Q?enTWAsgAElo/mjNMT0HTBhiPxh6QweKODynJ2xab75fPyGkrBW9e?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e3ba999-fecb-4e82-0686-08df59b4fc90
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:36:37.6988
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tcyVUq8HVX7eHf9EzqC7FWV8oygkK+nD/lG55e3xSGlzmeqnzf0/HYNJQsyzstzY2a6HAy8Or/ySK80b/peN4gkbQy8hOgj6Q2wy6hZuLdOxzEnBxT4ENyG2bjmRKjex
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0484

From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

Add a binding for the error banks that implement the RISC-V RAS
Error-record Register Interface (RERI). An error bank logs the errors
detected by a hardware component in its error records, and signals them
with a high-priority and a low-priority RAS signal. Each error source of
the component is wired to one error record of the bank.

The RERI registers do not tell which error source a record belongs to.
Describe the component with the standard "label" property and the error
sources with "riscv,record-names", one name per record, so that an error
can be attributed to the hardware that reported it.

The first user is the StarFive JHB100 SoC, which collects the SRAM ECC
and datapath parity errors of its partitions in RERI error banks. Its
error banks are clocked and reset by the Peripheral-1 clock and reset
generator. They do not record errors while the clock is gated or the
reset is asserted, and asserting the reset clears the error records.

Signed-off-by: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

---
Changes in v2:
- Make it a common binding for RERI error banks: rename it to
  riscv,reri.yaml, add the "riscv,reri" fallback compatible and rename
  "starfive,record-names" to "riscv,record-names" (Drew)
- Add the clocks and resets properties, required for the JHB100
  (Sashiko)
---
 .../devicetree/bindings/edac/riscv,reri.yaml  | 96 +++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/edac/riscv,reri.yaml

diff --git a/Documentation/devicetree/bindings/edac/riscv,reri.yaml b/Documentation/devicetree/bindings/edac/riscv,reri.yaml
new file mode 100644
index 000000000000..b590fe50882b
--- /dev/null
+++ b/Documentation/devicetree/bindings/edac/riscv,reri.yaml
@@ -0,0 +1,96 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/edac/riscv,reri.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: RISC-V RAS Error-record Register Interface (RERI) Error Bank
+
+maintainers:
+  - Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
+
+description: |
+  An error bank that implements the RISC-V RAS Error-record Register
+  Interface (RERI) logs the errors detected by a hardware component in its
+  error records. Each error source of the component is wired to one error
+  record of the bank. The bank signals the errors with a high-priority and a
+  low-priority RAS signal.
+
+  Visit https://github.com/riscv-non-isa/riscv-ras-eri for more details.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - starfive,jhb100-reri
+      - const: riscv,reri
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: High-priority RAS signal
+      - description: Low-priority RAS signal
+
+  interrupt-names:
+    items:
+      - const: hp
+      - const: lp
+
+  label:
+    description: Name of the hardware component the error bank belongs to.
+
+  riscv,record-names:
+    $ref: /schemas/types.yaml#/definitions/string-array
+    minItems: 1
+    maxItems: 63
+    description:
+      Names of the error sources that are wired to the error records, one
+      for each error record the bank implements, starting with record 0.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - label
+  - riscv,record-names
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: starfive,jhb100-reri
+    then:
+      required:
+        - clocks
+        - resets
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/starfive,jhb100-crg.h>
+    #include <dt-bindings/reset/starfive,jhb100-crg.h>
+
+    reri@130e0000 {
+        compatible = "starfive,jhb100-reri", "riscv,reri";
+        reg = <0x130e0000 0x1000>;
+        clocks = <&per1crg JHB100_PER1CLK_MAIN_ICG_EN_RAS>;
+        resets = <&per1crg JHB100_PER1RST_MAIN_RSTN_PERIPH1_RAS>;
+        interrupts-extended = <&plic 79>, <&intc 0>;
+        interrupt-names = "hp", "lp";
+        label = "DDRSS";
+        riscv,record-names = "Port 0 Read SRAM ECC",
+                             "Port 1 Read SRAM ECC",
+                             "Port 2 Read SRAM ECC",
+                             "Port 3 Read SRAM ECC";
+    };
-- 
2.43.0

