Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797278701;
	b=hP7lKEln671icO0rXfyN7OG+lcPQEZrehHYG5a1xzTG2tcR70YjyYf3TXRsSEaGwI0s7
	 Tirff+iOV6IoiuiI1+d41LL1nMVi2Lg5gxzhvObJp1+6KY22vm9w2MeknzOb9YuoKNBB5
	 PhEi2bibxfGLJiM8dXaL5G6ImI2pJuX1x4HohMgyM7UuXYu/5vzkF8v7/g6HbAgDC/dez
	 /bzBT/aYMIWGQKIYFjg3x1+yotBqHbCJaghPtV3uuFQXLF3AaeLfSwBn3/SxQQsap3htB
	 LulqvmiYHp45jYxTDWGZOkRQnqblCdlvKenzH2Wwc827wJ06o3PUvVK4wHAhrfVeRZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278701;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=WHXAZ+EuwTIcfvqQS3yZVmvUS4CDc32JQtGGKDYnTIk=;
	b=38fD+uFw5UA6/BDOOtwBIR9jVBSpuDoc14DFn55YPV3ywUhlKTZck+aaTLC9u6zlCnN/
	 cBLXapGB4De5H/9pykkSEkrvydltcNbP7pNm4fIi9PHAR5ilmSg42VIIwRG3n9kyOSM10
	 tB3yk2Lvz4rnE6r2pHN16BcIVT2rl7fAwi+SUfvz20oVjQ9Jp9dDMVkkip89VNl8BKZnR
	 FGttTEDubKVbpLHbl98aJX7QBdoFGWPaXpNvCnPaDtO0cbexxaWDvjPCck0DNhwar3p2s
	 MBFW8SDd4tGmEhM8C+ZdFMLIRlkpSYCpUE0DJjsLlLEc5MOss0zucvHWxygwmhTyYLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MesL6XhG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.48
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012048.outbound.protection.outlook.com [52.101.66.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3E8606A31D;
	Mon, 14 Dec 2026 20:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MesL6XhG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DmL2aPC7Z5KPmI+i8y9yBdJZUFaxfkf6SVtGMo0nYb0SNYF3DYPDN7JkSW2pQCxMH1g7sMicJShVp1sUrDQoFhJlEwXOp6LWOTPHA20x1FYXLJzvP1wu6+fUyoK5qOmVNJoenIjACV1q6ALJGGIAjBG2U4nffENbwvtlRp2rtB+gsd4O0cDfluSfxaKGKaIpEMsv97gF8TRkVmZy0FqyScgQgQM19nmcbfrLTZ+qqDftYIRy/IQkIwCRgipGDcRGnNrRTwB4IkVDB/Tn6R9R10WSac5Z1RNmmRSz5fTveGkWlM2xJhPnAJAPN8ESJCg4Xjx29Zcmw2vvqBC9qRwc6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WHXAZ+EuwTIcfvqQS3yZVmvUS4CDc32JQtGGKDYnTIk=;
 b=E8HmQrsWLUyNIdR4o6z3n96ut7Fs4ZSj/8W8JNE4QJB/2kRoz0s7oleisGAhhrzfkyTli0Qve/z4P7fsCjaj6f/Bru7O7he8sdFYj7Ct73nJdETTyFqA5TLHjMdNgEHpqXk4NGVIyPW7fPjSbf+K5rR0GDhcnwO0yl4QSIBgDd3baM8sdSF3zYa60k7rTB4WkCjhmNXEK5hSMI2MI9ET2avnbIutcF+EXiOVQOBILGdG9yjkWifPfGSKAsk9zTPaBbuGZmzQvBGFAwJiGAYulgafSz+rdoXDeTv2crMZ26YS95/F39wPmYQm3khMcyJ12t+EtM8dWMcfjr7lgEN3EQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WHXAZ+EuwTIcfvqQS3yZVmvUS4CDc32JQtGGKDYnTIk=;
 b=MesL6XhGG6JcXYGaB7ksW3ffIzu7s6xViMAlFP1IEmHdUaD2PKhw2bvB8RYcV9WmzwAdcTdbDgbsyL7YTwb/Nj+bmPkg5zc/gk1/reA75gYs78D/zWlO9thFPUtK3JI9I3FWjAWbgd9hS9UGRCtQCIsmzhWNCAFddyaQISxbrXAucXtv7r2nB0G/zLg0yBV5576KBxcK+jMv1Wxfj3x3iw3LiHfzkDJVsTg9aRfJgFC5zpvntudqkfftXLkqdWSSJ8iOqZKR3kmWdzI/U6eMZtceecm7UFoCL4vd2TIsHjcRXKLIu8W+vEZ/KYT57nKfXYcU/EHVFup11m0s7NdyMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI7PR04MB406684.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 20:04:57 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 20:04:57 +0000
Date: Mon, 14 Dec 2026 15:04:47 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>
Cc: Billy Tsai <billy_tsai@aspeedtech.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	"tbevis@amazon.com" <tbevis@amazon.com>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: =?utf-8?B?5Zue6KaGOiBbUEFUQ0ggdjMgMDEv?= =?utf-8?B?MTBd?=
 dt-bindings: i3c: Document generic bus timing properties
Message-ID: <ayBL30oxLQaQpgiw@lizhi-Precision-Tower-5810>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
 <c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com>
 <OSQPR06MB7252AC140445A0B26107E9DF8B532@OSQPR06MB7252.apcprd06.prod.outlook.com>
 <axxQKtm2ZI6FIpPs@lizhi-Precision-Tower-5810>
 <ca2801f7-7335-436d-a9e5-f3b53d8b2229@linux.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca2801f7-7335-436d-a9e5-f3b53d8b2229@linux.intel.com>
X-ClientProxiedBy: PH7P222CA0026.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:33a::29) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI7PR04MB406684:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2b5ad8f7-98a1-482b-9779-b93aede19867
request-id: b1090431-cae7-43e1-1675-08df5a1d86d4
X-MS-Office365-Filtering-Correlation-Id: b1090431-cae7-43e1-1675-08df5a1d86d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|7416014|1800799024|56012099006|11063799006|4143699003|18002099003|22082099003|261028144727099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UZTXug0olqcl74LP5TXbhAp3t9kseCHMVSFZege9njf9Crm55oLkHtuUD+fwM+TT3c+VbQ3ifFBEHFiD4sYN2iHQ+RuYOO0/0twVaYqk4BimaGRr+fHYYFp0AWjhBB/JQWQvLa1pUzjBhTUKAMEfZt3lctBnF43RPG0hIsTeyaVqSHJHWdzT7t1wDsZ/wOl8Ja38IcnAa1lRqbxfD6/Mlyfy3GJLTm9Fj0BPf5Tmq7D6CfSVCmCVCvTUlyvUhEB3T3CBnqw2SMOGMvkJT5VD1jwFlutxljrdwG98ZCXTlvz4GYFB0rUb/sEcXRrRh86UXtLFXN2UZ3GOtj9XAwmIANndaRbKeBcRhpDJhp7Wpq25FmDW1J9pV15DtgzwTBMZoo675ccVvtHaepj1D/eSxLBz50rm0r7zS0meRAW+SR7oDBXkSECUmC5ju5JvF4GGaW+/x5fKLZKgq/xG/99uC2eeEBFu+f44IR/VcMqvEqgNBEOOZ0uROrY3aHoqQR5oEt+u9i1pbK2MjC+Fb1P6c2UOBnpIfi36b5oiABXz5MqDwxblFpoqwndNN266i/gKusXemX8WgpWEwquXwQEKVnWimrkErXLyjjwYz3FkdQ2DpmNIrIk1BjshsBQy4iaLKt2H3duSOC+QOVqz+gJrNi5iQfpN7l9wsVb2GVL8kV4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tZexGyKjMZ3Jix3EgabckGldozMxRuMBZw2kaff4v2GXok+vqfii3OAZWSI0?=
 =?us-ascii?Q?ZmNamhceh7BrFHRWFwJe4UmDOdDsxEvQqgz7Y4bYOmFMpoULQZNeSf2kNfOk?=
 =?us-ascii?Q?dAZfbzX7HkPrRennc+iImgrjnLIpv0WCQQpnvEvlsIrE4auWIuHVhQBduGpb?=
 =?us-ascii?Q?Vu7X7/lzZ1yF00HYbm/+iXPyho+qME+ljV5WxWTwH2v8doa13vmt9SpOqA1o?=
 =?us-ascii?Q?Sxl5bZyvELmEEE5hfkrRkRuJlS2XMAO8K/GCvlSIN9DY7c4bY64ZNGI8MO5+?=
 =?us-ascii?Q?wPBjuYYUHs6BJJze/ozAC4NgNF3PFRJtsgdPwAqoI0wAHZ6aepcNhZd9jyoL?=
 =?us-ascii?Q?8njhjp9IvLsx5fB1Jt5t+NW/5Tsn8sHmTN0Ck29+dq0MEmUtX4PVfWJah9l5?=
 =?us-ascii?Q?7fv7lwX0jZ/fIwiUaMQvJs8ngceBFd6b7M9YyCYGFlCyyeziQKVHfqlP5uWh?=
 =?us-ascii?Q?ETdhYA8XFqhLfTFPhrAEEyiDP+rpnmAcqQiit/W7R71WkXqdsZD+W+PYPEmt?=
 =?us-ascii?Q?NAW8LLq6MZII/eoVLuFthR2DnRGpcP0CgdjChZdXCzEAFJ2y+5DXAw4b7ei/?=
 =?us-ascii?Q?RyW/M4eYvhBr0sszdjbX4rz3dMFJ9peTNojrbA2FLZ85WwQBRCImzl2l9BRE?=
 =?us-ascii?Q?MptJ37FiHpwMsUJc7vQK1aYAWvz/8AITjFucbEpfu3wWKG5VrlIcRqyJuf+2?=
 =?us-ascii?Q?IZjOrBBlRapBptw3OtHnHf3nZFo3p/bf0SeLFp8NWJ3DpFAXTX6PAcHJvwkV?=
 =?us-ascii?Q?8GfayN1IZfaTY7DuBLIk2cYmzsl2qSiJL44d/kMSPNDGBUOchMzS+lcmwzB5?=
 =?us-ascii?Q?0YhIO53ULwcuo5OWtCciLFb31fPVh72clmfY7mIRyEtxemID9wxFSFkFN1il?=
 =?us-ascii?Q?7W4rTTgT0583MmM8HPWynjvJgCs21O8mkwuDqQS49byxMXGkF4V64O5mXil+?=
 =?us-ascii?Q?AsudXyzDOMycyRzUb1QYRnAadsuqpZxSNDE0YPHiMxU4VWybPeYYD9P0pc8w?=
 =?us-ascii?Q?751z2l734AlPs/Ll55YiWyBr+vWJELeXrIRxnCjrwCYAKAxCSF6oyR8HAqaq?=
 =?us-ascii?Q?OBtpzHoJnLDSFd6sXMy88XifhATKrnUTxYaZv9EDqx4a5Y6xgPzfkBioJN7h?=
 =?us-ascii?Q?0PkbAUiWOpMaH1PK8kaEwKFLdEr/1o6mDU4HdOp8Gs3WlE6DOBAA7509lFgy?=
 =?us-ascii?Q?E7kC7xD/lugFUlXMEOxzF6pb+lDoebjne9EohZ8wd1WVD4ke0j/AYBVzPLf8?=
 =?us-ascii?Q?qnqKyOOfzaui6nqVru88vmbEvvLBZI32momOtI822H58evajuqjVxtr47lMG?=
 =?us-ascii?Q?faz9MQFruTtQHyPZ2sfxb08B4VunesHj06m39yJ3JvXRdPC8o3BAyICf2oCR?=
 =?us-ascii?Q?Ht5kD6MS+PSxtSJ3hNJcYtUngxdn/G0dENjBcAMhCnj4cZgk9RNPilWYHQ9I?=
 =?us-ascii?Q?0HR+mmpnZunPeEB5a668TvxRyX1PBBcov9QmHpoSE7kBN2sMCBZWjqLNOWz8?=
 =?us-ascii?Q?M/S0EKaVjPyJooVRxa/3Me9KYv29DnjfDhT0NO8769XTkbZW7H269MWfIBGE?=
 =?us-ascii?Q?ycVdE5FSbBKED9ltH752ETSQsRckOXsfL4c08Rm3rIR5ZBSN8Dm8HWGdgsko?=
 =?us-ascii?Q?fHu+vv7263WK9jjhb3a2b2nsbXYwAfbwq8D4o5xqDu5UmLQv34e+Pgwpf9Gs?=
 =?us-ascii?Q?MFjv+PmFOgsAEypTNhhCJ2eTwiNqe7SKR5lnpwEs01S3TjnBgVESit0Y2hzT?=
 =?us-ascii?Q?E/9OuXqAR69dsLOmnv9YoHtQA0fR8SmXlZVaB2s99NiyEdd5M0IE?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b1090431-cae7-43e1-1675-08df5a1d86d4
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:04:57.3375
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JjWQfj5tQj2Tb1D4l5qwlKIq5n5hRNBYJGTFDL5ZvvPgEb8I0mrNObD+3VDYOWYoQQVQqLetNgPu9uVjmKBnOnKF0pS6ghoGYrmvoFpoa9VEgJoB51gx+rdTOTGEIPo/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB406684

On Mon, Dec 14, 2026 at 08:48:38AM +0100, Shulzhenko, Oleksandr wrote:
> On 12/11/2026 8:34 PM, Frank Li wrote:
> > On Fri, Dec 11, 2026 at 10:45:24AM +0000, Billy Tsai wrote:
> > > On 12/11/2026, Shulzhenko, Oleksandr wrote:
> > > > Hi, would you mind submitting this binding separately?
> > >
> > > Sure. I'll post it on its own, with Frank's Reviewed-by and the
> > > description style fix he asked for, and Cc you. The AST2700 series will
> > > then depend on it.
> >
> > Needn't post it single one if not other person depend on that.
> >
> > Frank
> >
>
> Hi Frank,
>
> I would like to submit the patchset for implementing the same properties in
> the DW master driver. Since this particular binding was reviewed, and HCI
> submission may take more time I asked Billy to submit the binding
> separately.
>
> Would you prefer that the binding remain part of the original HCI patchset,
> or is submitting it separately appropriate in this case?

I think alex can handle it this time. Next time, combined in HCI patch set.
Alex can take partial if need.

Frank

>
> Thanks.
>
> > >
> > > Thanks
> > > Billy Tsai
>
