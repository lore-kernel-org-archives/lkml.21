Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.99
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796718987;
	b=Y5XJ+z5EMg9ihLzTo3/WFQv8NYWvtyjhA5WEJ7fBB9lBHG/sDukh5ExFNKLdWrdrWxIn
	 oRyz+VJm7VnIQUd1f/YaIr8OPAjLmz9OCVpEX6r78IV0woVnkeCokTSJ5l8W9JkGCDf/g
	 k4zp+sDKgFD6CxUliG1v7oaXU3NoFvpDVQqJ0SAVtD0MXsNv1w7GphmB0U00QD2U8Gp8o
	 mYGI1ZA9jAvkkOGi15V7492AWAvD4ZdOWkTBF8jYWWEgVv4SK0GKdP3MytpgC5FRttMV4
	 wOzbdTsqerr5jnAoYQkh3lHEJ9A/lvI1vF0UEQS5NSlQZWP7YVQxjZ/SbHXfsy4FSsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718987;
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
	bh=iBfeXhTQqO5vZSscmLBL2bnUxG2iTdsO/vqWUK9HpPI=;
	b=5StzYh/1ySOMAtuytjzG9yi56tHVIXsxgou1jJ6F5UckHHJiwBMRWaTWV/iGuPfTCAB/
	 vRmnXjtGGiO2TpnZsbUkKNg6zbzbw3yYzr48lUYXCOf5m7eJ2W4s/XhwyK4UU8KQMNXgZ
	 +tq/hRJS5bFWZgHgIcplElb617ST3b1wroEnguz1SumltjrHmo9ivrfbNbWCkqAUtsbDi
	 qXyuXhmbM8I9bVUR9UX68SJIxurPtBEGMCOFjKTVEu7ogbE5D47JD+0qgZ/JYxDvLFj91
	 ThI5vXi7cUEY1rS8serOOoAkpX87Fuh1Cce4CsCNQT44hM9awHxaW5qK94nFIAi9Dgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.99
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2099.outbound.protection.partner.outlook.cn [139.219.146.99])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3492E606A336;
	Tue,  8 Dec 2026 08:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3492E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=n3RjybntDp9CQNvEiK5UUjVOd/ycGqBdyPESiL4rucsAdd/bgtq2bA5Gpy3Lt7XrP1AqgQwo5+UbqykQJ7ngIlQR9iyMS1ZoMk0TZdT7YwdKh5pg4BQzxX5V2FgUuI4+CsmYxurEGnOgENvnt30TVHzHX8SFEcH0m3smHg+33hfYeJ4hHcH4l+bhVCYfoSgwQYGZnEArqFXT4UCc95QPmp4moWj3itbtYKR/t3jGyHeRY2YPcM3nzZ++f+tYHqU+2l5li0ObwDsl2kAoZ+h29sS80yXyI5c97lkBBlDv+xcX32nq6IHIkD7ZUfe0g0QEVLePaJxgbX94gkN/DbO7kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iBfeXhTQqO5vZSscmLBL2bnUxG2iTdsO/vqWUK9HpPI=;
 b=CzFT9xOpRTRny+kFr6pUTlJPCNgi+50M8EbXdbZnCUhmnkYw9KetXIS5DLpJi0bMBnt5H1CV4gLfEwUMpmSPRmTAgsA0KeZMBflr/IskUurcH7QvY49AV++viPi/PQxemTJZ3INV5T5wIKD5NoAGHwc/kOyIWkFuhyxBOFmzPWItRHwMHb8RMgCR2cmmNS/n6JUO+8Lhgy+S5IpgVFRoUdMdTySb3u5ssyTMbzEZ7apUWsJ22p5+aeKgN0qh1ah6aDGenWcXmfbzGatlLeRuEb7pO1ji1GGcWKgCYEWW8yIvV98JAPO4thlbqq3+WhGE7j6GjhySlUQ9wGOfnX+VdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:36:06 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0688.013; Tue, 8 Dec 2026 08:36:06 +0000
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
Subject: [PATCH 1/2] dt-bindings: edac: Add StarFive JHB100 RERI error bank
Date: Tue,  8 Dec 2026 16:35:57 +0800
Message-Id: <20261208083558.2658-2-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208083558.2658-1-lianfeng.ouyang@starfivetech.com>
References: <20261208083558.2658-1-lianfeng.ouyang@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJSPR01CA0021.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:c::33) To BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f123fc1-fc29-4d9d-abc7-08df55064d38
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|52116014|22082099003|18002099003|38350700014|10067099003|261028144727099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	3uf9qc2rDXb2ZQSKOD1R0elDGEVJ5C7LxZIwNo0bt868GhLQODmx+5pu/1UZcv0fcommEwMeiTGh1e64kYrurvuz7eb30YqwL0nvjyjIOTmHM6C2mu+xuOg41tEvjmtuaUyPIEPoL1c0y9bxvWsIY+uGlZNLUQzyePQOn0A2uIqL3L6h8oztUw+SgI5xWC7QbqcalR1mbdYLtHNJgbVXTkN/Hst5JyeSkHoUgaSXd3ZYIUnBmzu3+a30r7sJRp88ipla+djQYXLC5RRXKI6YaNqIp4Z6GNlnvR58MBWDSlJRPHJsZWo+Ta1cBmbGBEHqy9AH7Uw8mEloyc7l7O1XA5jv+4VbP2AGrI4ib1EYBnlqBrsntypYTiXWdcH7dcuUgjClG3UpQ3+46yKEJg374kei9GKjk2HSxlLIHAa3ndm8TvGPunIrpqWxA4loL9Y3tqql/i1Vb9AdOxtCWq5Yp9GO53idfEtBkP5yTyCtdxetEnOmBLSG1qmgzUL+xXcyQjXHD7xNpiuEK6zfrqWoqU+D7v2/x/TTgZ3t/1GGGPO+UcjBD+fw5HmAT3bfkr3p
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(52116014)(22082099003)(18002099003)(38350700014)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?USM5wQtu4GdLNziv9iMfYss0gBqhfqDeWkJw1ObgE99Cgir4XWMF9b/7Sr1/?=
 =?us-ascii?Q?agf2QvDw2WXD5nz/KzAjiKu/SshOhR3etUFC/EheiLZZ4CBL3W9qYSoCGEme?=
 =?us-ascii?Q?ZtiAMKhIWEULMPM2lYpu3pB+2dldCjn3q67I3kDn1HCz/X3ppKJK97q1NzrJ?=
 =?us-ascii?Q?NQAJkfM94FK2r0kYsAMFfJLjslzHLL3s3PwzJIW2SgOyBYJk9kOL+jTGbV9v?=
 =?us-ascii?Q?7Ixf+OHsr8a2bVhtM5SQ63m2ncpGji6J2LcijeSiqffJ3H4tYzeIfLJ6ctDC?=
 =?us-ascii?Q?CagLzC0UGyROR1dVS/4oeYGeCdZzlQctH6KhpX4CielB6LSgMfPtR09tlkr7?=
 =?us-ascii?Q?3IPTTjrrDiD/7N5VkV63X4etTw0hQqjoTUKooFn9DW7ElN/k0344OpWPGKsz?=
 =?us-ascii?Q?/47+xceAjvbXxuWUEO5NkgeXglUKgfWBsC8RslQz7iUVSCmUjycnNCQnWovT?=
 =?us-ascii?Q?lWoEfGzTTFTaK0QAgreE0wFeYpKumqkpWGxlg8tOW5k0cEQT/ieX/q9PTVRy?=
 =?us-ascii?Q?rnbwX72rDCIkMDIkSpGA2g03InrOzi57NXf3eyhbYjbHJ7Zz2mvRu8vw/HOW?=
 =?us-ascii?Q?Oa5XKsJo53wSit8ECV8WXC/ydDcqOL66Blo+AL0kvv60HIc89F0UsMiTxRWA?=
 =?us-ascii?Q?ub95M5TJvNAFjm64kP0QHFyxy3NAG+rEJlNdHw7m/iOKjAZEYmSzcaRR2/wD?=
 =?us-ascii?Q?nBv20n0UjkCeFP44DA40w8TELet4mUGS65wgBB0Yaxh5jlCYTW40fdS6cIfD?=
 =?us-ascii?Q?3ONOsk9n10R4MICQmBjuZVfcywCh24oQsIMEGtm0nxxR2ZTPswsT9GduKELW?=
 =?us-ascii?Q?Dov1pKnjdEHj3hhh6FQKJhp4yXfZgnnvVlSr46FEAdr1aw06B+tlHmNK8ZbP?=
 =?us-ascii?Q?iFiaBKR0iZm35jiFs4AbPDdVCL6LSqI/LBEczCY/ltf/m6jJOiuBrdBcQCOA?=
 =?us-ascii?Q?oRWcR/VtwCbuexBkZpeOVQnKLY41IZetfupEXuBLE5I5I5UzoPgrqsnNyiS1?=
 =?us-ascii?Q?f7/bk3bYZ2ooOlgI06xxJLbVw8ePBRfeTICIQGHgVilDqVHRGJ/1hgfCgS3l?=
 =?us-ascii?Q?gVn0W49gAQQl1B42nDKfzb3+NF1LjhkDrT6ElQoZwfvmSOGNfypsogK+smTi?=
 =?us-ascii?Q?3Ftipeofg9/J5FV2hYGso0qvaRz5lUc1Or9IsoLWKS3e/dxRB3tTDDcb1m8G?=
 =?us-ascii?Q?9Ttbjsdx0R451p4eERSOpADzLJuBDejwjStUB1S0zGCXcqmrbsWp4xf34N+Y?=
 =?us-ascii?Q?zWdph+wsvOqlV0nuIYDhs/k4PY0v8+RV9OjbnYh624a9zmjN6EJODLS8nY/1?=
 =?us-ascii?Q?v6mU0MlQ2XFrR8wtvm3M2oaq5lG3dGKxqKuOjtQcGyfZtQ/5NawVHx9UfaHh?=
 =?us-ascii?Q?injH+8kepVBpF2tFmXnZQYqA8OI3i+l19/HkUMq8adM4CbhnuLaM4mmwWIHc?=
 =?us-ascii?Q?vlRO6Ql2NKLpB8IcCNx4hDGk1VVIFBBeKHtDiLaMX1yEOiMBj048QuSrQsMt?=
 =?us-ascii?Q?MC75rYt+bsAf8tC2UWH5cFZ8xCdmXjiciE5e9Rp78URWspbTYvQBGg5jdx2Z?=
 =?us-ascii?Q?pzSbTXLx5AGNEoz+liCNKsDq3AiD5peNbE4bhENfAmdIpZ907DTYJ3xRXi19?=
 =?us-ascii?Q?n4QSWb8hCk8QlLr9WKWCUnGsAo8chAm4dh91NN5S77i8Pe0+ScSaL4gZtw4N?=
 =?us-ascii?Q?ThdCwzNyCroU0/gilJiEhjyaY8cjoqyMVAqe1aND5L3U2oFF/8YY2Dnl5zWi?=
 =?us-ascii?Q?BQRdVWHXuNJlj6gdtF2J3qrvpxra4wk3A0cnVnwiO27uVm0eGP0v?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f123fc1-fc29-4d9d-abc7-08df55064d38
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:36:06.4682
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IjFG5U5108YeXfwfEsMRrgUxJDWm3P5WgeZVzaOSU7gvloDGxJNn4cSf/GHw9EEoyevKBZXIEwVRRUODz5qKv9cszXmVc9qEwPz61XmEc9JJCdAHQnm068CWm8q9yfKw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0756

From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

The StarFive JHB100 SoC collects the SRAM ECC and datapath parity errors
of a partition in an error bank that implements the RISC-V RAS
Error-record Register Interface (RERI). Each error source of the
partition is wired to one error record of the bank, and each bank drives
a high-priority and a low-priority RAS signal.

The RERI registers do not tell which error source a record belongs to.
Describe the partition with the standard "label" property and the error
sources with "starfive,record-names", one name per record, so that an
error can be attributed to the hardware that reported it.

Signed-off-by: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
---
 .../bindings/edac/starfive,jhb100-reri.yaml   | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml

diff --git a/Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml b/Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml
new file mode 100644
index 000000000000..1f73cf1d0338
--- /dev/null
+++ b/Documentation/devicetree/bindings/edac/starfive,jhb100-reri.yaml
@@ -0,0 +1,68 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/edac/starfive,jhb100-reri.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: StarFive JHB100 RERI Error Bank
+
+maintainers:
+  - Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
+
+description:
+  The StarFive JHB100 SoC collects the SRAM ECC and datapath parity errors of
+  a partition in an error bank that implements the RISC-V RAS Error-record
+  Register Interface (RERI). Each error source of the partition is wired to
+  one error record of the bank.
+
+properties:
+  compatible:
+    const: starfive,jhb100-reri
+
+  reg:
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
+    description: Name of the partition the error bank belongs to.
+
+  starfive,record-names:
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
+  - starfive,record-names
+
+additionalProperties: false
+
+examples:
+  - |
+    reri@130e0000 {
+        compatible = "starfive,jhb100-reri";
+        reg = <0x130e0000 0x1000>;
+        interrupts-extended = <&plic 79>, <&intc 0>;
+        interrupt-names = "hp", "lp";
+        label = "DDRSS";
+        starfive,record-names = "Port 0 Read SRAM ECC",
+                                "Port 1 Read SRAM ECC",
+                                "Port 2 Read SRAM ECC",
+                                "Port 3 Read SRAM ECC";
+    };
-- 
2.43.0

