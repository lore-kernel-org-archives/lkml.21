Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797849862;
	b=rYPzQuiXmf89ftOKsK25FE+mbc1uWWpycBnUiQdKQPzxzdNU5Y14hW641d3Pq9rso193
	 YGmwJ3Ol/569L0mHIeuFkachjJd7l6DILsBX+aEv2rdwsnRpCaY+WjOqZa6Erg9W3o3ij
	 dpV3qEFpZnGKQy6pY4MIR6QWGkShfwPubyymkSJcVVbC+LHcszH5CYct9te2S55Ab/ivj
	 pbTF5xImM/rNdhuOxg6dwXdH5tBk1rHGJITxQdLuV4SKFp0ImsU8c2F2N7nqsG5JNbjth
	 Ez7yEmovziEWTBHAecVw/lcwwAAxO4TDwaJPYwEBR4fus2yx1qPGQ5ejduQN1l1tR3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849862;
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
	bh=btKv9X85H40Dx1Cp+u696z/oKqy+XiziuJekp9R+QqA=;
	b=0fe+caf3m1/9g9xaDmGVo0oRxOpM0voNwYYsm6hlGwmuST/BMAM6GAgxhiSewqZwKrPZ
	 BqlzLfrqFzpr64b4mHqyEoDKebCbbPOeJnR5SUk5eSdYEf6zhi4NAU9mcZSzEHhOr5SGg
	 nXtRPOSd+nC4or7IP1mMaL5SHGXPOmrV+lrP4ELSCfrTlZSuoCzaKA5G+0G0X+xj5KsjJ
	 PJYdgK7+Oxyjjx+gkiFHCwVdFAZOkl2Pu3KeNpG3dWxKIghzlTiTBmOkUV3MV+EwQr5Qd
	 FLAnCKjcmYVMO4YD1YqfyKLI6dWLUEa0nzDtJUfsxyIiqPFXe7HNsFOscNx4vB7JfYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QNjcrKZg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3C2606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QNjcrKZg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797849862; x=1829385862;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=btKv9X85H40Dx1Cp+u696z/oKqy+XiziuJekp9R+QqA=;
  b=QNjcrKZgKIWs29MhLuIzOU+wPuNwlcm/R5kf+3thV+Pr6DIeWhJKHJdl
   FC5lhKbNXMwkay3tWioVNzY5BkPbBSXFEGR/WOiOlBNOJpkaexE0ESzL2
   RMNIQY30OivWUObN9YrH0cRCgEigb5EuFwp53bGK9XuR8C3MqRfntrIXV
   /pIC+f3M2X4Ud6T5TDJN7Q51YeQRGOVVXfHZVpUwbDmpX1pZTeQUL+uoi
   uditOJ22ZE1WyW7PwIZx3Q/RsxNaE6lrBNtxAvm1ZcULyv3zXLdnDNDzR
   r9q+eZFefQSgXydYsaCtzNOfnZikdyqhQmLITnAW4ezhISmvClNnz+tKr
   Q==;
X-CSE-ConnectionGUID: BMs379qaRRChEWcVpBmXOg==
X-CSE-MsgGUID: QIELYn85Q9CQzOlFAKh8tw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6866245"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6866245"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:44:21 -0800
X-CSE-ConnectionGUID: oKbR03r1TvuO6GMdcI9Xnw==
X-CSE-MsgGUID: IL9k1MNYQ/Sxoww8CRJZYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20661555"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:44:21 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 02:44:19 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 02:44:19 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.70) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 02:44:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vkJv5u0lVPP/lcEQDhKcj9FKEs+aKXEnZPJTJXinIdNZ40ONZ7oUQwUBD8p2DjGO5s35nrRyjm1taxpZb8lc64BftcSMMmDK0S13L++JswTYgKJtVu8DfJUQtNKsjIvEvadIZBlZwwRsraFkA0akXz/IfDN/OpZW4TW9Lsdt6tzzvvqSLjCDgEpDl4R+iJSndwbbybOcStthJPdlqnygrcWl4CZCJYbhrVgC4DwF7FhKCBe6fYyb4eOZzwbkGi/HC7aeS6q6Elr7GTEvBO0tKISJ0sgLRzXnKRfO01njlIuLpbqNs0Xro2vpie+Gw1HKO3ODNXhcaOUDb5I9V6WNRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=btKv9X85H40Dx1Cp+u696z/oKqy+XiziuJekp9R+QqA=;
 b=yl7gfwhzE05sFFRH/xx+0tufrX926p4kFM5zE89iPhX0gVZJ0f476ENsH3Jd2ZLOVpOLaAmHVaHo7YqyVHFu6uvOlctHzhAFkueERwacNCsrly3NVOXuajiqjwi2G4auqoaNkcTBjYr34gOX4Mwz46mWdl/A774LsbJZdSa69oQ/PPcCob7GD6vFiSfndy1Ib9dHJ/U0iC5Uj6ctncUnXq7/Q6Xvz0jYOWvOM/xpQKH0HF7VGpvronBuje3itMmmHjJ4Yx4uY0cMWYSaTsRhVz2aePZKH+inTPkkaYElfRKcV53eQzNsbSgFtoz27yNXGRK7hCyF2T4eCiBLzkt8Jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 PH8PR11MB6975.namprd11.prod.outlook.com (2603:10b6:510:224::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 10:44:16 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:44:16 +0000
Date: Mon, 21 Dec 2026 18:33:20 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Madadi Vineeth Reddy <vineethr@linux.ibm.com>
CC: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, "Mel
 Gorman" <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, Shubhang Kaushik <sh@gentwo.org>,
	"Zhan Xusheng" <zhanxusheng1024@gmail.com>, Kayra Cizmeci
	<kayracizmeci@gmail.com>, <linux-kernel@vger.kernel.org>
Subject: Re: [RFC PATCH 3/4] sched/fair: Place a stable wakeup pair on one
 SMT core
Message-ID: <aykAcFWyP+8Ofj13@chenyu-dev>
References: <20261221041647.65688-1-vineethr@linux.ibm.com>
 <20261221041647.65688-4-vineethr@linux.ibm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221041647.65688-4-vineethr@linux.ibm.com>
X-ClientProxiedBy: SG2P153CA0054.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::23)
 To DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19)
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|PH8PR11MB6975:EE_
X-MS-Office365-Filtering-Correlation-Id: f4be8bf2-13ea-4c83-ada7-08df5f4f5bf1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261102123227099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7b4HTzSMcoYL9Ahu2RpKEHLGzWp7cJQXgGk//xJ7XLVd0ZfXwGyAwkMVE/xmrhCpj2465ZFeg6pdi76k0Dqx+H8DO7Ne1DoeAezBH1ctoJ47rwQTL19I2WRGzLa1nCIK0Zwa8HFtaBe5rlnXcOBcVbF7xqUeAjMLAIJFIjdNAkcJFtFFlQkyZzn3r3B0A6RcCVv5vEnNsuErrTLimXmhL7m6seBuYdJPPkGQNHgbvflwxewmrVgASuZiuPMwI4YVLF0095ZrgeTVxO9RcqSZ0Aa9tHznvP0RWJb9UOpuskmRumv5LNxHrNIj7gx726V0A9EaNA65XNywp9QIS0yOMKJnxpBlTNChhq98AiQEqYwqlOCAw8Kpq/+aBkYjQWwR9zNz29kkdt96yvZuL4csDk9mhOqBL87cQS1L1Ewqy0j9kvVTwTllgTp8hEbW5bFS/a4Y2grpPHvjJnlkF8FVhSNt68QQrn2pbqxNMTu0oZPUBl9Y2tBooHX5lX8eZholWAN2j6gxc7jcuzh02zmPYY4PnYxKs3ESXMn9vk3z8svuEN6BIXSCrVqa/3rxqGZjZm/K9NaO+YWefHLYQs/GCgLdYkzIGq5HKNT1UKzL0wZCAikRjwCmQ1bLgU7JyI4vkQKtEtUSEDHlrr3moCNu3lVWIuPOSb1UqcxzkxblZQk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261102123227099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6W0GzuQyKNAA2SH0sDeNfT7eqRw2BnfX2Fx4JCJMwoIn5TjwFYHR5vwEmril?=
 =?us-ascii?Q?1IcmHyMPOjiblAClL9hzIx+0aH2wvN5eXD2iF7cYcHKC1w/7NGtW8m7QOWgK?=
 =?us-ascii?Q?9/xN5XcHF6PjvMxxBnmkRLd19jyCta9LxZLA+ZlaGctGh4+utSNc/nAhUJX+?=
 =?us-ascii?Q?tlBEU/6XXAaJo0OnmQe7h/xP3qNOpKJ0g5N+TxDcJX9MpYLru0hGCtcGCoEp?=
 =?us-ascii?Q?RTYkjrv55FicW0UqMUg4GhqPtIJEGsf5yoq7Or0+p1IiVwERCC8kP0zpEtjS?=
 =?us-ascii?Q?TNIsK0QXh+6pQI4szq+a3lh08yaV7nSgMtgQIYvDiNdOr+vA+IaGatd0IrPd?=
 =?us-ascii?Q?hJG8ZzTRn3+HISdksvQiNFJ00VggB3MSnqRhgqGksIfj1Og1XrwjnIPUWYQ+?=
 =?us-ascii?Q?j7C0lHaoY8JxyXdnqAaTtkE6TC8IIdYPmN/zeDrmInnJ7w3zk8N62lrNlDYz?=
 =?us-ascii?Q?1s5pwnVwjKqrsRZW/SQOWFaifeOavnnd9EG2XARAOaLnkIJbQ/PXYCtyHyo/?=
 =?us-ascii?Q?4Z4jwLRdOexpSFX96qZa8iyWE+cSbMTlMaKwF64gP+wsucSRzl0uPMPUXPY+?=
 =?us-ascii?Q?X2ExCsgoQG2QUPgXR93wkwl7Z2OtQPD7IFHVnLoiMGvNu2DfxKkC9eenV0d7?=
 =?us-ascii?Q?tcVH9jguqXX4AodFQyNtv7JW2oHOvHcJtkjHskSUW8XFdD/l2Iq8AtRzCt+n?=
 =?us-ascii?Q?vs9CdZRDGkFrRgp8oVbERGNBxobwqfcC/PzrTT5uUoFIiY9u33OOzRDy7fk4?=
 =?us-ascii?Q?/rWJR4SN+4YJADjYGiI65aYPfobKB+1XEDkjPChuxegBiccOhFCbxbQD1K3U?=
 =?us-ascii?Q?spUFk5wOg7U7CxHE0wnNH1xJi82YYguUrzh3G9aH7mHFrL7z/74YqRc0Hyui?=
 =?us-ascii?Q?c7g8y51OJRSU4o6WYkmu+V40Jc0jSeASYwaqkvS8nsGbFT1lzP61lJOmJJqz?=
 =?us-ascii?Q?PmZk7QrVkPSZOOZQ4Sma3caspFZUBapsS6/ketFq71BawTv21wBOSeoHnMbh?=
 =?us-ascii?Q?50xxO9AJRXkMbad+JfatyWQGAfMqtrZs9veF7IYh4f3CTNJC3myEldMWUyP0?=
 =?us-ascii?Q?3jjIPXsdOs6mAm/DkBVJ82DDbKZRdEbGctQh13TCVOa4HmxNFvNIrnyda6Eh?=
 =?us-ascii?Q?ahtHWbVIFoyk2A4vQpqFnl9SzUIdyZynFUukahPimL/oP1abclrvsIJNtH44?=
 =?us-ascii?Q?qhwZbksrhtECDMyrTQyJU3zlEpqtvO5eo9+IrwE4vcDB0hEiZ2W291chrk0d?=
 =?us-ascii?Q?LkuM3586xCfOkEt1C4tnWwnMY9tZJbBcEfUs+I65+R5tFkHmgKy4ulO40krz?=
 =?us-ascii?Q?aFQ2FLQqLVvlM75xCwLcfUlWRaAoT0wY7lHq6YH2VUw1kY/uHLhzNro0+GQ3?=
 =?us-ascii?Q?MFdKERMsA1MgkWIirg7ZUu/c+71ULroDvNa5+4BQ7614yKG2eopw6NnqoRe6?=
 =?us-ascii?Q?EAGyOuVBSC/nXYctQhFSQ+8wD4RuQ7NimABV8joJTIJs/ofKl24wN0lZwZxS?=
 =?us-ascii?Q?bxhmhoVfxPp2/dZOrdNEDRVj1l1r1+dkD99RT5epp0dAB7hjttr+XntPBIxT?=
 =?us-ascii?Q?wJgNrL148gazn4+9t58+zYab1Wd094UVPtbEckQgUXDtJA+uRkM6R7oMI7RV?=
 =?us-ascii?Q?aXYLfw4Z29BV8zCujr491n1Gdw0KrZcXfYx1t7R/psY17u1M0HOwB2SlwtDA?=
 =?us-ascii?Q?6OyAIURulnfi03MxMdCf0c9QiRTaGSwivUINbxzFO1Dsme0w3XR0BZpMyH2s?=
 =?us-ascii?Q?YNfUUjL1hg=3D=3D?=
X-Exchange-RoutingPolicyChecked: CnBKMIn/JsDSSoa+5qpUn9r4M5FYpD4tioK+G1fYTzVGG+SMsXmatlzYHqJYhNQzLFPk9GIUyMe8ZcedUAydOaLF/54G4v8Q71kAZ2An0aJ4P+fJU2HwSG487gRraLuEkyDTrrkjHLJ7ajM9OITPtyKOWK6lrCT2Fkf9Jbg2ZawRYFiMr87wiIGNaBmJctwZyUN9uWoz1/DL3giGCz21rOqT9E6ONvRWWLlN7bsIN9z+oS4yfnfrhSXsGLD2dAxeSlxHtmNfdCHJ8ZN/326Vb0kYar0E7AvtCPLaRW5mIvihDO1UBmPirvdCM0i6FTXT6gQ6ObSE5bdJ1b9pEhl74A==
X-MS-Exchange-CrossTenant-Network-Message-Id: f4be8bf2-13ea-4c83-ada7-08df5f4f5bf1
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 10:44:16.3417
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y1IuLW4rN1adaGql58b/7D/gYNg7MAyH3P57UePvodG9bao09A+2mKhkK346BeHwqGYYjy7CB2xHxjHDy7vgTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6975
X-OriginatorOrg: intel.com

On Mon, Dec 21, 2026 at 09:46:46AM +0530, Madadi Vineeth Reddy wrote:
> When two tasks hand work back and forth, running the wakee on an idle
> SMT sibling of the waker lets it read what the waker just wrote from the
> core's own L1/L2 caches. select_idle_sibling() returns prev_cpu when it
> shares the LLC and is idle. So, a pair that starts on two cores stay on
> those two cores. WF_SYNC cannot be used for such cases as it is
> clarified that it's just a hint that waker sleep soon. See commit
> 627ea30aca3b("sched/wait: Clarify WF_SYNC wakeup semantics").
> 
> Sharing a core also has a cost. After each wakeup, until the waker
> blocks, both tasks run on the same core slowing each other. It is also
> not useful when wakee does little work per wakeup.
> 
> Decide from measured behaviour instead. Place the wakee on waker's core
> only if:
> 
> (1) Waker and wakee form a stable pair by waking each other.
> (2) They take turns. util(waker)+util(wakee)<=1.25*SCHED_CAPACITY_SCALE;
> (3) the wakee's average CPU time per activation is at least
>      wake_pair_ratio (default 4) times the waker's overlap.
> 
> Signed-off-by: Madadi Vineeth Reddy <vineethr@linux.ibm.com>
> ---
>  include/linux/sched.h   |   2 +
>  kernel/sched/core.c     |   2 +
>  kernel/sched/debug.c    |   1 +
>  kernel/sched/fair.c     | 106 +++++++++++++++++++++++++++++++++++++++-
>  kernel/sched/features.h |   8 +++
>  kernel/sched/sched.h    |   1 +
>  6 files changed, 118 insertions(+), 2 deletions(-)
> 
> diff --git a/include/linux/sched.h b/include/linux/sched.h
> index 83ec25e09439..07ba7f873deb 100644
> --- a/include/linux/sched.h
> +++ b/include/linux/sched.h
> @@ -877,7 +877,9 @@ struct task_struct {
>  	unsigned long			wakee_flip_decay_ts;
>  	struct task_struct		*last_wakee;
>  	u64				pair_last_runtime;
> +	u64				pair_wake_ts;
>  	u32				pair_avg_run;
> +	u32				pair_avg_overlap;
>  	u8				pair_nr_runs;
>  	u8				pair_repeat;
>  
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index b9d9858e6a8d..75b94c8aadeb 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -4674,7 +4674,9 @@ static void __sched_fork(u64 clone_flags, struct task_struct *p)
>  	p->se.prev_sum_exec_runtime	= 0;
>  	p->se.nr_migrations		= 0;
>  	p->pair_last_runtime		= 0;
> +	p->pair_wake_ts			= 0;
>  	p->pair_avg_run			= 0;
> +	p->pair_avg_overlap		= 0;
>  	p->pair_nr_runs			= 0;
>  	p->pair_repeat			= 0;
>  	p->se.vruntime			= 0;
> diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
> index ae221bf214e3..073957fba26f 100644
> --- a/kernel/sched/debug.c
> +++ b/kernel/sched/debug.c
> @@ -762,6 +762,7 @@ static __init int sched_init_debug(void)
>  
>  	debugfs_create_file("tunable_scaling", 0644, debugfs_sched, NULL, &sched_scaling_fops);
>  	debugfs_create_u32("migration_cost_ns", 0644, debugfs_sched, &sysctl_sched_migration_cost);
> +	debugfs_create_u32("wake_pair_ratio", 0644, debugfs_sched, &sysctl_sched_wake_pair_ratio);
>  	debugfs_create_u32("nr_migrate", 0644, debugfs_sched, &sysctl_sched_nr_migrate);
>  
>  	sched_domains_mutex_lock();
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 061a8f553a10..dcc6d7624197 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -87,6 +87,8 @@ static unsigned int normalized_sysctl_sched_base_slice	= 700000ULL;
>  
>  __read_mostly unsigned int sysctl_sched_migration_cost	= 500000UL;
>  
> +__read_mostly unsigned int sysctl_sched_wake_pair_ratio	= 4;
> +
>  static int __init setup_sched_thermal_decay_shift(char *str)
>  {
>  	pr_warn("Ignoring the deprecated sched_thermal_decay_shift= option\n");
> @@ -8373,7 +8375,8 @@ static void dequeue_hierarchy(struct task_struct *p, int flags)
>  
>  static inline bool wake_pair_enabled(void)
>  {
> -	return sched_smt_active() && !sched_asym_cpucap_active();
> +	return sched_feat(WAKE_PAIR_CORE) && sched_smt_active() &&
> +		!sched_asym_cpucap_active();
>  }
>  
>  /*
> @@ -8408,6 +8411,12 @@ static void wake_pair_sleep(struct task_struct *p)
>  			p->pair_nr_runs++;
>  	}
>  	p->pair_last_runtime = runtime;
> +
> +	/* If @p timed a wakeup of its partner, that overlap ended too. */
> +	if (p->pair_wake_ts) {
> +		wake_pair_avg(&p->pair_avg_overlap, local_clock() - p->pair_wake_ts, false);

When p wakes up the wakee p1 in wake_pair_core(), p->pair_wake_ts was read on
a CPU that is not guaranteed to be the same CPU on which p is blocked in wake_pair_sleep().
To avoid overflow, maybe use max(local_clock() - p->pair_wake_ts, 0) above?

> +		p->pair_wake_ts = 0;
> +	}
>  }
>  
>  /*
> @@ -10043,6 +10052,90 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
>  	return target;
>  }
>  
> +/*
> + * Find an idle SMT sibling of the waker on target, only when the rest of its
> + * core is idle: the waker is alone on its CPU, so once it blocks the whole
> + * core runs only the wakee.
> + */
> +static int select_idle_waker_core(struct task_struct *p, int target)
> +{
> +	struct sched_domain *sd;
> +	int cpu, idle_cpu = -1;
> +
> +	sd = rcu_dereference_all(per_cpu(sd_llc, target));
> +	if (!sd)
> +		return -1;
> +
> +	for_each_cpu(cpu, cpu_smt_mask(target)) {
> +		if (cpu == target)
> +			continue;
> +
> +		if (!available_idle_cpu(cpu))
> +			return -1;
> +
> +		/* Due to isolcpus, not all siblings need be in the LLC domain. */
> +		if (idle_cpu == -1 &&
> +		    cpumask_test_cpu(cpu, sched_domain_span(sd)) &&
> +		    cpumask_test_cpu(cpu, p->cpus_ptr) &&
> +		    sched_cpu_cookie_match(cpu_rq(cpu), p))
> +			idle_cpu = cpu;
> +	}
> +
> +	return idle_cpu;
> +}
> +
> +/*
> + * Sharing a core lets the wakee read what the waker just wrote from the
> + * core's own caches, but after every wakeup both run on the core for a
> + * while, each slower. That pays off only when
> + *  (1) the two tasks wake each other, back and forth,
> + *  (2) they take turns rather than run at the same time, and
> + *  (3) once woken, the wakee runs much longer than the waker keeps running.
> + * All three are measured; WF_SYNC is not used.
> + */
> +static bool wake_pair_core(struct task_struct *p, int prev_cpu, int new_cpu,
> +			   int cpu, bool want_affine)
> +{
> +	struct rq *rq = cpu_rq(cpu);
> +	unsigned int ratio;
> +	u64 overlap;
> +
> +	if (current->sched_class != &fair_sched_class)
> +		return false;
> +
> +	if (current->pair_repeat < WAKE_PAIR_MIN_REPEAT ||
> +	    READ_ONCE(p->last_wakee) != current ||
> +	    READ_ONCE(p->pair_repeat) < WAKE_PAIR_MIN_REPEAT)
> +		return false;
> +
> +	if (!current->pair_wake_ts && !(current->nvcsw & 7))
> +		current->pair_wake_ts = local_clock();
> +
> +	if (prev_cpu != cpu && cpumask_test_cpu(prev_cpu, cpu_smt_mask(cpu)))
> +		return false;
> +
> +	if (!want_affine ||
> +	    (new_cpu != cpu && !cpus_share_cache(prev_cpu, cpu)) ||
> +	    (rq->nr_running - cfs_h_nr_delayed(rq)) != 1)
> +		return false;
> +
> +	if (4 * (task_util(current) + task_util(p)) > 5 * SCHED_CAPACITY_SCALE)
> +		return false;
> +
> +	ratio = READ_ONCE(sysctl_sched_wake_pair_ratio);
> +	if (!ratio)
> +		return true;
> +

This check igores the has_idle_cores flag which aims to find an full idle core.
Maybe raise "ratio" if has_idle_cores is true, to raise the bar for this SMT
aggregation?

BTW, this pair detection mechanism seems to be a generic methodology to detect
whether waker and wakee are ping-pong tasks, or are probably sharing data with
each other. I wonder if checking whether waker and wakee are in the same numa_group
would make this stronger - they touch the same pages.

thanks,
Chenyu 

> +	overlap = current->pair_avg_overlap;
> +	if (overlap && current->pair_wake_ts)
> +		overlap = max_t(u64, overlap,
> +				min_t(u64, local_clock() - current->pair_wake_ts,
> +				      WAKE_PAIR_MAX_NS));
> +
> +	return overlap && READ_ONCE(p->pair_nr_runs) >= WAKE_PAIR_MIN_RUNS &&
> +	       READ_ONCE(p->pair_avg_run) >= (u64)ratio * overlap;
> +}
> +
>  /*
>   * select_task_rq_fair: Select target runqueue for the waking task in domains
>   * that have the relevant SD flag set. In practice, this is SD_BALANCE_WAKE,
> @@ -10117,8 +10210,17 @@ select_task_rq_fair(struct task_struct *p, int prev_cpu, int wake_flags)
>  	}
>  
>  	/* Fast path */
> -	if (wake_flags & WF_TTWU)
> +	if (wake_flags & WF_TTWU) {
> +		if (wake_pair_enabled() && in_task() &&
> +		    wake_pair_core(p, prev_cpu, new_cpu, cpu, want_affine)) {
> +			int i = select_idle_waker_core(p, cpu);
> +
> +			if ((unsigned int)i < nr_cpumask_bits)
> +				return select_idle_smt_cpu(p, i);
> +		}
> +
>  		return select_idle_sibling(p, prev_cpu, new_cpu);
> +	}
>  
>  	return new_cpu;
>  }
> diff --git a/kernel/sched/features.h b/kernel/sched/features.h
> index 8f0dee8fc475..ba2ee706e1e7 100644
> --- a/kernel/sched/features.h
> +++ b/kernel/sched/features.h
> @@ -130,6 +130,14 @@ SCHED_FEAT(WA_IDLE, true)
>  SCHED_FEAT(WA_WEIGHT, true)
>  SCHED_FEAT(WA_BIAS, true)
>  
> +/*
> + * Place the wakee of a stable waker/wakee pair on an idle SMT sibling of the
> + * waker, when the two take turns and the wakee runs long enough after each
> + * wakeup to pay for sharing a core. Decided from measured behaviour, not
> + * from WF_SYNC.
> + */
> +SCHED_FEAT(WAKE_PAIR_CORE, true)
> +
>  /*
>   * UtilEstimation. Use estimated CPU utilization.
>   */
> diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> index c6337416d03d..4e68a22e9a05 100644
> --- a/kernel/sched/sched.h
> +++ b/kernel/sched/sched.h
> @@ -3270,6 +3270,7 @@ static inline void __attach_tasks(struct rq *rq, struct list_head *tasks)
>  
>  extern __read_mostly unsigned int sysctl_sched_nr_migrate;
>  extern __read_mostly unsigned int sysctl_sched_migration_cost;
> +extern __read_mostly unsigned int sysctl_sched_wake_pair_ratio;
>  
>  extern unsigned int sysctl_sched_base_slice;
>  
> -- 
> 2.56.1
> 
