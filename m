Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324362;
	b=EmsPRG5EW45oeCr+IzFqjIWfM+Wcb8RNu/UIPSjmMr6mH7bzL5SFjN2SRVvDX48Uxbjf
	 i3g7DSYdCCJyGIZ6STEY4B/I3mUBF9ONnMPS+KZ1+JWwtuSO+xcLlMgejkLtiKNvg0xzt
	 4UbCaigDE02aNvBj9iUCbgnSgKqRjsS49zo4uQNNjdhZ3rTM41/MhrR/cA8kikV2uAx8e
	 y71JIPfvnR1RN0S592hjuEzuWK33TUJ78nYIxhpVuYjHnEr93tALNDADiAshGpQB2vl8/
	 uv2PDOenZAd3zYvV8fBeuoCMC5+dsbaNaOxLJmL3FD2nhTGHVKYCQ/MvlJUUvHd7lNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324362;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 Reply-To:References:Content-Type:Content-Disposition:In-Reply-To:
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
	bh=lez5AE5M6RTHd/mJFr78ElkSJjaQpL8q+XFktslHcEU=;
	b=gBtJYGbjTgfh4NkYJXqiYx/CyXh0GJrFI3HGAMjpl7A+IaWsyOy54Nyt+9pw8BGbOU2A
	 BtVODsfKUi47Z/auQMohnTfwKd8cNKpJRUJ4NqPw11JV8AKb4/ujewcjamrQP1QakDaCC
	 2RVxJr1HapxnLYF0hrhBU7pGuYDlJaFcSrK5QOhDOLABXmtNUzUgeSIxBCGaKR4ZY6CJE
	 bNkkTen3nHOFIZpL59HlWd/CCvhoe7STjubKLdmrSoG5lB7g8SO6P3IsVqPYX3EooAVM9
	 xI+XivEIzkYX1ljGI0n2N1ajjTUVjCMeK7WwVBFtcBIgnb87D8eRyn31m8HPPT1+uFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IEIwb04m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E40D606A338
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E40D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IEIwb04m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797324362; x=1828860362;
  h=date:from:to:cc:subject:message-id:reply-to:references:
   in-reply-to:mime-version;
  bh=lez5AE5M6RTHd/mJFr78ElkSJjaQpL8q+XFktslHcEU=;
  b=IEIwb04m5a4R0tlmqYzBsw3/LHI414nysW7wX8nFwqYhvHqeFopRNrfB
   zf4iY8uuHupVypFzUvXORyw0ucM/4Y0LvC8qQeyvftpNL16tJqYQhUV/X
   6zSJ18XyO6dWIsIV24l3iThyDP1PyU0LK7xD7nBWi/PoUbLgkS9CRXHHB
   pHFfpVNIx4pD/f+obS8e2di03M7roPgB8UUbezoleArlvsPmrH0lV4qQ1
   SsIEf+D7fDMIZUx7xAOeyHJZ6ATp046cyJ6HpcKQxZRhkXCpwu0YCi2cQ
   xq7nz9yZJqnkYEXSmX8sm1aFej4X0oXXLx4N6BSygSBl2achmNGKptebd
   g==;
X-CSE-ConnectionGUID: eomZJ6FJRmGlY+O3a7Gdmw==
X-CSE-MsgGUID: wqpcmH8aRH+4gm3BTAEFcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6391725"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6391725"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:46:01 -0800
X-CSE-ConnectionGUID: pAROk2ZYQp6MkJ8mFRP8uA==
X-CSE-MsgGUID: g+PjcxHETMWKHVNhNWbO7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16725199"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 00:46:02 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:46:01 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 00:46:01 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.55) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:45:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=buGvqzJrV8zS0gxGzOEMCBbGWcIcSg/Zt+cvwgOFOg3AKSxKMprBy7WJIdLQBiE4Q1WWTOXM5t2NdmNImly0veWbz2T545bmqOgY+m3sNi/a8Ki1iUkZT4Ykw1Xt5ANpd1gps1a/vBRcvaP3oHGVYn0tGVeQKmDgEvh+paRJS7vsngAZQporYthTfnCUo+U0iJthbIlIEROjaOm+mgvyaUmDIpaPynIbp9dADfbFv1H/xIhS26UrohcQAZb2dlEcFE5B81dmj67t3bD8ntpvoA0jQ/NJKJbmlYW5n8cCMqLC+MnYK9pq2a7DbQ6agbWh+f+jmLHFNpN854lmCWpYVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lez5AE5M6RTHd/mJFr78ElkSJjaQpL8q+XFktslHcEU=;
 b=CvSPV3ZNd+iiFJ6f0YIcHz/dbLTu6vAZEkAka1pqC+0P8Vx5ZernohPNqnzQcblpZM1cmHdBXeHKRYIgQ73TsfcMyLuZi2ifcVLoKdTHT10/xGqNo57kftx/peO7sZgE9j/3aS9aDYNmqz1rI41axazMQi1E997ZYmXFrt0aQt32FF/fli172dlNTUEXI/kflVJnI67B1jLk1RYDWB7IfDtuU7eh8hjxxAO3aAkCCvJFuGYVo9GktbooKDGUAvx9dHs5OpFU4w29x469E3tmWEXm8cI28JRYrcbFocBqhXOEgxqs1GrmrxlAt3QR874d9I642l8N9EUUPZSuvfRCxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH4PR11MB828026.namprd11.prod.outlook.com
 (2603:10b6:610:50f::20) by SABPR11MB9938.namprd11.prod.outlook.com
 (2603:10b6:806:4ee::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 08:45:56 +0000
Received: from CH4PR11MB828026.namprd11.prod.outlook.com
 ([fe80::da9a:6f95:4772:38dc]) by CH4PR11MB828026.namprd11.prod.outlook.com
 ([fe80::da9a:6f95:4772:38dc%5]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 08:45:55 +0000
Date: Tue, 15 Dec 2026 16:03:58 +0800
From: Yan Zhao <yan.y.zhao@intel.com>
To: Rick Edgecombe <rick.p.edgecombe@intel.com>
CC: <ackerleytng@google.com>, <bp@alien8.de>, <chao.gao@intel.com>,
	<dave.hansen@intel.com>, <hpa@zytor.com>, <kas@kernel.org>,
	<linux-kernel@vger.kernel.org>, <mingo@redhat.com>, <nik.borisov@suse.com>,
	<seanjc@google.com>, <tglx@kernel.org>, <vannapurve@google.com>,
	<x86@kernel.org>, <yilun.xu@intel.com>
Subject: Re: [PATCH v2] x86/virt/tdx: Add command line param for DPAMT
Message-ID: <ayD0biyigDHUnKhf@yzhao56-desk>
Reply-To: Yan Zhao <yan.y.zhao@intel.com>
References: <20261212005836.1212582-1-rick.p.edgecombe@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212005836.1212582-1-rick.p.edgecombe@intel.com>
X-ClientProxiedBy: SI2PR01CA0046.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::18) To CH4PR11MB828026.namprd11.prod.outlook.com
 (2603:10b6:610:50f::20)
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
X-MS-TrafficTypeDiagnostic: CH4PR11MB828026:EE_|SABPR11MB9938:EE_
X-MS-Office365-Filtering-Correlation-Id: 377b33a6-40b8-4327-f8d1-08df5a87d563
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|366016|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|261102130727099003|261009223027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: WmI1P0eZvF1wV7AhfWYfV5HBn0tWmSOq5zAhl2bd2Vg025Zg8LD25vOz6pqm2yOGl/7oSyKzSYbLPLU6PtepHHfcHHoEtXNv94baoET1aJ6LoyaAeO1nZrv2toRWDzNWVP0k/IoQ/UUJpr2Loq8wX4phwOZmcAuGyxWFCmR3ZmjkbTn5d34LloLAnG7f22VFAci5c1GNvZaSKaH0kF1LrMrAE4OZrYzjWF5I5N6Q4k+14TDKqCwceeRsLH6yI6z0eF4j6Elvj/tDagw08N8ENBCqe7GCT3LFI8tdDCSq1WI0kLWNtX6HwyE8idDXhA6MLGWcqiKQanQ2tMDe7KbVOVcyQhapjN0B/pb0Pp1V6MkXIq92fiP2ygWoAj6MOjeXehGs+ckJzv973Obvpb/p4aNZWnV6x3aqVPw6T8zx3F0yPT3r/rk/iYW6TLl3COmGci3082jWIK4GJ5iy0kKjW2JaAhaVgU1cQjFkWJPRge5CSIRKfsS7rDHN3x/xb8w9C16YZiJhFhiH/bF4seekCJoFnhG/WbfMLLKayg8nafsLMiaQ2rRQgLbntD5GxC71F5+etnAm4CcYcXNZLpmkCaZLRyvxH0u35gaJdpfk+b9RusfTotOt6qTtbwxhcAQ2/sD6pTFtsNrwleCalIVbN4/H1qZAOgL9hIDwhmzI+PU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH4PR11MB828026.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(366016)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261102130727099003)(261009223027099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rnSdW1pe6W9iLQEK8Kpynu4gZIK+MejesavEheBxVixhqgc4Jm2kilpj4q2n?=
 =?us-ascii?Q?8wdAuhJQXMizUGjWy0/9pteDtaLEUbxYlXGsuj7KZFbGFp/89NpL3vxDayN3?=
 =?us-ascii?Q?mdzlV4asCL+oN5xFbJRaWuP+tQVKP6HRnaQ0OKeDELUCOtqrOw72hFIjO+dG?=
 =?us-ascii?Q?9wRVRq1zlO4o1PxmKQCez1aeIgbH8pZ/FaeDv0QYTDkUR98/NGKJ2tl3vQo2?=
 =?us-ascii?Q?mfvVA/0hXkWmAZnXcChJS5xfRfghOTzXcTAU5MT5oWKxXGmhCWPSHP0mTCZ9?=
 =?us-ascii?Q?DDirMHtrWOgso9AO4j292yMaFqTqqcykRIHvd8265adoRKIrU7PUL8Q+QEZ+?=
 =?us-ascii?Q?xTlG4eTJ8BoPNrSKcSTOh21mIoJWCUf1Ftb6/PR9WskFHT2NJ2L5tRRH+25K?=
 =?us-ascii?Q?qHTZ+VN+NE7k/qIINB1VM0bDVQ28E58svuc1iAkEw0Bwo+WeNXdOrx9O/fRO?=
 =?us-ascii?Q?lrHrJUjynqSy/klfxIoUHJMre6Dzbv4q28UgGb05sexdOj0J8mGUG/AWl7Ew?=
 =?us-ascii?Q?twPN/2AVnLxOgbIVERVojp1cQ8gMH4KA9zXjkYV8O46kL0rnicszTARs3+3R?=
 =?us-ascii?Q?jZlelJa3Svz0CZ09S+Gx8UGUP6RruV6Jwa2cp2Ccm1EhBkfkFA3yG7pFxkcN?=
 =?us-ascii?Q?gMFUK3TuMTaR04FB7uxvY2tV5zWZYBwWN7E3mqfLmR/Im/uJWDm3xC1KsYe9?=
 =?us-ascii?Q?Wo/K8oC1Yc84NMH/RrMPlEpV1xANgpGZeg8jBRydoVF9EGGy59f+16kqeFWC?=
 =?us-ascii?Q?PxQBSh81SQy+tK2ZnlFEqJfvCTw0BiO2OZIQuNpd4XxlHemidEpUFjRbeSBg?=
 =?us-ascii?Q?iO48sT7EapgtfYH4xaQlkbHAqBnq8s6KwSlgZN6l2qAMni5ZUV0JysgjSkG6?=
 =?us-ascii?Q?WggwVPZvdgWS1FDtHD8nxApDZVJndmSQzFhwy0Ng1NY8gw8KHb1g8ZPm3jQS?=
 =?us-ascii?Q?wTnMX82AAVKpGd+q41RV37A5LoFBWw0GH7kq2TWNXrWBBSDdpdf1EFOIbuDR?=
 =?us-ascii?Q?QF7kKlEt7r+eo3BGc2fIL2S4AvD8vzn6QJi19vCwHEpQLaJif906piyVvwNJ?=
 =?us-ascii?Q?rVCzF4pGTr/4L0F+vZ8gbguHW6nzZ5uSQV56BIKmyexYjde87ZZBzXxepXll?=
 =?us-ascii?Q?6YyQjq2a3mWGrctQWneBUSFoYIj5CV+GvN6L6mcBRKvSqBaWDaQbbaJAX1Ej?=
 =?us-ascii?Q?I0DFeiRvXwVWYQLU8Wjnn+mt7/0UwL+KLFeR6TOm3NE8LvZwlcYAdUplSwl2?=
 =?us-ascii?Q?tayJz4AEtCaK2xhpW8UA69JVf4MmFwqT6uO1lUQMNyl9VjWZe56G66TQ11Tp?=
 =?us-ascii?Q?ya/ktjXQbTdFALquAxVcWNdhSraNLBF10w4fMvQIAvQz1RZc1NnN+Lt5DJg5?=
 =?us-ascii?Q?00AWH8KWhei4n5W9J88b76ry/fnHQjsd3k8hwTGyWysu5M34AfERVBinJZ2Y?=
 =?us-ascii?Q?CyK5UO3tP2QErsdfviKuZ4ohivRRFft0RyaWDjK321SDpR5EOb/dno+mKOid?=
 =?us-ascii?Q?eXmEM3XKkng2K8c1Z7EeyfCcCTakYTV4bZNKF9k9j2W2I9TRk/lu1bV3kCP5?=
 =?us-ascii?Q?ZDBY/WBRWIWsXB2SSWsV8DJ/TJ4TvoxuNQBOLo3hfBiKgPq7I6Dz0kPt67Cp?=
 =?us-ascii?Q?Hl//sIf3jIsewM+YxEU17DqEc5gVON6MQGehJnDmTjKblsMUJxwzFADzVFLX?=
 =?us-ascii?Q?gwD4dq2zc+al2ktJ1HUJ1kaw+NkbcoNRbmdQ1Y4e3AX628FwIYtBeqTGR0YC?=
 =?us-ascii?Q?DQc4VN9dTQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: QiV+lCjRwNx+1cQOQIq30ifplwN5fyWJOJOss2ct//VkSEUpMqiXOBP9HzNzj5eBSUAM7D6LQcCtRNHg+OR5/RmNyZg1ZlxgdkVzghaRFEk7TnwQqphzRdfj62ushVzoIzoz7ODdL4n01C4trRzY67KyGjAOpHia/B114qxwCmjrboV+uAjQcHaaDODEUpam2i+hzrj700DtjB1yhR0Zlfdvtzx2QsvgJEVYXpque6G6MNhys6Q9BnNPjLooXIkMtFnQ+Di3u6amqXsW4v3EeZ3ozA1N4Nt9aS9mcKHSRtVsxyK2P8RWoGW4yeBj0+ZJG5ZFovq0fhsJ5qvO+gUtUg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 377b33a6-40b8-4327-f8d1-08df5a87d563
X-MS-Exchange-CrossTenant-AuthSource: CH4PR11MB828026.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:45:55.7930
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jBxhFoI7fw3crgcIMfgKeh3Kmk1djwvhlVbbZIy8/JEEF8nZJ2ZEGBrELP6/+1ecaUDzqPwHTpnsLtVN7vw97Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SABPR11MB9938
X-OriginatorOrg: intel.com

> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index 62868c7461439..047b6487cd814 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -7567,6 +7567,13 @@ Kernel parameters
>  
>  	tdfx=		[HW,DRM]
>  
> +	tdx_dpamt=
> +			[KNL,X86-64] Controls whether TDX will use Dynamic PAMT
s/will use/uses ?

> +			to save memory, when supported.
> +
> +			Valid parameters: "on", "off"
> +			Default: "off"
> +
>  	test_suspend=	[SUSPEND]
>  			Format: { "mem" | "standby" | "freeze" }[,N]
>  			Specify "mem" (for Suspend-to-RAM) or "standby" (for
> diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> index 96ced0494b687..648fd1dc095d0 100644
> --- a/arch/x86/virt/vmx/tdx/tdx.c
> +++ b/arch/x86/virt/vmx/tdx/tdx.c
> @@ -50,6 +50,8 @@
>  /* Number of DPAMT pages to be provided to TDX module per 2MB region of PA */
>  #define TDX_DPAMT_ENTRY_PAGE_CNT 2
>  
> +static bool tdx_enable_dpamt __ro_after_init;
> +
>  struct tdx_module_state {
>  	bool initialized;
>  	bool sysinit_done;
> @@ -2055,6 +2057,9 @@ EXPORT_SYMBOL_FOR_KVM(tdh_phymem_page_wbinvd_hkid);
>  
>  bool tdx_supports_dynamic_pamt(const struct tdx_sys_info *sysinfo)
>  {
> +	if (!tdx_enable_dpamt)
> +		return false;
> +
>  	return sysinfo->features.tdx_features0 & TDX_FEATURES0_DYNAMIC_PAMT;
>  }
>  EXPORT_SYMBOL_FOR_KVM(tdx_supports_dynamic_pamt);
> @@ -2316,6 +2321,8 @@ void tdx_free_control_page(struct page *page)
>  }
>  EXPORT_SYMBOL_FOR_KVM(tdx_free_control_page);
>  
Tested with the following cmdline options successfully enabling DPAMT:
tdx_dpamt
tdx_dpamt=on

while the folowing options keep DPAMT disabled:
tdx_dpamt=
tdx_dpamt=off

So, Tested-by: Yan Zhao <yan.y.zhao@intel.com>

> +core_param(tdx_dpamt, tdx_enable_dpamt, bool, 0);
Nit: should we rename the option to tdx_enable_dpamt? Otherwise, DPAMT can be
enabled with just "tdx_dpamt" in the cmdline as shown above.

Except for the nits:
Reviewed-by: Yan Zhao <yan.y.zhao@intel.com>

 
