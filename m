Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796794285;
	b=ZS84vSdzmMJjgVa6/MMwankKfU1UAYAIiiisQOHMaq8BfIi6cKXXP4+sQCLsgdMvZrQp
	 cZ2sy+gaTH+wuL2TYpqNX/4V91H6PtxdjefDF8BvZcg1GJpX1cisGY9W5qK7+EEQ3WZCo
	 5JXm14Te6VifcbFjvHQ8TK/jIcEPiRfKYJ7robM1uBagkPK/CG9Z3Yy00d27wzg4dSgJL
	 16Oud5Z+IpmYrT1vqML1a1WopmXq2naj2IUFrlKhqQYCmAARtR2TqGY/6Q61HPqpp6SGi
	 Rh2OPcBd7JviiJjP++OrWkcpqN9xISAUC4ZNLisyjAymFSWxZ+DqBEMDPuaqgkLfuPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794285;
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
	bh=wJKKbniKfkCVK2zPW8GjyWnFDfmgRhi3K2kmQyChTp8=;
	b=nL0S2SCi9puIERc+qWeiytn6M7vQEryj5P+eYGPu6FBOqiI4VfHhvpMKGjdhLJ4sV3O2
	 gZD66QJ7E/eSDZIAXkvPWXQejIEYMgl5JS0dDEYOE/+CmhLzJYIaxBTB9iYzyrD4h74Eg
	 u6GKZGH+oLtdYe7da/MIzp5DTmwS3kg3B/A2jJH3OLmy/ft8WBKS+jpQCL+NIEJuUubvo
	 uqO2ux/G4Ej8XHLhBDUXhKKXcOo5AerQypUEO+ayeEDZjUk7EXZk3MB2cHOQyO4kW2HaL
	 xwKiSIiJ99hV7kZX2l3azfsAdHIa4DGUV1NO3Yz+N9L33/w5rNUG1rkpsuddMuo9d7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vapj81mj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0056606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0056606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vapj81mj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796794286; x=1828330286;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=wJKKbniKfkCVK2zPW8GjyWnFDfmgRhi3K2kmQyChTp8=;
  b=Vapj81mjRYcKui+1F9FzO40+6o2+Sk7op6/UfFTqhMnpSRl8cTEI5FZ1
   I4cSvd95BQ1JlrBEubybo1r4nkwoFEs3KWj1pMCZBWImAnZlQM3ffWawI
   JAeC/WY+fK9+jYwlPuNV4qyDGDsttqTc2MENggmiIIOmTcpvxd45+8SkT
   feXVjKYvddJaZE+HdAAXNOd9N9/ygVQKvXiSGlxCC4Wbrnw1S2yvgv3HX
   jRbNyYKyWuJTSwEp4oOT2G9X2DPVjRaOUbQZLDS61kajyN3EfrRdyanX6
   61ES87JIbIUboW+AW250l8NwJENuxKP+kFMX3RL8nBelmqoYcLy9cvcJN
   g==;
X-CSE-ConnectionGUID: jt94F8ylQdGvEPLgE9TkcA==
X-CSE-MsgGUID: apEKcrogQJ60ZIicwYzAIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5659748"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5659748"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:31:25 -0800
X-CSE-ConnectionGUID: ySxSXvTsT4+1s1T2b4/W6w==
X-CSE-MsgGUID: phQEaLfxRz+PZTtv8wLi6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15778067"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:31:23 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 21:31:23 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 21:31:23 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.66) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 21:31:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T0sy51EoKeCw8/VlCQ3TfIjaXczAJHsrvdWI7VyfD8tyDkGfLrnPMCTHJfy55wfVK2uszv7U/KEoj3i7F/eS+GBWDb+vDunrPOHxTZAd6EBfl2lEen5z2n4HqkmahEpa2v83vyhwqmwy8U/SqTvdViFNBeZPVa6wooxxGXF6hPpJcg/oJXdhFqPnwEoZJev0MZohQAdXj2Vjbjp8g9wyS7wv6OfqMsRvMx+A4R+Al82MwbAbm+KrosL9w5yvbSTlBzO9C3p2VCw7F/LSARon7KcK1F1QqoO4Jf9ShP70nMQ+4SiSzMslr/xWPlMiCnAG1ISKddaLEUxOPg22CUz5hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wJKKbniKfkCVK2zPW8GjyWnFDfmgRhi3K2kmQyChTp8=;
 b=n3YQcAbbTme6TgmoXP0rluRGmVOv9bJnNSuaul7Ay5cqD/VHQ067z/zNGpZkzS3DB8hiLfFxajwLgQACQys+BuxY6ZjMsjkSp6HJFm0+xcVIhNloKjFsaLsJFdBAaTzJtTKG9YrxP3VxfviUjAalMMd3/4f3eGdRLcdbJlMaxWNi1nHHze/ilI8VN2derwz5UdhnkZ1GJ18ddtEKsnN4f8CvnQoVBaINj7P3ED95i6uWjMx4cS6+5hgo70gkpls+M0NK9lnqDdI/H/ZQJwFfuKAPdCe5vmLy/E3Hb6okIXA4GFqcVFnozczRvfj8aSY02TMFuBrH5QAlKIcWH2AVOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 CH0PR11MB8192.namprd11.prod.outlook.com (2603:10b6:610:191::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:31:15 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 05:31:14 +0000
Date: Wed, 9 Dec 2026 13:20:18 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Usama Arif <usama.arif@linux.dev>
CC: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	<aghav@meta.com>, K Prateek Nayak <kprateek.nayak@amd.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Andrea Righi <arighi@nvidia.com>, "Christian
 Loehle" <christian.loehle@arm.com>, James Buck <jbuck2005.linux@outlook.com>,
	Tim Chen <tim.c.chen@intel.com>, <linux-kernel@vger.kernel.org>,
	<ricardo.neri@intel.com>
Subject: Re: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC
 system
Message-ID: <axjlEs5DLUBp6H3B@chenyu-dev>
References: <20261130081607.3814336-1-yu.c.chen@intel.com>
 <20261202150534.4049760-1-usama.arif@linux.dev>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202150534.4049760-1-usama.arif@linux.dev>
X-ClientProxiedBy: SI6PR03CA0015.apcprd03.prod.outlook.com
 (2603:1096:4:285::19) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|CH0PR11MB8192:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b031635-f32a-4b6e-5289-08df55b5a42d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|7416014|1800799024|5023799004|4143699003|11063799006|261021121427099003|261009223027099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ZDj8Y0wBH3VxqQ+TdzKV5AshnmqoiT4+MIc/JR8T3Sh/zP3Xs1d5xkK2R5jpHReDJG3xddy5SotR0FSCEdFHymtad5phKoR005V8RgPmf3WMelwMZV6WGMciI59gZYPOO1MZCc1Zg9pZUNibz/nnFnxQBV/wRk3Ttew17LWIBBkbGo/ropso6G3xWG0wWgt9VAQmsvcOS+1CXtzPrU3n4H4HO1I8LRRQ98zMDx5iBleq36UuuEF9Au+5re8ztSP/DeT1cd2Gm0SueJi4f+lQXyipqBdwhoZxeEMyyIgCTlQM/5X/QdYXHLaGvzOKF5e+LhJ75KtEr4jqYJlj9fvrXlPrrdaNxwcCKcn51uvSKoE2j3QFKP0ueFpj/QkC3FxODdWgnn/JS1fsKYcFgl8qX9a7YVAtozRktivj4u538Tmi1hDb+t2udbiAX7zDSDHZY9b3wJA5dvgkoEEskIe017cl9B/vcUQRBXrHE1Yb2D02rRy5hpzWB9DlN+k+OdhBkMo+G393ymjTGkyItpeTtVvXF1fWE6S5rTQ/CfzE4rrPKpgI0B5x260to53/zpfzCgLLpl0e0UHej+QmyUa69FkcnXaNuUHXw1ZHOrAEvhKoI1qLSmMZlrGtJEax6kKG
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(7416014)(1800799024)(5023799004)(4143699003)(11063799006)(261021121427099003)(261009223027099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?evuR9OT0r+uYbJMRh8b43z0Ozw4I9c39l89uMTsRnlC6K8Yj5HU5L4SRZUe6?=
 =?us-ascii?Q?1DTDXoMQiwddkkuGnL5czgoXSdJlMQ4A4yh4SCgJfOdYZ+MyyANJkNYVe3T+?=
 =?us-ascii?Q?cTol0/sGZGwp1JBf69hfrBhN4FDPHPnf1max5B0/7E0Cvd0gYBAngodNOF9x?=
 =?us-ascii?Q?q8tGunsq3ov0F+cvpKjoDYp+u69ozGIu34d78AbHRAEtbf3sfxmtV4vKqlv5?=
 =?us-ascii?Q?xd47RqfbHjLDNEI2tq9k45tcDpSpPOWWkUzoeNPj7sHXAinDUpJxIhpXl0sz?=
 =?us-ascii?Q?TGkYHepbqRmyYZv5d0vSzUlxH7WihVkEDiP0ZUbooLiBomuJuv80lOYCxzLE?=
 =?us-ascii?Q?3ZXFv92TIW0SjNxIhVNxHg4qfgyQLdp0v31yA7be99xwUz3lqr4dH5KJJkGR?=
 =?us-ascii?Q?crZDWyE1l07DH/RsTSBl8fpydjkGzsLbwRqe+PW80nqzV9+y1euGD8oK7DaF?=
 =?us-ascii?Q?0HXjvQZGoh108CgNWoVxfKkSW3E7x35lhwwr7yg07wH9PWbUWwdcwyQV51Q+?=
 =?us-ascii?Q?cvHZBxCmYUQ8lDZozxu+ULruKdBNWBbHqNWz7VOHMJWEIl0e+2qr0kd4K9m1?=
 =?us-ascii?Q?pubLBk51PxTqk665KPoHNYTmWOi3K9g3837HtQTiFXxudgh7TIqyhc28HjAK?=
 =?us-ascii?Q?qdGt6chfgzLq5h/8J5i+ivKqVuYOJqbwMebX0nZkRZVrRr0qG1gv3OL6GLli?=
 =?us-ascii?Q?jcMSwnBgWg1rL6QqoyjBR9fG2PSenELpExjSEceHLkh/IgstZx9rd6iVQDSB?=
 =?us-ascii?Q?CkshGOrwH6P+3rNTpcyKil7qvfktnz7XS8J/pw125SDTvuslbbWT2C9Q6xfd?=
 =?us-ascii?Q?9KwxI6VPnqh2hX9DjZT+F8hYTJhn0nLLowdGt2elLxhQP8XOHmjWVTcH+mxj?=
 =?us-ascii?Q?tNbIvm+YaA0J78jFBnvyJ2yt/dp0hyt4HsMuwL7yb4wrcFBDwlCIu4p+l95W?=
 =?us-ascii?Q?06qzFwZbE8zPKDDQw3ntEhNqOj6dsbYppQ2NbxCd0NOXuz3I0U5kSk1MxAqY?=
 =?us-ascii?Q?RKH4hkCkKU77AdhIdHdMAcKdaRQwHlFFLj/sZKMMUH1osSL3LbGNHICzyhhI?=
 =?us-ascii?Q?ihI40cPWQfHk+IcwEm3zG/X1ie2+4yeW4GcUMICPghHsVNjcw1o53b1MWDqR?=
 =?us-ascii?Q?sOF1RCQph6TY1MEt+8SUnb4/SdbeLy0HN6XOrDMSdGCy6JMCCHslJsGCCezg?=
 =?us-ascii?Q?i8zkcm/TOnMhWjhdqfvMliszjnrsZJPU5P62KhXCcvekoAXniPS4z5NmWXb+?=
 =?us-ascii?Q?SIkBs3to6NMvnkl6XG735uBEI1Yqa2BwjLsrCx6rOFAMxtz/AZhJni7nrSAj?=
 =?us-ascii?Q?56IRU3nzSRVHFjNzHNKBEZY29PNXNRIxJ+6kW0n8zFZpjJKVO7KrZ9xrUDI/?=
 =?us-ascii?Q?utFCmwTsh6eTtyie8DkKhP5AbhT8KBEZYdqFbeFWVyVbzATbXvD9nFLKUiMX?=
 =?us-ascii?Q?+zajhqDSjgMEMWv2CHwEOvlllegM+kEuEtV6zlos41cHoc2XumZXp2/Fe80H?=
 =?us-ascii?Q?c3zMed4Lht7pSh5pVDJrCra4cs82NcDyBSZZQEjMhd2aOPe+pwvwPWaRHG0k?=
 =?us-ascii?Q?YkNEuSk0jOGyWcHP2h44TGrQiKOpYc4tJneMRLImWExNRI9DjQMNXgel3eAS?=
 =?us-ascii?Q?O6xDlnBVR6Cst6bvyfUdei0pgvfDlbxZsJDmsJG9hHKeviu6WGkbjnkss6R7?=
 =?us-ascii?Q?PSL9PlbxjxndARvWpcmfws0Y0SvrOvF+0rPS61QzPkxUZGqSDrXbVLOo5Djw?=
 =?us-ascii?Q?F7iM9G9iNw=3D=3D?=
X-Exchange-RoutingPolicyChecked: WDAMzDh8sRp587hYaOowRculNIrfZdt+jIIhr32GQo3g8ARegsi9WRi6d26Ypvnh472pDqLc2bgnckw4o/zOWo870ezEzMNe3nd7nESYC2jCKx8V4q9Zea2nMKSzxjsGmS7GEFebeW9NC9DXInd2ReZPCbMw6VZGyJ8glKHsWRnOdUrJIuZJLgb8lcy+BfVc6N2Ap3WwGtIyOQYdfaYKQHCs6SlRaiZCnB0RbXjn3D4Edzokw/xm2OojhiIwnt4XmhORfnfHWmDxwtNTlG5/rkcH47cIBVwx/25qUJr6RTOyi8IqFiNeHUlMQTeI3lQ0btzXXk6KGnCiJJ4cMinJNg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b031635-f32a-4b6e-5289-08df55b5a42d
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:31:14.5774
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dJnAgSpsL+1gJ4XC3Oi79ofvWyBJlT21VXnyGuFpfOEWhKp/Lt5enpujtjmuRDedB6fVJ7nDjDKnkZyprsPl7g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB8192
X-OriginatorOrg: intel.com

Hi Usama,

On Wed, Dec 02, 2026 at 07:05:32AM -0800, Usama Arif wrote:

[ ... ]

> > However, this change can not deal with the performance regression on
> > Usama's 72-CPU NVIDIA Grace arm64 server. More investigation needs to
> > be carried out for the large asymmetric CPU system [1], considering the
> > number of idle CPUs besides the utilization in SIS_UTIL, e.g.
> 
> Hello!
> 
> Thanks for the patch and also keeping Grace in mind!
> 
> Minor: the quoted sentence ends at "e.g." with nothing after it.
> 
> Confirming it doesn't change anything there: with a 72-CPU LLC,
> max(llc_weight, 32) is still 72. The depth would be 0 at our load
> anyway, since per-CPU utilization is ~870 (~930 with util_est).
> 
> I agree that for Grace the signal has to be idle CPUs rather than
> utilization. The machines are ~92% busy, so several of the 72 CPUs are
> idle at any moment; they enter idle 33K times a second even with the
> scan cut off.
> 
> The kernel already tracks this for SMT: has_idle_cores is set when a
> core goes idle and cleared when a scan finds none, and
> select_idle_capacity() does not cut short a scan that is looking for an
> idle core. Without SMT a CPU is a core, so the same hint can report an
> idle CPU if update_idle_core() also runs on asym-capacity systems.
> Something like the patch below (untested in production), which skips
> the SIS_UTIL limit while that hint is set.
> 
> I can test below in production if the approach looks acceptable? (though
> it will take some time to setup)
>

The patch looks OK to me, as the impact of this change is minor and is restricted 
to !SMT && ASYM CPUs. One minor question is that, on an SMT system, an idle
core is a precious resource because adjacent SMT siblings are all idle, and
SIS tries its best to find it. While on a !SMT system, an idle CPU might not
look so attractive(on large servers), so launching the full scan once an idle
CPU is found might cause the full scan to always happen on a 72-CPU system -
the more CPUs there are, the higher the chance that has_idle_cores is true.
The strategy to skip SIS_UTIL is OK for work-conservative workloads.

Previously I thought maybe considering the number of idle CPUs to give it a
lower scan limit might be more flexible[1]. But if other workloads work fine with
your patch on Grace, I would endorse your proposal, as the commit was originally
introduced for SMT && asymmetric system IIUC, Vera Rubin[2].

[1] https://lore.kernel.org/lkml/awlJ2Fp94knZQDxS@chenyu-dev/
[2] https://lore.kernel.org/all/20260509180955.1840064-1-arighi@nvidia.com/

thanks,
Chenyu  
 
> From: Usama Arif <usama.arif@linux.dev>
> Subject: [RFC PATCH] sched/fair: Use the idle hint to bypass SIS_UTIL on !SMT asym systems
> 
> Since commit 61ea17a63719 ("sched/fair: Add SIS_UTIL support to
> select_idle_capacity()"), select_idle_capacity() returns without
> scanning when sd->shared->nr_idle_scan is 0. SIS_UTIL sets it to 0 once
> the average utilization of the domain reaches ~85%, whatever the size
> of the domain.
> 
> NVIDIA Grace (72 Neoverse V2 cores, one LLC, no SMT) takes this path:
> its CPUs do not all report the same capacity, so the MC domain is
> flagged SD_ASYM_CPUCAPACITY_FULL. A production workload runs
> these machines at a per-CPU utilization of ~870 (~930 with util_est),
> so nr_idle_scan stays at 0. Only 7% of wakeups land on an idle CPU
> (69% on 6.16) and p50 request latency nearly doubles. Disabling
> SIS_UTIL at runtime brings most of it back within minutes.
> 
> On a domain this large, average utilization says little about whether
> a CPU is idle right now. The machines are ~92% busy, so several of the
> 72 CPUs are idle at any moment, and they enter idle 33K times a second
> even with the scan cut off.
> 
> On SMT systems, that commit does not cut short a scan that is looking
> for an idle core. That never applies without SMT, because
> update_idle_core() only maintains the hint when SMT is active. Without
> SMT a CPU is a core, so maintain the hint on asym-capacity systems too,
> where it reports an idle CPU. While it is set, select_idle_capacity()
> ignores nr_idle_scan, including the early return at 0. A scan that
> finds nothing idle clears it, so a domain that is really overloaded
> keeps the SIS_UTIL limit.
> 
> SMT and symmetric systems are unchanged. On !SMT asym-capacity systems
> the cost is what SMT systems already pay for has_idle_cores: a read of
> the shared hint on idle entry, a write when it is clear, and one full
> scan each time the hint turns out to be stale.
> 
> Fixes: 61ea17a63719 ("sched/fair: Add SIS_UTIL support to select_idle_capacity()")
> Reported-by: Arnav Aghav <aghav@meta.com>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  kernel/sched/fair.c  | 16 ++++++++++++++--
>  kernel/sched/sched.h | 20 ++++++++++++--------
>  2 files changed, 26 insertions(+), 10 deletions(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 731d78155e6540..55ea2329eeb897 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -9062,9 +9062,11 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
>  	/*
>  	 * On !SMT systems, has_idle_core is always false and preferred_core
>  	 * is always true (CPU == core), so the SMT preference logic below
> -	 * collapses to the plain capacity scan.
> +	 * collapses to the plain capacity scan. There, update_idle_core()
> +	 * sets the hint whenever a CPU goes idle, so it reports an idle CPU.
>  	 */
>  	bool has_idle_core = sched_smt_active() && test_idle_cores(target);
> +	bool has_idle_cpu = !sched_smt_active() && test_idle_cores(target);
>  	unsigned long task_util, util_min, util_max, best_cap = 0;
>  	int fits, best_fits = ASYM_IDLE_THREAD_MISFIT;
>  	int cpu, best_cpu = -1;
> @@ -9078,7 +9080,13 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
>  	util_min = uclamp_eff_value(p, UCLAMP_MIN);
>  	util_max = uclamp_eff_value(p, UCLAMP_MAX);
>  
> -	if (sched_feat(SIS_UTIL) && sd->shared) {
> +	/*
> +	 * nr_idle_scan comes from average utilization, and on a large domain
> +	 * it can be 0 while CPUs keep going idle. Without SMT, don't limit
> +	 * the scan while the hint says a CPU went idle since the last scan
> +	 * that found nothing.
> +	 */
> +	if (sched_feat(SIS_UTIL) && sd->shared && !has_idle_cpu) {
>  		/*
>  		 * Same nr_idle_scan hint as select_idle_cpu(), nr only limits
>  		 * the scan when not preferring an idle core.
> @@ -9170,6 +9178,10 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
>  	if (has_idle_core && best_fits > ASYM_IDLE_COMPLETE_MISFIT)
>  		set_idle_cores(target, false);
>  
> +	/* Nothing was idle: fall back to nr_idle_scan until a CPU goes idle. */
> +	if (has_idle_cpu && best_cpu < 0)
> +		set_idle_cores(target, false);
> +
>  	return best_cpu;
>  }
>  
> diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> index 32f76551a0c5e4..02ec8a6e1dec8d 100644
> --- a/kernel/sched/sched.h
> +++ b/kernel/sched/sched.h
> @@ -1796,14 +1796,6 @@ do {						\
>  	flags = _raw_spin_rq_lock_irqsave(rq);	\
>  } while (0)
>  
> -extern void __update_idle_core(struct rq *rq);
> -
> -static inline void update_idle_core(struct rq *rq)
> -{
> -	if (sched_smt_active())
> -		__update_idle_core(rq);
> -}
> -
>  #ifdef CONFIG_FAIR_GROUP_SCHED
>  static inline struct task_struct *task_of(struct sched_entity *se)
>  {
> @@ -2326,6 +2318,18 @@ static __always_inline bool sched_asym_cpucap_active(void)
>  	return static_branch_unlikely(&sched_asym_cpucapacity);
>  }
>  
> +extern void __update_idle_core(struct rq *rq);
> +
> +/*
> + * Without SMT a CPU is a core, so on asym-capacity systems the idle-core
> + * hint reports an idle CPU; select_idle_capacity() relies on it.
> + */
> +static inline void update_idle_core(struct rq *rq)
> +{
> +	if (sched_smt_active() || sched_asym_cpucap_active())
> +		__update_idle_core(rq);
> +}
> +
>  struct sched_group_capacity {
>  	atomic_t		ref;
>  	/*
> -- 
> 2.53.1-Meta
