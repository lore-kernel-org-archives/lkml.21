Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797951173;
	b=MaG3NuiI4iz6NLAkNt9o7iLaTNC52j9p/JamzaMPyMGk8QwaVXcifc2iO500FU5TTr2Z
	 /SoApuS+XArsvM4ylI5Eq4DlrZ1rB+WowLzEEAC3s7rgnjGAFPdxXcbGu9fUCu6qsAg68
	 UwYT7EY8WXJm9E3nDXX6yz1fcZyokYEEmE3mlsIVToWfvuxtbK8B5yT1ftCD31kbh54Pf
	 BiZsG6os4U5XgIc2Ii1ldcD2w4Bq5MXOw6Kslx34tYgDl5bEUM22+LKU7ioQ+Hw3iZI3p
	 Bd+xzdofD3DhslKOuq1YELeAvURky04BBBgMQ55zxxIR751Sae4EYPyhcayK8wrwkbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951173;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=Vb8VyOCanB8uUvZJWejiM2VQVgC8k0vs0djuTQJanpM=;
	b=QnPSsC8VPKZrA5uEc1inO66nFIX1JCdjd5KXCfeUeKdZllpsCSQ16PTZjM2BxDbtbjiq
	 vwIkoiPtnIz3LUpd4oXdkBZyEli9ZjQF8/eteYIuj+IMxQSYehu3x76YNXTRcn3zyLFSk
	 HQtNroNub/+ODyacWip+DMs1ON4PXRsVGSzhVJLEmUcyYFH7PCCvr3gNz1xNPrCTQZMPp
	 MxFXqpXTefxa6nZJm3QSwtgXFmw2t0vZWIwSV4zfi4Hj16C93Ycco9nfy6kOp95GEX9mR
	 PhgBnWPWh+OtC35Nb4WCJZ/fzfD6wyoLkBQo22XUx84N4C6LsxiZO9CjbsxX6VSOSgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jpOiMJA+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED52606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jpOiMJA+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797951172; x=1829487172;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Vb8VyOCanB8uUvZJWejiM2VQVgC8k0vs0djuTQJanpM=;
  b=jpOiMJA+kAHHU3rkFDQv+enFLK/l2w8hxOqH0NLJP+HJ4vjP98+rZiY/
   C8Ra6h/5vDkQO8IqSCuOfwPULLxFgXAGxcie2BinS1390ChP4EJMYPMnL
   1bzM/gacK+34r8rP7IBJUWZBIe4kkDP4WffmhyV/svdT1oUm73WV8+fYs
   vsJx49FJ+RWsh69HRiOageYurwVrIqChdWlBMhcAQluo7vxQg31jQ7TC+
   etnGw6iDLRrFMnXvOsCBNS/l/HQ8/hXegjXceWJposJ46JU7Tb4f0V2rs
   ayHJNNVzFdQ6wbvcnrJ4uLjEmqn6LU+WbY4A3mdLZhrFaFzIu3naYTe1M
   Q==;
X-CSE-ConnectionGUID: KmDtp8kvR0msD5p79wKOtA==
X-CSE-MsgGUID: /I7sNdDUSQmwIRen4XP13g==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7074577"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7074577"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 06:52:51 -0800
X-CSE-ConnectionGUID: /iOjAI1cRIyB2zaYKvjTaQ==
X-CSE-MsgGUID: 0Z6CmcveSoqbUrX5BHRNFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18775060"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 06:52:51 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:52:50 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 06:52:50 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.56) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:52:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m9HH95QqZNsBNxt7NiQrn9OaKqrzlpHOExozGKfluMuEIqYl2oJ7uaKEZrWifMAgKhNLOI4SbBALRP5IRvgC1WiSf1xorr8OSCaSkVSN2wzee3x6TnzIHLfskKjjwbXgeOpSNkjnu8KL4owUIZWZ32w01cd5Tt5FaZLCNxRRLFAdQpHB8MmWFT1GGNZieVvRUakxJRPU1SeFaZ0Imjvz90o7VHHDh3ic/a3ZBqSRVR2207aQ/WFVyzZ4a4Rc7+T2U6T3hwq5CGUEue+UyQoc+kYPwR00czcuYCT9DagyyOcQQJ8gY8fbzdS2Ep/EYtW4torF/wfUqyOcb914cqhw0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vb8VyOCanB8uUvZJWejiM2VQVgC8k0vs0djuTQJanpM=;
 b=QZsDyvc7Z3s6s7vqk7pkRjCXnj0WcmRRpHmOR3w++zgclnVdrkXn81lzPlV9TJ/4WGFSeE1OvnthLwuWUhYebbVUBG/pRIdiFU1oX7qV0045+0mFQWENgpjDNeQg3zrgHCqqEzhE04ydyRQQkcC5hpERhv7IZvBYubcZEAsebSyTNexbe+5V+BFyxdPGDJPZz/XgM4B0jyF7rD8fYc8yWmO4bmXUDgkEySC4+mlyx8m/jYW8SWB0/38yKESZUslSBjqbyV8RaRMwv7nRjdPEqK0JaMaQG34tiuuXfHVvXlgMGwgoxyanQfphPdUz1MTcbohvUpL/35IMXN57KHuldQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 DM4PR11MB6405.namprd11.prod.outlook.com (2603:10b6:8:b5::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Tue, 22 Dec 2026 14:52:41 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 14:52:41 +0000
Date: Tue, 22 Dec 2026 22:41:25 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Qais Yousef <qyousef@layalina.io>
CC: Jirka Hladky <jhladky@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Tim Chen <tim.c.chen@linux.intel.com>, Ingo Molnar <mingo@redhat.com>,
	"Steven Rostedt" <rostedt@goodmis.org>, K Prateek Nayak
	<kprateek.nayak@amd.com>, Vincent Guittot <vincent.guittot@linaro.org>,
	Shrikanth Hegde <sshegde@linux.ibm.com>, Madadi Vineeth Reddy
	<vineethr@linux.ibm.com>, "Juri Lelli" <juri.lelli@redhat.com>, Dietmar
 Eggemann <dietmar.eggemann@arm.com>, Hillf Danton <hdanton@sina.com>, Joe
 Mario <jmario@redhat.com>, Jianyong Wu <jianyong.wu@outlook.com>, Yangyu Chen
	<cyy@cyyself.name>, Tingyin Duan <tingyin.duan@gmail.com>, Vern Hao
	<vernhao@tencent.com>, Vern Hao <haoxing990@gmail.com>, Adam Li
	<adamli@os.amperecomputing.com>, Aaron Lu <ziqianlu@bytedance.com>, Josh Don
	<joshdon@google.com>, Gavin Guo <gavinguo@igalia.com>, Libo Chen
	<libchen@purestorage.com>, <linux-kernel@vger.kernel.org>, Philip Auld
	<pauld@redhat.com>
Subject: Re: [Patch v4 17/22] sched/cache: Avoid cache-aware scheduling for
 memory-heavy processes
Message-ID: <ayqMFdU6z9C8uAvB@chenyu-dev>
References: <cover.1775065312.git.tim.c.chen@linux.intel.com>
 <339bb2636c7306e17540268a9295a8e673b92804.1775065312.git.tim.c.chen@linux.intel.com>
 <20260409124642.GC3126523@noisy.programming.kicks-ass.net>
 <a2d7e7b2-5a4c-48bc-b567-61e3cbd17786@intel.com>
 <20260410092057.GG3126523@noisy.programming.kicks-ass.net>
 <CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com>
 <ayHxcSaHvbidlrj8@aerith>
 <ayTg3TEJpdnHFrcg@chenyu-dev>
 <ayjIQHlB6HMrSlrT@aerith>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayjIQHlB6HMrSlrT@aerith>
X-ClientProxiedBy: SG2PR02CA0130.apcprd02.prod.outlook.com
 (2603:1096:4:188::8) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|DM4PR11MB6405:EE_
X-MS-Office365-Filtering-Correlation-Id: cf1c8e2e-9a9b-4ef6-cdc7-08df603b3a54
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|261026140227099003|261022115727099003|10067099003|261026121527099003|261102123227099003|261021135927099003|261021123027099003|261009223027099003|261021121427099003|261022075727099003|261028144727099003|261022105027099003|6133799003|56012099006|4143699003|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: rAcVutfqhdYie1M87CrTjFLXARY73Z2JK3p/WJuwYezOC71gd7GG746Er7blARchSJzfe9ZSA3aQWXR0RgQQSt8Utsq+ugGdhoR4TawCrrD2/Ir0UQjRiMN/ausHtnMYlEznuEgRSOLA12CEZp4nr7E8ECEIKR3zm8/VzddP/Fmuz0muWgOkRXllfsAnDQLbxHKbmzKqREl5nTNcUzDLZV5Z+yTtJypr99oWKzmUsiLCLSpuPusVF2u+wkNFbflBmeLmOf+b6bZ1fk1Z7nbpQzAKSzDtCecjWw+sQpN6N48BuUlXexPtuzOhPnpTpiUFJ5Kw1+AgcI/aJs+2qBR1eVW7P4L9HzyFqXk5/3g0VAg6+0UXrdN9TuXSdKJ1jJDiioRYvrvN2Hav4S7l41XZvIvYrfb9P3271b/3d4mhQMECfgWq8hikhudCEWBNs0PwOzwLFJ9hMCAYoVlOCNRcaSoK4QkinGku1vziIsXQ0oG4VciwdUjoL8UA39AvdtiV0LfqeLF+bR4o6aIo/x1XJqhisQTcx+vFug7TvVjyjSHAgvAJ98QbQpCUAfkEpDiX/33zDbP7fvNV9Ep0FzMfqTMDVKs2BZbzgtcI4cgnVEzutg9j1dkskYjw0u5XXRLQJUuG+q1pI+VzseqCngcOZZVdZsDKKDw5OUclcLtmwWY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026140227099003)(261022115727099003)(10067099003)(261026121527099003)(261102123227099003)(261021135927099003)(261021123027099003)(261009223027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261022105027099003)(6133799003)(56012099006)(4143699003)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cPvbSgqkSN/aYCKbHM8yXZyzA9u367JUCfMaNYLAz33SvR1DODeH6nAgfvy3?=
 =?us-ascii?Q?6dsbkUrVWUHLztqDcVOGNSDvJ4ziaxkzvklMyz2WSz1wcbCDNaNIRufeGZl4?=
 =?us-ascii?Q?FbWfR03g/G2jOqAQwAzCkBduXN5M66JfjvN0l2GWdhV5FInYR7o+/TtNF6wH?=
 =?us-ascii?Q?ud325CS3Z774uovoguiNVprMrrKzyn0ahGQWhfkc0ycrh7xAKoZ+hF1I6D66?=
 =?us-ascii?Q?WYwtu9ZA9cadDqUZPgiMYz0l0Mzxi/6+jt0zJ3I8UBHIzXxqYkPhlpyOvK3+?=
 =?us-ascii?Q?Dcjz2A4eOns+st5lFMtuHl7CJWCz1YEljnzv7JGDnfR1WbxbEXaLyuXx7uOZ?=
 =?us-ascii?Q?ArZvTOPwUQC14p90U9QiWK7M6TC47HQKmgpJaCZ5a6UeR5lm07zYGsdSG6K+?=
 =?us-ascii?Q?iOycqXR9r9UblSdxYZ78OI1K4b1eXmUGdrZc8MncJTgUJWwMoLz6LH6tVN6h?=
 =?us-ascii?Q?NqsMcZqyEXQEJ6/N0jjxbq97louvW5C5kHu4lQgX7NU+I+ScIhuJZriajrSQ?=
 =?us-ascii?Q?z+FpcACHzfGl0E8Molt3hWUeyukWADFnc66xayi/uKwZhI6Lfk98Bzq5w798?=
 =?us-ascii?Q?RUI54WXlxTqVvbOMtSZM4U9ZFy2O1PArZaQRl6BUalKEcmJ3fqvp6mIsKqVu?=
 =?us-ascii?Q?To6xoSMChVCIUedh3sU+ZKi8jRTdJvqQ9D4jnKd//nW+ziJZUgAIKJTMnmtF?=
 =?us-ascii?Q?eygaPGx1XLrjBpJ01hR+BdZm4J7byHaA+O/zn7/HBkfQofZeH8xMjPx1KBfF?=
 =?us-ascii?Q?Iw1A3SYgL+p0wnwf4hTz5qLBM/kO2NpKlIwiPOjOHH4C5xuck7PQd64gTvB2?=
 =?us-ascii?Q?r16FLXrvInSBFfO4Ctl7rWllH0xaGG9cwteyqdMz2i/rgQuGkVFTYybWANa4?=
 =?us-ascii?Q?Bj7WtbbWcaGbplG6uzacT8yjfMIqiy5/Lajel/kHn2bQHGbBPVXeghkH7Ku2?=
 =?us-ascii?Q?xOsC8XK8OqCElcLmkMbv+Nryoiev5Is1smGRvAstgvM/ktViNrE3Od6+RTXy?=
 =?us-ascii?Q?ozWRk8QwcpI8D2PcqynglQiD+FKm5JNUyYUjTJr7JT/MkEH7UAF0qrZpWuiH?=
 =?us-ascii?Q?fJEcBlrWQDR+5DW/xYRRAhwZKSDiGL+/X7VvCP+tL7vXUalscM3cgGQ+TPGS?=
 =?us-ascii?Q?CyGyNQXX1Fgh0mPVDm92EFhP+KwjD9G7U7UCB2MsmTqklU+jZ/Himz++pelr?=
 =?us-ascii?Q?zcTSO7isXaVChymMomWzmo8cfDnoJAS9oAMB+jVzMA8sKPTNi/VR209aZMj1?=
 =?us-ascii?Q?3ETMfmNlGf/5q2m5z0GCuDQqeAjmTlGVq+HsJkZQPQ/8lHsHcvh0pu3Xs6CL?=
 =?us-ascii?Q?axgi5unuHXbYkAEi35ZEaDf891w3DQrAsVkRyaLE3DNqzsltN+N2lxnAHEli?=
 =?us-ascii?Q?fvnBc7QF33396pjuuiLN5svP7svCTL/DyhiNtSIImu0wwTmlt/fTohn5VlkK?=
 =?us-ascii?Q?maviXTcF/nfcTfgAwLu8v5bd6X72fpAdFgKr24QdSpaOxCTpTe6NyuxWeFr8?=
 =?us-ascii?Q?mCkKpgd3hVKCoTNORw/F+vDLOPKCU/tjUUkZGQIg8ZuCZR61jv7RJ8MCB+2J?=
 =?us-ascii?Q?LlnzwfDFZdVrPbuu0+uzlaT2POybakeq1Fv1LuVsVnPuhHpAQDKKOkVD1n6q?=
 =?us-ascii?Q?a8WdZTuq5/UMxSWOv5B/hmKPKrztSF93OJ7oWpXHMUCf5lMCkbFJN/3BAk6C?=
 =?us-ascii?Q?hPldN1RJiW4dj04qI197fp4uI/Z9DfbIcfVAooN52CFVk7fZiO7mh3B5KLy7?=
 =?us-ascii?Q?mwhFVD2TWA=3D=3D?=
X-Exchange-RoutingPolicyChecked: DDj2xV/aeUjK+LVLe8j3CHJNT4mYB0Hx9EtmbIK8yxzk61tjc07SFlkaoj+r/hXCRQrgQdo/e5VrBVzAAxZtyDO2GPr82IMunL2Dlct7cMRkU621kClgwlKgn6kfdEyd+edc4ab2jEk7lLF3UJXcvam9GRMRFHw4u8DGlUIa5D/2a2aOCYJS/e3hA2a+Y9CmyPjQPTB3nazI1FrdP6zioA0fx8DpVadIiBO9tIIWZHSK3wmboSl2MeWHs3JxQ03eqVzzX7jwqaHkO84nqhfA+BzacX9zYgEfH02xw0eO6y6+nY403ubFjcoSTqZjYaCXhUXw3JofXnYGe3BLTjkYNg==
X-MS-Exchange-CrossTenant-Network-Message-Id: cf1c8e2e-9a9b-4ef6-cdc7-08df603b3a54
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:52:41.0254
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pXLiEtI19uS3162E4YdBlztgjkihPdawBERQ9hU7JggoIBUqmAKu9XcO2xSIfq3E4UcUOXqzoj4DM+Z6YprGrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6405
X-OriginatorOrg: intel.com

Hi Qais,

On Mon, Dec 21, 2026 at 07:16:37AM +0000, Qais Yousef wrote:
> On 12/18/26 15:29, Chen Yu wrote:
> 
> > > (focusing on Peter's last reply here)
> > > 
> > > So I really don't like the heuristic based approach and think that userspace
> > > must opt-in if they care; and they can already use perf to figure out what
> > > tasks they care about can benefit from tagging to let us know we should keep
> > > them within the same LLC (or whatever cache level).
> > >
> > 
> > Yes, user-provided hint is useful to make good decisions, and we are working
> > on that[4]. That version aims to provide a generic helpers to allow different
> > user space tool(including schedqos) to manipulate the tagging / parameters tuning.  
> >  
> > > I got some LLM help to get me through the cookie management in schedqos [1].
> > > Paired with my proposal on generic schedqos interface [2] it should be possible
> > > now to do something like below to write a simple config file to describe what
> > > tasks within a process (or across processes) should be grouped together to stay
> > > within the same LLC. I just didn't do the kernel part which needs a patch on
> > > top of [2]; I gave some ideas in LPC talk on possible methods to describe this
> > > [3].
> > > 
> > > Tim, Chen, interested in doing the kernel plumbing to see how we can delegate
> > > the annotation (hopfully fully) to userspace and relief the kernel from
> > > heuristics management that will ping-pong and defer to userspace to pick their
> > > trade-offs with clear mechanisms? Nothing prevents us from writing a daemon on
> > > top of that to auto create configs; 
> > 
> > Yes, we'd like to provide the choice for user space to decide whether to do aggregation
> > and when to stop it, based on real-time statistics, either from the kernel (utilization,
> > footprint) or from user space (perf). Meanwhile, the in-kernel strategy is also needed,
> > as we gathered feedback during the past half year after cache-aware-scheduling was merged
> > that end users might want to deploy cache-aware-scheduling without interfering with user
> > space. It would be ideal if everything were transparent to the tenant.
> 
> My major concern is not specific to cache-aware. But what I'm seeing is that
> scheduler have a lot of embedded policies that ping-pong and without pivoting
> to creating mechanism for users to pick their trade-offs, we'll continue to
> make our life difficult and encourage more to pivot to weird ways to get things
> done.
> 
> What I am proposing should allow users to get the current kernel behavior since
> it is all userspace policy. All it takes is adding something like this to the
> config:
> 
> {
> 	"*": {
> 		"local_cookie": {
> 			"qos": "SCHED_QOS_DATA_DEP",
> 			"name": shared_mm"
> 		}
> 		"cookie": {
> 			"qos": "SCHED_QOS_DATA_DEP",
> 			"name": "shared_mm"
> 		}
> 	}
> }
> 
> which I think will mimic what you've done, that is tag all tasks for the same
> process by default. What they won't get is the heuristics. But this is where
> I think things get fragile. And if someone doesn't want to be lazy, they need
> to profile and identify what exactly needs to be tagged and use the same infra
> to be more intentional. Heuristics in the kernel are embedded policy and end up
> tying our hands in the long run since folks who give feedback get what they
> want but that doesn't mean they represent the majority - we know the majority
> is silent.
>

Regarding the heuristics, and for Cache Aware Scheduling, there are:

H1. heuristics to choose which LLC or LLCs should be aggregated into
H2. heuristics to avoid over-aggregation, via NUMA balancing statistics,
    number of active threads, and average utilization.
    H2.1 parameters to control how aggressively tasks should be aggregated.
H3. heuristics to decide which tasks should be aggregated together, by default,
    this is per process.

I assume you are talking about H3? H3 can be enhanced by tagging from user space, e.g., scheqos. Besides, H2.1 can also be set by user space per task.

[ ... ]
 
> > I took a look at your current schedqos version at [1] and [2]. Generally, I
> > agree that we can let schedqos group related tasks together. One question
> > is about the cookie mechanism. In __setscheduler_sched_qos(), the cookie is
> > provided by user space and set per task via:
> > WRITE_ONCE(p->sched_qos.rampup_multiplier,
> > 	    (unsigned int)attr->sched_qos_value);  
> > 
> > This raises a question we have discussed for a while: is it mandatory for
> > user space to provide a specific cookie value? For a user-provided
> > cookie value:
> > 
> > 1. It might not be universal in the system. Cache-Aware-Scheduling wants to
> >    make this grouping mechanism generic. For users who are OK with deploying
> >    "binaries that are executed from the shell and directly managed by the admin,"
> >    letting the user provide the cookie is good. However, in some production
> >    environments, it is hard to force the user to deploy "admin-only binaries."
> 
> You mean some production systems will not be able to execute a daemon like
> schedqos to manage these cookies? Could you rephrase I don't think I get you.
>

IMO technically there is nothing that prevents running a daemon. For some cloud
users it needs some effort, because the host and the orchestration layer are
usually managed by the cloud provider or a separate platform team. The users(BUs)
who know which tasks share data only control their own containers, and don't have
the privilege to deploy a daemon or set the cookies.

> > 
> > 2. Even if the user is OK with deploying "admin-only binaries," the kernel has
> >    to figure out which group of tasks share the same cookie. This looks like extra
> >    sort/search/bind logic. So the issue is about how we can group tasks, cookie
> >    tagging is just one method.
> 
> I don't understand you here either. Cookie is generic grouping and we leave the
> reason of the grouping to the users. The mechanism is intended to help as many
> QoS use cases, which cache dependency is one of them.
> 
> > 
> >    On the contrary, currently in the kernel we already have a "cookie" for every
> >    task: struct sched_cache_group. It is globally allocated dynamically at runtime,
> >    and a task can join/leave a sched_cache_group freely. That is to say, the address
> >    of a sched_cache_group is naturally a "cookie," just like core scheduling. With
> >    this in hand, schedqos can group tasks directly, for example, by prctl() or
> >    sched_setattr() [7]:
> > 
> >    /* task with pid_src joins the group of task with pid_dst */
> >    prctl(PR_SCHED_CACHE, PR_SCHED_CACHE_SHARE_FROM, pid_dst, pid_src, PIDTYPE_PID);
> >    so we don't need to deal with cookie in user space.
> > 
> >    Is it donable in scheqos to "tag" two tasks together via their PIDs without "cookie"
> >    involved?
> 
> I think we differ in our goals here. You're focused on fixing cache aware
> problems only, and I am trying to come up with a methodology to address your
> problem and other similar problems. Note that I have seen issues where keeping
> tasks on the same CPU to share L1/L2 is beneficial - and I'd love to see cache
> aware work outside of NUMA systems. I fear there are many assumptions being
> made currently on intended users and use cases. I see that it is complex topic
> and we need to iterate incrementally on it - but if we don't have these goals
> in mind it will not grow correctly IMHO.
> 
> We can create a global cookie that is system wide that anyone can join as
> I gave the example of a global cookie - which are purely managed by userspace
> relieving the kernel from extra complexity. The contract (based on the
> discussion so far) is that only a single QoS manager will be allowed to run and
> they will own taking care of managing the cookies etc. So it is possible to
> create universal cookie for anyone to join (for cache awareness or any other
> QoS) and by design all tasks within a process can be made to share the cookie
> with the simple description I shared above. The difference is that the kernel
> only cares about being told what you want and delegates to the userspace to
> know what it is doing (ie: dictate the policy).

We are open to user-space tagging, but I was trying to figure out why a user-provided
cookie is better than a user-provided PID. May I ask if the cookie is set on the task,
how do you expect the kernel to deal with p->cookie? Is a group structure that shares
the same cookie needed? I can imagine that an rhashtable might be needed - the kernel
would need to find the corresponding group based on the hashed cookie, then:
  struct sched_cache_group {
      ...
      struct sched_cache_key key;
      struct rhash_head node;
  };

That is to say, we can provide both PID-based tagging and user-provided cookie tagging,
if the user wants to set the cookie by their own.

thanks,
Chenyu 
