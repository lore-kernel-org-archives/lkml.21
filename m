Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797559705;
	b=Gx7ypgUmlmd+NV9+E/PJ9RpazkXzUhEUZhqEPhXP07Pq/TLxmCaAPqO0FZF8AjduROTJ
	 ftBBZco0TWcCS2mf2mpPRm4Xp/t02aFgqtIrJC2FGLSe1FcgWNHnBfdmyX95DHQe1bPFV
	 NYTr/bscNQsauWr9TveHiRSwHOuELb1VHaQh/3a1WB2X9YsdB9MZOPd4Ywd7W/pwW24QW
	 dInxMqI8rJCPRLqK8Viqm3Clq+0uFxqwEk7S/zGK5Q2VxotUweKmSXjsr7Au1Levjkelm
	 /yFY6pRTZqI7ILb1VSHZHvSMhLyTvGG9vTmQKJVYc8CWLtBiPkfzhMw47CB51Q7gogg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559705;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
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
	bh=8qDofBoGUYTf/EetRj0JHNtz4L+KanHN1Gu1AdGEPtc=;
	b=HkHhDkmQzV8O1vHabVfJjrcFC2tG86+NEWcQoIVNH/WNYFywzKKCkbbBePGmkMXrukyz
	 /ZP2QC8BWcv0juXMN3W2PbldYxhwruROdnscv56rfL2iYMMKqlHGHxakJU0Vb97EoUU+E
	 Z3iHqIB2pOq1PMB4WDUimbsvsWTUGO+QrUWiZBv2ELcvYK+BDlQTUNK658tWePrJYKpPP
	 c+y4BQgS6cbAjGYBwMeN0UHC4B9LQtBMPK8Rk1PJ1uEHoZLxMJIL0hlAxiiKByNjxfsvD
	 W+HUfINFBHkF4OI2Pd5F1coj3S0O2l5VrzChwDEl0q2/WN3Wc70layCCo1ZIN62y62g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b="tKm+wkT/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.65
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012065.outbound.protection.outlook.com [52.101.48.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3DE0606A6A9;
	Fri, 18 Dec 2026 02:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3DE0606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=tKm+wkT/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cBDXyQ/YzxMmyPdN0NXbhfVT6EkNkvyGjJwIBdT1GUS71VJEgNn0TeYJU101zmo6IlQKy9MaAp8SSLaov0M+I9NmZO2tnZ3DWualhZpJOaRF2SJJYoCa4lr5+xUjHoSENjaouy5Kth4mUKhQHMnSeNqBJltw9FnpZM6nRe+eiw7h7WXCorsAW1wnEKQ4RXD4MA2myL5zXs4LIon1dB4JS40qCTDzPEjFtO1asqoLfURv9H8LzpcvD1kQOC4hpD1Pmi80DxjpI5qHhT5fDtvXV+WUeUqzEW6po2HRtwETK+4paqgKXMxmIoxYAp87bYhpG+WQcTbSs7Wv9jqOd17P9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8qDofBoGUYTf/EetRj0JHNtz4L+KanHN1Gu1AdGEPtc=;
 b=ZdTUQJkSQDdgS+B82I8UrnfPQZdRB9psNutRXR83Dqt/A20oedyYPIQBEhhSakO01DtvXJVX/jUTqePPdJP7Hx4/PwA/JFFmS6MXnZbRB+FwbXiM6cV1BWHy6bM93Dl8wUQ//1ZVONjYTF0YWzqeENcNZcfo2osfBggYqzh4EqIuuRns7UbDtInldQ3UzAA2P+PkPzMdGJX5n7XJN1RZmpnp+WxCmogdZgZdAeBgVwZYfQ7Dxr6jrlDo1Af6Ukx6HuHGE3aSxNi7cFhf/rXhvHYxKywxbBUScPwDQ/ueu0IHrgnCGenOdwpbn9G73GIcOmbgQpLPD7bgbG1VyVY0Lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8qDofBoGUYTf/EetRj0JHNtz4L+KanHN1Gu1AdGEPtc=;
 b=tKm+wkT/DnELgiXBxQU8ae1Qr/+Wsj+mbM881pGrj4mclKA3HNE+uUo87TWB9fTr6H6BlMM8RiAqqyW2I8TPMUFC55XKVnyTYzbccX1dXmtGEy/L7EMRPL0fXZCY2euZ7inmv6u50SKQhYq1xTF1d6uWyu+EC3UMHrYUL32OVylVnXsIqpy8TTgO5YYIMoRlg/BC6kSDxH/kfMxvRXasthdL01Uw1OvHcUYTN/yyLi93fmura5gHaWGF/my6RnTcBkoJbtrRHgnt0dx9DQyDAyvFqp8+xSKrdz0xNLzYjhYqNyHkToB3Wimwe3oH7q/rnTP2ybTmLw7F0lrV9CojwQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by CC6PR03MB895996.namprd03.prod.outlook.com (2603:10b6:170:20b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 02:08:19 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 02:08:19 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/5] arm64: dts: socfpga: agilex3: enable SD card on SoCDK
Date: Fri, 18 Dec 2026 10:08:02 +0800
Message-Id: <2d826517225cac90e6b11f9fa3e584793850c27f.1797490274.git.tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <cover.1797490274.git.tze.yee.ng@altera.com>
References: <cover.1797490274.git.tze.yee.ng@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0353.namprd03.prod.outlook.com
 (2603:10b6:303:dc::28) To SJ0PR03MB5950.namprd03.prod.outlook.com
 (2603:10b6:a03:2d3::20)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|CC6PR03MB895996:EE_
X-MS-Office365-Filtering-Correlation-Id: dfcae7fe-6549-4c13-59de-08df5cabc93a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|55112099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Ov4MMQlcQyeLF6CDKaGT41aKUsaP05ZajXOkmYAM+AA25nvZoRB0u5m4FogIvIB8UWhuDEtI5FRqXpW6dcdOyr4RN1DYeLZfjPgqCKKsjqbpnqZMz/TcoULCWl+gNz5udefLmAg4CFJZKte3IYpJCe7xluDrYnAv5tbmbH7cKCGLUJTRUDdg7xk0IWwZd63sooeddQ71i0aZOJbSD4PZcoiOzPgAtjErVuMw3HooVrqTEWF2n19TsF8/3AihLrmLSg62zeTk5aZhNZNXM+YWe6fsQDih8Z+4Ydp8a2gKt0RhtTYlJ2qC37tUk+GNL9+t63YaviVQxgNK5SND9Osz2SMVUpPmbWDaMx2SqlMPPoqu5cATd08IXoBBTC/mNFeZ09pQCIMbyFkmPQUXj1DbTfxzpR9UQntteQtIJLlgnlvpjksOzSfwW7jhNzCNAisFAnvvEdz7+w5ZoXFTaB3YBP8siBxt0LkkacIreQUZFtsT84Rxbbm4KW1llC96aSvzScxsojAUZ/wOIJn41A8nTsLFLGpMq4xSAr7Emi9ChBQgUAJSduampPSuJwop1rMuQfOUznESa9u97ZJt5UJepE5jT0tFSQTG4OOX1fjFnF+V8kjkz9zRDU1ATN6zd18cMYx2KRHBdEa88ttn+I9Cz4w3aZ47s3F92l0XSwmQzjk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(55112099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+BMTHoBWDk7MxXyBq35V+YnoeCS5EfsiDk9hhe+wNuxPiO+vHTvLn1u2K34O?=
 =?us-ascii?Q?d/S54618wzqD7CCrb4q8GWZFPt9iImZz5aBDpdN7s24sr7r/4NZlkJTbfs8h?=
 =?us-ascii?Q?bOJRYzERaNS5Z1kLzynb480VuwdOoEb/a1U3nHetBowfZcC3YVj+6AdRFMGH?=
 =?us-ascii?Q?45cuW8wJTuEl2c2JILvdK98RRZbzptnNG5e5pStkWkpdAyRs+OXfgsihj8Xd?=
 =?us-ascii?Q?gdN8SRKIGJeEMjoxEpvX0C2ttEidxxpEizRZZjGREKlGWkIAyKNqwGtklvh8?=
 =?us-ascii?Q?J5Xe0Q3oIdetBR/RuYfIyHaONqqiPkGvu7S2HVIVvbpylBBhEYkQAG61iWXU?=
 =?us-ascii?Q?rpoRRuTFudUxDW/elclIQRQn+91wyfZVU+dNNTZi2zIdNOK/FVW6asc9M8OX?=
 =?us-ascii?Q?MDDjbOJJskWVtQhJsnIYxQM7VuOvNiFCJHbCa0DWNGol+AY0EqOsDxjvHBf7?=
 =?us-ascii?Q?ndW+SnpYloT3mumtmgXyINKYJGCXy2uJXNQks0ATJlLk19SeIyMptFmQ2N1s?=
 =?us-ascii?Q?OuHewVrzIuEmwwkIKMt8yEYiCIOocX2NQNV4z2cfF7qQX4JX+0SZV30zrsPF?=
 =?us-ascii?Q?ikX1bGx7sZVjkfosAMPfEACmHhsCO27ZpDw6254jABR02oy7hIVASJFDCLCD?=
 =?us-ascii?Q?T3PUN0CqWlusrGFlPKuLYxcbNP8eDzEN6I2FWKwbViQjpBP5Sb0CBopzsnh6?=
 =?us-ascii?Q?/EGLHsgARP5XdlQCLYFGQJMGp/wBC4MR64BaFZ8Syf1yYc0e//5Kxt8Jlg64?=
 =?us-ascii?Q?7ybQl8noOP4ftpxjCBYiRKqpyYmwQ8nxwxdoAU37rP5ZCGrCG/Gk3+gU4oOo?=
 =?us-ascii?Q?NL5RCmHAd7Rq2WSkTMQwIxmXzwAifXdPEClh8n917SOCmNJYqop/i98CGfGH?=
 =?us-ascii?Q?/VAJ+P4QrSFjR+iQEOX2fSERD5doL4VZ/klPrOGPtULmbBEnEoDKPkNcsyHA?=
 =?us-ascii?Q?X6RrEiTU9dx/5R6gdd4dzcySZGokhWrkMoqZ0N7hChOJbOQex/On03OTY57r?=
 =?us-ascii?Q?kBLIwc3aur7e1hjIqcC8KcJ0HvLUSFyqS+xus49YArdfGHR2fEyEUYrEI/Sx?=
 =?us-ascii?Q?WhsONaHMq8ERjyof/6sGd59X4YjXYG4WgKvR581FT5M7AD5Xf4EJ5gONbkGz?=
 =?us-ascii?Q?fxfbhRZBVKL2GDEXlfBRBS6oN6VxRNBgF7p095G/l3qjWU0M7yOn5FxDBEst?=
 =?us-ascii?Q?ymzIC90SPFA1xu+DX/DnikIS17YwVb6+8VCka9dKZWOK4BI+MNNDNU2TOM9T?=
 =?us-ascii?Q?H37fYIQEc56mmOVm85v1xRMyvhgG9oLfFx5k/yFq1OhZvHv+jR2K7J51GNA/?=
 =?us-ascii?Q?ZvsFlFGByC47zfh7BvEPPkxKnzZijChukmqZIB9drFjnrMrKdlWnpIEN/YcM?=
 =?us-ascii?Q?pkijNLP+w7nqBExaD2OtgR6ynPXcARoPWjvmkcmC8ACt0nkDqYY1ZCPtHIYz?=
 =?us-ascii?Q?W543Sv9roxpC1A+2JLpZVhJvPD7slfC5GiHqkASgKyJt2ob7QD9/RryIIKmR?=
 =?us-ascii?Q?GLRfYuXzPkol0HQjovxE2fTz+LFm9Swscq5e/VKUV6cZyQEaIYukFH9lPnmR?=
 =?us-ascii?Q?/QBJVnt/6s2F33Egt23xFFDp7Gi+lrgNAax8b00me4EtQH14wT1JyTSBSHZn?=
 =?us-ascii?Q?8fKS6+meJShGhyynCaWiM2j2E6U33hUXEOTn1XpBEgIpE5GnutMqvfTmnqnk?=
 =?us-ascii?Q?1CVc1EX11RhUwe40kVUj7rCDIkMT0DD1a6tTeIfQQqEZyJxFM0mxIhIQxbvt?=
 =?us-ascii?Q?hCDPOj7N6Q=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dfcae7fe-6549-4c13-59de-08df5cabc93a
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 02:08:19.7871
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qUKZ5ecwYIs6i2LLZeTgGsDQfTDbu/34XPhk9fU0pd7mMYriNziSJT5GI7InV6tKarbtO7atIb7+bB1Cs3cEZw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR03MB895996

From: Tze Yee Ng <tze.yee.ng@altera.com>

Enable the micro-SD slot on the Agilex3 SoCDK board:

  - Add the fixed 3.3V card supply and the GPIO-controlled 1.8V/3.3V
    VQMMC I/O regulator.
  - Enable the sdmmc node in 4-bit mode with SDR104 and DDR50 UHS-I.
    DDR50 has no CMD19 tuning and the SD bus provides no data strobe, so
    select the fabricated phony DQS read path (cdns,ddr-no-lpbk-dqs) and
    centre the read eye with cdns,ddr-read-dqs-delay = <96>. Wire up the
    vmmc/vqmmc supplies.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v2:
- Set the DDR50 read-path tuning (cdns,ddr-no-lpbk-dqs and
  cdns,ddr-read-dqs-delay = <96>) on the node instead of relying on the
  dropped shared Agilex5 sdmmc defaults, using the merged binding's
  property names.
- Dropped the commit-message note about inheriting the dtsi tuning
  defaults.
---
 .../boot/dts/intel/socfpga_agilex3_socdk.dts  | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/intel/socfpga_agilex3_socdk.dts b/arch/arm64/boot/dts/intel/socfpga_agilex3_socdk.dts
index b40f28519334..7b7215c5bb40 100644
--- a/arch/arm64/boot/dts/intel/socfpga_agilex3_socdk.dts
+++ b/arch/arm64/boot/dts/intel/socfpga_agilex3_socdk.dts
@@ -45,6 +45,25 @@
 		/* We expect the bootloader to fill in the reg */
 		reg = <0x0 0x80000000 0x0 0x0>;
 	};
+
+	vqmmc_io_reg: regulator-1p8v {
+		compatible = "regulator-gpio";
+		gpios = <&portb 3 GPIO_ACTIVE_HIGH>;
+		gpios-states = <0>;
+		regulator-max-microvolt = <3300000>;
+		regulator-min-microvolt = <1800000>;
+		regulator-name = "vqmmc-io";
+		states = <1800000 0x1>,
+			 <3300000 0x0>;
+	};
+
+	vmmc_reg: regulator-fixed-3p3v {
+		compatible = "regulator-fixed";
+		regulator-always-on;
+		regulator-max-microvolt = <3300000>;
+		regulator-min-microvolt = <3300000>;
+		regulator-name = "vcc-sd";
+	};
 };
 
 &gmac2 {
@@ -121,6 +140,22 @@
 	};
 };
 
+&sdmmc {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+	max-frequency = <200000000>;
+	no-mmc;
+	sd-uhs-ddr50;
+	sd-uhs-sdr104;
+	cdns,ddr-no-lpbk-dqs;
+	cdns,ddr-read-dqs-delay = <96>;
+	vmmc-supply = <&vmmc_reg>;
+	vqmmc-supply = <&vqmmc_io_reg>;
+
+	status = "okay";
+};
+
 &smmu {
 	status = "okay";
 };
-- 
2.19.0

