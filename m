Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797388064;
	b=uuKS5wDSOlouOMRFmOkymKJ/tAZ+NqaxprTXdRe28xIYfmTO50U4WUem4PVsx+aE8m2X
	 XLe4W9eev56ZDenK+HR4jJPDBg9bLTNd+nDhe6sfm3yIGWJ3OFVMUStffJQJ9hCKC346i
	 uRTGMI+mR0ag2wW+YmXK30a41liimKXl7PIPUkfaY7scT9nBPgPNR9oWeIazL6dbuLgEG
	 /cpB7bKiVCjVjHmoHTnkHOOACqN120pQJLiJg821+m42WB3BUKZ3RXdANGoLOoFd1XnYE
	 Xv3GxslgWoBUvshr1lvnydPdSxR67ZXhmW5kqIJu065BYnPB47nOm12d4cXL4NCoxbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388064;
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
	bh=Gc1EISaQS4sfvi6QPQ+U9YtJk7AXf9+Gje3iX/EBV4g=;
	b=Xu0cH2Htbg4VxgG7oG8QP+3Blif6/gVou/f0Ksv8Hut7bRAcwi6CTVrd67Vm1NgVEjkh
	 a+DelvZffH4r7CHTTC2uL1Zq+R7GfsuO0y4lu/niF4XKg5QriQEo/GLd50xumEy5fGPZF
	 eZHtViQeQolVk2eC7XwjxQesmMwJw+9IvZIXSeP4YSany+QjRL5lSEbN4dch3VveSr2cP
	 a5159aUKzN1kFASlvvFaLb38NTq2L3hwwZWFMprg+SpVLxzv/VbCHdkDVMXsEbjOJuVpl
	 lHh2p+DRyk3zo0GidL96NIrD9wDDq3nhrbmNZYRwSA5P0OmV56041JNJADyzMhnnY3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EooGUGEC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FF2606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95FF2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EooGUGEC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797388064; x=1828924064;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Gc1EISaQS4sfvi6QPQ+U9YtJk7AXf9+Gje3iX/EBV4g=;
  b=EooGUGECC141HuCIf9oNwbJ/ZyHJERoum2p2VUR2GeE9Pa1zE63sFgG9
   upzMkGkxY6S9W9yrKGNoBFK9j9sbzcmaDHRtYdIdTQ0hbLHP6s2UOFIpv
   yABnEUpn0HVO0MGYJTk1S2zQnICFhVPBBrkUhgUpSxbRds9vSKxlhE9hM
   iymAWJttqnobVCeY+y9vzPWbbleWA0NIKd+gq4omBjDtjFEGVe9/wEgQ0
   6pAo44W1SWz2OUlDVC1x2UgIS5NdqpLGVCifm7bHhE1QM7dvmNpzgYgQr
   wkid4FTbgITPVjBDU9zbO4MxWHkeSe7w7ELtGeWZGh7CwlxCgWJQv3hty
   w==;
X-CSE-ConnectionGUID: cck+k1WEQeGE4DwAWbeE/A==
X-CSE-MsgGUID: +g6HNwhKS0ml7ZsTGL5ScQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6397149"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6397149"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:27:42 -0800
X-CSE-ConnectionGUID: IG/D4iwbRgCQwIgm2z6OtA==
X-CSE-MsgGUID: lcEdJn88R5W6J9bLLikwaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17440650"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:27:42 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 18:27:41 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 18:27:41 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.54)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 18:27:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vE/YVg8/n+X41nK6kK4HmSnbv+bgGphjxbXb/A1ANaN4cR8OCJ/p4sGQhNqJOWGMGHNtk70eOSYjmvYC7jjzKe8ji5eVBdTOoMVM6s6Go1cZNc72R+7JFgqU69+Ew1bZzhEwGwCfy/4/RDiBMPDsF9IHlP3tHvcDnTKWq4P1fxuWE6f9wCxxaDLT/tU/NW0G0BqecH9BN694viLLCTZL0xzKS+PRQW4ubnxKmdkZWBZiVIW4Lx4IVs/ZPm5bHTEQnUHkHeSmKtAiBkjzqXtnu8bZhzLFGuukim7VSBjFsxAZf5sM4nzDNew3rDWcx10YxFeiMuJwxL/9olxsqF0w4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gc1EISaQS4sfvi6QPQ+U9YtJk7AXf9+Gje3iX/EBV4g=;
 b=Yy/AX97k8fpkOEz7N1D5UkrkwY0vVQZP5g6k3JKum3O9azhi4c4dLhzsTTIzNv2lRPngMZkQWN0bdS51oHUc+8G2C5xfX/Log9ax9mjOWKgEO6LFWowTvge0GdWnB//BtLZDMPv9O0OdCG+SmxO1LN/Exzv/XVLtkb8rrzmCgem9VWtRzJYw7VaC0jgNovpKl3NSW5iIuM8RatVM2WvZFwNtblgfrOY5u7bs1jNota6dsiyw8ArxDahvKZ1cjbuloaxJdZa2OQt7FTF88e0LJvCaYY5UHA+tIZ3n0kvzvwh29nYzl+LtJDwz5yP9zWv/CCTyfFYDV1Rghkl326HvMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 DSWPR11MB9848.namprd11.prod.outlook.com (2603:10b6:8:4e2::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Wed, 16 Dec 2026 02:27:39 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:27:38 +0000
Date: Wed, 16 Dec 2026 10:16:42 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Reinette Chatre <reinette.chatre@intel.com>
CC: Tony Luck <tony.luck@intel.com>, Ben Horgan <ben.horgan@arm.com>, "James
 Morse" <james.morse@arm.com>, Dave Martin <Dave.Martin@arm.com>, Babu Moger
	<babu.moger@amd.com>, Drew Fustini <fustini@kernel.org>, Fenghua Yu
	<fenghuay@nvidia.com>, Jinjie Ruan <ruanjinjie@huawei.com>, Borislav Petkov
	<bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, Peter Newman <peternewman@google.com>,
	"chen.yu@linux.dev x86@kernel.org" <x86@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
Message-ID: <ayH0ikyDBCJOIMKD@chenyu-dev>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <awOwIrJLVLJJVWNq@chenyu-dev>
 <c8f156fd-bf29-463b-9b42-fa572ce87c5f@intel.com>
 <awZtxwVxIRx/oyOB@chenyu-dev>
 <89f56594-9088-4b3e-ac7f-0cf911e08731@intel.com>
 <aw66r2eyLGOTHXXF@chenyu-dev>
 <b093f7b6-384a-4d16-9b98-caeb4161d825@intel.com>
 <ax6mOplf4BRS9w4C@chenyu-dev>
 <9a68ca65-b844-4d1d-b5b1-d856953826e7@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9a68ca65-b844-4d1d-b5b1-d856953826e7@intel.com>
X-ClientProxiedBy: SI1PR02CA0010.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::17) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|DSWPR11MB9848:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d943099-956a-4a29-a54d-08df5b1c270b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261026140227099003|261021135927099003|261026121527099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|6133799003|5023799004|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 4pHDjG9wJ/hBjh7YkFRqu3Aie+Y2FMdjlXAAT1wuQE3F5HvPvKjzfaSb/hTeyf1v/S0fp0qVlqbPwzv7lohyWojvVu695CUP7CxjC5wpayeN3oLMM9It+PhXz3XmUxnv5AiRgN+bNTWtO9YYrncqOkinM+D9CSEUzYWq6sCHogsa1ds0olDu8hqmc9DYy8vyzQrWp2dJm0Y7RqBE8zsQbgfOqH+D4rDWTdVIjLDd0uCXTEVhguENVbXJ3d4SDKf6rF5zEgX/U6XaKEPGgdjjuSz/l+uGREYfz90eXTt8lnBGDfMZ467h3i4eRo8HolCt/CXqkKeoHqe57a0VvKx1bcZ587r88rK9dj15ZJd21ndaLkGH7zFF9B5WS4dYU4KOyXX4Hu83Q5jWiMqD1mjkB1I2R7S5il/4EbnTJJwgcSoYdEjT77x3bE1XxpIElP9e7Hhs2mZ4OfeVrhkXBgz+hILBGmF94swRAbyoxaqMQUp8VeTIoOYYnTyRTLahm00nzEoYnxZNX0mwj46TB3Ec2WJiXWfjkJGb4guZzYRG893wt/9fBacy+0A8/SUK0R1irh7b9JUwvXLjx4jDEBOmrAOq0ZYvRcZWOqs9lAR/9DqHEB8ul8iJY1si6Xh7SGeQ
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261026140227099003)(261021135927099003)(261026121527099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7Iv9DbfDMeJETD7OhHzUCy92dVwgAefloJiRJwJEZ27Xqzte785gPmrWdTTC?=
 =?us-ascii?Q?WoOalo9YUzFZJt4vLzF2KqLdMgsD/MOyz5GtEikK4JB6qRacr5iAQQeLq6G8?=
 =?us-ascii?Q?gvjxMmDpJTx7gs5j62+/FVEnAikZa228QnG408Cy9TQdJ8a3Rfv2i2mIPmFg?=
 =?us-ascii?Q?0nDzbTLQpU7q0537VCpitEYyaaK1ZwICmqmS4NbMEHuSfhjY2+A44HNeAujU?=
 =?us-ascii?Q?00vw/6dUbhqHvatZZ+Xit8VRlIe+EXTM3RD7Jl6P6rc92mrP6N8nNum+xOXh?=
 =?us-ascii?Q?QnyDAPyRp34As67v8JiOlqPO1+0Tjh00tZTtf07Tsa2vn/Rg3zVKo4OZ7gpJ?=
 =?us-ascii?Q?LVFF5WtTp8mbOy/2tpAdWXjqoDX4rDkU57LFnpjBnKSR9NLo4nzS4pH9Bp9O?=
 =?us-ascii?Q?wbaxG0TgFwNzqZxK2hrzflRiRAVYDDPJTvqiS8AvPMmYxmfCZaBqF1v/f9QU?=
 =?us-ascii?Q?vhYma2Ayl3oDX3WLXB5CgHkiz+1RAduMPbaCJzRh1S/EAjjeJ3R6Cq8qMtAS?=
 =?us-ascii?Q?pU/kn+7eCxr8mejptrb77g39DVwbabOSEirOG0Bc7IrWkSFta7q2aXFwSTQS?=
 =?us-ascii?Q?KyeAs2eXD/9RhJarE2faW2NIUx6nxixc8bfx5dkeTpqvdh+UsKqKVE7t802h?=
 =?us-ascii?Q?W/HIoVrE+DjO678vVBySRz+NoUGil7Z537ZzR7QPiIxX8QygtVkuePV5OiHH?=
 =?us-ascii?Q?VLNOpoOw/cuNpAtK3sA9HAKS8BBEuXmuciXzy5mcBUxTLzIGfwiHme1ii3HU?=
 =?us-ascii?Q?v4pXkVU45kqrT6T8bY3icaZBl1fGlcSOgyUBRxapebNj0Y//1FdO7Fftbqwu?=
 =?us-ascii?Q?JzIS2x+uMiUdpkSMbg8i4mqWvw9AEDT45SRhIbXtRsAKc7Z7Z5wJeuU8MvV/?=
 =?us-ascii?Q?LXbs48Cpr6SXvJOnRNkfkqn/OunrvdtYReQMhR+pOIs0AqubtnbyEcV31G5/?=
 =?us-ascii?Q?ktANwahnlx9QIZwNFvr0GlH994AGkQZF6r/3Ci7qw7+Kqn61BWYeqgovwwN+?=
 =?us-ascii?Q?153RPfj53TCLqDyGWmG2NOD/1EOFr3NMRWSn5hF+7ElhhVcy8sZBv/yvZG/S?=
 =?us-ascii?Q?z8f8dIZS82Az0pCHw+IxrIaoS4XgU4IJVN06uupPXgJcVYQ0/RemkXV14hzB?=
 =?us-ascii?Q?23v6DWX6XOaUq3s2QgnbEos4GM0gCz/m8iEB0DdTGXTNi9fMTjGzkte2B8Md?=
 =?us-ascii?Q?1JhGwlq801T4J9wpKEdJoOonCksyAy/Teuk299pJKTNO0+XlLoOLxQ3x1m0O?=
 =?us-ascii?Q?e+CA1k1BJHwY0SyAYj2zSCkQ72kDuQpJarWosB76486eU/lI+XanK5oTtMZg?=
 =?us-ascii?Q?T8sGxJWYasySTBkZmOsOhH+Apqr7J7SbOhrjDCWhWmksZPCIj9vVuJH6FjYd?=
 =?us-ascii?Q?0Zel8IxlrjL9bLxdUQ0ElZUb9iJP0GKilyXPG3O5i3HRMCzdFDFar9Q8g3aG?=
 =?us-ascii?Q?WjhSpetC1879BWZXUWSKfvNd+HK0IdEeD/tou0CZFwwJALb53WeXDg2SxWMN?=
 =?us-ascii?Q?5tHn+lfqgr9x+p2VYjrzwUqygsIsCIA2SE46CD041pNE2AYPSaoHR4XrVjPY?=
 =?us-ascii?Q?YQed+6Qhmd1CShEVr1ccHQvqwBMYpyyk52mDPXBwvxz7wm6rFMhXJg0DWM33?=
 =?us-ascii?Q?XiSdC6VwxyhLBFJKj5NrqpGYSynTIoEwMJ43qm1Yqh8doXMMgQ/YqRq0N+Ub?=
 =?us-ascii?Q?PKIqP7xJGxchpio0AYFoeXI3mYnYXAhEyXARwM0BjST3qmJaskf80uN5FLa/?=
 =?us-ascii?Q?fLChI/C6TQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: eMLCvaUcsin6CLCb9adtFsctKaJ8SK5BpNOSrs5gKUAh2ufaHHqQVlv1g7HRnqzKLbUAzZxZIsR1zgEL3+bUQNghiTIr0xZGp4R+FG5b8gbRo/aX173U37Boa1EvQs2SFu9MRAfmQMH3aILkUg407Lkdbd2s00Sw1iQJEWaOG5EN4cxq2FYYqBmbmEUhvFxYxrrQ2PgNx28I5968C51qQluj1UbAwsHBuUqLRdwameDvz6TelrO0CCytR8GGtj0BWOtAVKLOTT2W3iuXpkm88h1zQH7WrmOCyDHODrnnyIYhzTYbXGoaIMmJpl8mRXilRa3MK+Tud5qSIi7Tt3D3uw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d943099-956a-4a29-a54d-08df5b1c270b
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:27:38.7240
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AYGgX/fvbOuxgz0zQi+IaF5oT5VNDILAt3VLBAk44CsRsHvPPnL7l9lb+hDn2cOBKTccbqSnV0q65w2Ct1llCQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9848
X-OriginatorOrg: intel.com

Hi Reinette,

On Mon, Dec 14, 2026 at 10:46:08AM -0800, Reinette Chatre wrote:
> Hi Chenyu,
> 
> On 12/13/26 6:05 AM, Chen Yu wrote:
> > On Mon, Dec 07, 2026 at 07:43:32PM -0800, Reinette Chatre wrote:
> >>> [Open1]:
> >>>
> >>> If I understand correctly, control_mode determines what the schemata file
> >>> displays. I thought that in "legacy" mode, schemata would show only the legacy
> >>> controls. In the MPAM case, shouldn't "MB" be the only control displayed in
> >>> legacy mode? Why is "MB_L3_MIN" at the same level as the MB control? Did I miss
> >>> a discussion about this? I expected to see only:
> >>
> >> resctrl always intended to make new controls available for use via schemata file as
> >> soon as they are supported. Even so, a new control may have an equivalent
> >> control that is already supported by resctrl and in this scenario "control_mode" solves
> >> the problem of which control is exposed via "schemata" file.
> >>
> >> MB_L3_MIN does not have an equivalent control already supported by resctrl
> >> and can thus always be presented via schemata file.
> >>
> >> The history behind this can be found starting in message
> >>
> >> 	https://lore.kernel.org/lkml/aNFliMZTTUiXyZzd@e133380.arm.com/
> >>
> >> where the term "shadow" is used. For example, quoting that message:
> >>
> >> 	"multiple different schemata entries that shadow each other (i.e., control
> >> 	the same hardware resource)."
> >>
> >> The original proposal was to use a "#" schema prefix _just_ for the controls
> >> that are used to back other controls. You can follow the discussion
> >> starting with above message. 
> >>
> > 
> > Thanks for the explanation. Let me check my understanding of the
> > two control modes:
> > 
> > "legacy" does not mean that only legacy controls are shown. A new
> > control that does not shadow an existing control, such as MPAM's
> > MB_L3_MIN, is shown alongside the legacy MB percentage control in
> > legacy modes, and MB_L3_MIN is also shown in native mode.
> 
> Right. "legacy" is intended to refer to any controls known to resctrl
> before switching to the new info/<resource>/schemata interface.

I see, I understand more about the criteria of "legacy" now. #1

> These are thus just: MB, L2, L3, SMBA. For any of these resources that
> currently have controls with the same name as the resource, "legacy"
> means that the schemata file contains a control with the same name as
> the resource that accepts control values currently supported by
> resctrl.
>
> > 
> > "native" does not always mean "hardware native" either. On a
> > region-aware system in "legacy" mode, MB is programmed through the
> > real legacy MSR interface rather than emulated by the MMIO controls.
> 
> Not just on region-aware systems, on non-region-aware systems also.
> "legacy" represents information about the resctrl filesystem interface.
> Specifically, "legacy" indicates to the user what can be expected
> from the user interface self, not the underlying hardware interface
> that resctrl filesystem abstracts. 
>

OK, I was previously trying to understand how we explain this mode switch
to the users, and per my understanding based our previous discussion, it
can be summarized as:

  Control            Platform  Pre-existing  Emulated by  Backs  Shown in     Shown in
                                             others              legacy mode  native mode
  -----------------  --------  ------------  -----------  -----  -----------  -----------
  MB                 MPAM      Y             Y            -      Y            N
  MB_L3_MAX          MPAM      N             N            MB     N            Y
  MB_L3_MIN          MPAM      N             N            -      Y            Y
  MB                 RDT       Y             Y            -      Y            N
  MB_L3_REGIONx_OPT  RDT       N             N            MB     N            Y
  MB_L3_REGIONx_MIN  RDT       N             N            MB     N            Y
  MB_L3_REGIONx_MAX  RDT       N             N            MB     N            Y

Besides the criteria of 'legacy' you mentioned above (#1), from the code implementation
perspective, legacy mode shows a control that is emulated by other controls (MB), or one
that nothing emulates (MB_L3_MIN), and native mode shows the emulating controls (MB_L3_MAX)
instead of the control they emulate. They align with each other ('Pre-existing' vs.
'Emulated by others').

> > In that case emulated_by expresses mutual exclusion, not emulation.
> 
> This is not clear to me. Could you please elaborate?
>

Yes, what I was trying to say is that MB_L3_REGIONx_OPT/MIN/MAX cannot emulate MB due
to the hardware design, there is no strict mapping between MMIO and MSR, but the former
is still linked into MB's emulated_by list in case it is supported in the future. With
the emulated_by between MB_L3_REGIONx_* and the MB, switching between legacy and native
can make MB_L3_REGIONx_* and MB mutually exclusive when displayed in schemata.
 
> > As I understand it, the mode switch makes one decision for each
> > shadow group, that is, a legacy control and the controls that shadow
> > it (they program the same hardware state, or the hardware can only
> > use one of them at a time). The schemata file shows either the
> > compatibility control (e.g. MB) or its finer grained controls
> > (e.g. MB_L3_MAX, or MB_REGION_{OPT,MIN,MAX}).
> > 
> > If that is correct, would "compat" and "finegrain" be clearer
> > names than "legacy" and "native"? For example:
> > 
> > # cat /sys/fs/resctrl/info/MB/control_mode
> > [compat] finegrain
> 
> It is not clear what the benefit of "compat" is when compared
> to "legacy". I do not think I understand your point. Is it just
> a proposal for alternative text or do you find that "compat"
> better represents what this term aims to communicate?
>

The former, I suppose, because I found that 'legacy' might give the
user an impression (OK, it was me) that the interface must be the
legacy control that exists now (MB), not the control we will add
later (MB_L3_MIN). So 'compat' means 'compatible,' which is a mixture
of legacy controls and new controls.
 
> Regarding "finegrain" - this does not match the intention of this
> interface. The only thing that resctrl can indicate here is that
> the backing control is not the same as the legacy control. The
> legacy control may be a proportional control while the backing
> control is absolute, both supporting different control values.
> There is no requirement that the backing control be finer grained
> than the legacy control.
>

Right, it is not about the granularity, but about whether it is backing
other controls or not. I'm OK with keeping the current legacy/native naming
as I now have a more accurate understanding of the criteria for legacy/native.

thanks,
Chenyu
