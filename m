Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402031;
	b=qjnUvm/kfuPvmad3RZx1u74T6+OHMCsZKINJ1TE3BdOPsLJNKHmIQfBTLRdsSwR8Zqry
	 OGNkTh5thTqDFs0/7fe5526B01rDA2aVMjwAtkN5cWmeM3DVlg6pEr4pnyczH8tGkYw39
	 aH33BUeQPFddrD+Fs3HorjghUMlQEbhjwNEQ4PmP94h/LZBuLV90ySS1TpTher+nkKRqL
	 L7voZz/4dZobGu+Hzs2n/Rcgd/hWBVv4z74ZNepGN08KrbDysSPUYSnR9Gv8UAPMSU/IG
	 4Ucvxx+d6zEoO1oP0dUlf0baRlxwKbd08n7/eWjvqhgmbjgVIA9z/Oc7/q5cm6WJWxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402031;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:From:Content-Language:In-Reply-To:Content-Type:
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
	bh=/pyxfIdxaVp720n1CXDTFL/Zu1krYkB2yjyN4YMvw7w=;
	b=DeeS6XONz/NCeQy3ZhhLhLQ0ynn0498r8d2UFv/fCKONvzaQt1BuUvRQ9E/6600poSCe
	 yyKfmwO3d2ndblc+w5IXQd7TQ/TwJzeMPzmdIjpx+fAYBIt+WmzeLhjzWt0/HzVbLln6Z
	 a6592/kJqEi8WUFkHX0Qidl4HZ74/AZ4SCvfGqV8SBTgtjCS6oRAuf8sSeTc+j3HiWqux
	 1tkwi7jgW5N5QGCfNwww3BPBoKkGpxobbkupqEt+rRR7GKp4zJoejH/2Ee0JenkTKbT5T
	 JfaDGxVXdfm0NoFKz7Id/nsrDXQ/MFK/skwU11ULnSlz+6vL4DWtCuaAw7pP8g7DkZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CfWJcCSN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDAEA606A32C;
	Fri,  4 Dec 2026 16:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDAEA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CfWJcCSN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796402031; x=1827938031;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=/pyxfIdxaVp720n1CXDTFL/Zu1krYkB2yjyN4YMvw7w=;
  b=CfWJcCSNb1H0onkEiIpLjpjUt25a/dM9Uwfan27tmLLDW174I9spRVRF
   8hE3u9b/oWir9O0wMcptmbVxIpglfzJ6wEwC8YoOdYleahVXQZsZFw3Ba
   YAmRNJn6tGP/gRAde91QDAT7uNgNLegrAEjZww+LY+224hOHFl44yFdL9
   aAbRteElhg20n/999DmduQH8dvitWtJtLqwF3ynFyNB72YROSiQpXYO1L
   AcjIMYK8mk0eUHu9LpOIaL5xY7ZS7/I6vYXjBbf43DvUmoXeI0F/8IjuY
   i73DQZEzwoUGjEd10rYXNUzE1m4WYeEn3KEyi8eAnabGTUpDgnf8HkoG6
   A==;
X-CSE-ConnectionGUID: 7jYgd7tVSYGyh1fGq28mYA==
X-CSE-MsgGUID: SXq/9HxbS3isVyT2rsvDJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5273457"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5273457"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:33:49 -0800
X-CSE-ConnectionGUID: sB6iJLLtQjehoC7tRKkf1Q==
X-CSE-MsgGUID: sPvF42/XSRi4SmY7m47nVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15761079"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:33:48 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 08:33:48 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 08:33:48 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.7) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 08:33:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hcYfqLoLBaDVFrnBTSS0NGckVE1CLHwG2+/gHGYcUE3xbUkprFOfCyEcLbYkH6YlKyKLKImVY+p0XjhSCBOVoyAVnbcuZiWXjTuMHZDL5AbJ8AtkXEPTik1eSqHZQf+Iv/WSmaVDs5tVb9REuGEBTP4CjDz3oK2I5YUKkpbG61mt3CSBFkZCswzvTzEseWyPLMVIEVEvL5GQlr0TyBJCx9GYjc8swWW4IDn5bsiPw9txUXXxZFHq5sgCZcMAda8qmUIMQ4jV8wQPp4p/BLrDwWTrEbv6IXwKNjBp+McQxy0L2Ng95trqZ+BVSxlow/ORq2IR3bXWwRGWshHEx8H8SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/pyxfIdxaVp720n1CXDTFL/Zu1krYkB2yjyN4YMvw7w=;
 b=OQO233NXU79Yit1qZYXJa3JACC67cn+5LcSxuIcyrFT0yW8eMTxDCGJq359yXiT3R2BurUZ2SMZr8j4OqMLhIwzb5E2kogKVxu7bKXPFKD4aQrU71bc7se0JWyNv0npWCh8OepTr63KMUjmwT65Yyo4sGnqxELgQNxgZ33S9jEVz2ofKUXjSJCEJPnkZD4+ohGbMPdBYWY5p+iHIXbu7paYxTCU2S08A6a6dLNu27Ch23Cbu/FninhyAblDUdec5wEpa3FzH8K7KLuJqB4RWD8W6X+96bAxCu36IIkcswbm197069+k9PMTCb+MlNFoDcklhw7Buj1Wqaln+8+QNbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by DS6PR11MB571989.namprd11.prod.outlook.com (2603:10b6:8:49a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 16:33:45 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 16:33:45 +0000
Message-ID: <450a267c-3cf8-4cca-8292-b73546d18e3a@intel.com>
Date: Fri, 4 Dec 2026 08:33:40 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 06/19] fs/resctrl: Introduce data structures for kernel
 mode configuration
To: "Moger, Babu" <bmoger@amd.com>, Babu Moger <babu.moger@amd.com>,
	<tony.luck@intel.com>, <ben.horgan@arm.com>, <Dave.Martin@arm.com>,
	<james.morse@arm.com>, <bp@alien8.de>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<x86@kernel.org>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <rppt@kernel.org>, <arnd@arndb.de>,
	<kmehltretter@gmail.com>, <dapeng1.mi@linux.intel.com>, <elver@google.com>,
	<enelsonmoore@gmail.com>, <jlayton@kernel.org>, <seanjc@google.com>,
	<ewanhai-oc@zhaoxin.com>, <binbin.wu@linux.intel.com>, <nikunj@amd.com>,
	<ashish.kalra@amd.com>, <peterz@infradead.org>, <superm1@kernel.org>,
	<thomas.lendacky@amd.com>, <prathyushi.nangia@amd.com>,
	<kim.phillips@amd.com>, <ricardo.neri-calderon@linux.intel.com>,
	<darwi@linutronix.de>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <cover.1794437052.git.babu.moger@amd.com>
 <4c86fe8b1d5d5e405faa67d19b5f6a236843b093.1794437052.git.babu.moger@amd.com>
 <faebd292-992d-4405-b69d-3a122667cecf@intel.com>
 <d9c96e84-2780-411b-8c7a-b6025c06df98@amd.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <d9c96e84-2780-411b-8c7a-b6025c06df98@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH7P221CA0071.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:328::24) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|DS6PR11MB571989:EE_
X-MS-Office365-Filtering-Correlation-Id: 56977a4c-91c0-425a-e504-08df52245d36
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|5023799004|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Y7HtCANbmGzmnYs/qn23rgw8gTzerPy2eTIOj/t2kRdaP83iOk19W08EbrHKEKzeTl4R4wVNMsFy3CSgS34o3FGLC5kJB81v6/phCSykzsjDAHw1AbKwxLGCQ2bCo7rZ0JCU5oyObXG9dkGtPPlON9ogVsYvVB+i+ugx05HiXitvkMFNcGqrtJt58gGBAKfKEIZt37KXyq9Sy3OgbpCEBE4Y5eRqxRRifQoe0QlikSrW4MYKlRNggcyryCclIIQ0PmpK7N4qrXd4xIyilE/NQCR5wZwPYhoEhzWdGxmKNDcqTOqq6lwL+uJTXyB9HUvpUu1TJ/OAQtlVeEuwc+Fr5bsb8eemO1M5fq174u+qoC7ss3gFD2bhSDXjosMC4sbMF/illCH0JHQEUyFfoQzqmxNil0ApPhH4MOgvf8gc0YkJyA8n5u2DrAAfJHvopbjxmq5Z4cK//uyoj2JCOFHQesIDze0v7gSEz6UdyMbat9wXrPRqQZCPgya+M4ePBqgqG+HJPV0YxRFdkVnijqLz2etU+y69u09WwKEVdtU5MP9EscJM5+AagonNNi6zjUoi/x4BSzbHblZo470QVtLtLvADAlSiuO+O+fcBCQFcyTnbTYcWOL/B04Ac131v2rhnzumz9cX7hwE8EHIrXW25ceTz9WWV4ydZidKFBNs2LKY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(5023799004)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VzJCRjRkUGlJNlo5czA3cFB5dVl5QnIyMVU4K2krZzdORlI1bWV2ZkRKTGtH?=
 =?utf-8?B?b0hmRGQ4QzdCRkRpUXJOQkJMVThqZUlyMVFTeWpWajRQOUFxdDJabkxWN3pG?=
 =?utf-8?B?UitheVdKK2NSSitQVXNDTW1lZExybHBETnhqWUZSRGhNcGxsY0RIN0Z1aFNL?=
 =?utf-8?B?dXFIVHNnSUlCblpPaGpORk9RRVpOSk1rQmpPZlowSjFhQlkzMzNZdFlTM1JS?=
 =?utf-8?B?bDZrRTByZFFTNXM1ZjNKdnBzOXpaT0ZNRkQ5WEkwcllQT1FxVEdKaDRjalNk?=
 =?utf-8?B?dkR4cGhFbkh2Wkxid3VlelpuSkJlM0pqZGwyUWhoejQwSjVDNkMzTHdPcE1q?=
 =?utf-8?B?NHdUalVtb3JvWlJqamQ1c0k0NHp4NUU5YmczbjFiSGxneWVYVDVCc0hOS25F?=
 =?utf-8?B?d2g0ajd0R2NSOTB0cTk2eEZQbUo3L1JCUU1nUVRORTkwcWlEdUIwVFF3dXZU?=
 =?utf-8?B?eXdLa3REaHJ4YXV6dllrTEthOVBnRDcxZVlKYUpRM3R1Q2RWakdMWUkxTEVT?=
 =?utf-8?B?VnhNYnJCQmwza1RlQk45VTVzcU1ib0t6WmxEcFhQNGhLbEd6OWp3OXZ1ZDFx?=
 =?utf-8?B?aDFNenBmNWkzK2dEQmZTTHVvajdVeE94SE16aWdCOGJTWFdVRHlHQUxQeWMr?=
 =?utf-8?B?OXF0UFIxRTFIaHZxcmFUNXE0NndMY2h3cVpmK1lGTWZiRnBkTkNObXVMTy9R?=
 =?utf-8?B?MVNWdDdaNXcvbVh5SGlOQ29rY1R6QU1QV0FoN3hGSjJJTFRtUmxHNHZCZDQ1?=
 =?utf-8?B?UTlWdkpJMENBWS9ZVzAxM1IrSXJ0bGxBaEwrR1ZlUnlRMGlXVkkzR1BzMm5W?=
 =?utf-8?B?UDExSldabHQ1ckU2bDZwZHRpWWhLekVidHdUYVdXcFpxeDl1ZHkyZWRYMU9W?=
 =?utf-8?B?K2pNUDlsTDQ1YUNENW1VNllOUkhPVnJLSnJsaXRlUkphNDhqTkp2THBXakUw?=
 =?utf-8?B?NTRpeXJhMFVmTXVpQWEwdXN4YjlKd0laK1lMQWhVVVhGVXhrcWg2ZFRsbXBs?=
 =?utf-8?B?Y3F3QXZCbnNSc1pQNzZCb2FtZklnT0VWWTd0VzE3ZG5yMS9KYS9XbzJ6Z3F2?=
 =?utf-8?B?Z2NOVkx3bGQxWitmTU9aSlp5KzdIeXlvb2E3aytkL09uSFlUK0VrWFdKQWpP?=
 =?utf-8?B?SisyU2JuRFYxYU5aeUUyVC9jaEloQUFmL3ZSM1BvWXNCeVdEYWs5d3pSMkpE?=
 =?utf-8?B?RVMrcURHU1NNbEpzRjBXa0VzNCtvUDEyNlk5azIwbGRUVm5BeHZWSGo0V0ZH?=
 =?utf-8?B?Z2hYYzB5UjQwaUtaTlR6bWJlVmRmbUFyWU4xTHhXM2hKMU1TQk1jWGQyTGJn?=
 =?utf-8?B?NU91ZmI2Y0JkNm1FSzdMenhKRENUY3F1eENrRk1PdjU1M2dJR28rMGhlZ0FI?=
 =?utf-8?B?MHZjeFZjTGQrOGM1NFBqMlREN0xvWElpcVJ5SEl3SHlIdXFlMHBYK3NPdk5q?=
 =?utf-8?B?STFEM291V3BvSExmTjFUUFM5bWRFUVNJaU1JU3FPWnlIUFJKMXlOUHBleit6?=
 =?utf-8?B?azNwaGp6NnhrNkhoQlJrNEMwbTEyQUxxbWJMdFdDQlplZ3E1cGtKNTBINFZ2?=
 =?utf-8?B?bVRTNkdKZ2Q2RlcyeTNTZmNhZ0JZaUJGL3VPdG9uMGY2OUsxcFBOK0Q1SWJ6?=
 =?utf-8?B?a2JyUHBrUXJrV1V4TlEwWFZsS3BERCsxZ2laOWJEWi92a2pZWWo5OVIzbnNH?=
 =?utf-8?B?OU1RcC91d3VxdGRKQmNhOTBWVG1kREFnS21CSUlvRDJxOWpQczhzai83b0Q0?=
 =?utf-8?B?NWxUMGVUajd1VnFSTnp4akFCV3ZxR1JRTkVycHM2cGNDQmJuQ3ZUdnlrOTFR?=
 =?utf-8?B?SHhQQ3RCQmIzOTFHaExlL0lidEpjSkNCMXNRdDZidXpTT0YzMlRabmtXNkZH?=
 =?utf-8?B?bi9Qd3BHV2k0VjJmdHROVTBWZ0dTZlQ5amhUQmwrUHNOQjZObHVaN2ZiUE1p?=
 =?utf-8?B?TlF1OHgrZTF6eEkreE1zdS91V25RRTVPeTF2cFY1OTFzWll5L3dBVlYxV09N?=
 =?utf-8?B?WGRCWGFMWnZFdUVBMHkycmpKeE5JQlp4amxoTVpaMkRSK2syYWZwQlVyVXRR?=
 =?utf-8?B?R3hiT0ZYbGFQZ0Z4MW8rb0Y0NS9oSEhON1plcFdNZHltMGFaZFdtSGpweXhu?=
 =?utf-8?B?Y0VaaTYyNktrR2kyZ0dZTXBzd2VTWVA5Wm51bnhBMXpPZkhaSWRNeXduN0Nj?=
 =?utf-8?B?M1o1U1FBd1ZzS0NHRG05b0RWWXNjYk1PdGZ1WjBjTTVOY0s3OG95RThBUE0v?=
 =?utf-8?B?Z29sSURTZkoyaDJjeWx0SzJZZjBadmpCRHlpRzhpVkdKZkVERkhpZnRNdTJI?=
 =?utf-8?B?Z214bmUzd0pIUW1NVWZwd0JxSDU3bHN4dkd1Ujh0THVMeTZrcTBNRVJ4blBs?=
 =?utf-8?Q?5F7nyePUCh1b/4co=3D?=
X-Exchange-RoutingPolicyChecked: fX5ibH0v9Yu1Zb4ZkhYlmGWjtGnozzZpqad67HHqY9sNlejAnCCffhGrBcJMiqjOL7Fm6bEwgGpa5TE2o5SzBaw+CRxNTkKlS+sC3L9ED8fA0/F07G3vr1RJq1yWiSyOH37Kzh818JSm12NRocRvZcZ8qIJ2q+5j6NxVCiaQbFFXrdC7BpByeG4LsjNsh9FxzVdcOJrWnvhHLuLIJ07mtdMakUedRsn/9k2uHvxhEpVjhnEX19QbVxOnWXQJu5syJ6ztbjvOgJpcWrrJBsn9IrhevFEsg7w5s9Rogk2dtwmtmgwXM+4zFq9iLqzkydTFruDDwCZv056/mVQGPsihuQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 56977a4c-91c0-425a-e504-08df52245d36
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:33:44.8918
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sNkpbQViRGCE4gyvMdkIHGIFvUzFRmQI7V+8ZLvzLLJ3uXkAef8nZMVRLxk8L7BtqacznS1yYZp0gNteD3ubWwbCJ7Z3VpJnHL29ZJQ0yW8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB571989
X-OriginatorOrg: intel.com

Hi Babu,

On 12/4/26 8:21 AM, Moger, Babu wrote:
> On 12/1/2026 10:51 PM, Reinette Chatre wrote:
>> On 11/11/26 2:43 PM, Babu Moger wrote:

>>> ---
>>>   fs/resctrl/internal.h | 27 +++++++++++++++++++++++++++
>>>   1 file changed, 27 insertions(+)
>>>
>>> diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
>>> index e62a277dee85..38aa0c0cfb7e 100644
>>> --- a/fs/resctrl/internal.h
>>> +++ b/fs/resctrl/internal.h
>>> @@ -314,6 +314,33 @@ struct mbm_state {
>>>       u32    prev_bw;
>>>   };
>>>   +/**
>>> + * enum kmode_state - Kernel mode association state.
>>
>> Could this make clear that the state applies to one ID at a time? For example,
>>     "Source of a CLOSID or RMID used by kernel work"
> 
> Sure.
> 
>  * enum kmode_state - Source of a CLOSID or RMID used by kernel work.
>  *                    The state applies to one ID at a time, either the
>  *                    :qCLOSID or the RMID.

The second sentence may not be necessary but up to you. Mind the typo though.

> 
>>
>>> + * @KMODE_INHERIT:    Inherit the CLOSID or RMID from the user task.
>>> + * @KMODE_ASSIGN:     Use the CLOSID or RMID from the backing resource group.
>>> + */
>>> +enum kmode_state {
>>> +    KMODE_INHERIT,
>>> +    KMODE_ASSIGN
>>> +};

...

>>> + */
>>> +struct resctrl_kmode_cfg {
>>> +    DECLARE_BITMAP(supported, RESCTRL_NUM_KERNEL_MODES);
>>> +    enum resctrl_kernel_mode    active;
>>> +    enum kmode_state        ctrl;
>>> +    enum kmode_state        mon;
>>> +    struct rdtgroup            *rdtgrp;
>>
>> Looking ahead there is one more RESCTRL_GLOBAL_ENABLE_PER_CPU data structure:
>> the cpumask that tracks which online CPUs has RESCTRL_GLOBAL_ENABLE_PER_CPU
>> enabled. Later patch adds that to every resource group (rdtgroup::kmode_cpu_mask).
>>
>> A system may have many resource groups (num CLOSIDs x num RMIDs) and with
>> a large NR_CPUS a struct cpumask can get large.
>>
>> It seems wasteful to have a per-resource group struct cpumask when only
>> one resource group ever needs it.
>>
>> Could the RESCTRL_GLOBAL_ENABLE_PER_CPU mode properties all be together here
>> and also include the cpumask on which the mode is enabled?
>>
>>     * @cpu_mask:    CPUs on which %RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled.
>>     *        Contains only online CPUs. Empty while
>>     *        %RESCTRL_GLOBAL_ENABLE_PER_CPU is not active.
>>
> 
> Yes, this can be done. However, it changes a few other aspects of the implementation as well.
> 
> With this approach, we would no longer need:
> 
> Patch 11: Add support for hidden resource group files
> Patch 17: Control visibility of global per-CPU kernel mode group files

Why? Moving the CPU mask to struct resctrl_kmode_cfg only changes how resctrl stores
the data, not how it is exposed to user space. The data continues to be unique
to the resource group associated with RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode. Only
the resource group assigned to the active RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode
should have kmode_cpus and kmode_cpus_list visible and when the user accesses
those files resctrl will show/write resctrl_kmode_cfg::cpu_mask.

> 
> The remaining challenge is finding a clean way to display the CPU mask when RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled.
> 
> What are your thoughts on handling that?
I do not expect any changes to how this data is exposed to user space.

The problem is not clear to me. Could you please elaborate?

Reinette

