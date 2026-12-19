Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677922;
	b=s/1MCUhnezJowPUZu1appASzXM7vvbqVWya5pnDn/sR0kkU3uj8fEfd2GSe50YB9XOOw
	 CSPM0D8XuFhPpWmt1yv7aTDDeuicmhFHuW4UBLqv8/O1d4fLGBC1HZ1mVKO+Vt8yg2IFr
	 6WhRK84xpyoYhnmS/hMcl6QIAnJn0nR5c/JNnVAHYBf9t3Q0Gf1LERg22g8JQI3gjmxOl
	 uQvrtFxKXkL2hiHf/KOMK1QtyjNrDqYVF2n4Mxg/XkOK1/SwQSMuuN8YEoRvtSOKULTFY
	 CEjSaz4YK3HoOTrwCxcSZeSVhPQMNoReiLVJf3xf/n/puuo/dLp0Z1b5HK1VRn3ribQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677922;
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
	bh=paiLSVSfQsksBB4ymozQxGP9n5XvhC70kX2n7ifmyOg=;
	b=FsY9yXuykPUke+e5dQSgn2NAs94o02HDYkLhWRDhtC2htI7+3hlmSFzyPlgYWtEqGB/A
	 qL1jDSeS38a0kAnWKfoHJvw6RvtsLEnx0jCLAWR7Ej924o4N6xdejIkOay+sxiMyxVfKJ
	 BfrKLFbAurT0yTgTjuihe8kPCPeKwesgMrGKLPDpSsABV94oB4OY55qha26tSrwJy2CAu
	 vy8x43+LvKuM3RNsZAXqHD4xXOkq18z4mQ7RDA3pb7vEzI07fWAl/jeWN3FdOVA5yK6Ik
	 u2rwf5/56fMZOVfRLP1A8lXdUq10Il7aufR1LixP7Q/DHrBxWI1aeBdg2TEzEfk8O7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bTP16uOr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7294606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7294606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bTP16uOr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797677921; x=1829213921;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=paiLSVSfQsksBB4ymozQxGP9n5XvhC70kX2n7ifmyOg=;
  b=bTP16uOr+6NHd6kR8uWCUGltVMkWSy90wNYcenKPzLuTDzehAjL4a3ks
   /l3o/gtqQSOXxDwYEobosvAsI9UzxrrCHdowQmtYkQt9wU76BM4xIdnbU
   v1Z9UyaruDOzrlNDypntm2acEyEvdv6zN09aUwIGTpyjq7lNQJzUzpD+G
   XfGvCPfkX08JbQWFt/jmI99RB2cp+StLu1JL5mmWCzigrvZjVzHKh5H5V
   8oGwqA4kWbQXWsJsXkCSf5/4GjLRFL+X3mM6FFh6eJF7/6zmLEqGbOpaD
   onZkAJVw+wpOmTy6P5rK0r14FVfuZyy1CHwALrVk7x/SpJ2ObEEMLTnWx
   Q==;
X-CSE-ConnectionGUID: umGbyWE1T1WJNZ67Wr52zg==
X-CSE-MsgGUID: UI316c11Tu+ngpmeMgIRWw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6690034"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6690034"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 02:58:41 -0800
X-CSE-ConnectionGUID: 6R0thPFhRBynMOzNanCcOA==
X-CSE-MsgGUID: 93QDq7R2QrSEbHJSVky1Eg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18328934"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 02:58:40 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 19 Dec 2026 02:58:39 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sat, 19 Dec 2026 02:58:39 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.31) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 19 Dec 2026 02:58:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SPOIC983b4CP+LyGeQzqn7sMmEU79JuB2gSWAd1K/LA9T5gXeNgZJPjtUSLzxvhsa/CjjOccBoBv9SE3ZHSZmK8mUEkJzXJOrsn9nY9WewkTLcsH8WmYU0AdHJ3fOWqrPLAZU5j5KJ9A6jPqH4xLAgJX2PdJ+zslnYx9VaIGUwBHhzI5x3Uw9JA3+eoFil3Y8Itz61tERw3VqtGQxqAqWzJ/RtAY+eDvb5CbnklGtTPVz3miNS/N7yEPSWJL4YslVPkEh5ItR/1kKnL201bDAI8cazHLNl6uh3GJwk3+b7nr5xcuIZRR/W5wZJ/Em6BsYlYFfPM2wCS0Ijz2oEFI5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=paiLSVSfQsksBB4ymozQxGP9n5XvhC70kX2n7ifmyOg=;
 b=HWGCS4kpndJD5o7TsZHZBwJBn/BEtCuQ3bCNnsuxW2CRKE8hfpRLdzlYOV2TJwPeVtBFs1mjYlAyVuYzL444NkRXG34whv6AknWTj8hJamCKSQlpgn075sbQfFCGjB32ChmBys55Oa1pHqqqyANNbfyROCd/cYWEZvdRmvGvIlgi4YqRRiP1HhtrsCCzmcq2jT6H1xrqNSdmFrb8fMKWksFhhx8TbQewl4keBvKXTf5RBR0+VBJwWCKxCAV12EokqxpRJ+ue23gmbvIF9JfVGlv4+BoF6qEjr99Av2jft1FPgF27m65Qqh+5lcFlFYSoKvTAjO2es8cy3Tu+A8PnuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 BL1PR11MB6052.namprd11.prod.outlook.com (2603:10b6:208:394::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sat, 19 Dec
 2026 10:58:28 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0731.009; Sat, 19 Dec 2026
 10:58:28 +0000
Date: Sat, 19 Dec 2026 18:47:31 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Jirka Hladky <jhladky@redhat.com>
CC: Shrikanth Hegde <sshegde@linux.ibm.com>, Tim Chen
	<tim.c.chen@linux.intel.com>, Peter Zijlstra <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, Juri Lelli <juri.lelli@redhat.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
	<rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
	<mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	<linux-kernel@vger.kernel.org>, Hang Zhengyang
	<hang.zhengyang1010@gmail.com>, Jianyong Wu <wujianyong@hygon.cn>, Jemmy Wong
	<jemmywong512@gmail.com>, Phil Auld <pauld@redhat.com>
Subject: Re: [PATCH 6/6] sched/cache: Use the RSS as the footprint floor
 until the second NUMA sweep
Message-ID: <ayZgw5nw2kDLoYW0@chenyu-dev>
References: <CAE4VaGBaBaZeTCfmMvW8Jm+8hAHnsiepJ33eOZ_Z+FQwNys7VQ@mail.gmail.com>
 <69e4ce56920ab98fbc3972c969bbc1f56eb9f0a8.camel@linux.intel.com>
 <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com>
 <CAE4VaGC8Ek3_k+pq1uUnjEOiDnv2SooeW3Cfb+CvNKO+2nezmA@mail.gmail.com>
 <ayKEhIygu79WYH5t@chenyu-dev>
 <e1cd8c93-0831-45ab-ac3b-5ca517f1cb51@linux.ibm.com>
 <ayPS74A51duCV52t@chenyu-dev>
 <CAE4VaGBNw4ZzGGbOv6BXJSRxwqMenh0U4hJWjsbCANJ6E5dMGw@mail.gmail.com>
 <ayVEYKSx7ZYzgVNi@chenyu-dev>
 <CAE4VaGAW7Lu+gQHCQ4DMDUrPS4kLKeGiYmfWyQ=9HdPbFh2VJQ@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAE4VaGAW7Lu+gQHCQ4DMDUrPS4kLKeGiYmfWyQ=9HdPbFh2VJQ@mail.gmail.com>
X-ClientProxiedBy: KL1P15301CA0066.APCP153.PROD.OUTLOOK.COM
 (2603:1096:820:3d::14) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|BL1PR11MB6052:EE_
X-MS-Office365-Filtering-Correlation-Id: aafa1a75-76b9-4606-ef0f-08df5dbf0253
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|10067099003|261022105027099003|260925021311599003|260925022911599003|260925021911599003|261026121527099003|261022075727099003|261028144727099003|261026140227099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 99iXy4FP5xH9IEfn1I8Ir+KYCtkgwQFt07qMhfMDURtJWpWuK05ZPrWdiUc2vX5FcJS4O65Y805h6FgU9DC1ujrZDH326xOyvSijrhI55/kbS8TdlIwouhzfTjJiuwzm0MB8h42ZwTEiGjscK8jhtJ1+KY/092XX/x9gAFX5YfTpGlX360rR38VbxIlhP2vzsjiWG+AMA3uJmoNNwa6GMTy4px/RD52hq8THsrEtKJ1ODlNwMB/sYIWH8QHhISmb0jfzMvTIax6jUgTLdxQ4YvsLLk+ysNNlFJDM7JJMfqPUh0gi+yTzKu8Oh5i9jIc1pKEzIqdykM0mZu5k/MzJfZYjzgvvl74KSv/2qH/qWczAQ2siL384uvZ9WyK3zd+pgs4MgqSfzOZAMi4pMEHJupq/QXouUxnNqe40OfbAda40msOAIIUc+c5PpmOTmFkMIcK8JT1Gs4R5fsC1GTTYtp7fZtzWMabXTtsBjqdHWzjbL+8z+pciaI7ikghzAopoHJrAWFcJTb8QJEi6mTkAc16FLgDxRVu9+eWkBbLvtwnVzpcrlBusNIgLFl//JsQGhzBP0wKBxzvaCUWlxaBh3n+pr/x7B4A8hUWFAzSXW9+hdZX5ahQonL6n75hhnnYnuVPjl66An9+mZigW9VjAiGbu72e9SmmmhtEYJpPIpHA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261022105027099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026121527099003)(261022075727099003)(261028144727099003)(261026140227099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ki/qoxLfnM7oa7KUtqHJdDx9oggZnKtHhqpZCEubfbxvatGSVNaVKy/xESeF?=
 =?us-ascii?Q?f/IfXXaOUBBk+qcy+5PbO8GC6EfMGUhU/YyNjy8R0MAEOp5yCRRMGpRR+gg6?=
 =?us-ascii?Q?z1QQdHVYM0pDkHIwevYg5rQlK3wwsky2mP9bUvvKV8JTEldFkPISDFdvcdFz?=
 =?us-ascii?Q?aPmqkfxa3U0iJQGPntRp5BJvUG5yftrYvONppNEWm7Dl/bQZV5Rb29VqASud?=
 =?us-ascii?Q?Cb5Kysd4HBMgy1w6/HVH1+sDvmfG2+d91C+uldGAtuQv4x9/AS26jnK0Vp1b?=
 =?us-ascii?Q?03V5EWKg2hw+V2BcznWfzJrnfK5h0w79ZFx+93+aeuUpy353t7mU325krfV8?=
 =?us-ascii?Q?cVshkvE3S7y8VYS0IYuTo0k4K7aoclRmUS4neAkHtZCqW+KIBPUsA9EMQi+x?=
 =?us-ascii?Q?r1KMVNf6U+is4sQGWM4k+hIZEV1uHV65e5ohv0J46qvrU1hSwDpuMPRqXQB9?=
 =?us-ascii?Q?I597QRMlSCUbZ7Xwq5z6iYmDMZoZbKl/fwoveIBM6zRbLGOBEcAaQ2O4+lop?=
 =?us-ascii?Q?XZ8s8b9JDFL4xvcldR/vEEHnH9GCAvCujNPGcLlNVcBYAOhQw06biFTf8L4I?=
 =?us-ascii?Q?it19fLl5oyOKa92yOAeu0El6XwVmhTYw+nmlRSzaIwEXxtfe8Y1dYeWHYoz+?=
 =?us-ascii?Q?Ocp0TKvxnLbSavSXb5XMg9szJq9XDF7Ypz6NUtiOv6aDzuonqatOG3uhcLuF?=
 =?us-ascii?Q?hjS9N97XadtJ3DOkA8n8hBFPNqyAx9wsPf9a7oYqnBBn6Rytc7kv4YRqUebg?=
 =?us-ascii?Q?8IZA0bRCSex7EP/4WoFsTsL0+JVaVSil9vrdFla5WKzAfYklrdvchgZmxyvg?=
 =?us-ascii?Q?WWrZdI9bZxffX6vinfdSRZfMTZOOmXQIho7ahg9S/i6guGvSpQMaMB8mIo7g?=
 =?us-ascii?Q?0SrsSt9Sn5Z1bNxdy7zHNar/NhkaX4lmsoR0bebe6nmP0+8v4yO147sjApO+?=
 =?us-ascii?Q?9NHe7C7trvIrs316zFh2f4DTcCV07bETigA0vLIlYL9MaPL2q3ayuTSB6hLG?=
 =?us-ascii?Q?jH78XvspiPd4lrjQ6e9/FgqjGYZJe+oTq990CggoWl7UNyjB+ySriKm7u3vd?=
 =?us-ascii?Q?7o/FuEuQ/gUAz08wGJLBxBw1x1wD8MQjkuhrK7HMSWtndYvuTW9UNQzDcABa?=
 =?us-ascii?Q?S2X04MAJ9KKDr1cSeoBnfbwOTbfos72SoZsDY0eA1yWOuujy0ppJ87fz3E6J?=
 =?us-ascii?Q?jeQMD1KYvFOl+AQqtg41p00c+OikrKYfsGqu4W+uxOeUrTll2MCvVECneRfr?=
 =?us-ascii?Q?W5tIoQ+seiVF1NprzNQQjoHt56GrC7tVw0IRa36bc3qjfW0CPc0MK5TLJvGK?=
 =?us-ascii?Q?2BRdMMmco0XspYo3cXwpKypfiZxubrXaw7zze5+3SO1haI/oUAShZnxz4MTQ?=
 =?us-ascii?Q?+6aagXKqk5XXgp9n2YOvRtjox11aUuv3s+Ze31J9jLucQhb3wVclGmAlGheY?=
 =?us-ascii?Q?MYphwCOcIC6T+/nFIzyRmjZn1AUl9+E2VeoVZbbL51MDx75pj44o+uAYpw3y?=
 =?us-ascii?Q?e6athznRzz9dpeOqs4B9lfbqYy7FW3PvzZr4A3at2QfYPNNaAYT0gPTn7rsW?=
 =?us-ascii?Q?rKOhhHJ1yGiQsTOL+21HKxW9KEGm8U+d93GDLeAYUyXy3pjOFb6ZJWmypsVE?=
 =?us-ascii?Q?ABtaAzEXu/AuDoXRMu7ebK4f+yD3/+G6RULiXm8T1yW99h4DbpfuxSjzRSDq?=
 =?us-ascii?Q?Gcgpn1TkYHmFZBvwLqAlzzh7qDlcn9I1smrH7TGwvMlA1CUBhizNRdvkeAyY?=
 =?us-ascii?Q?AlChWQpvww=3D=3D?=
X-Exchange-RoutingPolicyChecked: SmYFfMgp3q9N+6w3qwnFQK7TmvNueU8mswvBo+KCcUGfwA1ICLh4Zs8zUJrL4cfrIi+jJXDH2Z4EwOn5rqtsU99ObRhaNHohSb4YUX5f4Zff0Y6PHZmFMqRKCSGW+R00NKax44KujPmQjkTa69deFwbhL9TbUUA1bJ0/dqVVWhzHr+aFO2+WZwvnPB/HxgHISEqgDHXwY3VB2vjnbvGYM56qVXxhSyzKxy64QcmEiVPWEQqhQAlWroBi3UyA2iosElgZq91vHdlbZfSTpYP4FeWTCloZIkDzHKXdZUgoNreEoDabRHWxY3k3BzV4bp7yRnccp42S9M78GrCvPfpvcQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: aafa1a75-76b9-4606-ef0f-08df5dbf0253
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 10:58:27.9558
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K9eMsbJTtIbV8M3YMNZQtjcI+8wAjS5NRvythA5MyntMhF1imlEnWG6ORsqS3WUWzFmsvivFYlzquahptwaqcA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB6052
X-OriginatorOrg: intel.com

Hi Jirka,

On Fri, Dec 18, 2026 at 06:54:15PM +0100, Jirka Hladky wrote:
> Hi Chen Yu,
>

[ ... ]
 
> > On the other hand, you mentioned that nr_running_avg remains 1 for a
> > 2-thread sem due to the division by 2, and we lose 1 during each EWMA update.
> > I think adjusting the step a little bit during each EWMA update would
> > mitigate the lost-step issue, something like:
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 3047288661f8..a8f9602ad64f 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -2110,6 +2110,7 @@ static inline void update_avg_scale(u64 *avg, u64 sample)
> >         int factor = per_cpu(sd_llc_size, raw_smp_processor_id());
> >         s64 diff = sample - *avg;
> >         u32 divisor;
> > +       s64 step;
> >
> >         /*
> >          * Scale the divisor based on the number of CPUs contained
> > @@ -2120,7 +2121,11 @@ static inline void update_avg_scale(u64 *avg, u64 sample)
> >          * factor of EWMA in update_avg().
> >          */
> >         divisor = clamp_t(u32, (factor >> 2), 2, 8);
> > -       *avg += div64_s64(diff, divisor);
> > +       step = div64_s64(diff, divisor);
> > +       if (!step && diff)
> > +               step = diff > 0 ? 1 : -1;
> > +
> > +       *avg += step;
> >  }
> >
> > Each time we move at least 1 step closer to the latest number of active
> > threads, if the old value does not equal to the latest number.
> > So in the powerpc sem case, the nr_running_avg for each stress-ng
> > sem instance is 2, and it is refused by exceed_llc_nr() and aggregation
> > will be stopped. What do you think?
> 
> Makes sense to me. The integer step (sample - avg) / d is 0 whenever
> the gap is smaller than d, so the average stops up to d-1 away from
> the real count. On the IC922 (d = 2) a 2-thread process stays at 1.
> On an LLC with 32 or more CPUs (d = 8), a 16-thread process climbing
> from 0 stays at 9, and one that drops from 16 to 2 busy threads also
> stays at 9. Your change removes both cases.
> 
> On the IC922, 2 threads x 4 CPUs plus the 25% margin no longer fit an
> 8-CPU LLC, so every 2-thread sem process should be refused. With every
> process refused (aggr_tolerance=0) we measured sem within about 5% of
> CAS off at N=16, with the threads spread like CAS off, so that is what
> I would expect here.
> 
> Two side effects to keep in mind: on the IC922 almost no process with
> two or more busy threads will pass the thread check any more, which

I suppose this is the expected behavior or trade-off that, for a system
where each LLC has only 2 Cores, the bar to do task aggregation is relatively
high to avoid resource contention. Not sure if other powerpc has LLCs that
occupies more than 2 LLCs.

> matches the small co-location gain we measured there (+5%); and on all
> platforms the check now sees the real thread count, so processes that
> were undercounted while climbing are refused more often, while
> processes that went idle are accepted sooner.
> 
> We tested both diffs on the IC922 (RHEL 9 backport, on top of
> everything tested so far), stress-ng sem, CAS on vs off on the same
> boot, median of 3:
> 
>    N  threads  before  with both diffs  CAS on placement node0/node8
>    4      8      +2%         -3%                 6/2
>    8     16     -15%         -6%                 9/7
>   10     20      -8%         -4%                11/9
>   16     32     -20%         -5%                20/12
>   20     40     -24%         -5%                29/11
>   40     80     -20%        -14%                72/8
> 
> The threads now spread over both nodes like with CAS off, and up to
> N=20 the loss is at the aggr_tolerance=0 level we measured before
> (-5%). NAS MG class C stays neutral.
> 
> N=40 depends on where the processes start: started on node 0, CAS on
> loses 16%; started on node 8, it gains 6%. Either way CAS moves about
> 5 more threads to node 0. Tracing task_cache_work() shows two causes:
> 
> 1. The thread count is a snapshot of rq->curr over the scanned CPUs.
>    With the new step, one snapshot that misses the sibling (blocked
>    in sem_wait, preempted, or on a node outside the scan mask) drops
>    nr_running_avg from 2 to 1, so the process passes the check. That
>    happens in 4-13% of the samples, and every sem process gets a
>    preferred LLC at least once within 12 seconds.
>
> 2. The refusal resets grp->cpu to -1, so each new choice runs with
>    curr_m_a_occ = 0 and the 2x hysteresis does not apply. With one
>    fully busy thread on each node the two LLC occupancies are about
>    equal, and the strict comparison in CPU order favours the first
>    LLC: cross-node choices go to node 0 5 to 10 times more often than
>    to node 8.
> 
> Smoothing the sample (let it fall more slowly than it rises, or count
> the CPUs where the group has occupancy instead of rq->curr), and
> keeping the previous preferred LLC as the tie-breaker, would probably
> address both.
> 

Good point. I would prefer to bias nr_running_avg toward the increasing
direction rather than the decreasing direction. And yes, we can even use
cpumask_weight(grp->visited_cpus) to estimate the active threads after
"sched/cache: Reduce the overhead of task_cache_work" has landed.

As for keeping the previous preferred LLC, once nr_running_avg is
handled properly, the sem processes are rejected and do not reach the
LLC selection, so it should not matter for this regression. The
tie-break towards the lowest numbered LLC should be OK as generic load
balance/NUMA balancing should place the tasks properly, if Cache-Aware-Scheduling
rejects to do task aggregation, I suppose:

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 3047288661f8..43bde83d270f 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -2110,6 +2110,7 @@ static inline void update_avg_scale(u64 *avg, u64 sample)
        int factor = per_cpu(sd_llc_size, raw_smp_processor_id());
        s64 diff = sample - *avg;
        u32 divisor;
+       s64 step;

        /*
         * Scale the divisor based on the number of CPUs contained
@@ -2120,7 +2121,11 @@ static inline void update_avg_scale(u64 *avg, u64 sample)
         * factor of EWMA in update_avg().
         */
        divisor = clamp_t(u32, (factor >> 2), 2, 8);
-       *avg += div64_s64(diff, divisor);
+       step = div64_s64(diff, divisor);
+       if (!step && diff > 0)
+               step = 1;
+
+       *avg += step;
 }

thanks,
Chenyu
