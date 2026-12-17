Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797468436;
	b=kLIRr9Y3xtCNcmKDlyD/BhZAt5xPNC5vBTb3dBeYbx2U384CySyz+wvHc0IGLxurma2x
	 74DelJsf38MVilkdKIUGTP2eA2jyuZ4rZOulIc46UUK9FIxqjBNkMXundRxieopZ3GNY3
	 HcTPUjaSAvefDvAROY5iLbQbZiZj7Sfe8Si6bEx7fMfESnjW49010CsEUziI5p5IbMwXA
	 zpiptt3mur0fMwRJZY7Tu6M4k+t/AuwBLkHJ/MAgfSKGk9sKmGBBcva2NQ69i07OA2rWH
	 DNmcUWYc54CjwWDvyvtYWfTn3txbRQWm33Tl0BFnXCCnlV11tOkEXYMuFWiW0Dr4DGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468436;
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
	bh=ONVD6ClgDrH+HDCbDg+3W7w62CEwZdiWk0b8e8l/HyM=;
	b=qxVJDLd/be6cD0QWSPYMpH3gv0W2d+Id2YFYfC3zBhTMaE9ffgaPdYf5JjGbo2qZWOuy
	 /RHItOmuYMyUu0gt2/GnZTvdvryCc9R36fed1/Pc7OsPmB16B0pt/y2hz/o4L47mX/abl
	 0TkpsbMznLLlgXpLilCRoRCmLh7sN+OoAxpPBU+o79EQ54gepOEyliDZu1tbyyThQsuEV
	 slE7JRje4ohYY0yq1Bdnv5u5TDNtcPf6O+iljDA2qRPwsfm+dkTsUV3SYnekAiD1KA1aw
	 +t7B6hYyAhAbae9NY/k058e9zmYtfJux+Kkw5R6yqEErDy1iRjajfmYbHTrOkW12Vug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.138
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2138.outbound.protection.partner.outlook.cn [139.219.17.138])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82C1606A32A;
	Thu, 17 Dec 2026 00:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B82C1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=cIZvLutDrOg4dXNAgwzDSyCOJZyBSNWM04TgzZXdW3n/CaRW3IjrA0DxNvLzTYy6wT7MCqh4zPKSVP0fC7Q4rPcdWhAfF71gSIe4g4CF0AyWNQ/ZNGLCzJbEK58SmYq57K/SfG6T3xFABmfJiTWeCfpKVVnNWip2hVSkVWdR1Y9SLs+qTs0CfL9jukB68y2nPftnYa87XQMyHwBlpKjIwbkkiG1Gc0U+sKcKMRrD8Z+UkqspYxYcCGayR037sW15dfRXqNyeMBhK6EEIDgzOt2mqakLRzXzXzMuOoOn/oDxR6SwFqXtuUcH/0piM9Zqn0J/uSDEt61r9rTgaqqW1ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ONVD6ClgDrH+HDCbDg+3W7w62CEwZdiWk0b8e8l/HyM=;
 b=ktgCMXNMIE1drBWYmUJyfjIexz3lRsRuA08Eh5GcMcY8WKlY56XGdSXyRfRSue8vaQ68LGqgolD/74hrCfDWOlnE/pfSILqXJiPJN1eMr93uSuYI9WCbmE163c0LHeLgf+TGBN9bmmmBaFZ0TqWBil7hS2ltIsZwTd087cws+hK4W/oaBcHAWqF0UiMxBrtbnbvvutrEd8KQLGBBKss90XlaX+u4M9il5bgIDms7Hk1hEBzz3rQY/qP/L/rIcy4TaBzLOEFAhnhKSkvihr9qH3mKFAsJhVLlbn7jL/VuUtl+gqNbOp6l5WIdo1cyXwRAYALyEZ1xRIJgOdFDnn48EA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) by BJSPR01MB0548.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:10::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 00:47:03 +0000
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 ([fe80::c362:8d6f:de71:524d]) by
 BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn ([fe80::c362:8d6f:de71:524d%7])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 00:47:03 +0000
From: Mason Huo <mason.huo@starfivetech.com>
To: Lee Jones <lee@kernel.org>,
	Corey Minyard <corey@minyard.net>
Cc: mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	Mason Huo <mason.huo@starfivetech.com>
Subject: [PATCH v1 1/2] mfd: starfive-jhb100-sio: Add the BT channels
Date: Thu, 17 Dec 2026 08:46:50 +0800
Message-ID: <20261217004651.3318830-2-mason.huo@starfivetech.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217004651.3318830-1-mason.huo@starfivetech.com>
References: <20261217004651.3318830-1-mason.huo@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0017.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:5::18) To BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0577:EE_|BJSPR01MB0548:EE_
X-MS-Office365-Filtering-Correlation-Id: ddf25bfb-481b-430f-229c-08df5bd7447c
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|23010399003|366016|1800799024|18002099003|22082099003|38350700014|10067099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	TNwSDemMkWzCTRLBGpT7VzjZFtohreSv2LgzagNJOcCaA+zOYAJXiKy1CaHoyQI8YKIHWjIzYnDD/4Ov8P97IVWIefl3Y2HIapbf61QuLZh82O4EI8qvN4cQG2NCAM25i++Uv21CkK+2yjBDa3M61DnbZpus2Aa7IcF8B8Wp0tPMI7R90/BeB9usrYWLOcVWnGUFiYf1pxalI2COqRlL/FOgYsr3fL8oQ6EZd1HmU6OBALD1iyvFO22R1G3m2SVTWS86vh5W1cdLnQLhTsdcnvHLtKhlxO1QH8iMK//8Vc3rzJ5C8WAcOwXysWi7/0hF/nnzl1Cf0HypijbhAGEdfMg28vS4yfIvnDbZ6Or6HnIcU6JGcH94Xzde/gTvLE5htbqBCjK/0+vlsgO6jMdzPQpq1VxEE3FseaTonLhwRny1Rh1Bm+3YyOaOnpbQtDc7x3FH5TEEWp6t86FBgafQ9dXDHA85h7zRpACQcodkI04FNWtjX6Pmgjqh7auM8XJDrlm0w49BC2lqXkP71SDHn0Jy/YqaGDL6Pa4WTrZpfFkCQydorGWQRNcOjLnTC004
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(23010399003)(366016)(1800799024)(18002099003)(22082099003)(38350700014)(10067099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(6133799003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/FCnvLUUb6okaHylR7WDcsSHW0mUP8Ln5yofzGAxqHKESKORD/CzpemqoOzm?=
 =?us-ascii?Q?jkcVrrTN2rhoL2+hKK6IUwMNDkZ6hTAtOqW+DDosLGMLKgHi7rddIlz8+eM/?=
 =?us-ascii?Q?cukVqATY0V+TXwokE+/GVJz3lg5mYtabQOqltFxr9iIQRJFwosM51IE9gSgq?=
 =?us-ascii?Q?4RU+hIjSUgbuXE4MjAAu9louQ92lYuGvaBXKHpCh2pL+4M/HDowJgx0jnGdP?=
 =?us-ascii?Q?etU3v7TNssEwSPwmLfQx7j0yAE8BxZ3Bb49J4cT2omIiUEj8stkoeh2nGgyk?=
 =?us-ascii?Q?1GwI3loRnhSKDmsX7/1crt1oZBeEYQlQePEqrndJfHmRi7BGzN5SIgouf3Nk?=
 =?us-ascii?Q?qH6mvIw39/eceXXiFB/JBenZTXkwndzIGjJqBsEmBU2zSHS0qFaefYVr96Fq?=
 =?us-ascii?Q?UQCoZM9q4IUqI7jR/tnb48hP83e4IRmFfEKNettpPioLE4N+DL3zus4S8PZv?=
 =?us-ascii?Q?N9zNDhl9SPkO+h+MDbLc9VIYRDXOzxziAcXGrjI6yOyWSst87Uxq473AtYDI?=
 =?us-ascii?Q?FMX4e2wXz6VEj6UXzJ9F4E2GscX6i+uuu5vUFPvaf419dlCyHwyGBI0VG77N?=
 =?us-ascii?Q?U8qviRN/55wkinLrdRT68NJ91ZpwbKs/G0SeZoBfyyI0QXrI6jBTiIAfwD+r?=
 =?us-ascii?Q?x5A94amw8HMyXzxWr5XVYbmEa+6JXx4S3DmeHpS46sdGD/n3q9r0NJX4hsT6?=
 =?us-ascii?Q?bZRgXw3rGQZ8hRY0+Tm5GODaYK0oMB8Iz+Jh5plNUC9yMGGpmMEM53DU7x0M?=
 =?us-ascii?Q?bmFzSXeaZ22iHg0hdmwyuDSQamyQUqE963avQzQsiK0TiaGWgx2sDrarmyNF?=
 =?us-ascii?Q?ARlExpPrdEoPh/KeHqthwg1eYvndZFcLgZs3O5bjx5ZVPsehw06wHXjY1riE?=
 =?us-ascii?Q?9tQoCWwFmslN35mLa3jJ4biCMDZdBh/rBaTKhnm0n9fIx8j5w+FwCOjROh2H?=
 =?us-ascii?Q?/WgoZACoA9R75wLankX1zEkyBdpCgbFhuHXbvR6ZJ2WAUPeE2/bNbWLJHbKg?=
 =?us-ascii?Q?iZ/Xajc/1y/Oxudn90n8rH/dRRz/Zh8AhYqdk3jAemzdvbtvQ76iYLRE5Xui?=
 =?us-ascii?Q?/5gqC+T6fvHsxrD336mfG8K26RsJimrU5x7joFsNtoXv3qeqCYGZZtnADH1d?=
 =?us-ascii?Q?W6gaHjFyQJ59TvKRhfYNUvA0+3hNeSkfD7p3U17+Pid9ozacd9/8PIHveP8x?=
 =?us-ascii?Q?IT+2ckGhQodSgtrlMWh4Gb/YsDCcI0R7sDoMIVxlNsfa4//2Ht/wJkMppQGT?=
 =?us-ascii?Q?DeWVmqZ1MEurXMdfPaNTt+RdiIeXf2v4zeiuadVHhTdrwCFf0VD/1Umfw++I?=
 =?us-ascii?Q?zzKvorHFej4s9+A0WlsbsJ0Taj21Mj/PoTQiFr20xoozn4r4bsb8FZY+1Mtv?=
 =?us-ascii?Q?I7a2PSDzdjyVchYC2jTgE9idUfmdQ1xKOXVemtTNtx6GrRffI1qNAaMRQrhd?=
 =?us-ascii?Q?0QeL7eFIG+vri8RvNVo0zKP8Nsbe/YJTGTwsbtDFfewokVggrQBdBEhVXu8I?=
 =?us-ascii?Q?W+qShxrsjB7sXbJmQi5GwpH9+Pzj3kg29vLqEnQspkLKHeiTls7dGiNYCfq/?=
 =?us-ascii?Q?hqed/MAgn485QkfzLAfwq8E9XsfPXnNkAU9UQsIJ1S7b8a6HTz8V0geyethA?=
 =?us-ascii?Q?UEq7w8nN4/NrweGFn3kxWYV0EE2eGyKiO+ve3rCMtn5DcEShEai7cIu/xqc2?=
 =?us-ascii?Q?J+0eCYmtOU2euhLZ5ubUryUAG+Pd4cuXHbZvIUv78oFJ+BQ10WwmA8n0ZoiD?=
 =?us-ascii?Q?zHrwqbmfAy/F5/io02xoma1D3JHa7/0=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ddf25bfb-481b-430f-229c-08df5bd7447c
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 00:47:03.5993
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +9LvBVZlOv6dt3TMnWe4+VdDK9Znk+/SlUC3pk7rdjnkExyg3ES4GsYfPPNkeZwitWYHCXpDecV0fEYQ1kzOOg1+fq4ykLbhpl/rfmD90NY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0548

Every SIO block of the JHB100 SoC provides two IPMI Block Transfer (BT)
channels, at offsets 0x000 and 0x100 of the block. Register them as
cells, numbered consecutively over all SIO blocks like the KCS channels,
so the platform device id of a BT cell is its channel number.

Signed-off-by: Mason Huo <mason.huo@starfivetech.com>
---
 drivers/mfd/Kconfig               |  4 ++--
 drivers/mfd/starfive-jhb100-sio.c | 16 +++++++++++++++-
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 3ffa1c2ed81e..34cd3c9845e7 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -1640,8 +1640,8 @@ config MFD_STARFIVE_JHB100_SIO
 	help
 	  Support for the SuperIO (SIO) blocks of the StarFive JHB100 BMC SoC.
 	  The host accesses them over the eSPI bus. This driver registers the
-	  functions of each block, e.g. the IPMI KCS channels, which are
-	  handled by their own drivers.
+	  functions of each block, e.g. the IPMI BT and KCS channels, which
+	  are handled by their own drivers.
 
 	  This support is also available as a module. If so, the module
 	  will be called starfive-jhb100-sio.
diff --git a/drivers/mfd/starfive-jhb100-sio.c b/drivers/mfd/starfive-jhb100-sio.c
index 7efc9135705a..395d4375f8e2 100644
--- a/drivers/mfd/starfive-jhb100-sio.c
+++ b/drivers/mfd/starfive-jhb100-sio.c
@@ -26,6 +26,19 @@
  * one instance of the function, and "espi", the eSPI bus reset interrupt, which
  * all functions of the block share.
  */
+static const struct resource jhb100_sio_bt0_resources[] = {
+	DEFINE_RES_MEM(0x000, JHB100_SIO_FUNC_SIZE),
+};
+
+static const struct resource jhb100_sio_bt1_resources[] = {
+	DEFINE_RES_MEM(0x100, JHB100_SIO_FUNC_SIZE),
+};
+
+static const struct mfd_cell jhb100_sio_bt_cells[] = {
+	MFD_CELL_BASIC("starfive-bt-bmc", jhb100_sio_bt0_resources, NULL, 0, 0),
+	MFD_CELL_BASIC("starfive-bt-bmc", jhb100_sio_bt1_resources, NULL, 0, 1),
+};
+
 static const struct resource jhb100_sio_kcs0_resources[] = {
 	DEFINE_RES_MEM(0x200, JHB100_SIO_FUNC_SIZE),
 };
@@ -63,8 +76,9 @@ struct jhb100_sio_func {
 	unsigned int num_cells;
 };
 
-/* Only the KCS channels are supported so far */
+/* Only the BT and KCS channels are supported so far */
 static const struct jhb100_sio_func jhb100_sio_funcs[] = {
+	{ jhb100_sio_bt_cells, ARRAY_SIZE(jhb100_sio_bt_cells) },
 	{ jhb100_sio_kcs_cells, ARRAY_SIZE(jhb100_sio_kcs_cells) },
 };
 
-- 
2.43.0

