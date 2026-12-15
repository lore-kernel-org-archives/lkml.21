Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797308490;
	b=W/M7eVn9iYVAiaiawBuyWFDE0ZicaBcBvd/o+JiC9bkGDNT6DMzv18BUSEDWiBOU7GCs
	 DGd1TQp5W8dO3VAZrJPIiJgk7dWpUnaHHshi+O8c9pNRMvqGzsd7RmqKKIgQ10scksfRA
	 8EisobjxiruGadpDDfaOc6yVxGLDe3JwtM7ROF48E7H1Y2Ve+uEBZRG+8z0pfIDqprvyb
	 haK2afaEGtdL4qP1q01XItxiJHL6phryj4pia5j+28+e28QKjC8UlCe0udMqcUOttguTw
	 SiDgVonzBZqsBupv8ctjMm39lHuHCT69U3jFfA7dv3G8MPCQDQXSOn3gvogBVWRQzdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308490;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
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
	bh=TfOUy86y0oI6sWzhVMgiE4VmQTHFygzqWV14fvslNvU=;
	b=z5BKa4Xn31tdkVCl3ne1VEVIKqGgMRn3tsNOBUB1g8SPNMJllWjWUbqOkHDhWo4xE7Lo
	 /ACuzm9Py3tMOS8gNqs3/CXK6arDXpDEniBXJ8m3JjjF+6HhscAxVYBq5gcE+fYzVOAcT
	 MRUPLUCNJVWBVPp6kyR29dWSpK5EuQfKv74DKbLoYdvXxp0IjElf85gtcPifh8PGV86nx
	 J7ZB7gtZT2JQ7nGssiRYasL8jaFTzkAMyi7WzYp03pjzKCWzaz+TNdx6DrpfUCEiEATdO
	 2aADUIv2h1BG7f5tNAM5Fr1YJDfy1X5MtUyGon0BLLTqrvY5ZArzZ+ydYwawlVVneyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cUmLoKJV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF37606A31D;
	Tue, 15 Dec 2026 04:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cUmLoKJV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797308489; x=1828844489;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=TfOUy86y0oI6sWzhVMgiE4VmQTHFygzqWV14fvslNvU=;
  b=cUmLoKJVVwWDfJMdOlDgi4vz3zcoXlJNTNE5iGAu6FUeCryACghWGGML
   Uo7NeOpZ/ek70e4kReNvqBm+j/ZS2lOxQbyhc7IU8PYze4fkFYjelA/ak
   WKaVsRrvNr4Tw/SG2JgaL2tYQVEKgbjxG6b33qspvCQneJGTLeC2CaMDT
   6S0a2mEFADwtsDVrsL4vM44EipwTT2AH9+ApyKk4wx3X3ZJOMla64+z4C
   suJ1JxuXifZbBf7jSgfPyujo1aNP8bMEjFfAyj+wMb8XW1VCBCgiYG2rP
   9SWUMnbsFtSPt3HojoqO14pe8vouwYqDjBHwsPsS9WedXM46F4pyuUwBX
   Q==;
X-CSE-ConnectionGUID: ibgme6SfRaO2h3T3F3/Pzg==
X-CSE-MsgGUID: do1mO8GhTYeqlFMG9KUllA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6425437"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6425437"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 20:21:28 -0800
X-CSE-ConnectionGUID: cwPkhv4tTXeZbsrFF9Xdeg==
X-CSE-MsgGUID: nBKQDV4kRGmatyJAeCpbPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="16771268"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 20:21:27 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 20:21:23 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 20:21:23 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.14)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 20:21:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ffhsoInAyoLw76RHMYfLpbUnz4GDmSEIeWdEMM2ia5D+Qt7cyUvwGN/6+pcqJEoeEnYDxepYys9zl//pHu2IRmYEJKoyhImVly4z+Dx+lGMV/fXocwIdR/LkIt0dfkw3HNavY56UUWhlX3RJM/wHS6MpEEbl+OSCK8GI/SHxiIxVwNpEiQ+K7h2QZyJA6V0pAslFZySuWlpG1zhvkLSwont6cx89gLvB5AjTNUxp6JOuIpxZEC4LLtOUDngpRp0O/gB5UDG1Jg43UvO1fX7qMVSsOAztSxxAqjF+0uTtt30gX8Zx/kQ2H7NaZFgoJrEAnJuOEQr3fDGGo2Jp4CFflQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TfOUy86y0oI6sWzhVMgiE4VmQTHFygzqWV14fvslNvU=;
 b=SZ5sw1X6w6Q3jEWYBHuQJlJpRNJVTWHH+Ksd/8qTWfNe5Rl5rfVyuYcuyST3AF9V8oPFcSconXh+AaRBKbZ0m6pXHb8tfpUPfid1PxxE1C7BD6a/FrGW0J+h/aCp1GoTYxtNrAwp2TWqcVJj7itOIfpgpF5t0gVsNQol6l12vJ963AKMq67cI9RIk07F6rbu8oTzPfHRC94qQtV93IEouJVTH8SzCwkkYpDL4uP7Y0q9rUHaZ1ecFr+ArLLM6YwHi8qBFelVo4Mh0obcEpHMaCAyDmc9Pwh1V8X7nv4Ncst2ADPmRfTjm8wCH8anSrZSEPX55+1uRijctVifkZK0oQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8379.namprd11.prod.outlook.com (2603:10b6:208:488::20)
 by CY2PR11MB943027.namprd11.prod.outlook.com (2603:10b6:930:114::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 04:21:05 +0000
Received: from IA0PR11MB8379.namprd11.prod.outlook.com
 ([fe80::549f:e4b3:e10d:aaa6]) by IA0PR11MB8379.namprd11.prod.outlook.com
 ([fe80::549f:e4b3:e10d:aaa6%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 04:21:05 +0000
Message-ID: <170e64f0-f0d4-40bf-bed9-b81f4f3f7f79@intel.com>
Date: Mon, 14 Dec 2026 20:21:01 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 8/8] fs/resctrl: Recreate the dirty RMIDs when the CDP
 state changes
To: Jinjie Ruan <ruanjinjie@huawei.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>, <bp@alien8.de>,
	<tan.shaopeng@fujitsu.com>, <gshan@redhat.com>, <jic23@kernel.org>,
	<fenghuay@nvidia.com>, <will@kernel.org>, <zengheng4@huawei.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <20261208120853.4042454-1-ruanjinjie@huawei.com>
 <20261208120853.4042454-9-ruanjinjie@huawei.com>
 <2561b791-4f54-4b99-8bf4-c9252fe78b01@intel.com>
 <b192c0ee-f841-4dcb-9697-161d67c630d5@huawei.com>
 <e6b6f9f9-759b-4a06-aeb8-394ab9972c10@intel.com>
 <tencent_160CCAB1DD8A499AEFC40FE2C26D8014EA06@qq.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <tencent_160CCAB1DD8A499AEFC40FE2C26D8014EA06@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR03CA0209.namprd03.prod.outlook.com
 (2603:10b6:303:b8::34) To IA0PR11MB8379.namprd11.prod.outlook.com
 (2603:10b6:208:488::20)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8379:EE_|CY2PR11MB943027:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f26456e-36fa-4247-341c-08df5a62d594
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|1800799024|376014|366016|23010399003|22082099003|18002099003|921020|261009223027099003|10067099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|6133799003|4143699003|5023799004|11063799006|261021123027099003;
X-Microsoft-Antispam-Message-Info: OBAlpYS+OwyZ7VCkXYnlnAIOEIhxhVOE2Rfbk/jF/mlC0DORhFB7Sk4F3Qq1Yty8+uz/1vQhw8ZZJ6E09Fwn6cIF0KCNU/QwKwbvCqzpotZfa5fEHmCd9eMHfyZr8/xstqTHME1H7JnSyUk2hX7DAs+FKlYM9lG1uvdw4bbVdh8EDvUy5kNFpvlNFO/2whCJWnItRhtUr6gDP6ed0WlOO2jxhQp4QCcquqIUL5LwKENyuz5OtdyQAjEve4KPJlW/8/+O+UEI4JMFLfTKp71BSXS20V0W3f+cWKMhehaD3TrMeE8/HWKjtpdiiMBySMUto4HzORW4TxZgghcTbHmRfbT6CvP2XR4rRMjofFgnZ7JT9z0aukoTsR1EJt2kxZ850ha/rVlL0eFKqBzTNE5y1tnHfj5nTvjdja3pVslv1bB4K5ovu//gOKR2RPZ9Ef+uBW203Xg/JAY9LN5LrQSx6lZI27e/1Quwox0Q8snDCJUUWb5IoTSlVq5fKhscLKZaHMHaev4gqUSTVPUZO8DDPic7MgN8qGXbefHfLJObeuEn3uxFnCsnnYIdHk5U87jKZWl8BSS+mpizS4YC8QogQdpWUB+kTf6EiYTtm1x3imEuUw/ryY+zAOSV1huRJmf1zcAzc4wXW2EzTptXI5ofHQfCce5mAEROl8iYKjZYsEg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8379.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(921020)(261009223027099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(6133799003)(4143699003)(5023799004)(11063799006)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WFM1TFl2QTJuUFVJKzE0bDR0UUwzeUs2bENpT3hYKyt6NFl2Z3NFTFQ2MEZX?=
 =?utf-8?B?bUl6NDhmQzhYeDUwUHYxMGpHZzREdVZDMFNkU1E4di91K1o4UzIxd2JxU1Z5?=
 =?utf-8?B?QlNjeGJsUEFlL00rbGd1YXVaSjdIdmxZNWFzUjlBbHVnbXQ3c3JKMmZjM0ZP?=
 =?utf-8?B?a3NtaGYySERoRWhLWGQ4aUZRTmF2Um9nNXBOUnplTGZWRnp1TzZUTjV6UXRo?=
 =?utf-8?B?UG11K2s0cng4Z25XaklvUUl0c0dDWENzMFZONXMyZjh3QzJjdllYNlRHQ0pt?=
 =?utf-8?B?b2VNWmJiS3dSN2IvdmFnb3l5QXNKNzJ4OXNhU0VxcDhGZVI4SHRjK3UrVHBi?=
 =?utf-8?B?MTVhZis4Y3Vram5jVzhRZWlVVjFmWGgzWEx4YXdONEo3ZWorMjZ0T25CYVNE?=
 =?utf-8?B?MytPQ01ldmxjYk5tN1o2K2JDRnZBRGZJc0d0NlpDWkc2YTE1RzdjeVNrUXZa?=
 =?utf-8?B?ODNZMXJneUh6YjdkM2hNTk5ZZlYwOWY1NkduUnp1b3VpZzRuRjQzQzdUU0lS?=
 =?utf-8?B?Tk55Q0ZzaTJlMHlUSDlCMlYxYWFzL2Nwb1BqSFhrMzZYOUs3QTZrZ2VEQ3Bp?=
 =?utf-8?B?bC9TTVBPR2VVY1lyNkxualJ6MGVIVUtjUlU0dmZpcEg1b1ZoYzRVY2Vjc1FP?=
 =?utf-8?B?L1loY1Y0WmUvRGV6ZUdNdXNZaVJTRkhWMVVSODVvQ28yaUx3S2JUZ3NaNXF3?=
 =?utf-8?B?S0NrdForbjN0NkZCL2diemdUM200eDlqWlluYVlyVUd4MUQ4OWRLVmszWjVv?=
 =?utf-8?B?TW1JTjF0ZDArM2FZN0RNb2o2b2ZwUnpJMG80OHBSWHd1UlR2N05idkFLL1Zq?=
 =?utf-8?B?RWhiSFFndEt4T2JMRUw1SEFLSFpYU3dPd1F5eXJXRjhaczhQRmpTbnhnZFAx?=
 =?utf-8?B?Q0VUdDUvTWpIMHl0NWNLYjR3aDVaV21YaVlLYXRoelBiQnFXbkxzeHg2TmY2?=
 =?utf-8?B?WjhCQmZ5eDdMbXVZdGJEVlNzdEIvaW5sMEEyWGo1Wk5mUkp1NGlqZ3RLWFY3?=
 =?utf-8?B?TEhQVnY3R2tiSDBxM0FJL3p1azJmSDNkc0JBNjBoNGhrTnhSdGRobktzY2NO?=
 =?utf-8?B?b3hGNXNhd0V1dklOUGM5aDlpakxnZXNudURxSkp0cHpiQjM5WWRxSzhoR01w?=
 =?utf-8?B?OXk5YlhTUlJqTGE1Y29JWkw1QTVFYy8wRmF4b1pRYWhKbGtkak5lamhSQUtT?=
 =?utf-8?B?RkdXb3IzemdmM254UlVjL3BaVEw1dGRtMmdyalJuellHd1FpWkVqTnd3YnVO?=
 =?utf-8?B?bHV1SGsxM2NJdVgwSCtMcVdrQUhtU09XbXVaYVdMdU1EcWtLMWt4YUQrSFZo?=
 =?utf-8?B?clpGM2ExaEQ0OEVkQ2h1TUlkWk1rNCtONkkyQ0VqM3QwREtHYjB3ZytmK0Vp?=
 =?utf-8?B?SkduTTFnZmtrdkl5dXZBWDZPaEt0cWd0Uzk5OGpRWERGckJvLzVHMFY2WC90?=
 =?utf-8?B?NkdQWXg5NThjVmhTa3QraElHcmdsMEtxcmVSdFluZGgwUTUrV21FNGtuUG5X?=
 =?utf-8?B?VEVUSW9QNEdzTWZheGptaUk4OWtybm5pNUFnM2dtb2lFR3lWRWFSTmR4SVE2?=
 =?utf-8?B?cWxXcVU1bHRKYm9XSkFXeE9yQm5TSlROTGRJR3FhK1VRaUw0MXluUXZVZlpx?=
 =?utf-8?B?UE8vclZqbWFkd3QvTFdBa2o3QmNCS05QbHNob2dMdzFvMnFDUXk1QUlYalV0?=
 =?utf-8?B?NFlZWDhNckQ4d3dqclpxbTNjaEVwVkk4MDkwTENndFNNT0s3ZlI5YzI1d0k3?=
 =?utf-8?B?NjM2N0RCSzFnRHV1eW5tSmRmbXdCOWRWVzZ1b1ZEdk9hWDgwSlVLMElUNDRV?=
 =?utf-8?B?SGRDRDFSSmFFNU1TODBzcmJzM25hY1h5MG15UUN2VTBkd054VVlhOWJFU1FW?=
 =?utf-8?B?SWRaeVgxQjlLekFMSUEzNFBTS3U3b1IzKzN0TisyY1o1TlRyL25WMmQwcnl1?=
 =?utf-8?B?Zi9UT1AvdU1wR0RxR1RmQ2t5c3BEYkdTTkF5QS8xZDlhRktTMW5RTWdJR1lG?=
 =?utf-8?B?ajloNlI3NzN3Zk5zWVdjSnNSKytWKytoVGxPNFZucTBHaTg0OHMwemtRVVR0?=
 =?utf-8?B?bEl6SnBMMExyNjJNT2Npd211RElINVVIR3A2RzdkVTJaczFKNXUvelMvM3Vy?=
 =?utf-8?B?aHpCb0lzcXV0M2xKeWJhbXBrUXBHcHJkQ2NMRG50Q1FvVERqVUU4WUNFKzdB?=
 =?utf-8?B?QWxrSHNVdDVQTnh2NUtxNHI4NThDMlc4bU9ickF3LzBKQjJ6RFF6NFFheFM2?=
 =?utf-8?B?Y0VVQkJ5eXBUM2xGOWRPM1psanEwNlRNc0JYOG5mSDJsTVN5VnB6aFgxTXBL?=
 =?utf-8?B?ajhpK1VTak9Qd09lNmFpTFZ6VDYwRCswRmhrNFdRZExTeUkrZUEycUdvVEY1?=
 =?utf-8?Q?sMGvarKMf6EDA1wo=3D?=
X-Exchange-RoutingPolicyChecked: KdREVbmzRpNN1l1roE2wdblp/gXNEuLgK2Zw8Ojh8gzbc892BD3GYoHpqVbE7nJsJE0/NFswnlG9m5rrYX+OHsenQm7Jb/WpEsEuNOcWSZS5mJbVHrtBEfYW45ln93xol+Nr8ddqrmHocNT3Hgid1zQcnsOX5e5ycZSsGM+syLOjUTHdPIVGrbIWpGy2d93DaJQjjtJexnRVTonSyUbJY2OIaV7X692RCja0fHVL5Osu5lGzJ/WVtIiSy8jDnMLg2lZ57aUDIig1XgsUmQSJcBfc2vdK1yW1p4+FD/Jk4nrDHlEa/hap2PlmFisGq6zGAE8gRZ1wuZpmr36Ra6GLnA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f26456e-36fa-4247-341c-08df5a62d594
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8379.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 04:21:05.0585
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UvjiA8CfvyHO/sGLYlQBtODlXvuUcK7YrZAStJZxymhL5xzIpgj7+H+HBVvEVfFvwAiB3N9aiUDjZNESZtygwruaKWO8o9JGxA9sfn7Y4MY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY2PR11MB943027
X-OriginatorOrg: intel.com

Hi Jinjie,

On 12/13/26 10:55 PM, Jinjie Ruan wrote:
> 在 2026/12/12 03:19, Reinette Chatre 写道:
>> On 12/10/26 6:59 PM, Jinjie Ruan wrote:
>>> 在 2026/12/9 9:19, Reinette Chatre 写道:

...

>>> Therefore, a plain mount after a cdp mount, `limbo_cdp_rebuild` is still
>>> in the setting state, and rebuild will place all allocatable RMIDs into
>>> limbo. The subsequent `mkdir` call will fail with an `-EBUSY` error,
>>> while `cqm_handle_limbo()` will hold the `rdtgroup_mutex` throughout the
>>> scanning process.
>>
>> The -EBUSY is related to sashiko's other comment
> 
> I mean the v9 -EBUSY review issue.
> 
> https://sashiko.dev/#/patchset/20261210034738.4151622-1-ruanjinjie%40huawei.com

ack. 

>>     https://sashiko.dev/#/message/20261208120853.4042454-9-ruanjinjie%40huawei.com
>> This still seems to need details from MPAM implementation and decision from
>> MPAM folks about whether that is acceptable.
> 
> In my view, MPAM CDP switching is relatively infrequent—only transitions where mount actually changes the CDP
> state are scanned. However, CDP is an expert option, so it would not normally be toggled repeatedly.
> So this cost looks acceptable?

I'll leave that to MPAM folks to decide.

>>> We can also rebuild according to the above plain -> cdp
>>> limbo_cdp_rebuild flag.
>>>
>>> After the rmid_ptrs allocation is successful, not rebuild but record the
>>> CDP status in limbo_cdp_enabled.
>>>
>>> What do you think of this idea?
>>
>> It sounds good to me. At this point just the two suggestions from me
>> to address the scenario when mount may fail after CDP is enabled.
>>
>>>
>>> And What do you think of these names?
>>> - limbo_cdp_rebuild. The sticky flag for the requested state
>>
>> This sounds like an action. Only alternative I could come up with
>> is limbo_cdp_rebuild_pending ... would that be too long? Any better
>> idea?
> 
> How abount "limbo_cdp_pending"?

This works. Next to "limbo_cdp_enabled" it may be interpreted as a CDP state
change is pending though. If it is used then its description when compared to
"limbo_cdp_enabled" should make the different meanings clear.

Another option may be "limbo_cdp_stale", but I'll leave it up to you.

>>> The implementation prototype is available at the following GitHub link:
>>>
>>> Link: https://github.com/ruanjinjie-eng/linux/commits/resctrl-fixes-v9
>> I also peeked at how the other sashiko reported issue is handled. Having
>> no monitor domains is not a concern for x86 but it sounds like a possibility
>> for MPAM. This prototype addresses the "no monitor domains" leak in
>> limbo_redirty_all(). I think add_rmid_to_limbo() needs a similar fix. This
>> is in existing code so this may need a separate patch in support of MPAM
>> even though the code is older.
> 
> The new  implementation is as below,  looking forward to your review and suggesttions!

I find our discussions around v8 settled and I am ready to see a new version posted.
Unfortunately the rapid version cycling fragmented the review. Looks like your
v9 is getting more feedback now. I suggest that you, as soon as possible, respond
to your v9 posting with the list of planned changes for v10.

Usually I would suggest waiting for the v9 review to settle and then you can submit
v10 with all feedback addressed and then I will review that. I am about to go offline
for a while over the holidays though so to help things along I did take a look at
your branch. Following are some notes from that:

"fs/resctrl: Serialize mount and unmount"
	- Could you please follow the complete serialization implementation from the
	  patch you copied? Specifically, the hunk below (I deleted the resctrl_arch_pre_mount()
	  changes so this hunk will fail to apply).

	@@ -3175,24 +3184,27 @@ static int rdt_get_tree(struct fs_context *fc)
 	struct rdt_resource *r;
 	int ret;
 
		DO_ONCE_SLEEPABLE(resctrl_arch_pre_mount);
	+	mutex_lock(&resctrl_mount_lock);
 
	-	cpus_read_lock();
	-	mutex_lock(&rdtgroup_mutex);
	 	/*
	 	 * resctrl file system can only be mounted once.
	 	 */
	 	if (resctrl_mounted) {
	 		ret = -EBUSY;
	-		goto out;
	+		goto out_mount_unlock;
	 	}
	 
	 	/* Avoid races from pending operations from a previous mount */
	 	if (atomic_read(&rdtgroup_default.waitcount) != 0) {
	 		ret = -EBUSY;
	-		goto out;
	+		goto out_mount_unlock;
	 	}
	 
	+	cpus_read_lock();
	+	mutex_lock(&rdtgroup_mutex);
	+
	 	if (!resctrl_alloc_capable() && !resctrl_mon_capable()) {
	 		ret = invalfc(fc, "No allocation or monitoring features are available or enabled");
	 		goto out;

	- With the original comment:
		/* Mutex protecting resctrl_mounted and mount/unmount operations */
	  this highlights how resctrl_mounted can be read with either mutex
	  held, but can only modified with both held. This establishes the intended
	  mount serialization design implemented by Tony's patch.

	- I see this patch as a copy of Tony's code. This needs more recognition as a "Suggested-by".
	  Ideally this will be a patch "Co-developed-by:" between you and Tony that you can collaborate
	  on. This would ideally then get Tony's SoB. I believe Tony may already be offline for
	  the holidays though. The patche can be prepared for his signature on his return.

	- Please always keep the solution in imperative tone. For example, "The lock is dropped ..."
	  should be "Drop the lock ..." etc.
	
	- Please also follow the "Ordering of commit tags" described in 
	  Documentation/process/maintainer-tip.rst for the "Link:" tag.


"fs/resctrl: Stop the limbo handler while resctrl is unmounted"
	- Here also please keep solution in changelog imperative.

	- In changelog I do not think "CLOSID depends on CDP state" is accurate. How about something like:
		On MPAM the counter of an RMID is selected by the CLOSID it was allocated with, and
		the CDP state decides which counter a CLOSID selects. Unmount clears the CDP state, so
		a limbo handler that keeps running reads the RMIDs freed under CDP through the wrong counters.

	- The worker self does not run with the !resctrl_mounted check. Apart from that the
	  changelog does not motivate why unmount needs to wait for the worker to finish. How
	  about something like below to explain the issue this aims to resolve:
		A worker that is still queued or running when the next mount restarts the handler
		stays on the CPU it runs on, not on the one resctrl records for it, so CPU hotplug
		can no longer move it and the limbo handler can stop for good.

	- The patch self looks good to me.

"fs/resctrl: Separate marking an RMID busy from arming the limbo handler"
	- changelog typo:
		"no RMID in limbo yet to give the occupancy" -> "no RMID in limbo yet, to give the occupancy"

	- Please check where this work lands on terms to ensure all remains consistent. For
	  example, the subject and changelog refers to making RMID as "busy". limbo_add_entry()
	  in turn increments the "busy" count. So perhaps to be consistent:
	  /* Mark an RMID dirty in every domain, without arming the limbo handler. */
	  should be
	  /* Mark an RMID busy in every domain, without arming the limbo handler. */ ?

"fs/resctrl: Set up the RMIDs after the CLOSIDs when mounting"
	Looks good to me.

"fs/resctrl: Recreate the dirty RMIDs when the CDP state changes"
	limbo_redirty_all():
		- Please add a r->mon_capable check. resctrl filesystem uses that to
		  determine if the resource supports monitoring and should not use, for
		  example, an enabled event or the initialization of the mon_domains
		  list as proxy. The architecture should not be required to initialize
		  the mon_domains list if the resource does not support monitoring.

		- /* Only the default group exists, so this frees every other RMID. */
		  This comment reads as if RMIDs are being freed, but it just releases
		  RMIDs in limbo. It also repeats the comment above the WARN_ON_ONCE()
		  below it. One comment can be added above both. For example:
		  /*
		   * Only the default group exists, so once every RMID in limbo is
		   * released, every other RMID is on the free list for the walk below.
		   */

	regarding both cqm_request_cdp_rebuild() and cqm_rebuild_rmids():
		Please let functions stand on their own to perform a single action
		and not require being called from a specific function as part of
		a specific flow. Both of these function document the caller as
		part of the function comments and this is a red flag. If there is
		a reason to call the function in a specific place the comment belongs
		at the call site, not the function comments of function being called.

	cqm_request_cdp_rebuild():
		To make this function stand by itself it could, for example, look like:
		void cqm_request_cdp_rebuild(void)
		{
			if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
				return;

			for_each_rdt_resource(res)
				cdp_enabled |= resctrl_arch_get_cdp_enabled(res->rid);
		
			if (cdp_enabled && !limbo_cdp_enabled)
				limbo_cdp_pending = true;

		}

		This may be a good time for the for_each_rdt_resources() loop to become
		a helper with a comment explaining MPAM's dependency.

	cqm_rebuild_rmids():
		the requirement on being called from setup_rmid_lru_list() can be avoided
		by adjusting the parameter. For example,
		"@first: True if the RMIDs have just been set up and none have been handed out."
	
	rdt_enable_ctx():
		Please drop/reword the MPAM specific "PARTID" within the comment.

		Please change the comment to highlight that any later failure needs to be
		considered, not just the failure within the function parsing other options. 
		For example, "and a later option failing the mount" -> "and a failure
		later in the mount".

"fs/resctrl: Do not leave an RMID in limbo without a monitor domain"
	This looks like another patch that needs to move to beginning of series
	with a "Cc: <stable@vger.kernel.org> # 7.1.x" to highlight that, even though
	the commit in "Fixes:" tag has been present for a while, the MPAM dependency
	only needs it to be backported to kernels with MPAM support.

Thank you.

Reinette
