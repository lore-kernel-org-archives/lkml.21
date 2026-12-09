Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814660;
	b=dnv/wlmT9ghX/ogOSN+mGH1ygpBcLTSYXI7gfFs5K+ZqzhonWu1a5XEhMjIed0NAvbYk
	 Q9XkYAoYeaoquUiF3bNLn0pHgBdgBz6pQShGh4BIA6TfKVIBavgamExfts7UzoMeVMgQk
	 O8A97eh/6WkuYUKqWsBwIBo/NIqNuUKSzaQFEXu1sFz9OJ3Mbf+EMiH6udDRKgmBkicu5
	 vX1xS3UCX61qkgrOFJCP3sRh28aBECO+5z/mnjerC4K1CRQyxoiOiAWcdJzndRx6eiCoP
	 B6OmEzcGWq9/O6CIHgKp4R+q+xzLzLtHSUgeImBO3SAdRWK6muerlUBiBwhk0jv/tAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814660;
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
	bh=S7mrlsQuJ0/B/pf/Kd1GDFcP2KGlGazbLR134eQmXok=;
	b=eLVeLAHX+n7uoQGTyNIqn5QPDqvsSEiD+U3vcPglGMZnJNDt8dh7e63T1ndr37r/n+Hi
	 cKa5MjdHnGIfWld2gbaXnMO1P7IDNCcpQ33gXM2F0otqGYz6Y+AMT+rRc8oVJpFD0+I0l
	 bTP8mxo3tdz6YvRSzm566E1eG3AOgF381WzBsfIF1kILms+Vb77FId+r9LaJeeO1ISfqK
	 ejYm8ZoG/e+RS0CVXesokS7mPskUKnQam5c4L6DAtgBXTZpWNgwsFHMzTsf+57ldzvlsH
	 +1KP1YZ0Cskuf9k15Xs4hcx1kh+JG50VnBEZHsfotASvZ0+UyqNVh7B4tP3vowrQJ2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OU2oK6la;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A9E606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OU2oK6la
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796814660; x=1828350660;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=S7mrlsQuJ0/B/pf/Kd1GDFcP2KGlGazbLR134eQmXok=;
  b=OU2oK6lagwR+ss8UpXDQ170JcmHYzjxDwYkeWQEcvbOzIsevAFEyHi7M
   YEtk374eAVw7pVoNMqSwjwxkLDBUa6r1mJp3XIEkgCFQRBClkHnFE4lO0
   BsK0YhAe8z8gVwkL8dPOnmw8p6LLCppuKzbpBdy/EhsIFkoQtUW1gEAB/
   H+8iUaRqeOValThCBo1/kgbINTSlF4a8kjzqsgq5CrIdVKwioc34MJ/NC
   gQ2p4kkef52qvXfUYW4+fdsuTvR8JU8IpSyNtl8GNgKF1SpwAp4L7LZ0+
   jPlXX/ia7ll4IURuza8EnttTwnQa3DZiZakCRfhHCanDWSaLQ1Uzz8NAw
   w==;
X-CSE-ConnectionGUID: VpiRSTxfScG73w9aUwGtsg==
X-CSE-MsgGUID: TUXGfUzRQAmZoh/incjGLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5669770"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5669770"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:10:59 -0800
X-CSE-ConnectionGUID: +gmgBFyBQW+UBGV9I03pbw==
X-CSE-MsgGUID: wLSAP7ZgTX2HllnB21zWEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6738578"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:10:59 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 03:10:58 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 03:10:58 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.67) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 03:10:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qV4HVp5B4knJv2HpNwEsJ6Ue1lklujtcjsr2onFcE0dq9JnE9bTvJJ8g/chb4DC+F0oWwvZBK/wnmsAEXqlDF/jg74MuhIjVL3j3vGaAPT+B3FMxgMfUx65pb4aj/2hgMkmUTMy76qbVROK3GCTYvQsQv42LlKlfMPvlzwyuIdMClZ5iqdsEpJpuf6k98m3tXIYbS6MLpa9Es2L46MVktnn97rlHcp7LA1OWjAfi3c/SvfhqYlH05zPwmjN0M6zHupU1MYP0Ke97lKn1a3NU/tjdCfS5NXHDQ1kGxMEreFu6dv6Mdl8gQ5TqJJNc9T2hjyQrmUohHZ3CxxBR9FAy4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S7mrlsQuJ0/B/pf/Kd1GDFcP2KGlGazbLR134eQmXok=;
 b=tu9pAs78rue5/ocfQenkZxiDoF0OE5945i44Kqx/QDDaCNugshWpjhSs2vj1blktf7XRfxy6roJ0+2hAvhl8tPcdBkOk69CsES1GO/WvdVPvtJ2Ha+8wtN0tQPE/t/ehskSbNOPs4wPBYbg2aFn3OFZK+/Ed6XS2cD1epEPtCpiywTHs8r8i0WCoAXsBiecLz5ePqZoBPjTBDzRlBUc0eUZFMzs/oOvWkdFYPBH3WyPtnxtYMfuoeneRhrPQpJ/eqzWqDLSYkdQfeeM4jsWnnhVnoN9oEmTV2VUmifWQWuOq/i0Am75vKv+fhn3e23xV5LqF8/TQynts7jxlgrE9YQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 EAYPR11MB9972.namprd11.prod.outlook.com (2603:10b6:303:2d1::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 11:10:55 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 11:10:54 +0000
Date: Wed, 9 Dec 2026 18:59:56 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
CC: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, "Mel
 Gorman" <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, Tim Chen
	<tim.c.chen@linux.intel.com>, "Chen Yu" <chen.yu@linux.dev>, Luo Gengkun
	<luogengkun2@huawei.com>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/cache: Update nr_running_avg before testing it in
 task_cache_work()
Message-ID: <axk0rER59QFx9XWm@chenyu-dev>
References: <20261203073737.2470074-1-hang.zhengyang1010@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203073737.2470074-1-hang.zhengyang1010@gmail.com>
X-ClientProxiedBy: SG2P153CA0025.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::12)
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|EAYPR11MB9972:EE_
X-MS-Office365-Filtering-Correlation-Id: 2981c3dc-1d02-40e5-306c-08df55e517dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|18002099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: ETnu5k5M/jv2Jn0HcHteL1pxPeLQ1aTH1pVzGj2Lcy0yiFOovPY3aoZ73UHLKu0VQ45D8oVFDJkP25e/7y2NwwsNSb88+Q033/Urr2j4Rn9Ufm4mWXgkVQLYhZNnKVFpO21icbsyvMNK3kZRhH1bbEBJA1F5GHiW6nbLbqHBizRM6enl+TT4jXF+clikE0HMIbqwTqc9rsBUtCy2TFP+9JkBGvS5gIqoutoA7y8Ssn5mI9LJ5O8QZjeB+MLL29x6n4lY7laiURtTF/rYr8tAF8EsscbT+gt0riuu+9MiVF82xsvNkE3aSzq8j2V35GhSNANBeTUppZDMYTbFvBMkKSDy8GlWG0AbouJbV7KDBeurJJgXgMzc9JjUdMdqDCevwr9ZyAap+rjo1rFBP2atu5OzOB1NcdR8NIVM13OBvAAHUXWaCgbFjeJBw1wgBu73MezuxbUc6t4wd4KqcY9wHeJYd29FTumNeX4pz14Vi1RirJVan1FLPprsbANVFKPuFei3cIYW6p2BiNAuSnWKCpB+lviV3zwLQXsvck5F5N27JgvofwUFIDrQLhEHUpH2nQna1/O34CYPtifZfJHQqtno1KX/plAXWIz/TcJW5uk5Wg0X1n5lrq9Qwzc8TC1rWbI9dx115qzHFwsx2FvNrfLP8XmsSKQ9VMlWrfK6sPg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(18002099003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?M6vfXZmBmF0Y2VGKuGo0AGPeJMqbS5LKqHty+xjmRJEQgwiV2odJBb6BLMr+?=
 =?us-ascii?Q?wzBKXkf4Jc21lCDH/gY49yWcVkrQvq9sr+VLstnighap8qeP/mlXPqp03jnu?=
 =?us-ascii?Q?gf+5QwoOBxJFZb79LdT0wInXnbbOe3aHepT8W/2burStuGj7xJaKjMVTM0/N?=
 =?us-ascii?Q?s7EGqk5lnVg8MD3yuqMcok4aofjKHRZr+dV2FIa5qsVa0O5NwU3U+PrTnW7j?=
 =?us-ascii?Q?0rZOmDhK7t02zKuQXacACMNkfCn6uqZGAmK7i/ctxW+y09tezUAQyGckS6E5?=
 =?us-ascii?Q?d06yD9jKAAAurjjKtGhVtv758FdxhqEvciwIaUqXWCbag09eyXfw9dSjXRO+?=
 =?us-ascii?Q?9UVS2xlvxmGipo8mcTOnANUEhqepYdF8Fx7qGD4QExs4wDXpj1wfy7Dv5IbN?=
 =?us-ascii?Q?oFXl0HZ9YqPY2K9HyHrYqXxrzHwBxPfl2ObgS72TvV7hk62QPV/Kc38uLjY7?=
 =?us-ascii?Q?DcIzPoDJPswSVvuHOMidkkLMLhXG6ZkkJcd3dskT1f92ODxDjv/VQi2vbpXG?=
 =?us-ascii?Q?W25Qa90A0q9qSnfqEKvgZeoDIrJbTunxnWhKfDEB3ucyGbD3dddgfglTZzQG?=
 =?us-ascii?Q?XYOLPSv7DL1QJ967oFJQb60BaVrbDhVQUVlL/iQ7XCpm/Byx8Er922tQA3qn?=
 =?us-ascii?Q?ljoMe7sscHXp9x7RnkGg6vbIksIv1esNhBHzhwap7SNN72kOvHNzayUwfM7T?=
 =?us-ascii?Q?CRWpSWukWJO9BE8/ZTsgtvVP1I/r4/+lyxMHoGHAfilloySUbtRJ2GUDPzKU?=
 =?us-ascii?Q?jpLzJbzw21mIipTwvtZnTliYtw7HVim0jPSYMwW4gQD9WuA+5n2TxOkwKf9E?=
 =?us-ascii?Q?lvivbBcpsi7DUtfQ29MDmwD9oqNyNe5E5CMOefq6ivPENdgkeUvQY9IWEH9Q?=
 =?us-ascii?Q?TWXmrYGlCHH/cy+NkJXw2yYbOBpk9CHQrIx6mam/3lsAMMDrzoWtOQYq9Cnf?=
 =?us-ascii?Q?3PvTGQp5ldqEpK3cKOBPFSuh0a0jwHduBFUXWVZoP/PLFYFYlu0+XLCEvjTo?=
 =?us-ascii?Q?LJwiVV3mfNz9nT/TfTAZ1OR04xmEyUHt5C2zk4epgnE2pmV/uIP3fQYC3MUz?=
 =?us-ascii?Q?pGaAgsbgz4Krbu3gPKG4AL/PJrACOjeDSgQBdQImN4NYec/YpusNApe0ySff?=
 =?us-ascii?Q?DMyfSWsToTperTLzVPoghStA8dKV6GKPV5v/BeoXwhdZV4qNEovtBo5xGkMv?=
 =?us-ascii?Q?TaqPSu2XDNs1wnOR0FGsIDLgOBTiGS/Ji2JlAIz8EBaoQ8KZlGBNj3e55WJf?=
 =?us-ascii?Q?RuhIK847SfsguGeKA1tXyHZPILu2tNWKjKMlwZ90fgImdXDZlqtF/Aieb1B9?=
 =?us-ascii?Q?Wp1X5OyT8t1+AsQtkBGbAa+KgguT/9DCpP4ATGZHSQWwgDozwLd/mrYtFUu1?=
 =?us-ascii?Q?XBSTJfscZMP//KIYw/1v3h/0iQGm1y5MfBSb9jj4Max/zcPU8XFHrVWYUAxW?=
 =?us-ascii?Q?mzS+y9vcOBb/RnGiQZL4pRTgGMcJBhDNyFNTZT+rqmqMlfjdX2EqrEgIkYRb?=
 =?us-ascii?Q?/1iL7E7ehI78eAA8V95YT+t431bUJKlPxA5OW79R/HP85opSO/CngoQAocOf?=
 =?us-ascii?Q?VTagGS2zsGAxLNIlGzxYbA5suQvZvnf5bFmTht9lky+VAfNfLt/laILARN6D?=
 =?us-ascii?Q?gE3Gcw/B4WfrBfWN8ZC36/8ujL8blC24y2jVYezPjoP5C0yv6ZwSIakff4Lh?=
 =?us-ascii?Q?X9zpyIdGWaDRIolm2sHDGqnHO4BDtGsEESqjQURGgU8LVH65PzNF3vs1Ny+4?=
 =?us-ascii?Q?hOui78RhIg=3D=3D?=
X-Exchange-RoutingPolicyChecked: akhN2xnLMuUmXgcPe99oqAJMariVpUsyhFGTFdPuDcwIFhNKC2WugqXS1myOAiAXVDG6NLmiLjz3ETu34amN6rWBY/yafzfxmBUx1jmE2DbeFu9rHCgoUz4/L3i2V1Qyg3jnGtwfHhwu3cCjgLOltnt6hQMUvwXMSQuSWAaee3DSZ3Xm7/YyB5K/eSL+w0n+a3yZb5DO9rtF8mvKfWa7T6ZeCtIcjoTljZeXLiCYKru0TL1zq6KpLtsDBTdoi8kRNNaqrIBLWQKDU+hnabSVeNNf4457Hr1SaNbyzvx2pGpZKOcjfg/J0kiQ2Rm3IZ6aLrjpMCETrEGYIiNapgEgXg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2981c3dc-1d02-40e5-306c-08df55e517dd
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:10:54.8775
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CQ0/MC+M1/rzA2FU9YQZVMLboVKCOF33gkr3uuhFoek/jkoaw5Snio5FRbnMxMsdfXSYccvrT7sRY5WCxRe+Jg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR11MB9972
X-OriginatorOrg: intel.com

On Thu, Dec 03, 2026 at 03:37:35PM +0800, Hang Zhengyang wrote:
> task_cache_work() returns early when invalid_llc_nr() is true, and it
> updates grp->nr_running_avg only at its end. invalid_llc_nr() also tests
> that average, so once a burst of threads pushes it over the LLC limit,
> it is never updated again. The process then loses cache-aware
> scheduling until it execs or llc_aggr_tolerance is raised, even after
> it goes back to a few threads.
> 
> The early return is meant for single-threaded processes. Split
> invalid_llc_nr() into llc_single_threaded() and exceed_llc_nr(). Return
> early only for a single thread, a zero llc_aggr_tolerance or
> exceed_llc_capacity(), and test exceed_llc_nr() after the scan has
> updated the average.
> 
> Processes over the limit now scan every epoch, and the limit is tested
> with the current epoch included.
> 
> Fixes: 7b34bb1ca324 ("sched/cache: Skip cache-aware scheduling for single-threaded processes")
> Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> ---

I tested this patch on an Intel server with multiple LLCs.
It fixes a large run-to-run variance in hackbench threads/pipe with
one group and 20 fds (hackbench -g 1 --threads --pipe -s 100 -f 20).
Under this setting, the number of threads just equals to the number
of CPUs in a LLC, which exposes the run-to-run variance issue.

Without the patch, all the threads usually stay in one LLC. But in
some runs nr_running_avg crosses the limit partway through, stops
being updated, and grp->cpu stays at -1. The threads then spread
across LLCs and the run becomes up to ~10x slower, so the results
are unreliable.

With the patch, all runs stay aggregated and the results are 
very stable. Run time is normalized to the mean of the patched
runs (lower is better):

               before                    after
  long run     0.96x - 9.35x (CoV 70%)   0.98x - 1.03x (CoV 3%)
  short run    1.00x - 1.54x (CoV 16%)   0.95x - 1.03x (CoV 3%)

The CoV is significantly improved, so with the change suggested by
Tim applied:

Tested-by: Chen Yu <yu.c.chen@intel.com>
Reviewed-by: Chen Yu <yu.c.chen@intel.com>

Hi Tim, do you think we can fold this fix together with footprint
patches which fix the issues from Jemmy Wong and Jirka, as a series?

thanks,
Chenyu

> 
> Notes:
>     Tested on tip/sched/core 74ce3843347b in KVM guests with debug kernels.
>     A process runs 16 busy threads for 1.5 s, then keeps 2 busy. I read
>     nr_running_avg and grp->cpu with gdb, two runs each:
>     
>       guest                   before                after
>       2 x 8 cores, no SMT     avg 8, cpu -1         avg 2-3, LLC set
>       2 x 8 cores, SMT2       avg 7, cpu -1         avg 4-5, LLC set
>     
>     Cost: on a 32-CPU guest, four hackbench -T processes over the limit
>     take 0.665 s before and 0.663 s after (15 runs each), and
>     task_cache_work() is below 0.01% in perf. I could not test a large
>     machine.
>     
>     Not changed here: update_avg_scale() rounds each step toward zero, so
>     near the limit the average stays on the side it came from (with SMT2,
>     5 threads after a burst stay excluded). Rounding to the nearest value
>     makes the decision flip often around the limit instead, so that needs
>     hysteresis and a separate patch.
>     
>     I used Claude Code to find the issue, write the patch and run the
>     tests. I reviewed the patch.
> 
>  kernel/sched/fair.c | 36 ++++++++++++++++++++++++++++--------
>  1 file changed, 28 insertions(+), 8 deletions(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 2d9d3d686261..24cd99ed54aa 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -1492,13 +1492,14 @@ static inline bool fits_llc_nr(u64 nr_threads, unsigned int nr_cpus)
>  	return nr_threads * 5 < (u64)nr_cpus * 4;
>  }
>  
> -static bool invalid_llc_nr(struct sched_cache_group *grp, struct task_struct *p,
> -			   int cpu)
> +static inline bool llc_single_threaded(struct task_struct *p)
>  {
> -	int scale;
> +	return get_nr_threads(p) <= 1;
> +}
>  
> -	if (get_nr_threads(p) <= 1)
> -		return true;
> +static bool exceed_llc_nr(struct sched_cache_group *grp, int cpu)
> +{
> +	int scale;
>  
>  	/*
>  	 * Scale the number of 'cores' in a LLC by llc_aggr_tolerance
> @@ -1512,6 +1513,15 @@ static bool invalid_llc_nr(struct sched_cache_group *grp, struct task_struct *p,
>  			    scale * per_cpu(sd_llc_size, cpu));
>  }
>  
> +static bool invalid_llc_nr(struct sched_cache_group *grp, struct task_struct *p,
> +			   int cpu)
> +{
> +	if (llc_single_threaded(p))
> +		return true;
> +
> +	return exceed_llc_nr(grp, cpu);
> +}
> +
>  /*
>   * A task counts in nr_pref_llc_running while it is queued on its preferred
>   * LLC (pref_llc_queued) and runnable (!sched_delayed), keeping the counter in
> @@ -2018,8 +2028,12 @@ static void task_cache_work(struct callback_head *work)
>  				     READ_ONCE(llc_epoch_period), 1)))
>  		return;
>  
> +	/*
> +	 * Don't scan for what can't be aggregated anyway. The number of
> +	 * active threads is only known after the scan, see below.
> +	 */
>  	curr_cpu = task_cpu(p);
> -	if (invalid_llc_nr(grp, p, curr_cpu) ||
> +	if (llc_single_threaded(p) || !get_sched_cache_scale(1) ||
>  	    exceed_llc_capacity(grp, curr_cpu)) {
>  		if (READ_ONCE(grp->cpu) != -1)
>  			WRITE_ONCE(grp->cpu, -1);
> @@ -2095,6 +2109,14 @@ static void task_cache_work(struct callback_head *work)
>  		}
>  	}
>  
> +	update_avg_scale(&grp->nr_running_avg, nr_running);
> +	if (exceed_llc_nr(grp, curr_cpu)) {
> +		if (READ_ONCE(grp->cpu) != -1)
> +			WRITE_ONCE(grp->cpu, -1);
> +
> +		return;
> +	}
> +
>  	if (m_a_occ > (2 * curr_m_a_occ)) {
>  		/*
>  		 * Avoid switching sched_cache_grp->cpu too fast.
> @@ -2108,8 +2130,6 @@ static void task_cache_work(struct callback_head *work)
>  		 */
>  		WRITE_ONCE(grp->cpu, m_a_cpu);
>  	}
> -
> -	update_avg_scale(&grp->nr_running_avg, nr_running);
>  }
>  
>  void init_sched_mm(struct task_struct *p)
> 
> base-commit: 74ce3843347b0fe192e9bf29f46e1a266515defa
> -- 
> 2.53.0
> 
