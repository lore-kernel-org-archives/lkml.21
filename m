Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796187087;
	b=oaCoNdZGlRKzGMid0yzksOLBAcsfZb7tYFps9cuCdiikJ5w9/2sVBlNRf0i52JYdjAUO
	 VfPL5hXZx3+hryRw+8lmBv30gx3OInRWkci39yfteqoqmp5SnNik+4XR8CDNE+nQrm9Vu
	 ID7lL2LVkZUB6rhT4vabOgclmDzxh5ZqLbaFmeJ6eA1kuaM3PHJg3nIRIGFcuqANQp07b
	 K4t96+t6v5+qPoFfAZIyHfio4QyFSq3nmzXs7+s7poMMnfjQ88txYjQ+MAkTYVQRpMcwh
	 soQTFdKe3fFoUUejq0VYXlQOy/tqt9hpTl3AHvYsQ1LI0pwYhb6HITa5i6kOx4UyQuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187087;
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
	bh=ucEsgw2OfjLvll0OaInouIwdcRuB+6a5A3/7AuK+2Y8=;
	b=gnEFcj5D6u4btz8PnBHMrHqYRmw8SMViQx9gjJxK8of623Jnle5N4Hz8oYOtmoD86JzA
	 jEUdWW7aOOLDLD9K+W+Sf6IXlg7ZP7XA1mqd/dlXuO6s9vS+5rSb3hiYopyX+S2s95TwL
	 YJ3BbFcA2JCWyLV56XHGCgqRndyxgvjwompe8rz6t39Xm8mp4BFA0R8v2Hi2J1LBVyxnw
	 PxKjaQvjOob8PAuw73zgxkVTdj7LXK2PKSTKVrUv7S+dC0a84ryYTt4H9vRL70xRbq47u
	 V39XF5tFjZUiVSSiqnp3+QMGAitx8yWXIFKUwnQ4GjzWMDAdWnyTC6cMgFYPr7xhYmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="GvyJOm/C";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46352606A325;
	Wed,  2 Dec 2026 04:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46352606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GvyJOm/C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796187087; x=1827723087;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ucEsgw2OfjLvll0OaInouIwdcRuB+6a5A3/7AuK+2Y8=;
  b=GvyJOm/CdN2rhDf62NboDR7gtDzd5PpD0gLwmi/XmPjSNjmkl37z7AVX
   acr8PsxnJl3W+WYcp5iK8lXsguBVGhVBFL9aCDs57Y+Nuscxjmcl1KaRn
   9ZzJzIElVrtOJ8D03RwJChDgvDQX48nmynF9yT1Uo70RiZq0rWtnYEbQ7
   EQqFRUZcAjDinKOQv7d8XySBiS5trVgyj9YM0p+PDudcdQAJrgvMfly2m
   nBTTHLYHYklacG7Rn7qkVq/QfmFZCfQIGUvtAQoyGn7ga3wlAocKaASsR
   F0xrbZY01Yzv5W0HX4KdhupeIz9KBAmoRjEKiEsn/7HMgIQmP30uBkzc+
   Q==;
X-CSE-ConnectionGUID: FHKk/8T/SBGvzR32fRI3Hw==
X-CSE-MsgGUID: jALmoilwTXeIb2pTEZrRPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4936073"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4936073"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:51:26 -0800
X-CSE-ConnectionGUID: CvJSJRrJQ8abbwGyWbifDA==
X-CSE-MsgGUID: isUZrbI2TEuRS4cA8OXWug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13705684"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:51:26 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:51:25 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 20:51:25 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.25) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:51:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H3rHBcu29GjjXLWgd9jEvJTUbf+s4orNNFRKf/id6Zs58JPXl0cKbTbSbM4bYDOWXfu3tZ/cBTAZkD5JOb0qd/t/+qugHQ/2OSuCGq0OSf1vW9nEMuA6/zH3o8Gwew1nTd8SPuK9BavPYjQsXQTWO3FmmjNtBOi+J22p2+uIcS4gzyjJtVaIAAp/BZydv8ODoR4AMbwaxrXHRm7U5MKD4LHOrNN2rnWn414XAqviWr0/4HZQIgEAg81fwscxst+PVZTnxPhUczzdiOoh+Mz+rs0I1rQN0HnAU7hfv5i0f2Ux+fSosjdzoGhzId0fiMmPysdCDqT6dBLXQqslPiZ5sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ucEsgw2OfjLvll0OaInouIwdcRuB+6a5A3/7AuK+2Y8=;
 b=dkvL4O6euBC9+tT5W6veD73+Fx+y96hkxJ1WBTuw9mwKh7Pgs7rnkdpe0+6ifF0SPw3sDgPKlx97+x9LvyFeLdDBOITWEaYdv8HakQnybQMLkQKsDLlmSFh9xDBH40DY70eCiIoH7/NpP1eYtevdv8yimrrDGunZBOpnDK9rpigW5SCo5EfVY6K99Kkn+f4tyLABo31zwYytb+RtbTF5DByb6P6GaQtQzsKbI1+GtuH/J8AqHjW+71vT6hgSlWIasuqr/shOScxPafybORHnTenIY8KrFMFqPblqcz1gyRcjpIvvntvKkex1b8taeKKJr/qSPtxfGwlwaj7gmry8Ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by LV2PR11MB472797.namprd11.prod.outlook.com (2603:10b6:404:302::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 04:51:22 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:51:21 +0000
Message-ID: <faebd292-992d-4405-b69d-3a122667cecf@intel.com>
Date: Tue, 1 Dec 2026 20:51:17 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 06/19] fs/resctrl: Introduce data structures for kernel
 mode configuration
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
 <4c86fe8b1d5d5e405faa67d19b5f6a236843b093.1794437052.git.babu.moger@amd.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <4c86fe8b1d5d5e405faa67d19b5f6a236843b093.1794437052.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR02CA0003.namprd02.prod.outlook.com
 (2603:10b6:303:16d::30) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|LV2PR11MB472797:EE_
X-MS-Office365-Filtering-Correlation-Id: 0eb4c3d3-19ce-42d4-8560-08df502fe905
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022075727099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: T/ttJz0GU/v4TASARE6wTnO3is5t50gThZ58tP28sn89jbtOr/M5fsOUv2033MPccYUL/EnFu1kh/DubOWSnZXXqC5145hksfzXnQtT2weW+nnMJunXbi8N2/3h3PAIQGVOIgEwA+rAmIHZGRykzvyWLgaaa5B4R9eYPxlkcKeduN/pi9oksXuR+lmimavjuV5Wy8ijFt9Ori/8YlLZesz45zggOJ18kriSKaZRPADyAzN8bRO0khHXyRjoNtgAH+klFA4KMj7JM5Y7RwMTakizGOnAkY/F6Y++gRLr9bPjVXNy1oPGLXlMmUuXwoITs7Z4io122NzyjABwxSEz1shFHOcjHzmDu1+8Bpc0lOXkYi7hq2+iUS1/CogtUqw4w+JBZg8GHEaRqjVTAaHi3scVMYlXPir4xSAqaTL2NG69eV/htbWbpgvUbnLPma5Qob5jJJO2VFkPCtQO8I8yVXkYzBjxIkHuWez8ex1nsy8T4rFAyd8oBA6WBQLFM3oKJeIPgGcqhdNNX8dMTdA0ZDezwd47xHcJ/KCOAO2u6E8T2d9AgiGN2ll0OwWmblCX8wNDcM/1bcU99J8EvT2z5gjW9U5avDPcouT9sWXl7lV3X2NxKKvWm1mXNHJ96NKnL
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OGVzNkdZdWQzRUd4NWEzaGp1UDNHMFJjZWRFcGVOR1JBSk1nZmdNYmVwbmxG?=
 =?utf-8?B?LzAwbU9Dd3E1Rm0zKzdQUUdhZE1jQUlkMm9kVHljSG1Ldk8wd0UrZTNyZWls?=
 =?utf-8?B?YVdpcG5FSHYzUTJKWGRXeGM4VHMzbFplYWt4MWlXYTlTSVU4dUZrOHZLQ3M5?=
 =?utf-8?B?ZE02NkNZUzBZOXp3RzQxQmVPSE1CRk9NTUNGdGRJZE90Z1pVSDNZOVRmeG5W?=
 =?utf-8?B?bDRqOTlDckpLSExPdUNud1Z5NE1RZWswcHhUcWtyVW5xU3BrUDl3S0N2ek5q?=
 =?utf-8?B?enZiQitibWd2VkpOT29lRFpHaDZ2SEdITFQxbTFnZjlOZUY2amVsQTg4eFBE?=
 =?utf-8?B?SlkyQXFZa3RtRTVOUzk5ellrbVNPTk5UeHJlWTVUZ1BBUlhFZmJmL3M5WW5G?=
 =?utf-8?B?OVpkNzl2cG5nMEhBYVp4ajIwalhONTVmNUhaQVk5TnBvWk9DMzZvcGhrY0RF?=
 =?utf-8?B?dWdoL2dJaFRvUEY1R1Y0N0FWa2RaeUhtaVcvQTAwN0lMWUQyeittZXpuY2Q1?=
 =?utf-8?B?Qm1vdzJkeEZZWkhvWFl3VytEdmVqQkpRQlZ1dGtWcjNpK0I0dDhnTS9rU0U2?=
 =?utf-8?B?d2kwWUpXdEtZNmttTzkrM2JnQ2FmN1pXUVNDTys5SUhJSVR6M0Q2NVRnVzRW?=
 =?utf-8?B?OTlqdzNoQVRDQ3A5ZitLcHUwUkR1ZWttT3RLMFZrNDNRd29NVm1qeUhMN1h0?=
 =?utf-8?B?M20wbTgxaXI1RFFMWkIxZWlCOHpaT0F1bXNKT1ZTWWRRMTVoN0RqNXh6b0d6?=
 =?utf-8?B?Q3pycHBVSVJPWTRmOWVhMG9LczZwUEpaRWU4S01Vd0ZGcU5yUjBmaFV1NHBv?=
 =?utf-8?B?OHlOYitjNHRaK1JEWjRMYkdoYTRuY2pvQnU5N01iZlVDbVlqT1hmV3JDeStV?=
 =?utf-8?B?T0UzcGF2ZHpHajhuWEVHdnJacWRWcVF0dDVkbGp0SC96RThDUkZpVG44TTMy?=
 =?utf-8?B?YnpaZDFEcFhiVmgycHZVOGNJM3RpcGtDcHc2ODE1cWg0WEROeEpjdnkzNzZC?=
 =?utf-8?B?TEo2L2puS1FVN2JtK1NTbGFZWG1tdDNDTDdjM1dHWDlSWjREQ3NRQXd2TFpa?=
 =?utf-8?B?eHFXQUVMdnRSYW1YQUg4VXF2Y2lZeFRQaTRhM2xJbGxQNHN0RUxYMGh0M3BI?=
 =?utf-8?B?aXU0N2xGOUJISXFYSFVpZ00xQkJUd3BOTGJqcFd6M2lCMER1UWlybGNOVy85?=
 =?utf-8?B?UHhGd0tVcFBTVXU3TnR4dDJRTnhRVjY5S09aYzFlb0t2Qjg1eG5ZV0VUaGY0?=
 =?utf-8?B?OFhNNUhzRmEybTROV1ZSaWxVWlJ6dUgrSzVoRFY5VDhsck1QOXJYVEdtejlV?=
 =?utf-8?B?clcxWHVMaG00QmY5SmlPYVFJZ2hMVmVka0F6bE9XeW5vMUtmWmdwZzZlVWxL?=
 =?utf-8?B?dk9QRm5PY25FOVluWk5lY0ZaTU5nbWZDK0xYSmRiV0dTRmJVUnQ5MklBY3Bz?=
 =?utf-8?B?cHFGc2FoVndPQ0E1Z3BmWlFNQTJWTUc3ZFdLSmNBeDhEVm0wWDhQZnd1eFVM?=
 =?utf-8?B?bFE4d1lYNTRwNnMxUExPakM5QStPZktGc3I2ZlpnQ1dJbHEvSHVBL21oL1BG?=
 =?utf-8?B?VGlPY1RqSFZKS2hOZk1xcEFQUkJxY3J3Yk1xRXFsaDkzdmFBRUJZSzhTVkNP?=
 =?utf-8?B?UUxjVFJrYlRQcDVUTmJ4NzM1UVpRZTFvL1RMY2RYcGYyQlpaUWUyQmU0aEZz?=
 =?utf-8?B?LzZBd2JyMWg2ZWZpZ1p0MkFMVzdod2pRWHBQOTJrR2l1L3ZDZDgvWld4RU1L?=
 =?utf-8?B?ZjkxYmhYYzVwcWtOVDM1MkVQWUdSR3ZBaVJlRFFITkpsNCtDc3gwdTc1SlN3?=
 =?utf-8?B?akxMRHl2UVRuSSs5VFZMTlJRUU5vUkZOUUc5T3FQMlcvWDNhK3pTZGFmei9N?=
 =?utf-8?B?SGY0aFdQQU9XaXd0NTNZbCtsaGQ5Z3JvSnd0a0dhMWY4VkNEeVA0RllTVUpl?=
 =?utf-8?B?a2hqS0VYc2l3WE1ONnBoV0ErNEIzMzFvTzVHWnI4U3g5ekZodEF3eWRDMXZK?=
 =?utf-8?B?WHNEQVNMZE1nRjlCY3BQcE4waWR3TjFOVUZRbmRwVlNMRS9GMmQ1dXBLVGJv?=
 =?utf-8?B?NTlpWlpZU1VlbFZMOTlXdkxnZXE1SUQwcnZyNTJ4WDZGU09mMDVtbTFzOVF2?=
 =?utf-8?B?eEVuN0I4MTRrYkFmTkUvNzJYMWFDMlBVcWpJbzlDTzNFc3RuRmhDbSs5TlJO?=
 =?utf-8?B?TkVDSnhUUlhpR2N5Nm85V3J5K0RGT1QzUENqWThTSE56L0xoS0pJeFNNSi9j?=
 =?utf-8?B?L2xaMnI5bS8rVmxYUk93TDJZT1Y0VjZRd2ptRnlyNVVocnZlWXZFVjEwRUlm?=
 =?utf-8?B?ZVFQanNzbk43M3U1WGZUeWgzajYzdTNmd1dKVHpIUTdvM1ZrVXQwM3gxTVJD?=
 =?utf-8?Q?Gm/pUzcv7SiXmYBw=3D?=
X-Exchange-RoutingPolicyChecked: MjQdVin3dIhzmZnGtVU1yK04hnnzLYULTDvpYcf+g5oai4r3C6tte94HC5RgTlepC95xGZ1cYZaKl1kKxX90YY4bUmZccm70+FjelSn803NNkQHFgSEqlrEBaaeIIEt+sW/1GvrJw1//HZWD1YFgTm81wX09hiwGG1H5uaLugeyEetlRZrYqy4IX0TUKJnt1bOb6F4EYLn6JxDUskXG36xPZwjeLw4c8kJxxCK2OPv/pi6B9zNExiBxQPCvVSHKuhRncuXST8Lc3S8Coh1BqplJyxtNjilc2YsZ6ys0pw0MuSlj2FEP2o0b8uM0+UZfGmmdXh3pPMiNcvFt4fm1/Uw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0eb4c3d3-19ce-42d4-8560-08df502fe905
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 04:51:21.4785
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9a0QVL8cCaqXdyUjfz+PywnheQyPmfOUCyx6ctPysM8gOJQopBhlXfm60h8ex61cKExibjA1mxJTnBPBFl9e6CfuHkV8iQHE6B9wOPKOw+o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB472797
X-OriginatorOrg: intel.com

Hi Babu,

On 11/11/26 2:43 PM, Babu Moger wrote:
> The resctrl filesystem needs to track the supported kernel modes, the
> active mode, and whether the backing group's CLOSID and RMID are assigned
> or inherited.
> 
> Introduce struct resctrl_kmode_cfg to represent supported kernel modes and
> their configuration.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---

...

> ---
>  fs/resctrl/internal.h | 27 +++++++++++++++++++++++++++
>  1 file changed, 27 insertions(+)
> 
> diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
> index e62a277dee85..38aa0c0cfb7e 100644
> --- a/fs/resctrl/internal.h
> +++ b/fs/resctrl/internal.h
> @@ -314,6 +314,33 @@ struct mbm_state {
>  	u32	prev_bw;
>  };
>  
> +/**
> + * enum kmode_state - Kernel mode association state.

Could this make clear that the state applies to one ID at a time? For example,
	"Source of a CLOSID or RMID used by kernel work"

> + * @KMODE_INHERIT:    Inherit the CLOSID or RMID from the user task.
> + * @KMODE_ASSIGN:     Use the CLOSID or RMID from the backing resource group.
> + */
> +enum kmode_state {
> +	KMODE_INHERIT,
> +	KMODE_ASSIGN
> +};
> +
> +/**
> + * struct resctrl_kmode_cfg - Kernel mode configuration
> + * @supported:	Bitmap of supported kernel modes.
> + * @active:	Currently active kernel mode.
> + * @ctrl:	CLOSID assign or inherit in %RESCTRL_GLOBAL_ENABLE_PER_CPU.
> + * @mon:	RMID assign or inherit in %RESCTRL_GLOBAL_ENABLE_PER_CPU.
> + * @rdtgrp:	Resource group backing %RESCTRL_GLOBAL_ENABLE_PER_CPU.
> + *		%NULL while the mode is not selected.

The initializer in the next patch initializes ctrl and mon to KMODE_ASSIGN
that matches the default the user sees when viewing info/kernel_mode.
Considering this, should @rdtgrp not be initialized to point to the default
resource group to make the initialization consistent so that resctrl_kmode
contains the defaults of user configurable parameters? 

Doing so will enforce the requirement that resctrl_kmode_cfg::rdtgrp
not be used as synonym for resctrl_kmode_cfg::active that we discussed
in 

https://lore.kernel.org/lkml/f7a56c83-b732-4959-9f31-6273d25963d1@intel.com/

but this series does not consistently apply. 

This should also simplify the info/kernel_mode _show() handler.

> + */
> +struct resctrl_kmode_cfg {
> +	DECLARE_BITMAP(supported, RESCTRL_NUM_KERNEL_MODES);
> +	enum resctrl_kernel_mode	active;
> +	enum kmode_state		ctrl;
> +	enum kmode_state		mon;
> +	struct rdtgroup			*rdtgrp;

Looking ahead there is one more RESCTRL_GLOBAL_ENABLE_PER_CPU data structure:
the cpumask that tracks which online CPUs has RESCTRL_GLOBAL_ENABLE_PER_CPU
enabled. Later patch adds that to every resource group (rdtgroup::kmode_cpu_mask).

A system may have many resource groups (num CLOSIDs x num RMIDs) and with
a large NR_CPUS a struct cpumask can get large. 

It seems wasteful to have a per-resource group struct cpumask when only
one resource group ever needs it. 

Could the RESCTRL_GLOBAL_ENABLE_PER_CPU mode properties all be together here
and also include the cpumask on which the mode is enabled? 

	* @cpu_mask:	CPUs on which %RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled.
	*		Contains only online CPUs. Empty while
	*		%RESCTRL_GLOBAL_ENABLE_PER_CPU is not active.

> +};
> +
>  extern struct mutex rdtgroup_mutex;
>  
>  static inline const char *rdt_kn_name(const struct kernfs_node *kn)

Reinette
