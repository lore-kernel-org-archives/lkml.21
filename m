Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.116
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797400133;
	b=HgIjQzex9u2omuxWTbpYzaTuTIKtZDUiVZPEeIAB2/BnrtEsUUPd4gD/tsP9NK6HDjXr
	 r3g4MiPQyCzxGwr7dum8yMXB9taLdgkZmAfBd5+zcBCVrFhz6baQVtsDGWCLxXuKf3jyb
	 klGsKTgbElNloE4kFYfwDaHBh9geGPwNEHVqp3E9VcEpXoIKxhmjuIzH6+v5SEwRcjasp
	 TtmXLIAD0ygxiBbWvEDWRPOcLX9+NSJLE16ovyzDI3lDjsOvm4nWdc1708WpCXxRby0x8
	 kVS5Lq/L77JgPbv0VfjdnfqURetGVfAFlP6FcCyturyCLDrfwE79K1dlrZGiHR17Oig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400133;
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
	b=iIw0d1NphQn2qz3+pVXpCQpabWviyeVk+wANk+u05l5KpzoZsTX/S5vtGtPh4+LBSN7Z
	 raGmb1I1Aeb3ql44cLhW/yxSRN8pSnwpZso4OzcgPz6Vu8wGusl0hwOZnRDjf2iVIQf9U
	 5JEXzCAJVzsSU76VHxHiVKJieIghUCvAV19jqK8HPVGelF8uXIrcp5sBDG2pu7/DJCftt
	 mXK4uZ2Fzwb6w2WeGK+HRiZo8JWlU79zqgh280vUKfYNNPbilLUfVGxvRyRL7d/FGVgRw
	 FRGOmU//e2HO1PTBJtONGGYdGEb5sYO3UXL2yTRGHOPqo/hwmyifyji0gwrG8gO9i1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.116
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2116.outbound.protection.partner.outlook.cn [139.219.17.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90E4606A32C;
	Wed, 16 Dec 2026 05:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90E4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=CqMkQtZ3hU5rCDcmWmupZcgfQv4lZN+LK1jJftZAoz2sa4+DAsQwpeEzqSEiEd3fkgQyQ7+bTRc51QhgFvvre+LmnO2teX0laEIfKWSjtHHIiERwuHTN5TqOfI2ZTjHoyG1Zf72CoZ+u9dyeQxIDddAzgcehkT+vC21brclmquyhXWLN7EL2sEF7JIZwCIcehI9eDWrohosGcly9y7E0b6gJgSQx7xDF0346qoOoHnLFkbbX191P2+n7cl04SqdWIiBY75uRJGA2YniZnnlRItXUZcwvfZ/Y6fllkkWqtrFfDzW+cyQXuYFd2hmLTnsYyoBgACH2ClNxCFOvRQCQeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hQEXg+4fQSXgLfsEj3A9oDaQbKrHdmTkDOIcnWAEws0=;
 b=VGgueDvWdM/O5gswOwuldmnQCQ/e6zjt5qnYmenNTi1W/EYtyQ1hN+/KmWWffjYmdjiC/PV1Slp82s+75AUzfRTizNyKMxmnCgd8MLDas9NQ8KeMw5AsmClIeQ9Ke8CAzmEYX+jm1czenBosXt8Cg/PeFGqC95JNVvADFOYjYKd4yoCOjtK/87J9kWFk//nFz5Lgwqm/MiGsm5aFE/ucMbHygLy0Qa7FiFUFRwfa4z3AxOI9NGq8QW26g609DoHfob27HKgwl/RzYE8T+EWdCJBT3roGMpo+zAyUnlCfB0J2W17ZOL5Wcu1l39fv6xXa4SN1IdykjseqIEvQmnIL6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) by BJSPR01MB0708.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1e::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 05:48:39 +0000
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 ([fe80::c362:8d6f:de71:524d]) by
 BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn ([fe80::c362:8d6f:de71:524d%7])
 with mapi id 15.21.0688.018; Wed, 16 Dec 2026 05:48:37 +0000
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
Subject: [PATCH v3 1/3] dt-bindings: mfd: Add StarFive JHB100 SuperIO
Date: Wed, 16 Dec 2026 13:48:27 +0800
Message-ID: <20261216054829.2287291-2-mason.huo@starfivetech.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216054829.2287291-1-mason.huo@starfivetech.com>
References: <20261216054829.2287291-1-mason.huo@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0011.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::20) To BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0577:EE_|BJSPR01MB0708:EE_
X-MS-Office365-Filtering-Correlation-Id: 7daf7d53-8a30-48f1-9961-08df5b383b0b
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|52116014|376014|366016|18002099003|22082099003|10067099003|261026121527099003|38350700014|261009223027099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Qq9uwTNORAKsEYNnQhzE/ZhxPYU404cqvOzT+8VaGaoBBxobDUTdVRpRsbDu4dGQfbhvE8lNvvxu+6LaRV2hwEAofOzZFA4k07ctRrYSLVEiVoiQl5R0REQLL5Y4g00R4+8YiIFt0zJBWwVijvz6ghV++SRNWNBavOWz4KAMpNHvBIpYlYnYk/bwgiiSKb/m4kzAS8OwCn0DV3ZzL9Ww4xotHMKIbiZBHJMZ9noMKosDLc1JHX0dlnAqxA6WYkvrUdmuTglXvqoHFKyD2O/fuG1y8hly7A0h4/KL3+fbHaOXjcLakPNPtNeLhFXNrJ7z9ewzQ5J+tLhbuojZfc1wwk98Wv0X3dAHY9LOvXcQ8OisbWy3GDBbmAWIKAk4164/0W9o6JRc849wfudwrOisMarMcHbAaLG0t78UoKWS2DFEHRSScfBf5JIRq6AHzWRr23OgpusLRdD0kIoaqe+0erXtTUIM71+TY2LvA2DBVFlVD0m7OyN8ohMgFZA1pBMi0uAIVILwO0O0Ki8VtworT3V+hLNKXrnvXHS1m15x8UDc1sGgEFmOSeZ/yOaLEDG0
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(52116014)(376014)(366016)(18002099003)(22082099003)(10067099003)(261026121527099003)(38350700014)(261009223027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kmK75oa7dOi8KpRakTRS0/UVgRC00oYLU0hzfpUhfXkACJdLTkRPDwGy/xyJ?=
 =?us-ascii?Q?mvtfwe2Bizf7HFi9hRCn84XA7uI47tgdJyiPfZ6FKfXIjgnRuOpgj5zjMM1i?=
 =?us-ascii?Q?LMeAGl6sFdVONsCzhKMo6tRssuXfkduSSU8Nqu27/esXXadCVb1S1Cw9vjZl?=
 =?us-ascii?Q?020Ygw+i5N/+EfLgB1Oa9flAmSFEB1oVvIdx+3Za4XiS7zrcpnavyBOzfAw1?=
 =?us-ascii?Q?rLGxuuxKr1b0pIzhI0tLh7sRJTVcGK88drr/2nrR77/PLAoI8hB8I2Cx+yBl?=
 =?us-ascii?Q?bEAZanW1Sa/T0RfsObZC0lr5BO6DZinuwgf89AUQpc4xcDyK7bs0vIAcdfI/?=
 =?us-ascii?Q?wgrOzu14LC/r2VA9UQbpeIsj8yb1jKyCPKnlSlvpkEhrZbCNwF0rQfXOVPfL?=
 =?us-ascii?Q?D0xgCTAxQofGOi10RBCsl6oSMpAqb64UBtGMqMFkYi0X8/TgBU0h+8t243/e?=
 =?us-ascii?Q?PAYYkaaLLLRp/JmsKI/mpnRjHsEKlqe3ksBufhnSakMq3hN2jPnoYr46YAqE?=
 =?us-ascii?Q?cFEsVs2ZKO04uerr4IQnblDM5uDyia9NgochEf3V1Rhydgpn/BfsdybEYlpu?=
 =?us-ascii?Q?THZ2iQUQLY1C3dsNFNKxW21SP9zw7PAnD3wWGE3Jrb1FR0tHXOvlhT9H4+k4?=
 =?us-ascii?Q?5yw+VUDxll05gwTyzW4XQjo03HqzDLciNG1tqsGDs/p1YmRNWVWrh8ruewqN?=
 =?us-ascii?Q?4m0R9v2iZUAdGDUW51bMLgk8WX4Gd0wtF2HsH8Dg2IMwO3sLUEq+aLxTXxLC?=
 =?us-ascii?Q?1HMdzpK1+9m0vf9VXXBTS9adZIRuAKsEoPFhV1xR8CZuRLSCEK9yIUBCLeu5?=
 =?us-ascii?Q?2Qh5xv98+TlXD0zOn27ktMv2h3HzMCb1PX7Xmt/wEmQ4Mj4fWV3tgdnINAUW?=
 =?us-ascii?Q?vkOuNHnobKdaSx/HOvGjRJPpkCB3bJSzMGRdu29j+kKSx6xv9fbzHSm54lVy?=
 =?us-ascii?Q?El+zweko+L2dDAJ03hoewQNT86/HVkCBGlaWCkIV01sThS0wFGq42PSw7V9l?=
 =?us-ascii?Q?9ZXHkbta8KMXMscwZM81iOHIRDlCOhWOp4Uosi2m4uaAJ9NW2UcH9tCoJC67?=
 =?us-ascii?Q?uPXzDernXysB6mrxEA4lQoX/vi6u7PeuVMVBoy8JiG9qgUCammxchgaq9ble?=
 =?us-ascii?Q?ujRbHy/P1a82oRyxLksiFaA2t2NCFeuXVpOwVqq4a83cwBdnySp5JLiM8pda?=
 =?us-ascii?Q?EbPAYkvzPvfB5TUV1XmUftZaP7PXdRtsrABrdadHOOehyBjTMIvHmtyupEAR?=
 =?us-ascii?Q?J82F5ChJmaDgsuusqFkPM7v+YjSx+vUAZGn66jFdwyzHd8y8Qg8FOFeBfVtw?=
 =?us-ascii?Q?li1+Ci6c+vFo6ZxwRZXl/nDH3mTutpn/pZZJ4qZVetdTh0Ctr3Kw5rHw9ZqI?=
 =?us-ascii?Q?5vGQWKZCG/PlPU+OpEpuwDhakWe6t8xBRCWOoSuLjtftCOBDq/cRl8iyrBBs?=
 =?us-ascii?Q?eCR18BX8wL35ZStPH9BsRdaZYH+/VYe6kx7G9znZbTfC4qgWRD3teM/E7AIZ?=
 =?us-ascii?Q?5S29nBeigKllh1SxasSOaHLYj33U/Tj2ft7Z1SMQ5+h6DEmWahafORzX5dhq?=
 =?us-ascii?Q?AOWCIqdPlu0RGt+ced6Wy3x8UCJkBVDm73mCDBzFtJrjGL8DRihpmhJie0To?=
 =?us-ascii?Q?L6OIu/NgqlKREtH3sehveiELCavMt25xHDj9VedbXXbTNyhrwsKckhodWQ1e?=
 =?us-ascii?Q?RdvOzvyUNvwOlGRakNdK6yzqNBljINtsI2mPCKc0pUqc6rnxRtC702dbGbcR?=
 =?us-ascii?Q?OKar10TFnGWgjlH72lk8R+1KxPjv0MM=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7daf7d53-8a30-48f1-9961-08df5b383b0b
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 05:48:37.7925
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +YsL+42cTmI92JmdGXlRpVJt57MMniWudXgxapOlhT+AE9OeAR2LKn08DA5XO0rtVwpFl1PlG+c6EoizdYji1CiDZHT9i16Pncg1+MSoxvU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0708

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

