Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796732332;
	b=xuVXaa/INTByKRpZ4NglTJ35xTwIh8QiLYyRjpcIDC9fmeiSADJgxOYAjGdZwmyjweaL
	 wRcuwaR5lQ/rI0Wk/11PrMvRfSlAJv9CrqaHPm1wIJPQChykJWYybA9IfZhzgG6I8Oksc
	 KUpreYjV6S0YUHgdFyMFlPb9F5VwPE6bIdGrhT63HOHcAEGZESIDMV7Ukz/D3gWd79tQl
	 r4rNtixaeLAiIvyG8aU58q9anXbq0JRW+eAg/70hioBNI09BW33+EhBZ77TdhR0w2sjAb
	 VRoGXS1VWJeGoWqeo0kvqtTLiH0mW3tdMtKca8PzjMf0xV8QOYky1XZMaBIGSdHqiPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732332;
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
	bh=mAizqAclZomDhcH8Lxo0gOH6Q6Z68ZgbYPtAuZZzhAU=;
	b=H2VZXPqg5osoem3y7uhhw+g045fta4Iud+jtTdIznckhlokFm1y2sGlGF3H25BlXuJsi
	 cgBDQIHvkRRvM7y3N74Ley7gg/6zr7pFsL19bZgxkRVMk7868Bowk06wjHkTobiR1xOuk
	 HCFOSeNWiA2DHrZv/MLqBXaH7ZKSMPZIqZ+pbzUKCxYsC9K5egyLqHncmEi+Dwm1ovXVd
	 YOI+PSHgZKGLCrIOl9OtG4Zf/48yabif0KEpD3CSEUf+uhdkJPnglGHvRh3skfD4s3pqA
	 8i04EPFc4wN0EhfNMtf5e30wmKvz1KkB5Pmu/LgxZ837PCw8WWXMkMBzO1V5oZjmR7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mjmRVOUN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4BA606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mjmRVOUN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796732332; x=1828268332;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=mAizqAclZomDhcH8Lxo0gOH6Q6Z68ZgbYPtAuZZzhAU=;
  b=mjmRVOUNC8tMMw8WEC7nAb64JVYbxSvunO+83jFNgHhBzgbxA8ryxFp0
   ohi/Hl8m26rhbo2mhm+Kn48dr4Sv+7LNaiVZHG9u7nu2Bxso3g5RVLVzH
   e2oOWd66St3YfNgnmwfDeZ5TbaExi3PsPkWPRtUKSTCh8qPwiF1z2vEDo
   YPkpTOuc7fKIZK77m4OXRyLORWb9+tlXb+YTD7+5J5JGao/ZVVvEggTOY
   MEOs14WUZu9d/wRfhzth9H78MqvKEfxKkq/UhTltmSVCpp2g2blUIrcwt
   qYqSAUceHKJYeOgNTkG19CPaFWz/zPFqLJZmy/YpOePCqYt814YrcoBVX
   Q==;
X-CSE-ConnectionGUID: zygvo+9lTQ6ybJSh2D/xCw==
X-CSE-MsgGUID: B/oUTI5lRoC5pQNITu67Og==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5597914"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5597914"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 04:18:51 -0800
X-CSE-ConnectionGUID: hevdYkaXQFKlkOsCDyNpmA==
X-CSE-MsgGUID: B8p4ViCsTOKFSG6OV619ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15100848"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 04:18:51 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:18:49 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 04:18:49 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.42) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:18:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z9NI7LZzMOoAV+N8c9F2xDBQke5+HUlr6s/8d2aQgsjGe5jY9nvH76e8tCylGywsGZNb2oxnHxFIjznWai9dJcs2n7iEQDksLgtH6rUICaWa2sep0K4MS85Ulz2wo5+tUtlBz/818YHFsxMgjk1BelFhiAeywvZ4WEdncPuoE8/3WrZzQomRRWeCMsC5w7USlPWHoZOf1z9Pp1dxns43NsMk7mTn+8u3Djuvu4r0nK0cbkJahOyzIbZvCNfkIYG/DhYBAT94I1NvXq0T/cD2XHDykNDD0XVPKTHd46xdkRSiz5t/aIPlqiAiQQs0k46/R46hmwPnH2JzSnnQWf45Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mAizqAclZomDhcH8Lxo0gOH6Q6Z68ZgbYPtAuZZzhAU=;
 b=orMacjDZlnW6sCMuJADx6Tali59c57GrQh05QAKr83pYIO89YF07d6eCUvGsLJdw4xk6cYxPkcOMKhlsMKmUNS5gBr9VzsCTgiqOu2ChnC4YLshJRkJ6ODceRvRkUEYrBmCCeClehmWdNFhbFeVYheGQ4L6kYYknLgpTU0i8N4pUR8JGcbNjRRcFRcEUxFl8//uJ5Jlc7vTUBCrWrEgOaqlNLdV597cVamaBVIKrwTc5VQ57GyR9HZfhSt6VIWM9SkHSpnl2+/qnQ/Dg5xFc7enGKFi9NrJnpmZEjP+YehPxSldRPfpkhm5AzxuhZ7uaKSbwDpxNCVG51Go4eK6dNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 DSWPR11MB9871.namprd11.prod.outlook.com (2603:10b6:8:4e2::15) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Tue, 8 Dec 2026 12:18:42 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:18:42 +0000
Date: Tue, 8 Dec 2026 20:07:44 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Tim Chen <tim.c.chen@linux.intel.com>
CC: Hang Zhengyang <hang.zhengyang1010@gmail.com>, Peter Zijlstra
	<peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Juri Lelli
	<juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
	<rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
	<mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak
	<kprateek.nayak@amd.com>, Chen Yu <chen.yu@linux.dev>, Luo Gengkun
	<luogengkun2@huawei.com>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/cache: Update nr_running_avg before testing it in
 task_cache_work()
Message-ID: <axfzEOxnMAQkTdNs@chenyu-dev>
References: <20261203073737.2470074-1-hang.zhengyang1010@gmail.com>
 <49399d692c29849e7ebbd6f7ad62b2998a3d1ce1.camel@linux.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <49399d692c29849e7ebbd6f7ad62b2998a3d1ce1.camel@linux.intel.com>
X-ClientProxiedBy: SG2PR02CA0131.apcprd02.prod.outlook.com
 (2603:1096:4:188::6) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|DSWPR11MB9871:EE_
X-MS-Office365-Filtering-Correlation-Id: fbca6ab5-142a-4a4a-22dc-08df5525658f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|10067099003|261022105027099003|56012099006|261102123227099003|261009223027099003|261021123027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261021121427099003|22082099003|18002099003|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: /DJYszzDEGdPRIHII9TnsTnuCIFSgfDMStH2MHHrc6jOk5SIYPvH815/vXiyj0S3kjbJi/ZjcKNeETTBDVFuVf3gHYHMqp+zsT+lIUSyrivdA28I6Ds2leJhCDN28QjCFifEgJH03wFBm9dwt5B4pybKX3UakUdWUC4m3XH410kcI4oecFCSZhuJfTAI5Xx2xXbUysiYzKabLoNZ0P7hE768x2Ya697s7GfKJYnw3wpU0jf/IO8qwLTIzCabaeuMqdshA3Guk7sC3h0EimwiowHd1lng1aFMpHiAw4TVSppb9n0qpATbkqtmlz2b+IPhIacce/W9ECuK1Y24Z/fhdwadUD5DOKdbSFYLrbWpO8mJN4ziY5e3lePtF6gD2NHQ2YTlMyElCUwR2+gKqoyHj/C0DHQ9krw64V0DSNBLmzl7LGs2zTJBV9mUZwI/CEaV5zQiCl3jEIgsfrne0Ld6LREymobciERlbOemjQQQBdJq9M2EfjTk1WDTiAuxVlMgwTWiuh26c/IsfeebKlgK9SuEwMPYMS/6rkGUKxLjhiACIXhL0shGMHgoo/3vDoUsvLZRNg+nzyhX2gDaZTiyicSrXLy6/OItIV0bxPCfz+Tajh3Vsqp2hwlnuPHwpvB97GJpTnPDJuHLQJd7o6IfhGXG/eF01AJkvzQxUTkGnJ0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(10067099003)(261022105027099003)(56012099006)(261102123227099003)(261009223027099003)(261021123027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021121427099003)(22082099003)(18002099003)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XaTzYlGT9JujAS9XSZ/bCtwv7gqU7OIqj0ud1aVrM5UslqXTM6pQP0QfpCSm?=
 =?us-ascii?Q?BfempUIKv7RkZLbCBiBfzMXSAz727VXcZmBxIX0mT8orDNyxIpVbhy+loXCj?=
 =?us-ascii?Q?ts0uG2kmqkCYP5qo/2gNeZQqnvsaj2PDVB/O7E+RzC5cpPkoba+nEY4y9zSS?=
 =?us-ascii?Q?9KIHEh2TgQutPlPa1G+gAECrVjF6Gi4v/ajeOtnJwokg8HWyyQiuuoBAL0/p?=
 =?us-ascii?Q?mXIS7y5vcqQn0S8WqBUgbOueOSAgxgtaDBFhSHENkgOIcPTO3hcLbFYENYOx?=
 =?us-ascii?Q?o0pO14wB26fHwI5sQ0RBNASgOUnpjEnovoNTCOrMKkdrA03toGJTvs9ztRJu?=
 =?us-ascii?Q?P5dJN0QMEACPoh1h6KCWBaoswGP6Lc6VcUCuVMj4FRFN5mYIzmApeAGngzTY?=
 =?us-ascii?Q?YbebT8G0CA+6NccbgtNh9TDP4AL9bNkqqQrEyp7jsEQ+3I52VcrEBHUxVzyS?=
 =?us-ascii?Q?nabW7uDQ1wRSYU9BIysAXuBJJUJPRJQ2v4JKK7bGfAj4XIoga2S16dO7JjfD?=
 =?us-ascii?Q?7nk7JTJMMljZXCGlpr4SUruSWSu0Q2v5tL3kk1T+k6I4wtKwR9071xeOtrm6?=
 =?us-ascii?Q?xXxJfrMcdkr/ciViSUXaj+WUUc6EDHKcPQlst/jCvsqeS7nrQ6imqgzAkYzs?=
 =?us-ascii?Q?dESK/wdq+FajUH3CZyYTdcu06IaXBv/27GQRgK494K2jsIl0MWJtnHVd6ZUO?=
 =?us-ascii?Q?KWa/n9SYzXQr5kdS0ihQrbWOEX/r6BXISVSBF4FVDyNwPYLcf2wkIlAA8ric?=
 =?us-ascii?Q?wSg5/F1IjM9zlyg41N87qcP80laQUfoIsYFftoG8DQAPWyEorL5dAmHl6AgF?=
 =?us-ascii?Q?Q7Bpb39LDRJ2LQXpIuJKhzjIW4wgqjqIk0w3NYXlKeK41cfbQqGzJoD3nGl4?=
 =?us-ascii?Q?l0shthj8K1r1rcL0y0xLMgtV2dDJn25odXnsRfVwxLrRO6bsL3jYMfm8W9Yq?=
 =?us-ascii?Q?9NKdwucHj9Cyp26IDAZATauEj8IaCeeGITL6BOBHqJYVNZAkimTiBwElQvdh?=
 =?us-ascii?Q?QkXv5Ozny5zeewfM/bp5S/REBAT8n4Y0wTFiSkFwxZ4B8sVMAYgcQkGK4w9S?=
 =?us-ascii?Q?R10amP4cyeLJgcsQyAAwp5nwlOP+73jv6qrOCEe09kDDdKNVE6oAv7h4J6TL?=
 =?us-ascii?Q?wMoDljKs0ZUrKFzpfJomaVow/YEPI91qhHO7r8wGjsaX5wu1xb2xzus11tfF?=
 =?us-ascii?Q?ZwFnXNQbJXXA18/Ivio0tUiMSqxCU+RXBVK2JwG0aTbSOCprjGapkYUVMnry?=
 =?us-ascii?Q?Vghb25oLue8ykgZATHk1eOQageff6+RrW8IwX6jyCz2tLcPBUaOrRSG5kuep?=
 =?us-ascii?Q?zhk/j3E1tynIWy2x1gVtbcBLqAdWkWUyNLu14CXJpKCpPvC9GLPlnFfRZBEO?=
 =?us-ascii?Q?sePsLZeEmq8TD7KvqZ9FZj3RY8MV7uOos/8gKeku2xd4LKBzGiXLEqXoww5d?=
 =?us-ascii?Q?rcZvfS2OKea0ItB7TgTHoAJVmpJajNwP7qh1znqgY7WfXAww5y2vZjKoxIW/?=
 =?us-ascii?Q?cDlqPGmRLp50r/PEb+kkxoi59yQJIQDN0dJ9LCbnk6QOh54eAEWm07NXNuS/?=
 =?us-ascii?Q?ZiHjuY07BdY24K5uPHCWjSi+MeotE4naDpUJWLc/+sLHciTN2pcstU1sGNcr?=
 =?us-ascii?Q?2XWJORZVMU10kyH0F/JwbW+l12eHWp4owVqXAIPbzHy0h4v/9aqTey0ftd1R?=
 =?us-ascii?Q?arBxUmlRD5YPgh4Os23pHqF2Rg1gs8qK5W4BEJvHy9BUXGhOGQnlXvW1pE9b?=
 =?us-ascii?Q?dc1EsoPOpQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: APFnO4ac9Rv2PcB2EGt88BxMYBfMKa6Md0OvCcTW9SQMNvgewROXkqNC9i0CjgjEF8iUVpB23ppySX3OIk26z4GNcWqQB2ynyivnPimn26tDnZ5/eEjG1w8qxEJv5o7mxkdbiJ1+WYzTTVDiMfBfGvjskgfa1GDNpQdDeMca7ytjuJQu3sobAaliMIBKVZZJOAZAZh8WwlmH9gPfxG0XlF/VpOmeLSxDakv4PGDahwBhtul6FFZic7vg10X5k2wImUBrRyFm8gC+jlRht0D6MZpA3ynpJSzhDMB2hBsaZOv6zZdFhfijsrwGXeZU7gIA6APNg8IbhMnIRbSo9tYFEA==
X-MS-Exchange-CrossTenant-Network-Message-Id: fbca6ab5-142a-4a4a-22dc-08df5525658f
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:18:41.9302
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xEA4nT6cv5oq9wLR4kfG3xGtSCEpUxVVur85jpTJh7JGhxX5eRWnj5u+ny+cAUe66IyLETNw7YFpXVdnysUIuw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9871
X-OriginatorOrg: intel.com

Hi Tim, Zhengyang,

On Mon, Dec 07, 2026 at 03:52:49PM -0800, Tim Chen wrote:
> On Thu, 2026-12-03 at 15:37 +0800, Hang Zhengyang wrote:
> > task_cache_work() returns early when invalid_llc_nr() is true, and it
> > updates grp->nr_running_avg only at its end. invalid_llc_nr() also tests
> > that average, so once a burst of threads pushes it over the LLC limit,
> > it is never updated again. The process then loses cache-aware
> > scheduling until it execs or llc_aggr_tolerance is raised, even after
> > it goes back to a few threads.
> > 
> > The early return is meant for single-threaded processes. Split
> > invalid_llc_nr() into llc_single_threaded() and exceed_llc_nr(). Return
> > early only for a single thread, a zero llc_aggr_tolerance or
> > exceed_llc_capacity(), and test exceed_llc_nr() after the scan has
> > updated the average.
> > 
> > Processes over the limit now scan every epoch, and the limit is tested
> > with the current epoch included.
> 
> I have also noticed this bug earlier, haven't sent out the patch to fix it.
> Thanks for the reminder. This is my version that's a bit simpler.
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 5770ae37d1dc..6fcf2ebfbb51 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -2018,8 +2018,8 @@ static void task_cache_work(struct callback_head *work)
>                 return;
>  
>         curr_cpu = task_cpu(p);
> -       if (invalid_llc_nr(grp, p, curr_cpu) ||
> -           exceed_llc_capacity(grp, curr_cpu)) {

I wonder if we should keep exceed_llc_capacity() as a fast path here?
If the footprint exceeds the limit, we don't need to scan the CPUs for
active threads.

> +       /* Nothing to aggregate for a single thread, and no scan to pay for. */
> +       if (get_nr_threads(p) <= 1) {
>                 if (READ_ONCE(grp->cpu) != -1)
>                         WRITE_ONCE(grp->cpu, -1);
>  
> @@ -2089,6 +2089,20 @@ static void task_cache_work(struct callback_head *work)
>                 }
>         }
>  
> +       /*
> +        * Update nr_running_avg before invalid_llc_nr() reads it, so a group
> +        * that was once too wide can regain its preferred LLC when it shrinks.
> +        */
> +       update_avg_scale(&grp->nr_running_avg, nr_running);
> +
> +       if (invalid_llc_nr(grp, p, curr_cpu) ||

invalid_llc_nr() has a get_nr_threads() check, and that check has already been done
before. Maybe avoid the duplicate check like Zhengyang did?

This change looks good to me, especially after Gengkun's visit_cpu
optimization was merged into tip. I can do some testing on this
to see if this has any impact.

thanks,
Chenyu 


> +           exceed_llc_capacity(grp, curr_cpu)) {
> +               if (READ_ONCE(grp->cpu) != -1)
> +                       WRITE_ONCE(grp->cpu, -1);
> +
> +               return;
> +       }
> +
>         if (m_a_occ > (2 * curr_m_a_occ)) {
>                 /*
>                  * Avoid switching sched_cache_grp->cpu too fast.
> @@ -2102,8 +2116,6 @@ static void task_cache_work(struct callback_head *work)
>                  */
>                 WRITE_ONCE(grp->cpu, m_a_cpu);
>         }
> -
> -       update_avg_scale(&grp->nr_running_avg, nr_running);
>  }
> 
> Tim
> 
> 
> > 
> > Fixes: 7b34bb1ca324 ("sched/cache: Skip cache-aware scheduling for single-threaded processes")
> > Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> > ---
> > 
> > Notes:
> >     Tested on tip/sched/core 74ce3843347b in KVM guests with debug kernels.
> >     A process runs 16 busy threads for 1.5 s, then keeps 2 busy. I read
> >     nr_running_avg and grp->cpu with gdb, two runs each:
> >     
> >       guest                   before                after
> >       2 x 8 cores, no SMT     avg 8, cpu -1         avg 2-3, LLC set
> >       2 x 8 cores, SMT2       avg 7, cpu -1         avg 4-5, LLC set
> >     
> >     Cost: on a 32-CPU guest, four hackbench -T processes over the limit
> >     take 0.665 s before and 0.663 s after (15 runs each), and
> >     task_cache_work() is below 0.01% in perf. I could not test a large
> >     machine.
> >     
> >     Not changed here: update_avg_scale() rounds each step toward zero, so
> >     near the limit the average stays on the side it came from (with SMT2,
> >     5 threads after a burst stay excluded). Rounding to the nearest value
> >     makes the decision flip often around the limit instead, so that needs
> >     hysteresis and a separate patch.
> >     
> >     I used Claude Code to find the issue, write the patch and run the
> >     tests. I reviewed the patch.
> > 
> >  kernel/sched/fair.c | 36 ++++++++++++++++++++++++++++--------
> >  1 file changed, 28 insertions(+), 8 deletions(-)
> > 
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 2d9d3d686261..24cd99ed54aa 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -1492,13 +1492,14 @@ static inline bool fits_llc_nr(u64 nr_threads, unsigned int nr_cpus)
> >  	return nr_threads * 5 < (u64)nr_cpus * 4;
> >  }
> >  
> > -static bool invalid_llc_nr(struct sched_cache_group *grp, struct task_struct *p,
> > -			   int cpu)
> > +static inline bool llc_single_threaded(struct task_struct *p)
> >  {
> > -	int scale;
> > +	return get_nr_threads(p) <= 1;
> > +}
> >  
> > -	if (get_nr_threads(p) <= 1)
> > -		return true;
> > +static bool exceed_llc_nr(struct sched_cache_group *grp, int cpu)
> > +{
> > +	int scale;
> >  
> >  	/*
> >  	 * Scale the number of 'cores' in a LLC by llc_aggr_tolerance
> > @@ -1512,6 +1513,15 @@ static bool invalid_llc_nr(struct sched_cache_group *grp, struct task_struct *p,
> >  			    scale * per_cpu(sd_llc_size, cpu));
> >  }
> >  
> > +static bool invalid_llc_nr(struct sched_cache_group *grp, struct task_struct *p,
> > +			   int cpu)
> > +{
> > +	if (llc_single_threaded(p))
> > +		return true;
> > +
> > +	return exceed_llc_nr(grp, cpu);
> > +}
> > +
> >  /*
> >   * A task counts in nr_pref_llc_running while it is queued on its preferred
> >   * LLC (pref_llc_queued) and runnable (!sched_delayed), keeping the counter in
> > @@ -2018,8 +2028,12 @@ static void task_cache_work(struct callback_head *work)
> >  				     READ_ONCE(llc_epoch_period), 1)))
> >  		return;
> >  
> > +	/*
> > +	 * Don't scan for what can't be aggregated anyway. The number of
> > +	 * active threads is only known after the scan, see below.
> > +	 */
> >  	curr_cpu = task_cpu(p);
> > -	if (invalid_llc_nr(grp, p, curr_cpu) ||
> > +	if (llc_single_threaded(p) || !get_sched_cache_scale(1) ||
> >  	    exceed_llc_capacity(grp, curr_cpu)) {
> >  		if (READ_ONCE(grp->cpu) != -1)
> >  			WRITE_ONCE(grp->cpu, -1);
> > @@ -2095,6 +2109,14 @@ static void task_cache_work(struct callback_head *work)
> >  		}
> >  	}
> >  
> > +	update_avg_scale(&grp->nr_running_avg, nr_running);
> > +	if (exceed_llc_nr(grp, curr_cpu)) {
> > +		if (READ_ONCE(grp->cpu) != -1)
> > +			WRITE_ONCE(grp->cpu, -1);
> > +
> > +		return;
> > +	}
> > +
> >  	if (m_a_occ > (2 * curr_m_a_occ)) {
> >  		/*
> >  		 * Avoid switching sched_cache_grp->cpu too fast.
> > @@ -2108,8 +2130,6 @@ static void task_cache_work(struct callback_head *work)
> >  		 */
> >  		WRITE_ONCE(grp->cpu, m_a_cpu);
> >  	}
> > -
> > -	update_avg_scale(&grp->nr_running_avg, nr_running);
> >  }
> >  
> >  void init_sched_mm(struct task_struct *p)
> > 
> > base-commit: 74ce3843347b0fe192e9bf29f46e1a266515defa
