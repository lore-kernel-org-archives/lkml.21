Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798185239;
	b=XjqhqGVzFE6A2MqKOlZ0q9sOG/t3EXZv21jvLWVog/5GzhXT9X8LfiKFYg3CLxmGX+eC
	 5WqAmPvcTEOqjV5wOwi9t6aJKvguq++O9+z8eDp41ezEHft+KzwIH11+UgYro/U7sflTB
	 nk8WxaWIlfnIdfFAQKIxXPRwpgG40ldaxp2Yxt0RgASTbSrgJuqasvGWnV2EDzb6seRLe
	 VKnLu9l3hI9HhAaaFx7G9BhXkZX8J/RhgKoIN7FtoEcaqaBwd0OpfWphSNHnUwJcSMWIO
	 q3jop7zSRy2uKwVR0lHvh7IPtbTgAy9U9ZGpknf7Szva+9zhjqFWNyrJjK8f4+ykyQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185239;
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
	bh=bKgD0JqhUxASEbDkOtTjaoS4DR5YPMB6DADiyAPAekE=;
	b=TUNj58FyPsTafbzl/5Vn1aweulddZePoSd7DGxpKpedpDJFj8tM6bKu6/+E0lvfS/KDQ
	 2QRu24Gvci/OuVHHlgBKzGXu4tB8HUTs80WQ2fmVv+qG8PwolZEHLqqjKYJHb5m5lPqh1
	 lU+7QERQpX0PfJSOhEJs0c6JhZ86pR35FIrBxcIuGaJTGoE4vdn+VZWokaioU5ywiCT5m
	 wfNFoiG1pjpC+I95MB8kdZps61mYNODZcqob9nmXsuQVRy5qaioaLhraBVltA0l1sf1KO
	 tULY4KbJ3lF411XFwSRgTbItB4B7j5NXIc84yukG7LoRzwIGw9IOURHKTE5UzThSkIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cJmxazEN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7F0606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB7F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cJmxazEN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798185238; x=1829721238;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=bKgD0JqhUxASEbDkOtTjaoS4DR5YPMB6DADiyAPAekE=;
  b=cJmxazEN5VS1LQ0OdN3+7vFCb9WA16FvspKW1eAemHJqM+4x20S/6PW1
   WK/hnBcNFkQffdKXWLCv3J14/BRnGTJlwz0wVRlImkbDT/1PjAP31drm8
   WOsxidrpFG4ApVlicJ3NGCIgK/SFlmqZwYLr1hx1IppHhoobFhu6T46r9
   DXt+/f8IwEdmdgpIdgm5TaFwPlGRivil4OwPEJsu0/ufNQEIUpyiomN4m
   iXtW00ZqvBNW/0UtjH1dpbLZV+okQKEB+1aU1IF/rN9ZzxNFof4DrnaKg
   lE8LJHmfenB8sGeNdm9j82tGDwwi/bBVrwfUaNMRqvqjAgUP15fJnFB8G
   Q==;
X-CSE-ConnectionGUID: CtP+20m0SuWsrES82oBg0w==
X-CSE-MsgGUID: 0MLzVG49TdKBSMYf182S5A==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7273584"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7273584"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 23:53:49 -0800
X-CSE-ConnectionGUID: XGAk/aNjTuenj6fzI6SsZA==
X-CSE-MsgGUID: SPHA+r/ySfioNZYC1tByZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="20387888"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 23:53:48 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 23:53:48 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 23:53:48 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.70) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 23:53:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FiUAjKvEhYi0NjMyIxJH7po3nKtdVyfdDwxp1TFDzsVDsD0kE7IA5DvZo5nQNpPW8SUR8UBEjVDu7dByz+YYPuT77I50kA5Kv0rUzy3z3c0Jmt7CcREsgI6PwAvRfR/vHjGO5snjpx/pVHeKY+1nmEJL2dWkj5wzBWLhpMSbW9TeRqP7xRYezkZq/f2Zc5TQA6JEUPP6Ohe/f486EuR00kzZs372FXaC+gxbNC9EypH104LvmXACJBJXmdHVQixHFINebdSGC63A9XsUspgoIbW4CJXtJUJiuPGmpUgfB5wgCovjqmjeqItjm1kzkrb+DwHSYrjCAynAPvuhqB7Wjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bKgD0JqhUxASEbDkOtTjaoS4DR5YPMB6DADiyAPAekE=;
 b=J8HlOdcAD3+NRBD3CQRogBPArjqSopFQBIvI49XtpmN6PqGbkekVVsmrTpo72F15EAmpl4b6jn3zaX1Z0JTmfhide8sN2w5ThOkwQLF1EKKnUSYURsIONsFTfbUMYPRh7Zn4KeFxedvpElYcQOLiRUI0XiIQPQgP1Rmw4KSUAj+UP4VW7T1EnLiP+53K0eHFLIAtOlNSEjyphEpAFM2DkCPzCq0xEsWYbzhSqEXfxQpX2Euq6P4u1yJlDfvs0pszNClysI/7deH4q3frMFxAgIFAb/IubxmXLqidcUWBch1xKMZ4PQPAhO17SAGBNxSgOyuU4jd8Lq7L5nDGWPfXsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12; Fri, 25 Dec 2026 07:53:42 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0755.012; Fri, 25 Dec 2026
 07:53:42 +0000
Date: Fri, 25 Dec 2026 15:42:49 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Jithu Joseph <jithu.joseph@oss.qualcomm.com>
CC: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>, K Prateek Nayak
	<kprateek.nayak@amd.com>, Tim Chen <tim.c.chen@linux.intel.com>, Juri Lelli
	<juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
	<mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	<linux-kernel@vger.kernel.org>, Hang Zhengyang
	<hang.zhengyang1010@gmail.com>, Jemmy Wong <jemmywong512@gmail.com>, "Jirka
 Hladky" <jhladky@redhat.com>, Phil Auld <pauld@redhat.com>,
	<donet.tom@oss.qualcomm.com>, <punita@qti.qualcomm.com>
Subject: Re: [PATCH 5/6] sched/cache: Account hint faults to the footprint as
 they arrive
Message-ID: <ay4eef0T6N/JtE8L@chenyu-dev>
References: <cover.1796981894.git.yu.c.chen@intel.com>
 <6206145bdb532fa2ead200a35f05a065c1b5fd5a.1796981894.git.yu.c.chen@intel.com>
 <36aa40f5-13c9-42dd-b820-c4c8d9dd66b0@oss.qualcomm.com>
 <ayuNjMwvL1Ycn4en@chenyu-dev>
 <dbb5d2a4-280a-4c77-9dfc-317537e3cada@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <dbb5d2a4-280a-4c77-9dfc-317537e3cada@oss.qualcomm.com>
X-ClientProxiedBy: SI3PR03CA0008.apcprd03.prod.outlook.com
 (2603:1096:4:297::14) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|DS0PR11MB7958:EE_
X-MS-Office365-Filtering-Correlation-Id: e20c655a-e608-468e-752c-08df625c31db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|7416014|376014|23010399003|366016|1800799024|56012099006|11063799006|4143699003|6133799003|22082099003|18002099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4BPncApM+szTszLkl+PEUs2KvnHdgzgasSggr/ETlct0YciRMD9Gd9rUXX/ydffm7c/l1doVQpntAvgFoV/8YJPXimW/yctKNInapupQ4FPb/PSlDx3w/v7g0hqSfAB2V1z4ZFLOxOCn0f0IJUJgQI4zDqjdiy515OfzjJ+sYSlUOazmrV+b8OczcjkkGzZKTXCl1htMEAXb3M7ivFos8x8l1O96YRZbr5LGBku0bOZWBGHdPsfQgUlfhWHYsdBkIYajDB6UtXDIELGpqb7lICFgXfVwfPprO5wS/I/i6nS4nGeF3K+owY5Tib2p3rG49zOl+/4aX/56CCUYVoX2yc+tKXXjyvWKF3xjUd8RcpJHF9TCre2iPNbSWkJhDnhDTIz+8EC3h6fWx43/i7FhYx5zC0l+G7z27DJt8XE6DUTeMK2nByT2VOZQnL4Pp7YQu4ut0jBLR4vcpMdPzts4L33bAS3+/BaU+vlHkdAy8doKpnOHn71JnDuNMvOKW3PPSwsFr4qfaeMDHm2RWdTJ/CtKumB6QNz6CuhAMnSHhz6XaOF3fkgoBzczmnr/vfVoAfpyI79klINem+uyIdgS/1NvU+sb+E070ExBLZ67Wagj596w+bGJ+Iw6hisTEGXLCweyHstyBdAcbrSG/tcqLN0XMzvTUpR4GYuxKeanOuc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(7416014)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RVZWK08zUlR3eDZTcW5UcHZkdklHbkJSZUkzWW04cU9oblJoQkI4NFU3d3lr?=
 =?utf-8?B?SUl5aGJQZXhTSHAyRWtjaWhnR216ZUtmWnJEaHRZZ0Zsb0dpNEFwaFgyella?=
 =?utf-8?B?ZWRqeHIra3pLQ2JTcWdteW9UUTR4NUJ5bFhEUTBLWmVnUUIzMm8zTXo3SHAr?=
 =?utf-8?B?d0NMYU9mOTFIaVczVW5jSVZ0VUNMYkRucTYzaStabHZzYXBZMUJDSTluMVN2?=
 =?utf-8?B?aDBnZnZkTmtKWjFDZTFPcGN1NGNiT1Z1dnZZSVRtRDN3NVlDWktMVWlJZElk?=
 =?utf-8?B?aVpmSUVzcC8zV1pDMEg4MDRoK2dJemEyTGV0djcrRFkyVnB2dlgzUXNSbjlv?=
 =?utf-8?B?N3AwTnd2eW9Eb1o4amc5TjdVbmgvZmJOV29QV3hVSURZZzJqK0VsOXRpVHFP?=
 =?utf-8?B?RXRnSlFvUURWUVJiZTIzT1BvT242SDFDUkdTNkNndERlZ0JOdjNBSGNIZzJS?=
 =?utf-8?B?bVpTRkRPOGJiYU1yaWMwY0ZFdG41K3o2dFRaN05jTmxQOFltK3Jnb3c3NFVZ?=
 =?utf-8?B?SGlrejhDSG14eXdoUU1VUEVQeU9ySXE4YXphaENSNTdJdWlnZExVeXBDeFhk?=
 =?utf-8?B?R0ZuOWplK2xxM3ByQjNiNExIT21qV2FqMHR2OWdyTk9Ua0RXb0s5Q2gzaUhj?=
 =?utf-8?B?Ym5HcWo5NTNSZDdWdExVNWFNSU9BUVQ0bndJRVdQMDdoUm9lM2s3QUVJSCtm?=
 =?utf-8?B?alplL3lqZHRkRXBjVUxQZEtad042by9WU2M4N1JsSXI3VjhSclIzWURUTlpm?=
 =?utf-8?B?ZUdYbnlJYWNWMUJ5YmFENjFyaVBCVUVwc293dUFKVjl5SkZCS1JJTW1HOXd3?=
 =?utf-8?B?bjQzSC9zRkJVcWh0d2hsRjNZZWo3TE1BazhGS3dVVytlcjVMVzZUN0s3UDNn?=
 =?utf-8?B?VDMwRXZtb1VXbmhQMW5SbGVRUS9CYVNMS2loOVlVWWh5ZWJOT3VzR2lqdmZR?=
 =?utf-8?B?d1FCOFU2TmY2VnpwRFNibjVRT3o2N1ZoZE52eTZwZDdZLzNNTSs2LzgyQlQ1?=
 =?utf-8?B?bzl2S1kvTHpYdUpXQ2hDaWYwWElBSFFLbXJlQzY0QUIyeU9TK3BiWkVNQzNR?=
 =?utf-8?B?NHptUGhLeGtlTmFXQzZZUGJLZU1FbGx5Z3ZTeWo2OU1pOGJJSXp6YldEdlZO?=
 =?utf-8?B?ZmlkTTNMekdhWExBWVRTcHFSU25PZEdXWm80S3pUK1JQVkJMMHljZzAwL1NU?=
 =?utf-8?B?Q0sxUWNTKzlUVVRQSUlmdXVZYVVKVEc2Sld3SExNaUNudkVzMkhSNGNjM1dz?=
 =?utf-8?B?d280MlBUTkJsdkYrWjZ3YWRpallYVXVTa2V4WkltcWJpVzFxUmNkU3o4K0My?=
 =?utf-8?B?Yk1uSm9OM0NsWTdVcG8xd2hUNUJGaDF5YjJTbkF0RitSUm5PVVM2dHBZZitx?=
 =?utf-8?B?VjFuamlZVUZYcGhDTmNENkMvQWtaOGFuR2J1eFJ6MjdEa0U2VTRxRXZIRlg0?=
 =?utf-8?B?ZDVaemF3cEp5SWJSbThXL3dUYWJNbWYxeU5UNkRYNXZHMlFwdWdHaU9ja0ZP?=
 =?utf-8?B?eDk5SzFCNFhKUzNkb3RtSndYbitTbzdyNTViS0tqZVdVelNrKzJVVGxYNUVk?=
 =?utf-8?B?NkJwazdBU29MUjQ5UVR2Vk0rSUhpNkxvTHRNRk9STlcyazdUdlRIOHFRajBB?=
 =?utf-8?B?Y2tINENGY3JSVGx3bW1Xa3Y2d0diazZDZlZLQ0VjWFZrTUg3UVQySzN3VDJX?=
 =?utf-8?B?cGExdzZtM2dDa1Y1VTJ1aVlDa3FmVU1PeGZLVWVYdjRuZHN1a2NUejJIcFdT?=
 =?utf-8?B?SkJIWHE3VElneTJJQlJLS2hMVTFjVXpvbjBKMFNzRk00aWpFY3RRUjhucG90?=
 =?utf-8?B?N1prdGp3cUJ0eGt6bnVuUEpKd0M1Z2RlQ0VaMEJWcmYvVjdubTBIcUlxN0hy?=
 =?utf-8?B?Um9Sb2lOQXRHZXhPVFlPa3RzVFB4dEU4T215N1kxMVB0cFhMZC90ZjN4Z3F1?=
 =?utf-8?B?TytKaVMrblRtam5FZDlDS2ppYnM4bXhCenFrUGQ3Rmd2TWNtclJuMHB0Y0M4?=
 =?utf-8?B?VWRRS3diUnJNVnZsRHNocWdKV09wazNkTVlRWENTeFQ2NmhDeUpDb04wb1Q1?=
 =?utf-8?B?RHEyckRwaStXTVZWRTBJNGRJenh2VmptZ2FXdnpLN3U0cm9hMS9EN3dITko2?=
 =?utf-8?B?djFIZjBueUpIaWdMMncxZUgxU2tHaytQc2NqZ2U2TGsvK0I0bjBkNHRoWEJB?=
 =?utf-8?B?Z3VROU9JbFFCSXp1bmdjWUJDS2N0QlVRTm1ZdjVQWjkwbVA2QkJpSWtGVEpk?=
 =?utf-8?B?dzVSUzRtRVBVMi9WOEFXUzYveWdrVng3ZisxL2hZN29sdFlDQVJPT3BlejF4?=
 =?utf-8?B?ZjNuMllSeXRvTTNVRGg0WmpabVZMcHBpMEZQcnVVWE9ORUw3emRiZz09?=
X-Exchange-RoutingPolicyChecked: IAXxjEacfbOehLUM9jIqR8i/7X7ox1VdsfMTj3HLHkGQh88w9dMeVfpTxqDmtrm3WBgTZZaVmnTKwInzb4EzItWr+ZsiLcjqIv6Sbe3JNUF5HMKJt6mG2e6SlFYGa62D0+Ibl5LE/hMtQCghNIbRcno57xgVz9XmxYyEPDOpyvyFz4vTJaHLlo5Sncf88RjYzH4qBb3oIGKELFQOqpGGYQll6CFBoZ8WleeVnhfeWVPOsi1qPutCWxUt9a57CrdEhM2PymB303o/hVpIZgDdr7Dpfc5wYN1ldxRH0JeZOw07aglNQYfLAWhW29bBxZ4ON2lE3I5eKgKG+ayhOvmGGQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: e20c655a-e608-468e-752c-08df625c31db
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 07:53:42.5134
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O6N1fouY3ksbCu9c5nQuLXIYPPrknScEGrsvhHpFQNCOzk8sIcoO2Pr5uiWALzkY7Yr7kyAJg99o7oLm3t3fhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7958
X-OriginatorOrg: intel.com

Hi Jithu,

On Wed, Dec 23, 2026 at 02:21:15PM -0800, Jithu Joseph wrote:
> Hi Chen Yu,
> 
> On 12/23/2026 12:59 AM, Chen Yu wrote:
> > Hi Jithu,
> > 
> > On Tue, Dec 22, 2026 at 06:32:44PM -0800, Jithu Joseph wrote:
> >> Hi Chen Yu,
> >>
> >> On 12/11/2026 9:07 AM, Chen Yu wrote:
> >>> From: Tim Chen <tim.c.chen@linux.intel.com>
> >>>
> >>> Problem Statement:
> >>> Jirka Hladky reported that NAS MG Class D (112 threads) ran 65%
> >>> slower with Cache-Aware-Scheduling on a two-socket Sierra Forest
> >>> system. Jirka has traced the issue to the Cache-Aware-Scheduling
> >>> footprint calculation, which keeps reporting 0 during the test.
> >>> Thus NAS MG is always saturated on one socket, which causes performance
> >>> degradation. The footprint remains 0 because a full VMA list sweep
> >>> takes 30 to 40 seconds for NAS MG, which is longer than the real duration
> >>> of NAS MG. As the footprint of a cache group only changes after a full
> >>> VMA list sweep in task_numa_placement(), the footprint remains 0 for
> >>> NAS MG. In summary, Cache-Aware-Scheduling loses track of the footprint
> >>> between VMA sweeps performed by NUMA balancing.
> >>>
> >>> Proposal:
> >>> Add a temporary per-task window that saves the NUMA page faults since
> >>> the last VMA list sweep and accumulates all the faults into a matching
> >>> group. task_numa_fault() adds the pages in batches of 512 pages (one THP)
> >>> so as to reduce the frequency of writes to the group's shared footprint.
> >>> After each VMA sweep completes, clear the task's window faults, and
> >>> subtract the task's window from the group window sum.
> >>>
> >>> The following shows where the footprint comes from, for one task p:
> >>>
> >>>         task_numa_fault(pages)
> >>>           |                  |
> >>>           v                  v
> >>>       p->batch          p->numa_faults[MEMBUF]
> >>>           | >= 512           | placement
> >>>           v                  v
> >>>      p->contrib         p->total_numa_faults
> >>>           |                  |
> >>>           v                  v
> >>>   grp->footprint_pending  grp->footprint
> >>>          (window W)        (history H)
> >>>
> >>> At task_numa_placement() p->contrib is taken out of
> >>> footprint_pending, its pages are already in MEMBUF and so in the history.
> >>>
> >>> What exceed_llc_capacity() uses:
> >>>
> >>>   grp->footprint (H) ------------------>+
> >>>                                         |--> max() --> footprint
> >>>   H / 2 + grp->footprint_pending (W) -->+
> >>>
> >>> exceed_llc_capacity() compares max(history, history / 2 + window): the
> >>> history, or its value at the next boundary if no more faults arrive. The
> >>> estimate is the growing window during the first sweep and a flat 2B once
> >>> converged, for B pages touched per sweep. The sum of the two would count
> >>> the current sweep twice and ramp from 2B to 3B within every sweep.
> >>>
> >>
> >> Above you say that the estimate converges to a flat 2B for B pages touched per sweep. Since that value is compared with the LLC as is,
> >> exceed_llc_capacity() starts returning true once the process's actual memory reaches about half of the LLC. 
> >>
> >> This contradicts the comment in exceed_llc_capacity() (This comment is not captured in this patch's diff , but it appears where indicated below ):
> >>
> >> <snip>
> >> 		 * Suppose the L3 size is 32MB. If the
> >> 		 * llc_aggr_tolerance is 1:
> >> 		 * When the footprint is larger than 32MB, the
> >> 		 * process is regarded as exceeding the LLC
> >> 		 * capacity ..
> >> </snip>
> >>
> >> I could see the 2× in practice on my emulation runs. A 4-thread process repeatedly
> >> writing a shared 8/16/24 MiB working set gives a converged grp->footprint of
> >> 16.5/35.4/53.2 MiB (2.06–2.22×), and a 48 MiB working set is rejected against a
> >> 64 MiB L3 config ("measured on v7.4-rc7 with a tracepoint exposing grp->footprint;)
> >>
> >> Is the comment wrong, i.e. is tripping at about half the LLC intended? Or should the
> >> converged footprint be scaled down (for example, comparing H/2) so that everything is
> >> on the B scale ?
> >>
> > 
> > Thanks very much for taking a look and for the test. This 2x factor was to align
> > with/monitor the NUMA balancing's p->total_numa_faults calculation. It is not a
> > standard EWMA:
> > 
> > diff = p->numa_faults[membuf_idx] - p->numa_faults[mem_idx] / 2;
> > p->total_numa_faults += diff;
> > 
> > which is:
> > 
> > new = old/2 + buf
> > 
> > So the converged value is 2 times the real faults. For NUMA balancing, that is not
> > a problem, because the values are compared with each other using faults. For
> > cache-aware scheduling, this might overestimate the footprint, as you said. Either
> > we can adjust it via:
> > 
> > return ((llc * 2 * (u64)scale) < (footprint * PAGE_SIZE))
> > 
> 
> Thanks for sharing your thoughts and improving CAS 
> 
> I think not tripping the footprint gate till it reaches LLC is the more sane approach
> 
> I gave this some thought and looked at numbers I captured earlier while studying the benefit of packing a process's threads into one cluster on a multi-LLC Qcom system
> (Snapdragon X2 Elite, single node; for this test two 6-core clusters with a 16 MiB L2 each as the LLC, the third, lower-capacity cluster offline). 4 threads of one process pointer-chase one shared buffer, either all pinned to one cluster
> ("packed") or split 2 + 2 across the clusters by the default scheduler ("split"), mean of multiple runs:
> 
> buffer     buffer/LLC    throughput, packed vs split
> 2-8 MiB    <= 1/2        no consistent gain
> 12 MiB     3/4           +34%
> 16 MiB     1x            +59%
> 24 MiB     1.5x          +11%
> (This measures placement by pinning, not CAS's decision; the footprint gate is not active on this single-node system.)
> 
> So a footprint gate that trips at about half the LLC rejects exactly the range where aggregation pays off most. (granted this is a toy benchmark , but the benefits might be more generally applicable)
> 
> So I'd go along the lines of this first option. One detail: the first-sweep window and the RSS floor (5/6, 6/6) are already on the B scale, so I'd apply the factor to the history only rather
> than doubling the LLC for all three. Otherwise a young process could reach 2x the LLC before being rejected. For example something like:
> 
> footprint = max3(atomic_long_read(&grp->footprint) / 2,
>                   atomic_long_read(&grp->footprint_pending),
>                   READ_ONCE(grp->rss));
> 
> return ((llc * (u64)scale) < (footprint * PAGE_SIZE));
> where grp->rss is 6/6's early floor and drops to 0 after the second sweep. That gives about B at any age: the window and RSS early on, the halved history once converged.
> 
>

In theory I agree the gate should trip at about 1x the LLC, but that is a
trade-off and I'm afraid to break the over-aggregation in Jirka's case.

Suppose H = grp->footprint, W = grp->footprint_pending,
rss = grp->rss, one concern with max3(H/2, W, rss): task_numa_placement() updates
H as H/2 + B per sweep, so H/2 only approaches B over several sweeps
(0.5B, 0.75B, 0.875B, ...). W cannot fill the gap, because it is
cleared at every placement and starts each sweep near 0. Once the RSS
floor expires, the footprint is underestimated for many sweep.
For example, with B = 1.2x the LLC, H/2 is 0.9x the LLC after the
second sweep. The process stays aggregated. If we really want to make
the footprint aligned with 1X, might need to keep the last complete window
(W_last), which is not cleared at placement:

footprint = max3(H / 2, max(W, W_last), rss);

if we do this, we need Jirka's confirm if it works, otherwise keeping
its current form is a better choice IMO. Let's revisit it in 2027.

thanks,
Chenyu
 
> > or we can adjust the comment to keep the conservative aggregation and let the scale
> 
> every value above the default (tol >= 2) puts the footprint limit at 257x the LLC or more, which effectively disables it. So I think keeping the default sane is very important. Sizing it to LLC  also seems to have been the intention, given the comment in
> exceed_llc_capacity() and the "footprint limit = LLC size" row in Tim's documentation patch.
> 
> > take effect - I would prefer the latter, considering the risk of overaggregation for
> > memory-intensive workloads. Please let me know if it is OK for me to add a patch
> > with your authorship for this comment fix.
> > 
> > thanks,
> > Chenyu
> 
> (side note -  I would be away till end of year, so my responses would be delayed)
> 
> Thanks
> Jithu
