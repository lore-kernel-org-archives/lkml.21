Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796499834;
	b=b3keQEOXhHe7+sGqfhKiDYCLsUx9iWRpn6SRLYbPXBom77Y0xnvkJ0RaKfDg8qY/NFn+
	 H8j9gX2PbLIgE10WK16WTTkvPw8obTTSHkjMGPgnQiwZSM1ndNBaJ1D150PtDeseFcyXy
	 gcewTZgLiFV5XbhUhrJ9xI6cqoCRf8hNDuT6gtbOxnYlrOWAR18CKhsc1PnadnYYNA3T3
	 xxbrJRlLCITlX+Nkskoh+fDrwOzv7VP2wvIRfKjI94nB7J41Ei+s7SnyEYfAtkoE3+p5s
	 Yu0LX/p6Wb4EHVyF+lZkqaMDvjo77euhxHrcNG/IvvQYrJphU3T5ARQK2Qlz2ysy0aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499834;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=AMYWpREuDKC73cGf6a6dzvQsvoCzyFWtmWWkWQNjrtE=;
	b=sqoo/ugqMHpx/blfUzoZKOCJd95+k0VD889cV81YupzPAaXhCoOuMXgbARhRmVSkk9qY
	 p2aHXUdq/jvcumxDn2AzybnOaTSC8JN3AxPrYS3gNQLOd/TsQYbq7GFdjk5pRfEN5OLYL
	 PeL3tchbziZ1z+riR5p601mZmKW7lGR1doijqCaanCDgYHrfTKPv1/pZvaXhw3FfcVbZV
	 HkJyOmTuh/fJfL8uGyiZaF5IPA0GRl/SfZBmkpak9f20SzLiX5+f5gxigsyTvdf/KCKkz
	 MhWD/2o0Jv1WROO9pEZhskmKw/T5gSyTlJU+hr0ZXR8EEzYWtI9vsyiuiR1kOwQ1bYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OeLrXWs6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.25
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010025.outbound.protection.outlook.com [52.101.46.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B906A606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 19:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B906A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OeLrXWs6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lBN8iX8caOkalEl/9KyN1IfgG1V+ZHWFRTd6F2n1nsASTLwS3+jGDVYW3vmfrwTJqbiVy5BNs5e0DrW1shr3tmS7Vg10KfEhNBMBKf2EXju0dP0JVq//heLOm+M8asrKtLuRrcTrLyfwxdUC+BSiMh86IC6JUvlbZgZsIim91UzAUYWtDM/jevqVclCBeSOWvNiaSiHfOO5BHdu+xvqIlaka3naXLNdCFwTb8LAhBP2yIcL7M/2Xwz3Iac4S5WkfmZmrZlmFBBWfZrRW0wTqjSf0HX1ySr0QRxFt8Eq8vo7PlWCmv+1gdMwRqbELeyy/XfNhR40GfUolk1S99uxj2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AMYWpREuDKC73cGf6a6dzvQsvoCzyFWtmWWkWQNjrtE=;
 b=bxY/lmrNKfUUvvNi1ic5naK5fPqmQoJ2Xkla3E/DtLlp+T/WcRw3W22mjXC9UVYRLLPOT3s5y4x549uH0q8StWd872kFYBsYoU21LKkdC0htBj7fGSPdk3M2EFJ93h3wuuGGJ7EPZ5hXBLPrEhI3XOCvmYuYYpi9X563xDuuFWf+t2ywnyN59M5jJjlM6CZGLL2+C5ICPv1NfZbZjFPPFbchKGGPX4FXOsiag7+W8lU28Md6ibDNkZThBnB1usGw/5Z7vYcL+Vdjcc9VSw/3qmnFUd9WWzel/gYpzOgrDf182iAiFoIRyZWmqmP1WgmLJc5vyhrBKo6ANXKkbhDIPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AMYWpREuDKC73cGf6a6dzvQsvoCzyFWtmWWkWQNjrtE=;
 b=OeLrXWs6y/5RV+4mGoYb1V3wzotk9xdyPYEoJiAHt0kbWVE+HL3860yeGpZhlLATwskkKT+wJD544dZNATz72h9erFPl1S+7aQnhfSn9kvESZedZZ8s1zD+K+AxM0x0KvK0cNP3maPowzjh97KslFsuJtbquAH64xim3Y4frY+v8OUp4wnEz24afA7gLUBHARtlil+YZJFMW7ebXal/RzsUG3COM8N/3LDc2DYXJMyBjuBbruzNvysqZ3C5ul3iao/N450Ks3bx1BA0VHovfgqtHNJJGI6/8lDY95ma8cbSpS2Qj4LuceoqfsLAS6rkBD/3xL/OBt+9Jap/zm1XVkg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by DS7PPF758100970.namprd12.prod.outlook.com (2603:10b6:f:fc02::947) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Sat, 5 Dec
 2026 19:43:51 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 19:43:51 +0000
Date: Sat, 5 Dec 2026 14:43:49 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Jonathan Cameron <jic23@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] bitfield: kunit: test FIELD_FIT() with values that
 overflow the shift
Message-ID: <axRpdTU0eXYi1lTw@yury>
References: <20261204163317.924658-1-kapoorarnav43@gmail.com>
 <20261204163317.924658-3-kapoorarnav43@gmail.com>
 <axL3tbvceS-OJJNg@ashevche-desk.local>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axL3tbvceS-OJJNg@ashevche-desk.local>
X-ClientProxiedBy: IA4P220CA0004.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:558::8) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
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
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|DS7PPF758100970:EE_
X-MS-Office365-Filtering-Correlation-Id: 058b5cb3-b7ed-4273-28d6-08df5308167e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|10070799003|366016|1800799024|4143699003|11063799006|22082099003|18002099003|261028144727099003|56012099006|261026140227099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jLUfR1pkdNwg/G0n8+FqSgQ78DQQL7Qsdae0Ljt37fc/HdLqIHR+DRMbsz5ax7yeIAzgkpbG1+cF6i7XV2zCNpAr2SAbO3qN2VB4wmoiS0tVHGvnE+pCObEP6zgR64SgsEI652xr4Phj7r6HMSa1yXkKZ4WRFkqtzp2CnDxxaICgTfLrMYMptB19rCnwPPQ1ZZJ+RsDptg7p/U/By5Aiiwu3Vhe+h0vyNVuPa5x+DjiTRLw+yB7GAk6POOTelR2pzeWr9VpaizbHOsqqYzwEwtrhyWFYYzBEPvWH7zJ5eqMWx//nOYwkIf03OZjVCi8yrPQsJ62OhG9Iev9fBuB32Oa5sSrv07mr+tR3BeesKvAonlM1u17iBwnY/3zh1+oCbIotSKJjmd5lgHU2CvZawhkcrgZeCMc2NKcUEl4XxcnRpWPXfdhdOBb41TzzrptJMWsP1RefXZW3CgheMpmR260VrFaM5BT7qBhWEpNScdbWBvqOfORaTR+vqNYHrv0dflpK+VKKacKUTJNtWqsWePgNAoqhlX++ed9nHLtGe+SI99hcUDsUaJlrLvcHiTHTtOeauE0hDRaXlcRB3enS8gAn9bOukodOEyORNvJOZw9Y7yKECUO8KNZV9xFD4HOD/AGJhAMmb+J0Z22s7tD+qSQKarqnvr/TBUUeU7j14SQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(10070799003)(366016)(1800799024)(4143699003)(11063799006)(22082099003)(18002099003)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?H3Zj6krPTBTxzte4M7s3dufUIZwB85SKG7jlpN5Ko12HP4NsqOKybEwp7fo5?=
 =?us-ascii?Q?l1BLh4gDTXPYBAwxhXrfnNkTyk44vzhH/oDt31CP815ik4z66YtbSdMwjLTD?=
 =?us-ascii?Q?dTbA6zukP6ijAbcaWeKLI7prEARNSYNYz0BgaU59Cwsa46TMqVDwDEyCECwq?=
 =?us-ascii?Q?Brmp6rRJsw/6X3VPT6KOZ5WCog8hfglqNVfQvAPWEv+D7aFgiOs6lBr7nLrz?=
 =?us-ascii?Q?3VWUTlmyDp51tGdUJbc4Cn1/f/hJTKoOxDV740woS34PfVb02RGJOLR0I+zB?=
 =?us-ascii?Q?grZ+a+9cYkQ2q0S90j6aBzfvlkyZV1ERlB7ODcu+8rLN0DXPeO/8TOm+JqLb?=
 =?us-ascii?Q?bRfbTWiVf0vSFhzB7zcV3VAqzF2EL6Dzmz+iPQyYoja/ypQPf7pzz98ymHXr?=
 =?us-ascii?Q?qwzh6zLL0K3HbSv2Ve+VNE/KAmo7g0uUqszLmgNKKON9h53GfWQdAmZve/8Y?=
 =?us-ascii?Q?aWCPtma6yrNIo2DyiwCwrZ5WN9raGMVEkBNUHul+08CBv3+3Dj0ZyJtKBt2h?=
 =?us-ascii?Q?aeTuIfcHmg8KnPbzexp1bfbwHN++6MFAkZj5DgqQATyMgKGFIh2TFAooWHgK?=
 =?us-ascii?Q?wh2wMVmJxmBX4bgQPa93vv1wTvZcr3OZ3crIon0kU5JIBOCDO7ZzSJ+2WPtg?=
 =?us-ascii?Q?jolISXV7ednHnCrQO7gcqekK/X7plB7qKqpw+TX51Vu8iCV7jhbmP2VRS3po?=
 =?us-ascii?Q?az+NK6hExdJPNf27p7zU1IrBfKqTWCVC/r7xLU5vauNwJMzRUQEHwvNQJDiL?=
 =?us-ascii?Q?wXA28R+RSTXTlIHa8lGgMvEKM6hImIrwg3CLU/GXfy9e/iJHmLv2AjxqEDCS?=
 =?us-ascii?Q?WdHoexGmZYa0o5aZe89Ep2Igy5wxpZwkHqLct+2BO7HzjAKy/D7SF6QAgjJf?=
 =?us-ascii?Q?ex0mjoVO3IK2CggtA0vVHy70C2TKp4Dm4IAZLPCY/PohE0HtAeF9Y7cQPj71?=
 =?us-ascii?Q?8k1MbLes//N9cFNqnfoVxZPT5ycRgndayQkx8HIJEATD9Wd1hD7o3xm/3Er1?=
 =?us-ascii?Q?AY7QlpdUMkadA3TfoZOnksLfO7n6FyVhBmAka+0J2SlHTr3MICAeV71ytKUp?=
 =?us-ascii?Q?tTMJZ1i5G3jzDdaN+CtlnudbKA5KilsowWPfa0t5dPL/+apMSM9yW1jlsorX?=
 =?us-ascii?Q?qfBDWnTZTp9WaJMYCPWGpOfhXO+6TKx+EgI5n7BX2Ymp7vs6RIdmk2Xkzt0I?=
 =?us-ascii?Q?L7dtP11VA7SFOubQlh+XSj15DPGKveLa4FKGWCJK/ft5TvFLLx4cNiVTOK0R?=
 =?us-ascii?Q?rEmIrglKRKv0rE7+jfmqywoZMUF+aZvIYoIYVQyNM2c8tIM1TS2pQLYEege6?=
 =?us-ascii?Q?0zT6mQE9nYFb/XoM+hqNSzt651dTziX2p3xwi7C6M0HNMl5zow2UEP3FcJlo?=
 =?us-ascii?Q?E/PwfXcbCBeHeLn/LT01x6j0JEQNp+jeq8fK8perA3e0OSJCciOvn/Malyqb?=
 =?us-ascii?Q?Wt/bz0Dj1rlTj0K2hjFL083vuadMra5hICs3GR9aeYeAg7M/5TzaEKcoHqBZ?=
 =?us-ascii?Q?TX+yfZJUYFTXA8TX8GgcJP7+gG1LvdyTPs5pDNClwuADKTNG4F9OaApHbyRy?=
 =?us-ascii?Q?y+lMV4fIikgfLaYKGkpI3tE4cY09egVvh5uBeP2Upu2aylM+5ki6+ldfPnu1?=
 =?us-ascii?Q?EnV2pA+jfhvnCCXyFPY/bJIjxLmXrT5uk2qy/2daerFDxFaNjcwpLAQWIMKX?=
 =?us-ascii?Q?X7G4yX09RPXmYG/xY8j57KUTG9PndaaMl3msORnKGzuFSiYmH+OaGJnxW7bI?=
 =?us-ascii?Q?s+I/2X2n6uOnmf2EoYBLW+I4pTWvHrAk0IhIoTDlagKu0I1IQXBL?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 058b5cb3-b7ed-4273-28d6-08df5308167e
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 19:43:51.5157
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k2pdIc05cQ9KOPuUiKZ/Q0hUCsB9/jHbaIOZMTGIRRbRkbvFdJDPBiXNZKycs89evK3H9t1B8x7rLRhVhEescQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PPF758100970

On Fri, Dec 04, 2026 at 07:26:13PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 04, 2026 at 10:03:12PM +0530, Arnav Kapoor wrote:
> > Check that FIELD_FIT() rejects values that are only too big once they
> > are shifted into the field: BIT(24) and S32_MIN against a 2-bit field at
> > bit 8, as a u32 mask and as GENMASK() (an unsigned long, so 32 bits on
> > 32-bit architectures), and BIT(24) against a field at the top of a u32.
> > The old implementation shifted their high bits out and accepted them.
> > 
> > Also cover the plain cases: the largest value that fits, the next one,
> > and -1.
> 
> ...
> 
> > +#define CHECK_FIT(mask, val, res) do {					\
> > +		bool fit = FIELD_FIT(mask, val);			\
> > +									\
> > +		KUNIT_EXPECT_EQ_MSG(context, fit, res,			\
> > +				    "FIELD_FIT(%s, %s)", #mask, #val);	\
> > +	} while (0)
> > +
> > +static void __init test_bitfields_fit(struct kunit *context)
> > +{
> > +	s32 big = BIT(24), neg = -1, min = S32_MIN;
> > +	u32 three = 3, four = 4;
> > +
> > +	CHECK_FIT((u32)0x00000300, three, true);
> > +	CHECK_FIT((u32)0x00000300, four, false);
> > +	CHECK_FIT((u32)0x00000300, neg, false);
> > +	/* These must not pass by having their high bits shifted out */
> > +	CHECK_FIT((u32)0x00000300, big, false);
> > +	CHECK_FIT((u32)0x00000300, min, false);
> > +	CHECK_FIT((u32)0xf0000000, big, false);
> > +
> > +	CHECK_FIT(GENMASK(9, 8), big, false);
> > +	CHECK_FIT(GENMASK(9, 8), min, false);
> > +}
> 
> #undef CHECK_FIT

I missed your comment here while moving this patch in bitmap-for-next.
This is .c file, so this CHECK_FIT can't pollute anything else. Can
you explain what for the #undef? If it's really needed, I'll add it
inplace.
