Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514021;
	b=ySOQx0gtfENX3Lph6FBeSP9g/nQthOqFfl9oEKLgX8VpCP7ql9YIReUbTX7diVRHEOnz
	 ZrPiP18fyKgq9G2iKJ+pewGzd6I0ILeH1qhj71E4EuVIMX60jYGu6x+wnjGn/gsZ4XRhy
	 FoWlUix7BYicsjpNeLC4UpGvRoQGacaTJr4YQReFV7g24TRKkBwntAvGaRQCcU0opbMAt
	 F/YsrRCc0DqUG81GpyiyrOgkL12SN2rmh/+rZuS598Tn8q8qiUf4zAjyDE877LQCLEErl
	 JUZFGmA66VuxlVXl2OhIeZdEUrxrYyEwaq5BSdrjTXSgPQLkGdUZQLHOQtcWcLGdHPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514021;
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
	bh=XlzUoupce4w9DCh2CaS3pj8pcWK/hUHArMkkln/ro6E=;
	b=px7b7Ht5TaXo38o/U0qcKB1sGUQ8CyZ1R+nyhfwMrVz6CxEKIbPoZbldvwR/e8ugTkVS
	 ip8z6o2QycW/qpS53v7PzH8nyyO0KG5M+2CsoRb0pTMV+i4iASNxCzjOUuTR2aPXh6VMD
	 Q9Cem6OLidxmrVFnEu7+QUP87YxiztshY5tsd0uVoc3gKhY5b5uaaQXsmzgIHNkTSU80j
	 IyPmLZ7TIQm7MElBgFuTqNaO2EfWmLqabOVXana5weNOjskIRrO+tE8bvxhq+FSBCgIgO
	 lqPqegE9hR/v6OgGNfcgZuVL/p8KVDIdbaw8QgY/jlCMuzyncEkifsJooaxtsO4Z0Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mBw5aidP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C23606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mBw5aidP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797514021; x=1829050021;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=XlzUoupce4w9DCh2CaS3pj8pcWK/hUHArMkkln/ro6E=;
  b=mBw5aidPY7hsoP/G9oIn/odT1KRlWfwBdVOKT0LV5JzIPfv0UVsPQfjV
   TthGlx3O00fdq2x/U9MGiXxY68pPu/sQPkzFk3RMk22uq/SABjDnEnVEm
   B+s+WdAfMhUlG2sGkoqsr9RWm0E+Y+2r1GMIwIfVEMcCsHehObiz8xQVG
   lGU37d2Ejdz+eSv6ZUuIX39gyqQImDMl+JEI4zsKByCK4+mufhvU2nrCL
   ZWG+yeRFkSy1BTrikV5J7Cxd1tRly4wO4Ph0UpEDpNCp4U9d4ltCsmqjO
   ku4/FpxzhlASaI7Nea6CqRMAk5nCzyN+pIJ9mW+jr82dKjKdgSdKuZpem
   Q==;
X-CSE-ConnectionGUID: VBxnbuZNTOmhW2jLQEUAaQ==
X-CSE-MsgGUID: uZtcd0rKRhq+Z8WiRTTjWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6679428"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6679428"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 05:27:00 -0800
X-CSE-ConnectionGUID: u8ORRoJhQqKIoEBTvgkn7A==
X-CSE-MsgGUID: SOowhWYiSxSwDppb2H7uJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19669345"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 05:26:59 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 05:26:58 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 05:26:58 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.64) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 05:26:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YIgg5YVOUJprQFw02m8xFvzHBTkegVDX9CAx4h4WHUhaE9r1KAIlUjU2cylBNmZ+Tj4Nz7F74TSG8GkO1yOYAABcDOWCVXJwLN3wN71WukLQPtj4br1LeHDd1NSLznIzrtDVnNK+wCkXLxt4N0woHmQPLKGG2/AgPQAPT2NhCUjjXMK/IJj09JIdQmRwTU+Ils+8C37gQI0oLgpJDqIBeTnhzE1Y9c++9OsxrbCyPtY2i4dIyU0gTPaJg5Z/aNz1lqiXmK21C8FVmQW+r65n3gf2mKAas+8cJorF6sozfgYz9ZUgwNyG7l2hBXtgFeMNF1UnH+Vtkd7ZCDV3aP00bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XlzUoupce4w9DCh2CaS3pj8pcWK/hUHArMkkln/ro6E=;
 b=m7nj4jAkoyHc22ndUIRWcaE5BkWZ2sESkkkVTs8wFu6Hhfpf0Vb3x1FsH82LL7hlEAGM0QxusE1WRmxKV+WTom5i4iZelA91dWzuCwif41D9u7WV0Wb1y4ZOh0jTNGajbPDk+dg8jzIQh9zp9fIakk+mW4ZSRxs4VDqeDjbidtmVhazeHsTDKmiiG+km7jop/1BqxH7glHgHT4z/74ojIQifKfrk1+3qHAf+2Qw8YzyUqKObkY6ypqqfrhImytdnCTogET4em9qFsNfk/AQx7FGWBu9DTmOkVPiKtVGjd3PffG34liFQFp5bHrfzcxsDyEagdyvqOddlMaVjwX9ldw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 BL3PR11MB6340.namprd11.prod.outlook.com (2603:10b6:208:3b4::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 13:26:53 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 13:26:53 +0000
Date: Thu, 17 Dec 2026 21:15:57 +0800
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
Message-ID: <ayPgjS2YoG7ceBfq@chenyu-dev>
References: <cover.1796981894.git.yu.c.chen@intel.com>
 <81ac6cb001540d7041a471c3820cddbf96cfb4c4.1796981894.git.yu.c.chen@intel.com>
 <797eaddd-1fc2-4948-95db-0625945ff68f@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <797eaddd-1fc2-4948-95db-0625945ff68f@oss.qualcomm.com>
X-ClientProxiedBy: SG2PR02CA0165.apcprd02.prod.outlook.com
 (2603:1096:4:181::15) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|BL3PR11MB6340:EE_
X-MS-Office365-Filtering-Correlation-Id: df036e45-4996-453b-42c0-08df5c416a02
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|261021123027099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|261009223027099003|4143699003|56012099006|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: xDMvttwFbRqBiojj6CFNNirLoPZKdyYVRb2kodE5joji+hrpPwO/YSMFjcQricijTvwtlx8jM0TsAhNMhR+h+iECfTX9bAVv1Q5+44N+L9LSwSFIHOxoqGvKRlcgcaHBqDd6oNkQuFizmUNimleMeU/OzxEW95XtHoq5yay0H2/QRJZRVVLoVQTHd6C+C5zwkLnZmS2p1N670+SZRF+Qvsi0tKLp7xciCz6JaeKYDEz2U4Ly5JtNrqpflBR2Q5OHn0DAkyQnikwOcLt9F0fVZ9iwR3hmaT+Hy6jqEwNXbTVLVxCqz4AY3lKZi51nnwVhwAPQ+WvYc7PE7FByn/Zr0APj8rqoeaaOzI+EewViUnp0l2WC2tIXT/zBzW/c6A3WBNgGlelzHr4a6g3kka2LVH50XdT6E9c2UyYurDMo4UIxK9WpTujxyh6EdJNN7xO1aRNWR+pAhfV+5CVVw8qcijSgQqCJHLx0Hw/43kWv8bDezTlkxbalZolL3Fc4Oq7eB3klal/0RUiNFDLIXnc/gt+j5n19NoWXFc+LdFk/j+8GlRKnD8AOcGtXKYg0GdEoB/iFmbYAcIXxvybZ1kxCfHeSqT8MsD2B6I8LI54c+4Z8aSRtgDKkz2mGaerMETy8
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(261021123027099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261009223027099003)(4143699003)(56012099006)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NP0USj+CEu0bBd32ur03FjfVYZb7bjqC/ELlrLDohwqt7DRqfu019JzXjJ9M?=
 =?us-ascii?Q?AmJYpppZQqx6M3BwSRswUdlXcZA4P+qVwUzBO/IPLU8GUMX64CkdTdM222xb?=
 =?us-ascii?Q?7v41/nyvIwHRhGV++S0AKTedz7vkKmCJ6anNZ8lMO9tJnI586fFwWInnX2jE?=
 =?us-ascii?Q?+byL4D96KaOieDTEX/qthb4GBezb3+4kwLvmZYtRpvimNlcmJK/9+Np1+XC6?=
 =?us-ascii?Q?uSgaqoeNodnUNX0Y+ZEnyialhLxFG0e8F9pNzTVOAxmfonPw1RNmbfHNFmyc?=
 =?us-ascii?Q?S4BVp8ElYFx7nAX5MrKDBQIIuTICTNIKTs2qRuiex6DVq/c9ERpwtOX8nCS2?=
 =?us-ascii?Q?AmoClHABUSjuj/Vcx2mMufpseaBCruL2VAIEb7uhtOkk5gtVmkCpe5Zt7qen?=
 =?us-ascii?Q?6cH8J4YHbTnlnlYSAxPLKXX+hE3/SX9VEvkVF7oV60QneVVppvCshVOsbGRi?=
 =?us-ascii?Q?39If1PR1KQbreZYoXoE7vZWHTE9bh65xt1Fsota1d5AZOo3o8EyVGOuekoXU?=
 =?us-ascii?Q?g8QDoXKw0+GR7+SQ8HF1LO6H+CCGuivgXqDe/IfY2qzVYWHFmHDJyMIEFEwA?=
 =?us-ascii?Q?tvJlsK/Y69sLwSXmCkZfRfdsWvG9xWtMoedht11/Xon+phgLZuztd9iflLoD?=
 =?us-ascii?Q?9U3VYUOizNYc4xAOintvBb+AnnCvZcWQ/quWCy4P8UbJZGe94N9Djd8fFhVa?=
 =?us-ascii?Q?+cthiUa5amO+ex2Fx/fOf0WFqLAP62sY9GH0Dr4vLhLCQIr0qJJCNX6NYSOv?=
 =?us-ascii?Q?h6QUI4AlB2+F08FQ4lRAQv6wG5s5XsApSf2sw3f/8Wcq0OQCoWyWQEYDMC2q?=
 =?us-ascii?Q?T2u1drUOe4E2hdshcMtsc8gvSU75YJGOt0YXQ8db4Nocb+7xbRyKHgQGPZ7X?=
 =?us-ascii?Q?es0CyyeLO5tWgR78FY3y5Kr5CdcdjaZGIgaMaOLlKzyxvyMvcu3ePxWD0AAx?=
 =?us-ascii?Q?L43ghOcDhGlg6A0ra0M6WbvMracXi0b6kzGB0YddoZUbXPY6dfuTAav6O2fX?=
 =?us-ascii?Q?/ORBu5G7BbhNkCiEExeqRWpNIMubS9XWFNA7DsS2G6XGgGpsxSSbvNDWscC0?=
 =?us-ascii?Q?vdgLR/3px97HKSsYqcoFLlrcbxfKW1rUt0DIPoE56RgglcLqEJ1anrj744O9?=
 =?us-ascii?Q?OaYMOz6d6+WAA5pl0z16jZA33hRKkCYZmw9e+8rt9GKHlvuhJ/v8zBkLZz9f?=
 =?us-ascii?Q?WZMDLU7WJc9BI+QvpIm6ZO+wVSaZhllLuK5j1R2qR8aiRT2Jou3nSvJe8QXs?=
 =?us-ascii?Q?PPOkqGJcXx2pp6OQzQKX3ne/eeipDfeM3Y1YFjmSOUT7zC5FH2qNC933C+B5?=
 =?us-ascii?Q?xS0WiS+rBFF+OXvHDCX8AVpL0sRXwmyAIzHmz9SFv6qCAdlS0v9gBdtTVQfc?=
 =?us-ascii?Q?AdFa3uycVCZnNmdbFhEPwVms0yigr9vtBGxjg/jE+3KbwacjCSMuwEHfcAvV?=
 =?us-ascii?Q?27PKVL63hVIRjCKPEHxaEDgJZ0cj0z4PbzZn+WvWZ8cwV9hnxBkZVQBsDifL?=
 =?us-ascii?Q?CWXpeVkL3S67yO4PZ10ZMGreYgeoMe6Yu+u282qC8C5RFJpMRaa79rlLIqcu?=
 =?us-ascii?Q?3v4Ita50hX+TnNLlFD51oTYe9MmyQQJj3zIjljq5ao15/etjDKpCZNh0V8S3?=
 =?us-ascii?Q?YQrZ5PnAjeHNQ69eo6bskan8qQbA26XdNcaqOfrH8pgDkUUk8nN4tty/UB24?=
 =?us-ascii?Q?WfRP9AtSjOG7woAC9KGg/79l49UIL/KHzefGh2LdD4vQPNRXs6S5w4Z6w+RQ?=
 =?us-ascii?Q?8IObJ0o8cw=3D=3D?=
X-Exchange-RoutingPolicyChecked: dGUGt5M35FY2GCVTVzDhvO6XMtzcXaR5ePi4NZ+K/vdkthnr93rcgIuuy3v/4HLWSab8pMtXsM5m1IWebugIxriAQmU2WgHDHyWwNJ9vLQM/vnU8thbhrtyUiNM+1jRJLX2ao6QPossecGQJoWLii/oe0rYoCo/1fl+5OMfvO3HqChRouaigB1K7nKFLZPfaFoUFLai0Dr0ZnHirZd9s97RTyb4K8kpF3BTOk69H5muVcT/AM+Ys+L7yxNVpFnUMKI+NBhRhcXprulE68uIpFfHsm5tXPBgKuY4InYSd1MaVh7tMsZM81al0nHfhr6nYkFvCXPbmssZmKgTudxg3Rw==
X-MS-Exchange-CrossTenant-Network-Message-Id: df036e45-4996-453b-42c0-08df5c416a02
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 13:26:53.3283
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gug6lwm8OhQyLOpukdcbGoHgCfaMrBsH88EgLzCi+ITeIszoTbdJKEkAoCEM3snTDEeJJ+WX+VSf88tcS2xr6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR11MB6340
X-OriginatorOrg: intel.com

Hi Donet,

Thanks very much for the review,

On Tue, Dec 15, 2026 at 05:43:05PM +0530, Donet Tom wrote:
> 
> Hi Chen Yu
> 
> > From: Tim Chen <tim.c.chen@linux.intel.com>
> > 
> > Problem Statement:
> > Jirka Hladky reported that NAS MG Class D ran 65% slower with
> > Cache-Aware Scheduling on a two-socket Sierra Forest system.
> > 
> > After saving the hint faults between adjacent VMA sweeps for
> > each task in commit ("sched/cache: Account hint faults to the
> > footprint as they arrive"), part of the regression has been
> > resolved. The remaining issue is that there is still a gap
> > between the NUMA fault footprint and the actual memory
> > footprint: NUMA hint faults are only triggered after the scanner
> > has invalidated the PTEs. For NAS MG Class D, the NUMA-fault-based
> > footprint only exceeds the LLC size at about 4.4 s. During this
> > 4.4-second period, NAS MG is confined to one socket and saturates
> > it(cause negative consequences).
> > 
> > Proposal:
> > Use RSS if the NUMA-fault-based footprint is unavailable, because
> > RSS reacts much faster to the workload's memory footprint.
> > 
> > The condition for checking whether the NUMA-fault-based footprint
> > is available is mm->numa_scan_seq >= 2. The reason for choosing 2
> > rather than 1 is that, there is a race window: a time gap exists
> > between the scanner setting the PTEs to PROT_NONE and the final
> > NUMA hint fault being triggered. When mm->numa_scan_seq is 1, it
> > means that NUMA balancing has finished scanning the VMA list and
> > has set PROT_NONE, but it does not mean that NUMA faults have been
> > triggered. Choosing 2 ensures that at least one cycle of NUMA faults
> > has been accumulated.
> > 
> > Fixes: 808915f982c2 ("sched/cache: Avoid cache-aware scheduling for memory-heavy processes")
> > Reported-by: Jirka Hladky <jhladky@redhat.com>
> > Closes: https://lore.kernel.org/lkml/CAE4VaGAL5FPGUrG76pzf=9pJTaMWa60pbkLv-ZXCFjr5H2JpDg@mail.gmail.com/
> > Link: https://lore.kernel.org/lkml/CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com/
> > Signed-off-by: Tim Chen <tim.c.chen@linux.intel.com>
> > Co-developed-by: Chen Yu <yu.c.chen@intel.com>
> > Signed-off-by: Chen Yu <yu.c.chen@intel.com>
> > ---
> >   include/linux/sched.h |  1 +
> >   kernel/sched/fair.c   | 44 ++++++++++++++++++++++++++++++++++++++++---
> >   2 files changed, 42 insertions(+), 3 deletions(-)
> > 
> > diff --git a/include/linux/sched.h b/include/linux/sched.h
> > index 674dd7fe2424..a592b3b4ca3a 100644
> > --- a/include/linux/sched.h
> > +++ b/include/linux/sched.h
> > @@ -2411,6 +2411,7 @@ struct sched_cache_group {
> >   	unsigned long next_scan;
> >   	atomic_long_t footprint ____cacheline_aligned_in_smp;
> >   	atomic_long_t footprint_pending;
> > +	unsigned long rss;
> >   	refcount_t refcnt;
> >   	struct rcu_head rcu;
> >   	cpumask_var_t visited_cpus;
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 4428420ba608..3047288661f8 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -1438,6 +1438,33 @@ static inline int get_sched_cache_scale(int mul)
> >   	return (1 + (tol - 1) * mul);
> >   }
> > +#ifdef CONFIG_NUMA_BALANCING
> > +static unsigned long sched_cache_early_rss(struct task_struct *p)
> > +{
> > +	struct mm_struct *mm = p->mm;
> > +
> > +	/*
> > +	 * The RSS is only used until the NUMA balancing footprint can be
> > +	 * trusted. mm->numa_scan_seq becomes 1 once the first sweep has
> > +	 * marked all VMAs PROT_NONE, but the hint faults on those pages
> > +	 * only arrive afterwards. By the time the second sweep completes
> > +	 * (mm->numa_scan_seq >= 2), the accessed pages have taken a hint
> > +	 * fault and been counted to the footprint, so the footprint is
> > +	 * reliable and the RSS is no longer needed.
> > +	 */
> > +	if (!mm || READ_ONCE(mm->numa_scan_seq) >= 2)
> > +		return 0;
> > +
> > +	return get_mm_counter(mm, MM_ANONPAGES) +
> > +		get_mm_counter(mm, MM_SHMEMPAGES);
> > +}
> > +#else
> > +static unsigned long sched_cache_early_rss(struct task_struct *p)
> > +{
> > +	return 0;
> > +}
> > +#endif
> > +
> >   static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
> >   {
> >   #ifdef CONFIG_NUMA_BALANCING
> > @@ -1474,14 +1501,20 @@ static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
> >   		 * What is compared to the LLC size:
> >   		 *
> >   		 *   grp->footprint (H) ------------------>+
> > -		 *                                         |--> max() --> footprint
> > -		 *   H / 2 + grp->footprint_pending (W) -->+
> > +		 *   H / 2 + grp->footprint_pending (W) -->|--> max() --> footprint
> > +		 *   grp->rss (until the second sweep) --->+
> 
> 
> 
> I have one doubt. On a system with a single NUMA node and multiple
> LLCs, NUMA balancing is not active, so exceed_llc_capacity() always
> returns false. Would this cause the same problem there, where a process
> with a large working set is aggregated onto one LLC without any capacity
> check?
>
> 
> would it make sense to fall back to the process RSS on such
> systems also?
>

Thanks, you are right that without NUMA balancing there is no footprint,
and exceed_llc_capacity() does not reject anything. The utilization and
active-thread checks are expected to prevent CPU over-aggregation, but
they do not catch a few threads with a large working set.

We deliberately do not fall back to RSS permanently. RSS is an upper bound
of the footprint: it includes cold memory, so workloads with a large RSS but
a small hot set would be rejected. We have seen this with MySQL, whose buffer
pool is far larger than the LLC while its hot data fits. Using RSS during the
first two NUMA sweeps is a short-lived safety net, using it forever would
over-reject.

But what you mentioned about a single-node system is a scenario we might need
to deal with. Maybe we could split the NUMA balancing fault-statistics mechanism
out of the NUMA balancing path for task footprint estimation that cache-aware
scheduling can use.

thanks,
Chenyu
