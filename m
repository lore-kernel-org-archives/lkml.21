Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920018;
	b=clEYhtfazsE+1qpv2GNgxB9IdB+JoZbiygx1ukPTUuMp6KUk/L+5WhZAaWZhaAupSwHU
	 LNQjioeMIf06s6qQDIjJvJGCtswmMLlw/MV1IRMkLe/+91Di86rPMXv6VlqHJidEwvC/t
	 urekEQCHHlDKsOT7AyZnvG73Z3vGIEiZ9p0+2OHYO72ljuPaZj4b08/5Ea07N00Jyhevy
	 ExPqHNKvDC/CC/erVKEBz5IInmi2l7lSj36o7prFX2pEj1zqyJUB5OcBWhvUuNSzy7YuM
	 vPjPiczrbkUQYNUwnw7DK0v8TkmXeNFSTSTKEL2HmulQWag61SPGRrZuJ/559X5yPvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920018;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=CZIUFVGkV7GYNi69RInbj7bIoV8tBeIr4QucCL6/+xo=;
	b=kyV4Zbj9M1tUWnKg9GGhiKEMV0iS0BWFi+TDfBHtsn2hiaYDoIfzpRud+JYftg5SZyZ2
	 EgDNRZ81ClhceYQfba7hOzmTffxQrBO41zHL6hl7IiTa/qA7hqQvCoX56o1quaKNrsdmb
	 K3CRCuKpwebEuQu1gQIbkUN+RXVWqi/UlCq3GcE9hxJ2XihJrmwPIJk4scHaGj/y5ygMl
	 FUBjPwPxOjBfZCP7JvFqWA0u/LfIiwY3LDsTOjTJvGxvztdE1CGm78vS10nsEAaP2+tKI
	 MWVfcua+5keeR1WD2bbw38lip9jdSDgy+ArhfDt1kldATzD5ZSWJdlBKrTRt2azwTXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V14VmACZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF21B606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF21B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V14VmACZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796920018; x=1828456018;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=3E6tGCZuvgM77G840w5s9iAQL+f/35sMHFBkyGXH7PU=;
  b=V14VmACZuOU0vcAxqWMBP9unQ6K1XCNhRi+b+Fkdlh44yqY3WO2Vn603
   7lQBTMKMxWXqm6JXItGW8MWDdqOZx6XdDJY+dSQbGoIyOumx+6kBt5suZ
   eiOp41hZ2Beu4k5qGy4mfaF1GmWBRoV5Sxmy6oxcrUvUOSPBW/Scjeqra
   L80o5a+88b5XXfePzjhgO5FGtn8V6CtYl7QN5OYjqyCSLa9bJW4WT2c0G
   +EGd5HhqmRFfhggiFDbnDTixahPNOWa+bsqWLsxy6gvxWxXgeE5b7JZXx
   p0+ZAjPgHxV4r+vf6CSSHilVZau7hEcvj0x8lpeigoN87BEaCImp+SlSp
   Q==;
X-CSE-ConnectionGUID: e2Hb8xJ5TtSChX6j/85EfA==
X-CSE-MsgGUID: wikgAYDUTQiVEX6wwL5T2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="680174"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="680174"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:26:54 -0800
X-CSE-ConnectionGUID: I4WGeyUSTXyiG2LBsopM1w==
X-CSE-MsgGUID: AajXAovcRYauuxgTrg1YRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="16034812"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:26:54 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 08:26:53 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 08:26:53 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.41) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 08:26:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ic2qQih448gYutYyE+I8pRalmf1MIe9XP2XdipzofsxZBs3XM2pTyMzvDmAJt0yuv7I93LK0VAusP7eoePY+dGoN1N9hE4tR7UkGvo7ASSja6Qyz6NG7nja+fbDzUhZSCXHNWkiMTS13ZTu5vuyYeU6u6j0vLqh2yN8Y9HxzmAQUlxnrf6tDJZbsexq6rk5rh37dEHGH0YwnW1HO0z9P5fCba5gq4eX+ws8oNFmBNxuQk9QWFUQXVtNatGIix+nc99eaxyvLExO2l2+2hbVT2yQcRSDu8o1afzObGK3rDLcvniM/b3a9wZY4FEpvwqF2k2ScxPDqw641S4PYMuedcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CZIUFVGkV7GYNi69RInbj7bIoV8tBeIr4QucCL6/+xo=;
 b=dtODx7bWlpEcvRsklg9mPMo3VvA0fEtnNimSW3kjSFO//Lhc1oiBZQMMOf7xhQn4sul65UPbKM2XfIX135nxHg9TwvFF8FPYzWYCrxUtXyLX/u8OYAg+eUAWKRGTU4HjQ9KbG0mRFOVmaG+wXs+rm1C1DRsLSxVDfMArXkSSUH6NFcllonKfuEbRd+Jan5TsMH4pYRpTTmpt6sgIPfivpZtIuy2i2FCp6gsbnlsRtM9wqH15wAqU3hXCk9hOjkq6eCmCtEvvt+mdnfNZ6hTfTQRQvLhEfNo9W6hzOCts5KmBwMobJGuoYwd//wu8kM30SztICHS8lkjjQ8Ux44fvmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by SA3PR11MB7486.namprd11.prod.outlook.com (2603:10b6:806:314::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 10 Dec
 2026 16:26:42 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 16:26:42 +0000
Message-ID: <f8973a74-b6b8-45e3-9155-f842ccc0dfca@intel.com>
Date: Thu, 10 Dec 2026 08:26:40 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] fs/resctrl: Use open-time credentials for task move
 permission checks
To: <x86@kernel.org>, <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>, "Dave
 Hansen" <dave.hansen@linux.intel.com>
CC: <Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<ben.horgan@arm.com>, <fustini@kernel.org>, <fenghuay@nvidia.com>,
	<josef@toxicpanda.com>, <linux-kernel@vger.kernel.org>,
	<tony.luck@intel.com>, Hungyu Lin <dennylin0707@gmail.com>
References: <20261208102742.26817-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <20261208102742.26817-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0124.namprd04.prod.outlook.com
 (2603:10b6:303:84::9) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|SA3PR11MB7486:EE_
X-MS-Office365-Filtering-Correlation-Id: 8265c511-26ee-4fb1-f0b8-08df56da5ff2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|366016|23010399003|376014|1800799024|261026135527099003|261021121427099003|261026121527099003|56012099006|261026140227099003|261009223027099003|261102123227099003|11063799006|261021123027099003|261028144727099003|261022105027099003|10067099003|22082099003|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info: gHgm6arBBgMDS7sdoHCkYgJCsYxzQZKEQVnvBoJbAlaMxPdVrA6AjZsBdcLyM4WReH36Rowiz12WjBJw6czN20fewUNA9FQTm5D1TL7XwaHvrQmS/PxnxGdB9tozyDIo4AGnID1NvCpr8xuKdt4QIlPjbjq+YmFM9tRUQXsXPgvi4w0k/s89RxTWvYcCijuLBiq/Tj76+0cXmjKVFu2tSZv3Pc1f0f8vKjJ0Pi0cXZnji5EUnlZ4GfH8hrQ3OogLCOSNgP5jTvjrpMvMZ+ILn2HD168Y/B7fdqN+FUQyBf/8GpIe6unh64aZ9Tv0/a9hDQMJaa9zphvEWBmcoPnVsww7x+7hPL8PaRoXR+cGXm+30yZCz2HHCmVGdLh7cS3+VaxeB5UHFKEHxMaRcPAc6yYCDMrMmkxCyWlExOmcE2+p0NccwZpnX8tvmiUiCxyNXC1wDap1BnlHSUPpaEETzmPUCWv+qfyVZZWUrG728xuiMj54feX2PhYzFpdjSX2z4FIT+31610dcHQjOduXs/OlHjZPlTmVQMi0rl/y3CefXK2Yw2ZZ6z4Y3RkqUuSKEYWZDZ3htzQiUvylZXTbecrjp+BZ6/Tx/qKOb34mRji4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(23010399003)(376014)(1800799024)(261026135527099003)(261021121427099003)(261026121527099003)(56012099006)(261026140227099003)(261009223027099003)(261102123227099003)(11063799006)(261021123027099003)(261028144727099003)(261022105027099003)(10067099003)(22082099003)(6133799003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QmFkeml5ZjMyOXoxVDdRKzZTeTFvZUdKamt3d0I1ZUxLL0ZYSC9McG5lcnhI?=
 =?utf-8?B?SjlrTnFMeVBxNVFPYXlkWUcxa21FMURmY1JSbGlMQVR2TWxtcEhlanA3bjNV?=
 =?utf-8?B?Q1lHSWhGSlNYNkdRdzhQclU2Z0hBRDh1UTllMU1zYjhHdjFadG1hZzRxeVNC?=
 =?utf-8?B?ZHdqRy9kd1U4cVlKcDNlMjBPOFZqWm92SHM3R01aaVE3OU9ydU5nRnBLUmVE?=
 =?utf-8?B?d1k5ODdwcGUrODIyN3lRN0MyN1piOERUVWRMUzdZRSt1TlRzN1lmWU5Hb0Zt?=
 =?utf-8?B?L0c0cXdLWWJzNkx0NVYxYStDb2F4RU5sNHlIdjVJM2hYL1FIdXQyMjFPQkdK?=
 =?utf-8?B?NGZjdlk4MTR5RU9wSFBGSzEyaVBCTkZjNXZQM1NpUmRDWklESng2cFFjVzh5?=
 =?utf-8?B?elNpcGMwQ0RXQlFvUzYvemE5VnJnVkU0WGZlSjYxTHViaWx1TDBUeGh0dm1M?=
 =?utf-8?B?UkdSaHdqVlB3K0ZPNVlsNEk5M0R0YTFBd3B6QkhSckE3akJHaGg5MmpjQXF3?=
 =?utf-8?B?M1I0SExicEV6MjE4QmdvT1c2RE95UGpMeUV1TXVzcGR0WmJIUGE0THNFQjBv?=
 =?utf-8?B?VngyM1BIYWNBYklOVWxJUWFPNzRxTDQwRHJhU2FUdHNaTTRrTWpTN25Fb0JK?=
 =?utf-8?B?TEIxNnpuVEZrWkFLbVM0Z0hPS2MyWDdnbWtENU80blVTWm1xYWMrN0E3MDRz?=
 =?utf-8?B?NExrdmRWMWtRejMxWUJEYXFsbGRYWnpxd0VrQTFkR2xSd1lhaWlhaU14a3Bl?=
 =?utf-8?B?eHg4dHNZbldBNFd5Vnowa2lvRS93L1RPeHpBMUN5aEtUakJ1V3lNVDcrSUR5?=
 =?utf-8?B?Y0wvTUlVeitHVU9CcnFzWkJkSnZFRU1IWHBrZVlSZytOWFNSRnZwdGdHREgr?=
 =?utf-8?B?bmRVcUlzNGNMNUVWSC9zQlg2UnMzeVZ0ZFovOE0vSUV5RHNHcnY3K1Z5QnQv?=
 =?utf-8?B?NWpjM0lkTUZ0T2sxcHVnNmZVQ1pFbkZSU2FQQ1Y4L1ExcVRnckdYdUdWYjBv?=
 =?utf-8?B?S3NWdE4xcWgvR1ZVSmRIdkxTRVlPRVpFMnMwQUxZYlBwWWcxeXVzZVFzV1RL?=
 =?utf-8?B?TzRwTGhNNFBjWXpPc0cxZmVPR256NHFkYkVlY1hQWkVCUUpUMTg1V1g3REtZ?=
 =?utf-8?B?MXN5QXdpT2VLa2dOTTBIK0c0VEg3MEtmUmVjMWtLcUVuSzh3MFhNbzRCNHZt?=
 =?utf-8?B?MTY0UVJwYnJCV2oreEduRGc4ODdiSlFOWm5NWUl1V2ZpdlBwemt3K29Rak1p?=
 =?utf-8?B?aVV4MUNpYW1KZjN2NjBZa2FZNG1VbzIxNHpHell3MkRWLzh2S3grS2lkL0Fr?=
 =?utf-8?B?ZmVYVmZaMzdSdXpaYXdhbmc2WDhqUGZRVVBXT3ZWVUxCb01nY0dsRU1NMnZP?=
 =?utf-8?B?VjY3OGJ0aHZBMjFhUG1Ubm5HWitEL0k5Wk1OQ1RQdmdKVWYyb09rdmgyNzF5?=
 =?utf-8?B?OEorbldNamxyRkxPeWMycTB1UVlncE12Szl5TGpKbU03T0ViN1ZjRnRYZ1NE?=
 =?utf-8?B?K0x1ZlMvQUpWWFVpTDNDTGswZUVjdGt5cTRkWmJMdEM3NFJJNzdCcUJWd2lz?=
 =?utf-8?B?empRUjJhR2lmSGgydlkzRTNYcXZlUzlaZzd3ZzFFWUNBYXE2RWlkQ0MvN0xB?=
 =?utf-8?B?WEpXY1RFTmNRaW5TeHZYRzRGVElMQWZkRXMrN216L3FMd01aL245VFc1aGFM?=
 =?utf-8?B?UXBIVUtRcGVieVZLMVlIVi9BU2RRYnlNWHcxNksyRkd1US9YMFVVc0p2cXA3?=
 =?utf-8?B?eEZhbEY0NSs2Q25IYUhwQVVYK0JZRFd5WmdwVlZnSXI2YVloYTJObEJWWnh3?=
 =?utf-8?B?dEhZRndOWEcyUndmQmQrRkg1UVozYU03cTNxR1RHWXFQM01zaUgycGk2Qk00?=
 =?utf-8?B?a0d2TEptdTlyV09FUVprNlYzVThxNlZhNDREMEhMdkRaanN0SkJBUTZzQmVT?=
 =?utf-8?B?Yzc1dFA0VE84KytnMHV4ckd3WU03OTVDVTZ3UDZKTzJwRjRWdDlHUDJQUGFO?=
 =?utf-8?B?OUhta25zT00vQUUxL280a214OWRoSlc5VUJ5bWhLVUtNcWxtNnBoSmlCWHE4?=
 =?utf-8?B?S3YwMWxqbGVwS0xnUW1oMVZaWXIrVjZVY3B2UktNcDJlS3lMcnd4dnovQmls?=
 =?utf-8?B?UkhsQndZQWlPdnlDaU53dmQ3K3VNYkpMY0U1bDU2aXYyNklad0ZaVkFwYmVx?=
 =?utf-8?B?dG4xMEp2c3JieEFhS2NyZElSUTlSREpRY2lsMVBDcU50MmU3bU5rT2FOeU8r?=
 =?utf-8?B?WTZIWU8zRDZtUU9LcS9aODZNT0Jiclc5QTRIK0VDZldqQTV1NGtpUTROd3BJ?=
 =?utf-8?B?aERWbkJTeXZXaW43djYzanNYWldCbEFIOWFDc1drKzVFdEE1MWRjTnFzSGJH?=
 =?utf-8?Q?6FkZoTjdu9Ua8UOU=3D?=
X-Exchange-RoutingPolicyChecked: EW327LbtbhswuaSpjq3+NCpRzfGx2WojNm43V9zVTNDiE+vqFSDdtZs9JJVt6F36xiaCC+hYmo7Fz0taRUtLsrjS2KQSbkWTdYa5ZCe44tIGk9AZk9g/Y7tUFU2XBirrgyEF8GEkFY5mSYdusAKyLtO+R8E4wC+K2SXaLeuMJ5GWhIQ8HUz18v9KqzbjLBSNBOtFnij4CZp4/btVZbrV7Pr1ALCXatiUZsd6c5Er3FKrVTZ3nebPIe2KRot3ONur3b8uI7mMxnnRHhv7LusfkgxVbqCDbHiMDrgHKXQoqk/fuNmpXD0zp9UB9GvKhLdf2yauPRIXgP1CudQj6iLPcQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8265c511-26ee-4fb1-f0b8-08df56da5ff2
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:26:42.4528
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /fmO99i9bCxJgMAIE6U+XahnD3jYekutWsEood4NuQYFqgOIhoktMedV8pSKkHtFU0g6hmzTw/ghXtXDOY5zvRBoijNzUiFhjwlQ8n9J1Os=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7486
X-OriginatorOrg: intel.com

Dear x86 maintainers,

Could you please consider this fix for inclusion?

Thank you very much.

Reinette

On 12/8/26 2:27 AM, Hungyu Lin wrote:
> Writing a PID to a resctrl group's "tasks" file moves that task into the
> group. Whether the move is allowed depends on the PID written, so
> rdtgroup_task_write_permission() checks it at write time, using the same
> rule as __cgroup1_procs_write(): the writer's effective UID must be root
> or match the task's real or saved UID.
> 
> It checks current's credentials. That may allow a less privileged
> process to trick a more privileged one into writing to a file descriptor
> that the less privileged process opened. Commit
> 
>   1756d7994ad8 ("cgroup: Use open-time credentials for process migraton perm checks")
> 
> closed the same hole in cgroup.
> 
> Use the credentials saved at open time, as cgroup v1 does.
> 
> Fixes: e02737d5b826 ("x86/intel_rdt: Add tasks files")
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> Reviewed-by: Tony Luck <tony.luck@intel.com>
> Cc: stable@vger.kernel.org
> ---
> v3:
> - Based on tip x86/cache instead of linux-next. The changelog no longer
>   names cred_ids_allow_move(), so there is no dependency on it.
> - Changelog reworded, commit reference and tag order per tip rules.
> - Restored the comment change from v1.
> - Added Tony's Reviewed-by.
> 
> v2: https://lore.kernel.org/all/20261120090022.44526-1-dennylin0707@gmail.com/
> v1: https://lore.kernel.org/all/20261107093253.62518-1-dennylin0707@gmail.com/
> 
>  fs/resctrl/rdtgroup.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index 443b41a4d467..920ec370f7c0 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -725,12 +725,14 @@ static int rdtgroup_task_write_permission(struct task_struct *task,
>  					  struct kernfs_open_file *of)
>  {
>  	const struct cred *tcred = get_task_cred(task);
> -	const struct cred *cred = current_cred();
> +	const struct cred *cred = of->file->f_cred;
>  	int ret = 0;
>  
>  	/*
>  	 * Even if we're attaching all tasks in the thread group, we only
> -	 * need to check permissions on one of them.
> +	 * need to check permissions on one of them. Check permissions using
> +	 * the credentials from file open to protect against inherited fd
> +	 * attacks.
>  	 */
>  	if (!uid_eq(cred->euid, GLOBAL_ROOT_UID) &&
>  	    !uid_eq(cred->euid, tcred->uid) &&
> 
> base-commit: 2a93af75384b7e95d62c5a9a39e13573e2170ec5

