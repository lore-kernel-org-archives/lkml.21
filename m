Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796133724;
	b=A4TRowedEHfJ2lkzMLIbbtR+VgtasEUfC4aUqm6vSo8pnlwXFRM+RxohPL1ir4nC06aD
	 IDAJzH6UwKOcF0ksoPE75aVKVZbTgfKkslONQndpQ8P8NppphauyIdw1ir+BEAoKHpjl8
	 6vYgcX7KreTLNwJCC/M2JizrICa1hZLoXhG+6R8WJacjeWyA3NkmkmeBqD6WuSuyzqoNO
	 TSGgeES8S2rBhG1dL1aFh98f+RG6a2DNjq5gtj+ZVe3jyakyiZiNGMP+d/JUrMd5NypX4
	 rvEC4G8WdN8K7kkF6tMLZQhEkrWGBvrMMPaYqryi5e72M2r5Q4RhSzHBl4RidjUaeWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133724;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=4IrjlSKy035LqOE4ysQ+F36eS869Ng/go5Ry3OAX7wY=;
	b=TCXAMLc02L7Hm/gUjkUYmMVbLxX5ijmk14TwMmZ8vGPATazk6ZTiU0zSLVTmhBkiLPqn
	 v/zj+uMbM/5X1Aw5zMEUw2mCA4TZJmDbpjQ1v5LPiSaH4oCMFumNBROuCmSYn0ZW9Uazd
	 WDHErb8FkDyqdOWX1ondJiY6KdqhPk64+E56nFNbv1SkTsTJdJQWtiSglspNSDSkKOwB/
	 da8lC2HFPEpeKCf3K4ql5ssUlS/2WpmmpL3xfNgxGtC8HKYaALxcXEn87+wID4RJYHBuj
	 2ZUXjks+hO+S+iXH8p/sDkUY6qA2LxmuY/LwzYR0MnUNkiEASJSYGAqGxU8179LPOHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="RLOhN3/6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B5A606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B5A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RLOhN3/6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796133723; x=1827669723;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=4IrjlSKy035LqOE4ysQ+F36eS869Ng/go5Ry3OAX7wY=;
  b=RLOhN3/6rtpIGJbrCJdoMOsNsvn8KRGNB35WAx1wuMrRcv34EIXhpDlJ
   X2L6rweQm6F4mCt5LwvcvVEPi014ovKpR+WR4ha0EHVcXRdaVKhoTACpx
   +yGIQIlr++36stNNF5Eo8I9ATTB5R4Gb5LtcGJWjc/TfyXyXZiCUG1AgO
   NLnHVlTcUqfIIg2YbK6LDbdfjzEnjCk65kIWz28lQO9Y0fNHlstWOIh/f
   xPQFTke9MEvmCBqyXluNp9ZLuln1eI5ntxdjt02NUD39GVPPeAD0PTA4R
   tvX2dw53VltjElzORbyiI4lP3qS8YEQ1E79oOzRd94qAa/ZT0YJ7BcWYb
   A==;
X-CSE-ConnectionGUID: cgYDA4TSSpK7CyMxy6iqTQ==
X-CSE-MsgGUID: 1rdrFsylQtGDS9Zg5JCtOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5079129"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5079129"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:02:02 -0800
X-CSE-ConnectionGUID: 3ZA400QzRqGILWquT1uhEg==
X-CSE-MsgGUID: Kk20vTXgQZeVE1MyTbJg2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13228748"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:01:59 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 06:01:58 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 06:01:58 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.56)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 06:01:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CJTXeSLzuOXuMBZ4zp++JYmXkNpED+GmyrsBvHFORPjQrhifphRBukyvefauelpxdaaSqFpgMMOGlanQxGkE1aY8kbFYKuRWyEpMgXd9pV29JBCLUMwKQtT5GNmobr6C98js/Ga4foEWoM4HfQCZTrlvg8sFXdTn+ZyvdDql3wjEbRo8dvOLovRUSvAOrzcU6cJ7+4kph2GcPE7mWB9kLQV+QyfeYqwRhTC07QBkOA9vkkXAEpCoWqcNFAzwfLkcAqlxHeLpFw7QbjpSkAlYVh0JAM2UMCszuiv1WHf+59Vazp3UXhu8X+fsljQ1OvRqvcPaZAqsFk73SIbTLW856A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4IrjlSKy035LqOE4ysQ+F36eS869Ng/go5Ry3OAX7wY=;
 b=w1EufSr+V3PqWU4UdwshMLbx0qaS5yFicmbU6knH/u8C+Lf4+luQkhhudW2YpUyHSv4Cq3WfpKTvYGrButLEg59Irdg1/R3R3J7T/hLvA3tSXjt7PagSfajg9BRmjZot6yaOUee5AYPmfLkBO9+4hvyZUhAKptC/d6bjMfHs7AssJdTVmCtKVeQjvvcmS/RQOk/DxFwJZk1elLtF0gRLU3nsOBq1lfBM6un+Patx/UzoIZPcK9mrC3A94AJc2F3Bpp2KOV14bIT/lrggqRUhuR62hf2RBYtRmCEl/UZ10yAf3YYzndJekUQBpVp1peF6EXnXVOd2h1KmjvQipJMqmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 14:01:49 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 14:01:48 +0000
Date: Tue, 1 Dec 2026 21:50:49 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Li kunyu <likunyu@open-hieco.net>
CC: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Andrea Righi <arighi@nvidia.com>, "Christian
 Loehle" <christian.loehle@arm.com>, James Buck <jbuck2005.linux@outlook.com>,
	Usama Arif <usama.arif@linux.dev>, Tim Chen <tim.c.chen@intel.com>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC
 system
Message-ID: <aw7QubdZIIhRu/cn@chenyu-dev>
References: <20261130081607.3814336-1-yu.c.chen@intel.com>
 <78925260-13fe-a4e8-4ca5-4112f8565969@open-hieco.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <78925260-13fe-a4e8-4ca5-4112f8565969@open-hieco.net>
X-ClientProxiedBy: SI6PR03CA0005.apcprd03.prod.outlook.com
 (2603:1096:4:285::21) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|DS7PR11MB5990:EE_
X-MS-Office365-Filtering-Correlation-Id: 890f3efd-28fb-4814-8099-08df4fb3a400
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|4143699003|18002099003|22082099003|11063799006|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: LiTULbS0d/rNso3653EX0bI5wmjDG8Aie8FxSos4h0NPIGhbDkkpzEN62/HLpSBA1RkVlnLTcPnqkaeAi+l69jEbIuG9BdHPkOLBkklWvrEJS+hOIKCPiVzgzriHiwX27JTJTRT/YYP56pjtY30rlBm2qVwnOxDTLCtemdWz/etUrGPA8SVYBb7UKj57VvAwSNAstKZYiA9nceoBnxoDaZP05NA1yTpe8pyJmDsS9u5r6JasVFV0KUUs0BI8NSs5hj6yYCf9uHqdwFtL0yOeneIHzQ/1fFUGH0TwjC0rmWgFEp9RcCtZ2VWJDbjOfzH4WrAMhO/GjCeZlvpz6dFaLsCgEFB1s3yqRJtcHmdvCV7Tv/S9vjR0YuV5GZkXdP8M0lnbj7JXjqGhRVsazLfrBt6VMjlN90vo5eejek6h43aeHGnwVfuGlduHHAeShh6QjMyLS/bKxnN1xu1W02JA67r8QHAbMIS/0czjZTzb124mPUHrssf1f9wDY1fKTTgTJI8QcvofdIkDj7sIz5ye5Ak2g7bde/Zkwa2m1RCAyxDwA+SF+6Po287A5Zb6p5n7HwhF44Jt0tgqxeHsoRbLDwHZJDsJJzVmdUVafLNhp6Aik7pUh4xXLfjB3HhPLO8X
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(4143699003)(18002099003)(22082099003)(11063799006)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?71nmGm7K4HLk5x2Mjgj6LGmmLWhuwWP3d51lJCnX3bUXlpWOxUap0qfbLTYz?=
 =?us-ascii?Q?sgB76IwN2Ceo0si/W0cvsTi6nNh+9kluGx3TanjmXvnFRWrVeeyvs3XzH7GA?=
 =?us-ascii?Q?qt4fEluyAzyVeSvdbN3WNHmPs1RTQwnJYBUY0L0Qik+Tp0yBsgBRmDkKDk3c?=
 =?us-ascii?Q?d+vvJ00D+lbPUGm8luDUZCPX6Nc386C+iFm5Cv7v0yFFUrxn/yhEERE2Cu4K?=
 =?us-ascii?Q?2Gsfe1cW67ze+98XANQZbMkfpluQFO9YPK4Z1oabfBHfJ9WIdl7LXpOfRzPR?=
 =?us-ascii?Q?SVBuREraI5FLdqNF9rqcfILGLEdhbXlmqE2wmkRp5RYzK/KVfRIxBKomh4DY?=
 =?us-ascii?Q?dtKt3Gmna93NJT0IW6+2yp6unsX8jBv3qtUSe7+Vwt5SuW1/q5Bqwv5NMq65?=
 =?us-ascii?Q?pTTFu6vG+HY/R5B/PxPRTGL/BJoazYb/D2D54jqCQYQyJXyMAl1dKZWFOT+s?=
 =?us-ascii?Q?uLDuhFWiTAoC+SfIzz8cp13/i4ssy+8NOVMFp45WbQxnLNPm7JSdXgw0uSRt?=
 =?us-ascii?Q?b6rbDBjzyeQpwA40yvcOnwpaCM9VnZKWr6CgJLod2o/NxW0AoTS0+mDwj6Ef?=
 =?us-ascii?Q?xbdMSlwDMeHltehcV+6zdO4HWCODb/865z8FiOjP9QPs66MpAPelBcrbfV5+?=
 =?us-ascii?Q?CSdifPhGww7lsgs8ZPaMEYKe+ztJeg3NY3XBcDcgNR2GLOL0suIe9a+zYWfj?=
 =?us-ascii?Q?JXX/gVH2FqzMmP5Cbv9lRisqBBV5oXTn79DDpMO0JXOH+i6ySQu3F9OVDgkl?=
 =?us-ascii?Q?voxUc+0isiUb2zZLHV+zrTbJhwiSEXGrw6hiAtfDxRppEkZPaoSRvZqiMHdy?=
 =?us-ascii?Q?+UDVbbxKQ3M38s+Ah/sf3p2TxkqmrPx+Y398AkG03ismlkiQhjwDNVyf6zAV?=
 =?us-ascii?Q?iRhDEo021srJ/ZEi+Imp/mt9NjKVP3sUPuC9cmf8RYHuR52IufyXxMp3nKT9?=
 =?us-ascii?Q?c4oRpeko+M7HurW3e9VimPXrRFqzo4IqpACAau3NM7exh663fJMOqYBh/mHq?=
 =?us-ascii?Q?aEN45qH8NfR8Z4FDQBoh+BJlvWLSMtKhRGtzwtO1/Cow7mldM9VgPTwnQCfN?=
 =?us-ascii?Q?q72zAa+8EJHEbsGZ6WklhM89VQsgKydbXipvGAnlbTqWOfrIsJ+5K/vKPrYC?=
 =?us-ascii?Q?yofAhwQ2283ROwkcNL2jbkxJ06YOW6lEpKVNWj+N/Rqwf7qy2sfXtizwvkcz?=
 =?us-ascii?Q?7RwwYxNu2fVk7RWDnMoG4z7bdi8c+kcFvfFRPyiiG4qVsnT8rRjKwHevNo3S?=
 =?us-ascii?Q?zoaUuCfLaAw6+JjYV+H+IWUqofdY8pWCgrnTU8xRsQ+4k7x3YJo2hM3jTEiF?=
 =?us-ascii?Q?2uVeITmNuSPXyEa17I8PTOA0pQ63PVBtCYrr7obGJt+bGxNKKXG9Mq0csG8p?=
 =?us-ascii?Q?AWSZG5uxKdhWF1OxjgrPl61UyHmBSZ8fJIdC3BpgeP8/TlYo8QXPZSns19u9?=
 =?us-ascii?Q?tyk6jjNd7DVUvf8/5S87adepdsrYAExvBfyjDFMTRVyYLeX+8jo6Yf+xI+HX?=
 =?us-ascii?Q?HuDuGA7PqlK7K4vD2RVZQ+nxLLHGUV4Axa5io2VtIETRg+JE9X2LZSWR7phG?=
 =?us-ascii?Q?AisWKN4LSGKxS5gOzt+z8LDqX4y4a5wyFUELKnPanLukrujpGazYxTSQsSdm?=
 =?us-ascii?Q?mpKCD2KrG8qQng5agWnkggGAoMRwzAr1XhjjR0mYYnQ6tWuhqrdnSi7M4F5S?=
 =?us-ascii?Q?Mz1srQwzSHVaVzuiNvphIXu5S5KP+AJjgyk/9WsNRxsQzyCCw5Wyy7ewyY8l?=
 =?us-ascii?Q?IOhb26Qg5g=3D=3D?=
X-Exchange-RoutingPolicyChecked: ALs53O6tqW/SLZDBxFhf/kmJgCOibDaGlliYEOB5IKHkMI6vOc4n11VhrEJmGsQ9ZIDzuPf+XASpudIr3ZuPBzzen14hg4h8YNs4ND1nbpKT71QLRWOpNSi/K9oFj+BsRzweP6RG2wepMjRnIyW95HAT9orpXTwdUX0ki41IvDvBNpcJPrtBwQhibsZyr8DCJVWqxS98D3tNT8iH+Bq32hXEUd/w0EHGDfDRvC+/0pHEQl57FTS+JyTkerwThhZlzFuV6di86Mi89IeKyTh73ypEL2hMbY36RbFWhGbgCqy8rSZdNmJNJlqyde1IexQaL1338BJL2S7tjKrm1xlg0g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 890f3efd-28fb-4814-8099-08df4fb3a400
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:01:48.5582
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0CloaedKK1aRxdni6lJkGcyE5Wv45brzn4WF/q8FDlTDgwXVfsKQl9y960PvnEJuoQY3mACobCL2WIBC3rzWAg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB5990
X-OriginatorOrg: intel.com

On Tue, Dec 01, 2026 at 04:29:43PM +0800, Li kunyu wrote:
> Hi Chen Yu,
> 
> On 2026/11/30 16:16, Chen Yu wrote:
> > It was reported that scanning more CPUs on a system with a small LLC
> > benefits the workload more than limiting the scan depth, because
> > scanning more CPUs does not cost much and work conservation is
> > preferred. After commit 61ea17a63719 ("sched/fair: Add SIS_UTIL support
> > to select_idle_capacity()"), James reported that one CPU-bound
> > multi-threaded work on his big.LITTLE arm64 board Orange Pi 6 was
> > impacted a little bit.
> > 
> > Expand the scan depth so that systems with fewer than 32 CPUs per LLC
> > behave like a 32-CPU system. This way, the scan number can be scaled up
> > for such small systems.
> > 
> > The effect is as below:
> > nr_idle_scan before -> after the patch
> > (LLC = 8, 12 and 16 CPUs for example)
> > Cell format: util_sum : nr_scan before -> after
> > Util% = util_sum / (llc_weight * 1024)
> > 
> >   Util% | LLC=8            | LLC=12           | LLC=16
> >   ------+------------------+------------------+------------------
> >    10%  |   819 :  7 ->  8 |  1228 : 11 -> 12 |  1638 : 15 -> 16
> >    20%  |  1638 :  7 ->  8 |  2457 : 11 -> 12 |  3276 : 15 -> 16
> >    30%  |  2457 :  7 ->  8 |  3686 : 10 -> 12 |  4915 : 14 -> 16
> >    40%  |  3276 :  6 ->  8 |  4915 :  9 -> 12 |  6553 : 12 -> 16
> >    50%  |  4096 :  5 ->  8 |  6144 :  7 -> 12 |  8192 : 10 -> 16
> >    55%  |  4505 :  4 ->  8 |  6758 :  7 -> 12 |  9011 :  9 -> 16
> >    60%  |  4915 :  4 ->  8 |  7372 :  6 -> 12 |  9830 :  8 -> 16
> >    65%  |  5324 :  3 ->  8 |  7987 :  5 -> 12 | 10649 :  6 -> 13
> >    70%  |  5734 :  2 ->  8 |  8601 :  3 -> 10 | 11468 :  5 -> 10
> >    75%  |  6144 :  1 ->  7 |  9216 :  2 ->  7 | 12288 :  3 ->  7
> >    80%  |  6553 :  1 ->  4 |  9830 :  1 ->  4 | 13107 :  2 ->  4
> >    82%  |  6717 :  0 ->  2 | 10076 :  0 ->  2 | 13434 :  1 ->  2
> >    84%  |  6881 :  0 ->  1 | 10321 :  0 ->  1 | 13762 :  0 ->  1
> >    85%  |  6963 :  0 ->  0 | 10444 :  0 ->  0 | 13926 :  0 ->  0
> >    86%  |  7045 :  0 ->  0 | 10567 :  0 ->  0 | 14090 :  0 ->  0
> > 
> > With this change, the regression was gone on Orange Pi 6 and Radxa O6.
> > However, this change can not deal with the performance regression on
> > Usama's 72-CPU NVIDIA Grace arm64 server. More investigation needs to
> > be carried out for the large asymmetric CPU system [1], considering the
> > number of idle CPUs besides the utilization in SIS_UTIL, e.g.
> > 
> > Since Intel servers usually have >= 32 CPUs per LLC, this change does
> > not impact Intel servers much. AMD servers have 16 CPUs per CCX, testing
> > on AMD Milan showed no significant difference on redis/mysql, and a slight
> > improvement on hackbench/schbench:
> > 
> >   =========================================
> >   hackbench threads+pipe
> >     num_runs:      5
> >     host:          AMD-Milan
> >     kernel:        7.4.0-rc4-sis-patched+
> >   =========================================
> >   G   FD  | baseline s/se% | patched s/se%  | SPEEDUP | RESULT
> >   ------------------------------------------------------------------
> >   1   1   |   6.352/ 7.57% |   5.680/ 5.74% |   1.12x | noise
> >   1   2   |   6.225/ 8.75% |   5.624/ 7.27% |   1.11x | noise
> >   1   4   |   8.834/10.23% |   8.799/10.24% |   1.00x | noise
> >   1   8   |   4.833/ 1.70% |   5.060/ 1.72% |   0.96x | noise
> >   1   16  |   5.471/ 1.61% |   5.551/ 0.60% |   0.99x | noise
> >   1   20  |   5.220/ 1.17% |   5.298/ 0.82% |   0.99x | noise
> >   2   1   |   5.558/ 6.23% |   6.114/ 8.63% |   0.91x | noise
> >   2   2   |   8.056/10.44% |   8.029/12.53% |   1.00x | noise
> >   2   4   |   5.292/ 1.26% |   5.152/ 1.89% |   1.03x | noise
> >   2   8   |   5.493/ 2.15% |   5.403/ 3.38% |   1.02x | noise
> >   2   16  |   5.557/ 1.68% |   5.407/ 0.88% |   1.03x | noise
> >   2   20  |   5.224/ 0.68% |   5.341/ 1.19% |   0.98x | noise
> >   4   1   |   6.047/ 2.89% |   5.797/ 4.41% |   1.04x | noise
> >   4   2   |   5.597/ 2.19% |   5.791/ 1.77% |   0.97x | noise
> >   4   4   |   5.397/ 1.62% |   5.501/ 1.18% |   0.98x | noise
> >   4   8   |   5.468/ 2.67% |   5.155/ 0.95% |   1.06x | IMPROVED
> >   4   16  |   5.989/ 3.31% |   5.507/ 1.36% |   1.09x | IMPROVED
> >   4   20  |   5.267/ 0.79% |   5.101/ 0.60% |   1.03x | IMPROVED
> >   8   1   |   5.322/ 3.12% |   5.273/ 1.96% |   1.01x | noise
> >   8   2   |   5.531/ 2.38% |   5.367/ 1.64% |   1.03x | noise
> >   8   4   |   5.672/ 0.70% |   5.814/ 2.60% |   0.98x | noise
> >   8   8   |   5.037/ 0.93% |   5.100/ 0.97% |   0.99x | noise
> >   8   16  |   5.455/ 0.45% |   5.290/ 0.39% |   1.03x | IMPROVED
> >   8   20  |   5.388/ 0.36% |   5.285/ 0.18% |   1.02x | IMPROVED
> >   16  1   |   5.519/ 2.49% |   5.296/ 2.10% |   1.04x | noise
> >   16  2   |   5.398/ 0.77% |   5.503/ 3.05% |   0.98x | noise
> >   16  4   |   5.274/ 1.72% |   5.363/ 1.72% |   0.98x | noise
> >   16  8   |   5.416/ 0.37% |   5.185/ 0.20% |   1.04x | IMPROVED
> >   16  16  |   5.596/ 0.41% |   5.337/ 0.24% |   1.05x | IMPROVED
> >   16  20  |   5.292/ 0.88% |   5.076/ 0.55% |   1.04x | IMPROVED
> > 
> >   redis (redis-benchmark -t set)
> >   =========================================
> >   THR | baseline rps/se% | patched rps/se% | SPEEDUP | p99 ms b/p  | RESULT
> >   -----------------------------------------------------------------------
> >   4   |  1492165/ 0.76% |  1480823/ 0.00% |  0.992x | 0.541 0.546 | noise
> >   8   |  1665556/ 0.01% |  1665501/ 0.00% |  1.000x | 0.490 0.489 | noise
> >   16  |   984279/ 0.60% |   974545/ 0.00% |  0.990x | 1.124 1.109 | noise
> >   32  |   887091/ 0.01% |   883212/ 0.44% |  0.996x | 1.713 1.721 | noise
> > 
> >   mysql
> >   =========================================
> >   THR  | baseline tps/se% | patched tps/se% | SPEEDUP | p95 ms b/p | RESULT
> >   -----------------------------------------------------------------------
> >   8    |   151897/ 0.76% |   152428/ 0.54% |  1.003x | 0.07 0.08 | noise
> >   16   |   294014/ 0.59% |   296699/ 0.28% |  1.009x | 0.07 0.07 | noise
> >   32   |   386817/ 2.18% |   377835/ 0.31% |  0.977x | 0.09 0.09 | noise
> >   64   |   560950/16.97% |   481494/ 5.68% |  0.858x | 0.19 0.23 | noise
> >   128  |   752079/ 4.92% |   729685/ 3.89% |  0.970x | 0.36 0.38 | noise
> >   256  |   772771/ 0.62% |   771630/ 0.21% |  0.999x | 0.79 0.78 | noise
> > 
> >   schbench
> >   =========================================
> >   T   WRK  METRIC   | baseline/se%   | patched/se%    | SPEEDUP | RESULT
> >   -----------------------------------------------------------------------
> >   2   8    rps      |  1683.8/ 0.04% |  1681.3/ 0.10% |  0.999x | noise
> >   2   8    wake_p99 |    10.2/ 1.96% |     9.8/ 3.82% |  1.041x | noise
> >   2   8    req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
> >   4   16   rps      |  3369.0/ 0.03% |  3353.9/ 0.44% |  0.996x | noise
> >   4   16   wake_p99 |    10.0/ 0.00% |    10.0/ 0.00% |  1.000x | noise
> >   4   16   req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
> >   8   32   rps      |  6724.6/ 0.04% |  6722.0/ 0.16% |  1.000x | noise
> >   8   32   wake_p99 |     9.8/ 2.04% |    10.0/ 0.00% |  0.980x | noise
> >   8   32   req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
> >   16  64   rps      | 10933.0/ 4.10% | 11179.8/ 1.80% |  1.023x | noise
> >   16  64   wake_p99 |    12.0/ 0.00% |    12.0/ 0.00% |  1.000x | noise
> >   16  64   req_p99  | 10051.2/ 0.13% | 10051.2/ 0.08% |  1.000x | noise
> >   24  96   rps      | 12970.1/ 0.22% | 12971.0/ 0.48% |  1.000x | noise
> >   24  96   wake_p99 |    13.4/ 3.81% |    12.4/ 1.98% |  1.081x | noise
> >   24  96   req_p99  | 10179.2/ 0.21% | 10185.6/ 0.21% |  0.999x | noise
> >   32  128  rps      | 12613.1/ 0.09% | 12667.2/ 0.11% |  1.004x | IMPROVED
> >   32  128  wake_p99 |    37.2/ 3.55% |    34.2/ 1.43% |  1.088x | IMPROVED
> >   32  128  req_p99  | 10467.2/ 0.59% | 10358.4/ 0.06% |  1.011x | noise
> > 
> > Link: https://lore.kernel.org/all/20261113153157.2495664-1-usama.arif@linux.dev/ #1
> > 
> > Fixes: 61ea17a63719 ("sched/fair: Add SIS_UTIL support to select_idle_capacity()")
> > Reported-by: James Buck <jbuck2005.linux@outlook.com>
> > Closes: https://lore.kernel.org/lkml/CY5P221MB09262B7D6A68954CC1B3199FBD442@CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM/
> > Signed-off-by: Chen Yu <yu.c.chen@intel.com>
> > Tested-by: James Buck <jbuck2005.linux@outlook.com>
> > Tested-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Tested-by: Christian Loehle <christian.loehle@arm.com>
> > Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Reviewed-by: Christian Loehle <christian.loehle@arm.com>
> > ---
> >  kernel/sched/fair.c | 11 +++++++++--
> >  1 file changed, 9 insertions(+), 2 deletions(-)
> > 
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index da0d9e19c457..15ddfce49cb7 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -12936,9 +12936,16 @@ static void update_idle_cpu_scan(struct lb_env *env,
> >  	tmp = min_t(long, tmp, SCHED_CAPACITY_SCALE);
> >  	y = SCHED_CAPACITY_SCALE - tmp;
> >  
> > -	/* equation [2] */
> > -	y *= llc_weight;
> > +	/*
> > +	 * equation [2]
> > +	 * Scanning a small LLC is cheap, work conservation is
> > +	 * preferred over limiting the scan depth. Treat a small
> > +	 * LLC as if it had 32 CPUs, then the number of CPUs suggested
> > +	 * by SIS_UTIL is scaled up for small LLCs.
> > +	 */
> > +	y *= max(llc_weight, 32);
> >  	do_div(y, SCHED_CAPACITY_SCALE);
> > +	y = min_t(u64, y, llc_weight);
> >  	if ((int)y != sd_share->nr_idle_scan)
> >  		WRITE_ONCE(sd_share->nr_idle_scan, (int)y);
> >  }
> > 
> 
> I conducted a comparative evaluation of this patch on a server equipped with a
> Hygon 7447v CPU (Model 7, 384 logical cores). Apart from a significant
> regression in hackbench, performance in the other benchmarks was quite good.
> 
> Tested-by: Li kunyu <likunyu@open-hieco.net>
>

Thanks very much for testing! Regarding the hackbench regression, may I
know how many CPUs there are in one LLC? This seems to be a trade-off,
considering that other benchmarks benefit from the work conservation
on your system.

thanks,
Chenyu
 
> The test data is provided below:
> 
> hackbench
> =========================================
> G	baseline s/se%	patched s/se%	SPEEDUP	pct	RESULT
> 1	0.1824 / 6.76%	0.1966 / 11.27%	0.93x	+7.79%	noise
> 2	0.2688 / 5.00%	0.3172 / 5.08%	0.85x	+18.01%	DEGRADED
> 4	0.3562 / 6.04%	0.3952 / 4.39%	0.90x	+10.95%	DEGRADED
> 8	0.5348 / 5.42%	0.5964 / 3.94%	0.90x	+11.52%	DEGRADED
> 16	0.8840 / 3.21%	0.8822 / 1.35%	1.00x	-0.20%	noise
> 32	1.3798 / 2.09%	1.4794 / 1.80%	0.93x	+7.22%	DEGRADED
> 64	2.4938 / 0.40%	2.4184 / 0.90%	1.03x	-3.02%	IMPROVED
> 128	4.4218 / 3.06%	4.3896 / 2.38%	1.01x	-0.73%	noise
> 
> 
> schbench (99th)
> =========================================
> t	baseline/se%	patched/se%	SPEEDUP	 pct    RESULT
> 1	14.2 / 1.41%	11.0 / 13.79%	1.29x	-22.54%	IMPROVED
> 2	16.0 / 3.95%	16.8 / 3.47%	0.95x	+5.00%	noise
> 4	21.0 / 3.69%	19.0 / 9.70%	1.11x	-9.52%	noise
> 8	34.8 / 1.08%	33.4 / 1.53%	1.04x	-4.02%	noise
> 16	53.2 / 1.25%	52.2 / 2.74%	1.02x	-1.88%	noise
> 32	93.2 / 1.81%	81.0 / 2.17%	1.15x	-13.09%	IMPROVED
> 64	207.4 / 2.44%	214.2 / 1.92%	0.97x	+3.28%	noise
> 128	4497.6 / 1.48%	4007.2 / 2.19%	1.12x	-10.90%	IMPROVED
> 256	7848.0 / 1.67%	7918.4 / 1.12%	0.99x	+0.90%	noise
> 512	11299.2 / 0.44%	11344.0 / 0.84%	1.00x	+0.40%	noise
> 
> 
> stream-10
> =========================================
> Kernel	baseline MB/s / se%	patched MB/s / se%	SPEEDUP	pct	RESULT
> Copy	133432.18 / 1.76%	137247.15 / 3.29%	1.03x	+2.86%	noise
> Scale	131576.94 / 2.61%	125294.50 / 3.59%	0.95x	-4.77%	noise
> Add	157540.70 / 5.08%	149773.15 / 4.37%	0.95x	-4.93%	noise
> Triad	155698.92 / 4.72%	147405.78 / 8.53%	0.95x	-5.33%	noise
> 
> 
> stream-100
> =========================================
> Kernel	baseline MB/s / se%	patched MB/s / se%	SPEEDUP	pct	RESULT
> Copy	151162.38 / 12.03%	197024.76 / 7.21%	1.30x	+30.34%	IMPROVED
> Scale	150290.76 / 8.18%	178628.56 / 4.43%	1.19x	+18.86%	IMPROVED
> Add	162542.60 / 5.32%	163776.48 / 6.06%	1.01x	+0.76%	noise
> Triad	166483.52 / 4.37%	162575.52 / 6.89%	0.98x	-2.35%	noise
> 
> 
> unixbench
> =========================================
> cpu     base      patch         pct      RESULT
> 1	1780.2	  1807.2	+1.52%   noise
> 384	118601.8  116258.1	-1.98%   noise
> 
> -- 
> thanks,
> kunyu
