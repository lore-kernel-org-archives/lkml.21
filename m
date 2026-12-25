Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798202399;
	b=gvhGrQBXGAaHe8XUzgxQvs6g36TZvC3aMDzXweVA5TkMQ4i8gQJVazz/BpGTjZG/BnQM
	 mjzbrRYl/jveORqeTbOjSJeecuIh4HQQgRDca9ydohbUrLSP/Ag5VaQcgrYVngTdmD5Lu
	 pE+9wsLUGy/f5m7ylgTpOJ7pwf844Xokgq42JksGylZcChum8C3vdDYbdKdKkmCazYJFP
	 8Q2vrBJundqU6bXDx1AITWybUCfmx7ArW8YJQh5GLUEMuQPamJUjlwJeHtATbPlwRoNFA
	 rGHR/QiQr7f2uN3ebf14glGilxaISqcFZ0vDGid24p4PWijDTfMLfyDjUy/JQ4aV/ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798202399;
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
	bh=5UAAy3Qpwlud6DbkOTmovVB3Bs2haU9vrxN6w9g8Vnw=;
	b=GYLd1Z1/Jj19Y6Nf+aN4aDQbFdGaOg5rRjbcpS1YaC4OisRvEZNaeHQ3x12Nosu0a0ld
	 xV4xA8lEc+/jGoRSQY+ZQfefquw92vz7k12zCAwln9T31wL5/Klisgg9rwEa8nCkgYw27
	 SIjV1S297TXurOXvY8OxDbgXLc8Pv2l8WqbfaLpl8YPLguNuI9nMdUBOCsStvE49Ep49I
	 bDM3rnyFxtJWpqxfOScBUEkSk7YIDS6hAaqZkOkuHA8NoPeCa2PTOgB3Wv+f+7FpX1wGb
	 8lSINF7MF6akj5NMLfMZoJCVHoGillt6A277+zwr4+9qyKrV7lpuZy4hYUToRYa82IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OApzhKZ4;
	arc=fail smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E2A606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OApzhKZ4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798202398; x=1829738398;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=5UAAy3Qpwlud6DbkOTmovVB3Bs2haU9vrxN6w9g8Vnw=;
  b=OApzhKZ440Y52p/mocZcqTFNPwEYpyABNkinShWTNZsJ0SVYFejDcjY+
   N9oLOCG352kqJ9KUo01tS4iCegcayS6x3YtV1XT94ERkIXZ5YhHCL+PnD
   F2+TiItn4lNuYUcYPw/BJEXZnAftBrCIhh/1g9iA4ed4FOrxIKfX1RV0f
   GU2US53NZsUcx09VAt8oRtlgfuF6eTxdrcW/xI0xFUvMRq9R0WviT+O47
   qNgSnNHvq1PdybVbNCM2ExxV2ltjyax2I2WH2ssa6we0oXGG7s4I1z3e5
   gBP0/GlaLysPpN7G5PlGRqcMifl9S5sGSOZLKfX84gZEj99VQlhrRJP71
   Q==;
X-CSE-ConnectionGUID: /G7Tjw//R0mhztqEOwf4Yw==
X-CSE-MsgGUID: 7njyP5HySZiKFXmrdrPXQg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7250418"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7250418"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 04:39:51 -0800
X-CSE-ConnectionGUID: 8kvfROeGSNOVEW8hwhaw3Q==
X-CSE-MsgGUID: qLV0nu9EQQ6Ee7D0hFQS0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="16371814"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 04:39:51 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 25 Dec 2026 04:39:50 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 25 Dec 2026 04:39:50 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.67) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 25 Dec 2026 04:39:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iYWv6qyRwdpm59RaSlYakhSeB69xHasAwd85tedQbfpL5uOOibvzTnpdHsW+fEJ3kf5h6F0+RmfZeTP9iZd+/xX7AFeDd+cvi4aOSddTPRiejQhJ6ZBd3HUL0W+diDCdPB4V17KHkepDssy5/CA9us5F9AnPDRq0w0gCvDBRoBmg3NsChdaRWCsbEkghp55V3G8vSBxgWAEnUaqLCV+0mn1Mik1miPFz8IpaD/T9T8qMiPYSjB+U+DMME/ajes61Mlnz+wU1mv6lbxYMM53mfgK6WgdiSovwDVXpQSWtd9Q7rA2hOtSl6KVwyOtzYImk3xsst7hro+YfU3PA2q70zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mY9u53JmFghCkRcFG2OFrabz86A/nNGtqGuBUhfMiEo=;
 b=r3NQF+0lzeepUiBFlSFkAGr+TJlGViq6TUQ5NevK/bSXO5CeecfK4T9267g7MiAOIdYqziegWRBnczxvOYSObA8X1GjjUOvNNvJWCsjEGa5cV5yJrOcRZhsuLc3LDy9INyinBdxMDyIOBocoF+sQv1wQwLggwufFvWWWdSg4WDJLR54XG/Cs93q2euMSNi7T4wcB3xd2dqaOOHeBycWTjSMgk0q9AgEvbdw8R55gRoZsi9j1iIhRtAMO5UhONVr/s56qpQvpqOItM8zaipahAb8fftXh1mJEb8KyH0jOTq0DD81JEkxGd9VrEbPDKSeRJnQ84sw2Q+9vBDiWh7AeUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 LV2PR11MB5975.namprd11.prod.outlook.com (2603:10b6:408:17d::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Fri, 25 Dec 2026 12:39:42 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0755.012; Fri, 25 Dec 2026
 12:39:41 +0000
Date: Fri, 25 Dec 2026 20:28:48 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Donet Tom <donet.tom@oss.qualcomm.com>
CC: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>, K Prateek Nayak
	<kprateek.nayak@amd.com>, Tim Chen <tim.c.chen@linux.intel.com>, Juri Lelli
	<juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
	<mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	<linux-kernel@vger.kernel.org>, Hang Zhengyang
	<hang.zhengyang1010@gmail.com>, Jemmy Wong <jemmywong512@gmail.com>, "Jirka
 Hladky" <jhladky@redhat.com>, Phil Auld <pauld@redhat.com>
Subject: Re: [PATCH 6/6] sched/cache: Use the RSS as the footprint floor
 until the second NUMA sweep
Message-ID: <ay5hgL+oFbtnJ7EP@chenyu-dev>
References: <cover.1796981894.git.yu.c.chen@intel.com>
 <81ac6cb001540d7041a471c3820cddbf96cfb4c4.1796981894.git.yu.c.chen@intel.com>
 <797eaddd-1fc2-4948-95db-0625945ff68f@oss.qualcomm.com>
 <ayPgjS2YoG7ceBfq@chenyu-dev>
 <fd148e9d-137b-4c62-8314-fd18e8b8a010@oss.qualcomm.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <fd148e9d-137b-4c62-8314-fd18e8b8a010@oss.qualcomm.com>
X-ClientProxiedBy: SI2P153CA0013.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::12) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|LV2PR11MB5975:EE_
X-MS-Office365-Filtering-Correlation-Id: a111673e-ea7a-4fc3-c45a-08df62842574
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|261223233116899003|23010399003|1800799024|7416014|376014|56012099006|4143699003|5023799004|11063799006|3023799007|6133799003|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|261028144727099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261022075727099003|261021123027099003|10067099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: p/2QPhs+Xq2bnWT2w8lpXCdKwxHx0f6lanh5glXqLHxsAx9AxjQdRTOimnxPq2fj3zHtjC6ofkkXVI8UGL58MsfASBOFWJDPpU/hM6o0M7Rh/Bm8HyNo6C8YqE1juuibYGZHklmqonHsz3XeDBriFm55xDxDwRu5/4ZMvCtmvJiS9mgg5DiEESwn4neTNh65jRfkcFdyez10/Ul2r/KPvH90iCbkt5zEyMY/9r7rS5xLog9JYVv5PprEymZsvWF6jeUcu4tIMHJPKmY6a7P/qE/zuoqPXNVNqjRH1j4ZcPS0LaC0l7w5LjteJHo/E5d2femh0kA7bYiPnxmk3WfEyjDbRQZASoiJg+fqzBqoykiY1FhD9whWvk+ev7uXQqZIQPiCaBB4KQwO4MvM4DK7RTsWUuNLmj4s4UerjBceTTL+NUO3AWpDBhtz/X7ArlGCMqA5ZGtwKZL2wA4aUSDCxj4kXEBvX2KiB63FDsTKf6oPOHCDJ3Z8001X0EkzguH6FUr4POANpk1f/Zupw4cM76O/9O2UaVRkj323LrAZr2Ny5auuSVKi6rGUnoET38JXdR+z1kbgjF8x/wHmwV6Sqx1WKYK4pqzT1El4YB86VSgWFR9S3ktcydlveeuzSEMO
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(261223233116899003)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(5023799004)(11063799006)(3023799007)(6133799003)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261028144727099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261022075727099003)(261021123027099003)(10067099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?3wtHHgkh7fP6vhIJyPamXRy8BfhPzo6f7Ps43OPVoT5LucjYvel+/7kGPW?=
 =?iso-8859-1?Q?HArhVML2bKL/y41yvQy2JKMhnAqhMBH9NJyNmQpxNCrePiv7bMuT/qO8KT?=
 =?iso-8859-1?Q?g+CbPppU/KE2IH2aSPDpX648f5Ca3FSyhXLWihcaPc3hpUUOmvGuVtiVBJ?=
 =?iso-8859-1?Q?+ciz2p2sFRZeIVJF/nKvLgtZ7F4bbmY8FLTkf80K2wf7PZbsJI0OZbdkpq?=
 =?iso-8859-1?Q?R4z3wz1CA1AseGFV9C3LUd9ugyD4842gJwBxMbeJXIVNH53EbHfiESE8Qr?=
 =?iso-8859-1?Q?0TWxTAZmaT9Cj+EcINkLnlxk/j6G3q26tSPaEIUqcJhwINKZUp3SUyZcAr?=
 =?iso-8859-1?Q?tHZaBZ2vBokjhB7i5VdLjy3qqIOiNDkLdXbE+VbFDjceR+Bph1tYch4RNP?=
 =?iso-8859-1?Q?Ihx3GOMCUFU6G+vNhEUMXpjhDi4WD6KJ2oz+bxylW+88pMlzVHvMsEWnbO?=
 =?iso-8859-1?Q?rk3LXP7GXKeVe/nnrH4l6HlRKOzPBoqxyFzGrgJCpg8ihKvCKY1+YURTuU?=
 =?iso-8859-1?Q?P2eiy9d8H1AMaUuzV7pYSo6CcpxKeMxuxWcRwDsBBRCakJMDTQ3chkt16M?=
 =?iso-8859-1?Q?+6JETItpKYVSuzg8rnv710NqRL6MqfQ5P/Eu14gJy//5RV6/8xbbP3EQTI?=
 =?iso-8859-1?Q?xLkTQ1n2KN9PTwqfrOJ4gSRpWxwdaACHMTcsBPSVJRtqUMAxTRHTMDGOBJ?=
 =?iso-8859-1?Q?UX+mgt3EgZV4pUVPg9XXiz9aTU5P0LSZRutdvONECJAKdQpMhtMJw0qcGP?=
 =?iso-8859-1?Q?nxXhSHoYqlitlc8UH90VPBNCrGiN9pSFaZQCWVyBcJEUJ1Wmyk0ltkeWzR?=
 =?iso-8859-1?Q?uBtIia5XQrsq7JufXPO0GFx4eo4OGqBZWhPvApgKXRTttJ/YbpJ207z8qC?=
 =?iso-8859-1?Q?f3ITs905DdCeyKSSzx2rjGDeRKq9bHku8bPPYlc4X/DoW9cE/B2MVzuCtr?=
 =?iso-8859-1?Q?JJiiiCj9RbTXEZwdWKNqk3cu3FTMhaHootFmrhihBScxm048i96rmEyPGh?=
 =?iso-8859-1?Q?wCm0CdBIMOtcx0q5jOHYWh6J4PWrDA/m9dBL23IRUcpfzfGtO6EbtfZtJn?=
 =?iso-8859-1?Q?thwt+dVoPmYCCDygpbwgpdOTvjy2GTcE6NV+ogJutE03ttd119I1o29Y8W?=
 =?iso-8859-1?Q?/hIXXqxkJwHSjSCpzbbJtkvj3fqAkkuSap7cYtgIfEAgn70roEAfa97Z4g?=
 =?iso-8859-1?Q?oUPn3qOfg+2rNRRZhIHzTKJ1WUpFvAUg+XhggseXTLWU4s4qkCDvv4i4kM?=
 =?iso-8859-1?Q?yoFTGGtc1nEeL6TLpkD/ZMRSBLeuY4CNeRNQUZ1Ygf88QwJ07GdzEDdgaZ?=
 =?iso-8859-1?Q?qva/2MzB1M7CiNJr39VOFRUX5BFdlHXpYhKIT9rWM0mWUzsxTQHlWRUIFo?=
 =?iso-8859-1?Q?FnGuqy/qg4i396Z0TG79dZ2o5sWDl8WVrztMn+HxVdKCsrLK/sSNb4I8Uj?=
 =?iso-8859-1?Q?zofKHDv431Nkjqe9sJpdXU8/LYGuK6/530ntcdHFX33FYN0HvMxFZ8S/gg?=
 =?iso-8859-1?Q?jmK545BEZbwirF39ulpleXjsxmqgki9xcHyTszq1gcbi7cYccftTTsYGf7?=
 =?iso-8859-1?Q?NC9YySh+Kyp99aEfceor+f0RJwLWqmxhDiRzubICLkpU9Q4lNblNzhUnmc?=
 =?iso-8859-1?Q?O9JyksdzfvNsEf39pOjdrtUU7NoG+CRADIOrpG/6TS79onGRmOAXnpDANv?=
 =?iso-8859-1?Q?x5qOJJ8b6kqy2OYMKLMpQcAe9/XbGwhTe7e/Xl2a5gwpC4QwaxW1wGWx1g?=
 =?iso-8859-1?Q?ID3rJ8w8BbC7MK5piQf4/k5Y0iB945XdFs7Omq005kSrgrRni2UhuowWRe?=
 =?iso-8859-1?Q?QjoURVLaHw=3D=3D?=
X-Exchange-RoutingPolicyChecked: HPYBCy0FosZXP/zYen4NVssJXOkd9tCjJptCLlEIjhVD1XbuNwc1PUskkHGequ5jo5Eh4JedanHTTUAhQzSEfw1gVPParjdC6/tdfm7/EyeekTzYJ4Oye6XjWmuummN05rFJqcuVnHUxvqfFTQIXo2Cjm3Miq0e/L+DYlbNxtY5QpRexQsIF6V6jo5/GRw+WfDr4X6+AEyxfeJ7ZvApDq5jgFjo8IOFO3pwJc8bAQ47ugg/GuO4+uPxoCEtDHEzwFF+QA4A2jwHplU5hGXqjdr9hFwqqO3MRn+zcTOLyERaElhwlzYju4x2NW4ENLQKpEoDlTRhd52W85k1hzwpptA==
X-MS-Exchange-CrossTenant-Network-Message-Id: a111673e-ea7a-4fc3-c45a-08df62842574
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 12:39:41.7129
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4vYNmlkMGY9862VkTy5Qm7CJSIzQ3LMFH10SlU64P2VqkOL8gAYPZfZDgZDy7IQ7o1frYni3argYyvNamJ12MA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB5975
X-OriginatorOrg: intel.com

Hi Donet,

On Wed, Dec 23, 2026 at 04:00:29PM +0530, Donet Tom wrote:
> 
> On 17-12-2026 18:45, Chen Yu wrote:
> > Hi Donet,
> > 
> > Thanks very much for the review,
> > 
> > On Tue, Dec 15, 2026 at 05:43:05PM +0530, Donet Tom wrote:
> > > Hi Chen Yu
> > > 
> > > > From: Tim Chen <tim.c.chen@linux.intel.com>
> > > > 
> > > > Problem Statement:
> > > > Jirka Hladky reported that NAS MG Class D ran 65% slower with
> > > > Cache-Aware Scheduling on a two-socket Sierra Forest system.
> > > > 
> > > > After saving the hint faults between adjacent VMA sweeps for
> > > > each task in commit ("sched/cache: Account hint faults to the
> > > > footprint as they arrive"), part of the regression has been
> > > > resolved. The remaining issue is that there is still a gap
> > > > between the NUMA fault footprint and the actual memory
> > > > footprint: NUMA hint faults are only triggered after the scanner
> > > > has invalidated the PTEs. For NAS MG Class D, the NUMA-fault-based
> > > > footprint only exceeds the LLC size at about 4.4 s. During this
> > > > 4.4-second period, NAS MG is confined to one socket and saturates
> > > > it(cause negative consequences).
> > > > 
> > > > Proposal:
> > > > Use RSS if the NUMA-fault-based footprint is unavailable, because
> > > > RSS reacts much faster to the workload's memory footprint.
> > > > 
> > > > The condition for checking whether the NUMA-fault-based footprint
> > > > is available is mm->numa_scan_seq >= 2. The reason for choosing 2
> > > > rather than 1 is that, there is a race window: a time gap exists
> > > > between the scanner setting the PTEs to PROT_NONE and the final
> > > > NUMA hint fault being triggered. When mm->numa_scan_seq is 1, it
> > > > means that NUMA balancing has finished scanning the VMA list and
> > > > has set PROT_NONE, but it does not mean that NUMA faults have been
> > > > triggered. Choosing 2 ensures that at least one cycle of NUMA faults
> > > > has been accumulated.
> > > > 
> > > > Fixes: 808915f982c2 ("sched/cache: Avoid cache-aware scheduling for memory-heavy processes")
> > > > Reported-by: Jirka Hladky <jhladky@redhat.com>
> > > > Closes: https://lore.kernel.org/lkml/CAE4VaGAL5FPGUrG76pzf=9pJTaMWa60pbkLv-ZXCFjr5H2JpDg@mail.gmail.com/
> > > > Link: https://lore.kernel.org/lkml/CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com/
> > > > Signed-off-by: Tim Chen <tim.c.chen@linux.intel.com>
> > > > Co-developed-by: Chen Yu <yu.c.chen@intel.com>
> > > > Signed-off-by: Chen Yu <yu.c.chen@intel.com>
> > > > ---
> > > >    include/linux/sched.h |  1 +
> > > >    kernel/sched/fair.c   | 44 ++++++++++++++++++++++++++++++++++++++++---
> > > >    2 files changed, 42 insertions(+), 3 deletions(-)
> > > > 
> > > > diff --git a/include/linux/sched.h b/include/linux/sched.h
> > > > index 674dd7fe2424..a592b3b4ca3a 100644
> > > > --- a/include/linux/sched.h
> > > > +++ b/include/linux/sched.h
> > > > @@ -2411,6 +2411,7 @@ struct sched_cache_group {
> > > >    	unsigned long next_scan;
> > > >    	atomic_long_t footprint ____cacheline_aligned_in_smp;
> > > >    	atomic_long_t footprint_pending;
> > > > +	unsigned long rss;
> > > >    	refcount_t refcnt;
> > > >    	struct rcu_head rcu;
> > > >    	cpumask_var_t visited_cpus;
> > > > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > > > index 4428420ba608..3047288661f8 100644
> > > > --- a/kernel/sched/fair.c
> > > > +++ b/kernel/sched/fair.c
> > > > @@ -1438,6 +1438,33 @@ static inline int get_sched_cache_scale(int mul)
> > > >    	return (1 + (tol - 1) * mul);
> > > >    }
> > > > +#ifdef CONFIG_NUMA_BALANCING
> > > > +static unsigned long sched_cache_early_rss(struct task_struct *p)
> > > > +{
> > > > +	struct mm_struct *mm = p->mm;
> > > > +
> > > > +	/*
> > > > +	 * The RSS is only used until the NUMA balancing footprint can be
> > > > +	 * trusted. mm->numa_scan_seq becomes 1 once the first sweep has
> > > > +	 * marked all VMAs PROT_NONE, but the hint faults on those pages
> > > > +	 * only arrive afterwards. By the time the second sweep completes
> > > > +	 * (mm->numa_scan_seq >= 2), the accessed pages have taken a hint
> > > > +	 * fault and been counted to the footprint, so the footprint is
> > > > +	 * reliable and the RSS is no longer needed.
> > > > +	 */
> > > > +	if (!mm || READ_ONCE(mm->numa_scan_seq) >= 2)
> > > > +		return 0;
> > > > +
> > > > +	return get_mm_counter(mm, MM_ANONPAGES) +
> > > > +		get_mm_counter(mm, MM_SHMEMPAGES);
> > > > +}
> > > > +#else
> > > > +static unsigned long sched_cache_early_rss(struct task_struct *p)
> > > > +{
> > > > +	return 0;
> > > > +}
> > > > +#endif
> > > > +
> > > >    static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
> > > >    {
> > > >    #ifdef CONFIG_NUMA_BALANCING
> > > > @@ -1474,14 +1501,20 @@ static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
> > > >    		 * What is compared to the LLC size:
> > > >    		 *
> > > >    		 *   grp->footprint (H) ------------------>+
> > > > -		 *                                         |--> max() --> footprint
> > > > -		 *   H / 2 + grp->footprint_pending (W) -->+
> > > > +		 *   H / 2 + grp->footprint_pending (W) -->|--> max() --> footprint
> > > > +		 *   grp->rss (until the second sweep) --->+
> > > 
> > > 
> > > I have one doubt. On a system with a single NUMA node and multiple
> > > LLCs, NUMA balancing is not active, so exceed_llc_capacity() always
> > > returns false. Would this cause the same problem there, where a process
> > > with a large working set is aggregated onto one LLC without any capacity
> > > check?
> > > 
> > > 
> > > would it make sense to fall back to the process RSS on such
> > > systems also?
> > > 
> > Thanks, you are right that without NUMA balancing there is no footprint,
> > and exceed_llc_capacity() does not reject anything. The utilization and
> > active-thread checks are expected to prevent CPU over-aggregation, but
> > they do not catch a few threads with a large working set.
> > 
> > We deliberately do not fall back to RSS permanently. RSS is an upper bound
> > of the footprint: it includes cold memory, so workloads with a large RSS but
> > a small hot set would be rejected. We have seen this with MySQL, whose buffer
> > pool is far larger than the LLC while its hot data fits. Using RSS during the
> > first two NUMA sweeps is a short-lived safety net, using it forever would
> > over-reject.
> > 
> > But what you mentioned about a single-node system is a scenario we might need
> > to deal with. Maybe we could split the NUMA balancing fault-statistics mechanism
> > out of the NUMA balancing path for task footprint estimation that cache-aware
> > scheduling can use.
> 
> Hi Chen Yu,
> 
> After going through the code, I understand there are two corner cases where
> the footprint calculation goes wrong:
> 
> 1. On a single-node system with multiple LLCs, NUMA balancing is disabled by
> default. The hinting-fault and scanning machinery doesn't run, so the
> footprint is never computed correctly.
> 2. On a multi-node system, if NUMA balancing is turned off at boot or at run
> time, the same thing happens and the footprint calculation breaks.
> 
> I've been thinking about two ways to fix this.
> 
> Approach 1: Make CAS depend on NUMA balancing
> 
> - At boot, if the system has a single node with multiple LLCs, enable NUMA
> balancing so the footprint calculation works. Skip this if the user
> explicitly disabled it with numa_balancing=disable on the command line.
> 
> --- a/kernel/sched/topology.c
> +++ b/kernel/sched/topology.c
> @@ -3325,8 +3325,16 @@ int __init sched_init_domains(const struct cpumask
> *cpu_map)
>                 doms_cur = &fallback_doms;
>         cpumask_and(doms_cur[0], cpu_map,
> housekeeping_cpumask(HK_TYPE_DOMAIN));
>         err = build_sched_domains(doms_cur[0], NULL, &multi_llcs);
> -       if (!err)
> +       if (!err) {
> +#ifdef CONFIG_NUMA_BALANCING
> +               if ((num_online_nodes() == 1) && multi_llcs &&
> +                   (numabalancing_override != -1) &&
> +                   (sysctl_numa_balancing_mode == NUMA_BALANCING_DISABLED))
> {
> +                       set_numabalancing_state(true);
> +               }
> +#endif
>                 sched_cache_set(multi_llcs);
> +       }
> 
>         return err;
>  }
> 
> 
> 
> - If the user disables NUMA balancing at run time through the sysctl, also
> disable CAS:
> 
> @@ -4769,6 +4769,10 @@ static int sysctl_numa_balancing(const struct
> ctl_table *table, int write,
>                         reset_memory_tiering();
>                 sysctl_numa_balancing_mode = state;
>                 __set_numabalancing_state(state);
> +               if (sysctl_numa_balancing_mode == NUMA_BALANCING_DISABLED) {
> +                       sysctl_sched_cache_user = 0;
> +                       sched_cache_active_set();
> +               }
>         }
> 
> 
> 
> - Only allow CAS to become active when NUMA balancing is enabled:
> 
> +++ b/kernel/sched/topology.c
> @@ -978,14 +978,20 @@ static void _sched_cache_active_set(void)
>          * for now.
>          */
>  ...
> +               if (sysctl_numa_balancing_mode != NUMA_BALANCING
> +  static_branch_enable_cpuslocked(&sched_cache_active);
> +                       if (sched_debug())
> +                               pr_info("%s: enabling cache aware
> scheduling\n", __func__);
> 
> With this approach, unless the user explicitly passes
> numa_balancing=disable, both NUMA balancing and CAS are enabled at boot, on
> single-node multi-LLC systems
> and on multi-node systems. If NUMA balancing is later disabled at run time,
> CAS is disabled with it.
> 
> 
> Approach 2: Decouple the scanning machinery from NUMA balancing
> 
> Split the hinting-fault and unmapping machinery out of NUMA balancing
> proper. Scanning, faults and footprint accounting would run whenever either
> NUMA balancing or CAS is enabled. Page and task migration would stay with
> NUMA balancing alone. This is a more involved change.
> 
> Which approach do you prefer? I'm happy to prepare a patch for either one.
>

Forcing Cache-Aware Scheduling to rely on NUMA balancing might be too strict, IMO.
1. If user space is able to provide hints for cache-aware scheduling, then there is no
   need to enable NUMA balancing.
2. If the kernel can provide other metrics to estimate the footprint (I hope in the future),
   such as in-kernel perf events (DAMON is doing that for page hotness detection), then there
   is no need to bind NUMA balancing to cache-aware scheduling.

My previous thought was to make the fault statistic independent of NUMA balancing, so that
even when NUMA balancing is disabled, Cache-Aware Scheduling can force-enable and use it. But
that change is non-trivial, and it is just my wild thought. We need maintainers' green light/endorsement.
What I thought was something like:

static bool task_fault_stat_enabled(void)
{
	return static_branch_unlikely(&sched_numa_balancing) ||
		sched_cache_enabled();
}

@@ -4300,7 +4300,7 @@ void task_numa_fault(int last_cpupid, int mem_node, int pages, int flags)
        struct numa_group *ng;
        int priv;

-       if (!static_branch_likely(&sched_numa_balancing))
+       if (!task_fault_stat_enabled())
                return;


We only move tasks if NUMA balancing is enabled,

@@ -4368,7 +4369,8 @@ void task_numa_fault(int last_cpupid, int mem_node, int pages, int flags)
         */
        if (time_after(jiffies, p->numa_migrate_retry)) {
                task_numa_placement(p);
-               numa_migrate_preferred(p);
+               if (static_branch_likely(&sched_numa_balancing))
+                       numa_migrate_preferred(p);
        }

and do not move pages if NUMA balancing is disabled,

@@ -6328,6 +6328,9 @@ int numa_migrate_check(struct folio *folio, struct vm_fault *vmf,
                *flags |= TNF_FAULT_LOCAL;
        }

+       if (!sysctl_numa_balancing_mode)
+               return NUMA_NO_NODE;
+
        return mpol_misplaced(folio, vmf, addr);
 }


But for now, if NUMA balancing is disabled, we rely on nr_running_avg/utilization to avoid
over-aggregation in a very conservative strategy, it should still be fine.

thanks,
Chenyu
