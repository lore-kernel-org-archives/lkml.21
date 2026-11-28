Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795899682;
	b=HW2CWhOpchMHTzDUz+0Zl6V57xIRBSuYeN75hVF3Kq8Ccyi18HIxsVUQGWqnSPwF5J5Y
	 R7BkograZzS1eVLBO2aTgYmnImn2sDtn9gOEVJ47o6PYIqazTRPArp8+rH5UiY5/9lw4V
	 3ok0T6dyTKkWd+lBqLyr8FzaSGnQiiQ5uNTAQ1Gen4GB5XAkmpsHNujpO+E4wguFJ2oRC
	 fU8La0SgKyWEGLkVT2sCFOTCfyd0rbHDGF4+KMTyUdc4jGgJiaaBnQE0ubfD3DF5FWr7G
	 bfMl7yrBHGiiOuBKFbkXsOit69uFJyL0M1hRyVb2o0t8LGcBDwkOyn4mbnbechGaTkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899682;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=2IH5+epShH7iHJVdro6vkaBRslklci81af+902TzDYk=;
	b=NhxVmiumVc/K3NyanlSHxMpj3MTjFpPMzb4qKV7Wkxe3nQTI9QTYtySUY7Q0wFldpC0m
	 2VHas8b5VsWLPBJSsIOtgsZQj26i6KkxEN897d74yu5ULUvEBQLryB4cPOSSYpkK094EI
	 geezCR10AHYjYnii8ib/yMm83Q1PIVCsdETlLod43oVjLiDEEbq9XlL6k+QWje8lV/lbR
	 BDC0OjMR2milUcVsT0yhOBXjZ2vrSOuglEx52KvNfwZqB/E5MV6cSl4oRyIwEngMpmNJc
	 n8r1KdMFSupIb0G/kaotrgOTblpcuSEyrPpxb0Tt34UfFj+dhIzuDDBLGimh9VO+kIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cNTRO6HY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCC0606A31C;
	Sat, 28 Nov 2026 21:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FCC0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cNTRO6HY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795899683; x=1827435683;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=dZF5t65b+AWzqrrLNcg7bOhnH7NktfoAD1SzrN+p3R8=;
  b=cNTRO6HYRSQxQcY+kGO3S5riT8OYo0kS4Q9OZvaQsm72YlJ0t5bk2Ua7
   FbGDQMzGM9aNI9mYMm55HY6GTzyGGmx4YTXcDmx7ekz6ieBoMmcl/44jw
   qvNWORMKpamkqkE+8uB45dTglJYjj6zzgZCaKkrn0Jog6wxv/rxYby3DP
   9gaCx5P/JfUBCU1+7IopuD7I3RGEizy3zbBvrm8zVUCKoCC/o4D9unV+8
   Ac/iBMumiSENE8rKK2LQl4GRmARfGq34q+SeS5UTs0AUKURkKLywiFcYG
   P0icxVd6HyNk02nzcPthu2/Qs/kOl9E45zYbgutmvxUlaZup49e4SDqdT
   A==;
X-CSE-ConnectionGUID: P4FzyMB+R7G8ro3rPVfcUg==
X-CSE-MsgGUID: paEzd9VRT/e0jFU6VbzhKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4675466"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4675466"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 13:01:22 -0800
X-CSE-ConnectionGUID: KPo5owQwR8aB0rw4Y/AO7A==
X-CSE-MsgGUID: wTH753erQzyRVByfpCz2oQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="13217904"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 13:01:21 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 13:01:20 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sat, 28 Nov 2026 13:01:20 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.9) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 13:01:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c+vDYAkWJbSl5++N9+5vQ9YqfyiI+n56rpaeDGhk9Icgutdu/V4eQGsFnNpRzDisiN3Isciw+eUjE0d8UmWBzjvLAs0W+QXWJw28H7VJk3vQ3ProTJ1GMCUaXEDTCiMTHhD2/rDzygmpeS4rjKHibfrvxXh8dKoewd7Odogzqik5COYrq/ZPzMBtr1m4oZO9I9Dvfud2oaFNUoOHxCM1d5v6BvSBDbzO+rn7cb/GrWGcTqpi/CKWMhS/8w/FgBraBe8gNesqlb3PRy1+2ZbjOmyej/sF1gJhohTTyTPlJYTAgqa92i8IAmXHq5diZXwGyUa1nELpgsGqbaNkK7gp8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2IH5+epShH7iHJVdro6vkaBRslklci81af+902TzDYk=;
 b=DfX3Db1nAUtdbaadloI8Dd8gFd1LuWlwxR3702hfdYPihkyfTON6Zq+/6g967a2eHU0gMD8KHpKhDoy9NcsmlS969zM4hxa1DUYqznrG83jYkGdP3dOKR5tOkQQKZdWy/YjrnyHrZV6Fcm3I20xHo/+H8ada4IMBNjdvB0jNQ6LGtEZpPqUTwLjk9xXEe+bCDhhDcmEYZfj5pZhmVfGb1y9vdF7+TkJ4ibm1zwqSP97kBA1n10/K9dfLlG8owEAsRiSkNQ4kpsGX4X+EsLqc49rFIaVaKm2ps4rMLJb9fWHBdyn0E4Vpm+yC7jzyT8X4jXUH0LHD8m64CTHek8qIww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by SJ0PR11MB5815.namprd11.prod.outlook.com (2603:10b6:a03:426::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 21:01:15 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%2]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 21:01:14 +0000
Message-ID: <155fe372-42fc-4cdc-84fe-f5966cec85c4@intel.com>
Date: Sat, 28 Nov 2026 23:01:08 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 1/2] igc: Fix Tx stop threshold to cover empty
 frame descriptors
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, Benoit DE RANCOURT
	<b2rancourt@gmail.com>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, "Gomes, Vinicius" <vinicius.gomes@intel.com>, "Sasha
 Neftin" <sasha.neftin@intel.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
References: <20261004152840.61222-1-b2rancourt@gmail.com>
 <20261004152840.61222-2-b2rancourt@gmail.com>
 <IA3PR11MB8986BCCFE3F96262762B5B9EE5962@IA3PR11MB8986.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <IA3PR11MB8986BCCFE3F96262762B5B9EE5962@IA3PR11MB8986.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::19) To MN2PR11MB4645.namprd11.prod.outlook.com
 (2603:10b6:208:269::20)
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
X-MS-TrafficTypeDiagnostic: MN2PR11MB4645:EE_|SJ0PR11MB5815:EE_
X-MS-Office365-Filtering-Correlation-Id: 89e60a12-bac4-45a8-f01c-08df4d92bd55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261021135927099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261009221727099003|261009221227099003|261009223327099003|261009220027099003|261028144727099003|261102123227099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: POVt6ImZG+E+MgNQewIxlUwvhWKMD4dsHt+ApuyEC1jo6fRMhN72fQAScAeMm0J+lMpXIrj25MsuaSK2427Rbxf5tiPRHtpjSm3Je31Zkp4EdWCYVON3yUPCkCM6eDJ1ZgYJ6USBrU/ejqEbZ7IwtWruWrFpx2WFTGc8Svm737TsLhJ9cGgyzQncyzPvsnVwY9BDQXZAFE3Sc0WoxZmqs40GE7m7gfkH85tInahHVgupsAtO4vtZBDCd9080DCalAznXbh9EThKOQXii4xpx9wwFLL20hp0/8PBWlB7iCYHoLnnjTc0rPnY2v0hErZOSe5kP/A4f5lfQk3fVzeIA87yzR3U9oCBdXVrOs9WoP+uJuTGDNFxrHiaO1/yafEtKynCXiyYNyEjGFdE0e2zvi/Q44Qh1bkk5YeQNb632whcuvZ7gRg5Z6Y+t6p2bbJeBKxdFdmhAYJyIjUY+8f5OFz4p9WOuVeiVhZpk5RKqIiFLEeJnoBBJmOOkOjwa4pOUcaz+dqkwuO1w2lNL3jXWARtfbE9fJYMoqBvnEe6HmMOSy5FXWMaDMdAr5hAZFkMEh1rUKactobVHvU0buuytdx+JEU6tztVZfdol6d3wTaeEaUwRyDNdTdvr2GSOBWN3tBIReOUeX/MWRke8T8QNrPPvLGjuq9PH3NZn0Iau4SM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR11MB4645.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261021135927099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009223327099003)(261009220027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a2tBaktHUEJNUDYvcGlHaG5VOVlnWS96ckZaS05RcDJNWVJVSHNoakhOK3FG?=
 =?utf-8?B?cnp3cVMzOGZrNENvcFo5MGpjM3hmRUp4cTFScER6VmRCR3VyNmJWdjgyYmQ2?=
 =?utf-8?B?d3J2Q1JaM2FMRFhFbEZxczAzWVQyN09abHdhc3lFMVlzbXdCbG1COFdWdTBv?=
 =?utf-8?B?Q0VOYmpDRUhPNTErSVAvR21EUDdpdFVhY0haTHZFVGFsL1BLZS9xL21tZi9t?=
 =?utf-8?B?akk4a280VnhBYy9FRkpUSmhsT0Jxbm9HMFJQaG5qYy9UcGVrbW5lYWEzNkxu?=
 =?utf-8?B?OVo0MWJYR3dvWlNBUVlabkl4UjMzd0p4TzlndWpuelZtRXZlNlRaVTVpaDFD?=
 =?utf-8?B?aHdLYk56d1BKTDg3aitERGNVVXRGRC9qaHdxZWJEeC9aaUtZN0doVENJblI3?=
 =?utf-8?B?cFB4NFVWMTdRdm5mZnhMZDQ1eEYwUllaZnkzNXNhMklyWFF6Y2ozT3dXc2RW?=
 =?utf-8?B?b3FENmttcndUM0U4UUhCNisxeGdGMzBCSDBYc3RoK0tCcHpMN1l5QVV3TldF?=
 =?utf-8?B?TXUzaEVGcWo0dlVpcWlMQlFEYU5aZUlUd1MwbSt4dUhiVnIvV2hwT1VoeGd5?=
 =?utf-8?B?c093MlU2ZXpuSFE1WU9FRXRxL1E0N0w2RitiM3VxTG1HbjdVYnpLdjE2WDFu?=
 =?utf-8?B?UG1sVVFUenI4S1BZODJjR3hjNDJGZURYL3hCT2laV2Qyb3dPRmZ3dGIvT1BJ?=
 =?utf-8?B?TEtFbktoWTFyOVpsaTMycWQ4M3Iwdkh4VDd0eGVDeC9vTTZtTnE1SGZxdFdG?=
 =?utf-8?B?YjQveFBiZWp5YXR1Ulg0MW5STllWcWRnb0RTZ3RMc1hUVGdOYWhpVGxSY2E5?=
 =?utf-8?B?YWFWTE80OUFXWDVYUWM1U3lTNmVXRHh0OW9iZWlzQXJtUHZPbFRyYTJHYWtu?=
 =?utf-8?B?MVBJRjYxNmJ0ekk0WGF6TkVrMjR5ditDWnlWL2c3MkREMzN5cnlLRm1oRjV5?=
 =?utf-8?B?dmhwQTZwZy9MM0krcG15K0xsK051ZEJJMGV1Umhuays4VGREM21PeWlCRHlC?=
 =?utf-8?B?ZzFLUVArMkRRejViTzVwNzdDbGpLQVpzV0xQRnl0WXdBNFZvZDRwZVQ0Z1dl?=
 =?utf-8?B?aFAxVHZjRldRU0lkTCtkUExZdmwvZklYYmNZM1Y3U0VIWExkQk9sTHppSHI2?=
 =?utf-8?B?dHNCWjdCbjUxaG51c3U4bnF3TFVmZEpER3lOaGx5MmU2YTEwZ2RFODhpZm82?=
 =?utf-8?B?eEdXUmhOaWFxSXN4OXkyV01zK2FCUEtuRGROUkF0ZjkzNkZPL1gxVHcwaFBk?=
 =?utf-8?B?aC9jMG1mMUJ5bTZxNnpxZThEWEdXcDBEQkVmNXh5Z2x3NG1wZ0hkMnk2ZnJB?=
 =?utf-8?B?eDAvYVExaDUyVHVMVzcwYldSdFBjWWJ1L3BZcVJaekxSWk9MQWRwUVlaVEp6?=
 =?utf-8?B?TjNpdk95M2UxamFwQVNkRkxld3BiMHRwV1d2eExTV3Y0ZWduUkRaOWN0Y1Z6?=
 =?utf-8?B?VDhMSnhqK3Q2VHpDdlgzNUpUZk5QY3h4c0RKSHNJejR3OUFWZTQyQ0hKUEo4?=
 =?utf-8?B?K3ZEK1NRMFRpMjVQdDdyUSs1MWdsK05JY0pPem5FQnVpVWxRKzZWS0FCcFFq?=
 =?utf-8?B?dlRlbkI3Ky8rL001bjJpUXNIOWIvMlpVcFJGMVcvWW5PT2R1Slk3YzR4d3ZB?=
 =?utf-8?B?dG9zbFpuMjVpUG8yOWxld3l2RE5vdTVsbzlZVll2RUp0MU5rbHFkdjZJand4?=
 =?utf-8?B?bmJiUFBQWU1XcFc1ejltWU1YUjMwRkExbTFzL056NVZIdFMxZU9ScGluUGd5?=
 =?utf-8?B?MmN4d2VRVGtmcjhqSEdhOEdJUmhZZ3VERy9keng1WGJlTUJTU2xKNG55ck56?=
 =?utf-8?B?YlhiRUF6aGpRS1IwZG5kYkNnK1ExVm55VExTVkt2R3JkWXk4bFVyS3hFR0Nh?=
 =?utf-8?B?c3hyZGd6VVFYVHMrNVZnTkM3UGRrYXhnL0pqUlNyT2NncEhwVXZSSDd0Ylpk?=
 =?utf-8?B?b1FQVlpSc1hNdkxyV0ZUY2VncVJRQU83THJBNXorZGJrdnBCZE1zUlJEMjk4?=
 =?utf-8?B?bEEydWVlYkEza2RwemVKRm1PTEExS1lCRFc4TEpjOE9iVGxBVXF1SDVNVTNS?=
 =?utf-8?B?bFg3U3pucGhHWWRpMGVjY3VZL0tFOU93cWc1UVV1NnIvbG5NL1BEdGxPU29M?=
 =?utf-8?B?VmNzYmJKUUNZbldNeDhvZkdSVmlvR3J5bE1qd0h3V2hqRFJvclJwSk1GNVR6?=
 =?utf-8?B?ZkJjc0RDZ2o0YzlTMUZnbEV1WDgrb1ZLeTFEY3l4UjM3ZE12cU5hOXdPalBk?=
 =?utf-8?B?Z0JWZ1R6OHRtTzA5SnpJWStHcEN2QUdzN1dSTkZmT2Q5OGtXc3VKZmVDcUZQ?=
 =?utf-8?B?b0hNZzF5a2g5Y0JEMXowMzA2eHBFdURlb3FrTm96ZjNmZFczVkhkZz09?=
X-Exchange-RoutingPolicyChecked: bTBIw0Gp0s9gCS07ektnkImBv9lQtYN9CyyfSHkR0QLx1Be1fClx2+QIQbwh/HjEaRw5R1qkWtQjBTepRFPRWlphvtVf6NRtzfLedPq0zugIFHw+W2au65QSfrW6hK9/bRlIcgVBMi2jgkG5NSWGF1fDmogFc3YP2HQm4/Lgd2wUKdpnh4t+P+ZJzTZTELuNMYf4ZnrKpUuvQj8DavctitQTINQBRGsv+pP+gADwbErY1IP5ByXgjKSAVS8vUaZhN88YXVH34WzyNCJgz2LbDXrWZ6AKiH2dRLSIDfVQl5KESuxOpxonXef84aDaCQceehMl+HNXM8imVO/tk7NRPg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 89e60a12-bac4-45a8-f01c-08df4d92bd55
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 21:01:14.8258
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F5KzRGbI2tZ2xx2z/V7YOBrunYUu3ZiZ1tzu2Ws7QzY2GSE48t7lAAXoBNpJ6ovLtIxMcyqKp+uXnDmuyPuypg584SyRIZwZ/aaB/DBBq6A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5815
X-OriginatorOrg: intel.com



On 05/10/2026 13:22, Loktionov, Aleksandr wrote:
> 
> 
>> -----Original Message-----
>> From: Benoit DE RANCOURT <b2rancourt@gmail.com>
>> Sent: Sunday, October 4, 2026 5:29 PM
>> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel,
>> Przemyslaw <przemyslaw.kitszel@intel.com>; intel-wired-
>> lan@lists.osuosl.org
>> Cc: netdev@vger.kernel.org; Andrew Lunn <andrew+netdev@lunn.ch>; David
>> S. Miller <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>;
>> Jakub Kicinski <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>;
>> Gomes, Vinicius <vinicius.gomes@intel.com>; Sasha Neftin
>> <sasha.neftin@intel.com>; linux-kernel@vger.kernel.org; Benoit DE
>> RANCOURT <b2rancourt@gmail.com>
>> Subject: [PATCH iwl-net 1/2] igc: Fix Tx stop threshold to cover empty
>> frame descriptors
>>
>> Commit db0b124f02ba ("igc: Enhance Qbv scheduling by using first flag
>> bit") raised the number of free descriptors that igc_xmit_frame_ring()
>> requires before mapping a packet from count + 3 to count + 5, to leave
>> room for the empty frame (one context and one data descriptor) that
>> may be inserted ahead of a launch time packet. DESC_NEEDED was left at
>> MAX_SKB_FRAGS + 4. igc_tx_map() uses it to stop the queue in advance,
>> and TX_WAKE_THRESHOLD is derived from it.
>>
>> A queue left running after a transmit therefore only guarantees
>> MAX_SKB_FRAGS + 4 free descriptors, while the next skb with a linear
>> part and MAX_SKB_FRAGS fragments, each fitting in one data descriptor,
>> requires MAX_SKB_FRAGS + 6. igc_xmit_frame_ring() then returns
>> NETDEV_TX_BUSY, which the queue stop logic is meant to prevent.
>>
>> With TSO this happens routinely. On an I226-V (8086:125c) running
>> 7.2.8 with MAX_SKB_FRAGS = 17, routed and locally generated TCP
>> traffic on a CPU-saturated router produced 10890 NETDEV_TX_BUSY
>> returns in three runs of 180 seconds, all for TSO skbs with 16 or 17
>> fragments, with
>> 21 or 22 free descriptors in all but 5 cases. Together with deferred
>> tail writes (xmit_more), these returns led to 25 Tx timeouts and
>> adapter resets in the same runs:
>>
>>    igc 0000:08:00.0 terra: NETDEV WATCHDOG: CPU: 1: transmit queue 2
>> timed out 5353 ms
>>    igc 0000:08:00.0 terra: Reset adapter
>>
>> The following patch addresses the lost tail write itself.
>>
>> Raise DESC_NEEDED to MAX_SKB_FRAGS + 6 to match the admission check.
>> The additional reservation is currently unconditional, including when
>> launch time is disabled; match that existing admission policy in the
>> proactive stop threshold. With MAX_SKB_FRAGS = 17, the queue is now
>> stopped below 23 free descriptors instead of 21. This also raises the
>> completion-based wake threshold from 42 to 46 free descriptors,
>> preserving the existing two-times-stop-threshold policy. Throughput
>> and latency effects were not measured.
>>
>> With this change alone, three runs of the same test on 7.2.8 produced
>> no NETDEV_TX_BUSY and no Tx timeout over 8.8M NETDEV_TX_OK returns,
>> including 613k TSO skbs with 17 fragments.
>>
>> As before commit db0b124f02ba, an skb whose linear part or fragments
>> exceed IGC_MAX_DATA_PER_TXD may still need more descriptors than
>> DESC_NEEDED accounts for.
>>
>> Fixes: db0b124f02ba ("igc: Enhance Qbv scheduling by using first flag
>> bit")
>> Cc: stable@vger.kernel.org
>> Assisted-by: LLM bpftrace
>> Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
>> ---
>>   drivers/net/ethernet/intel/igc/igc.h | 8 ++++++--
>>   1 file changed, 6 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/intel/igc/igc.h
>> b/drivers/net/ethernet/intel/igc/igc.h
>> index 17f213cc93e4..f1efadbd9f74 100644
>> --- a/drivers/net/ethernet/intel/igc/igc.h
>> +++ b/drivers/net/ethernet/intel/igc/igc.h
>> @@ -575,9 +575,13 @@ enum igc_boards {
>>   #define IGC_MAX_TXD_PWR		15
>>   #define IGC_MAX_DATA_PER_TXD	BIT(IGC_MAX_TXD_PWR)
>>
>> -/* Tx Descriptors needed, worst case */
>>   #define TXD_USE_COUNT(S)	DIV_ROUND_UP((S), IGC_MAX_DATA_PER_TXD)
>> -#define DESC_NEEDED	(MAX_SKB_FRAGS + 4)
>> +
>> +/* Tx descriptor budget for a head and MAX_SKB_FRAGS fragments,
>> + * each fitting in one data descriptor: one context descriptor,
>> + * two descriptors for an optional empty frame, and two spare
>> entries.
>> + */
>> +#define DESC_NEEDED	(MAX_SKB_FRAGS + 6)
>>
>>   struct igc_rx_buffer {
>>   	union {
>>
>> base-commit: a83267db14681b3be481e02a4d5a38177507006c
>> --
>> 2.55.0
> 
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
