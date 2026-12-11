Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797016807;
	b=tM/IFuPdPQC7++BeC5R2D1bbUmBj9OUhche6KIyDuMltApg3YdNQvzl0CLANMjIOt8vi
	 Pwyz7PAeKwskSgsnS6OnByQayCdB46qb+D+c6R2XTPmj1TtteqNVBG+x6L0FM1gq2H6CL
	 wSCJ9ZrLolIPN8b6azbzhYx3QsxWTt0B6zsAudpUjuCb8nms8ihfHp6ETyOGIJSnPxtDQ
	 iTLZzl60k2POKZ4lSV9IrPCbRVjqTpQma6XQEgz9iuEHmjk+N38bCiGnyx7H9dk6RF+Ux
	 Q41/eDeOYgY481OPMNciCWXeqygYONpjO613LaxtknLJpR8+BnADuVHJ4jaNxa2OC8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016807;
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
	bh=nP92ACNdq2rxEUw2pEj1W2pUzZTyPMK1kOWEfckWWJ4=;
	b=iZKHLxD6uftulqWnuOOSa99R2/rdh/FjTl7ei/cUMfCHct5CmkZ8Zh+hdwbvIpc23CtJ
	 GrIx8KPQBtgGVhONJYlQwvCN9PaZkjjB1nY+sU/AdldzaJ4SpauRaMLCmxuS6CcNmTnzU
	 J8RPH45mqmNTCMZ+IvqFoZIv9YKKH6Erzp+cOq/hGH8peinG700CXiKZxFTaSFihtbXj0
	 5Adk7ZBwAmI/Dq955cRQeeyeMRNvR7vpBtSWcwHLjBEu8RPMx2x2pjCHiqYmQVcjF5FqV
	 0e/VAeRNzYh7byXhurAyqypmklwbViX2xYDFQYCQA8v05fLmejTwLMbtT0XNgu15IIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GpOH0p9k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D532606A31A;
	Fri, 11 Dec 2026 19:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D532606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GpOH0p9k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797016807; x=1828552807;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=nP92ACNdq2rxEUw2pEj1W2pUzZTyPMK1kOWEfckWWJ4=;
  b=GpOH0p9kATIGwAbG56P3V5MGbvJ/BXs11Dd+dbUg8rOQsutkZuv60ZVB
   kiCF44kzfBIMHZBfBMS2ggqaF7+EIheSLuJ10Q5Fg91qates8/LnsGu4r
   AFRgJs/SVZQnkNhkmaHqsHgUTyfOoO/2iZ6C+ruoZm0X0TW7+4Um5pS+n
   NLwmh4hqrHBOU/EQ1FdBJhBMXp+DKvw6veob+XagE/qxroRiHhLmA1hYt
   M0bfFD3z0r6mCLuSPcPgBamj94viYMEgYMkjS7KUuVjWvBc+0WucAvB8O
   RS2Y2Z2XdvU9LRWMdx8di6Zt7Jtgme/xZUpKI7rR8/dz34JYigXhDMqzo
   Q==;
X-CSE-ConnectionGUID: W9j1uAzESU6QTunVLpjxiQ==
X-CSE-MsgGUID: S1qJ3BQPQk6wFmaqQ3mfnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6119815"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6119815"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 11:20:06 -0800
X-CSE-ConnectionGUID: PSAjw5MhS6Gtgn9knSxgZw==
X-CSE-MsgGUID: zsyij5hjQOS53PrKKqXQTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15839788"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 11:20:05 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:20:04 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 11:20:04 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.2) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:20:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NRF0lnNm8H6NtJw6uqKfxlT5iF9cQNfMHPwPdalVCfHmKMeilLLBX3pwx/hp1U6GGs+MUw/AEmvkvye2Y2x7BK6Nx/VmFru1fOuflr/vxTqeW+Srb97Vywa5pNSq3eijN1GuXQMiftGMGi4Htzpum4qtInGgL1eu+pyMrla0G1FHO3oJE2ZAhD1sbff6WRYSF3qt6SjpoJuoqaxNFHgRWTb4qDmwwFGAOLOoJiy1KGpW19dLgHS0O5D8SlcHFUBBwPCVvf2Hh4kv7Ub3bcKAkqeIriJ7/9htpwFWFnkwBr+2eRcODuoc/I7gpEoHUe250nUi+wXLkoMR2eok8S5hfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nP92ACNdq2rxEUw2pEj1W2pUzZTyPMK1kOWEfckWWJ4=;
 b=lebu12+6Qoi9a8x0VPKLmxVAhXSsEmRgSIKG7WNRHy2b+GbPd3xhym5zpLcm/NBk83hOghH2+rKKjEJXEbnQjvyQanRtiz7g0klXr3ZxVhuVdpsmJgbbEngo6dvgNP5EoEhv9KdyVwgOip9U0UXcqcOWuQwwISsAFf7s47oVnAi1lUkzsgti7XygMQ0z3wHfDkpAITthFC/crTRB4PZs8qZHvKSsAUcaLEigY8z7vDRqG3t8AFjpE4xPUKjuVw0VlxKP03c/dn9xZREeDsAxLZN6bdA9TtjjBpOJdySc0szM1yka6i1pewE7QpUTd8jhcH2bFdT6DeIwMr2XJPzHJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by LV2PR11MB5976.namprd11.prod.outlook.com (2603:10b6:408:17c::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 11 Dec
 2026 19:20:00 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 19:20:00 +0000
Message-ID: <e6b6f9f9-759b-4a06-aeb8-394ab9972c10@intel.com>
Date: Fri, 11 Dec 2026 11:19:58 -0800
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
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <b192c0ee-f841-4dcb-9697-161d67c630d5@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0262.namprd04.prod.outlook.com
 (2603:10b6:303:88::27) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|LV2PR11MB5976:EE_
X-MS-Office365-Filtering-Correlation-Id: 2fd6d22d-e665-433f-0876-08df57bbbff9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|7416014|23010399003|1800799024|4143699003|5023799004|11063799006|261009223027099003|18002099003|921020|22082099003|261021121427099003|261022105027099003|56012099006|10067099003|261026140227099003|261102123227099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: MPB0auNdWsp2+x5AdHuE07SFldL1j1chkNXFVck7j4lflKlHXV5KU4IhmzcpMoMSBatoJI3msDeQGnJuDBreQvHXJmFo5XyQ5NW3C/k3KGn2TVoQVW/SKTHw4/jLdaTd9tzqXRHlHdYkp31hEyTcobwJtdq0ZYQ1WrSJYEQY5Vl1HsPP6t+ZtE1Lsn4tmKHW5+JctUgPsUYipmguyu4dC3tGDycLRNDAMudMpCvTQ4Eqr7yRgo49eMSWbMoZ+GPDb2V4vt72WHnwnvDtbb7Iu5oY55hFsRhHqMMRHgC9tm/vmw4tOXXvtlvW/8+yx1/zORfxVaf++9AczIjxN30Dzjwce545TMNsDnERypuRGliqDh3a7K6mMJH9omS8W2x0IQbALy0bgvaombscFVFoyJY1vtDWS5gv9rEsXUS7BkBFGglFDZ24B18obenwyHWfhyCju63vNyjiSdMM5Frwmu1kPvDFXAFxt1HUJqiTOyOZXHv0jYOgCcpnfqogGUuOO+oZK7ee6o6u0dO6yo3bnjn/l2B2ApObsib3x/rUKucnvcr4SJWTJxWqWhrDd4SqsxrRshhEqtJL54T0NVteRxyEWAg9GddKoSGNbwWJASORnW7GN2kkfvMeKQJGc3GKXyi0NDdgiz7Z38JlxRMfc8LIaAm7JK+r/K8WCATZ0sA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(7416014)(23010399003)(1800799024)(4143699003)(5023799004)(11063799006)(261009223027099003)(18002099003)(921020)(22082099003)(261021121427099003)(261022105027099003)(56012099006)(10067099003)(261026140227099003)(261102123227099003)(261028144727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UVgvZ05HcGQ1RDRENlNHbndmM1Z6TEE5WUgrUzNJd0orS01Yam8wSjlpbktN?=
 =?utf-8?B?SHpWbFJITW5YNVBXRXJkVGlrTUZTb3hYRWxjS3RYcDBXSjZiSTV3anNxV0N4?=
 =?utf-8?B?V2Z0VGQrVEpNS1ZEdGxKQ2o5UUUrcGh6Ykllc0hPTGVxWnlsSnc1aWYwRkJT?=
 =?utf-8?B?a2VBM3VRU1Y1V3I0ZE5WSlk4Sytoa3NKdkJMcFFqVzFBSDhRUTBBRzAxQi8v?=
 =?utf-8?B?VUhnbEVXU0lRbG9qY2s4SkpwY2lTK2hvRmJzbXZ0TFB6WG04aVdibS9UOXlP?=
 =?utf-8?B?NXJPTnB0eWdUQjR4ZkhvK3RwUzdhQ2Zza1JQOVM4aFhSNjU3VXR2R2Q2RXZw?=
 =?utf-8?B?TmgyMi83MnNZL2JuMWppSFBZUmh6SGtXVlRpYUF4TFBBbUI2NlRmUVZ3WThk?=
 =?utf-8?B?bUpJUDd2a1RCalVBYXgrVmFJRnVRckNCRUNyazQ1RUhmemR5SjFCSnNGbEVX?=
 =?utf-8?B?SjJScjhYa2hob3E4UVNIMnBHeUpyaVI5amNIRlVrRjNEaEF2Z1RUcFBMQW9H?=
 =?utf-8?B?OEw5WndUVEZlM0xnd2U5bFgwUjFpUHZYMGcrTjhWQzJPUlF2ZE5lWDdWUXVG?=
 =?utf-8?B?MWF6aTJsYi9ZL1J5N0xEdGZDT0NjT011RzhsNnFyS0ZROGNjOXFrQkkrNHU0?=
 =?utf-8?B?ckN6NVFPNElqRk5TT1d0RU5CK1QzQnhlQ3VTWmhjUHNrcjVaVk5GSGl3R1VX?=
 =?utf-8?B?RStla0EvWmMxbVJyQS9VejBVMDdQZTg3WitTa2tpMitTc0pSQmdpQ2tKczNU?=
 =?utf-8?B?ckd4UlBTSnJ6TVRqMCtVVHNCVTdQVHdDcnVUbmg5N0hXd1h1enMxRmZnd0lo?=
 =?utf-8?B?VG1uQTNlTTJiRzgxMndMZ3g5SHZ6OTdBeURTTXpaVVdmUk5uQy9QSEZUVGN2?=
 =?utf-8?B?UHZNeVUwTXdHTWllaVQ2N0NhVVM3enFxUGRjVmcwTjk3WnZyQWJ6UFZVaHdt?=
 =?utf-8?B?eGRXTnRjSWZ6dzZZVGpLc0l3bXQySk9TNXVYVWFNSjh2a0dNQnJwWjRZbUFZ?=
 =?utf-8?B?K1ZoMVp2SkJFQm80N1d6d2ZaTGFja3NqUDgxeEhxV2YwZUgybVYzQUJtb21L?=
 =?utf-8?B?UkVQYmpJU2pJa1VzS0NSK1F3ajNUWkxWemNhNUpNTlM0TkJ3b2kwZHdOa2VO?=
 =?utf-8?B?Yk1UdU1yMTV0UkJoSkxXT0NDUGtsc3diQTI2MTdJeURlT0h0VVZmRWRINVl6?=
 =?utf-8?B?dW1VaU5wZ1BLK29wNWQwZXFoTjZPM091UWxpY0U5N3FBOFVhVFUxL21TN0E3?=
 =?utf-8?B?dXlEak5uei9xNytaMUdiWXdHSUQ0ckw5REFMUG1wQkk0TDRFOXVHR2twOXcr?=
 =?utf-8?B?V1JucGVLVVpubTUwd3U1WUF3WU8vRFRaM0c0K2hkYnFRSjFHNGpDY1VsUUZk?=
 =?utf-8?B?dVIvcTk1T2JsUyt4ekVXVlg5NWxGUThlZ3FwNTRpRWFBUXREbmR4TkZ4L2th?=
 =?utf-8?B?UGRKSktocEd2bnZzUTNEVEcwRlQ4SnpNY0ZqeTdtOXBEZjVZenJ0aXNDeEp5?=
 =?utf-8?B?R0JlbzZtaTU2RS8xSDM5VFlMOGZVMmxSalU1NHcyV1ptWjBxR0lpd09qWFdE?=
 =?utf-8?B?Z3JlWERiUmtNcklGU2xRNy96NGRvS1F2OTJDVzgwV3ZuNE1KRHlOVWh5N2pC?=
 =?utf-8?B?VTR0dGdRaFl0Vmw1Z1dSeWtPamRodEx6dkpyUWFnWDU5RkpySVBEaG9pKzhC?=
 =?utf-8?B?ZGhXMWZUZ2x2VXpRQTlmTUxUR3FwTGVvbWxzMmFaWnRyQ2tLTm9NVlh2WG9D?=
 =?utf-8?B?eS9wSTZ5SEZsaU5LRVZFK3R4SENVcjUwZmE5VHY4aUR2NkZWTVE4eUYwTVRL?=
 =?utf-8?B?aGhtRHlMTzg2dWx6ZlB3KzRjUXg3V0xzUjNYSm5yZVZBRmYveG1BK08rNDU1?=
 =?utf-8?B?QnRaVkxlL3BkVnRIRHRGZGNRZ0NhUE9QaFYrc3Rha2ZhVU5sa2xScTlLUTFZ?=
 =?utf-8?B?VDQ4d2FuK0U5eWlJc1RDRlhLa0dyWmlwSFhQTGlxWDJ1WnlaeWdwUUx1L2dj?=
 =?utf-8?B?a0JyVmxjRkRiNW5QRW1wOVd3UFdRZThyMlBFTXVCVGtlTHlQbGgya1Z1aERy?=
 =?utf-8?B?TmRwTEVPd2FPYk5ZejNjblNHSDRZTGNETURhNlJrV1orajg0aC8zUTJZUnVy?=
 =?utf-8?B?SUZKMC9qSlpsSkNrTnlWRit5TkFoa1RXNCtiS3NMeWpSUDMvR2hBa3N3VWNW?=
 =?utf-8?B?OHZBTk9tcWZ2bVJEWlozRGJvTFNBc09jNGdPSWg1Z1RKd0kzSFVuWXVDOWw4?=
 =?utf-8?B?cVM5UXcyNTU1M0t3WEl4czQ2T3VMNjQ0eWRrQUtpYlBPemE5WWJyVWRvd2Fi?=
 =?utf-8?B?OUdtOHFWWDBGTWl4TDlMMmwvWXZnbWZwYUI4OTdaeEdld2x1aWpGOVYyelYv?=
 =?utf-8?Q?mx3iv2a1A9pzbiB8=3D?=
X-Exchange-RoutingPolicyChecked: cFJJb/UFaIPxpwaccl8tXnPWRE0T0BxlmVeEmRSxMI1N3ZvUCxMyjoP3hHDeYU9zBLLQeIJ+Q4Wlxzk7v3H5mx9SwnaBOhwcq4JVYvZnUFsxAy6Me+h7PmcMAKoWbenOwWZ9QtaqVeqDYh77QP3iBAw2KoNSoqtSJqrhSzbJBVHMa40IzVL+IyNBERu0UDL7FCxNHlpcYKOWmwGRMdKyQ0msQj91qlQ9QbTTW1KTQqRA1yJVEJ0mczQoEyUMtt4j+Mx0pfv4Aht8qNujjdYgZi7Bda0q2k6kZbqW3Uj2cujxaXrs4ZXiBybSGAO8l7ke+u0XrX8UDmt0MFpGg587vw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fd6d22d-e665-433f-0876-08df57bbbff9
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:20:00.3416
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Pv9vUGQy8AQFZR4HbLiRs58TF7D0JAYAOtyNy8rlsMzWGuOWrGOb24FgLKoSVh2PE34I4gxm+7CsBJmt9YD8rl3bDL2maQ/jboF7gbGwuu4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB5976
X-OriginatorOrg: intel.com

Hi Jinjie,

On 12/10/26 6:59 PM, Jinjie Ruan wrote:
> 在 2026/12/9 9:19, Reinette Chatre 写道:

>>
>> - rdt_get_tree() sets a sticky flag before rdt_enable_ctx() when the
>>   requested state, ctx->enable_cdpl2 || ctx->enable_cdpl3, differs from
>>   limbo_cdp_enabled. Nothing but a rebuild clears it. A mount that
>>   fails anywhere before the rebuild leaves it set for the next one
> 
> Sahiko pointed out a bug here, if we do as below, when mpam
> CONFIG_EXPERT=n is in effect, in a cdp mount,
> `resctrl_arch_set_cdp_enabled` will fail, but we will set
> limbo_cdp_rebuild to true but fail to do the latter rebuild and
> limbo_cdp_enabled  will keep false.

Good catch. Not only when CONFIG_EXPERT=n is in effect,
resctrl_arch_set_cdp_enabled() can fail for various reasons.

> 
> Therefore, a plain mount after a cdp mount, `limbo_cdp_rebuild` is still
> in the setting state, and rebuild will place all allocatable RMIDs into
> limbo. The subsequent `mkdir` call will fail with an `-EBUSY` error,
> while `cqm_handle_limbo()` will hold the `rdtgroup_mutex` throughout the
> scanning process.

The -EBUSY is related to sashiko's other comment
	https://sashiko.dev/#/message/20261208120853.4042454-9-ruanjinjie%40huawei.com
This still seems to need details from MPAM implementation and decision from
MPAM folks about whether that is acceptable.

> 
> +void cqm_request_cdp_rebuild(bool cdp_enabled)
> +{
> +	if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
> +		return;
> +
> +	if (cdp_enabled != limbo_cdp_enabled)
> +		limbo_cdp_rebuild = true;
> +}
> 
> rdt_get_tree()
> {
> ...
> +	cqm_request_cdp_rebuild(ctx->enable_cdpl2 || ctx->enable_cdpl3);
> +
>  	ret = rdt_enable_ctx(ctx);
> ...
>         setup_rmid_lru_list()
> ...
> }
> 

ack. I see the problem. Thank you for highlighting it.

> I think we could do cqm_request_cdp_rebuild() after
> resctrl_arch_set_cdp_enabled() succeed in rdt_enable_ctx() and Only
> cover the scenario where the mount type is changed from plain mount to
> CDP mount.

Sounds good. One subtle point is that this needs to be done right
after resctrl_arch_set_cdp_enabled() to record the moment that hardware
starts doing its tagging. Even if, for example, the mount then goes
on to fail because of an issue with another option, for example,
"-o mba_MBps". 

Considering this, in the prototype the placement of cqm_request_cdp_rebuild()
looks to be an optimization while it is actual essential for correctness.
Could you please add a comment to highlight this?

Even so, cqm_request_cdp_rebuild() only records the need for a rebuild if
rmid_ptrs is set. I think that this check needs to be dropped. Consider a
first mount that fails between enabling CDP and setup_rmid_lru_list() ...
in this scenario hardware will be tagging with CDP but nothing records that.
If the mount that follows does not enable CDP then nothing will be rebuilt.

>> - setup_rmid_lru_list() rebuilds when the flag is set (on the first
>>   mount as well as on later ones). It records the CDP state the
>>   architecture reports in limbo_cdp_enabled, and clears the flag.
> 
> If we switch CDP mount to a plain mount in the opposite direction, the
> rebuild in setup_rmid_lru_list() could check and do it when rmid_ptrs is
> not NULL (avoid entering limbo mindlessly for the first time.).

If cqm_request_cdp_rebuild() drops its check for rmid_ptrs the first mount
can still be optimized by only rebuilding when there is a rebuild request and
the mount does not use CDP?

> 
> We can also rebuild according to the above plain -> cdp
> limbo_cdp_rebuild flag.
> 
> After the rmid_ptrs allocation is successful, not rebuild but record the
> CDP status in limbo_cdp_enabled.
> 
> What do you think of this idea?

It sounds good to me. At this point just the two suggestions from me
to address the scenario when mount may fail after CDP is enabled.

> 
> And What do you think of these names?
> - limbo_cdp_rebuild. The sticky flag for the requested state

This sounds like an action. Only alternative I could come up with 
is limbo_cdp_rebuild_pending ... would that be too long? Any better
idea?

> - cqm_request_cdp_rebuild(), cqm_rebuild_rmids()

Looks good to me.

> 
> The implementation prototype is available at the following GitHub link:
> 
> Link: https://github.com/ruanjinjie-eng/linux/commits/resctrl-fixes-v9
I also peeked at how the other sashiko reported issue is handled. Having
no monitor domains is not a concern for x86 but it sounds like a possibility
for MPAM. This prototype addresses the "no monitor domains" leak in 
limbo_redirty_all(). I think add_rmid_to_limbo() needs a similar fix. This
is in existing code so this may need a separate patch in support of MPAM
even though the code is older.

Thank you very much.

Reinette

