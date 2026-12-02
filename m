Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796187772;
	b=Ejy19S4mvhHjKQmd8Gmabll8aROFjuqkEPFUmUxULZWUC3CIqiBkoMj/Bbq4IFzh5HEK
	 eChXtQ6njRgBxAWIOWBzj2lis6Oz2YkZZeryyd1yepssdkKrUxgQ3ruRWf+lWDT2BhbAq
	 3tw0seZBGgJ6Z4W1noGsE0AiYL5EJdiXt82RYT/aScJ+dUojusn1eBNysuGkFTcHAv6cA
	 BzV4VXAdN31RIqYrTuCI31f3GBI0S+ZAyaasRqJ4/qPMubENxd6kyX8kHspsowc2eYEnt
	 CsRYbhEmVHoeYjselih0rDZgxqrsZ16WxdGcp3VpksHdmmpW0dfSm3vUWA71lOIhMmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187772;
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
	bh=3i6uzqrWBvBNAdTlFiGNr3xBl0wkwnQRPyPYuREIASE=;
	b=3dhRggT4w+PjWnk0Bi9oUS5HaBf2ruquXNe8NcDkcTzcq84NFMNNPYgXOpZcpnDdELPK
	 8109m+G7JNjHGDSkG9xv1PIehJ4KWibrR1kIvu/0NHxG5hIS7YCYxoqpSK9UjuQ09gAfe
	 gQnFtgwU7U5WinuPUZDIXrwzuKNhlJTHu3I6P0ZbHLTowokjAxHvDBSYbHKsyNJodfmPM
	 xXFN7FCpPBECnagvZDVK742c1p86G3s1G2vXyj9IZ+dsP988KCpYXyr/quUcEQh9CHtib
	 vTc+N8aNUYDD5IKybUISKDR5xbV3g1IbqBAsg5gM/V7/Ern5V+DzpWHcexL9qOlW6fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eQtan60F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D3A606A31A;
	Wed,  2 Dec 2026 05:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eQtan60F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796187772; x=1827723772;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=3i6uzqrWBvBNAdTlFiGNr3xBl0wkwnQRPyPYuREIASE=;
  b=eQtan60FmWtzcTs1Z7/Lkjmgnt/7Oqvh2PwrOVPSwuBxbQaeXZIrnVTV
   7n/DtYae8sUkaEdMKKV0olw5nPf8y1C8Ugv2zE4ytEaE+vzTJwZYC61DO
   DFwsos8Uu5CFEdxtgDgVjlyWLHsWkLh4Kx9gsGBbehM+7QT5ctbiEYmAF
   VF0q1Hg2M8+u5pncmXIwUgRHVZcN3WwRu9fqCgyhoLy7AvU0WwVhidRlg
   ZVj5TyGC6vDrSeT/cvbJPkKzoiFVKKMUEYMGh3gMSXeDP1cGmCV3Slm/4
   FqlbCPZ68zguCX3uq4ssB069pLb+D241H0JIz8U6fGAcgqJ5wAGgcjkeo
   w==;
X-CSE-ConnectionGUID: VgIqptWsSrW0gsf0C8nLTw==
X-CSE-MsgGUID: k7NgVsxwSUuZu4Ufl5VC/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5003596"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5003596"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:02:51 -0800
X-CSE-ConnectionGUID: nh8eSxQ9T72n3htttLjDeA==
X-CSE-MsgGUID: sBu6C8G2RCCDzIZ8WcODkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13918972"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:02:49 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:02:49 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 21:02:49 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.46) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:02:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sjpPx5AM1+uKXr/kTbN1Zv+cH7UujpW5ONa53i3lSPO+zF0K2Z6p730N2pw14ZdHef5FuAYn1sznJgMMP3g/qAvn4UpI0dH7q9C0i1PFKFRPiD6rdGFwlxJnO0tJ6NKch5knMJj4aLJu3IPcK0pcJ8NdeoKdiNCPizE4Xh/LlGHb8zFkgrXvpSpm0hOlj7wfzeLZAc4sDLaEPMapFmlGi6+LCosAAw6zUFdVdbQI2vQi6dP7xphkO34m69j6lP53K6uvOjmVpxOhV67LJMXb1HmiRuweZxfcTfkxaVMH9z1q2hDry4typ50iEAgITN3huCXeUuj/GQdCLG4MPfRBuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3i6uzqrWBvBNAdTlFiGNr3xBl0wkwnQRPyPYuREIASE=;
 b=RxlZGACkEUEucE9QHLS5FZZg/cpE7vvY1JESYQ1hgYSA0cSIjj3IGD+WDSOE7+XrfX8R0+KIHnKaU4+RIg/GUWqSU9uMVkBzQ7L357UEZ6aZuOG6h/v/cYynfMG/QFgVCMxZT7lladonAAcLbU2QNiNvYUj17bjkg+eRrVGmwK8s++oK+uHORmT9GcqvQ4isPcQxrtbYb0jO03YF2d5GTk7G++GZzEPtFdLS5URnII5moTEiFjbPmnmAAoQnuO/8u2hnmdlFsSGZNX3EZET2g4XSx626VX5aA9pKkIoUyjZVR+A/1W0KtuvsLzb14QcYuMopfpNlqhmuzEpQUtX//Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by LY0PR11MB041356.namprd11.prod.outlook.com (2603:10b6:404:215::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:02:46 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:02:46 +0000
Message-ID: <24dc23f5-7116-4dd8-9761-a8fee40215be@intel.com>
Date: Tue, 1 Dec 2026 21:02:42 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 13/19] x86,fs/resctrl: Add CPU hotplug support for
 kernel mode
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
 <a46c34d2cb1cf11daaece5ef49f7e7936082d026.1794437052.git.babu.moger@amd.com>
 <79684ccf-9b77-4c2c-8f86-0fee306a8745@amd.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <79684ccf-9b77-4c2c-8f86-0fee306a8745@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4P222CA0017.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::22) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|LY0PR11MB041356:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c68b5ee-a62d-4560-4a7e-08df5031812e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|5023799004|11063799006|4143699003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: pWB7lC0vok3ahDdTgIh3skviqBiCAoRsrLdrNPifJ0d0a70zt0nKia58hgdavcf5NHEtC9TQHJz/Rb8cWQ0lDcVZGs6DelxagwDxA8zd9p136zYO0SR7t2lFRtttFdy2CLG+jisdV8lUVPv56MtHlXHOUW9yrkQzySYmcgAXCDTZik1wRLm55ds1HiSMzMw0gzX6nQ8OYsDpHEIG+sopJV/S4Qw9p53pcSGPnGj65Y0XVIySalD6JeHOKWoJkk1v7nC5628j8KrKTjFY/Hs2PX9xaSDHhnXhZjhWipBoZPU/BQEJj9nROQK4katwS5uqWqtBnJgcLbcYRCSrLYTmYBe9Oq4QbnQpLqvBUmbNe5hmcusZp9JMXNOLCR2UBWC+RMCqZ7eVJl6oBu3d+fbxn7IQ+qy+BQJjzBa7e0J+RT3w17bOgObymSsPCEQuNg0y+I+DZ8C9d86ru94m6zZas++uoLjf8b+LPbRH/7KNIq4V/w7T5PW1IDrIrxwPQS+B3BZXr928xvDDBANgGgbyNXYpA45rXO/IH/QmJq8eGLmqmxDvoRNIHqoxphewDovcxUaqvYQGI0R4JdwIU+dbm06fPlEbOeHyCy85Hk41KIzD3bL3bHHUnvBI4yMqe998nmNmuJy9puyGEAC6IKgT+a6E1cJhkpL+QlqF3ULlYj0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QkRwNHQ0UWVOc215Znh0T0JSMkl0SFdIZ2NmNzZjNExQWXp5SzZ5OTdYcWlS?=
 =?utf-8?B?N3luUmlNM0dKTEVDZ044USthUThDUCtkVHIrck1SRDlGRDZZT3VaZmR1YVM3?=
 =?utf-8?B?S1pNQW1uUVpVQy9XTkFIcXVSY1pqOEo5eUVqK2tacVFZT1Yvc1FuQjdXSGlD?=
 =?utf-8?B?WDBrazU2c0hyQ214Vlk5TmFDd1o1alhVZUVzVmR6c1dzL2VTZmdrZlJYekJU?=
 =?utf-8?B?d2hBS1I0VmdCUUE2bWNYTUlKVXlGMzBmUjdGOXBoMURsUFRqTkdmVWNLTnhl?=
 =?utf-8?B?MXBnNDJhTWd2eWpRNWcyQ21MdWNTa01GOFhvRFE5RGZ2MklEQWhOdVpxbkhV?=
 =?utf-8?B?SS9CVlRQekdMSnVrTDZyV0lkdUhlRmFpTHovM0lwank5ekNka1VzYlloS3pi?=
 =?utf-8?B?VzlpUjVrTlBZNFhBcDZvNVdsZFVhK1ZNWEVKQ2c2MmlNai9JK3RXemZDdGlQ?=
 =?utf-8?B?MWNWVGdmRlRGODNhZGgvNU1kdU1leWF0L05KMGVnMzdqa1hMSzQybzQwc3kw?=
 =?utf-8?B?OU4rZUc5djRDa2FwNGJFNTkrTk1MWDNDRzNVeTdPVE1YNHkzNmc5MTE2aWhv?=
 =?utf-8?B?MytNQzZSTExoUWlRNmNXNCtpbEdvWUMyWHdiN0N5aWNFOEdpb3FsbFBaenlE?=
 =?utf-8?B?NzJJaFM3QjdvMEJFa3gzZFgyZHZHYUx1ZU5sakI1SlJ5RzZEQXkyTEVMUXNK?=
 =?utf-8?B?a1NzWWI4bi9jUFQ1SXo3R0N4b2tTejFKaWpPd2Y3VnVEcjNmcnowU3huaGFl?=
 =?utf-8?B?dysvRU83RGd3cExpUzhQL0F6Q1pGdkRLbWZOQndrMjUyVTJKajlTRy9MSkxl?=
 =?utf-8?B?Y2VBYkR4RlE0QXJOUFJpRExoSnFZb2JXdjQzUTJSem5DRmIwNTIrbERWNWdJ?=
 =?utf-8?B?UjZjdVBYVmN0Yld6TzN6OEFhVG5hbWdWa0VuWGRxaFdqUHJEei9sL0EyTnpZ?=
 =?utf-8?B?WEZ3ZjZ1UFlWSFRzMTFnS1lXcUVtNlFjZkZMUy9zcjJSNnp6NFZsTHFLV0Y5?=
 =?utf-8?B?b2w2bm9RK3pmNFd5RDBGWTdQNlFKWWJMWHNKeW12aGswa0k0QmJkNEF4cHBR?=
 =?utf-8?B?MnFpTks1SnJrRW9tSllKL2hWMUZneFJQOUYwd3NHWHo3MVpVQ2NCSVpsSEhH?=
 =?utf-8?B?OCtid3VRUTJZNGMxd1JPakhCZ2NRejBNMUt1VXdudTI5V2JLNWFURGR5S0Vh?=
 =?utf-8?B?eXlTQ2lneFo2NVZXaEtNeGplVzRLRGEwMGh4QjNHb3BrV1F3ZG9VV2h2dmdR?=
 =?utf-8?B?cDRNcWdDVTh4YkloQ0F6Rng3MGxIZW1UbHFHamZPNXdwR2RCUjVmcGp2VEhM?=
 =?utf-8?B?NUxmb2tLRkwwNHhFM29uSks1NXdZa2EvZkt6bHU0dFUzVTFFRnVJZmllT1R4?=
 =?utf-8?B?cXBqSldCeERRWWRkUlROT0FJQWZoaFRHL25CSE81Wk45dlRMa0RNUGdFdDRm?=
 =?utf-8?B?aGtsR2hDR09LQlkyQkNvNDIydTMvTVF0bDdXTkE2MEthdmZWNTAvOGowNkx4?=
 =?utf-8?B?TEJJU0xldTUwaHdobk5SU1ZpRGlwbzNkQXo3SmlrOU80YW4yVGh0Z3ZTYWJJ?=
 =?utf-8?B?ektGbU5yZFZWeTVSSkxBckZVeERLTDB1SGtCOEFKblFYSDEyRFphZHNwRnV1?=
 =?utf-8?B?VWJpd0FVS1JKejBROWRqQkY0aWlpUUR6TzVuT0tZTFB0d0czQUZEM3JDOStp?=
 =?utf-8?B?SEZDUWVrb0t1OXg4QTlrdGQxYUxWTWEvVUVTTDdRY2tRcnFLc0RJSkQ2NUdo?=
 =?utf-8?B?RnFOMXVQa0lsWkRka2E2VFA1dU16U3hrd0xCRzk5OHY3ME9URmFuY2tVSmVV?=
 =?utf-8?B?bnNpVjNNR1d6T3JLMXh5bEpBUkw5S256T0NaUi9zek5QSW5yazUxSnA3OVIw?=
 =?utf-8?B?MmFaZkRXNjRVdFQzTWhPM1lXZllLVWVDUzRJaVFjYm0yNUZxclk5TElBanlU?=
 =?utf-8?B?aitBVzRsL085eWgwQWZIdXgrcStPMU81OTJEOHRidzRwdkxmOGNiMFl1TzJC?=
 =?utf-8?B?VU16VWtYT3FpUkloSC9lU2hlbTMrUmNKTC8rRVQ4VFN3K3poNmVHUzQ3dDNT?=
 =?utf-8?B?eFZpcTBxMlBSUTdaRUdhTTI3ZlM2bktxU3cyWnl0bXFBN0pvR0RRSE9vWnNv?=
 =?utf-8?B?RXdlQXB1TU5PT3k2V1dodldoSkpsN2JyWWxzRUdiYmdRb3NBS1EwSjZFMzNo?=
 =?utf-8?B?ZmpZdUJMbkFxVHJOWTlSNStUUk93TXJ4ZzU0TVIreDUzcFFDOUJlSTZuLy9J?=
 =?utf-8?B?Q3FKdXZkd0tSdGgyd3RIb1JybVlYRUxHQzJiU0pUMGtVODJvR2JQb1VGQUVX?=
 =?utf-8?B?eWk1NUl5NURodlhyNWpLYjVCSUdHTGNnazVndVRYQ0JVV1BtY1Z5ajVNd3pY?=
 =?utf-8?Q?yWx1wChBmauCH4+s=3D?=
X-Exchange-RoutingPolicyChecked: UcLJfAi5oO3CYynBWa/oN24vX3ck5SzSRuNDtFF0qcYANWS1XmPtAnKeIZd3abnl4Fu1zIY5hTNIIVcnW5t5ZaFsu0hsBo+LgnqUSi9ibwS1QHldSj1bBeXtEq/fG99W50uBfemIB4ECysqo3c5jC2c+JtQsIW4f/fdTAX7Y3bV4vR+jWf6W7oz8FDFCKhc74NHv0C2o+wveac6xg0SkHm/0k4GeUNlirR1JuVgrSm45bBfyVW1g3H5aA6bdkOrD35AMnQFwx4BnkKjq75gi5qWNTUVfe9bXKAaBePBTc8qNh4aiw7ikqeqdn1CYzLj8gygwH/bwPzN9SPlY3gd+Eg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c68b5ee-a62d-4560-4a7e-08df5031812e
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:02:46.2493
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OhJb9pMUBBwa9AvwwEN2t1g3xNR9X2Q0Y5BR5hlpNEdOc4EfMN4C3Mfb3QLAQcbnYyjp1uEO6V5mhrtI073XRhObv4nkgxLdTg9W+7kQtCs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB041356
X-OriginatorOrg: intel.com

Hi Babu,

On 11/16/26 12:08 PM, Babu Moger wrote:
> On 11/11/26 16:44, Babu Moger wrote:
... 
>> diff --git a/arch/x86/kernel/cpu/resctrl/core.c 
> b/arch/x86/kernel/cpu/resctrl/core.c
>> index fc59d66f77de1..33965b760aed0 100644
>> --- a/arch/x86/kernel/cpu/resctrl/core.c
>> +++ b/arch/x86/kernel/cpu/resctrl/core.c
>> @@ -735,6 +735,9 @@ static void clear_closid_rmid(int cpu)
>>      state->cur_closid = RESCTRL_RESERVED_CLOSID;
>>      state->cur_rmid = RESCTRL_RESERVED_RMID;
>>      wrmsrq(MSR_IA32_PQR_ASSOC, val.q);
>> +
>> +    if (boot_cpu_has(X86_FEATURE_PLZA))
>> +        wrmsrq(MSR_IA32_PQR_PLZA_ASSOC, 0);
>>  }
> 
> Does zeroing MSR_IA32_PQR_PLZA_ASSOC in clear_closid_rmid() clobber the
> domain's active PLZA configuration during CPU hotplug?
> 
> When a CPU goes offline while RESCTRL_GLOBAL_ENABLE_PER_CPU is active,
> resctrl_arch_offline_cpu() first runs resctrl_offline_cpu() ->
> resctrl_kmode_global_offline_cpu(), which clears plza_en while preserving rmid, rmid_en, closid, and closid_en in MSR_IA32_PQR_PLZA_ASSOC (or leaves the MSR untouched if the CPU was not in kmode_cpu_mask). Immediately afterward, resctrl_arch_offline_cpu() calls clear_closid_rmid() and writes 0 to MSR_IA32_PQR_PLZA_ASSOC:
> 
> arch/x86/kernel/cpu/resctrl/core.c:resctrl_arch_offline_cpu() {
>     ...
>     resctrl_offline_cpu(cpu);
> 
>     mutex_lock(&domain_list_lock);
>     for_each_capable_rdt_resource(r)
>         domain_remove_cpu(cpu, r);
>     mutex_unlock(&domain_list_lock);
> 
>     clear_closid_rmid(cpu);
>     ...
> }
> 
> That overwrites the MSR value just programmed by
> resctrl_kmode_global_offline_cpu() and zeroes rmid, rmid_en, closid, and
> closid_en on the offlined CPU while other CPUs in the same QoS domain
> still have the active kernel mode configuration programmed, violating the hardware requirement documented for union msr_pqr_plza_assoc that all fields except plza_en must 

I do not believe any implementation can ensure that offline CPUs have the same
configuration as online CPUs. 

be programmed identically across every CPU in a QoS domain. During CPU online, resctrl_arch_online_cpu() likewise calls clear_closid_rmid() after domain_add_cpu() and before resctrl_online_cpu() takes rdtgroup_mutex to program the active configuration.
> =======================================================================
> 
> Yes. This is an issue. We cannot write 0 to MSR_IA32_PQR_PLZA_ASSOC in hotplug handler.
> 
> Couple of options:
> 
> 1. Introduce the reboot notifier for resctrl and clear MSR_IA32_PQR_PLZA_ASSOC. Reboot notifier is called during kexec reboot.

Shouldn't new kernel anyway run all the CPU online handlers that should reconfigure the
kernel mode?

> 
> or
> 
> 2. Just clear the PLZA_EN bit in clear_closid_rmid().
>    if (boot_cpu_has(X86_FEATURE_PLZA))
>        msr_clear_bit(MSR_IA32_PQR_PLZA_ASSOC, PLZA_EN);

This still leaves all the old fields in place, no?

I am considering the following scenario: 
- User activates global_enable_per_cpu with group A and then switches to inherit_user.
- Every online CPU still holds A's CLOSID/RMID in PLZA_ASSOC (plza_en = 0).
- Nothing records that system is still configured with A's properties.
- A CPU that comes online later gets 0 from clear_closid_rmid(), and resctrl_kmode_global_online_cpu()
  returns early because the mode is inactive. That CPU now differs from all the others, permanently.
- A can later be removed and its CLOSID/RMID reused, while the PLZA_ASSOC still hold them.

I think a problem is that rdtgroup_kmode_global_deactivate() deactivates the kernel mode
using the now-unused resource group's properties as values and then restores the driver
state to defaults. After this, what is programmed on hardware and what is stored in resctrl
disagrees.

I believe the rule should be "every online CPU holds the current configuration, and only plza_en
differs per CPU". To accomplish this I think the deactivate path needs to change to reset
to defaults and to program the defaults to *all* online CPUs, not just those associated with 
the kernel mode. To accomplish this I think there is a need for a new "reset" helper that
can be done without a new arch helper and can look something like:


	static void resctrl_reset_kmode_global(const struct cpumask *mask)                                                   
	{
		resctrl_arch_configure_kmode_global(mask, RESCTRL_RESERVED_CLOSID, false,                                    
                				    RESCTRL_RESERVED_RMID, false, false);
	}

Above helper can be called on all online CPUs when kernel mode is deactivated, and per-CPU
on the CPU going offline.

The kexec scenarios are not quite clear to me and it will be helpful if the changelog
can elaborate what is required here. If, for example, a PLZA enabled kernel boots first
and is used, follows by a PLZA disabled kernel, the second kernel will not set
RESCTRL_GLOBAL_ENABLE_PER_CPU. In this case there may be a need for the arch driver to
do some reset, which is why I *guess* this patch uses boot_cpu_has(). If this is the
case there really needs to be more descriptions and comments to explain, perhaps even as
a separate commit?

Reinette
