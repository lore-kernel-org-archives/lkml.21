Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796922957;
	b=s/K2RkJ00bulTTIXP46TC6HdiapiaKa8O1CCayQ4FtTvrzOJm2p7kOq/pjCTUp+wtmeA
	 0CsnIIm+SUF5Jxx7C5IfahOI4CMCD1IvPTBoJqrh8biV7u+BiLiMVL7WMBXIh7YxWRuTo
	 ISXLC8H0AVTtEHQ8JMXCc3gXaKbDMzoohz/FVqjY6nn1DScgCbJrwgodGEcURloDCOAS8
	 u8zcjNyfgjik/6O4/PnDZVSzJvZnlpzPvQWzuwjfQGVu8qAnWl1W7e9N05ePYiM+4/1Yr
	 cJLqnYe0CWe1HpN0EnI98QGVS2fJwviOkj4FlVMR1oxc/6tzhp8iTOIVvn0TbtgOwbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922957;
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
	bh=6yoBtEc5JYTDGa9tuDxN0217cO+HZ9ZKNWyIZiE7H9g=;
	b=JESYoQ/z8GWUmJmyHIpzPTsHVQP3AEUZ0tSllCyrQs9nQvGmVZ8EyEPPnPl1qh54MXOK
	 aCwV8I3J65wYaCm6AocTzebMvnj1idk7Pzz4MweuAQdQYW/oUQxyRM/Q1q7xAgHK8T7um
	 vFr71rfqdEngB/dHElOXR337NQrizwgdK51P0fwyaFGAyRf3FYIsKTIjjekSFm1LFr4eG
	 4Y7R1XePs8a/ipJWUxA3YAZVant2Ndysbs2v3Mbrtodv/Gb+wwFO0UnKV0dhhhN2SKTrs
	 98dOySsLlSzrw6ilRSDd2x5+zV6+AOo0qiga6rEETD3EBqBihfIRI+4Tjp7Q+tNflDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="iRyK/DHo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCC2606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iRyK/DHo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796922956; x=1828458956;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=6yoBtEc5JYTDGa9tuDxN0217cO+HZ9ZKNWyIZiE7H9g=;
  b=iRyK/DHocEjzaU3rkaF5vWEZfZ3AMPQKxNnA3Loh+sYgHtm9qBU4vWah
   P45IgQXGR0R3spr3BRuY8rVaHdSgKTxN7uKZ1a3Gb44UXMFflz/LqMNj/
   Y4jFJAdwoOYv4H/6gYZ6Ockyf+oBPL94RHXNu90MRNCMkiwMb+NUZoutZ
   bbAiwQc9ajunzwN0I4pYE1T56mLvGj7Vyulbx24nSG4Fi/B4Za/mww73h
   sXOTgsWS0PaezW4qf7ga4ZPAaxYwHFUNdS7XzD8NGK6Ra2U++IaQVxeV+
   Br+OMslwL4EQYR0MAB1jEiTrmBUAk5pLIqXrAam8oBATcIR4raBtRpXSr
   w==;
X-CSE-ConnectionGUID: fJX7kBL1Tw+CTWgdy60LnQ==
X-CSE-MsgGUID: CdX1KusjR/yv3NDVq6VU+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5854253"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5854253"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 09:15:55 -0800
X-CSE-ConnectionGUID: 9uBwzn3BRNu36IcygWaL5A==
X-CSE-MsgGUID: UTVlpdEfQiuWeLIKk1cO+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15438198"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 09:15:54 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 09:15:53 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 09:15:53 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.53) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 09:15:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BZ9ZQl1+cEyLAXJDIif9iIOF7gIw2WtWiJyBk6FpSMIFdg0Y+UR+WCOiH5H/xRavsm/4VmjxmIT3r3fsz4lpkMrxwmY3bulVKwvuiMQli4jzNuG40TT28Fg8U9VGUbN49zGMV7wm6V+jOz3FUNG3kL4OPjXyhLDl2nb0ydohSxRl04s5aTS+dwkVKLFa6W96beylYooiCoPgR1puy5vopyxzs3BwBsn2urnOePDFrSgi7HC5SeB6B3LFZfy4DmrTtjHapf0ZZUjH6EePVLyfJOWH0WEFn84CEkjWail5b/tY764lYpnpJZcLcitfKVw8tf5syPBGZwhKvNrfT0yDoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6yoBtEc5JYTDGa9tuDxN0217cO+HZ9ZKNWyIZiE7H9g=;
 b=yTiipL7+CU2jOHV+YzelywkLAJaXz/2A7r491jOZ8rtdjeBO5sNT22oLuWPgtbKi9OLMG98i6/7SrCAI2RCCysBJHicYEpJJkjlb57IwLa/WN4/tAi5urkesU6evkSWbVuEuTDk7R0S83woEvyghb2b+j7qpHwyhCJer72qUNvh8U+VThQy13z+bFHM1oR4s9W8w8WuDEeIWzR9tGgOfrP7S1/2EA96+zvGLaDxUy+huckIga2CRF5ymL28K6m2uDxFNjw0iRHr7UJe5kgXHL9ery2YUI03KCRESon4HE6TfraOnz1kQz7TLoO5RzmIoxENO/Kuh9yFAoG7K3K+slg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by SA0PR11MB4541.namprd11.prod.outlook.com (2603:10b6:806:94::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 17:15:45 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 17:15:42 +0000
Message-ID: <6c8b76b1-ee7b-4c38-afd7-f012629267ee@intel.com>
Date: Thu, 10 Dec 2026 09:15:40 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
To: "Moger, Babu" <bmoger@amd.com>, Babu Moger <babu.moger@amd.com>, Tony Luck
	<tony.luck@intel.com>, Ben Horgan <ben.horgan@arm.com>, James Morse
	<james.morse@arm.com>, Dave Martin <Dave.Martin@arm.com>, Drew Fustini
	<fustini@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>, Chen Yu
	<yu.c.chen@intel.com>, Jinjie Ruan <ruanjinjie@huawei.com>
CC: Borislav Petkov <bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>,
	"Dave Hansen" <dave.hansen@linux.intel.com>, Peter Newman
	<peternewman@google.com>, "x86@kernel.org" <x86@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <b63d0868-68ad-4635-acdf-7a80adfc1346@amd.com>
 <e7888a66-6f8a-4688-8060-dcfdb4e892a3@amd.com>
 <4fae6b67-1bab-4c22-af5b-e251e2d40fda@intel.com>
 <849ea1c6-3371-4dce-b8ed-b4383ee7d1a0@amd.com>
 <c7fab4fa-dc17-4cc6-a3b2-eec259e1327f@intel.com>
 <4b7db855-8292-4d51-b160-3812289d44c1@amd.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <4b7db855-8292-4d51-b160-3812289d44c1@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0133.namprd04.prod.outlook.com
 (2603:10b6:303:84::18) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|SA0PR11MB4541:EE_
X-MS-Office365-Filtering-Correlation-Id: aacba75f-5295-4f78-bd43-08df56e1383b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|22082099003|921020|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261009223027099003|261021121427099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: gXNOGqIPCTXvJeJDxC93bGx3K6OmjMb/my/Led8PMi6QvJCdbCTc0YwqaowyChBOpsMzhk6AFKigWgAVtS/QPR8A2vaYUP2lsalfCYVGpemQeT99ebLQK/2WRzPuge/LbvGWutUzs8TlBxhU7Y7S3AgV8s3wIt6Gi8OvOWKv4h+DOuRC2/xcWUMLT7T0VyDO5ZPUGeVxGFX9iPDX5oLSmBM5GO3msL5PQ83r3BGbyL/g1KRX6pZxxArq3ounyvE3Mxy1O1FtP8H1T3WP3//byF9/l6xigqkA7FxDd2jh6Oh6tkVn+AxKCg8/bScwKjB24E29EfouHDXlI1KaJPX0rvDkrrzGRqS+O6XAffmAoRB+I/CdOqZqxfs5aTXqTMkyE59UtzcUukDBU+HEgX4CHNiTxZz+PPaLX/7rHk51cD6lMm1AooFcbkxeBWgsHpbTXw5jw+66uH6ktu4JQApHVydT9Bi0lQOZ9j4cWJ4/5oQ22hswp+6RXKuuKAVHI/cbpaFexoB2J1704BkeDtQLyWTt0k3fCf8EK8VwyDWX34rgJ1VyULrOjFXXil8T+2jpcGHdaBYktlxINV5+rfSG79HL1C0KCc/gd2qxI/eTXG8whOlZ/9WJdoraOL41GOOpFDun5OtL65YnD+OMWRxu6gtKMMx5LjvD/n/aPZokNNQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(22082099003)(921020)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261009223027099003)(261021121427099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aUp4QlRkcE00MGUzeWJ4NHJ1UFJkZC96a1pWcy9mOXlqSUtCMUhxN1V3Rkpi?=
 =?utf-8?B?QjVmYzhqQXVYWSsrb0ZUYVRNRStzZGY5eStPaEJ2NmVYdnZPZXRNaEM2eEZl?=
 =?utf-8?B?dTZ5c0pSQy9sVnUyV0xGVytlendxZ2pESlJBL3VOaUd6ZDErT3d2NGJiZVZ3?=
 =?utf-8?B?SjhSUkIzTjc4WjVCWFFzZktZNUhqRWhYMk5pNStIUWRvNG80VTdWL0h0ZGZ0?=
 =?utf-8?B?QzVkY0lyd2FTOTFQam5GL3NHNXVGaGZkWld1Ym93Nnh3VTB6Q2VoOUJpRVFz?=
 =?utf-8?B?YmtMMll2N2ZPOG93UXF1MzlLbHVIM3lkTVY3UjVJUTJPdnNXRkFQcWxROHMw?=
 =?utf-8?B?YnVzWU9PYVRDRUI3VzlZSzdERDVzaytnMHdLRW50d3pkZGs2L2I4KzBlWWkv?=
 =?utf-8?B?b0hmOVlLNmxqeUdOZkN0L0txNGdpZkFRdFB6VkZBLy8wRlNLK2ZsZ2U3djRo?=
 =?utf-8?B?NWFiRTBDTE8xZ29tZmIwaFF6ZGtYT2d1NFRqOEtxaVJDajczR0o0SWNSVnR0?=
 =?utf-8?B?NzVoN09RWmRWRm0rNjdiMVBEdWVwL1NOSEo2ejBuSnRzSzRsNlF1cE83b0FH?=
 =?utf-8?B?OEtRNnhZVEZua1lKa09GYkhGNmhDUm80V3hnSDByalZJR2hEcUdzT0M3aHRx?=
 =?utf-8?B?MUNRTzF5a2hhcnFiZThGb3F3Q3YyRXh6b1lBclJqYmZaT3VQa0R4VGZDREpG?=
 =?utf-8?B?bmxpejBEWU5hOTF4bkQrOXJxQW1XaDhieFVzWWh4NzFYRDVSSFNwQ3dPUjNU?=
 =?utf-8?B?cXVUYlU4OEkvN2lBL3FMTE9IQldSOXBEc3FWNlpsZkVtZTJpcENVQ3hGaUQy?=
 =?utf-8?B?dHpUa3RiRWVYcGpjaVdOTENubEtUaFRHMU0vQVU4d0FXZXhCNUhFaGVzNHB0?=
 =?utf-8?B?LzF4anlSQi8rN2MvS0ZXbGpXUHVqcHNualU5LzRxbHlROXRTVDEwYmJEck1D?=
 =?utf-8?B?c0cyWHFGOU1XZVkvR0xrUUl2M2RGVUN6S2tveTc3RXpjZ0lzUFgxWGNLbFlo?=
 =?utf-8?B?ZWQzTkRyM1h1Ni9JQUlKdElWeTBGdEdkaVRyNCsxQUNEYytoOUlTeXI1STEw?=
 =?utf-8?B?MmxudFAzRm9VTCtsNGM2MXZzQ2pvSGxmNzB1VjlaVGtGd2tMNnFadTZWUlNr?=
 =?utf-8?B?WkZIdjJBYjF1RVcxSE9ITzV3cjJLOXFNaEN2OHVsNHdnOVNNK0M5dHM4aTY2?=
 =?utf-8?B?OFZWU29jYkVFRks0RDN5eTdvMHFtU1Z5M25oaEF3a3VHTlFESE5RUDJDQ0FE?=
 =?utf-8?B?OFRaNk1jVUI3WTJyNEZ3Q2FETDNSVnNobEhYK09WTFk3SjJYTTN0N2tiNGc1?=
 =?utf-8?B?NkZCMVZ5elJQbCtEdDZ6cFRQekRqcUoreE5LT0wxZWhWZ1JZYXJGU3pHTFVr?=
 =?utf-8?B?UHh6K3FXWDIrM1dLMkRZQUs5UHBKQU9BUm9WUlIycklJU2tZYmIzbzlHWUxH?=
 =?utf-8?B?UjVDZ0FQM2dHTjd2YU4vNVZwL3Awc0dZdW1lRTJtVnFrTnRYMERjdnVmd096?=
 =?utf-8?B?amJ4OVp5NWRDOGdzM2gwK0Q3a2d6SkhlL3N2VHRlRmZGa1RNa3ZpdmNrSjI3?=
 =?utf-8?B?Q21YWXR2azBZcms3czdXaDZFcXJwdXhNTERLa2U2eE1WWmRRQit4UE01Vi9u?=
 =?utf-8?B?bW9GODk1Wk9xYlVRdVJCM2FjamQxY2pIY3Q2Y25oTU5sMlpMYVloeW4xL2lS?=
 =?utf-8?B?NlpPQ2dIY0l5OFBlNUJycTVaL2twOXRqSkZ1c0RETnhiLzhVdVo4Q3BUS2Ur?=
 =?utf-8?B?ZHBEOUp0UGZ3VnUwQVVSMGN5YW5BYi93dVlLMHhLYUw2UU00MURiS2RzeXBx?=
 =?utf-8?B?WFpHREgvN3RHUjliWGgrVVpqN1RDcGJ4VWVSaDdFUUxHWjNYQzhYckxGaTNn?=
 =?utf-8?B?d1dQQVhhZXVnQTZYK3NKYWJnNnpNVHVSdDRnV1JhZS8xbUJaSndzNG5XdDgy?=
 =?utf-8?B?UlRwMVFEZU9JcHF3UGFXeDg1VnVzNk1OenlsV3htakg1dkM0UDVtNEY2RVFw?=
 =?utf-8?B?NXNnVUdqTzhzcHFxakh3QjR0bjBhaEZ2NHdPYlVmNWI0MzFNRVB1bVZrZWYr?=
 =?utf-8?B?MnZFRDFIV0F0MzUvSXBRaTI2QWRXdEVJZGlvVHZtVHR6K0RTdkVNLzhoZ0ha?=
 =?utf-8?B?TmxLdWRESWVYL0JBSEtDN3dLNFFOZkZienM0a0Q5alJQMi9ERlVGa2xCcVFu?=
 =?utf-8?B?a09XcUZYWkFlVnVhVlV0ai9hMjlsUkJUcm1GMzVrbXowbmQxV2t6eGU4RmtC?=
 =?utf-8?B?eEV1djZKOUlMVGFLb0hpVWlKTjFXT0tSNHdIVjd2MEg0VjZ4QUcrVDc1akhk?=
 =?utf-8?B?R0lKNkYwU2g1NHZkc1YyUWhIcHFmRlRvTlJWNC9Vc3R0eTFTUXJ6TTdQWUFp?=
 =?utf-8?Q?TqnHW33sn/EtDGik=3D?=
X-Exchange-RoutingPolicyChecked: NPbaSOlX/hS3xl/O0is7bCyMEVKronI1BivKfMCgR/T8jKWLazfCg+gMFdXHwqhXesoQVnaKnjaWcCQ1NtqE5Z45ykRRji7BhVypPthxVQOYbJquTxPRvCg94ll2YWdh8bYwGhaym8MVEvZVhOZh1ipxmOYqmPQ3kwGue3IWDN4cNEdkc4JbWJVARBluhb3s8pEUvdYkaMxltR4YSwwxntkZWXcMVzQ5A76AnHIOPC1rM2fSHYOgaey7DTnikmWYqm/V0x57S6gAyXV/WI8M2r1hKLbsNFS9JZGl8WYXvHV6pAIBrYgGvE0Pr1rmTvrF7/6GJyrQM3xoEuHkercZvg==
X-MS-Exchange-CrossTenant-Network-Message-Id: aacba75f-5295-4f78-bd43-08df56e1383b
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:15:42.2988
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /+O12pyWS7l3uWkCc9v1vKKapk/28aVTkmWeryy72B57gPPpu3zSU7jL/w41LLxrWRxIJjfE5zke/TbdOLt2s2jPC+b4/oF3WP/CAoA3sLk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4541
X-OriginatorOrg: intel.com

Hi Babu,

On 12/10/26 8:29 AM, Moger, Babu wrote:
> On 12/9/2026 5:08 PM, Reinette Chatre wrote:
>> On 12/9/26 10:06 AM, Babu Moger wrote:
>>> On 12/7/26 21:47, Reinette Chatre wrote:
>>>> On 12/2/26 9:14 AM, Babu Moger wrote:
>>>>> On 12/2/26 09:31, Babu Moger wrote:
>>>>>> On 11/19/26 23:04, Reinette Chatre wrote:

>>>>> One question about the naming:
>>>>>
>>>>> User interacts with the supported controls via the schemata file. The schema name of a control is constructed as:
>>>>> <resource>_<resource_scope><control_scope>_<control name>,
>>>>> <control_scope> is dropped when resource_scope == control_scope.
>>>>>
>>>>> For GLBE, the naming would be something like:
>>>>>
>>>>> MB_L3NODE_GLOBAL if the control scope is NODE
>>>>> MB_L3SYSTEM_GLOBAL if the control scope is SYSTEM
>>>>>
>>>>> Is that the expected naming convention?
>>>>>
>>>>
>>>> What does the "GLOBAL" signify? It looks like a scope? Since the control name already
>>>> contains "L3" and NODE/SYSTEM scope that makes it clear what the resource and control scope is
>>>> ... what does the third "global" scope signify?
>>>
>>> "GLOBAL" is the control name here, just like "MIN" or "MAX".
>>>
>>> I chose  "GLOBAL" because the feature is called Global Bandwidth Enforcement (GLBE).
>>
>> This sounds like the AMD marketing name as opposed to reflecting a property of the
>> resource self? What if another architecture comes along with the same feature and calls it
>> "Universal Bandwidth Enforcement"? resctrl fs is not a place for architecture specific
>> terms but instead aims to provide terms that reflects what the control _actually_ does.
>> What does "global" signify? Could you also please consider my question above?
>> Since the control name already contains _two_ scopes (L3 + NODE/SYSTEM), "global" reads
>> as a third scope that I find unnecessary and confusing.
> 
> AMD's MB control has traditionally operated at L3 scope. However,
> customers sometimes run workloads at NODE scope and other times at
> system scope. Managing bandwidth controls at the L3 scope for these
> workloads can be cumbersome. Therefore, users requested controls at a
> higher scope to better align with their workloads. That is why it is
> call it "Global" here (meaning either NODE or system wide scope).

Right. To use this new feature user space needs to know what a domain ID represents.
The GLBE control can be either NODE or SYSTEM scoped and the existing planned naming
(MB_L3NODE or MB_L3SYSTEM) already reflects that accurately. Adding another term
("GLOBAL") that can mean "either node or system scope" when there is already a term
that indicates the scope specifically is unnecessary, no?

> 
> We are fine with using either MB_L3NODE or MB_L3SYSTEM, depending on how MB is configured on the system.

Right. Depending on how system is configured the arch driver needs to enable
the right control. Do not use a generic "global" name that leaves figuring out
the underlying system configuration as an exercise to the user.

> 
> Now, I am wondering what changes I need to make to my code in [1] to have the control appear as MB_L3NODE.
> 
> [1] https://lore.kernel.org/lkml/849ea1c6-3371-4dce-b8ed-b4383ee7d1a0@amd.com/

ok.

>> I understand "GLBE" to control _exactly_ the same resource as the existing MB control
>> with the only change being that the user sets control values on a collection of
>> L3 QoS domains.
>>
>>>> I expected the controls to just be named "MB_L3NODE" and "MB_L3SYSTEM" as
>>>> highlighted on slide 5 of
>>>> https://lpc.events/event/20/contributions/2368/attachments/2066/4625/resctrl_2026_combined.pdf
>>>>
>>>> I understood from your message
>>>>
>>>>      https://lore.kernel.org/lkml/9f5c1a72-90cf-44e4-a269-7bdbd0c923b8@amd.com/
>>>>
>>>> that you agreed to this?
>>>
>>>
>>> Yes, that's right. I may have missed something while porting GLBE on top of your series.
>>
>> There indeed seems to be a misunderstanding. From your answer I understood that
>> you agreed to MB_L3NODE and MB_L3SYSTEM. Do controls with such names encounter issues?
> 
> There is no issue with the naming itself. The only requirement is that the control name and the schemata name must match.

The schemata name is the control name.

> 
> $cat schemata
>             SMBA:0=8192;1=8192;2=8192;3=8192
>               MB:0=8192;1=8192;2=8192;3=8192
> MB_L3NODE_GLOBAL:0=4096;1=4096
>               L3:0=ffff;1=ffff;2=ffff;3=ffff
The email started with accepting MB_L3NODE but ends back at MB_L3NODE_GLOBAL?

Reinette 

