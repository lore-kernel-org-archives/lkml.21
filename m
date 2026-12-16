Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426284;
	b=GrUtojdKphoWIg+kcta5xpkJ9uGvGeHdJI9XrxiuD6fAghG+iylT3/wCZ3N3u3X9bJAj
	 1nb8/qttA1tlyg3oMheWdM95mVW3C14RORZ/InvxyBl0THUdpdXESGBZsbnNTDSIFYAqM
	 IuBY9DCuCy7SDtduQ2eWyHEt7XwfXWiuyCaW/6+FzVliUGAKCGC1N0z17oJt6AWjQwtOE
	 HfpzaO9BQIH6EGH3IygyWwfbN8Fe3MDhDi9GsqOvGDO6P1cDdcHKhqUDH9zJn7ZkLz40L
	 e6A5RN5KOHUUnMU4Tm9knUKlR06KbOK0sLf0Y2J3JIHzFQ3TmYimYA2bZZvMmW7XJOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426284;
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
	bh=Cve8lp4adDQHAorq92C0oS5MhXsqUx3mYtbJHESWVV4=;
	b=XD3LNDGmaz4MXMValy1TtIrkQlIk40dD05Zf3XveMLWDMqx4rL86XRqSlUG5IFpKGbfq
	 dPvke1ABRc7UrrfdDthxSFam48cS8pKmvfzfSagDbuh0UqesG1vtFRbq8XS+bM0WVAyIm
	 edq8KFh5LqX29KNe2f90SbEwD1uaR/M6z7Ep+X5wla7/aztrLW6B4b9Img6zosFL+eAE+
	 VDESJ65Fozb4t5CDVwIJ9xuyL3MpMQ9KWhcAs4t7xW2RMwsl4YZI9x0jcJTQ55wAiFcv/
	 RrDWh+z0w6hjRM207TMPkxgIffhpZ1fWtm4M2LPdoCOOTUny+c03FtIwF9QMG7DNPIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P0w9PpMj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F311606A31D;
	Wed, 16 Dec 2026 13:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F311606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P0w9PpMj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797426284; x=1828962284;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Cve8lp4adDQHAorq92C0oS5MhXsqUx3mYtbJHESWVV4=;
  b=P0w9PpMjUwtM64c8bhUur7kFRW5SjNaMSSNsEl3pML9odjJL9aTsHakT
   P2H5rHRzipy2C/wdsWYtE/TGquvGDaFnHXYEDws+SCLOWFzkMwnaRQ6oV
   mpDf2P4CH0TqV8GAnzvaFwnhk8DOGJtpqPjbUiYpfwbpBas2Q6uJn91aJ
   7yPrl++1XkkGpf3XX62/AxN5/XTXtS7xPvMQCTi2a0ktA8vqjwLB9RBhj
   iPyQkMfyO5E+zVqGr0HRTUxbv7Mx8zStXSkOeVkSBlINeQLtk+xYTrmMF
   qaGINSe2D0Vb4YBXEphTVvw0xQsy1auhQVp8R1rAOGQX04bMMtwiN9mPU
   A==;
X-CSE-ConnectionGUID: Ck8P6VagTrShq+BKjbXg6Q==
X-CSE-MsgGUID: KTZxFR5yTVKoWHRexkVo0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6389820"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6389820"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:04:44 -0800
X-CSE-ConnectionGUID: 8PmwzD0FT46G+n4viIyrUA==
X-CSE-MsgGUID: G/fTmqJBTAGL3mb9NsfKOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17288214"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:04:44 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:04:42 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 05:04:42 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.45)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:04:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bcCZSV9Hq3w0uR+glD16A7Trj8mcVZ0UIgyJ8SXQX4fHQpNq9wkbA4ryq+FAZOqyVDZHv30eEKGh+hD1dxA8DGigNEHYXX/scQo/eVjyp23HbMMO8dIk+tajPWSLr0UsAUuUVfE5541Ouvjl14nwmN4BSRsDECnCgAzt+4LaDo/tCiya+5NikTfilYR+qia7i51k+XtcQNf1KJGj119u6q83ms/PdjUTIuFpvjFRUa/Ov/NSXoXT6p9nDdGWrNCaGcSoZudkzsbiJbOgDoKVeQJXACc3m6/lh/PpuPgKIEDKCBjTI/OtLkrv8Tn5Q5jbV2bXnvQK0Zp4iMKuMFNasQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cve8lp4adDQHAorq92C0oS5MhXsqUx3mYtbJHESWVV4=;
 b=KaFDgLOeFR3vPXtDCo6dLgWom+BLAnhxRZI6fZ+5LNIJ6jAUu0cf4f1nd8dTuo47GG7imXGSF60+HNTc1ZCRzFztyGPr8TY42MViVNAqn/kiJrBW8bQ6XO/GFIspesMFe7N45t130CGDNa0LsnTZpxdiMUnaE6M5P97rUXhClNQOOpVSJbvMiU9l/QB2M53MjRQ0WlPfQC9igkrVtlb0ud6+k0ZfyvEZw13bNTqAXjdtbr5anI4UvcAFftQBIaEt2d9pm6WSh/NavzaBWXnM8lKdsnL4svHfiQaJ8uxeyzo55rKANiOEba9BUhQLw0z14DAvX3mhKuBNlrkpSjXy4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM3PPF63A6024A9.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f27) by MW6PR11MB8411.namprd11.prod.outlook.com
 (2603:10b6:303:23c::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 13:04:33 +0000
Received: from DM3PPF63A6024A9.namprd11.prod.outlook.com
 ([fe80::5764:cf1b:d552:2b14]) by DM3PPF63A6024A9.namprd11.prod.outlook.com
 ([fe80::5764:cf1b:d552:2b14%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 13:04:33 +0000
Message-ID: <3dba8ad4-a870-45cf-a5d6-89927a9007fb@intel.com>
Date: Wed, 16 Dec 2026 14:04:28 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: linux-next: manual merge of the sound tree with the pm tree
To: Mark Brown <broonie@kernel.org>, Takashi Iwai <tiwai@suse.de>
CC: Kevin Cuperus <cuperus.kevin@hotmail.com>, Linux Kernel Mailing List
	<linux-kernel@vger.kernel.org>, Linux Next Mailing List
	<linux-next@vger.kernel.org>, Pawel Zalewski
	<pzalewski@thegoodpenguin.co.uk>, Stephan Lensky <linux@slensky.com>,
	=?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
References: <ayKK1ECqBRTQWvIU@sirena.org.uk>
Content-Language: en-US
From: "Wysocki, Rafael J" <rafael.j.wysocki@intel.com>
In-Reply-To: <ayKK1ECqBRTQWvIU@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: WA1PEPF0000AE39.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::6b5) To DM3PPF63A6024A9.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f27)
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
X-MS-TrafficTypeDiagnostic: DM3PPF63A6024A9:EE_|MW6PR11MB8411:EE_
X-MS-Office365-Filtering-Correlation-Id: c481e3ae-ccf3-421a-da01-08df5b7520ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|261026140227099003|261102123227099003|261028144727099003|261021121427099003|261022105027099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: xe6O/xNBC1hVdLbJ44sn74L1ua9zkJKtO/NWLiWgrX3Si3a6+yM1/ez5u/mD7yAzxtTQjNczOqP9KiHHthWT8wFHO63txuic6XVFqwfq35ZiZVJ3aeImx9yGT1lcJCJnQLxby/Zx4mSUaQHimRaLMowRIAan2Rf4hUDo/f2GujaaQAmPD4dwW7CNpT+GG6U/hBLoNuGprZW0BcIj0eyU+Uopnf9uf/IvSg/JO27CA+L04zyuS5JBTVrbQoplk2/KGZi8UXHkWz0/qyWScS6nkpATy7Qkzk9N2mcGmLS5P7mHI7n21lgYl7Vh4Wz6FaUyccQv8aXUflHzOQJprfUN6z47mBt1jICU+e5tY7eKpGvolWQ1n78cVOFCWiUYIYE+8sOO7cyQ9XIEKjxR4xzxBR7RcREi6iZ+YUaebGpr2LiEpdOLupl/sx3MjTZakXLiLvrEWW91bN04CaBRaxm+tCgayBWa4//QsVqafvW6dUGEpCYpkzycjoSWVmKZyWnGwT7bGfV882PlH1Md8zjwLz2G2qMYRJUaUqq0TyCNvXLLeNTT0iZ/DN0LW/OHOylnk7PCKAahvZwUS4plqUpmZfTiNWHCyykDKKiczDrb+L5HlA6uaNVk7PnVyt57KYgCkVuQVMfONKtHceuqva0ETDmyuSK2JH8bUjVHLEevjUs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF63A6024A9.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c0VtYnh5YkVuT25PYXkvUlNGQzZ2WEJ6VTNGUmxLd0JFT1RQY09sYTFEeW55?=
 =?utf-8?B?UWR5ajhDMWxDdU5LL1pZdDJhMmJlTXBycHRGTDAzeXZYSVprMmkzV3Bhblls?=
 =?utf-8?B?dmdvVVljKzNpU1l3SE5TM1JCVTZMUCtnNDlHOW04RE9QS1hGMThzc1JkVG95?=
 =?utf-8?B?a0krTXIyVnF3Nzh1RzFmREQ1UEt1WXd4T0J6VHFpYkRWdEVmMVNoZXE4bW1E?=
 =?utf-8?B?Y3RaWFpCRkE0Z2diL213MUxqWjNMc2E2ZFdSRVl0MFh0ZGdnS2gvYWF2b0lq?=
 =?utf-8?B?WWFUY3RjRGVsVUpoTG43RXBEeHNpTVRWdDdURUVmTk9iNmFzUDh2ZmpraGMw?=
 =?utf-8?B?TkZXeWR2RXpodmNnS2RRM3BsQ244UEdMd3hHSXBTSkZOZ3lxNFJoWXAwRDZN?=
 =?utf-8?B?dzN4RzR5RW1sWEZPeEhXY3RDaHl2RENYYzVteDJESTRCUGdzbjlhQ1RKMklw?=
 =?utf-8?B?THlNUFZtWVVrWWtoeUcwMS9ESjhEeC9XMkFuM0NuS2RwT1RLaTMrTXlmWjZk?=
 =?utf-8?B?SkFjdDFCYnRtREo2Vlp2c2dUYm5KbGQ0cU41SkIrNkZBRWxZSGViY3dDSHRL?=
 =?utf-8?B?c2ZrTFprZklDbEhUUG5zTjNNMG83TTVOREpjNko0U1ZBQ0ZaM3dDSEUvdDU5?=
 =?utf-8?B?blhpQTFyZHpwbHNISTdqSDJVRmJPR3hjbWx1bFhJci9YckVGYThKWWxkY25B?=
 =?utf-8?B?VmVOaEpoUlhFSmZ4RmREK3hZbFN3em9jMFFYM3ZtS0MzYTJveGdOVUdYRWhB?=
 =?utf-8?B?NUlFbXVEck1DOGkvaDlFTTZWVnNkUXd5ZXhCdmlWRmkycFdydWxUMjhteU1j?=
 =?utf-8?B?TDlORUJLTjkrQUFIRUd5NWZwQjkreWRqQ05mUXROaEF2Wm45Uk9adVl6Vjda?=
 =?utf-8?B?MG91MDgzNENlemN6V1JNMjhUNmptQnpXbzNtdXVXRXlnVENLdDc3dHJXdlMr?=
 =?utf-8?B?VFlJdGFDZjE3Znc0dGh4SUZldkdQRWs3bVFCR1p0aEZHM0ZoSE5QMFRJZGhP?=
 =?utf-8?B?L3dZdEhaSjVDcVArYkRrR1VneTJiVGRBeDBSZ2d5TUVha1pwSmNoRjZjZFlW?=
 =?utf-8?B?eHFuck9aZVFJNHh2WnhwVk5rc2V0UHRQbDFwT09zT1VxT2h0YWk5UjBWancy?=
 =?utf-8?B?THVVejZ3T2dJOTlJVTZUd252TitwclZ0Nkh4NjduZVcveTN5dGRXd0FlUVRs?=
 =?utf-8?B?U2pIRDJmem5XRnFPRHNTdDZKT2s1SzFOR1ByQkZFbTlpZUVkRzNrWGxYaHV3?=
 =?utf-8?B?MHdZS0FqVmRFaUR0V2NlaEF2N1BPbnpnRFJDcUhnU201VjJuQWpDYVdURzR0?=
 =?utf-8?B?QzIvWTFqUURUa3h2N3FxRUFyeC9OeDA2MG96WWpBSVNwTExkM2JXdVN3ZFkz?=
 =?utf-8?B?OFo2TU9hTS9MTS9lM2NNYzQ0cVVSTGE5MWhINm9mUE4wM1NJS3NmckdDa1hB?=
 =?utf-8?B?ZGZOZ3J4Q1R3b0RFVmg0S0Y2aGVrQzFnSzlIL1dzMTl5VFJVbThRdSsvZlRW?=
 =?utf-8?B?MDFHSWpUejVsZUpDMEx4N2xUZ1NvSG9ISEViMVdOYlRSdkdYUkRJbllzMTN6?=
 =?utf-8?B?WCtsYXUvVWFpc1dNSnZoS2owYkVDQnAzVStrb1JreitEZ1pJK01MYzVKOGVk?=
 =?utf-8?B?TDhISVBHWTMzZHRDU3lYTWlJQU9sd2hoaC9UL2tEODkrTkdCM2h3a2krdS9a?=
 =?utf-8?B?S1NwRzRwZ2s1WjVyZTZmdThTNFowMlFHRXFUQmhoQWs0Tkl2V2hUSUp4ZXg5?=
 =?utf-8?B?ZnljcG1GV2ZKN1FBUnplQ1M1S1RTNlZpSEttZFJRU09LTXVMYjd0SFlraHZH?=
 =?utf-8?B?NjhWZGFyT0Z6UkZTcExLYk9LRnRHeCszL0N3WkNZTi9lb1F2aDBHOSttWTdU?=
 =?utf-8?B?bjhqZ25ybkVydE9sRzlHTnBybDFOdWEyZW1KMktsKzNXZjlOdUNGSTN4dFpF?=
 =?utf-8?B?bjR1SGtDQlhkTGFYODhDWDhJbWFBT3hQaDI5RWY1WlFBMzFXTGlaNCtiT1Bu?=
 =?utf-8?B?ZjVVWFdOZ1lMNnJXYW1iMkI5Z2NyWGNPbGZFVkJjZWVWZmV6UnEydXJ4dmti?=
 =?utf-8?B?RXhvaXQrUWxTRm9KMDkwcW80eG5NRjhwZmRaYUJLUnFhRTF3OXZJOW9BY1Fn?=
 =?utf-8?B?Qjlub0E1ZENVRHR1T0pzdVI2YUgrTHZvRHJNWW5EUm83YVBoK0FCbXdEVkM1?=
 =?utf-8?B?VDBTVUZDM0JSTXRUcUVjbzBCam1zbUtodlh0c3o3QlRnenBwMnUwOU0yU0dH?=
 =?utf-8?B?K3U1Q2pQSG1ycTYrVXhEZnJpSitvTGVTbWYzWHdUTkk2WlZUSVVUK05OWmdE?=
 =?utf-8?B?M2VOYzlRMjgyTHV0VHZOZzErMGZBd09JVGo0STBiRmU0UzZVVlBGcVpPTjgr?=
 =?utf-8?Q?WK4A34aRNut8hgDY=3D?=
X-Exchange-RoutingPolicyChecked: HbOH8YKZyyjqR5J8wAobmkEIrOXwbYSNHjD8qzHJVGLdbM1BWhsl6rDb249GwSfVGwIKOsXldKmYOcgK+PtUOvU8bv6jmX670xA2lOu2BocTfjMIdKksTv3KrJ9a7RiFhBOfOlgV8xGb6lnFSmu6zpfLVE2LBO9Gx08qSfvURFidg5lrzYXG5SdTeQzLEGUc7kClxwJRXx9AShj905SLAVIGuxkW22LBdmYEWCnNnK6SGvnOaG/BpsCkDWBFz4q0c3dpJJcMyEDx80BT543FhTDnvPKnOqvYPvI9vgD9ypfzdV8tm/rx5YSOv4m7wDZi7mKYkj8ZCrGSMw47D3C1jw==
X-MS-Exchange-CrossTenant-Network-Message-Id: c481e3ae-ccf3-421a-da01-08df5b7520ce
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF63A6024A9.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:04:33.1646
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D5Fc0acm3/pbELF/k2MyahSFydqbv0KsB2/tHu8Cs/OTVotqYcB1XUvEb29FS2997Wm1PUk+FUJ7DX8SPJS/ob4glBwtQgGKpcGRC0DUSCo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR11MB8411
X-OriginatorOrg: intel.com

On 12/16/2026 1:57 PM, Mark Brown wrote:
> Hi all,
>
> Today's linux-next merge of the sound tree got a conflict in:
>
>    drivers/acpi/scan.c
>
> between commit:
>
>    6af49746dad26 ("ACPI/platform: Add MAX98390 to serial-multi-instantiate")
>
> from the sound tree and commit:
>
>    7a3eb8c45ff17 ("ACPI: Use named initializers for acpi_device_id arrays")
>
> from the pm tree.
>
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

Thanks for taking care of it, the resolution looks good to me.


> diff --cc drivers/acpi/scan.c
> index 491765ce9b3a2,88fc8de616908..0000000000000
> --- a/drivers/acpi/scan.c
> +++ b/drivers/acpi/scan.c
> @@@ -1821,20 -1821,22 +1821,22 @@@ static bool acpi_device_enumeration_by_
>    	 * by the drivers/platform/x86/serial-multi-instantiate.c driver, which
>    	 * knows which client device id to use for each resource.
>    	 */
>   -		{"AWDZ8399", },
>   -		{"BSG1160", },
>   -		{"BSG2150", },
>   -		{"CSC3551", },
>   -		{"CSC3554", },
>   -		{"CSC3556", },
>   -		{"CSC3557", },
>   -		{"INT33FE", },
>   -		{"INT3515", },
>   -		{"TXNW2781", },
>   +		{ .id = "AWDZ8399" },
>   +		{ .id = "BSG1160" },
>   +		{ .id = "BSG2150" },
>   +		{ .id = "CSC3551" },
>   +		{ .id = "CSC3554" },
>   +		{ .id = "CSC3556" },
>   +		{ .id = "CSC3557" },
>   +		{ .id = "INT33FE" },
>   +		{ .id = "INT3515" },
>   +		{ .id = "TXNW2781" },
>    		/* Non-conforming _HID for Cirrus Logic already released */
>   -		{"CLSA0100", },
>   -		{"CLSA0101", },
>   -		{"CLSA0102", },
>   +		{ .id = "CLSA0100" },
>   +		{ .id = "CLSA0101" },
>   +		{ .id = "CLSA0102" },
> + 		/* Non-conforming _HID for MAX98390 already released by Samsung */
>   -		{"MAX98390", },
> ++		{ .id = "MAX98390", },
>    	/*
>    	 * Some ACPI devs contain SerialBus resources even though they are not
>    	 * attached to a serial bus at all.
