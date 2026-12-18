Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593576;
	b=UQBRth10jBXMY1fYsrkGo3P2SlVhynX/RJUEEXv0da5wQMlWwsLhQv3EkMAKXMDK0Chx
	 a8WP/SnR8nM+7lHGbVxq1Jq62YPBtvM2qA1sd0Q4qM/ZzYu9aE5+evUwptMk/IVHXS9be
	 D/q8l7R3AqytFCk1xkm55absIJwJz4EopvEH9I6JBcmt45YhkfmcJVdWC2DOrb/rWo3iy
	 MOUJkQUSU9pe0p0kF8QKHwFMz9lv4kzdPVYBrNtYc1d+2TjGAOgcSSWg9u/Sr0UMse75m
	 17hAFGBvT3NyNhix4xkvHrYn6THDouyQz6vMxAEYReOfek4QUoZO+lYP5yzlp5SWoLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593576;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QqkUxofOBDXr5qkLH5G4lduN62poUS3UjGaY2QnneUo=;
	b=XHWM56v/h/27Ae4rDvrJhRm2mZRoFLa+Kn2V2XusM4zPhXb7rMw1WDK35TpZwbGl8C7C
	 TvQz60apHlPDyhrOeVUxFmJ4MQhXj+PaA4lAL3vFHJpCh/+e7hoozRLvvm98hHvTyRCHx
	 eCvL7y1o6v1Mbcfxcr6iaB54YWWbgCB2Ve3B+si2fpuCXLzCw+nv0gP6I8yNddjTY3RwG
	 DVIAtuXmNuI+5nznxoNTjbjp95aoxyPHpPmZtRmakbeEjD/p9/WK/40bhlY6jKkig0AlZ
	 aTrInGWV8IgcXqJtrNrbdf/tUzcIEdGTgyvxEacZte+UcjekkTR5kMox4KU4rIbQ47w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=euxJP5uB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.70
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010070.outbound.protection.outlook.com [52.101.228.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A676606A336;
	Fri, 18 Dec 2026 11:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A676606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=euxJP5uB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DTnP8qjmh5jciWdfqXFBC+B0tcaD/cHsUyCFpqbAIUD1Szjec1fVpjf3+HioAn9nN4tkcr9VIZNp274bSGR6uo7l7TJzbNmZ/gVyccXShf5I9FmvQl/E4OXiPYwHWl4XxtklB9RIW7chQE2UKuVncqvLB4rixNzChQBv+9QNOoaEpi7jeBHbRVfNg9xyJHK+c+PX/BUw0LMFYNOmextiYbMhw0CA/t7uMwlvWrPPGVOuVjQlDJcAqWFWmokGekDX7GAEdF5cU+y5HScAF0rc1EsEdDzySN8slgRdxrvI7WJ4+vCfMnYANYN0GKnZZ47zfTmt/VuLFO/EUztIeOci6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QqkUxofOBDXr5qkLH5G4lduN62poUS3UjGaY2QnneUo=;
 b=XSMTIvEliPkgYeqF42RkU92+fhS5g6zk8v+o3JtQVJDIGC+9dy6vEG0fnJ8Ta2KHPbSU6h/Bn+kuPSKa43njenNBzIuIrjEzgMoi+K59xoCCg+qhlX3zOOOjuE5QGunadooHM1KIYckWNj8Bub1jWGSrfyWxrvDa5EGIWjd15luuslucORP9b/mKHJaLjdSGtStcy31t1lS8ifIEvwC3sRWo4ZB+uJ8crFWsb+CgG9NKVmmB0uAVKTV2dKxZlM6UUffIgxlE9w5QPCKl+L7Nmkb5ow33o14nQ53XyX0jIEUD/BccIFGM2NQcMFzak5nosR1Bwa643DjgHWbI7JqynQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QqkUxofOBDXr5qkLH5G4lduN62poUS3UjGaY2QnneUo=;
 b=euxJP5uB7h35FikgkR8yBOyPo4k9eJoCvk2Mjqg4xVuUCa75EJICR4g+kQJftMeffpd1vzFYxuXKxwLH/wVXZEekEWxkHtNNC9ergBaTOxmZfC+71JQs41hA4bC3+E4M0u1h6IJ5qWrGSwzaAnUcGcD9eGot7s8pmswgTsf40vY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TY4PR01MB14449.jpnprd01.prod.outlook.com
 (2603:1096:405:235::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:32:54 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:32:54 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: tomm.merciai@gmail.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com
Cc: linux-renesas-soc@vger.kernel.org,
	biju.das.jz@bp.renesas.com,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v11 13/13] arm64: dts: renesas: r9a09g047: Add DU{0,1} nodes
Date: Fri, 18 Dec 2026 12:30:27 +0100
Message-ID: <d1b408a3b30558cca2ea7212e7fe291d8a3aa237.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PAZP264CA0240.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:238::15) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TY4PR01MB14449:EE_
X-MS-Office365-Filtering-Correlation-Id: b9f4b67a-1a40-4955-cdc6-08df5cfaa7e5
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|52116014|7416014|1800799024|376014|38350700014|22082099003|18002099003|10067099003|261021121427099003|261026121527099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	1C9ArOjwmSQvV8petFKPNrnSilE/pwqZVjIWWfDqyOpIvF8+KmqMmF4tyyqRA5fvH1QKLIyovxo1qS6IwQbQUUTIQfhncPUDnLsj/00dmmxtiKQpcSe2LIZfIIOtNZlzSBGs7sqcScvaatnrwG3G+8H8DiI/dHwcycAZaCay6iZIvaNUGvSPbOscMmT7l9aMtB9WLCqjLePV5Mp39NClleTwvFBFzvEQPAX7J5iNGSmiHzSW26ixAzorMgJ38EE8SOdSmPtPxj86M9TlI+LhqS8SDAenUfou4CDLov1655eI+TNEopMRFUlwh3ceCeOmS2bIfD2wvEjsna6osSdjOaByzBfay/GfaIbW1Fw2sOTzfhrXl3LoTT+NNjSg/92eiw0rn/o9k0h3uXh+ZNO5M7tMts++TfXj1B/Oanzm7SqmgJW80i9eVPZ+aZY8bcG5VeHtemYyP2lm30bsoEopDEYpB5Ze+oKPNpC13+HuQNbHHZf5NnO9JHr74YIBIIEbriA14W9ZzziGxeePuwlXdm9S6K61nMqEsnbzsw8x0CRQo9OhR+jkXR5hsjWQ32s+exbrCL8ZbefTaK92POkVJHDqAJ0ptr8uzdovGEoMrEa21lj9Xf7GOmSitOQ8l8I1EccZ5egvJQemrZkZtM2O2ZKwk6CSu6/4+ImUx+4pUWYdUlmbMzylV7K+4GVQ2hHj3FQevT4xq/CTtLCsUhgv27pD8HVXFUp+OxPgFR7OsMU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(52116014)(7416014)(1800799024)(376014)(38350700014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?w85M9kAW26j/rvdYeZoZMz3SwYvQokZHvi4E+PKGNgdRhwKgAqakTzltQ5qQ?=
 =?us-ascii?Q?DoUjZGdUwMtOB6QjQKqx9b0vKKXwX1tZpPKc8IwUg0cm00EFgxoKbRGaIO+k?=
 =?us-ascii?Q?c6HVj1ySB7sd7Spu3jd/IDXLD8cBc4dkgbya763SFaGEW9AmIAlZ8P4fiz5M?=
 =?us-ascii?Q?PQgkOTdkFmWZUBwk/cx6S/zADcuIGj4N8sshDNUbhOH846Bqcc1PQsrne8Ke?=
 =?us-ascii?Q?pZ4fayZczNHpKXpHB4bjkFZb4lekHHo+EuVusdXjb8ZXHmoWW5Mjm8A03/4o?=
 =?us-ascii?Q?RKo/N4eDQknVAB2wgJN+zZSGt1E5gfkCoF0MqjSVmlmN2iBBkBZ3qe4jMUAR?=
 =?us-ascii?Q?pab+CHZEIktrOMku41/EbImYsPh+/iRd3UWa2MKrL8E4y5VP0acrZqF0L13A?=
 =?us-ascii?Q?5l1b0GdtorHvPui4iRRu0Drww6Ive2IvKEwGI6FOa9OSKqWB/R/kewbJyxWP?=
 =?us-ascii?Q?/00fdzNoy1HXP1WNHgoYoi3YeH6iWtlYBfCXTggzeUoWZkhC6tggXunysF2r?=
 =?us-ascii?Q?EIUMtntp5N+Qwk0wxuzGMiDit1iYxaNlhrpkaqOI2Jx4oc8WpA3VjI3rlpKX?=
 =?us-ascii?Q?OcaUQ2xM2mS4/X2yp49I9993LBhnjLvi6y3i/W6g6tS5QVZ8XtasttWDe5Dk?=
 =?us-ascii?Q?/uRZt9YCjUiKWpwQgHVumseZ4Sxxhe30vyTUMldUC9kn/sG4KkcTzDd/2QmP?=
 =?us-ascii?Q?qQ2o4SvpcWkEWXc0tGx1BxWOCLARNlVNC2XxqQtVh9iA0k3ysUYsg6OSDays?=
 =?us-ascii?Q?riHM2tlFD/OJ9L7SB2hZLXGc3yub2EtxMxnRHcXq0QMwo5Xyx+IZhzgu3EVW?=
 =?us-ascii?Q?FU507Q/DlTfdDgoRiCOVDFmkRALOhwA8iB/cT3oMtQY0C3QpaaUYAzSlw9Cp?=
 =?us-ascii?Q?LVT8w8ShoLkuGLKtWTdSrcwL05m7CDkWxm+velEwX/h+nogPFOAWTB9xA6oA?=
 =?us-ascii?Q?kAWJfg1EffJnNpNtvG73Sf1b3F7Vfs6c8f7Nu27LcH8khYdKHtsfCM7fYnfz?=
 =?us-ascii?Q?yjL+ODMwMGFawLN7I5SWQK1WRz5DMiB3bVM8cB8zDfovA/iRTfOMm3O8Ll85?=
 =?us-ascii?Q?zFofPzCOVx3x46eK+Bi7sUws8I2s3iwZKNq/wU8RKY1rtRaEX+FGNXuINlA3?=
 =?us-ascii?Q?eMvt3CLXEgZt2SYxaVCbYkdc3K7sf+8YEWZj7VCWymBl37B4yQvzUHrKA9Gr?=
 =?us-ascii?Q?XPv4/lY320Hiz9ZZWnb5q+Q9aqLb/2JI7IFlJabIs28ie4DkI/wZlJp7pHff?=
 =?us-ascii?Q?vEEhDB1PT9kepErJk5K1epZd+I/ub3JM3Miyc6Ne4yynU9Ggckom0fjJOsmg?=
 =?us-ascii?Q?TUpyiYrfNl3wjwbXc4bs+1u4XHsuWvLKDvlHvPQReQzBeTE7uGzbpSxyBAMr?=
 =?us-ascii?Q?5q4+unNR/8XYSKI3oRYgIshn26RINGHLW2ciPHBo7g4Z2pCrAwkuGRLmeNnS?=
 =?us-ascii?Q?dWNUI1eZG+RFjXIoVTCUkYZQwak8rPrr08TKq397FMU+RPQd/bZYAlbTvYRE?=
 =?us-ascii?Q?SQD8QVk6R7Fsz1NzD5ISRUfQ6AD6CyfwQw5ovkiHU87ElbIj6myt4Q+cV9Ne?=
 =?us-ascii?Q?FTvEi7RQOi6GeDfULBwoocY+zbPH9nFk+5hIHq/JivhPS5Q6vyklLArpgO16?=
 =?us-ascii?Q?2IqaiDBoXIZv80HyIF+1DkL/Koq7VswkwOSwRep467bw560s4XE5pcLsf+fF?=
 =?us-ascii?Q?8FBuz96SxmRFXJuCH2ML7NPGa6mYKxYhgLp2CoNMjDnrTqfPVTe5o2PqAuUZ?=
 =?us-ascii?Q?9UhCAtIIu52kvDueCCteJG592IQikDRyOaBExV9tUYwz7od8Mtmx?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b9f4b67a-1a40-4955-cdc6-08df5cfaa7e5
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:32:54.1100
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CEKnbPjdRkUKBlid16DGWn8WBn2Dw8AlshhXl09dUECzkXgMO9FNCPiy0+alv0mYvwuFFdjV2CS/Ntj+3HXvHVet8u+CcYr5m/AiLTIUmt2zzkvz2zhoP4jBbXFrzPLO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB14449

Add DU{0,1} nodes to RZ/G3E SoC DTSI.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
v10->v11:
 - No changes.

v9->v10:
 - Removed display-subsystem node and du*_ports, updated commit body
   accordingly.

v8->v9:
 - Split du into du0 and du1 node and added newly display_subsystem node.

v7->v8
 - New patch

 arch/arm64/boot/dts/renesas/r9a09g047.dtsi | 74 ++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g047.dtsi b/arch/arm64/boot/dts/renesas/r9a09g047.dtsi
index 737bf1c60451..0c9c6842e5d0 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g047.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g047.dtsi
@@ -2239,6 +2239,80 @@ csi2cru: endpoint@0 {
 			};
 		};
 
+		du0: display@16460000 {
+			compatible = "renesas,r9a09g047-du";
+			reg = <0 0x16460000 0 0x10000>;
+			interrupts = <GIC_SPI 882 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD 0xed>,
+				 <&cpg CPG_MOD 0xee>,
+				 <&cpg CPG_MOD 0xef>;
+			clock-names = "aclk", "pclk", "vclk";
+			power-domains = <&cpg>;
+			resets = <&cpg 0xdc>;
+			renesas,vsps = <&vspd0 0>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+					du0_out_dsi: endpoint {
+					};
+				};
+
+				port@2 {
+					reg = <2>;
+					du0_out_lvds0: endpoint {
+					};
+				};
+
+				port@3 {
+					reg = <3>;
+					du0_out_lvds1: endpoint {
+					};
+				};
+			};
+		};
+
+		du1: display@16490000 {
+			compatible = "renesas,r9a09g047-du";
+			reg = <0 0x16490000 0 0x10000>;
+			interrupts = <GIC_SPI 922 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD 0x1a8>,
+				 <&cpg CPG_MOD 0x1a9>,
+				 <&cpg CPG_MOD 0x1aa>;
+			clock-names = "aclk", "pclk", "vclk";
+			power-domains = <&cpg>;
+			resets = <&cpg 0x11e>;
+			renesas,vsps = <&vspd1 0>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+					du1_out_dsi: endpoint {
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+					du1_out_rgb: endpoint {
+					};
+				};
+
+				port@3 {
+					reg = <3>;
+					du1_out_lvds1: endpoint {
+					};
+				};
+			};
+		};
+
 		fcpvd0: fcp@16470000 {
 			compatible = "renesas,r9a09g047-fcpvd",
 				     "renesas,fcpv";
-- 
2.54.0

