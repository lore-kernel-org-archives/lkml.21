Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798017065;
	b=hq1u20AapuOTxcl+sEc3L7sa6b7lYyMikS+A4Ohy4wBKj/ZZ0/bGIrRpzmCUTl847dX2
	 fBORglLsOvLib4o7ibRPP1ySNYD7qutc5ojFEgxzH8o/xRUq6i2w49c1HVv04fUSxzE6M
	 9ZGrlDYQbdUUVHJpLJ9fqZtI1QWeao+Mxjfsf/DnUbeJBDIF6CwXBCJJRoL4/GTmNsQpo
	 gxCY3OwpflzAlrDg7Ul6lFVPTsn8W12uY5Fk4D/u90rDmozniVOtr4eMaz+ZL6t0nLbCq
	 n9dnjN2jK53DWLH3JWBTZTa8X5EMsurPsS4pdbPRAM+gHCv3+pnvVj/i/4uh10qQSEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017065;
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
	bh=0ilTXkbX0sQ/TIwWB4Q5gs970T1CMlwvfhfMtOXc21A=;
	b=uRZOvpdbaNUCUZPyaeMm79BhligvB928uvDKMRsWIuth9jhVWSiybLoBXJ0O9J083y6n
	 wb6eglyD9XT7UO0o3zWWxqwRINxp+K/DY9E/EkaJrVxek8NmhmoOQ+42EvNR55Ait7HPY
	 IRDXefWBWHwpRaFDsnnWHcdKRVcwhm78W1959jFxtr5yo6xC6HWmPYTRnlX7Xw6uS2atQ
	 fx2L9pI3d2+xPOR/syy2ZDYFJpSHPc7xlostHkyuioXxcE92/8Abf8VLqypVZEq53OKR2
	 DHGzZB8VBCeSaVcXSrn+7bGJsv0VLB2Z2heNJ8OgPgYJA+nPIQ0UUIgNxPNnB5nXOaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OPZOSuTq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD99606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OPZOSuTq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798017064; x=1829553064;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=0ilTXkbX0sQ/TIwWB4Q5gs970T1CMlwvfhfMtOXc21A=;
  b=OPZOSuTqecsfbbSBCiZ04gWdgoNMQhc1Hk+Vue/C2yWLXd2hFzKLynnV
   P0ybrVbrar7/rp/gFBo6IOr5+fTrrSb+I5xHZsG64WR+x1LHp8QoDgLXa
   J00ICX/m1TUO5WGKNHxyCMAkMwxN4+H+QR9JMcs8PEzIaBk7ezmFiyIq9
   S63OoW66r/corQB55NqAaSu7ggF9t1Y5QEJIcmpe5P0T6Lvuo+utkMrmG
   3ycGTOn9qo7qjHpx1iNxggOP+L8RtcF9xzAjuKr2jPLoFYgQDOXH2NcBE
   hh6wD0Tw5ANuhOwFO6J9FujV0QxAfIbKetvvo07K3ulBH2/tX1HgmCOkW
   w==;
X-CSE-ConnectionGUID: faBqBjWoQBWlagaVW71VMA==
X-CSE-MsgGUID: ApUAbsLxSeKbgamBfDrcdw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7132078"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7132078"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 01:11:03 -0800
X-CSE-ConnectionGUID: 8dO3ib+3RG6Lxwj1Qp4LrA==
X-CSE-MsgGUID: qoAw4YwFTnaqPOe7eOYWRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19799319"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 01:11:04 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 01:11:03 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 01:11:03 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.48) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 01:11:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s58y/ldsbIrmOVtLC3NVkxYUTZ6ys4hcJmk0ApLONGlxO1z+Uj24FKK0LOagjLG3OLhuRFp/0XixfJfL958sn3/465fVfpTzv5/ibuHHuCrfZ0itcW4UK3v/ZZKDC1Fls2z0pO4/0Uq/SQyk/5ZcSe5vXxplUVt4VbC0oeTKHoPYlW/GIO9gjJoOPnjsF6LMFdgHX/dmMl8IVYpsq3aP6roHKWnIphotx2LRZZsSBsBZg4EdEHVnlLRkYH8Jbw8LRUg8P9T273yUf5D8EDVk9IIKpiQdVjAp1cEbolPMVYY6HpvL3l4IzbwDcjnXR5f/JGZP5v/DWSUlAT7lpS5C2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0ilTXkbX0sQ/TIwWB4Q5gs970T1CMlwvfhfMtOXc21A=;
 b=Jcveiqe03BRo+7lXKe2blATrHFePMCMNSOeTauWcAdNXiOHIOl2O9OIYWp+bFMMZnuLfS27yKnue3i6KDSTMXO3FR9GvgahXRwNPR/+hMVOxetBux4tc36e/C3gfUY3jd8J7oWvnZvxm6m3DObBlJVI8IFyg7VtKTCWXg8/UNLpxaBD1E36RCVm4qCKdvEBjOLEBDjKxLbMSJZHPYjrOv3uPGcJca6djCowZZd55XcKERsmcae0PJ0Uxi+Op2Z9oBDoTsbTEuZH0J2tBrsL8TBZoqFPYeQgFsvt9EmQvoxX2EN43m/PUIdljFvLF9AY48+H+2FC1TtPLtguo0rRNLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 PH0PR11MB5831.namprd11.prod.outlook.com (2603:10b6:510:14b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 09:10:52 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 09:10:52 +0000
Date: Wed, 23 Dec 2026 16:59:56 +0800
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
	<donet.tom@oss.qualcomm.com>
Subject: Re: [PATCH 5/6] sched/cache: Account hint faults to the footprint as
 they arrive
Message-ID: <ayuNjMwvL1Ycn4en@chenyu-dev>
References: <cover.1796981894.git.yu.c.chen@intel.com>
 <6206145bdb532fa2ead200a35f05a065c1b5fd5a.1796981894.git.yu.c.chen@intel.com>
 <36aa40f5-13c9-42dd-b820-c4c8d9dd66b0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <36aa40f5-13c9-42dd-b820-c4c8d9dd66b0@oss.qualcomm.com>
X-ClientProxiedBy: SG2PR03CA0121.apcprd03.prod.outlook.com
 (2603:1096:4:182::21) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|PH0PR11MB5831:EE_
X-MS-Office365-Filtering-Correlation-Id: 3112099b-7c36-43de-e5db-08df60d4a41b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: OwxG1LE6z3wxfP+sSc5wPVSzVJReyjf2fB2mWugvMp8rcvBH2aa2Z/A+VoTRe88s9FM9/tLL0NbjadVK+SN6RWjK0xgqPdvgJHIPPs2MiR6itjG6xi/ApqMOERH5tePCueq/xECQ0/AZjKYksM1ddfxKgSyzylbaASBYoOXvRh9a+z7sFj2FZ0a0spxdglRz34G6sbza1ROVH3RlEkmZvZ1u/ehIw0Bew2STxc3xgD4eJBXqMzjafDCcLXNTBho6228ZZZ8na2eb6+/sRh5JyCb2LkPsIc7wTi4hFjZ/wjgtbMVJxBkrhsrG5g1a8e1gG7B1s8YVFktZ6+uRLCNJ8A4IwrYlgiAW5FtK9Z7wuhEcEOX2f1F+r3K0oREV+6tCIZpPY6a4DHLrhpCGDj3vK4TxFNi4p+F3i8pIJDaJhLneRo4GJAcw9yXUfU9O4MTXVjbVlpJeAFF1x/mzyOATfpTBXmcatw7JKB0KFVArhYnXNi8Ugd68PYQZ9cQKOU/c8V7bOXoPZVbC7nX1+iwMXaG8N9attSBfvjW5zrSd9LsO0Oueh7SpGtckIrEI1WNXhND9jiUYkDu2P5fLhnR4HI4xQHkU52OAXqvcBjsmEqZWLmL5r0xVuUIjMPGINeLOkkIH4ATOf9yMUvaboaM0b7JMOrZzQk5O5cFgJpFRloY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eFRhWSt5cmZjZWpjNUdNSVE2cWtrdFhSVmtKazVJemV0N1l1NGNaWGpUTkpO?=
 =?utf-8?B?K2lpOGFOWkhwRGN3Y1BZWUpYV1NzdkJCY0oyUS9DSzdUWlgvenAxWnlmT2F1?=
 =?utf-8?B?UkhBeGZ3TzBodGJXV01hbm0wbms4QUpxN3lPanV3cmJEbVVHRk96allyRWMy?=
 =?utf-8?B?VmFtVjNQdFJEa1lqMWE3WDhWTldFTkxwVTVJeGtTSjV0ZDh0RUVHYWZlRTZ5?=
 =?utf-8?B?Sy9UdmsyTkIrS2lYZmFBMUt6bTZQQUFhK0tDWWZIcUF0ZmttZmo5R21nSGhh?=
 =?utf-8?B?WDdIUlVqN1cveSt6NzRQeFFNQjhyc29GMW1USGNCYmswMnljVU1ZY3FLcDlH?=
 =?utf-8?B?bzlPd0ErbjVLUmJjWlE5M0Y4aXNrV29ZNXJjNTZxWDRqdW1kK25ocFFFajBp?=
 =?utf-8?B?NnBYWTh4djREMzd1Uk5sOUdyRDgveFgyK0JndThaWmNZa2VtMmhYQlpmWXVU?=
 =?utf-8?B?RlJPVWZjWjdId3cwd3Q0SEJINnBxNHBNdDczS0lWaVYyTWZhUm1uYkpaZGIz?=
 =?utf-8?B?ZUJ3REk0eUEzOCtaamRPN1R1aXc5anFMbHBFUlk5QTJMVVhMWVk5cXFGMVlk?=
 =?utf-8?B?WDhxVU5ITVFUQi9qamN3V05zR1p4V2gwOTVKOHJKNlZyS0ErektEYnBYbHA1?=
 =?utf-8?B?THcwSmxibzA2TzlVbUVobU5RQ3lXbU13UFNVZXh3dlNPZ3h4d3k3d00yM3Y3?=
 =?utf-8?B?SUJ2eXpwOGpnUEZHeXdyWXMzN1hiNXFyRGZVeURzU1JlcWZrSlRRYXA1NXYv?=
 =?utf-8?B?U1ZlY0ZOQkFCaWZYQldSNWU5cm52Q1RMUkVTY1M1S0lnZDBqZzlzYnpGMFlI?=
 =?utf-8?B?M0d1Qmd2eXpIMGk3VlcvK2RWcG9STUFIS080Ry9KYVg2MW5TOVdQOTZaVEpF?=
 =?utf-8?B?WXBtd3JpQi95QnZUaWllSUYxWEU0U0xSczJBTUR6T3VTK0xOQUpDZnQvaEMr?=
 =?utf-8?B?aHkwUWVGMlRCL1UvK3phaHQzSmRYd0x3azNtWGwzSXJMRFB3eUVsUksvK0Zt?=
 =?utf-8?B?MDdRb1JkQ1V5WStGalFQTWpWRWY5cUJDNlZYcXVmOHdKOUljNUcyNFMvc0Ra?=
 =?utf-8?B?dWxsai9GeUlnQVBjN2R3L29DWUNtMTk3b0I4NXlNMEppQXRMZnVsSjd1S1Yy?=
 =?utf-8?B?VGluOUF4eUhJU21aTEtsK3dKK1V0dkYwSE9SR2lqUTFOSHpQZzEzNVBRL0hD?=
 =?utf-8?B?UFhudmNzSWs0WkNCclBoV05IbVJhdmVCS0RPY0hwaElaMHpKRGNRMEJERkxl?=
 =?utf-8?B?Yi9BcWQrTHhncGZKNkZxY0l1YTRVb2Uzb0FkeXFsK1RDdFMvT1BKMEZqTU9R?=
 =?utf-8?B?djlCN04xUEdKVG5jbkJON09tMkZkUHpZSk80cTBiWURmeG5FalcxcG1abHQr?=
 =?utf-8?B?clMwWHdVajBsVDZNWXpGdEJ4ZUQ2d1hZY1pkODdGSUFRV0ZScG9SbW45VVl3?=
 =?utf-8?B?UzY3MDlkR3pqVklKV01xRTM4N3MzRnNGeGcwWHgwb1FQRWJaaC9JQnZQQXNh?=
 =?utf-8?B?dHNTUm5CNzk1WExjYVVOYzVHRVJnMXk5eTRpbGYzSGxJclZJamVwOCs0VWdJ?=
 =?utf-8?B?c0oxTTlhS1liUkZqcXQ4a1VWUUpWUEMzYm5WN2ZXSEJUVXNkNW8waDd0QW95?=
 =?utf-8?B?UTlLWXRDYzlFcmRsVnRjNm5jVHpRSTg5M1NFb1lRMGhxNjJoZnZRS2tVVHZT?=
 =?utf-8?B?dk1zYmVGSk9IMlVTNjJKSXJGSXV3dVkxckF6TzVkNGZ6cldxMTh5MCtFblBD?=
 =?utf-8?B?VW43clpMdjlsN2pITy9NN1oxVVZoa1BTdmJZQi9kR1I5R2dtOEtCeG83Sm5V?=
 =?utf-8?B?eWpBTjRWV21va25neWFSS3ZITmxhNWRuUXMyLy92dWY5Y1FZZ2NtNUVxME9G?=
 =?utf-8?B?Y0tKM0EwcDZ1eURKb29ESUlHTkRLSDdhSm8xd2F4M0kvallSV1FobXFySEYr?=
 =?utf-8?B?TkZXeFUzMlg3bjZHTHMxdENwbVVKdXJwTUZhWEpPSWQ2bzJ5RzJuMGh2bGkz?=
 =?utf-8?B?WkpBTlFuaFpLMnJGWHZyQXp5Tmp1QTRCMHBmRWVJQmFNcFlsTzhkRWRGbEdu?=
 =?utf-8?B?NVNNYVA1UnVhWlI4VngxeWJHZUN1blR5SEZFc2tUMFVQZTViK2kyM0VNMm1G?=
 =?utf-8?B?VENhc0VLOG51ZFdIaE50K1BLWHRXVXRwSW1KZjRhWVY2ZE1CcnhPSXUrVmdE?=
 =?utf-8?B?VUlVemVrUlBReGNDK25HREZCRmQ1ZUluNFlRNmhIbTlTUVF6c0d0ejMwdFdv?=
 =?utf-8?B?MkNkVjZoRm9lWUVOdDJzanJDY2k3QzBWTU9RY2E2OCtKckRhR2Q3TGxEYkpE?=
 =?utf-8?B?aTVlMmlGK2tkWGN1VWFJdll5NXErT1g0LzIyaEZiSDZtVmZhWFhidz09?=
X-Exchange-RoutingPolicyChecked: niDFFJHPKD6mbIjbGNgr6GsrFku6X1ZBXO/N7jdUwwo88kd0nO+DciNNrdOEixJFklX6wk/lSd2ZR3dX5hQaXqWwcWBp50xCibcMHP1Ob3Oq31iFjvp1F9YB+s60496rYC69rw1RuwnrTMO39vv/ylkeXNXB1mAOglQE8xWxlRX3cT1kX5tgfdT4YmhuqZAbktWnZdqdU4nTUn8KTa0NY1fbgrWQoRjk6v7jdPPD4/Pn8te6K2Eonk5BkHGMj5CbLFwgYQGy2rjMDgaE1msTbud2gTbcbzkuz6ZsRN7ShYqL62zelxV2yew1XPZk1BJLstP2p6lJaUpkicOGAy8w3Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3112099b-7c36-43de-e5db-08df60d4a41b
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 09:10:51.4413
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iBH9EfLES7OVwdKHUUs8kNuG/Ss3QuN/JdVxSnuCjYChVS2Zwz3jisWRMQIDQsAootxK3meNQo0g+gg8hY4r1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5831
X-OriginatorOrg: intel.com

Hi Jithu,

On Tue, Dec 22, 2026 at 06:32:44PM -0800, Jithu Joseph wrote:
> Hi Chen Yu,
> 
> On 12/11/2026 9:07 AM, Chen Yu wrote:
> > From: Tim Chen <tim.c.chen@linux.intel.com>
> > 
> > Problem Statement:
> > Jirka Hladky reported that NAS MG Class D (112 threads) ran 65%
> > slower with Cache-Aware-Scheduling on a two-socket Sierra Forest
> > system. Jirka has traced the issue to the Cache-Aware-Scheduling
> > footprint calculation, which keeps reporting 0 during the test.
> > Thus NAS MG is always saturated on one socket, which causes performance
> > degradation. The footprint remains 0 because a full VMA list sweep
> > takes 30 to 40 seconds for NAS MG, which is longer than the real duration
> > of NAS MG. As the footprint of a cache group only changes after a full
> > VMA list sweep in task_numa_placement(), the footprint remains 0 for
> > NAS MG. In summary, Cache-Aware-Scheduling loses track of the footprint
> > between VMA sweeps performed by NUMA balancing.
> > 
> > Proposal:
> > Add a temporary per-task window that saves the NUMA page faults since
> > the last VMA list sweep and accumulates all the faults into a matching
> > group. task_numa_fault() adds the pages in batches of 512 pages (one THP)
> > so as to reduce the frequency of writes to the group's shared footprint.
> > After each VMA sweep completes, clear the task's window faults, and
> > subtract the task's window from the group window sum.
> > 
> > The following shows where the footprint comes from, for one task p:
> > 
> >         task_numa_fault(pages)
> >           |                  |
> >           v                  v
> >       p->batch          p->numa_faults[MEMBUF]
> >           | >= 512           | placement
> >           v                  v
> >      p->contrib         p->total_numa_faults
> >           |                  |
> >           v                  v
> >   grp->footprint_pending  grp->footprint
> >          (window W)        (history H)
> > 
> > At task_numa_placement() p->contrib is taken out of
> > footprint_pending, its pages are already in MEMBUF and so in the history.
> > 
> > What exceed_llc_capacity() uses:
> > 
> >   grp->footprint (H) ------------------>+
> >                                         |--> max() --> footprint
> >   H / 2 + grp->footprint_pending (W) -->+
> > 
> > exceed_llc_capacity() compares max(history, history / 2 + window): the
> > history, or its value at the next boundary if no more faults arrive. The
> > estimate is the growing window during the first sweep and a flat 2B once
> > converged, for B pages touched per sweep. The sum of the two would count
> > the current sweep twice and ramp from 2B to 3B within every sweep.
> > 
> 
> Above you say that the estimate converges to a flat 2B for B pages touched per sweep. Since that value is compared with the LLC as is,
> exceed_llc_capacity() starts returning true once the process's actual memory reaches about half of the LLC. 
> 
> This contradicts the comment in exceed_llc_capacity() (This comment is not captured in this patch's diff , but it appears where indicated below ):
> 
> <snip>
> 		 * Suppose the L3 size is 32MB. If the
> 		 * llc_aggr_tolerance is 1:
> 		 * When the footprint is larger than 32MB, the
> 		 * process is regarded as exceeding the LLC
> 		 * capacity ..
> </snip>
> 
> I could see the 2× in practice on my emulation runs. A 4-thread process repeatedly
> writing a shared 8/16/24 MiB working set gives a converged grp->footprint of
> 16.5/35.4/53.2 MiB (2.06–2.22×), and a 48 MiB working set is rejected against a
> 64 MiB L3 config ("measured on v7.4-rc7 with a tracepoint exposing grp->footprint;)
> 
> Is the comment wrong, i.e. is tripping at about half the LLC intended? Or should the
> converged footprint be scaled down (for example, comparing H/2) so that everything is
> on the B scale ?
>

Thanks very much for taking a look and for the test. This 2x factor was to align
with/monitor the NUMA balancing's p->total_numa_faults calculation. It is not a
standard EWMA:

diff = p->numa_faults[membuf_idx] - p->numa_faults[mem_idx] / 2;
p->total_numa_faults += diff;

which is:

new = old/2 + buf

So the converged value is 2 times the real faults. For NUMA balancing, that is not
a problem, because the values are compared with each other using faults. For
cache-aware scheduling, this might overestimate the footprint, as you said. Either
we can adjust it via:

return ((llc * 2 * (u64)scale) < (footprint * PAGE_SIZE))

or we can adjust the comment to keep the conservative aggregation and let the scale
take effect - I would prefer the latter, considering the risk of overaggregation for
memory-intensive workloads. Please let me know if it is OK for me to add a patch
with your authorship for this comment fix.

thanks,
Chenyu
