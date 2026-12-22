Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797951306;
	b=M6Uz82ClliXG2H4qFydt2OW1fNWgcMVPhqYtFx6AmcllBtSltvPVgP3BNvDzt4H+Yqca
	 gXhHvgdCOBB3VibDO8m9HxJf1qMGq4aqcNT/+TUTwJq2yngf2SbgxzVzE3pjfqS0ldEyq
	 lwtnSWNU+i3OmB/PvwhkmsLpSDtg06J00l9AQvZyW6Z/bhxTycNP5ehVo3ahSfHfU6bGO
	 U6puD/Z2DAi24TakrSkllK7eWbxr6zK4IugMTXV3jkUKucfZC61uCo9dmNYLWELxoF/sv
	 uAS3TwE0Es4GMtKRrfkx0UCz5SBOmnGOrAkIVUZX+1yJ2STjq7vZ1xgN5/zO9u65SOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951306;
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
	bh=low1R63mnioImh81eAoFeZobYW6Qa2QDgt6eTgWIsiU=;
	b=QC6TaZ0sCvnpfbuXCjlqVotELYI88Ry6jsUP4nbe1khgbIvbOTSQFEVkcRKODyOhp6ib
	 4cJBKg9Q3Yoia8XWWhAkQc6usi5WG3el7fL5SFf+JwbDmqlvUvNCDccDIwndxLZLzKPY3
	 8r2NZXCKAlkXNsYZrcDho3dtoWcgoGNFoabCNu10NfjLMBKPGGVzdnlK/Y0EgSP0FQJBC
	 O8fHMClBoacO86Wl6LtC9II8sr19cpKs2axHbV/K686Xt/VShnrM/PKbcCglm3f3qDEAK
	 tQla2JnVqomBaiYZWES5bQo9bCAa8QcWBux5OpEv39Yz5u61CovJBPOmGqh+rucRKug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iOR9p3td;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DDA606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iOR9p3td
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797951306; x=1829487306;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=YRyzfB542cg3hyJZGTHso7OIZ7JysHBo4eviUOk+1Fs=;
  b=iOR9p3tdKJ5LpfB5XoKZlNh+uBwtPL1ZXemW5a4QrPWRC+pqmkYoIIKA
   CqEv3Qc8o2Zln4XqbJaX6kjSdN0BZtkW0CKvXs8/v8w+mzaRBGxHr7pgd
   ku/Ex5bytanCcKDGXW2ZLwYCQdH5Ay2fFlyMdxmvzycia9R+fi0tNJbbd
   0+8bv9jvGrnRUn9nMCPv2zUiVhombZf5mhABB655/sTJCuQPR7W5TTTnH
   YRGwgfj5eoXwyPDUvRGYaIU+3uFfwoPQD0oIkC+6sUvfBtgwl1T3boff3
   NJ4hUr/CqYEk9eednoHhM+F2GjvSFf/51QaPktcgfVDW4GcXSGXH5XtL4
   Q==;
X-CSE-ConnectionGUID: 2nLhYimTR5mKDEpoA3dv2A==
X-CSE-MsgGUID: zqjaXFuhQHuDsUSs0vthxA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="230232"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="230232"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 06:55:05 -0800
X-CSE-ConnectionGUID: iZKvRgIsSPWfSfZaNu6V/A==
X-CSE-MsgGUID: PE+HS6O8RV2rf2wkfD/CRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18835167"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 06:55:05 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:55:04 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 06:55:04 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.33) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:55:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aqYmKq2fkYiRjzldBIl8w7/sPvnz0yeVlWCjhr0yRxQcOZEzIvPmb2+texOsgY6s/G3RjgSCM5FcO8iPOq9ExXFOtaHROVvTT/ummExt93/nb02+pArfqhkA6cvDlrf4DCTKBSlp1lhaAvvFHot+0hHWnRtm2Z4c0WDewfFuHPK2v9tkNWSfr9pr6rnmImPK7F7raD8s1sct5QL64KZD6NzTEatAKFgM10CFLfzVbXbzVxTTIWbo9Hl754qKZwaFdL3bz8mF87b3UnM1p2k3jApFFTBiKDRjlUJ/GI6PEk6ZwsnvG7TWTXlx55LcXXjT38c8p5Gwek4EfrW1edYdug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=low1R63mnioImh81eAoFeZobYW6Qa2QDgt6eTgWIsiU=;
 b=tO+840VOWoXqTmCDmEAqJSeUTnQE6sxgzk96l4nZNajzu37uFufsiVaRMIUY4cHi2jTY8vpSE3pbJXHfbyjPxjEYiasNWVJoj9zQUfvr10NK1s+YI6Errj3FrAS07UIA3hDlGHY9KplJaEh/3O4gRYPEu/otYLd9MW9XDC1Ke69H9GGSkHhSaGC7qOc+LNQad9fKzCM67O8oCHRBwr39K+uN90J9KGlPpNKDeKCJ9PgwT6zERTE8FWCt3AKBTI4My5mq3FrIedUaefULZbVelPrKaDT0tWenC4Tso7njAZJwYPkVdOr2E2+vz5Ur2of+N8liu6V44HbU/dQv3SS40A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 DM4PR11MB6405.namprd11.prod.outlook.com (2603:10b6:8:b5::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Tue, 22 Dec 2026 14:55:01 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 14:55:01 +0000
Date: Tue, 22 Dec 2026 22:44:06 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
CC: Jirka Hladky <jhladky@redhat.com>, Tim Chen <tim.c.chen@linux.intel.com>,
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>, K Prateek Nayak
	<kprateek.nayak@amd.com>, Juri Lelli <juri.lelli@redhat.com>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, <linux-kernel@vger.kernel.org>, "Hang
 Zhengyang" <hang.zhengyang1010@gmail.com>, Jianyong Wu <wujianyong@hygon.cn>,
	Jemmy Wong <jemmywong512@gmail.com>, Phil Auld <pauld@redhat.com>
Subject: Re: [PATCH 6/6] sched/cache: Use the RSS as the footprint floor
 until the second NUMA sweep
Message-ID: <ayqMthk67aOEM0VA@chenyu-dev>
References: <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com>
 <CAE4VaGC8Ek3_k+pq1uUnjEOiDnv2SooeW3Cfb+CvNKO+2nezmA@mail.gmail.com>
 <ayKEhIygu79WYH5t@chenyu-dev>
 <e1cd8c93-0831-45ab-ac3b-5ca517f1cb51@linux.ibm.com>
 <ayPS74A51duCV52t@chenyu-dev>
 <CAE4VaGBNw4ZzGGbOv6BXJSRxwqMenh0U4hJWjsbCANJ6E5dMGw@mail.gmail.com>
 <ayVEYKSx7ZYzgVNi@chenyu-dev>
 <CAE4VaGAW7Lu+gQHCQ4DMDUrPS4kLKeGiYmfWyQ=9HdPbFh2VJQ@mail.gmail.com>
 <ayZgw5nw2kDLoYW0@chenyu-dev>
 <38e9a256-80c6-43c8-9bb3-454ad80501c0@linux.ibm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <38e9a256-80c6-43c8-9bb3-454ad80501c0@linux.ibm.com>
X-ClientProxiedBy: SG2PR02CA0122.apcprd02.prod.outlook.com
 (2603:1096:4:188::10) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b557948a-942e-457f-85dd-08df603b8ddd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|11063799006|4143699003|3023799007|22082099003|18002099003|260925021911599003|260925021311599003|260925022911599003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: BWZgxPlctbaqw4V9engx4jSKcF0kgV9WUmo4duQRGwM4EwEh2wqMy9uKqAAafqKQkmRWQcQ0faKmTAEMyw2aKCKZgKoJ5dSvoDvbAUX7x252pS3qRKHw8UR2VpLXhVjzlaguplnIcVYahbq1sNQbuqQz0CnXpOTPNP5cZGbkYC0Tx2OaEBGMcROpQv8bsxMrOqE/oXL2ZfsnL/9gSk0hnBKiUbiE23CJbegsItP8tmH3QqhYjb9cSD8466UFcDqlTHq7PW3MKxZQR6DzajY6tn+waIKWPbzFrSVVdmn8ORZorvbWe6qflxjis0LSPHReHgMd85UhyhlCgSQ0pzNU0IyxeE/4a5w7PmJcOUoLsn+/I0CIoF+LCddBeF53WsiNQmOCY4jb2u+M51pPenTGClcKJqN4eHs0SSK/0D6R9/WmKFLFdrxazYlwrCccSQGmqO6mQief9U5MdyvSH1eim+eNeQNQuSuo2cgNTYqwIl/M//EBluNMpH5xkRnuePNlzOv0tsZO4/D1VDqULQp/1Z75XqwYRPsA2z+TnySvzG4zPDjSpLUiHw0YQHnFRck8Q3Jc86yzU3SyJarjVdRp6fa3D0aRGDbz7Tme4e25IDsiGUtK+rXANoqzlexsrMrHzLRjSJ+5TfyvNM/f2kRLvx163ZoqVBj+wLZSGaQiAyM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(4143699003)(3023799007)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?q0UyAfsUebgZ05FPN1IBu9543UKeVnP/+Cd+km8lqThvZwoNZVEcRXqFa13h?=
 =?us-ascii?Q?/mXllnABbMoAeMilXpe/WpHCiU+rbRs4w2RturhOHM+H7qpusudmlr1CYdju?=
 =?us-ascii?Q?DvOIUuUaEyPXo0UkBkZrN7luSamWp35CfQS8CmQQPEnDTNpLzQb6fkoH8Y3w?=
 =?us-ascii?Q?+ljT3ZugnT35A+iX59MsF0PVqfr1KM6+0PXQvvKAEaUEkZHZkDT7IAOMmaZD?=
 =?us-ascii?Q?UQkBekc3tIrrRLfwVp3tCRD3S/byHAli9wZ8GsrN+AsHvbk5V++DDO2u1km+?=
 =?us-ascii?Q?rAH5CJd31jV3JOswU1TqG6b29sOJrjITqrj9hfObwzyNE4uNj7fN3AORYHft?=
 =?us-ascii?Q?/P7JFEjkzKG1jZpmIxUMjtqJ18PFeCOiOH5+ZBIAABSzpzaS9musCoJ3XcqE?=
 =?us-ascii?Q?cn0rJYX8pZwLWlvIyZ36xx2uG5xJXutCq1gjSJDNNfr5LTt+knF2hF5mb8cn?=
 =?us-ascii?Q?6GFebkgUGx2b0WyHCgv8ioWfQQrYUvsecikP/AMFv5cvhRwqUuVxmpN2Fnmb?=
 =?us-ascii?Q?tQGpirG+gxqx/KvTzrgXEE4xN6c9iH+f//Ysjg0TluGQ3HgeLHkGhag8ugaq?=
 =?us-ascii?Q?pqLnwkdqHFD7VR4Q7n7S7HbrbTAJ5rxH9EblHxZClvurQi4srR+ZSbos45Jv?=
 =?us-ascii?Q?1xKcKFTUp5BOOopd1NaZsPRpQsmHAPr5I8cu1qd+65aAeNgUGKrKM8f2ElFO?=
 =?us-ascii?Q?9xGWRrXLw+uCHgsWFlTNZ4w7gzenS3jWkWsLLl/1lPIe+I73HUBD6dnyryPq?=
 =?us-ascii?Q?tXhmrjZDAHh6OCP0Oux0l79YwWTc++BFUwFYFeVMbtKs6Gw770fsfhZYFDyt?=
 =?us-ascii?Q?ZP0EKukMgw9EAsvz+M3mEdHIyKlXHi7JC4EjYF4oF51mRtGV02vrojuQ0iIK?=
 =?us-ascii?Q?Xtavu11WQvcixeuSUjuK7rUTT7GjzfiIyOSJnAiRwlYlcFPf/b7TmD24IuJ4?=
 =?us-ascii?Q?pAt6cDfK8X/UxoYzjDOJlw51hh85VEiX9jWxe6Bbj1s0V1cPSwDhAbOxMN6r?=
 =?us-ascii?Q?Pb35G5TIM3OimO2XYvZaf2WKqf5MyP4r3JWbw230vT7ygdg0bhGteyztFpzA?=
 =?us-ascii?Q?QtGBU7qHjN2EDV8ewL5boMPa9WWtZwp9xhIQQP4cWnFQ0kgEkbNIjjdYvMzE?=
 =?us-ascii?Q?JI4Bxu6NLMrY/dbs5UX0pjQvLgTfFM93ijcPDQkyN8+tayyLr51dNl1Aou5H?=
 =?us-ascii?Q?SvFyif8iJIH0BN6QAVc4yTlPvFJ4DOphYCX0dNeRfNUqlbXyKlFLT9pYPXF7?=
 =?us-ascii?Q?YV/7G8ekdl9rwj9pPsu/8YPR8ZXstOaSQO3ZOsgC4CwefqtHZHNkAZ4aQ3JB?=
 =?us-ascii?Q?hv7EzsFiJLXhe80fpaHz+OwBqzwZ8ObXUw3DcOjVQ5/ajqabdbq2o66jV4Qf?=
 =?us-ascii?Q?w7GyBM3G0Nu3JiUSOO4T7RzL3szQfV83y7C2VyLR7lgn/NIN5Vx8hxiufqwK?=
 =?us-ascii?Q?1qE+t3PuBmkdWA2+JrSqkq7+0UTCcd3mxjv2Kh+5klbtnAbWxVwYSo51Odgr?=
 =?us-ascii?Q?5uaZAqwU9U794pw+eGN69mkvLCYwRU6MIIxs8MAHQmHa3OT8FnM/+hiKvdV8?=
 =?us-ascii?Q?2jmD78eNn4QYNGvzIzKcIpFAiuq3V4E7FYcROIf2yczkeHhnyCTKbH+OzolL?=
 =?us-ascii?Q?tq6Ee9vF788QZSGmQ66nJv+k5bPnmlE35mLYAfpjMs9/CI8uH5UVWE67KZIq?=
 =?us-ascii?Q?Pt6Hqcn/FiZJ+azgB4fgNpRiH26wlC/Zyauq6xCCCtdhKGkkNmqGc06pQNGu?=
 =?us-ascii?Q?WkyQkoFFpw=3D=3D?=
X-Exchange-RoutingPolicyChecked: gXEE1SnEtXGwrb5SLnKPBn184yoCESvxmOJi81f1ZGVfwIV1QOlMMsmUNKpRARynpIl65j1iDkBnh8aO+VHCILAYoiHlB0JS0/xXj1Gjyr+PFN06cA8WUsFIT4iJWA3ckamGT6A7JVTg8/WSWXB44Wgp/vsUn12CT0DKD1ulf/wNClv+eysbij4GWITQP1fi0L9AVO5y+2hAsPOaY8/3mkBKfQ22wXWTDSpqe/d6s4OD6t4b2THKtI8YkJ+rxu+JO8xziMdk2Q1dbKdg1ShsfXKIDY5MOBg3fxJER1efFiwqa+iLV5T5QtHcrxFocBH9isgFIgD+B/Hl7JvjylmUEw==
X-MS-Exchange-CrossTenant-Network-Message-Id: b557948a-942e-457f-85dd-08df603b8ddd
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:55:01.0598
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9nWZBGNdjLebUmTz/5I7lOCZLURZfou17RnqrEfD2Ottu20sSWUykqr7oDRDPINS1hmTziYzIXLs0V3fN0MPVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6405
X-OriginatorOrg: intel.com

Hi Shrikanth,
On Tue, Dec 22, 2026 at 07:59:21PM +0530, Shrikanth Hegde wrote:
> Hi Chenyu, Jirka,
> 
> 
> > > Two side effects to keep in mind: on the IC922 almost no process with
> > > two or more busy threads will pass the thread check any more, which
> > 
> > I suppose this is the expected behavior or trade-off that, for a system
> > where each LLC has only 2 Cores, the bar to do task aggregation is relatively
> > high to avoid resource contention. Not sure if other powerpc has LLCs that
> > occupies more than 2 LLCs.
> 
> You mean then 2 cores? or 2 LLCs?
>

2 Cores, sorry.
 
> So far to my knowledge, CACHE domain can have 2 cores per LLC. Other than that
> HW wise it is all one core per LLC. llc_override that i working on is an SW override.
> 
> Let me read through these mails and try the patch. It might take a while for me.
> 
> Hopefully by next year :)
>

Sure, thanks, see you next year :)

Chenyu
 
> > 
> > > matches the small co-location gain we measured there (+5%); and on all
> > > platforms the check now sees the real thread count, so processes that
> > > were undercounted while climbing are refused more often, while
> > > processes that went idle are accepted sooner.
> > > 
> > > We tested both diffs on the IC922 (RHEL 9 backport, on top of
> > > everything tested so far), stress-ng sem, CAS on vs off on the same
> > > boot, median of 3:
> > > 
> > >     N  threads  before  with both diffs  CAS on placement node0/node8
> > >     4      8      +2%         -3%                 6/2
> > >     8     16     -15%         -6%                 9/7
> > >    10     20      -8%         -4%                11/9
> > >    16     32     -20%         -5%                20/12
> > >    20     40     -24%         -5%                29/11
> > >    40     80     -20%        -14%                72/8
> > > 
> > > The threads now spread over both nodes like with CAS off, and up to
> > > N=20 the loss is at the aggr_tolerance=0 level we measured before
> > > (-5%). NAS MG class C stays neutral.
> > > 
> > > N=40 depends on where the processes start: started on node 0, CAS on
> > > loses 16%; started on node 8, it gains 6%. Either way CAS moves about
> > > 5 more threads to node 0. Tracing task_cache_work() shows two causes:
> > > 
> > > 1. The thread count is a snapshot of rq->curr over the scanned CPUs.
> > >     With the new step, one snapshot that misses the sibling (blocked
> > >     in sem_wait, preempted, or on a node outside the scan mask) drops
> > >     nr_running_avg from 2 to 1, so the process passes the check. That
> > >     happens in 4-13% of the samples, and every sem process gets a
> > >     preferred LLC at least once within 12 seconds.
> > > 
> > > 2. The refusal resets grp->cpu to -1, so each new choice runs with
> > >     curr_m_a_occ = 0 and the 2x hysteresis does not apply. With one
> > >     fully busy thread on each node the two LLC occupancies are about
> > >     equal, and the strict comparison in CPU order favours the first
> > >     LLC: cross-node choices go to node 0 5 to 10 times more often than
> > >     to node 8.
> > > 
> > > Smoothing the sample (let it fall more slowly than it rises, or count
> > > the CPUs where the group has occupancy instead of rq->curr), and
> > > keeping the previous preferred LLC as the tie-breaker, would probably
> > > address both.
> > > 
> > 
> > Good point. I would prefer to bias nr_running_avg toward the increasing
> > direction rather than the decreasing direction. And yes, we can even use
> > cpumask_weight(grp->visited_cpus) to estimate the active threads after
> > "sched/cache: Reduce the overhead of task_cache_work" has landed.
> > 
> > As for keeping the previous preferred LLC, once nr_running_avg is
> > handled properly, the sem processes are rejected and do not reach the
> > LLC selection, so it should not matter for this regression. The
> > tie-break towards the lowest numbered LLC should be OK as generic load
> > balance/NUMA balancing should place the tasks properly, if Cache-Aware-Scheduling
> > rejects to do task aggregation, I suppose:
> > 
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 3047288661f8..43bde83d270f 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -2110,6 +2110,7 @@ static inline void update_avg_scale(u64 *avg, u64 sample)
> >          int factor = per_cpu(sd_llc_size, raw_smp_processor_id());
> >          s64 diff = sample - *avg;
> >          u32 divisor;
> > +       s64 step;
> > 
> >          /*
> >           * Scale the divisor based on the number of CPUs contained
> > @@ -2120,7 +2121,11 @@ static inline void update_avg_scale(u64 *avg, u64 sample)
> >           * factor of EWMA in update_avg().
> >           */
> >          divisor = clamp_t(u32, (factor >> 2), 2, 8);
> > -       *avg += div64_s64(diff, divisor);
> > +       step = div64_s64(diff, divisor);
> > +       if (!step && diff > 0)
> > +               step = 1;
> > +
> > +       *avg += step;
> >   }
> > 
> > thanks,
> > Chenyu
> 
