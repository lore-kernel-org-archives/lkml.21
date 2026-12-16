Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797424930;
	b=VKTD7eF4xgF33Cd1X4rLJfiFvxp2PYX4niLoxkDUWoadtr+qCxpk5n0bAfloJswwfvf3
	 RNSnYeKanGgPBrmCQaktKsscZxz9T/3h0NPJ3ICzIu6QEkxIH+FYD0EYWVFQybG+4rS+c
	 4TyaIAQuY9x6C/WPkHVpZqzyxrGcYvQLIx5VanjAtDa1s7aZhD/IZm65dBvYwjYnnAggU
	 SJFCqA0lLtF67GWEDyRFVzmQ+X2/3Hqu/k+nBJTcTVP8lCWFAujpsHHzm/ZgHUbif3EjJ
	 li2O6Rb+T6txaF5Qb3KeSOKcJ33MK8wYOTltEbatDbrebFPpLXhMG+d6Byjny/Qw4kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424930;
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
	bh=/G65HS3ZNw1IVLdf5AfU8dfQAi/pAjTDU9I0Y5yk8fc=;
	b=N9YemYf42dNEyKcMbeCpCg19lRb9pVPtAgoM+LkO/UB9YmrW25UagT0/EVjHvL7TDM4q
	 j8WTfcEhvBW9fTROdEl5L1e4WTrsOJ77Yl6ghTq/AyycLd1JZQeBzjE6ZdrZlxYwQ1CHX
	 WtRe1dNP9qAMGmXhrFrk3uLwIhzaAmFUkt/S5rXn5MqxWCWKDTP+F8Gopyaw9wb/xDMDE
	 1el/cwvHtmyjpET21TesGHMOTLPaCem7MF5rMiZpZCz6mwjG4517w7wdnj+SzxpEpg09l
	 DsjOhhR3z2hKeCoDw9Sf5w6cAzPRkP6OKItLsBuP/1U5VfATKelmKImJ7hS6jf+vrOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aZoJstFL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19670606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19670606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aZoJstFL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797424930; x=1828960930;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=/G65HS3ZNw1IVLdf5AfU8dfQAi/pAjTDU9I0Y5yk8fc=;
  b=aZoJstFL5DMpJjjI5iBIH+cJ4GrzsavdbilxfAQUa9JTqvYh3UkAGW5F
   9/nCOYUPDntg0qoR5+OJpMAre6LPBhawgC55zDbpNxkPhGGuAK6qvNAQK
   AxTcchOjfrHU+/bgpnUV7E3YjDxOAxGyTkrmfD9kLmoBtPFZMOS1oBeOT
   7keJr6eysrDjXuNdppxI4JITm36mIPgMjDf6/Ehd+wZ/JAiNRlubAUMnp
   o7+46eL2f7EFY2XLRPAr1EbOXQ28dDlj9OY+52bGo8VBQBYRhJyPqpT00
   vTuVeQtbNXqg5Xer+pudXba/YaegzlXMwYnG29v7LQk74OtqKnp4qARdm
   g==;
X-CSE-ConnectionGUID: YG5nrxdeSY6P9xAOJIXCbA==
X-CSE-MsgGUID: bKDRHiA9Ts2+nWvhP/iq6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6435054"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6435054"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:42:08 -0800
X-CSE-ConnectionGUID: c5ZzzAvgT22765DOLlvCrw==
X-CSE-MsgGUID: NfgCm2h8TyWU7sYDvNbjbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17282343"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:42:08 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:42:07 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 04:42:07 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.17) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:42:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r/P/dO1M7+vgF2h5hUwqfbWLNLaaUXrbTTyeUcwKkAKto2CX8eB0v8xZ8lfORAHPII/etFbP4G2DyDWskjkKHI67pqsZqCRQq2dQ8SN3buxrvdqg7EMeGul9fO0eVYJwfnftFxALWbrKGLZPyjmSyYZDFBCbjoIdLAzTxk2Tn/vZ4j4IE9R06gUJR2M2WCk5citgbG/w8EdVPosE7m2DMOMcOwQIB5enZ4Q2TjWKzgTFrr1O+T3hncaja8otJW3f6FiISXp/rxyqOSyyQku6l6ZgROWEBEcI7S+CSGtySGMh8nVD/AeDWaYOWqf3fkSUOG+gREDAV8MgSNRJc+0YTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/G65HS3ZNw1IVLdf5AfU8dfQAi/pAjTDU9I0Y5yk8fc=;
 b=WqdS5CjXIR85heFBuu/f1BRJikT3wAfZzpl41OwItmnwYTfkkS2HL8Ia3Xd0CGNgkBc7Vr8VfubzTU5YXxJswxmFU/1IysQyl6hBxNxboIt1YNpPYf5MNQWsZJeoEgWxzQecIT5jq7Vem6p4Zpjo3KBGOJIYDgsR4Erinvi+72gu9KETVh6ZBT8N7f+dY1btkRi72POFiL+ndpF+39VkVm9J4ADrbaH/2FAhZDxCT1h6k8LJij9XLINcOKMN3um/+87+GJyrU4kBl1Ur3jG9P03xqFqXTpIKv3vSXdJ6cRNN/dprz/X7ThVL3+o1c3XrvrG3IrGqNt4SwAxwjJ2/7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 SJ5PPF8A8418B02.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::840) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 16 Dec
 2026 12:41:57 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 12:41:57 +0000
Date: Wed, 16 Dec 2026 20:31:00 +0800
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
	<hang.zhengyang1010@gmail.com>, Jemmy Wong <jemmywong512@gmail.com>, "Phil
 Auld" <pauld@redhat.com>
Subject: Re: [PATCH 6/6] sched/cache: Use the RSS as the footprint floor
 until the second NUMA sweep
Message-ID: <ayKEhIygu79WYH5t@chenyu-dev>
References: <cover.1796981894.git.yu.c.chen@intel.com>
 <81ac6cb001540d7041a471c3820cddbf96cfb4c4.1796981894.git.yu.c.chen@intel.com>
 <CAE4VaGBaBaZeTCfmMvW8Jm+8hAHnsiepJ33eOZ_Z+FQwNys7VQ@mail.gmail.com>
 <69e4ce56920ab98fbc3972c969bbc1f56eb9f0a8.camel@linux.intel.com>
 <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com>
 <CAE4VaGC8Ek3_k+pq1uUnjEOiDnv2SooeW3Cfb+CvNKO+2nezmA@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAE4VaGC8Ek3_k+pq1uUnjEOiDnv2SooeW3Cfb+CvNKO+2nezmA@mail.gmail.com>
X-ClientProxiedBy: SG2P153CA0022.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::9)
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|SJ5PPF8A8418B02:EE_
X-MS-Office365-Filtering-Correlation-Id: d531c2f1-2c4f-442c-bb83-08df5b71f880
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|366016|18002099003|22082099003|261026121527099003|10067099003|261021135927099003|261022105027099003|261026140227099003|261028144727099003|261022075727099003|261102123227099003|261021121427099003|261009223027099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: R45LlfMigYBuZ0hn9s295OvbCRZsfGXPKxev2enBEL5Odk+Df3C+p67uYJIuejY9KASH8jZk1/tgAjCuYWw/m6iaLWkJHm7l9Tn6G1TdPAEaXuNz5DyprJfQV0Pb5fRMg3NTwqjodHOtlGmjbsflkgBU537MNld+MLnOrqxZ0hgny6sz7xv5DKo9wD+NJ1ZSoEHFhK/b5Zp/h/7Uf0H6cu5qL45kqbzRgvFmmQuVt/562gFE2iquPUOy/b1sSX0HY2i05vGMjyzbXO44GBBBbqy+gDzjYcMKQO3xkEoy5iyNzPC8oP4oaALoIvp2uoYTdkpfDNt8Zh50qaBRZkP0i/nKF/vMyDVdzvUkKR2s9u+4bVlrqUbSg65k19jbso4NaQv0vaVo6or55ITivmhjBuZhrJJeVnbk9f6LQIXrMDuWUGrkTIoCRqePV4UvcBHCjvRVNcmlP0pvO0LqY2PPjFbcZKQmp7rJ06EDirRvcVb3O8Sr4cYtacKRzHsyg6nshX0n3cKTWk7Ow6pWx0URHCzHMGTf+QlcOfmcjYiyhInB08Z0ryoJ6eRwdDcjegMOdNRgN0nnJ3/3ExmBFtyW8ySSljvnqPpE97m2h2zRcPV7eYKmiSk5/xKp13pq+7liFCpRy6TxyyqlG6qMGGEQTWSC77QIuPdlwvgpodFPzDI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(366016)(18002099003)(22082099003)(261026121527099003)(10067099003)(261021135927099003)(261022105027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261102123227099003)(261021121427099003)(261009223027099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bkP89UmKvs7F3wZrEvgjf7v5pFQ/1swRDPngaSHhccm223DolIIibYGMJNqa?=
 =?us-ascii?Q?tSgd0ffSofH4s+75v9AfiJo8nGh7KCwe+n5JQ/LgoypgcUsz4acUx01GnrNJ?=
 =?us-ascii?Q?SXvxtR5ethj/qdtRo4MtF3LLOCvBWrIrTX0yDwbiBSoBLHg90e2XNuzG4JqX?=
 =?us-ascii?Q?lP192RM+1HlA/Pfa4MoVrsWCtRhYdYx4zKn6w+oOOfSVpQq+h18jK8rxF1YJ?=
 =?us-ascii?Q?k3pPIzvTTfCLWEc0HCuf8Y+jONFnzN+rAnBu+3/CZOUxYE8wBZL9g4hZnkwO?=
 =?us-ascii?Q?n/rYtq1XFB47nZj9tHlui4r1COpu3DL3hzQjt1I8EnO6OXBVZO69fnsoUB2j?=
 =?us-ascii?Q?DYgO3GoiS6E7XU2WuxT5C/DBxLd+oAkrOU1kbKJfdMsnCKceR+sAhuGOMwPP?=
 =?us-ascii?Q?lVcs8t2J8iols3F0R2Mcn2M+AKzOlanIi8r9AmZACGNtpXSXzG/Ed9AaWe8H?=
 =?us-ascii?Q?yl77sG9bnoG6zLZUI96C7ZVad9SCK16AFHWI1ByDf5UWbHwCOooKXb06wUZC?=
 =?us-ascii?Q?dG1mXkI5sdz2wBWM9ddH/OP5AxxcLt0YKpw3UQtlJOeVJ6Hxa63LGBwq6UsV?=
 =?us-ascii?Q?KtYsav85UEozzDIHlknhFVPUGHDeUIUsAY8I/UascbW7yjYQqvF2Ovv4kOcQ?=
 =?us-ascii?Q?tPcR4DE5mnzqPOOLnJ+uzLV7EUWpoVzLQIRIRPhs0ScxFX5cVjbUySx86bas?=
 =?us-ascii?Q?GdiwlI3LPNRthwrZy0uFvt+pk1YpkZ9NfeIHcv45p+gA3qtb539uCMkAA8Rw?=
 =?us-ascii?Q?og/1hatkkbcWs+J03/D9VwblCgcMgEKkhjg14uth+zDhPEU72tiow+xET1ar?=
 =?us-ascii?Q?DNGfmHMkjTVgh0JcemVi52bNuRILU8x1Sgf8z3QT28m67gJp28n+xoae14LK?=
 =?us-ascii?Q?vFQtd6OgNOFmXEE4FO/ffwYzqIgSvAZ1UHdjfJNjUXGHu9b7qtn9PlY8kHsF?=
 =?us-ascii?Q?2ACaJcFX11mZEb/rC0AQCpxiQmIE0uRUVfUN/DtjMoosYcHcrQ0ecrM2g9fd?=
 =?us-ascii?Q?PgzhRgtA6E/roWzJPt6eGLd+Z9dOaQdUp27J+d1bXv71ZGO63mNqux4U5Ynt?=
 =?us-ascii?Q?cNJCHeojslH9kCTOGFFnRWEnmpc7aY+0CYYsGJ2WWRj5Dxv4M13LRnFnTgt3?=
 =?us-ascii?Q?1E41V0ZYntrCKpKe0JuvVLUhpcFO8+ZQ1ESSkHtdXjUt9XaPZgLT64i6yus0?=
 =?us-ascii?Q?6ePneoxG2oBFiMMJuAGoRcDGd38w9lLUPX8HwJe9F7ctpK+5mzVZBZ8X9wBn?=
 =?us-ascii?Q?fRYfNDdfih/fjr6a6XgWxHNJPaZhsVlwujVSvuvtnJ/wDjv/xyYROov/Dl81?=
 =?us-ascii?Q?DOl/MrTSk8j4vlRBH5lKa1cnrs7dCxrnmo59qYK7j/52uukewdIa71tynoRX?=
 =?us-ascii?Q?dkLRL7S3x0v9vcpK0k2SvxYIbV+QpyT5OvAoKxh4lzQs0Y1nNA+UcNw5zNbP?=
 =?us-ascii?Q?7T/pMRHxIUD3OESsjlPdP+cdOmK++Z/g5H9QTrFYJ0eJyXKT9n8Wqy2qlvXh?=
 =?us-ascii?Q?qF3lZHvKzexvBXHlAhFn1Un1GzZHp3cbNFaH0ivdN/k3sLc1owpH5ZENylKk?=
 =?us-ascii?Q?R7OpS/Qlb87N5IY00CQTS7Ar2ipID+xJbtsDHXEcPfY/k66+13pRn4Hgn79f?=
 =?us-ascii?Q?/nyo/o2qEZwTa9nt20y47AfXfAzEX85AvVEvJikqdAx81FNn0k8d0KRqq4xv?=
 =?us-ascii?Q?smIkPzo7VJMdQTUgfphLk1qlirJPABDfpBG2RBfe53nuX7yT6t5+Q0u1XHmk?=
 =?us-ascii?Q?H1nNJ0P9Tw=3D=3D?=
X-Exchange-RoutingPolicyChecked: f/5XOwQ1hx1RxUPIeuaWZhPob3j13JL7PpkO4837s2zSU0sDdaa6CeR4uo+as/lujcGSW0ZEqANzcg82KlC+BMSDMfCtHN4Bm9XOp50ScWDqjkY4LLLIGzL9G1dKiQDbLKF/gnLs6w2WHZjnwpveZAzmS1of2fU62XzPWrC5onOUu2jdaprqJdySwQqpr6aKwRZ5uw5UVj8QtixW97W2VBKADnRENAXB92iY80XIljmvgWJfdTy1/642cv5pWtU3sHu5Vw/OA5B1mRENM9/NWoQW5hIaUDapshSw2ioJQBbvbbF9rIpmByejT45dEHujkHiSpD173rcidOBc7goDEA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d531c2f1-2c4f-442c-bb83-08df5b71f880
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:41:57.2387
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TWCNVDdIHXfrVmGNCKrJ8Q9T4hfK1pL1fH3Y9DrVaUyUsSSNiJoe7aM0BL74/isRpqgwkt9Qh8Z4G49Ob6+nbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF8A8418B02
X-OriginatorOrg: intel.com

Thanks Jirka, Shrikanth, Tim for the insights,

On Mon, Dec 14, 2026 at 08:17:26PM +0100, Jirka Hladky wrote:
> Hi Shrikanth,
> 
> Thanks for looking into this.
> 
> On Sat, Dec 12, 2026 at 4:37 PM Shrikanth Hegde wrote:
> > Are you on powernv or powervm?
> 
> PowerNV, bare metal. The machine is an ic922 with 2x POWER9,
> and the run's test properties record CPU_SCALING_DRIVER=powernv-cpufreq.
> 
> >> stress-ng sem regresses 29% on this machine, starting at the build
> >> whose only kernel change is CONFIG_SCHED_CACHE=y.
> >>
> >>    34.1 M ops/s (CAS off) -> 26.8 M ops/s (CAS on)
> 
> > What's your scale value?
> 
> The knob is left at the default, aggr_tolerance=1, so
> get_sched_cache_scale() returns 1 for both the capacity check (mul 256)
> and the thread-count check (mul 1).
> 
> > With default, sd_llc_size = 4 since LLC is at SMT4 core.
> > So effectively,
> >         !(grp->nr_running_avg * 5 < scale * 4)
> > So if the scale is 1, then almost always invalid_llc_nr == true.
> > So it shouldn't aggregate.
> 
> The LLC spans more than one core on this machine, so the check
> passes after all: the cache domain is a core pair, 8 CPUs.
> lscpu (from the run's raw data):
> 
>   POWER9, altivec supported
>   CPU(s):                160
>   Thread(s) per core:    4
>   Core(s) per socket:    20
>   Socket(s):             2
>   L2 cache:              10 MiB (20 instances)
>   L3 cache:              200 MiB (20 instances)
>   NUMA node(s):          2
>   NUMA node0 CPU(s):     0-79
>   NUMA node8 CPU(s):     80-159
> 
> and the first cache domain from lstopo --of console (trimmed; there
> are 10 such domains per node, 20 in total):
> 
>   Machine (1019GB total)
>     Package L#0
>       NUMANode L#0 (P#0 507GB)
>       L3 L#0 (10MB) + L2 L#0 (512KB)
>         L1d L#0 (32KB) + L1i L#0 (32KB) + Core L#0
>           PU L#0 (P#0)
>           PU L#1 (P#1)
>           PU L#2 (P#2)
>           PU L#3 (P#3)
>         L1d L#1 (32KB) + L1i L#1 (32KB) + Core L#1
>           PU L#4 (P#4)
>           PU L#5 (P#5)
>           PU L#6 (P#6)
>           PU L#7 (P#7)
>       ...
> 
> Each L3+L2 domain holds two SMT4 cores, so a cache domain is a core
> pair: 8 CPUs per LLC, 10 LLCs per node. sd_llc_size is 8, not 4. One
> naming quirk you may find relevant for the cacheinfo work: hwloc
> reports the L2 as 512KB here while lscpu/sysfs reports "L2 cache: 10
> MiB (20 instances)", so the 10 MB slice appears under both names
> depending on the reporting path.
> With a stress-ng sem process keeping both its threads busy,
> nr_running_avg settles at 1 (the integer average with divisor 2 never
> reaches 2), so:
> 
>   !(1 * cpu_smt_num_threads * 5 < scale * sd_llc_size)
>    = !(1 * 4 * 5 < 1 * 8 * 4)
>    = !(20 < 32) = false, valid
> 
> so invalid_llc_nr() lets these processes through, and the capacity
> check lets them through too: with llc_bytes == 0 a zero-footprint
> process compares 0 < 0. Both gates pass, and the processes stay
> aggregated.
>

Ah, nice catch, how about:

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index c6f594f2d764..2c54ebfff40c 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1442,6 +1442,9 @@ static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
 		 * excluded.
 		 */
 		llc = sd->llc_bytes;
+		if (!llc)
+			return true;
+
 		footprint = READ_ONCE(grp->footprint);
 
 		/*
-- 
2.25.1

> > with scale == 1, one shouldn't see all threads on 1 SMT4 core,
> > while other cores are completely idle. That is expected behaviour
> > irrespective of SMT value.
> 
> To be precise, the packing is node-level, not within one core: the 32
> busy threads of 16 instances end up on node 0's 20 SMT4 cores (9.3 of
> its 10 LLCs, 18.3 cores in run averages), with node 8 essentially
> empty (32.0 / 0.0 placement samples). Without CAS the same run
> spreads to 21.2 / 10.8. The cost is staying confined to half the
> machine with SMT4 sharing.
> 
> One more data point that may help: we ran the RSS-floor version of
> these fixes (the precursor of patch 6/6, on a RHEL 9 backport of the
> CAS series) through CI on both IC922s, and it does not recover the
> sem loss: the patched kernel is -20..-23% vs the same backport built
> without CONFIG_SCHED_CACHE, at both 16 and 40 instances, i.e. the
> unpatched CAS level, while the same kernel recovers the analogous x86
> case (lulesh on 2-socket EPYC 7542/7502: -0.7%/-0.6% vs the CAS-less
> baseline, from -13.5%/-12.5% with CAS). So the RSS floor closes the
> zero-estimate window on x86 but does not restore the spread on
> Power9.
> 
> A same-boot A/B on the unpatched backport (CAS as in v7.2, before
> these fixes) points at where to look: with aggr_tolerance=0, where
> both gates refuse every process (scale == 0 makes invalid_llc_nr()
> refuse all), the threads still stay packed, while enabled=0 spreads
> them. So a CAS path steers refused processes. From reading the code,
> two candidates: the balancer-side checks migrate_llc_task_wrong_dst()
> and migrate_degrades_llc() in fair.c, and the fact that the refused
> branch of task_cache_work() resets grp->cpu but never
> p->preferred_llc.
>

It looks like there is a small window between task_cache_work() resetting
grp->cpu and account_mm_sched() resetting p->preferred_llc, and the benchmark
is sensitive to the stale p->preferred_llc. We rely on account_mm_sched() to
reset p->preferred_llc because it involves per-rq statistic calculation.

I'm curious why the RSS floor check helps recover x86 but not Power9.
I'll try to see if I can reproduce the issue
stress-ng --sem 16 --verbose --oomable --metrics-brief --no-rand-seed -t 23

Furthermore, based on your analysis, do you think migrate_degrades_llc() in
the LB is the offender that uses the stale p->preferred_llc and made a wrong
decision? If so, maybe add the grp->cpu validation before checking p->preferred_llc,
and also use the latest grp->cpu for p->preferred_llc when the task is enqueued.
If you have more clues, it would be much appreciated if we could have more
discussion on this symptom):

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 96e6a3b1b38c..c6f594f2d764 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1519,12 +1519,18 @@ static void pref_llc_running_dec(struct rq *rq, struct task_struct *p)
 		rq->nr_pref_llc_running--;
 }
 
+static int get_pref_llc(struct task_struct *p, struct sched_cache_group *grp);
+
 static void account_llc_enqueue(struct rq *rq, struct task_struct *p)
 {
 	int pref_llc, pref_llc_queued;
 	struct sched_domain *sd;
 
-	pref_llc = p->preferred_llc;
+	/* use the latest grp->cpu */
+	pref_llc = get_pref_llc(p, rcu_dereference_all(p->sched_cache_grp));
+	if (pref_llc != p->preferred_llc)
+		WRITE_ONCE(p->preferred_llc, pref_llc);
+
 	if (pref_llc < 0)
 		return;
 
@@ -11058,10 +11064,21 @@ alb_break_llc(struct lb_env *env)
 static inline bool
 migrate_llc_task_wrong_dst(struct task_struct *p, struct lb_env *env)
 {
-	return sched_cache_enabled() &&
-	       (env->migration_type == migrate_llc_task ||
-		env->flags & LBF_ACTIVE_LB_LLC) &&
-	       READ_ONCE(p->preferred_llc) != llc_id(env->dst_cpu);
+	struct sched_cache_group *grp;
+
+	if (!sched_cache_enabled())
+		return false;
+
+	if (env->migration_type != migrate_llc_task &&
+	    !(env->flags & LBF_ACTIVE_LB_LLC))
+		return false;
+
+	/* if the group has invalid preferred llc, skip this task */
+	grp = rcu_dereference_all(p->sched_cache_grp);
+	if (grp && READ_ONCE(grp->cpu) < 0)
+		return true;
+
+	return READ_ONCE(p->preferred_llc) != llc_id(env->dst_cpu);
 }
 
 /*
-- 
2.25.1

thanks,
Chenyu
 
> I saw your "Move powerpc to generic cacheinfo" series today. If I read
> the cover letter right, it is the missing data layer for exactly this:
> with struct cpu_cacheinfo populated, llc_bytes stops being 0 and the
> "disabled on PowerPC for now" state can retire. Two things our IC922
> data suggests it does not cover by itself: the zero-footprint window
> (a process that never takes NUMA faults still fails the capacity check
> open even with a real llc_bytes, which is what the RSS-floor patch in
> Chen Yu's series addresses), and the residual steering above, which
> lives on the scheduler side. One thing worth testing once both series
> meet: with a real ~10 MiB core-pair L2, the small-RSS sem processes
> would pass the capacity check legitimately, so the packing outcome
> will be decided by the balancer side rather than the capacity check.
> We can apply both series as posted, without waiting for them to
> merge, and run the combination on the IC922s: your cacheinfo series
> first, then Chen Yu's footprint series on top, and the same-boot sem
> A/B above (enabled 1 vs 0, and aggr_tolerance=0 for the refused-
> process case).
> 
> Happy to share the placement and per-task NUMA-fault snapshots, and to
> run any experiment you want on the IC922s.
> 
> Jirka
> 
