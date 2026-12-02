Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796241042;
	b=PAYWVHByzjg31p15b8GkLCzxCFfaOZaeHG3BfYW0xv3WlD1L63OU0ne5HFGX6Z/3JDe1
	 z4D0vDq6szGVkZ6c0phj8b8k5Y2fBYQ8qIU5RXRFjBkiD9POOM/uyOlFvaNYIRZKmZeDP
	 BTmIJoYvM+cCbAM9spDQdJK/XIHJjg/fbUt5r/zIuGJVYVd1Ej2zFfLEya0KtpyZzBi4l
	 fB348x9C/DEqQDPLCbPKD8hZd3E4SExHhuvaausTnaLwlZj80gkilGy2q9lo19So1UTu1
	 ptNoUV8zzUaogbhpPO6L3/+8jhNVTgLFPzMGD4W+iO5NeBw9pJBPmebAFqvat+1xZVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241042;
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
	bh=+nda82dNEGi9+3I96oBJB80iZrUBvRIx3UbqTR3Ix8c=;
	b=3wKaq9kzyyrpwMMSId4GOe7YFou1kUP2KMrdqkJkHFnpwI4swRsYmVstfzWv6dlowPnb
	 5I+kJW0I5nVA5YkpDgpjGHC8aJTOMcAAzALdd8REDnLIRau90aamED5AjEV6+rfjrgcyr
	 0QjZtbkJQQWaiJGVTn5ZunM97L6Qn2kCIs2OhMdd8zWbeG5arYUvN2EzbHcr448q4tYZh
	 SOMFjm02xIxaBD3eZs+50IYBMsyEcbv8sczQpM1ndTTZ3d3wxeSu1e/UQvrctu7tL037F
	 Bt6rbMOIX3daXA7Ia2ACq+Bj9IUoTrGKHrtmU+QtOHT293bJb51nG020w78s4IJ45Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Genx/kJi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADC1606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ADC1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Genx/kJi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796241043; x=1827777043;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=+nda82dNEGi9+3I96oBJB80iZrUBvRIx3UbqTR3Ix8c=;
  b=Genx/kJiuaSCYU7ooNy7FVP3tuQtELKw/C6HTFWAAFgV8xvRXm+Ia2me
   6+oSGBKE0Jz/RH7W6ch8DBZzjPJFxIrZeSrudoUbr9LCwS9MytKarN4WO
   XSOBLu4I7YPIewW1I3U00yTUk6hoyVBAqHc9jE6eA6lDY20c2RghFxXOv
   VbDaHNLfk0UTb59RfWll4RMjf4TZ6qIcLqGlqijV32mVNiY6x+K215k21
   yeCkjCeJq6KPwnCgX5oC0+WZFfa2l3eIS+Rae49H9dcZj8odCIfkIv2vI
   u4/iP4fWwt8d17ESX7+7oSIO7UA9ak7oIpFzPSiTkcUg+EhIYaY8Dazx8
   A==;
X-CSE-ConnectionGUID: sVzb4jLOSbeYlYCxwCDsbA==
X-CSE-MsgGUID: 44RvcmV3QPmMtcH/uYVevA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5112178"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5112178"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:13:00 -0800
X-CSE-ConnectionGUID: dxaewZMSRTSrsK0u8eKKSw==
X-CSE-MsgGUID: eiS9+9KHSu+hFpOAvjHPUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13427897"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:13:00 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 11:13:00 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 11:13:00 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.24) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 11:12:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V1GecX7YwvEAIyMelSpElUQFyR/+7/qORtrOM9ILblGbWNXrMjs6P+TcmJQoaLL9GAoWF9dluQvAoyWwXlOYY6NN5jtY3LSFLBL61kIniYLhOvh5zUftXbCPfpB7GWjB0iwvq7CUQ6gtuG7HkQG/lnFml1wFjhSOAzjU8ECOwZReCmfP7N8UUXQE4ASafH4UDMkf+fbMMNgTuDtRSEWPxWKXWtSxw7dQCnND7wjiIk/J20FVDtyhkCGPSirmRzAqkihH+sGNBZL2ShxGupgXOY8J1ZWyMZmFUxK1oPOHU4thMobVTXJZuWZaJLEptEHHwL0vapIrkC8Bym+XDTBDSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+nda82dNEGi9+3I96oBJB80iZrUBvRIx3UbqTR3Ix8c=;
 b=qClpsF7+P3Z6/wmUEeRUQb/25AmNeDADkyedMOwJm9vTq5BYFuVqId9gYIUkSVxD5utKdYkJ6szQDHoyy8fTFKdvBKgsveU3Kw3igsRTuRzWJ6QbAAcnkMDV7nC+J1NzdAd+4+OorfNN/ZAmF+oluSw5Nw0kEel5iuZMySj/26DZPlrLgnRo7tg0Vu44qW8exDXK1Cz4W1/qLBXFC4XwjdQT+GnqTEcorJhoodCqEa+IBdxdd6qKyn/v/kcy6+LI0+pdpOeYR0rwJNcpnlhNKQ9idYCPbsKnyBnfhs7IRxcomIIWUoSU1p2KcokCaHlKtYu5GyST/JbBXgJ+MsByDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by PH3PPFE26A71A1E.namprd11.prod.outlook.com (2603:10b6:518:1::d58) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 19:12:55 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 19:12:55 +0000
Message-ID: <ac8a7514-1fe2-45a9-8617-31f2037541d6@intel.com>
Date: Wed, 2 Dec 2026 11:12:53 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 06/12] x86/resctrl: Attach ACPI ERDT information to L3
 mon domain on CPU online
To: Chen Yu <yu.c.chen@intel.com>
CC: <tony.luck@intel.com>, <tglx@kernel.org>, <bp@alien8.de>,
	<mingo@redhat.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <babu.moger@amd.com>, <hongyu.ning@intel.com>,
	<chen.yu@linux.dev>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>
References: <cover.1793864720.git.yu.c.chen@intel.com>
 <ea099619212cbc4e58dc81b14476cc1af5bda880.1793864720.git.yu.c.chen@intel.com>
 <f821c042-1d52-44e9-8476-80671fc601b3@intel.com>
 <awhNDAzCfctFsUMg@chenyu-dev>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <awhNDAzCfctFsUMg@chenyu-dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0236.namprd04.prod.outlook.com
 (2603:10b6:303:87::31) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c2bccc8e-0ea6-4b7a-6b01-08df50a84526
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261026121527099003|261026140227099003|10067099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: OBB2WDrOU5KKbZqRYMKrGQbuVrV1i9jjKPY+P/BaWPhjbwY5SQEB01pw7VOZS383g7sq6WhzaqT4/3LFPLY7aSalQAVbek9Z1a65R+EqIS9f3h1RRukENyFVvzzKZR/HUxst3XFMFyT2Lmr6xMbOybzNluY8su5Q5Co7gSfTe1KVQLNzlEx1/1Iz1TK7KSfqlAi1PHjbQTMd+LaHtDDYhxaxNypJzECd03B6OZTS/z01co7bY2yAJsHQ2pVuJGGpGOngRPyuo/jXaT+6mCLNPuFcCo92ukehbZdgBiP79M5NWXbnTIQcFdLvJJNyqcPX75kpVMadddLT+sbBBPyv8eP2aHv7ejGKDtp+FPkK8qBDRJRf3/wFP9hYgUWfIVB+tbAzyykz36pZ0bZxA0atQR2Dvr+FoaHyUudFwBeTSWkbWOvHirC55y9vEkqPQIicouYvk4V+VgIq5oICo0DprJBUany1qDDjJh6K1dHwazfJvrkFWaGcLQw05oG7wYnQVgw3cnZIhpGF7p2EyJZNT2lmssYClNpLBqzJCCrMkYB6dxskM88Rb/SywMYurJA8t+nSxxOrxUWddBK9/IvOIWt4uurWAoWC3SaCilWx9tYYmfbIWCpAes3Tufotism7qQY+HSK0elBCminCUjH+ZbtI2yQPNrcORdsgsLXijMA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261026140227099003)(10067099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N2ZCajlKWnZ2Nm9mcEFGL05QMVloVGNsaE91VWh1V1M5ZFdmVWhGZmJncjkz?=
 =?utf-8?B?SmZ5RERkODBJTHk0bjVEMk5kc0kxM0ZIa2VWOUUrWFg5dlhhNC80ZVJjWTdG?=
 =?utf-8?B?VFUrTU1jTW9RRDlXZ1Q1aFA5QUxaKzRxc3F0TG83TURKYjNnQ1huWjI1b0R5?=
 =?utf-8?B?VG0zblJ6bUhqY2p4Wjg5ZVFjRWRFU0FHZjd0bk1zMUU5aTNZRTlKZ3pvaDQ3?=
 =?utf-8?B?Zk40ZHRVeHhvUG05dlBLb05rZDhxWDlTVUx1RWwrN1ExcVlMejBwcmMzcUVW?=
 =?utf-8?B?ZEpEeU51RXJ4M3cxTTdZV25xVUc4cGpNOWhYY2xiclNiMnZselNPZW5nVTYr?=
 =?utf-8?B?RUxSc1lUUTJxTDJGeEV2dXJLcGw2RURtaGpSMjN3ZmVNL0FCc0RZa0NnaVRw?=
 =?utf-8?B?NW9qR2pFVGtTYmdYd0RUTFUwYjY1eHduajF1ekJOU2QzazZLQ2k3YzI4c0Nh?=
 =?utf-8?B?bTRHTktrSDcxYjF1MmNraks0elBOeDhTWEt0bG5mbXd4Qkc5eXlhbkRxcG9S?=
 =?utf-8?B?S2ZxQ1NlMWZkRkVBVWlhVDB0M0FoUm9QeDhOeHhyTlJYSGtOREUrTm1Idnp6?=
 =?utf-8?B?TExQay9JY08zeThLdkJvaGNONmZxNUpwOTlGamZQYzRINEJOcXkxYkUraThV?=
 =?utf-8?B?WThFaEYrdUZRdGFmYU5BbFREOFllRHFXVzM4OTdJK0NxdU50eEFmWWNFdzZp?=
 =?utf-8?B?bXFmY2xGMmtOSE5UZ3djNEVvM2FjZ3psRVVrNjQ1dmZzOFNvN1l3b3lNalRL?=
 =?utf-8?B?QUd4b2N4akE0bU12ZDU3T3JIM3BxcmRjK2lFYnJXRGhPZnc4ZGk0djZueXRK?=
 =?utf-8?B?U3hvSEJVVHJaTlFPelNxNWZnVVhnN29haktHakl4V00wM000UThwOTc0OUls?=
 =?utf-8?B?YVJiVEdqNVA1ZUFzN2w5Z1poYnd6MjB0VWtmWkNjL0ZaL1J4Q212SGFacVlz?=
 =?utf-8?B?SUp3SWtFekRSa0VKWnc4eWlWdVc0WFRpRE1MNEptTUk1eWN6OEZ5RGU0VEgw?=
 =?utf-8?B?aXVHbWs2YWRWanNUS2Q1UlpRbHZWdi9Ucld1NHVVY2hBVjdhMUVMT3pBRTlD?=
 =?utf-8?B?aXNDTExUTEdNendGeXpqMW1PeG90L0YvVjJSdVh4eDluWFBoaFFpdkVOdUdx?=
 =?utf-8?B?dHZ1dUwxbXJ4blVZc3JhLzVTTnlGdUhZUmEzVVJkZ0VJQTN2Nm8wZ2RMbkQ3?=
 =?utf-8?B?akd3T2Z4cWJMdmY1RzdlT0pEWlFJZGY3amI4NmZrSEtuZkF0S2JxbWo0RG16?=
 =?utf-8?B?TkNvRGZIcE0yQmFTU1kyOXVmSWk1dWpGTUs2LzZ2TXZjcm0wZ1Z1N0FIMU5z?=
 =?utf-8?B?YTlMdDN5QzhWQnRXanA0MlRSLzZkQ0c2RkVnZElBQnlNbG5wSDc0ZEFyQVFy?=
 =?utf-8?B?U1ZldHQ1cE4xQWpseUlqY0pYTkFOOW4yUG9KUk50TUxvdm1LNTBxR2lVOURa?=
 =?utf-8?B?QzNHNHdtcFQzdTlaOUUyUk1yRjltc1FQd3FFMkpSMGJNMzZFUnZocjVZV2xu?=
 =?utf-8?B?SC9LZnNNdjlKeVp4aGZyaGQ1R2U0QUJzTVNKR1pPM2svVXNpeStpcmxCTC96?=
 =?utf-8?B?SytBWG1CNlFGemFXbm1VSThXeGdhQ0E4NmhlSFZ1UG9GSWoyNTN1bTQ3cmxl?=
 =?utf-8?B?UFIvMVo4MUIrV0F1a1YvVzljR1pIaVUzbDlESkxVd21pcUJLMmtobExSMnFZ?=
 =?utf-8?B?c3l0OGErdDVhM0tiS1VXVytrcGJSZURrK2F1NFpab3I3SGNxUDNjNmdEYVlS?=
 =?utf-8?B?RkhtYWwxMmM1aTBnd0RKYUM2VFlEOGRycTdYQ2VSMGR1L2tvcUIxR042SEFL?=
 =?utf-8?B?dmhEKzNocHV0VXBHRXVsdG5ydXF0Q3g0RzhnRmlvUGZwSE1TNThnUEp1YWgw?=
 =?utf-8?B?SWtMY0pQTytlVlliaWVsNGt1cmYwZjBKN3M4aEhjcDhTSzgvTk43c3U2dmFq?=
 =?utf-8?B?K3JQTnNRQmRDSncvS3UwaHRCeW1jckVxK0o1Y2pFUkZXVWVaKzlIYjZpZCt3?=
 =?utf-8?B?M2dSQUplZFlaaklTY2ppZCtkMHgyVnAzMUNyUVpTYTBkWGgzWFNJOGcva2tm?=
 =?utf-8?B?L3lQWWhrZmRVd24xeG4ybG1mRUVxZHFGZEYzaS9nWHFhd2pLME1qUEJpMFpk?=
 =?utf-8?B?blRxQkFkVGxxQVhNN1o0QTcvT2RnYTAzclB4TlExcUVIUnFaSEtlZzM0aFFr?=
 =?utf-8?B?YUdpM2E3UGlodUU1Q0hzREZQMGtxcm9DS1hsMllxZDdwMWdscitmU3RTRytx?=
 =?utf-8?B?ZWxCM2hZM0hoWTg0eFFPYnZqR0pBaGtWbUpjSjlGYVFVTDVjVkduUXYzS1dR?=
 =?utf-8?B?dDkzVWQ2MzhhaGtobmJKOFhrNlFnK2VGejZxb3piYjI2enhlR2U5R1ZKdlJG?=
 =?utf-8?Q?bZ9igCUB5BQY69lA=3D?=
X-Exchange-RoutingPolicyChecked: kTV0Vxnrr/l+bNRPdrsC0zmVUhhk8kI/tKI8MixvZhIeMpt57AJgDG86NwDs8+/URs4mPADuHSXQ7U8uTTV4/Eh266YLU+YbhFbYJe2C9iidMMmrPs7iKWH4OZl6jol9fQ5joAIXn0ElYbCUUvvH5S91d1jRiBdk3jmhclI8oeG3BQum3fjc9Ij0mm28Fb+bY4htYsbAJqxoSlQ7CyqlKe6FoIHE552o6fLO//JB6BssQ6bEdG2KhxEfk3xWl5TNINxWbhOeSF+hBW1ski8n9SMw6wGC6sc1UQ0dPHlhIZQUfcsZg2d3wHWRdcirS+wXhgXtvMBIGRBz/8n27iwZZQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: c2bccc8e-0ea6-4b7a-6b01-08df50a84526
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:12:55.6268
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ewh2SgG6adJDNO0DaXIeAfZ1pWnjIyf0yL2vuYUfmhexIzwvI4q0B3AiJjx1OpSv9ALqysaJfs5IHEZSBQ1AFXeGWp5SOEUKbmGM5OTkpVU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFE26A71A1E
X-OriginatorOrg: intel.com

Hi Chenyu,

On 11/26/26 7:15 AM, Chen Yu wrote:
> On Wed, Nov 25, 2026 at 11:05:24AM -0800, Reinette Chatre wrote:
>> On 11/5/26 2:08 AM, Chen Yu wrote:

..

>>> +/**
>>> + * erdt_l3_mon_domain_setup() - Associate ERDT table information with an L3
>>> + * monitoring domain.
>>> + * @hdr: Header of the L3 monitoring domain being created
>>> + *
>>> + * The CPU creating this domain has passed erdt_try_bind_domain(), which bound
>>> + * an ERDT domain to this CPU's L3 cache ID. Without SNC the L3 monitoring
>>> + * domain ID is also the L3 cache ID, so a match is always found and
>>> + * hw_dom->d_info always points to a valid ERDT domain while ERDT is enabled.
>>> + */
>>> +void erdt_l3_mon_domain_setup(struct rdt_domain_hdr *hdr)
>>> +{
>>> +	struct rdt_hw_l3_mon_domain *hw_dom;
>>> +	struct erdt_domain_info *d;
>>> +
>>> +	lockdep_assert_held(&domain_list_lock);
>>> +
>>> +	if (!erdt_enabled)
>>> +		return;
>>> +
>>
>> Could you please add a struct rdt_resource * as parameter and add a warning here
>> that will complain loudly if r->mon_scope is not RESCTRL_L3_CACHE? This function
>> currently has an assumption that is enforced elsewhere that makes this flow
>> difficult to follow, considering it is called when SNC is enabled but subtly
>> relying on being gated by the !erdt_enabled check. 
>>
> 
> OK, this is to protect against SNC I suppose? Will change it in next version.
Partly, yes. Primarily it adds documentation and enforcement for developers that try
to understand and modify this code at a later time. This is similar to how a
lockdep_assert_held() is more useful than a function comment that a lock must be held. 

Reinette
