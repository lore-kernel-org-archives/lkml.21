Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.92
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364408;
	b=Y7OjM8HKGtnWA9UWwt1SsWXRf6GeDUTpdbVe3NGeyfyxV8jZSnA1kBJtooYAbXpKwzd2
	 S8YK8UujqxOxg5HP7RCZ8ZT2qTDbwbTSfgTuoPWiA1pz/fKZ8bbCoRUDWgirv9hxB1BB7
	 rvucRQNOog2xYITqW9oLVrGsma3AgFb+G9GuBoagFtV6xNEfoNP89DXSl3y+54I0ghGHf
	 5cA+/XHmxLsuzjtexZv2aAcPmx/SzuvM4JMP8lizV5h1/7ISMoh4SFjaj3MVNpm9xPB0r
	 X3y1KoWxGQ6gCVyclUXHfmEXiX8xH0FJhTGSfFeX+YhPiPQiRl8GWl6Bx83uosqwSvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364408;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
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
	bh=hQEXg+4fQSXgLfsEj3A9oDaQbKrHdmTkDOIcnWAEws0=;
	b=ftZyMrwS26Z/Cl1u7sfIrIux1miH1Z1DfdgYz7YWfX3RdoCeq1W5upv9SAI06Xa6FAjs
	 L1zTgcpZt5vsvw7rSB65MFBsxVG32gt7oLcjNhywrwGlQyzru2brpgtYJ7E9bLtLKUCRs
	 AtaK9e+eTwTF68fsnbX0xoaHEIVyNA6TEJM16WVfcZr70TsOZZEZNPetVO4XL/mI2/k3i
	 9jOd45H/CS3yzZ60gKR8za1UYYoz3ml0rzsbqoEH/7lyoe0j9eQ6l1ID+n6fniOHMe1Sc
	 gUd3lmFphWUSZkok98s10dcrM73VEx0RydxcZ9Jjn81+CgJZ1GnnJUq38zFla/B+C5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.92
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2092.outbound.protection.partner.outlook.cn [139.219.17.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD5C606A336;
	Fri,  4 Dec 2026 06:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD5C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=hwVfsBPI/H+nJnJuBnQo6I1G65Kue9UBroY0L/PwxclM5AsNyxvFjHP2omxlml9kzF43vb4tnl9VbFsYtukWHk8yIvO3dVi35PgqngYPZFqnN2JfOJVXm6h2m97wjdOImph1i6z1DoiQAeP0aNg7TEZwPWqsDNlpNdVTL1uMFFuXuC7R6ArYFkYZfZi94Gajy3JSmr2K3iiWWGdj+8EKl/2yQHOyyWm1+8wu/mnfuPSeVez3Ymz/bm7Yn0v+X34Z5eHa+N6vEcZUrT4y761CxvFBsDuxCNpgLf1+T565u8pnqnbWDU2hvsvtQmpGMdGfipDRrNWFb0uIynScW7wn6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hQEXg+4fQSXgLfsEj3A9oDaQbKrHdmTkDOIcnWAEws0=;
 b=ikNo5i4Sqh4NmurqiNCdiyGB+/DvEVj07fmumlh9xoR8Yl/kWtvGRqZVMeMyzdhjtXDYND6253t0xYkoZ5XV+YAKe7j6jmimRg6Nwx8ze738RNJP10yaS75u1LHnTOZg3rsDkc//I+Tm9edIbyeZGd5p9w86/SSevtXSugR1cAZOTmpgQNq2JXfNOECw8abs684jQjBtqfWZlaJv0rr9LM0qYN/bkBRqN3yEP1lmPEtu5rO8trbPpW0FglG0+QkZxQE4q+1xm5ZwvUHwWMO2JKO865I6+zlliRgHbjBu2U5qNzmjf2iBjYqx2DIc7HQ6Bf1RPeXyom4HffErkQhuTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) by BJSPR01MB0881.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Fri, 4 Dec
 2026 06:06:36 +0000
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 ([fe80::c362:8d6f:de71:524d]) by
 BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn ([fe80::c362:8d6f:de71:524d%7])
 with mapi id 15.21.0639.015; Fri, 4 Dec 2026 06:06:36 +0000
From: Mason Huo <mason.huo@starfivetech.com>
To: Lee Jones <lee@kernel.org>,
	Corey Minyard <corey@minyard.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	Mason Huo <mason.huo@starfivetech.com>
Subject: [PATCH v2 1/3] dt-bindings: mfd: Add StarFive JHB100 SuperIO
Date: Fri,  4 Dec 2026 14:06:21 +0800
Message-ID: <20261204060623.2994008-2-mason.huo@starfivetech.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261204060623.2994008-1-mason.huo@starfivetech.com>
References: <20261204060623.2994008-1-mason.huo@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0006.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:5::16) To BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12)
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0577:EE_|BJSPR01MB0881:EE_
X-MS-Office365-Filtering-Correlation-Id: cdbc9bd3-61d4-4242-288d-08df51ccc0d6
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|366016|23010399003|1800799024|6133799003|261009223027099003|3023799007|22082099003|18002099003|56012099006|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|10067099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	PRmiO73R2enthyRgpouW03Lx6rsm0XAdpESdWc2YMyUq+5uhjwde7i2cGJhSgn0Lbzl0FErctX0U9XGZTQRLvTZeQhSSJljv3oNIMvSi2VrJQTfAwICzlzHMMc4GuhaTMMQ8/vMAs3cqh64dv4OVzIczq4tQ6eiBAnaV1/VMetxkKgv/qOZ4M4ltwSj520QujKnpNTom+8uxbbk1BbF8rCL7BF0SOhJ2TB3OYgPRBDteskZKCPtrDf1tphABG4cDumjSQNupo4DRIQ2ffQHJknOhEVtVte/mzX7Pr+40mWqKV9abuMY1RCq8ciEu66b/44W0Rzhbni/gkI6CSffFyqe4Bx2g9FqGFUGttJysxvM1HlZ2SzBZ4uhVsNCQmf4FDA0BpKU79ANsuTX75IcsUkRL+nf9ex+4kZK3UfpgdLEGDltnGF/r12t9+2y1/AnNIKey8o+L8TMsQI81WdEn2DWI8Lp91hhF1VKmW/cTS7G50QyYVHFIC5rkVqQONrOx6RX+YElTfB/9xms6KmLVTaKu/3EVARdwvEWiSrkvCkrM6r9fXL5oOcI3YwgA22KA
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(366016)(23010399003)(1800799024)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(10067099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1lEKqo9XorfbirZ5uR/jU2ug2sdk6WTVVnzNA+vudg/DziRqrbFSpzTKHN5f?=
 =?us-ascii?Q?AQZEunjuZyEFgD0yQ9gxVX2Iu20StT7+cWFTsap87LnQ+gEjelXGVq3Vr9Kr?=
 =?us-ascii?Q?u0JcYQwyVzyn0kma6Hd2OK+UJdbDmTUl3FGLPW13s3UoltASWMadXF3m7vFf?=
 =?us-ascii?Q?1r9ZJ05c4oTKIx8dg/2Mzoas9m2iD9+nIRXuAEqM0wurmqGxkTH18wN86X0R?=
 =?us-ascii?Q?BRcMPQpOiBRivLXApa3X7SW7wrc6bREbqVIn1zhlEixywrqp/RKRxryq3Hau?=
 =?us-ascii?Q?0XZOBdL9rsgBNC5JWD0CUG6ykKpmHPdvuBJh8+4FhvZWrNf39PtN10/+P74g?=
 =?us-ascii?Q?OWmJ3+h8wL3iCsI/CGWxrbZmeYzq+w5PIqy9FCdXV1SYVTPFaE3Gw0wWsv14?=
 =?us-ascii?Q?St/lsTdIYVQj66X6znDRyeepKBscBqS4C35WJ7HtLLlvfuOsHz6tqS3xc40A?=
 =?us-ascii?Q?CyZw/nyKOHOFw77JunKimjvocahphK4ZqAedbE84tqjUvTQ0Wvbz7ANHZxGO?=
 =?us-ascii?Q?OTjZ2Na/cuL/Esl3VV3jxbPUy7reGLICsFbUl3DGbwq/rTAk4k8nBcQJxH1r?=
 =?us-ascii?Q?T1HBaVY1lKTEzXHF/FY5ORRRW9ljDcMgTMO22Ea3kN1pbGlGVSbfNvEE5M83?=
 =?us-ascii?Q?1eJZr+IWAn2KtPwSjs23eug1vQrN+gVGJS2b1NW2XgXCOS5fjMHW0l/LhbNv?=
 =?us-ascii?Q?R7xdbg9MdgqpJNREhPaCCyoQZy2EqtJbH8qRChEi3q10fRWN4Acu3gguEz+a?=
 =?us-ascii?Q?hBJSA1itFx5aHEB5cJoAPY9rRTFyA3VsV1M5dsJqiPGvXMDCH4S+BCLbQ7BU?=
 =?us-ascii?Q?EBewn5rxuh4/NxoFdL+b7Xq1bxS3CB9adBu62Hsn/gl6btNFfDEWzAwy4fdc?=
 =?us-ascii?Q?/7F98nL0U+sNwh4eaKG5A9KNEYYctOP+gbYB00u2ok8sPFCOBczzh5ZIo5wq?=
 =?us-ascii?Q?hXc38prHd0nYNwC8sti7DNH75T97S2zj3TR3wHEnh+Wgl1B5WJukCse/MFAZ?=
 =?us-ascii?Q?5pequr73946dlcEc8daYB3YIbBlxyjpLiFX6KoGhHNMocI+TrB+dEURUJ5iy?=
 =?us-ascii?Q?bAsL5YWWPLnXKI1ob4+C1Dp21SZY84xzlZBKY92FlHTmVTOHHMzPfco5A6nq?=
 =?us-ascii?Q?hDzEzT+JXG2qhwnZNy+1ZLWziC4Df87WdEbycVs+7pr3L+H0qKnED2hB1qIm?=
 =?us-ascii?Q?QLcjdZzLjyAJyuAud+Xx5zH8FJZGYT/w2s5h20QVHrUQjJgditmzoX+y3QyL?=
 =?us-ascii?Q?09ErXrDwOAEWhwpDwDi8Nh2MRZ0gqw90+TV3TKyzIH6o4wa01QnqoEBwCyhR?=
 =?us-ascii?Q?TUMzN630NWUrQG2tXz/KZ2sd48NB2Wdc1azT16twFOKs5PEN7mq7EinP+XbI?=
 =?us-ascii?Q?yrrnQltVOKZw6N3Foag4pNabdFXbOvjuNehlHo2jkbke3qM+hmItsyG0LwAq?=
 =?us-ascii?Q?HavBAF6ffYmYQJkaoB0FOPDaY2mbLZ1sHtKmhNkQmSwc50uEtxvFyKHFahMH?=
 =?us-ascii?Q?LTQriZ9Mp/t2QAwjrQHZyS5nhvCAZlxmmpAeVLJRORsT4ddZcbAr3dXilWrQ?=
 =?us-ascii?Q?s1VVVPijgIXxQMICU2GRi9/PDE8uNPZAScjk5s+mtKEA4811pFP8GdYgxRXP?=
 =?us-ascii?Q?fV4+PvD74ofBjRXrtSnJUFRqECp9rtKWehph5IqbTjWpBz0nmPxkd6X0Bpoh?=
 =?us-ascii?Q?+42eGJ+B3Q3OlvVJ2gyTJ01hUTd5wEyuMErWa/G9RYSvQ0du9a5DnivjkSp1?=
 =?us-ascii?Q?kbdykdHcuLNLb7A9Bo0SqpnFjl/6U9I=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cdbc9bd3-61d4-4242-288d-08df51ccc0d6
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 06:06:36.1546
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iQHLmsA5CKoJw9b1cESduRP/+712FaAI0pADSoaLmdgOdbFNkoM69SwyyqRAylHORspmT1/eFqq/zoQEsOd5kiGeYG/oY4xloh+l/nlSBJE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0881

The StarFive JHB100 BMC SoC has one SuperIO (SIO) block per eSPI
controller, which the host accesses over the eSPI bus. Each block
provides two IPMI Block Transfer (BT) channels, four IPMI Keyboard
Controller Style (KCS) channels, a mailbox, a Post Code Capture (PCC)
unit and a watchdog interface in a single register window. Every
function has its own interrupt, and one more interrupt signals the
de-assertion of the eSPI bus reset.

The layout of the block is fixed, so describe it as a single node. Its
driver instantiates the functions.

Signed-off-by: Mason Huo <mason.huo@starfivetech.com>
---
 .../bindings/mfd/starfive,jhb100-sio.yaml     | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mfd/starfive,jhb100-sio.yaml

diff --git a/Documentation/devicetree/bindings/mfd/starfive,jhb100-sio.yaml b/Documentation/devicetree/bindings/mfd/starfive,jhb100-sio.yaml
new file mode 100644
index 000000000000..dd618206bfe2
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/starfive,jhb100-sio.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/starfive,jhb100-sio.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: StarFive JHB100 SuperIO Controller
+
+maintainers:
+  - Mason Huo <mason.huo@starfivetech.com>
+
+description:
+  The JHB100 BMC SoC has one SuperIO (SIO) block per eSPI controller, which
+  the host accesses over the eSPI bus. Each block provides several host
+  facing functions in a single register window, two IPMI Block Transfer (BT)
+  channels, four IPMI Keyboard Controller Style (KCS) channels, a mailbox, a
+  Post Code Capture (PCC) unit, which snoops the writes of the host to I/O
+  port 0x80, and a watchdog interface, each with its own interrupt.
+
+properties:
+  compatible:
+    const: starfive,jhb100-sio
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: BT channel 0 interrupt
+      - description: BT channel 1 interrupt
+      - description: KCS channel 0 interrupt
+      - description: KCS channel 1 interrupt
+      - description: KCS channel 2 interrupt
+      - description: KCS channel 3 interrupt
+      - description: Mailbox interrupt
+      - description: Post Code Capture interrupt
+      - description: Watchdog interface interrupt
+      - description: eSPI bus reset de-assertion interrupt
+
+  interrupt-names:
+    items:
+      - const: bt0
+      - const: bt1
+      - const: kcs0
+      - const: kcs1
+      - const: kcs2
+      - const: kcs3
+      - const: mbox
+      - const: pcc
+      - const: wdi
+      - const: espi
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+
+additionalProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        superio@10582000 {
+            compatible = "starfive,jhb100-sio";
+            reg = <0x0 0x10582000 0x0 0x1000>;
+            interrupts = <280>, <281>, <282>, <283>, <284>, <285>, <286>,
+                         <287>, <288>, <57>;
+            interrupt-names = "bt0", "bt1", "kcs0", "kcs1", "kcs2", "kcs3",
+                              "mbox", "pcc", "wdi", "espi";
+        };
+    };
-- 
2.50.1

