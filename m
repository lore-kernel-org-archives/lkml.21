Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796240827;
	b=h55kn+E/4gFAYTwkPOu1tAu3ghlDkyNf1XHlUqzxadn32KFexNSZsThx3GKwyOARbYKV
	 yWyuGH7Dr9jS9slWWHaL///a0dsW/KpN66pQZkrXDby9uC0SJk5//Twm0J9FJcONgRnPe
	 BTNdR8waYyUd6bWmkJ+IOu4NcjifsEraZKjl/7Uo+Zb1a4JnGlw0mG1WqutJTtU3B9/j0
	 jW+XzejgIqeGzQ+7/UM/Z0gQBPfoKW2rD27Vt6o82lA3vUvtLPz2BIQ365aI9IlNmBK3j
	 ZA+5WsAcswIQUTjjvfKILnqjMc3nJn21pnQQXQPbwYHenmV5JNhlwmPQEuIytRhK4KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240827;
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
	bh=mBYNuV4IUyljac1Znxzyti/0p7I5rCTNuu3L1PCQN+4=;
	b=SVA49ycNk2OoGOadAzF/Vk5ME9hOhRGbfQ16FxoQo6jokyS4mx76AcOlfCqvaxmbCek8
	 SilvgWXb6obXAOLBmin0T0UGmyNGGC5EEV48yxEfYUYXQcYajOoIDjL6AlbGdqAk4OjdW
	 D6lbGXIRaS3wEcbWNw+DmgCMfTtyzKhxsCnmsqgpZ92SixPN2KmV55/X85+BsOArjNEKW
	 MfrjL0NXz+DXQOddRxew0bTWvl/E9jGfcMOoZUxOQ6mLIS76e7apJdg57tk9Wk+tAA2tg
	 GKJKUnfCTdiPIiLZBJpushQxmrDB/8tqYPV7J+LzNL1xkAPOs7ZFFQw1gbKh5SBVUyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IvQxdnId;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6663D606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6663D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IvQxdnId
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240826; x=1827776826;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=mBYNuV4IUyljac1Znxzyti/0p7I5rCTNuu3L1PCQN+4=;
  b=IvQxdnId1B5x2ZlduupcHmT2d9nxLaTHNw1KhiEebRXD2gext7zetFy4
   g+UoVCQyq2UTMyXbOpx4NLtiZPS480apDUaoQPpmmfGUhAo2oBWI8Y4tl
   m+rkF1IJ97tDnd+SABmEKeq77fUm4y2heBeqatMrwG6Ac9aGPQeHaEDqf
   Uh4dprhtbDVftaorA1AU0vIsClOle7OE9Q0l+77mE7JM77TL0ZekdvOkn
   m+i7gMYuXO4Fao1LWno5G8oCSiSvIhRABN6HoBvk46qD1FUAY4dWf73lk
   hgioY0pi3HyhPXa19aSe35EZlLCPIz6tncWycy5B6RMBFhqI6XXG6enLE
   A==;
X-CSE-ConnectionGUID: ysX4BVDYTLucic7R77vX7Q==
X-CSE-MsgGUID: UAzZbmS2RnSczZuoDR5M6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5219407"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5219407"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:13:16 -0800
X-CSE-ConnectionGUID: BDZ6/4BPRvCO/kE1qJEgow==
X-CSE-MsgGUID: QxJKwxreTu2eA0Qim4InTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15243076"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:13:16 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 11:13:15 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 11:13:15 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.14) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 11:13:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tPnHU/ETKDAyzUnkvhxqLH6nc+Keu9flKoRF9cGod5CqPKuwJsbN6XbMbZtJCqdyAXs5E2XHWnowTuvtV/55yssqwSLlEkvxVgJ1LMZFZ9fIHDPbYUV/RagDvL40roVNZoEYmunGT+Eu8xx+3y0o27eLY+TPvBRPRna0bmxfKvGFhJM/D2Nzs68wwyG6lDw0T7HD4ND1AxUTkVHZ+yA9BOXe3FkUFlHHAcrpBUTlZyVX9Iz63QPJECcoB+fQSZAy7nrcY5ImcTv2R6Oovq1aDZd06Ypqg2q4mSJ03rXbvW29jjb5hbixLIxcD13qAxZF4Ykc0SBIizIZlUDY0G++YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mBYNuV4IUyljac1Znxzyti/0p7I5rCTNuu3L1PCQN+4=;
 b=alVfP8BRzPeyyTqLtg4MfILg81FSgjT1Y/SRbzqqiJn0aW9nsrLOahLKMZ36DyZhVrRFAJ4EfB5IanWEoENzl5t1yJrVx3neqAe6vaLcfvdfD/9fJ4AYIzLv0br5MVed0hUs/uAAT+QwSqB2q6cZuu9e4z73YgSUhHI5JALKOhMGazFN1kVreUXMe/dBXNX+lfSdgY1lEYoRaxAEdiidhFE215lCzgGQHwrdh2g/Dp/FW8A7j92s2OrGhHL+X8/Gqmkx2hQtHX5/jtSztTi1Qg9S0QV1f2YsBGsawP/aV07vZNlwMUnFfEvzPCs7HNBfnY9n01tRFc2rrYGsn6sIUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by PH3PPFE26A71A1E.namprd11.prod.outlook.com (2603:10b6:518:1::d58) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 19:13:10 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 19:13:10 +0000
Message-ID: <e9ec3d73-06c0-45a4-ba34-7297c60a6964@intel.com>
Date: Wed, 2 Dec 2026 11:13:08 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 08/12] x86/resctrl: Refactor the monitor read function
To: Chen Yu <chen.yu@linux.dev>
CC: Chen Yu <yu.c.chen@intel.com>, <tony.luck@intel.com>, <tglx@kernel.org>,
	<bp@alien8.de>, <mingo@redhat.com>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <fenghuay@nvidia.com>, <babu.moger@amd.com>,
	<hongyu.ning@intel.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>
References: <cover.1793864720.git.yu.c.chen@intel.com>
 <0f9331a421081ebe65996a19e73a8d6811d5c9c6.1793864720.git.yu.c.chen@intel.com>
 <df4d3bfa-6f7c-4323-aa9e-dcdacfede17b@intel.com>
 <awv9hmHxjGfp0hP4@three-body>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <awv9hmHxjGfp0hP4@three-body>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0217.namprd04.prod.outlook.com
 (2603:10b6:303:87::12) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|PH3PPFE26A71A1E:EE_
X-MS-Office365-Filtering-Correlation-Id: 591a9b5f-61ca-4b82-d2eb-08df50a84db2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261026121527099003|261026140227099003|10067099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: BPk47l7Vylq7H0WSuMuUcuLxv8vTMBQsjx2sEL5LJR/HxlnAVCBJGhEyvpbBFsNvn0Eibj6LAQway2dLY6/ZJN9gyJ5zb5WJ16/wlcMloOyuaVUHCUTE2NV2U4RmMGWI+Y65M/JXvwlPRHQYdCYFN3l6+qniKmwLfgwHHfC0fHfv2xW2M0cTwxLYHlM16K4F0D+lVXTPDEwnLbp+kKb1FAvgUNZqQyUqUg9UAeXasm3XltTYSRWSatXBcULDU/qck7ToOY5VVsYollq4fUfpLJCMMdZROTQKZovFqugqb6L+syHKaJza+9H83RMSAyFIQk6wLppFHuUdiJ7wQOmiQdHg/LPuHQqGeWmrkhiXC1NDOvY9YKFNzvKVoYmn3XhvEqcr66szK5PKcvu7McMP5HlSEmpdizhA0G8UIPdi9jIvptKcai8Ot5Pm+XSGwhFYhTHEINaC6GzNO/LFCEgcdfOWZeP21HYrxpcJFn55PrGsTp1kMnlXhETZCFVxjyR/tRGpLrDH8vZS6hxhFAkaYUB+XmXC5ViMUvkDaNBtff8LsEPswnBcUoYbkOMIfagLjaWh0Q9hE1Tl/zkdxJkNBMbywbSsrc7JMkm65yGUbfZxNUY4jlbwL6PNJDViRgrlp+7TYlA2ca57q0AZCIOb7Agl+HJzos2UHhqt9jjDkNc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261026140227099003)(10067099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eVcyeUk2SVEyanhNTW1wTDgxM01DSXVYRmtVNFhUTVBZRDVwbDRlTTErdmJW?=
 =?utf-8?B?RjdOTFNJWEJBSWV0TnNhcTlCa3JDYUdkb3BZN1B6SVM0TTg3NkVCSlZTcVhR?=
 =?utf-8?B?bkw2MVRxTHlCN2N4bE9HSkNjazJLYWNBWk9uSkhuWnRWbGZlbUlwZTJuTU53?=
 =?utf-8?B?ZUNDU2RFTFNIVkRMQ2xHeWljaHJZTVcvZDFzeWw5OVZBbmluU1ZIeE5kMi9C?=
 =?utf-8?B?RWdOeURLWk1pajRrNUtKNVJ2QldBY1phTERmdStJNkVIaVhibzdRMUxFUzlC?=
 =?utf-8?B?NHFCbU05K1Qyb2ZFYWtaK2FneGRraUVlMU83WnVjeEJzcU9sMUZKNk5Id3Jt?=
 =?utf-8?B?WkhhZFgraDhxTklHaDAvdVl0anNYcmxDdU9XMDVqNnBjcHF5RS83Zng0alpy?=
 =?utf-8?B?VHZSWDgyclFVVysxbHowdHk0KzN4MnRqVks0ZVRHRFBTVEozV2I2SUdsMnJO?=
 =?utf-8?B?QUZxV3k5WlZYSFZUanVvd2g0R29rM1UyNEFPVkFqRlVGL2FTVkg1bnMxcXlm?=
 =?utf-8?B?Z2R6YlEyN1VsaUt4K1VrOGNHRldlak9ScG1JSnBnUnhQZVoxWXN6WGpLSjk2?=
 =?utf-8?B?UGNBbkw1K3VldzNpUktVblV6M0dRUmFmWHZXRWRvTHVMbHdwNHpQcVVQZ3lE?=
 =?utf-8?B?ZVU0c0tPazB5Z2dBUzZ6dE1jVjJsRmI0WFZ1WWR2Sitaeno1TWFVRXRpeitV?=
 =?utf-8?B?em5YdzhOQ2dlaDl0Um5sQXZiUHU2SmVXdjZucVUyVFRNcWdualFMekNjdWRX?=
 =?utf-8?B?UmlPUU1sNmZsWUFNYVBtVjh1bnAvY2szcFNFOUtxdlRsdnVhWUxhUmR1VHNQ?=
 =?utf-8?B?cWM5S1hCd2dMcXFjZlJtdVI5YmtPekRCSHFma1lHRTk0MmdKcWNDWWZsOUdy?=
 =?utf-8?B?dkxhUzJiaWlBeEZrSjdHMjZIa1pQNXBPeFFDdkQ4NXhjNkVEbUVOOTJieTJR?=
 =?utf-8?B?eTFRVGZOeFFQQXlrQjhydzVZZUVNUlhJMk9PblRQZHVhMXJaL0N2VzhaRmVH?=
 =?utf-8?B?Vjl5VzZPU3pZb2N5Qm5QdElYd20zSFFuZDJjaGxYbm8vejBlQjVUU3VDS2FM?=
 =?utf-8?B?aXEzWGIxL3RnSmJsODJkKzFGRncwZEVuK01paC9ZVXh4TXdPQVdPR0t2Ujlw?=
 =?utf-8?B?YU5mTjFESEZDM2FUdy83TmZNNzRpYnJ2K09KWTlESVN2Q2UvS01kZ1RHdmdD?=
 =?utf-8?B?azY3OXFEQnFjektXMzBMTWtKNG5uYjJxaWg0Sks5djBHUzhEZ3I4dmR0aTNw?=
 =?utf-8?B?cG9kMlZ0eWtHWXRWd2Y0Z29KTXVrVTdVY0U2Q2tLQ3FHZHFPUmFad0x5Skwz?=
 =?utf-8?B?TWNTTS8rTWo1QjVoMGVhcVlDV1dMbW1pY2FJN0RFVG05eDBIeFd2cndXeWxY?=
 =?utf-8?B?eXRqY0x2ZVFxV1NsRVdvcWViNFdIZXZ2d2lFSnhSanVFcFIrWUFPb1gycllQ?=
 =?utf-8?B?R25VaCtHVHViTExvaUdwMmV1MkYwOXRENlc0K3FzY29wQXZtb3lCNUN5bzVD?=
 =?utf-8?B?Yll0K2xFMU44aFFNY0JzYmhnMDczT3Y2MEUrdGYrY2RXa0hKeTBTYzZFOURm?=
 =?utf-8?B?aUVIc2ZvUUJiZFJQMERVN1hMQk9iVm9aWjRCcGpqWFUvQVkwbWREby9YOGx2?=
 =?utf-8?B?akRtai85NWFGRnMzYWhTNVF5bHprbThxQlR2NjNYVWlTbytqSGYrNXpRTUZL?=
 =?utf-8?B?ODlOVG5HM1BpRmtrZisxUlE5eDlZK1p1aWVKY1pORXhSa0lzcDBxSnNMdmYx?=
 =?utf-8?B?dUtzejZTU2QwbldFUlpDSTF4cUg3M0hPTDI5cEg2Wm9JdldrNkZ0M3Rsclps?=
 =?utf-8?B?UXdteDFuT2s4eXNJMDgyVWEwK3R6L2hUTzBiOTVDUFN3UldWenVCTEhqekhp?=
 =?utf-8?B?ZGJONTlvM0dhWEt3VnJhalB4VS83MGpnUytQdmJHQXNBcDZwNEdYV2tHSXZu?=
 =?utf-8?B?eWNvM3ZJaUFHZHUvaGV0RGtZZE1MMm94MEtMR3ZicUhPRGhkQ3l3OEpQSFYx?=
 =?utf-8?B?TkZBeHBSa1VEcXpDcCtTZmJCWjllaWxCeVhIcFJTZ29QdVFJRG1nOUw5d3Fu?=
 =?utf-8?B?TmhFeWxvem0rQ3JpYW5rcW5HVUNHZGhHMmpOOGxqTGwyUWdNd2pXNjh0MXYr?=
 =?utf-8?B?V1piQ1c2NStCTFY1cmllSFV2S2ZFM0ErOHdvNDRPcElTZDNUSmlwMUpwb2Jl?=
 =?utf-8?B?NkdWL1RtMFZDZFB3V3J5SnZEek51R29rVW96QnpuTHRCdHdmWGcza282bDhI?=
 =?utf-8?B?MEFDVTEzODFLOHE0Wm1FUXZCWDhJS2ZyZ2RHT1RYaW9OK25HZ0V4dHlQd1Nr?=
 =?utf-8?B?SEpMOExmNkdranEyOVFwVnh3Snp0b2d3ZUpFQzlZMFdZc2dXZ0RwT2NqcWJE?=
 =?utf-8?Q?QwyMpA9MhrXFJ78A=3D?=
X-Exchange-RoutingPolicyChecked: KMC/X3Wu8fw6kaxAJhwqbIgKH8WPgWnHzAHOPRhwZ1lyEW/2zlyjxEIoWG2d9yHaK5Ry9J2JuRx8MxtVUT8YujNkFdBVFgj1kfL1JOqxQOVrQP63MMcbm9ngDbuA2lAwgFx7/buSN3N+sy37WF1Fl+B/UqBeVn1SEqnsKU//OhE9nVrr8GK5nxiMsljChGqCfXPSdv97eHeyZcRG5UUh1eDJxnkTguVCoTwShVNO8UFYxd8NfKqEeFCp7D1CYx6gWRbKOWeDjgKzm+9z/oa4Si2d/u6UiiMKJMyB2LL2z6zjGxnuEQL/VLsyzAaDeLmFckJyHo0ysiTtEUILpjPrTQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 591a9b5f-61ca-4b82-d2eb-08df50a84db2
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:13:10.1204
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 53q7thLpTvk/IPYrBlh6qxR+X0M+9AyvrpMQciGDd3AY5Yyh5Rw+GuThXEipASJP+3957VzVcdZfLbHdbmuj5tlEfoH3EEwDRXE4LebpUAc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFE26A71A1E
X-OriginatorOrg: intel.com

Hi Chenyu,

On 11/29/26 2:25 AM, Chen Yu wrote:
> On Wed, Nov 25, 2026 at 11:11:41AM -0800, Reinette Chatre wrote:
>> On 11/5/26 2:09 AM, Chen Yu wrote:

...

>>> @@ -279,6 +273,22 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
>>>  	return ret;
>>>  }
>>>  
>>> +int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
>>> +			   u32 unused, u32 rmid, enum resctrl_event_id eventid,
>>> +			   void *arch_priv, u64 *val, void *ignored)
>>> +{
>>> +	resctrl_arch_rmid_read_context_check();
>>> +
>>> +	switch (r->rid) {
>>> +	case RDT_RESOURCE_L3:
>>> +		return arch_l3_read_event(r, hdr, rmid, eventid, val);
>>> +	case RDT_RESOURCE_PERF_PKG:
>>> +		return intel_aet_read_event(hdr->id, rmid, arch_priv, val);
>>> +	default:
>>> +		return -EINVAL;
>>
>> An invalid resource is a driver bug and a permanent failure. The return value
>> here is translated to a text string displayed to user space: -EINVAL is translated
>> to "Unavailable" while -EIO is translated to "Error". Since this is a permanent
>> failure, -EIO looks more appropriate. Since it is a driver bug a WARN_ON_ONCE()
>> also looks appropriate.
>>
> 
> OK, let me change it to
> default:
> 	WARN_ON_ONCE(ret);
> 	return -EIO;

I am not able to follow where "ret" comes from, but that is the idea, yes.

>  
>> This highlights an inconsistency between fs and arch here. The domain_header_is_valid()
>> check in earlier hunk returns -EINVAL, when it should really be -EIO. Fortunately
>> the fs __l3_mon_event_count() does the same check and returns -EIO correctly. The
>> return when domain_header_is_valid() fails could be changed to -EIO as part of this
>> to make it all consistent but is not required.
>>
> 
> Do you mean the following:
>         if (!domain_header_is_valid(rr->hdr, RESCTRL_MON_DOMAIN, RDT_RESOURCE_L3)) {
>                 rr->err = -EIO;
>                 return -EINVAL;
>         }
> 
> The error message displayed to userspace is EIO, and here it should also return -EIO for consistency.
> Let me change it in the next version.
Thank you very much.

Reinette


