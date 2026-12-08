Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796701682;
	b=g5Q+BkNbfGtgX/KIB9oIaoh1GCb9H859/XOfhGzPs8w5EXRoxUNqtle0UEAF81dq9SOe
	 9jwsqjPxHHxF15Jih99Wfq04YhdNMiC2Q3PgSSQyiJbu2wpG9O968ftF785dOWc12GerA
	 2cq7oi7exeD3IVhjKQJ40mJxFoE8G54Mpc01w89r2iPO/YgLKqUhNs8UXftHx/1T7U+EH
	 EL08YSMCW7xrLKtkjdxjYLEjD2u40bcGHhxaW32yF50+Y4J/nSEq1G4DnqOPt9fEpPE2E
	 0mRLZDn3PT3lwIl2rwlmXD4l0Hzkgh4cuwg9b64FiTZO8Zr+cMe0iBTQlug2Id29SAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701682;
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
	bh=bbik6BVnnMPOPH2e0i03z63OhOixy7Ab4gANE1ioa+I=;
	b=tSJDvjKPP3S71Dmda7MP4As8BffbkPP2SfI3OJpKly0uANWKLndGOgRnjoRxRCFZt2vg
	 eDj2gaNSyR5jAJyZhBFQZmPQiiDiuEE/fGWf9mHmOigvYrqtXU8CaJigemzC5Vs1lc7La
	 vimDANl89nIUR00W5jY0ASWqziUrC+0YWL0BsI7HMI2fuiUnWgCArZEj92IPsdWMai2Se
	 Xy59x2Jsi+tzGqfddk5RQwvixASu6PTF/NvFGOrsc44L3JRueYk4tFUdiUGKn1wbFejdk
	 eT3o9PEAFg9YZj26xAV8lPuS+lh9Xwjz4VUAO6OB7Dj6QXZVyal1b9ZU03doUi60+tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KJQJ3d+1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDB5606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDB5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KJQJ3d+1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796701682; x=1828237682;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=bbik6BVnnMPOPH2e0i03z63OhOixy7Ab4gANE1ioa+I=;
  b=KJQJ3d+1/eP/ctUcmBpZhnaYvC0ghsx00HGkZqHN6eVAig0I7mvnXfv+
   6wZXIghx58pPBoZ/zCl9SzJp5lVDLbw/iXHRNYo7INkdKoAbp4N5DUSbZ
   /S9dfLVcnH+zAXpsurjf6XAUKgSVG2ai38np3fpJhFwDqUFTvOzi79TwV
   h7CNhhZBHIQwGyRua1BwQQOKt3pzMHC/NeE3jdcBPHk7WQkqPE0xQx83t
   HocM3AZPDxfLiXdywpZAEqNNKpEsuQSGtsbhdvkTOlDhDunqXju886s3j
   El9NNseQMIBV2mrKi++v88NzwltCm3XiQ2y+pMY73aZ2FHwjwRQfCgDWx
   Q==;
X-CSE-ConnectionGUID: PCaBohwJTluSmH2nuE1UAA==
X-CSE-MsgGUID: MTlvfZLpT8ieIYxVZTRuag==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5740633"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5740633"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:48:01 -0800
X-CSE-ConnectionGUID: QTcmOcijSYWmSvGxBJ0CYQ==
X-CSE-MsgGUID: Tfne5XbaS5GZxrXzVtKKNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14673915"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:48:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 19:48:00 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 19:48:00 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.61) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 19:48:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tO6X6tzKOEQ1uknToAyaRn1kdjXuh1tsJUqv9TFgmrKejryjKLVyngHDnNkWPYhs6OEUpJ8qoMCLM+btGKFZ/AAc5yQsK5FnmufDlTZKVdGHHatr/ectM2gw+05GS0zSkHKRNytHRIz/Ew0En6Z7ctEsAx8e/X9536ByrlfI10dBc47ln+k1T1QR16nEN84VqOtT+4lSPpAyZLvnjj4dlFrJx8NDmrbhojCX7DTyv4Hd1sI7uCI8mj90NQlMdl7CgDpR3OSoIbxKshTorfL8nfVRpbSIIViC+wPj4/EgtH6eYIraIRtTeQ4NN3W3Avn3xQFvPXmfVpBIyBUWD0nkuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bbik6BVnnMPOPH2e0i03z63OhOixy7Ab4gANE1ioa+I=;
 b=nYTHr9vBLY00FE2MA57WAp/oVMPHMEj7/1hlwVZg6z8/XHsSyyEnziXOqLqtT56YpDRDLsBe0PVRryY5zAYmUvRwoLAAR/1bJtvAN+S6WTqlU0YkhP+ZEpwqCbeERukWkptJIcSZewGC9zM7GJUTbaxTs/OriVXiKh6OyfIYiMAjtz2BvcdNt3Y/f3k+hxKWs2tt7QHAlKlT9Ii+tPRdOzwulvNoljbyDDaFGLObHQ43GM/fBkmyh4tfW5nq66cWkLbZcB5tEN3dMv6OAQ7EEWnCVFF9MYN8hVYpIrzoZgF4i8wBUIS5JxL/T+6bFx+PJBTtRv7micayrADin+JJMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by PH0PR11MB5141.namprd11.prod.outlook.com (2603:10b6:510:3c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 03:47:57 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 03:47:57 +0000
Message-ID: <4fae6b67-1bab-4c22-af5b-e251e2d40fda@intel.com>
Date: Mon, 7 Dec 2026 19:47:54 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
To: Babu Moger <babu.moger@amd.com>, Tony Luck <tony.luck@intel.com>, "Ben
 Horgan" <ben.horgan@arm.com>, James Morse <james.morse@arm.com>, Dave Martin
	<Dave.Martin@arm.com>, Drew Fustini <fustini@kernel.org>, Fenghua Yu
	<fenghuay@nvidia.com>, Chen Yu <yu.c.chen@intel.com>, Jinjie Ruan
	<ruanjinjie@huawei.com>
CC: Borislav Petkov <bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>,
	"Dave Hansen" <dave.hansen@linux.intel.com>, Peter Newman
	<peternewman@google.com>, "x86@kernel.org" <x86@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <b63d0868-68ad-4635-acdf-7a80adfc1346@amd.com>
 <e7888a66-6f8a-4688-8060-dcfdb4e892a3@amd.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <e7888a66-6f8a-4688-8060-dcfdb4e892a3@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0306.namprd04.prod.outlook.com
 (2603:10b6:303:82::11) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|PH0PR11MB5141:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f4941d7-5afd-4e2e-f04c-08df54de0bd5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261021135927099003|56012099006|261028144727099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261009223027099003|261102123227099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: /yI6l3ZLxZqxKtfxhibmCW9y6lOQ/V7XhJoRr5kVALxZW6MV7wdGL26eqKM1p5OIufxaulloGO9t5n43YcaBcjkH20/PftJneE5WirupKTApmPrUp1emugl2ehGMaehri5TApu/yO43lsbjMfGhhWaneHA8vDTi2UjxikVD0vJFDaPfAiY6FS3u9haa6wvKY89cMgrYoWbmtoDGDzQpkr89oIoytzklLoeYM/YXFhVDeELOvkf90t8R/P2hlGd42oQC82Y8NOyT8NP4x2pz6KTQUzpCWs3BHlGKeHowHhjQ3Nr8k0V8ez9syMexCzuP/l68cqhBebrU1g6YLJeqKpEStlfWYLy4WwD8AzfLJpHEKnhcNo0eIbQMSk7OstI6qjGaCIr8y5AVM9Zyu0bE6SEl11Xwx0ylPzlP88iOlIabsrPZ9OeQa1S0UXWtGZcm2Dz7E4QlI2xNYZZvxPF340NsslzPvm2TODCLGarOeShfJf3Glz+HXlrQhqEBa/ogSla5sMg09oy9gVYtxgdYX44E5eLx8Ux/mFDO+xxsN/VPdvpvyc+hZUqy2hdHZucl3RaJHcT85wYWQYvQfY6AaGgOVyZj4PE1UmB35k32tvbatjBI8Ny5zUCWprwKTsrrE
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261021135927099003)(56012099006)(261028144727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261009223027099003)(261102123227099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UmJrVmtrSWJIWWg4akJOZW5YQ3c2ZEdWOVdDRTg2QzhTZDVTMDlXNXlzTmFp?=
 =?utf-8?B?K3J4b0hXR3piU1J0UDkrMldHZFhTZmUzMnI2MHZZTUQ5WHRhVVkzRkVTZW9r?=
 =?utf-8?B?REVmRUJaQWdCOFl2cWlSeUhqWjZtTDRnQjdYTXpzZ1JMRDFVd2EwaW9ZZDlY?=
 =?utf-8?B?dG8rNCs4THVsSk5zN0xvZGV2Z3VtMHIxUk43ajJ2ZWtzdlVuV0Q5OUlBSTYw?=
 =?utf-8?B?VDgrV3Jtbm1vaU03R1o3eENkSHJQSjdiWFd1TWlqUDg2bDF1Ui9JZDZ5N0NS?=
 =?utf-8?B?Wk5jVkdKUU5hdjdxRlVvWk9OYnEvTCszWDAyZUlHWWVLUzJjNDI1bjR2TW5P?=
 =?utf-8?B?b0hlOXlRaHVoSVE1VGUwOEREaGY2a0VqaDBUclZjSTRDRkFRRmZQNitUSjdM?=
 =?utf-8?B?WEVDdHB0elB2enczb1h5V2tnNzRmY2NGbitFdW83NkxzTE9QUG5vbU5VMVZQ?=
 =?utf-8?B?ak80aUNkcDdXVkxKRWdIZy9PRG5FbmtNc000U05ScE8ybm9nVzRMbHkvZTYv?=
 =?utf-8?B?ZlBsV3hJWWJwQlJKOUZYeGpZVWgwb3NGcUxTK3MvK3VJbHdMWUpTaTM2UXNr?=
 =?utf-8?B?ZE1lZTE0ZlNBbUFwV3Y3eFJzL2JEdjAyZWtObE9Wdk43UFYyL0pYb3Q5UjUr?=
 =?utf-8?B?V245dEtURFhHWWdaQVBhYi9rci9YczZGa3ErRUN6ck1lUU85WnhiK21JT3la?=
 =?utf-8?B?SnFWdnNraGtGV2JnUTZiVGRTdUtzZ1VjUVllS1B2NDJaWTQwWXR5cEtubUtB?=
 =?utf-8?B?YkRqRC9UMjNPdW15WlhVNWNodU02YzVjVzFFMzdNSFQ1NDE0a25abDNWT2I0?=
 =?utf-8?B?NTltM1RxWFZudjVtRjdZTmVuQXluRG93RkYzN3MxOEt1bHZsWE1sVGc0bmFJ?=
 =?utf-8?B?OU5WQzBKRGVzZFZsZCtyb3VkYXlabHlFYTJiZlQyZlEyZFkyTHREam1pWGkz?=
 =?utf-8?B?VS9DTXR1T29jL1VEM2d1V3pvWEN0QXdRZHJZbEZXWWZHR3RrTVpSQWdXOHQ2?=
 =?utf-8?B?dnNPVkQvYUxBUFMyTFhrRHhFQmgveDlSSmpuanIyQTdSNTExb3pOMmo5WG4w?=
 =?utf-8?B?N20zdXpiNU9CRVZCWkF2UEc2QUdUamVBcjR4YnplOTJMUXhOZVpIdWYrQUdu?=
 =?utf-8?B?aTBDUDFjK1hrb1VYb0xsMWZqbkJ5c2VENHNkWXp4T3puUWZhSUgwb1cxQ1ZE?=
 =?utf-8?B?R3lLbTAwZmVtU2JPM0xac0Rld0JrR29NWW5BREhnd2RJZWhXc2M4V2VJMmxy?=
 =?utf-8?B?dFZHdEJ6TkIreVBhd3V3SGwvWkp6ai9jQm5tWmVKRDVUZXI5RTlpOEhVT3Bk?=
 =?utf-8?B?YzRuZ09tdStPU3lobkVPS29ZYVdiWWIzR3lsaWMvUXc4dWFHNTBHL2xZWWdL?=
 =?utf-8?B?b3N4ZWZUWkVHampQTWFLaWdVdTd0aGdqRWRQdm5WUENDVzhqS2pOajNWc0VJ?=
 =?utf-8?B?QXV4WENNcDdzNGZvaTNrT2Y1NENyRlJvZWlLTGpCWWxiOFcxdTJnVGdXQUNN?=
 =?utf-8?B?UG5sUFhKWGZ4RXFZUFkrMWtiTUloL1o0Q1NFUGFFMXplNEdZNjZrYkU3MlVo?=
 =?utf-8?B?cUIrejNyZm9KYTNyNExXZGxzajFpc1ArSldQZGxsUm4rWUU0V1k1MmxERGMy?=
 =?utf-8?B?UDUxdWpGdXgzYVZHL3BITUZTOENybThLWm04WUowaHZWNWdaWGE5T2tkdXdn?=
 =?utf-8?B?dUJBdXo2QzVRZkRPcVc0SjNiYUpoNWxzOTRXVHRIWDZoaERITTJ2YUd3NklS?=
 =?utf-8?B?aml1bzVneUFpYmRRbE96L2ErSFVLc01QWTBSbUJYMDgzMFdJR2ZiZ21hS1g5?=
 =?utf-8?B?QkpCcVlaY0FzcUVTU2lXVkUrSER5VkdXNE1wT0Z6SUtuaVdUVFBVeG1CZFl2?=
 =?utf-8?B?elpGRENUVERJL3dpMG5QaFlTOTYxTVNIZ3RwbkJZTGx3U3ljelBnbThWVVpM?=
 =?utf-8?B?NzFkME81Tnc5Zm5xTFZjMXFwSnc1cmkrOUJOU0dlMjN5ejU2cnNMa0UzODRM?=
 =?utf-8?B?MFlkblNCeFVETkFNSnd0LzU5aW1TcVFlYXpIL21zWElNVkUyMjFYQVZXc0dM?=
 =?utf-8?B?M3RCQXZSNDBiWmZYNk9pYzdhbDljdEFRRXluNi9Bc3N4bWdYSStUSW1zcVJN?=
 =?utf-8?B?a081QTNZQ1NPUFNVUVJVR0REdnAxM0dUMzZIc2R4UW1wWHp1ZDJCMlRlL0Va?=
 =?utf-8?B?ZlRqZzNoVXBHZGtoS3FOMEw0ZUdLM3hQV2F5Kzl1QnB6U050VERqQm13NUd6?=
 =?utf-8?B?c1NLNFVEQkErWlFBZGpBc2RFL0thUmdQdDBwTWVhamZaYnp1dktsTkJhYUtL?=
 =?utf-8?B?dnNXMGdCd2drNUxBZEJaZGFaUTIwc3cyT1F1a0o3SlE5cXNqVFBCV1lBRnI0?=
 =?utf-8?Q?mPKKhJwoa85TBAoU=3D?=
X-Exchange-RoutingPolicyChecked: FIV6KlB/J5p1Lk3f0v+s8yDze5Fyxxrihd0ywja0Vpb4xuZWqsnQjYIE9BPxqiOQ7e5Ra9DOd3AQk2OT/8YaAliGNGkDjzPr0sAfXpqefQ1g78iK9t0Mu3eZMQg55YIsCYIATz92X2UyLF76kQ7kbe/SV1RBuF9s3PHKWEPVTjucSX++Hskq5ZIUXiSA9gHtdjeWj+wSjB7Mg7DWir1wYArDV+iLTGu8F3mR3pvNZjwZgAqzpzj23s6th7GEqRpd4cAxky13642/0kxV7ZiREwRn6ny0RgQv0CNoLa6t5UPUPJoeDAH8eoFtILTSIrDvN4haehBR7+2qtdnvunJwHQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f4941d7-5afd-4e2e-f04c-08df54de0bd5
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 03:47:56.8981
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rktrpIUSoGka1e0AuszShPu3YC76YL43YU0bxJuXNxwwTh4RlTLdowQRB1bG2dQwfiQ/7rspRxrX8pqy/FbKyA7i67cQZbl3T4dLG5cOClU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5141
X-OriginatorOrg: intel.com

Hi Babu,

On 12/2/26 9:14 AM, Babu Moger wrote:
> On 12/2/26 09:31, Babu Moger wrote:
>> On 11/19/26 23:04, Reinette Chatre wrote:
>>
>> I compiled your code on my machine. The system booted successfully, and I was able to see the new control parameters and their values.

Thank you very much for trying it out.

>>
>> Here is the output.
>> .
>> ./L3
>> ./L3/bit_usage: 0=SSSSSSSSSSSSSSSS;1=SSSSSSSSSSSSSSSS;2=SSSSSSSSSSSSSSSS;3=SSSSSSSSSSSSSSSS
>> ./L3/cbm_mask: ffff
>> ./L3/control_mode: [legacy]
>> ./L3/io_alloc: disabled
>> cat: ./L3/io_alloc_cbm: Invalid argument
>> ./L3/io_alloc_cbm:
>> ./L3/min_cbm_bits: 0
>> ./L3/num_closids: 16
>> ./L3/schemata
>> ./L3/schemata/L3
>> ./L3/schemata/L3/max: 0=ffff;1=ffff;2=ffff;3=ffff
>> ./L3/schemata/L3/min: 0
>> ./L3/schemata/L3/scope: L3
>> ./L3/schemata/L3/type: bitmap sparse
>> ./L3/shareable_bits: 0
>> ./L3/sparse_masks: 1
>> .
>>
>> ./last_cmd_status: ok
>> ./MB
>> ./MB/bandwidth_gran: 1
>> ./MB/control_mode: [legacy]
>> ./MB/delay_linear: 0
>> ./MB/min_bandwidth: 0
>> ./MB/num_closids: 16
>> ./MB/schemata
>> ./MB/schemata/MB
>> ./MB/schemata/MB/max: 0=8192;1=8192;2=8192;3=8192
>> ./MB/schemata/MB/min: 0
>> ./MB/schemata/MB/resolution: 8
>> ./MB/schemata/MB/scale: 1
>> ./MB/schemata/MB/scope: L3
>> ./MB/schemata/MB/tolerance: 0
>> ./MB/schemata/MB/type: scalar
>> ./MB/schemata/MB/unit: GBps
>>
>> ./SMBA
>> ./SMBA/bandwidth_gran: 1
>> ./SMBA/control_mode: [legacy]
>> ./SMBA/delay_linear: 0
>> ./SMBA/min_bandwidth: 0
>> ./SMBA/num_closids: 16
>> ./SMBA/schemata
>> ./SMBA/schemata/SMBA
>> ./SMBA/schemata/SMBA/max: 0=8192;1=8192;2=8192;3=8192
>> ./SMBA/schemata/SMBA/min: 0
>> ./SMBA/schemata/SMBA/resolution: 8
>> ./SMBA/schemata/SMBA/scale: 1
>> ./SMBA/schemata/SMBA/scope: L3
>> ./SMBA/schemata/SMBA/tolerance: 0
>> ./SMBA/schemata/SMBA/type: scalar
>> ./SMBA/schemata/SMBA/unit: GBps
>>
>> 14 directories, 49 files
>>
>> I noticed that only the max values are exposed on a per-domain basis: but min is displayed only once.
>>
>> ./SMBA/schemata/SMBA
>> ./SMBA/schemata/SMBA/max: 0=8192;1=8192;2=8192;3=8192
>> ./SMBA/schemata/SMBA/min: 0
>>
>> Is that intentional?

I assumed that the min value reflects what the architecture supports as opposed to
what the actual instances on the system supports, and that all instances will support
the same architecture. 

Even so, displaying min per domain is a straight forward addition.

>>
>> Also, I was expecting the x86 msr_update implementation to be converted into a generic handler, as we discussed earlier:
>>
>> https://lore.kernel.org/lkml/6e440b7f-66db-4c4e-a6ac-2cb418739bad@amd.com/
>>
>> Do you have any plans to address that in this series?

oh - that feedback did not land as intended. I intended my feedback to be a suggestion
how to solve the problem you presented, not an offer to do that for you.

You and Chenyu may want to compare notes here since based on one of his
fixups sent in response to RFC v2 he clearly is planning changes in this area
(notice the "hw_update" instead of "msr_update" in support of the MMIO requirements)

	https://lore.kernel.org/lkml/aoSCMZs-gwu2LTdc@three-body/

>>
>> I haven't ported my GLBE code on top of this series yet. I'll let you know if I encounter any issues, but from what I've seen so far, the porting effort looks fairly straightforward looking at the sample code.
> 
> I ported the patches on to of your series.
> 
> One question about the naming:
> 
> User interacts with the supported controls via the schemata file. The schema name of a control is constructed as:
> <resource>_<resource_scope><control_scope>_<control name>,
> <control_scope> is dropped when resource_scope == control_scope.
> 
> For GLBE, the naming would be something like:
> 
> MB_L3NODE_GLOBAL if the control scope is NODE
> MB_L3SYSTEM_GLOBAL if the control scope is SYSTEM
> 
> Is that the expected naming convention?
> 

What does the "GLOBAL" signify? It looks like a scope? Since the control name already
contains "L3" and NODE/SYSTEM scope that makes it clear what the resource and control scope is
... what does the third "global" scope signify?

I expected the controls to just be named "MB_L3NODE" and "MB_L3SYSTEM" as
highlighted on slide 5 of
https://lpc.events/event/20/contributions/2368/attachments/2066/4625/resctrl_2026_combined.pdf

I understood from your message

	https://lore.kernel.org/lkml/9f5c1a72-90cf-44e4-a269-7bdbd0c923b8@amd.com/

that you agreed to this?

The idea behind the "name" of the control is to help communicate what the
control allocates, for example "min" or "max". It is not clear what "global" means here.

Reinette

> Thanks,
> Babu

