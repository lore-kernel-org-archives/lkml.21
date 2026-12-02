Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796186663;
	b=sLSYoog8gyNxlSbefdwIAoUmTGnvi9uZgJdbkt5JFemSPBZfIDNvAGGlQYHHq9c1y+Sh
	 ybVFGClBhUKe5LKnBz1Azkctnx2YSiykqTVHwiJYgAzJTtcZCd902MvEm4rlFh+LyIA4D
	 G5yMKoMtHRbvNIoPraN6wecgFPbmHDy0Lw8fxGNfZEFhmgiT42L57mPJIg0qI4tJaAQAe
	 TVpjYNtwZWBRMjMHYZPkI5QfnwX3IOh8T0kdzj/s0vUOGS0ilbLptWE3H4HN6Jhuxyfo4
	 DYUF327NvlX0Kq63F3NDU/xFvB6pm/3KrzfggleILitNH/YFE/7s/YOielXRwueZcJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186663;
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
	bh=tRu6BdkEE0Cep/3Yx7KHfTMr/f/8up0UPALZifcHWLQ=;
	b=HVkPmb9b8BqK6pfx2ythvXYDn/zusXiDxvKBLMZ9sj1sLalPtIO4B3bVl3TTvBmZv7Oe
	 W1w4Su1KxGsgF3ZDITEo9BnJLi+YQuhjPUgQWNtFOp9F1nxUHcE9x0aMc8oHuGZ3f5it2
	 s63IQgm5vrzB3Z5pw4oxLd3Nq5YtWGXlO8D9Zdj98gmdtBiPPtMZlxS1rpsV+xK//cYoN
	 TkSPOAtfa0WZK3thuCOeUU4lJaKTeABAMKA63pGsQVzyJ9VeSCyvDfZoxM9onhh4Jq+c6
	 IjCp1tLwtPPSLmKvYGV/8dZfx52IoQDz90CpfVjS1EWZLGPgKXiZ91VuLZrZ6rLcu0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="VczxEI/e";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BDD606A31A;
	Wed,  2 Dec 2026 04:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2BDD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VczxEI/e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796186663; x=1827722663;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=tRu6BdkEE0Cep/3Yx7KHfTMr/f/8up0UPALZifcHWLQ=;
  b=VczxEI/eLCbP8sV+y2KGtmtFgYTsKrTK9h8PlVM98Z/+OkSCqF9xUaoO
   6IxrrXqu0tgA96e4XIAzSdEUEiB02KRtemKPJzWhaTitTcmlklhVfXtQZ
   GzeYXcAeoXXwXTgs4r7ZhHHTohSCAmp7r4jiMaS1E9TU1MFNuWZYjDRwZ
   /qobCEnFex90v2pEamXo2i/dqXxQg4+nfke1RXKpRAtcEiWpUe+W42bYI
   LeBO4IHxRAG+W4/MPY4rxZSm4xQ0FgreWsD8BBaLSTTzs+T5NZEKx3CQP
   cUmMEpdqBOSVaoL9LJmHk0osEH5hVt/51ErykLao197nhwrLP54wIQ4gw
   A==;
X-CSE-ConnectionGUID: v3SjmiwERImgxdIXkBhLsg==
X-CSE-MsgGUID: u7mkJI1MT6OtT9CT8cUJfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5089276"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5089276"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:44:22 -0800
X-CSE-ConnectionGUID: 8mUf0xb0ROSmxvHaD+RjZw==
X-CSE-MsgGUID: Pr/7CpxqSEeov8WRzy5/Gw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13644786"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:44:22 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:44:21 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 20:44:21 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.35) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:44:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RdjFkDM5XB3vdc9nji1icYtQ93PfK/2x11m7DE9pLOU7469xgd2yyjysY93mkNlgPqwqUsy36s5h+o/krwD6a8BBWh3t+Nd8L3Vmb+za4HZdFlPR03XF0r1zIpDLN245hKaZFBLeFggI092oEn6eAGnoztCFl/YteL9i8NDEXCqduu9JZs9qYgCDrj8P0hgzbfB2is7n9qvuUmWgA9tHcXWe455fNs8uYY3L2FO/gGSyO2cA9uxbMJto4cZoNUcBKKcWTAxTuzbtLtleLdUoT3gOlUeS9LSzClWAac3OgUcYLpQhDt94JyVTCERT1h6AVOylI10AeIUDLNvpGfLfxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tRu6BdkEE0Cep/3Yx7KHfTMr/f/8up0UPALZifcHWLQ=;
 b=UAnV3YlSl9/GG2jcuZvA0ndDYu7J/JuMX2oMuQgfLw8Vp7+H7vHGn8bNZaPmO6g1dyGk0yDhEItRFzYP8n/ZhrBjDQPlP0RjgMalfXhg4v13BT0fy5i+Xsz8qvMNLEaY+6SwMDBuQn08V5Bo2o0k6pR7oxgdIsyC0wifwh1rp82+kGFsH1TN+TvahjMUk/jd/iA8PGLE9iJtAo04sGeBk4dhB9emvJSfe7rLOLcvkEKmmiSDiUG/q+gW70Rc/U9VVwHPOal61TDHxuC2lI24t9XXr6DcJue8RODI9KL0NbHQvFij88/x4q6kmmFkT5uzLybhxPOnv2oRI8LWZEp6bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by PH9PR11MB821391.namprd11.prod.outlook.com (2603:10b6:510:3e6::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 04:44:19 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:44:19 +0000
Message-ID: <585ca5c1-9edf-4c5c-ac44-864d51ac2acb@intel.com>
Date: Tue, 1 Dec 2026 20:44:15 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 04/19] fs/resctrl: Introduce kernel mode enum
To: Babu Moger <babu.moger@amd.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<bp@alien8.de>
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
 <a0251dbaf1c493f84ef1c1dfd7afe9d1cbafcf5a.1794437052.git.babu.moger@amd.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <a0251dbaf1c493f84ef1c1dfd7afe9d1cbafcf5a.1794437052.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0221.namprd04.prod.outlook.com
 (2603:10b6:303:87::16) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|PH9PR11MB821391:EE_
X-MS-Office365-Filtering-Correlation-Id: 6500e743-2439-428e-852c-08df502eed50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|56012099006|10067099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: HJDuSiZNzLngk0zI9zPYr0F4UcbccfmqfPTKgSTcXo87K1mpgqbz1w49D3prkgSi4iVBRiH0sBNaTSeBZtGHwWuaqHmHfzqg+tf4JxG5oeSo1q/BWPldi+gpW60lyz+JeLKMcgbpkE2Bum10fBxSJeZgN1+W9JpTBSQ00IbF6qEMqQcPYpA8HuUoTLzp5oZAU1EhlSLPjYCf44l5Use6im09XfmUxhZCftc1oZgxP/N1sGPiEKjnofUMziBQNxlECV0nbn9F7Yk/UBvytUpmDwrCCH1QEEiA7EQFrJeA9baIjztqc2CbPli4pcqMJFpXvXwCm7azfxdiYHc2yJ32oATp8v0o+dHKYUf3je8k6hIqssRHDAE5rUVtO7KBQ6AV1DjAuiqH+JuDYzjla3RdyNpfEeYVVYYJO1JLl1gYSEVlIHx/ubJFjfwptabHbQtVruqcuiHfDJ7LpdYIgOKsfqCamhS+KNY5D4YrCoY9ApbPsn+gsOLjjdEt96Eiv3/h1OEEHZWW44n7/8XGkElR/qCzncAA0mrDrKLliGNpTyptiMrdjT0LuUCR37u1s1263mR3ypyKv7InZP3iQ96KZo7fs8CjPOG/rdHCHmigdqNGDd7EN0Lfiy9suP8EY1AvB6k3mrD2RHJDyQPjOBDIJVWneX9qzixpW1BVFAXCgLA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZkFsL2p1YjVMTFlhR0xwc2ZKRDRpaVVuWlZadGN4djZWNTNXV0VMTGt2eUcz?=
 =?utf-8?B?MHI2Tm1YRUVEd3l6TkVQMkZ3M2k2cEUyV1dSWm9MYlh3MWxiY0dFTGNGSXJ6?=
 =?utf-8?B?ZG1LWmptVDRlQ2hoQlVBdWxGaHpPRGpKVVVBYXVBT2pxL2JCdEpEY2thNWlU?=
 =?utf-8?B?MkR0OW8zOXdqclFXWVdwOFltMG55dHNSN0tPeXkybTVJaEYrbmJhY1R5Vktj?=
 =?utf-8?B?b2RjV2pPSjJOTWIvZVpMQWE0cmpPT0ZlYllhVlFPemkvdTIzTnp0N1lxUTdq?=
 =?utf-8?B?M09zYjhENnViT1hHREo1QlN0QWdRbHVKempvVlk5a1dwYnFVUHBJNWcrTkEz?=
 =?utf-8?B?aVM5Y1NPY2Z2MllDbS8wWFJUTlVobzNNRHJjOW5FWGMzaEY1dlBPcG9tWDg2?=
 =?utf-8?B?UnhEWDdNckFESUVXTGN0NGhBbWZ1SUFwd01sK1l6S2tjemkvZENEbFBMNUVw?=
 =?utf-8?B?cGdLUU5EYkxWaklvTjJXQnVFRlEyYlNsMjJFdXUrUkJJbXZZNElQWWJZbnpW?=
 =?utf-8?B?RDlQbUpacXA5TWVqelZWdXlHemhtMkZ2d3RCRGcrbFB2N01PQ05KT0pOUk9I?=
 =?utf-8?B?QTlNVlAyeVFHQmI0dUFDd1NMOXdyVE9QMER6TnVBcHNtT29JYlZxdGtFcnQx?=
 =?utf-8?B?bURobkY4T3lXNUVuU0NudVdkOGMvKy9oMDJaY05JWmxKRGlLVkFhbWZna0gr?=
 =?utf-8?B?M0UrWUlIR3VmZ2xrREptWjdIUHpnckc1ZHd4czVVRTVDZkhkY3hTSFIwWUVG?=
 =?utf-8?B?U3FIKzB0d04rTWxBNlArcGxFMzNtbU1aQ2N5ZDN2NVo1YUZpeFA0NFZUQUhP?=
 =?utf-8?B?dkdnUFZ5aklKUU9jblpTYW1HWlJWUW40QlFocWEyOHVncTFrRi9UaWVMZmtQ?=
 =?utf-8?B?Qk9wOWJrQS8xb3FJcVM1UVNKUGFJR1lCRGRvdFJNSSttSHlJYTk0U3lvWktB?=
 =?utf-8?B?TnVHTWFici92OWRWdGpMNk5raTZaV3ZRaDNKM0VhYUoxTFhibktCcmtSb3VJ?=
 =?utf-8?B?Tjc0dTN4Y2RSa3JRRTdxeHF0em5iSjBVcndiSHI5UUdYaGlmYmMxWXZ4MFl0?=
 =?utf-8?B?enRSYjU3TDJVK0dBSUlyMXhsSnVFL1NwdGhBUVVZRmZXQXZJOStLWjR2Yk9X?=
 =?utf-8?B?bjhTL1p1NDdzajRPSTdGTU1xWlAxVFZUVGI4RnZ0Z01tR0sxQkZLbWhOSXN0?=
 =?utf-8?B?T2JvbVFWM3FkcHRjYTlHVmVwbC9nUWlxZDZaY0ZWS3BrMEdnclFOdzdsa0Vo?=
 =?utf-8?B?YWFaWEFGNTBwMFg0UlMyRW41OXZFaGJYVzRDa25Ud0pRbDlmRjc2cHM0Vm92?=
 =?utf-8?B?ZzBZUEhDeHp6Wmp6VDFETDE2MkFaYWZRV2hYcDg5MTdxc2prOGF5bDRSM3F4?=
 =?utf-8?B?bkRGQk5UckgwUzgzYjlMTG9xTC9CcFEvN2JOTEZOTEZSQVFQcHc3TDI0YVJh?=
 =?utf-8?B?T2ZIZG1zMjFVSjU5b3lQUUd5L2NPNG04dWM5SWRwOTdwVnhIbHplVnIxb2Fj?=
 =?utf-8?B?ZjNMQmRZKzRYZUFLcWJCeFlrNW5xOWJ1dGVOenFTTWxwTUlQOTJ6U0RVRXhF?=
 =?utf-8?B?NWJMeWh0bzlHTEZtS3pMUlZyZUYzcERUbjd6Vy92MkhvdnlMYmNYSlBscTd0?=
 =?utf-8?B?dGJYRDhOd0o1S3dXaHcwUXJHcHA1cVlpTjZVbW9iaWw5TnU2L3ZIV2JyaE9x?=
 =?utf-8?B?YXdpMmw0K3o1OWdob3hPZWY3WTdtb1J1b0hhZFV1ZG55NktKSEdPT1BNZk9Y?=
 =?utf-8?B?dGwwTVlQR0FzY2tCYTZrL2pOWUtaQXMrY3NIOU5vMno1cjYwZC9HY3FyUDBR?=
 =?utf-8?B?eUY4SDdKRU5oRW9XZU1kRDA0Y0JUU1FqQm1Gc2dxd3dDVUxFeHhROUJvMFds?=
 =?utf-8?B?TmRUN0E3YnBoaWxJVVF5b2N0dmwrd0pWNzN0RmpFMjViWU5oMlhTMm83OFFK?=
 =?utf-8?B?b0RBSXNnamxhOHljZjZiK0NiRkpCZUNWUVpHbm9yVkNpSUczOWVsR0hhdWhS?=
 =?utf-8?B?cUMxSEpRcnN5UUFPbG5IWFVuYUhKZ0FjL2t4dXNmc1psT0hmK0p2dmpzSm9a?=
 =?utf-8?B?ZzdGMEttOUh3eVpJOElmNjQ0dGtWTDRLU0N4ZkdTZVU3Nk5SaEZFVnBYZi9E?=
 =?utf-8?B?MzR6cGN3YmpWeEtOSEV6VjR4Z3Z4L3o2OWxaQjR2VDhHb2txcnNMa1RVcjBP?=
 =?utf-8?B?c0ROVXdzZXFNSmVYQmtndjBXcDQ0UUhrTytKOVhpTG5mWGNLVFcxcW5NNzFM?=
 =?utf-8?B?dFB3MTloYVVQc1c3bmVOOTQ3K1RYVVhDQlZNaElPUFA5Q3UxQUJ3bEF4OHcr?=
 =?utf-8?B?SVY3ZEFDaHo4cDBjZkI4Qk03QmtYaEFGUXYzWlZhak85UXNOMnN4OW54cllS?=
 =?utf-8?Q?q2djrjBSovcLd4cU=3D?=
X-Exchange-RoutingPolicyChecked: KRguRAD8ZR31qswkp/JKMjikA59kqFmQkL2YXXx/pVMxrGLg+CGAx4GYPRbjB/vohSwIyGy4nZ0I3acLXm7etY1jPpODi3N/yRIWphvZLK/UKlCWFnQFeLehDZuVgMTHmxySaMfPZu+eKk51bR9pvNAdHroOrlHS8nyjmm6+bVYyf56FVWNzBSCgPpEJXf3+Qzfq93nGdeE5BKsnJEVi0ugkVBu6A2X8/g/gcLDA5qioZYLp0e53aVhvO2oH4o6IePBmQdKYOQDj2DEG/V0JURDZ4l91P2pctYRbEdYmtuwIcDGXxih9vu0x9gPZyApUmwAiuWLquVSr1tYkzAXVZg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6500e743-2439-428e-852c-08df502eed50
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 04:44:19.1349
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S1k/BApO/vRhJJzfp5y8qGKIpeEMI8wuoFZP+qOgB8MBUJBF3KQXG0p34cLwhUQI/UalcBobNoJ7GlSl1cC658ITupGv77Ekm1T3QspRr5s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR11MB821391
X-OriginatorOrg: intel.com

Hi Babu,

On 11/11/26 2:43 PM, Babu Moger wrote:
> Kernel work need not use the CLOSID and RMID of the user task on whose
> behalf it runs. On x86, Privilege Level Zero Association (PLZA) enables a
> CPU to use a different CLOSID and/or RMID association while executing at

Please drop "association".

> privilege level zero.
> 
> Resctrl needs common definitions of how kernel work is managed so that
> architectures can advertise the kernel modes they support and user space
> can query them and select the one to use.
> 
> Introduce enum resctrl_kernel_mode:

This is missing a motivation for why the modes below are introduced. How about
something like:

  Introduce enum resctrl_kernel_mode with the behavior of every system today
  and the behavior that PLZA supports:

  - RESCTRL_INHERIT_USER: Kernel work uses the CLOSID and RMID of the user
    task. This is the only behavior available today and remains the default.
    Naming it allows it to be reported and selected again after another mode
    was in use.

  - RESCTRL_GLOBAL_ENABLE_PER_CPU: All the kernel work uses the CLOSID
    and/or RMID of a single resource group, which may also have user tasks
    assigned to it. The mode can be enabled or disabled per-CPU; on a CPU
    where it is disabled, kernel work inherits the user task's CLOSID and
    RMID. This is the behavior PLZA supports, but the mode is named for the
    behavior so that any architecture that supports it can use it.

> 
> - RESCTRL_INHERIT_USER: Kernel work uses the CLOSID and RMID of the user
>   task.
> 
> - RESCTRL_GLOBAL_ENABLE_PER_CPU: All the kernel work uses the CLOSID
>   and/or RMID of a single resource group, which may also have user tasks
>   assigned to it. The mode can be enabled or disabled per-CPU; on a CPU
>   where it is disabled, kernel work inherits the user task's CLOSID and
>   RMID.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---

...

> ---
>  include/linux/resctrl.h | 25 +++++++++++++++++++++++++
>  1 file changed, 25 insertions(+)
> 
> diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
> index b6b4519a5190..6f3e57ec4aa3 100644
> --- a/include/linux/resctrl.h
> +++ b/include/linux/resctrl.h
> @@ -716,6 +716,31 @@ int resctrl_arch_io_alloc_enable(struct rdt_resource *r, bool enable);
>   */
>  bool resctrl_arch_get_io_alloc_enabled(struct rdt_resource *r);
>  
> +/**
> + * enum resctrl_kernel_mode - Kernel modes
> + *
> + * @RESCTRL_INHERIT_USER:
> + *     Kernel work inherits the CLOSID and RMID of the user task.
> + *
> + * @RESCTRL_GLOBAL_ENABLE_PER_CPU:
> + *     All kernel work uses the CLOSID and/or RMID of a single resource
> + *     group, which may also have user tasks assigned to it. The mode can
> + *     be enabled/disabled per-CPU, all online CPUs are enabled by default.
> + *     When the mode is disabled on a CPU then the kernel work on that CPU
> + *     inherits the CLOSID and RMID from the user task, effectively the
> + *     kernel mode becomes RESCTRL_INHERIT_USER on that CPU.
> + *
> + *     On x86, CLOSID and RMID are configured independently; either or both
> + *     may differ from the user task.

I saw the comment from sashiko. Considering this is an x86 specific comment in
resctrl fs header the above sentence could also just be dropped?

> + */
> +enum resctrl_kernel_mode {
> +	RESCTRL_INHERIT_USER,
> +	RESCTRL_GLOBAL_ENABLE_PER_CPU,
> +	RESCTRL_KMODE_LAST = RESCTRL_GLOBAL_ENABLE_PER_CPU
> +};
> +
> +#define RESCTRL_NUM_KERNEL_MODES (RESCTRL_KMODE_LAST + 1)
> +
>  extern unsigned int resctrl_rmid_realloc_threshold;
>  extern unsigned int resctrl_rmid_realloc_limit;
>  

Reinette
