Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598759;
	b=LSSsm4WZBBBJ6kkSUPKw1l38tpHn52aqhxTLwjRD1pA7Z8Zp4yr3fX0GthLJ6vmyydMB
	 ePPHzPlZVEJ+aJymiH5+2IPfAhL46AodQCbf2x4uFrlXeE7A2p0vVPUHMZmaKMoE78N05
	 ELv5YQh+6I6INMcBK9YEOyXJLDio3xY8RNVIEcCDMXdBPjsvvVH0Oc7XBJT9Ag9yOWSnr
	 80yJVsPD7FeM9BoIS48Cz9grDNyryrcUdxXshaB9g+MjANzhOPG+WAgLknpo/IyPpVqXk
	 RNUsvbtQACwVyWhI2RhrgSeXrpnI0gf48R52QmPg6P+swUzi6oEUAvTYRgtfTCAi0CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598759;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=F5wGk54DGrMn4mzxrKYmiYjlL86ZWw1Rki7H6jbwBmg=;
	b=3D3FSpmeNg6LKuIf0GSdJJDBlv6mXqA3JHJLSOa+SoQ0W4EOL7Nmjgc2DoiCYiGnHGtW
	 p3zpZaFcM0LMu15WST1qOyfe8a9nYJctNPgXE6QueeVDwMCai76zkimIpg2QtxM5kEhDO
	 XAQm4yaVvsv3sstl+p/c4JD7pRTO4V1mY3UMqMQFf+prriqPszuIYburbd3XCSOYAFPCn
	 7/ciNEA2IripYu0NWIJVZfvol6tcXBdEXx7fZ6ncYXFg769PwOLXfKMV2zhuQYAE2DFTM
	 RisAdcCq3X9NAhZpbuEr+a5llXN1hrm6mZGs81w9ZQ4UygDsWUlGfMn21ykWIMbfQGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EKIKmuNZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EB0606A6B1
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EB0606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EKIKmuNZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797598757; x=1829134757;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=F5wGk54DGrMn4mzxrKYmiYjlL86ZWw1Rki7H6jbwBmg=;
  b=EKIKmuNZnQeE7Cq6lzHnkUZakiITdazE4lPI3ZqpHIEb9emHCosHTMtX
   w2Wr9vumBF7FHZS4c4rcIBca7rihX1gGaK1eBanyZHbjNK1Sk8YKPwJ1p
   GwyTirDGMXhoNy8YYdbr1RmoZAked5Y3lbMZrJJQd60jQgrsvnA9XFWcS
   Tn7svVEasfTGLO6yZXU+XjW70R3+TJrF+l1UyiFs0Umz8z3HuAoVgjo2E
   e30Wh0VvvDUSTzWjda1w5wIDUjS4usmZ4lrFkrAwrLM4GFwCb9IWvL1cz
   ijdxU4lw4Olq2pK/yVzTsOq6nOnju+GRiDE+eHnE+suZzRb8ALqjYURK8
   Q==;
X-CSE-ConnectionGUID: 4+FT62S5QMm4IDmoI+uHig==
X-CSE-MsgGUID: RK28sJjxT1aJqKFG/80Tnw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6765899"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6765899"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:59:16 -0800
X-CSE-ConnectionGUID: Mt5DVRz5Q8i0gsp0igWQRw==
X-CSE-MsgGUID: 8pKbefAUQY+9fkY5ZQJkSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18277292"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:59:12 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:59:11 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 04:59:11 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.4) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:59:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qn3CjVfMnQngxE4cWnXlihQstgoX0z7lJZ391ck90pWtLU4ZCw1l080kYAnYTPg8oKpbBPNSAWur2jQxymT8bEuWMdkYVyvXX7EiLU7y0cFg/sehaXG/RlI7x8Ds49CDoLTMSqk2X8FNIA/IVL2of8y/6TASmf1sR7H9lPTRDs+i8+03k0jcuZpzL1QTYFOaPKBr+Og+T3/BJO6XWSf8hmIeJoaKFxnvkae7G2Xpa0PX+7MxzpXBNEXIK01wULym2oqTRo/8zPtc2MnwvC3cGieKaA9Wm8ZguefaGrpbWhf4szId1oKL9GwdbwIwJnThrG1sml86gH7jgTJ4w2e0pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F5wGk54DGrMn4mzxrKYmiYjlL86ZWw1Rki7H6jbwBmg=;
 b=Baaw478G6ZYFpwrCbiP/v8p9RDYe5aTZt0qpHowOgYW+2r3vzhXPo8sMuEQUsCz7I6y2m1jzVbfYpoBgL4dGyMTazNKN4aQvfguzpdZcfvQxD4xacF5AscFnulJQXn17UtOoW65p+UMe9b48LCJUSOUJwv6wW/GLX960zxPGT1r1EtBL7RFf8rS29rWR7R5txIFktZqjWKwV3Njcyg2vmBt4UczGbtx4s/dLzdN8mBf49HFgPYet2nvYD7GCXM9ycF1SCnBiGXsDxEInxEBdh7R65vSEpYDNxNfP/HAav9iesW1NJJ60FXoCIxYYX4v1laOh5PaVGFhsf7WYA1Ki/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 DM4PR11MB5245.namprd11.prod.outlook.com (2603:10b6:5:388::20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.11; Fri, 18 Dec 2026 12:59:07 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:59:06 +0000
Date: Fri, 18 Dec 2026 20:48:11 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Jirka Hladky <jhladky@redhat.com>
CC: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>, K Prateek Nayak
	<kprateek.nayak@amd.com>, Tim Chen <tim.c.chen@linux.intel.com>, Juri Lelli
	<juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
	<mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	<linux-kernel@vger.kernel.org>, Hang Zhengyang
	<hang.zhengyang1010@gmail.com>, Jemmy Wong <jemmywong512@gmail.com>, "Phil
 Auld" <pauld@redhat.com>
Subject: Re: [PATCH 0/6] sched/cache: Fixes for Cache-Aware Scheduling scan
 and footprint
Message-ID: <ayUri49AwRVRLdca@chenyu-dev>
References: <cover.1796981894.git.yu.c.chen@intel.com>
 <CAE4VaGCDoY8fU74NnPT=Wf-BkA7FiSUA=YRAgS1g_ssweWWLuA@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAE4VaGCDoY8fU74NnPT=Wf-BkA7FiSUA=YRAgS1g_ssweWWLuA@mail.gmail.com>
X-ClientProxiedBy: SI6PR03CA0011.apcprd03.prod.outlook.com
 (2603:1096:4:285::7) To DM4PR11MB6020.namprd11.prod.outlook.com
 (2603:10b6:8:61::19)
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|DM4PR11MB5245:EE_
X-MS-Office365-Filtering-Correlation-Id: 32fbf157-cc5b-41e3-d688-08df5d06b2f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261022105027099003|261028144727099003|261026140227099003|261102123227099003|7136999003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: PvzAVXZHJuxMz9r1prgFaAg6OU4XA5tAmb/EIbOYtN3AWqcoiz+5XzNi3Oo2DIgJ+A58zfvhe/b/qiX7yG1E86lPPbYx/hvCPwE7WAjf2aWpOCpxgM2xjXwWJHqFIZW5F/lAFuYw/0sh50TghTTWxGaOzIVMKCrjRyld1zEdlHH8/rgy/FvAzUPo97OnNDAxEGDJ5OsCdm6JCkmTl4nUgyglEjae5RZ31gDmWT+1y1YFdTGUpV9ZOn1/W38QsnGhDoBf3dSQ6QDIwujpTq734FWzBLWxW6IVMs4ehthrN/bx7d7+azIRp4TaicDZg4WRV955JF+cA1BtONxlTIhTNzce//mjCaB+RCnmQu666SkmuQLxnqdiUkPSczmnpV/ymOxPRGnGqwtRV+QvkdBVfUaT/zkN74LJgD21Q4it+8Qf8xju7viEFrdeVGAztepK9HB73ej8C9T/MKPf67Ke3ruTpADnS6aLRxKvz5+ewzUCXJrXr7UYuCSXAQD2rG6biDY4sd90ygLdcRNhJN/JVaQqCCoTsrcQPvLiWH9suNU4JEsEuE794IVzOl2B/dzssPnIlQZ5qrZpdq8SBqxhtnwNc+Yx0DjKemr3mxP/TgWidEBMZyqF9GoVMFzJliqVpnTNt6Y1oAnfV5wnLgLtSCNnP4tLRCEFmlIl8hVMJKE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261102123227099003)(7136999003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q3hxM1RQd001aklYNktpNDhCS0J3MEYyRDVtUDNaMWlaQkoxdjA0RG9IK29p?=
 =?utf-8?B?T0JJR3dzRjh4UHgrV1dSTTV2RnFFaG1iSlE2cEhmMWM1NG5VMzdncW9ramdz?=
 =?utf-8?B?QXNib1c3WUFIczlLejA2VVltVVlSTE93bWZvK05uVWU4RUtkV1Y1ZHRXL2xV?=
 =?utf-8?B?WXYrVEMxcnpab2tZRW9HRGJTMnNoVFlIeWI2ZUFpMUZ3OFd6ejQ1SlRmT3Zi?=
 =?utf-8?B?UzRPOFRyMmlrLytBUHpaVkpWYkQ4am1oUmx4aDhxZEZOTXk4cXBJcTNURmtG?=
 =?utf-8?B?VlRIb0RuWmlkdEdhZlZla0MzN0tNN2tVQlRibmZ3UXJ6V1Vhek1rdEZrRlBM?=
 =?utf-8?B?MTk4ZUZURk5WeUJXSU5pNXdDM3VsRG1VWVB3Nlo1ekFxRmdxVTBJWFV3d29D?=
 =?utf-8?B?TUFNZUJDNXpGZmJqSyszaU5TTmpiK1M2V2NBK0FDVUlJMEpWdC8wZzEyZnNP?=
 =?utf-8?B?QWFydHdGaFhENVBFQVVBbkpCditWNWZJSFRWMGxyL21jU1kzeUxwYkk5cWVK?=
 =?utf-8?B?TGRlRzZZRzZ3T09sZ1dFcHh0K1QzdE5uZ0dnRVVMSDBaZVJyWUkyOHRsSlhD?=
 =?utf-8?B?STJ4R21LUmhKMHVoY2pMeVNEckJ0eTJxTkRhZ1NzRSthbks0WXdlSHBWSUpO?=
 =?utf-8?B?ekxReThvdzRpUjJCQVg0TlF2aUhSYmk1dVNORUZ0Y1d6MGZHdDVSWG15bWdC?=
 =?utf-8?B?dWNnMnBqc0k5Y2ZxZFFFUXc1SXh1ZlRWYUx0eFlYdEpIa2x6VUdyaXc1bGE2?=
 =?utf-8?B?NFJIbGQyTmtobmY3ZWptQTdPeHlwQkFTbkx6bjcvVWJrZktXY2NaUS9jS0tQ?=
 =?utf-8?B?RHJ6aFowUlZ5dWQ5bzNtWGtmVFN0VU1IWlByT0luN2J3VnVNeDBSV1dlenFT?=
 =?utf-8?B?OUwzRG1oZXlRbVZ3L0lWZTgyV1ZZVUJGZ3RlTFp3ZTd5UThmRzVTWk9wTWo2?=
 =?utf-8?B?RitCZUlUWm9TTzRiR1dvcTJQQzlDL1hReEd5S1k2L09IOTJKZnk2cko5ZFlt?=
 =?utf-8?B?K2RBRDduYUQ2NVZCUnpPMVF1eFlVRlk1ZmdZVE9PS1htcFdVVHdCRlNXdU85?=
 =?utf-8?B?RjQzL04xZG1mRmlzRDV5RXJsNC9IcXJKUWNWZ0QyNHA4aEZxK1dndU1nNFRY?=
 =?utf-8?B?UmJqR3pMMVZodmxjcFFFTFd5M3QwcDN1N08vN0FJVHE4bHoxM2dQRW1ieTdP?=
 =?utf-8?B?d2JQcUoveFBGQ0ZFbDJjRllmL1I0U1V3dXk0cWJNeEQybjJaU3J6SjVOY1c3?=
 =?utf-8?B?ajdLS3luOFRIdTFlNDd4NzdVM3dXNTlKanhqbEdwMkhTWUp6VlJ0REMwRTlm?=
 =?utf-8?B?MUNvWE12b1pXUmwwMlcwa0VtZXVEajhsbWZJMUZtM3NDK1BTZDh4c0hBdU4y?=
 =?utf-8?B?LzRkYzlyNGs5K1E4K1YzdG4ydkNWb2ZYNHlqSHZrYnVzYmdvUXdqcVNzUVpy?=
 =?utf-8?B?d0pDdEtvT0pUUm5HLzB4V2R0S04vNGlNMTJzSnN2blhSVHRIdEgyZXNxQjNo?=
 =?utf-8?B?OGIyMFVvRjY3RktCOFNZMmVqTUVsV0p2NkRxSHV0QWdsK1l2Y2dyY0xSbEFm?=
 =?utf-8?B?UVhoaXZxYnNzdXo1UUdXQ1ZMOG52TVNMK3kvdHdJNW9HQlo3OW1NMWNXQnM5?=
 =?utf-8?B?UHYzcll3ZDNzcXFBUnR2bERaMlNZU1ptc1gzWXEwSmNpZkdwd0VGNXg3NTVi?=
 =?utf-8?B?Qk11dEozbGxIK3JFWWlYS0tGNXZuOG8wTnpaVTVTblZiSzVWK3Z5VnhRTlg4?=
 =?utf-8?B?b3ZIWjh2dXAxUWYzeUppc2Z6VWpTUHBpVjlMOWtzTE1vZmViQWtuL29aMlBo?=
 =?utf-8?B?bE5PckdGWmE0V1dxUTNLbVJGdkFMZStaVTRjc1MxOUVBd0tmY2xEVDJ4TGY2?=
 =?utf-8?B?R1dVZlVQTEtqRmFsemhXbVUvTHlCU09iaWlvTGU2aWY5cktzaUh5Z1NBMklL?=
 =?utf-8?B?SE9kVGtuSHdZUTIzd0wvZ20zOUFmb21nTjB3M3k4cXl1N1hQRFZIUkxPZ0hF?=
 =?utf-8?B?WmttaDdCbEkyc21OczVFRWpzZWlVc0hqN1hlTzd3aUlBMUFXSnl4REtFNnlG?=
 =?utf-8?B?a0ZSZ1BpZjZHZk1TN3E0T2ZCRjQrd2xaZUFCUHpCRGJRVFVNdGZteDVtTzRm?=
 =?utf-8?B?eGs3eXNwQTIwYkhZendBaDBQejEvVkIxbnRocjZZakYxMU9wU2Jpdi92bGh5?=
 =?utf-8?B?UjNicU8wd0dQTktpdE9iZm1FcS9qV3VhVlhlaFhWZ2JCOWVoS1IyQVZiOWR0?=
 =?utf-8?B?MktWTWRwRUhwRmNhS0dlamc4L2dodkgydDRDZXFCL3ZIdGYxb2dlU0kzR0xh?=
 =?utf-8?B?RGVQY3k1QzFyYndxL1Y2Mmpna3o3YjRCeHJ1ZEV6Mmx4RkVNV0JjUT09?=
X-Exchange-RoutingPolicyChecked: dXqDXXjJMwfRslI2Yz061eqWvK1CEW0pmi0yc0cQEfsgMDwGY3f0AcRfr9uomeR4to17vJsGzkKLcndBtQ2D4xRqxQhYpXlOtBDGAPQwo0jGEvYcvQujn0CBc0I/Zrllnqh2YWEmWh+YesbJLIVELAdGDZrcsPkY96Igys0Y+Ukd9B7O1zVFEmEIrXiHrT7wN3r1CwuhwYcDoJqLjR/5dcOWjhfuFJVp4Az/pMXdzKtUxDEf8YeuV3RuU5rjjnKHpn/d7PqVlZfC69u6tphSJ1/IHcRRo1qH5boK6MsEPIwLKYGkfimbvVtFQN9O5Jtam69zAlF4yIjNGjFbmWTjcA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 32fbf157-cc5b-41e3-d688-08df5d06b2f5
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:59:06.7832
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NeSlXralkHu4BhQh6xoyo5NatTyIag0syfVSvZ/3RNgBMYhZWLOo87E7sucvgXbYn9QlMIZ9xmaxZzcfEmKeDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5245
X-OriginatorOrg: intel.com

On Fri, Dec 18, 2026 at 04:03:16AM +0100, Jirka Hladky wrote:
> Hi Chen Yu,
> 
> On Fri, Dec 11, 2026 at 6:18 PM Chen Yu <yu.c.chen@intel.com> wrote:
> >
> > This patch set is a series of fixes for the recently reported issue
> > with Cache-Aware Scheduling. It includes one active-thread calculation
> > fix and two memory-footprint fixes.
> >
> > 1. Fix the scan of active threads in task_cache_work() (patch 1).
> >
> >    This fix greatly reduces the run-to-run variance when the number of
> >    threads equals the number of CPUs in a LLC. Tested on an Intel server
> >    with multiple LLCs, hackbench -g 1 --threads --pipe -s 100 -f 20, run
> >    time normalized to the mean of the patched runs(the CoV has been
> >    reduced a lot):
> >
> >                   before                    after
> >      long run     0.96x - 9.35x (CoV 70%)   0.98x - 1.03x (CoV 3%)
> >      short run    1.00x - 1.54x (CoV 16%)   0.95x - 1.03x (CoV 3%)
> >
> > 2. Fix the footprint missing on exec reported by Jemmy Wong (patch 4).
> >
> > 3. Fix the footprint calculation issue reported by Jirka Hladky when
> >    running the NAS workload (patch 5 and patch 6).
> >
> > Patch 2 and patch 3 prepare the footprint for these fixes and for the
> > prctl-based Cache-Aware Scheduling: the footprint shared by all threads
> > of the process is made atomic, and it is written once per NUMA
> > placement to keep the contention low. Although the footprint becomes atomic,
> > it is not written often. A task updates it from task_numa_placement() only
> > after the NUMA scanner has finished a full sweep of the VMAs, so the write
> > rate is bounded by both the NUMA balancing scan interval and the sweep time.
> > Hackbench/redis tests on Intel servers with 4 LLCs per NUMA node show no
> > noticeable difference with/without atomic patch applied.
> >
> > The patch series is applied on top of sched/core, based on commit
> > 5be296f11133 ("sched/numa: Only pick a fair task as a swap partner").
> >
> > Thanks in advance for any comments, reviews, and testing of these patches.
> >
> > Chen Yu (2):
> >   sched/cache: Make the cache group footprint atomic
> >   sched/cache: Update the cache group footprint once per NUMA placement
> >
> > Hang Zhengyang (1):
> >   sched/cache: Update nr_running_avg before testing it in
> >     task_cache_work()
> >
> > Jemmy Wong (1):
> >   sched/cache: Remove the task's footprint from the old group on exec
> >
> > Tim Chen (2):
> >   sched/cache: Account hint faults to the footprint as they arrive
> >   sched/cache: Use the RSS as the footprint floor until the second NUMA
> >     sweep
> >
> >  include/linux/sched.h |  16 ++-
> >  kernel/sched/fair.c   | 252 ++++++++++++++++++++++++++++++++----------
> >  2 files changed, 210 insertions(+), 58 deletions(-)
> >
> >
> > base-commit: 5be296f11133622dccca142e3261bffe19db1603
> > --
> > 2.25.1
> >
> >
> 
> Tested on four x86 hosts (Xeon 8558 2S, Xeon 6740P 2S, Xeon 6960E+ 2S
> with Clearwater Forest E-cores, EPYC 9754 1S), comparing 7.4-rc6
> based kernels with and without the series, CAS on vs off on the same
> boot, 8 runs each. The NAS MG class C regressions with CAS on (up to
> 67% slower without the series) are gone on all four hosts. MG class D
> with 16 threads improves clearly; whether a small residual remains is
> not settled yet. Also tested on a POWER9 IC922 as a RHEL 9 backport
> together with Shrikanth's cacheinfo series. Details are in the 6/6
> thread.
> 
> Tested-by: Jirka Hladky <jhladky@redhat.com>
>

Thanks very much for the test.

Chenyu 
