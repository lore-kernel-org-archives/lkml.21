Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797559693;
	b=uQtr77S/gfw8tnOkNEw3Q5+HJQD2Xn+I0YSvIy2UijmGZjeNspIrrfcUbi9g+NW9vjvC
	 vyHfBCi0fx2Cr2EKlPxxK3fSZQjmP2XujWnAPaMpyIlz8q9P+s0FWhpZdqiy3vqgo3aMs
	 lPGy0a9nVSxuV0W0zuMgW2Uv3fziuSTVVYqZD7/EdxiNVxuhCMuaGECfFZ82tghpe4BO6
	 k3A9lC7MUcb3o4jGMulaAlV7Il3QTpPq1y7d1+Oc6pBwELMtGoGAf/3aT3cyUFkN1n+3S
	 BibCxSYsBf/0RcObTga8VnurjFDrhmNzNc/89qMjZtycZJ0DOb9hIlhJckFGDqzVtFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559693;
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
	bh=dn1VQdayiQMwNUgi0YS4IJPw1UISXFI0Fz1lB2oiB30=;
	b=GjYq9W+aU4gLtUE6oe1Be316aJlrTfH0XRd0NtEhcQ6359/a7jReA2aGvby1G2q1l+xm
	 uPmG2PDXvSn/Ceg8o+UT6EhxEwRZHvdvOUg5kH7vOskuv04m/VX9xQ1IEN8Yb5HSO5MRJ
	 3fyPj1IedVoZIOJAMXmbediOlmOt7vpsnhUbcaAuPsq13SuAhDSBms1B3wQoi9scOTMvN
	 xTPc48kV4Ng4CIOwAHrpjzA3hiYQjNGGHpgegqMPnVmGqzleUJ0esGsYxpm0rJczxJxb1
	 FZ+V06hYdAn0QdJ/gqXiSdtIh94f1nnv91XFZ2Dbg/3AMd5PknFpAk3aphD9igx/gJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b="RmqCO1/M";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.65
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012065.outbound.protection.outlook.com [52.101.48.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59A2606A68B;
	Fri, 18 Dec 2026 02:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E59A2606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=RmqCO1/M
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kUaXSyVoSCUquwrDLbzktBt5H9lxvkhH68iVdpODn6uoELXSt/xNgZS4zd2NwdSZ7hOwJ/GXi5/Py1Hx2EOrw1SpJQ5qTvQdlCZW5KLBa+8hT8vYlQz6alG3b34Z1ug7p33M2wMcu5L1JLQ6CERP4YJO5qP/HMP9JBCpYyPHLcB6GM+76zp5isUuT6eGfLkfVRK8PQuSEaoT0eNQV5zFM7A6AdVTJ1oCVyoEY93Opu7IE+6ryS55M1wjSGMgYB8rOfNlULL/ViROUNThx+P77sDndSW9BgFE8/o7XhetBClAAsTnuPkUBt6SRVo9l0ET8Sxa3kQ1YSRVbYz4lD1egA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dn1VQdayiQMwNUgi0YS4IJPw1UISXFI0Fz1lB2oiB30=;
 b=bFjDhaVrfMXxpFvYQeTMd8CVAVC2NilJwxRda12FEyp/zCoZSwg7r7von/WBW1AP0enhLL/3ZIW5bMdT+td8BoRogkNrV0RLKCKMgooDL+0DxiDXT2MV8s33a42ZohSL4eY/gpo8Cou3oZ1EwJdcsTTkl05DjZ80obV2NllhLD+Zo5T/PrpmfvNmB2s8ez2Gyrfwjuzqe8jZAXhktZM8/B6hDbFN33DQFHKJkEAMkZ0L7ojox/RrdaYMkTRDQpwjq8RxoeLrm9xFHhIaPyn9TTAF2RDdgmOpKrM6UFBXClakFNT7WFgZwr/LgaDRQJNyLPVE6Ia7ISZV4obZc6CDag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dn1VQdayiQMwNUgi0YS4IJPw1UISXFI0Fz1lB2oiB30=;
 b=RmqCO1/MySP2eGUCmZ1Z/qCs1qxkwP6g9NZyq3+hvE8bvINWOVNrE0FYnIC31Bz2z0qCEM9d9yJ7idHk5KaDbNDaZQdmDg5WWDgRzUWPbEXkh0nfm11rK50xaVF3FeaqvCYWcPVJIQxY22uiqC++HDOvRDbMyy6w318Pk27x1qxpkUI0RznYCm8TYmI3NG0Xr5yVSAzp2wN7xCPrXdZxVa+FDVacnFz6W4IZC1kS6MMTHTKMOzcAC6oVjY4lraoCuSWcl4QnL4AOO3+P+jY/3AcoeZLv3v2LFJ0khXCpdtsqlh0z9l11wxyr76/jGMg4BiWUxIym3SvHmJ/2+jH5SQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by CC6PR03MB895996.namprd03.prod.outlook.com (2603:10b6:170:20b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 02:08:09 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 02:08:09 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/5] arm64: dts: socfpga: agilex5: enable SD UHS DDR50 on SoCDK
Date: Fri, 18 Dec 2026 10:07:58 +0800
Message-Id: <220aab1cb25172cf99ba924dd497eb125e64b6d4.1797490274.git.tze.yee.ng@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 345b0a72-8004-47df-fba4-08df5cabc32a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|55112099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	OUmLXhwWZTHaOLXHiWcKpZIbohwa0dDgAEW03XDyj8p7PZbNzV6TrCbwi3CJp3OI50EaR0iIzLwewUjUFdA5YSgakIrD1holfFCJTkbeMljbNgRZlmjNlW3AsbC3At2wiRx+PLbhjwRp3LEQpGVaj5yxLLp0hgaJxDLMLcNhYZzpKSkjME8JqWaLvexuVc7GE98biTRrLH676+daWUAxnMM8+x5MjAEAQEp52/wnJoFka5S2QSSzXUlWcxrXuDX7vhxdMpz0ny+1b2hIJiFb7ltRQTQaDD4vaGZgd60EamT2pKE9yrqYpzLKuE8woIofo6+KlUnpUG4N1T5L0JZlOAdt+A/OW6yZiYBL5HcWsXKwnL0AiRzt7axSONY7uIRbi6Mub1GBVo9qW/InG/8SkH/8PslaGf2ae5BbtxZsR4S3j6h+CTVxL2ju0e0DCohnZNAHcl/QHoJDXkG9+k0SB9aNuWnv/m3JbqIX0/Mc2o1XDMfjcCO9y0BMHtG7eMddRVc5IXRFEcgf/t771yde6XeIczWgzz3FN8j6PzbB5/Oe9K3SNJK1hqfE7mwZlkOb57BBZDYiOYp20tdxMcAa1kLtQHWWAiqpft6v/Q458R0CEEaUjNMG9nkCRA+unr/WvtTVHb/uttGZL3J9nvreSGFoLiZGVGOX6y9MXvTz/qw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(55112099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LU/bET1aQekC/3RIh2wR6IisUNyKNIvq9WWeociw5j3GY34yZt8mUl4E/YcF?=
 =?us-ascii?Q?qpqbWwWYReXucv0lUDD1LkilTaihQWegzTo0qGE/n9SOs+3vfq75dfYc7vRZ?=
 =?us-ascii?Q?AF3GUlFteNtvTddy+0d4ZJOeXt76foedf4HfMQtgfVah7lIUL9pdP240/Ehv?=
 =?us-ascii?Q?Bl0UgMinHcAccDwhZxKLnPE339tuk124fqUmuSa0L3dpj67OMztrWbxhrtAx?=
 =?us-ascii?Q?Rt27XNa4mVOnYcikoAIq3mZ75/VZHgEVf7e9ojUaSetPbzO8Oq/nQW6FPudZ?=
 =?us-ascii?Q?vRVxrR2I9/aZo7xlkcGqBXjQwLeTupGaNi8hkbYyoL7j+lyFkWc9RYFZWOFM?=
 =?us-ascii?Q?6BHN5tgXiZ/IaYEuS+qVyJ/991HjKCA03rUvYuvfdlJ8+8zr/t1mNFDTXYJk?=
 =?us-ascii?Q?V5VFlyP7am9/8jb8cDH62kM41VEm/Et7y3KDdpypQEg8WgA1VA8i/gJtrtv1?=
 =?us-ascii?Q?Oq7/K3a3AQApZ0UQUE2cL5sndpzojvyjtqfkKkB7N5NoaGEFnFAMzVRGQIB/?=
 =?us-ascii?Q?VsVG2I28xSezBjdFe8EfBmUY2JxhN7RyCMEPBD2AD71p2yxAAE07mTRfIaVu?=
 =?us-ascii?Q?s2io+SusNzE/Y/zvlJy6nJAP+lPFqn58ihX68Iqftne59DOfag7NmTNZoywE?=
 =?us-ascii?Q?jlHP93ofQyDnTrM3NOMUjlkmNQp2WBUDS9Otpl8cR9NRZvD1qHOSfNfp0RZD?=
 =?us-ascii?Q?gYI5b6y9f+kbQDuleD6ISZGNoG7WGqS/VHSAUlMt6nrR+kRlm16tdBn4wh07?=
 =?us-ascii?Q?TOpxbfK9rjv4nIS5/PBxqbf8BzJr2x+yyKdbcQesUnB565pRQK5spNH+wX/7?=
 =?us-ascii?Q?fA2bTNo6eNodKAliG1z8Yo6SCG/SddXu0r+gmffe/s477eYI9RoYP3aONfV9?=
 =?us-ascii?Q?FVtACulzyXp5FQfqYnd0GbOsfIAAJKTEuFIO9R9voYwFgnV+CFiM4sJ3SM+5?=
 =?us-ascii?Q?fmPB8/zpl+VaiD6xqT0mlNqfDvpNu1XbIOxPX2Azo4bWdi4NVnlMeaCJwdPg?=
 =?us-ascii?Q?nuzr3MOncbH4mzjiIECEniCmer+pm27wZo9DGRD08PI+ljxWuqZXTcf1YY/H?=
 =?us-ascii?Q?B6GckcSlD7xDbvdUk6f7cB4LBHzhuTXQXX4rCTzzdbSHkR48MkmdPyOM+nzI?=
 =?us-ascii?Q?2/FU8PjRJpPLjrZscwhsViPzIw4OQA456PDunD0meATdNnhKIb+ObTJfS2bc?=
 =?us-ascii?Q?VgYnaf6niPsHtcbESBHdohh3O0k+sng0ECJuekJwHsLYBIYwsT1z8+UEspd+?=
 =?us-ascii?Q?4sZBMW8WWNsEeLC43rPCRO66YRoZsMaAZ3xetICh2D3NpRyVrphb/82YxrSP?=
 =?us-ascii?Q?GT2+yEQ6A7u+TjXQAvzcGTMuKvWPmxD0VHcUwG5hHElwir19/zol4ht5P65K?=
 =?us-ascii?Q?DBxK9Hx6fNpQm8wHqfKWkXtLj1BX9ap/hA989IuzTcqk96VLacM7zLze2vOG?=
 =?us-ascii?Q?l5hzk4zoP7DjGCnhJFDT8UZE4jhtxyAEpUDm1Wy/RJ1OqGO8llw5PntoNmGi?=
 =?us-ascii?Q?DeAprlqav0wePeUkRLtl7u4i8+pK4HnJ+i5cb/5bcdezN8GIOaKzivI/ZlAI?=
 =?us-ascii?Q?ZUDTDimfP8nJH6scCETeR5kCysKmPrq4mJF2LSmBYu8MnS3yzfBMPSPjfQbo?=
 =?us-ascii?Q?LVOAL6EsKyUeLKPcB3KbfqX/ZEosl9q4QE04YdjjAtg36jlnGoIIHFu8uUgP?=
 =?us-ascii?Q?rHH7HLdxKr3cFLZ+n07MYdFIVAsdPLYbndHPoZWYLXsgceDGByYs5TvaF8zp?=
 =?us-ascii?Q?1m8B/OvuMw=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 345b0a72-8004-47df-fba4-08df5cabc32a
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 02:08:09.6229
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6X6LhNulr82hI6opcXvxVBSOhqLwJhTAVGLbE2Rg/v62wf5cZ6ufMfGlE5AbjRhNdtDvZCrRgSetgk7P/wCL6g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR03MB895996

From: Tze Yee Ng <tze.yee.ng@altera.com>

Add DDR50 UHS-I to the SoCDK SD interface alongside the existing SDR104.
DDR50 has no CMD19 tuning and the SD bus provides no data strobe, so
select the fabricated phony DQS read path (cdns,ddr-no-lpbk-dqs) and
centre the read eye with cdns,ddr-read-dqs-delay = <96>.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v2:
- Set the DDR50 read-path tuning (cdns,ddr-no-lpbk-dqs and
  cdns,ddr-read-dqs-delay = <96>) on the node instead of relying on the
  dropped shared Agilex5 sdmmc defaults, using the merged binding's
  property names.
---
 arch/arm64/boot/dts/intel/socfpga_agilex5_socdk.dts | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk.dts b/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk.dts
index bc5b7956a720..3812cf9ba060 100644
--- a/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk.dts
+++ b/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk.dts
@@ -63,7 +63,10 @@
 	disable-wp;
 	max-frequency = <200000000>;
 	no-mmc;
+	sd-uhs-ddr50;
 	sd-uhs-sdr104;
+	cdns,ddr-no-lpbk-dqs;
+	cdns,ddr-read-dqs-delay = <96>;
 	vmmc-supply = <&vmmc_reg>;
 	vqmmc-supply = <&vqmmc_io_reg>;
 
-- 
2.19.0

