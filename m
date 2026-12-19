Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797694503;
	b=IEDNdorNyNn8zVrjO1z67Lm0JOzl89y8x+sSNXLv990XbolvziwPHbuBBXBHtapUpZAe
	 2WEf6/JgRmE8CNHsFotBhcuo3Y4Y3gep4nHC3fESeO/WW2BidhGvEdC9zGVtM02Bpl2D8
	 BFEd4A2YjXPCHINQaui+sH45/rsk6lFLKsEr9GLNBYOXaZjzbfhoMQ+DAs0A8u2FSz6uz
	 Uxl7+QPTwrKl3Z9wQIpWJs/wsThNwV2wE10s128RqZ0lyUW4xEHXFkbyQrnSj0AxeUH40
	 c684ffjXX6+VYleb+RajheWQPtMQ98i5OyX2AMpBwUGuyhl4wBsd5/63e5yH9qacfdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694503;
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
	bh=2Z6/OT/OiJAFt7jqReq67KlmCgxHqti7MBetzCmjNjs=;
	b=GOItVXmetl6Y8kM44mWjBVljdGbaYaZKU80byEAQwVZhKaagNZDhpojiiOCk45l4k+Z3
	 PY9wUKykwDkaoqwDRHJSbnzIqEYZ0zuq7Vc7h81+u0SlLf3JXRe/mP4TsjpPjM3svtB6o
	 8U2KVtCqlT/OitbICA0f5Kj/bJw1IzwJNejpni2fkM/C14AP2oSlZEIC0/R+9L26yvGmV
	 dpJ8GwqrAKRnWglOwKC+9hkR5uQur2LCuhDlG0y+EQkIUZ72Xb0fZ92SkBIusSVcRQ/Jq
	 4F/ip8wrG2f4Yfe3u4TZOQwnS8jihE7jGRCtJl7PHbeIsEUVEBgHf+s0+RxzJ8XsgrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ap+oZM+P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA32606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA32606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ap+oZM+P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797694503; x=1829230503;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=2Z6/OT/OiJAFt7jqReq67KlmCgxHqti7MBetzCmjNjs=;
  b=Ap+oZM+P1noC4ycrPJ8+AI2YnhlDMt+VyNRMS944zM/vyJcJLmUEeai/
   j0ZgJqgSUTCAvyk11yj+awp0BvD1jkMZPOY/d+O5TJPAP/aNuQw4DdE8g
   mdYoLiNJ1IxhkIELctz6NiDjnEelCSo15CZLhnraCpZWtq6QuKjemSZzh
   5vpPGc3DlPj1JSkO8SVTmQrpuh29YGRcALP7yMe8OqPYwQyx9oP1wBQML
   pgEfj9EC3TjPHRE6kp+6ZTkbGbS6wV/PMhvD1/D5hqJzU7CGatZlS2qFK
   GpMtcyH04hlfCT9i39rNSY5wzXcF8NeogAna5wHwRmju/j7Ojs6vC1JxV
   g==;
X-CSE-ConnectionGUID: 3obKLveLTjCdpxb0F0ccXQ==
X-CSE-MsgGUID: gZxdKZXDS/i4CN2EfIjkFw==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6745248"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6745248"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 07:35:02 -0800
X-CSE-ConnectionGUID: wO6h5JHpTNu6WcdYm6eecA==
X-CSE-MsgGUID: JnCNWJ0NSWOYo2E03rNv7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18369668"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 07:35:02 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 19 Dec 2026 07:35:01 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sat, 19 Dec 2026 07:35:01 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.7) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 19 Dec 2026 07:35:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OkL4ONNiP7jjsiBQR0oP3t+bVTsTBJi+SoF281q8NGSU2qmAZ6U8q6uZbluFxF7ju6fxo/+UEFna8EJ5tjblUfvARnOPFSToaDhiSArYfsg+TJavVabrKjWdg/AS8fQYpZaclp9GHISag8DdzHVCl3qUBCSJ0RAQVMTixZCQngQ6S2vtfUAyJ9Wrn9+0ErBSyXh0PM2AaaJqQ0e9dtK2zPbs01btqomYna+s59HgwmqjctY/EWJSnaLRgPqQM5VxajVbnKsX5mmk9ylzqYcHAhlxlTvESvpmWFPZ8NQG0WYZsJf4vDnUK7x4CqfFcZBAQ/doCY+QBQ8iCJ29lcLfGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2Z6/OT/OiJAFt7jqReq67KlmCgxHqti7MBetzCmjNjs=;
 b=na6bf+q6r09Cco8WdC/MBjhWOJCNFdBocOQ9mTv40X6a+z0aejpjTR2ZGDm/TkuuEZ0Sfz5D0D3beLi+Sm/9ArRXp4dDS1stSsvv5O82wz48uj7wIP+S+pFfAHnqAXdllC3lAIhIPSqxwgmd2kElrs4tuWiNGFOcOan3jiBfrzrFfm8YFolKt+B2zBr/GNEntsmm/TI6jL6kfFL2MPv/jjW5YJ0tDvNwVjslQGHpSYeu1P+6THcEte+xoJsceRaNZURIMRa649nqWkh/j8jQr/ml8nyywsfSFs4m/+Ew/ZgljHoEHshPdSYL4GQhM1yemGHMQLxVu8rMOlkHwEmh9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 IA1PR11MB6540.namprd11.prod.outlook.com (2603:10b6:208:3a0::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.12; Sat, 19 Dec 2026 15:34:53 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0731.009; Sat, 19 Dec 2026
 15:34:53 +0000
Date: Sat, 19 Dec 2026 23:23:58 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Andrea Righi <arighi@nvidia.com>
CC: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, "Mel
 Gorman" <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, Usama Arif <usama.arif@linux.dev>,
	"Arnav Aghav" <aghav@meta.com>, James Buck <jbuck2005.linux@outlook.com>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/fair: Ignore marginal capacity gaps in asym idle
 selection
Message-ID: <ayahjrqgeHAeWy7N@chenyu-dev>
References: <20261216174419.2427463-1-arighi@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216174419.2427463-1-arighi@nvidia.com>
X-ClientProxiedBy: SG2PR02CA0170.apcprd02.prod.outlook.com
 (2603:1096:4:181::22) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|IA1PR11MB6540:EE_
X-MS-Office365-Filtering-Correlation-Id: 169d33d3-4efb-4743-07e8-08df5de5a07f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|56012099006|11063799006|22082099003|18002099003|261021123027099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261009223027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 33qJF0oXtf/BsIfUgnDDXyqNvd1Pjdi7p/1vvuzq7WDg4gAfJvgf0u4H1lus4iiGRFWJSQmTWuaxI2ICToWUjzJoPi2lWtxwXeyWK2XDXjI1EqHJdqnG2te5aPsfI3EacnlqfNOdlyr3XILzbqaxTte3b25DZiJWLYH9VC5MNXqrbTDP7qR6QC5TYl5aNpzhJKqBwjXEbR7e1DPJK0uR6Kn3xtT4Jl+ZAe+tITE22fgrjwO+xH0XynxZ045r5S6z51RVDpaTeg71rJi9KG0ue4qA999l7qMsvqaKLZbmXlgUA/Yw+1peF8GZ9gP7LBPrY/Gro7xG6mvhMTlIqnN76rgQD4AucnBaLkUy5nCYNjkxxqtO5U24CbGexjy4YrIgNMvj6iLK3XDr1uawPapjyA1/QIaBG7AUosgXbUSME1cL9gAbo+lW81FQkKsC5KsjgXKscrlDFkUwDulyups8f+9wYgo1blGlQ45q6i8UJsyRToJ/5lOAc9pDb99EdMe325QzdC20HLaUXqb+qADdETMEuj3OPKprtkmwZtNfTt/YLDCt4NSJiS0jNjS9Kou5JKcT2PtqPsJ/8i8oWMBXR9mfLPrqJZ7M6JUhe9S3e9fS5ZWmP5b6xdW2DnWNKG4/
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(22082099003)(18002099003)(261021123027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261009223027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?615O0/gTLiSEQFurblxWzMZ1xZ+/1+/yOFHkz/GPJ01oRfq9GG0+wqWh2UDs?=
 =?us-ascii?Q?aRQxbHzcatA5AqLEzwcNST3UcbcUGWx9mN/phQsr+iYtY9PASAuVUMkF3tN5?=
 =?us-ascii?Q?X4mbQW18usd8wTYvoQdsD3HJZ4NLu3lVMVTR6CNHKDRLEAjUuB147uXiu8dm?=
 =?us-ascii?Q?VBim7z8ZpHH8oxTSDBXOIdhen4PtHdtBq7Aj55fRPDrFUajQQ3M1nbrF+HPK?=
 =?us-ascii?Q?0QbXZYF5WlsW0T5M1SSXOEs7lTaAiYLc4vgmsdCFw15MFKeTw/qUa1C2MuZZ?=
 =?us-ascii?Q?koGugW4E1xMp2TD0G5jBwjXYyGNHKHT6OqMuJqk/XidVHzdAxZu3LFf+zbaI?=
 =?us-ascii?Q?CRB/R1rdgIPbeBw0wYZvF5/zbwKJCA9of/M2x7b0M0/Tydrw77jtD6mNjw0q?=
 =?us-ascii?Q?vqxXvV29nsxKpIcqcMMVzIBPvDkw69HlEyyffOdl06kYkNL1p5Hz5Cpf+RGN?=
 =?us-ascii?Q?aV6XU/7FNF9Qg1K634l4fNYdG0SjHfIk4FNlLsYX4gUVonYTlpcudU3fyaf4?=
 =?us-ascii?Q?2Vufiub8PTV5XnqaaBzZhovMYiSiR+9FEB5LAEYIhy182+8INRq/afVi8hnm?=
 =?us-ascii?Q?m16G++9Ltp6dgeR6why6FDS1rqcf1u8Dq69xEDQLcfo8Qc+hmnbsxcn6Cchj?=
 =?us-ascii?Q?J9MwsXAv0RZS9GSsdlNIFXbgLcVW6f1XOlGQcAf01EmciRD1x1FBqbc9FbHl?=
 =?us-ascii?Q?wLtZRMCrgJoFGGd3whsBvtOWTFQfzbt7iw/JI1LJeHgCT7d9X0OZ+b8cMV2B?=
 =?us-ascii?Q?xgT7sJx6KwMjlhp5SHzwb7NwyVIsTrb9n09BQ1v6/eUlmiBq/1i1UYC7hrWU?=
 =?us-ascii?Q?pUundge8XjuGZZtuFPyJH+Rzn9+Y7XBab8n91aTO5SJIB41tiLDuItERmSLT?=
 =?us-ascii?Q?7Rfm0IxqhFXujMZawWGno1hmtVGoPSttl45X1Lq7iH20j/omh9R8P/kLJpwz?=
 =?us-ascii?Q?2RPi0WXlMFKwnCZSXx7m+D0bAVNRwM6j2X3Prxsb0DtDjk1r5IRnEq6i6wjx?=
 =?us-ascii?Q?scMvBBovYJ6jVTAL3aXYjVAXobzWra4hKIvtB8yTNQ3HGmxqTr6uZWSIJ27P?=
 =?us-ascii?Q?udxXGphLg+9TSvgzDlVgjaJfB4aWEiqhgU7vCSObUIrK3TIoDITHf7nfo6B+?=
 =?us-ascii?Q?pcxdbf3veyXQJjAAOtIIYoYmroab4Lm2sKDaWlY1Tuh4O42Z3h1F2/hYeE3z?=
 =?us-ascii?Q?NKYb12kuuJL6MCYvj/2yVAaDU05aIoIfRiRs6Sas4wUtqLBaq0aSdVbvei5c?=
 =?us-ascii?Q?7jmeXlB/88aN1h7l4x/7ysBaMcO9+Shay6IZux/vlHYhTFhX6vSzRGjNlRes?=
 =?us-ascii?Q?PaRAgVcvPnPRaxg1sbzyADwkSohreWiN1kv+SL+i3kwq0eP2OkGofSTUJBpC?=
 =?us-ascii?Q?5dJvLDYnLPl10omJIQEMCeBnEANZzEbpeBZ/0mJli6nShB10+805enhRwCNd?=
 =?us-ascii?Q?5l4cduZxlxjrhK6oODJ9kC6/+i861pNrKTtmg/mxU9Pr8zk9X50gwDRBmN97?=
 =?us-ascii?Q?prr1JpbVgCfVwFijKshwFGuWl6UroEH8c7Q0fod6vMg6YhcxFOhJUVWVCsF9?=
 =?us-ascii?Q?9L/0c9uMVU7eag7nv81UeoYNP8DTzKz7f83SoyZzOlNz56+gaRaLwNwMvjnm?=
 =?us-ascii?Q?+VRS+DnNhFPqIPUZULa/rN4TGXm2oT+HsGIt92I5FBxTIjYQIvOHBKEY5hkN?=
 =?us-ascii?Q?vxWZ3UYiz5UGHWa/8XAX4XYM9uYB6hahRRe/MP1eBp9IvsJHcvbpJqapw+tE?=
 =?us-ascii?Q?5fSadg2RDQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: mJ1byqJXyAGOAKwsVIzgJnZIBWC2AxvZ3SUGOyQq7QqDRDXqxTYNVJ7K6ZmhUJa43b8yp5hBytTF4quueuyOcfiA9kqnu9bysEJeqOi/KusiNIEusTc+UBOIMCByQ+JNe4lQFFtpaTrUSv6t2D3uULM6HtEBKoW3cFTnhYbmeVlGc7YmnJAzQfGYyRCQSwf9i6azY40jeYGwxIJL90mW3w4BiwAGck0wMMJwMYav/sgxGIbJsKrbINiGhR+iCwJuAIFWedXRqOve+JKtU0XKC15VJElnq4zZqKg6SVLjwqw2VFXdn5sHkH03fNd/1FExX6bxL+l6tCAYtX1RJN8XxA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 169d33d3-4efb-4743-07e8-08df5de5a07f
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 15:34:53.5395
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N/1Zgrx2kHeWHe7bRuSKMbtbO1fXCOXBfOzS4dvW0Ka+EvOD0nn4o/HbT6J/wK5+FVrHb7U8q2TRmwXRjA0SyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6540
X-OriginatorOrg: intel.com

Hi Andrea,

On Wed, Dec 16, 2026 at 06:44:19PM +0100, Andrea Righi wrote:
> On asym CPU capacity systems, util_fits_cpu() requires a ~20% margin
> between the task utilization and the CPU capacity. When CPU capacities
> differ by only a few percent, tasks with utilization above ~80% can't
> fit on any CPU.
> 
> Such a task never passes asym_fits_cpu(), so select_idle_sibling() skips
> all its fast paths (target, prev, recent_used_cpu) and every wakeup
> falls back to select_idle_capacity(), which scans the whole
> sd_asym_cpucapacity domain looking for the idle CPU with the largest
> capacity. That costs scan time and drags the task to whichever CPU
> happens to have a slightly higher capacity, regardless of cache
> locality, while the load balancer would never move the task for such a
> small difference (capacity_greater() requires a ~5% margin to migrate a
> misfit task).
> 
> Treat a CPU as a fit for the idle selection when no CPU the task is
> allowed to run on is capacity_greater() than it. Use capacity_of(), so a
> CPU under significant RT/IRQ/thermal pressure is still not considered a
> fit. On systems with clearly distinct capacities (e.g., big.LITTLE)
> smaller CPUs are not affected, a heavy task simply stops the scan at the
> first idle big CPU instead of scanning the whole domain for an equally
> big one.
> 
> Tested on an NVIDIA Vera system (2 sockets x 88 cores x SMT2, CPPC
> capacities between 999 and 1024), 10 rounds:
> 
>                                         before     after
>   schbench -m 4 -t 22           (rps)     6862      7134
>                        wake p99 (us)       910        31
>   schbench -m 4 -t 44           (rps)    12799     13853
>                        wake p99 (us)      2209        69
>   schbench -m 4 -t 88           (rps)    12299     12321
>                        wake p99 (us)       802       628
>   hackbench pipe   -g 8         (s)       7.21      5.12
>   hackbench thread -g 8         (s)       8.43      7.73
>   hackbench thread -g 16        (s)      15.75     15.31
> 
> Signed-off-by: Andrea Righi <arighi@nvidia.com>
> ---
>  kernel/sched/fair.c | 46 +++++++++++++++++++++++++++++++++++++--------
>  1 file changed, 38 insertions(+), 8 deletions(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 96e6a3b1b38ca..e0de112008a2c 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -8998,6 +8998,33 @@ enum asym_fits_state {
>  	ASYM_IDLE_CORE_BIAS = -3,
>  };
>  
> +/*
> + * util_fits_cpu() for idle CPU selection on asymmetric CPU capacity systems.
> + *
> + * A task that does not fit @cpu is still considered a fit when no CPU it is
> + * allowed to run on is meaningfully bigger, by the same margin the load
> + * balancer requires to move a misfit task (see capacity_greater()): looking
> + * further cannot give the task more capacity, it only costs scan time and
> + * cache locality.
> + *
> + * Without this, when CPU capacities differ only by a few percent, a task with
> + * a utilization above ~80% fits no CPU at all: it never takes the fast paths
> + * of select_idle_sibling() and every wakeup scans the whole asym domain to
> + * chase the biggest idle CPU.
> + */
> +static inline int asym_idle_fits_cpu(struct task_struct *p, unsigned long util,
> +				     unsigned long util_min,
> +				     unsigned long util_max, int cpu)
> +{
> +	int fits = util_fits_cpu(util, util_min, util_max, cpu);
> +
> +	if (fits <= 0 && p->max_allowed_capacity &&
> +	    !capacity_greater(p->max_allowed_capacity, capacity_of(cpu)))
> +		fits = 1;
> +

Looks good to me.

One corner case I'm thinking of is that, if scaling_max_freq is capped to
90% on all CPUs, capacity_of() drops to about 920 and capacity_greater(1024, 920)
is true, no CPU is treated as fit. target, prev and recent_used_cpu still fail
asym_fits_cpu() although they are idle, the wakeup falls back to the full
scan. I realize that using arch_scale_cpu_capacity() instead of capacity_of()
might lose the pressure information, so would a retry mechanism, as a backup
when every fast path fails, be helpful for better work conservation?
(previously discussed here:
[https://lore.kernel.org/all/avr-XumgYsrnA6vZ@three-body/])?

thanks,
Chenyu

> +	return fits;
> +}
> +
>  /*
>   * Scan the asym_capacity domain for idle CPUs; pick the first idle one on which
>   * the task fits. If no CPU is big enough, but there are idle ones, try to
> @@ -9050,7 +9077,7 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
>  		if (!choose_idle_cpu(cpu, p))
>  			continue;
>  
> -		fits = util_fits_cpu(task_util, util_min, util_max, cpu);
> +		fits = asym_idle_fits_cpu(p, task_util, util_min, util_max, cpu);
>  
>  		/*
>  		 * Perfect fit: capacity satisfies util + uclamp and the CPU
> @@ -9120,7 +9147,8 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
>  	return best_cpu;
>  }
>  
> -static inline bool asym_fits_cpu(unsigned long util,
> +static inline bool asym_fits_cpu(struct task_struct *p,
> +				 unsigned long util,
>  				 unsigned long util_min,
>  				 unsigned long util_max,
>  				 int cpu)
> @@ -9128,7 +9156,9 @@ static inline bool asym_fits_cpu(unsigned long util,
>  	if (sched_asym_cpucap_active()) {
>  		/*
>  		 * Return true only if the cpu fully fits the task requirements
> -		 * which include the utilization and the performance hints.
> +		 * which include the utilization and the performance hints, or
> +		 * if no CPU the task can run on is meaningfully bigger (see
> +		 * asym_idle_fits_cpu()).
>  		 *
>  		 * When SMT is active, also require that the core has no busy
>  		 * siblings.
> @@ -9139,7 +9169,7 @@ static inline bool asym_fits_cpu(unsigned long util,
>  		 * NO_ASYM path does not do.
>  		 */
>  		return (!sched_smt_active() || is_core_idle(cpu)) &&
> -		       (util_fits_cpu(util, util_min, util_max, cpu) > 0);
> +		       (asym_idle_fits_cpu(p, util, util_min, util_max, cpu) > 0);
>  	}
>  
>  	return true;
> @@ -9172,7 +9202,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
>  	lockdep_assert_irqs_disabled();
>  
>  	if (choose_idle_cpu(target, p) &&
> -	    asym_fits_cpu(task_util, util_min, util_max, target))
> +	    asym_fits_cpu(p, task_util, util_min, util_max, target))
>  		goto select_smt_priority;
>  
>  	/*
> @@ -9180,7 +9210,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
>  	 */
>  	if (prev != target && cpus_share_cache(prev, target) &&
>  	    choose_idle_cpu(prev, p) &&
> -	    asym_fits_cpu(task_util, util_min, util_max, prev)) {
> +	    asym_fits_cpu(p, task_util, util_min, util_max, prev)) {
>  
>  		if (!static_branch_unlikely(&sched_cluster_active) ||
>  		    cpus_share_resources(prev, target)) {
> @@ -9203,7 +9233,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
>  	    in_task() &&
>  	    prev == smp_processor_id() &&
>  	    this_rq()->nr_running <= 1 &&
> -	    asym_fits_cpu(task_util, util_min, util_max, prev)) {
> +	    asym_fits_cpu(p, task_util, util_min, util_max, prev)) {
>  		target = prev;
>  		goto select_smt_priority;
>  	}
> @@ -9216,7 +9246,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
>  	    cpus_share_cache(recent_used_cpu, target) &&
>  	    choose_idle_cpu(recent_used_cpu, p) &&
>  	    cpumask_test_cpu(recent_used_cpu, p->cpus_ptr) &&
> -	    asym_fits_cpu(task_util, util_min, util_max, recent_used_cpu)) {
> +	    asym_fits_cpu(p, task_util, util_min, util_max, recent_used_cpu)) {
>  
>  		if (!static_branch_unlikely(&sched_cluster_active) ||
>  		    cpus_share_resources(recent_used_cpu, target)) {
> -- 
> 2.56.1
>

 
