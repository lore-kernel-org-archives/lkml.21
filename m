Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797605123;
	b=HCqiyz9MIU1mVMy8BUJkYjqr5pM7kcNTbpG4s8JH9ZU+cj713FTmbO7XD+gWA/1wNcI4
	 8cTHmPIbRbztvRkpvtVfmTDXjPmml9tYMCZgj5sMVFxiZ34XoLB1r9eqBA8ZQGZBxGg0z
	 pof/sNxsF6B+r/9unGnDXGFCK45bhIgzmFu2UdSSSQaOxJDQVCMqFSH9/Fi8iA0wTlv9V
	 i0rPzrk5l0/40QH2hxp/K7w7XVXQcbNvZv9nbPigCorkl8V+UU0PMOkyvi8zrrsKvnjL1
	 i8Rc36N3lvECMdgpN9rbr0/2ivJrljzzC5rDWMOaKq9dH9iz0Stq1OK61ig0LMflpJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605123;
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
	bh=IzgP0QTcp+Sie3XTAfNFxeyoJ17YBpbcT7efRzS1s5U=;
	b=B1OJsgfhBDpuqY85NixZZz1o4XQvxIXfpK1FdfFzBlX4G+afqgCwNZQVqxTJlmv9TYUc
	 J2eanKrowWiDz1+q2GJFjmfs9yvV9Bn+bIOH2uH4g8xMfjgtSLhEnvWUwG7SUeMdU3eiQ
	 M85FvDwwSQs5FFXTIoZyzKxxePYIUr2S5WSk0x3myhG9eGNtBF80YWuShbnQcn+8a08Gp
	 sPQQhXAZO0C8d/Fi7i+pbvZRbNhIvvEqILpCPaqEQ4dApfNs/Rtj73U5uYFUIfDLyD6Nt
	 PVKTFn2mL290BJmSTuxy0IYfBdFxN5lxlMzofDOWrJT3qeP/cX3ShayCSJXxBuiHMow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mxlUHUVJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E778606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E778606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mxlUHUVJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797605123; x=1829141123;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=IzgP0QTcp+Sie3XTAfNFxeyoJ17YBpbcT7efRzS1s5U=;
  b=mxlUHUVJmirjOKxFzFNxcil0c9n1zoN3Y1w4zQoxFecONX9u3hDweIFq
   3h+CdAurLIywnVfXeDS7AMAos5KURJM0a6OC4HdZaAT6sysdGlZ9Q1l29
   mQwRb9rAonqxLIWZ//43Dj+55y0I6wI9e7V6kgNB/0ycUtRuFQOQESxcK
   saOqRzTbQY5ywGC0g7fZWvMp8m7nF8E6M72P6c3Muo4flQts13GOqrlYS
   kmDSPf/QbUAxtVw2aOZZuieoPxd1cIB1getyI/tTRXX7GJGyQTKJy6Gkc
   f+RDb5pLGTFhSwzSLCOMAU4PIZ9dlAwB1aRjJxCzPdyH7w3JUI5vVqlZS
   A==;
X-CSE-ConnectionGUID: sRorpZ1ESoi9wiKQE8Vn/w==
X-CSE-MsgGUID: uUVPJew3SASI52gj8kJqoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6686665"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6686665"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:45:10 -0800
X-CSE-ConnectionGUID: hPPnj5UCRzmCksazRJ+bhA==
X-CSE-MsgGUID: /jKk8Oj9SgCVfeK2hfIs0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18160202"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:45:09 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 06:45:08 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 06:45:08 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.46) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 06:45:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CpYagJEY/ZeTz+gbOthTNBcvEqws0hfa4qjeQBrMrqrNEWU/Amd59WB4em3Y+JVu3l4Rx7JrREcmgzxGHgkjGGzwTaaSon8y0CoHW7e+3MZECf4YGoBCGNTDPgJ8k/p9YIOjbMkbo1AXMr/AqFaJOFUxDsGQ1D/5SNhjly9shic0NzhZ3PZaAh3UpRVBwsNe+7KbqzSh+rOUEeHUAdfsm39sDltv4GOFCoRpCZqPV0G7ruGYui7Xzk2Pse/z2dstJmFk7pdClQInIYFrYFlZAk/RUXCSxcrAIYydt60NqhO3SEjMxjVeVW7EjOXJLMib3pSViEYnbYMRmI4FCzn6Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IzgP0QTcp+Sie3XTAfNFxeyoJ17YBpbcT7efRzS1s5U=;
 b=lnjEr+SNb+Xo6sDiV9k0pxZ/VIgu0f7hJBqPZVQnqkD1J8Wd40ie6TIFvSZPxWiTGecd6HpS0cysGUjyzV/OJNHOBffu84ks43/6MY6KXGLZ1TzyNIrujA5OlGHwborfYZlYxxVRD9hy2i7+XdBYB+OzW+qTSFPK2pko4mxmqCT1Rmvf8WE2b8pnP1DmJdaz9e6qYvDoBVSDKUFI0nSWSdRKGWLWDBVdpK6Mo9Ob8ADvoPp537d80+cCjRz99WAgeNm2S66kjCQT8g6bQQLKw13OZUmvxVPcf0KKa57Bciz9Sy0Dq2bXjvnviy3UYz2GSY9wCLgWe5jSP574bugDJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 BN9PR11MB5275.namprd11.prod.outlook.com (2603:10b6:408:134::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 14:45:06 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 14:45:06 +0000
Date: Fri, 18 Dec 2026 22:34:08 +0800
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
Message-ID: <ayVEYKSx7ZYzgVNi@chenyu-dev>
References: <cover.1796981894.git.yu.c.chen@intel.com>
 <81ac6cb001540d7041a471c3820cddbf96cfb4c4.1796981894.git.yu.c.chen@intel.com>
 <CAE4VaGBaBaZeTCfmMvW8Jm+8hAHnsiepJ33eOZ_Z+FQwNys7VQ@mail.gmail.com>
 <69e4ce56920ab98fbc3972c969bbc1f56eb9f0a8.camel@linux.intel.com>
 <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com>
 <CAE4VaGC8Ek3_k+pq1uUnjEOiDnv2SooeW3Cfb+CvNKO+2nezmA@mail.gmail.com>
 <ayKEhIygu79WYH5t@chenyu-dev>
 <e1cd8c93-0831-45ab-ac3b-5ca517f1cb51@linux.ibm.com>
 <ayPS74A51duCV52t@chenyu-dev>
 <CAE4VaGBNw4ZzGGbOv6BXJSRxwqMenh0U4hJWjsbCANJ6E5dMGw@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAE4VaGBNw4ZzGGbOv6BXJSRxwqMenh0U4hJWjsbCANJ6E5dMGw@mail.gmail.com>
X-ClientProxiedBy: KUZPR04CA0022.apcprd04.prod.outlook.com
 (2603:1096:d10:25::14) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|BN9PR11MB5275:EE_
X-MS-Office365-Filtering-Correlation-Id: 175a3607-c27b-46a2-9100-08df5d158185
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|11063799006|4143699003|56012099006|18002099003|22082099003|260925021311599003|260925022911599003|261026140227099003|260925021911599003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8YSzSB8e49TDxipRaQfngZd3Z0fHuB1JOd7ewVUkiu4dI3EUqf9JtVoRX5iKrdje3ysuoDj8RyBD/pDYc3Ku5pXTGz6Rv5TxSsR6xyo/XHxojQKpDjkVOa027nqGE3TK6h0lXMe7m3QuL71uOLaxAgQRaXFMIwjmJgT29PNezNtLYZ8n2grHnWwfGOAyyg8LTNp6/9RJ3YFcVz4b8suvmdp80i/7156Tl/mkxDMVe+UZ3DY8YpOgfu+8mC+IpyrxUUya57CBTlSDJ3SRGzdIvuynBhImznKi3jjuSruVgMRjLCF0AdmfVAkH+5XUg6ktZbag9DSkuP1I8c0zzvQvu1aKSReWQM06YRzAeC7pc4X03tVTYVlVJGa4agwJKAbkx1JocUEJQkuw+3dDmmsonfIbadFKAynhGcK5tE3VE67LqHiqkcQoOXYjst4CMVO6ypKFliRscljI56Aa2hR7x5BBjX6kwypoB6vC1AthsnLuFfjak+wpUDHIuEKf/Kyu1IlBvI/RnnjX1BKIIYITjo+xkeozC7vVs43GIl9DyMddmuRMZhLG0788VD5p4hBvMvVOFusZb96TyD3sWOrM+6BG9VNfxKFPhPi2QtXcyDvYl9c8ffY5G+l/GcIZFJi5
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(260925021311599003)(260925022911599003)(261026140227099003)(260925021911599003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?a8wLs/NHN2ASQQ12p6B6S3XiosCrdLPsv0iiIZQO7KeP+Wh1UZl5AMuC9iYg?=
 =?us-ascii?Q?SbHkPV+v+6z8i0k3umJxcZo+nFPIH6lxW6acF8yNT8ATf8JwMVR6Y1egPv9t?=
 =?us-ascii?Q?NppuZbwQYQ8cRpQfxdFF+5/GN02cvncSiO5qVNBGSWdi1AP8M0tBgiJjijW7?=
 =?us-ascii?Q?wG2lne7RyAAWp5scxsWSU/gKotltObGYMep3cFWXB9zIMhgfMfkVvhFz9vnc?=
 =?us-ascii?Q?qhKsHzC3kwcT75nhw7UAkrKzounjTRPS7OvCYMi9R32OwrV4/r6I8t6iWa2H?=
 =?us-ascii?Q?bBryiXdLQkCqqPGDyS/LT6x2DuWhtK/9KxQYPdSBVf/4RXES5utRNhC6nGx8?=
 =?us-ascii?Q?LNk2PHyZnAuPskdVliyEULe75kQLQUtrddh3SaWmUdK7SWfuT1fPNj6xkMfc?=
 =?us-ascii?Q?ixQnncQRJ94ZJ+fpVJ8OrK/r/UuXFRROlqwofE8b4k+UVmpndnSikdvL0hCi?=
 =?us-ascii?Q?TJMtZmI8uMTNU8FNfZ4PTY4iOniM2jMHbRNVZ30gYF4gWUQnk8cwbu+zkGAA?=
 =?us-ascii?Q?E+sw4pw0EWQVS8Bq65+qScwgWkDbrpX6fqdysEZouQ1YICJsaObaFUGzylW2?=
 =?us-ascii?Q?5QRT4DjHuuQrW86vQx7WOAJLkxgDw5M6hs1AFJ3Y63jGuUPSlqYRyJRPfNud?=
 =?us-ascii?Q?/duvTJiHxADvi2Rc3zuoBmEKEJFL/Xps5t9sEnp4Bx60jTmHVCKqMXdSRjEV?=
 =?us-ascii?Q?fgl7Re30ep1I5qJg15/ARSvAZwr8KZOfRgY+VvtTuNJzMq0GvfKRA13HlhZQ?=
 =?us-ascii?Q?QFX280tL6Ss2ZmkSzfoV7vrhDOMYaobe6pwOAB4Wi+w1k1I1SXp2As+lS8DJ?=
 =?us-ascii?Q?tZRo5fj568idsdRxGprDJmFTTXHTdtUgrly42vDAeBvil7QRSYYTYQWPPoVD?=
 =?us-ascii?Q?iuLY3UW8O0HkTtp1Q+R6vKkmzzsVkrL6vuCkJIk42k3Hf7H9zNJIL4XCw8A8?=
 =?us-ascii?Q?sFlQ+AkN6v3Wozgpc4B+eYTMo1j7SVxqNdz3r2ofQoUtTc8lCgTx6v99niEz?=
 =?us-ascii?Q?5xPBK3W+W45OWAZFBH6xGye4ng57C223XUaWsVJ/q5FpaRVw+vaQALyxglPo?=
 =?us-ascii?Q?1A5qVOQOVy10No+4qOK1m9qz6Dm18HY2hmapOcXXwdET9oOr4hhdYXbxrzHM?=
 =?us-ascii?Q?c9Vie/aPNr5tklvaKU3MghujAxYkGLRu6KVtcgoRTX9iwAejh+Gol0gK44IA?=
 =?us-ascii?Q?8JLdDjyWT1e4j91RTZiVobpvwsJEMbrgI23j58zrzQOnet3gno3yxjN+g+B6?=
 =?us-ascii?Q?nlWgHjuuYdj7BOTCA9yIxB7j9SlPBkstYLpck+E0BclIJl6owVM1kk36gTqN?=
 =?us-ascii?Q?XVpuajNYp/2AHakA8LihQqeDSXJr9/xOHPDCYhU5KxICGXI5JtOmjUFt8TkN?=
 =?us-ascii?Q?X6RpLVZUI2+jTxKfDdUYpmZ9QmzPhmXI+ZHVdUpvgoFZ0CsxjJNQ7qmT2Gda?=
 =?us-ascii?Q?Atk8P0fu4V+loRs/ovRRBlYNR7tjjQF+tsyz7qb4h/8TTfseu2rdgWkGW3FM?=
 =?us-ascii?Q?OkjDtu/grIVBXnlUf5nXHcu23x7pWZeYXDYCbSe4szHFHCNx7eovvEgfm5Lg?=
 =?us-ascii?Q?PxQ7HEoxFBC79n5zifwcRyObxFLPR5lDjEsIgf2rcuuHAL/Sz9N0wWi8bwSQ?=
 =?us-ascii?Q?BbY82ln9uvFwwPTMi1vBt57c9kR6NMiJSVy+LRdMTXpoqAOkksR+4Mb3nQEV?=
 =?us-ascii?Q?krAUGWPfAPllFX9NeLWmt0AqzuquG40sf/Bh++Q9WynfQL/T52cBZhJKejEw?=
 =?us-ascii?Q?kWvIvc9JhQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: WLSNLQL/VzRPGEw5CvIUKK+tJXF9DtXTlhVmEMSP8vcUbIINUW1p5m/qjj+9qUdDDPSOQNzZ/XLnob3EGCCMxzh7J4FJWuHyDitwc+JbCDJ3DKr9InZoFbu9xNP6yKFPaLiiNyY25j4BrUNko2vs8RqdUXZIGF5VNUy9mvnVXxZPxx4MITjjiZGwvhnnJefjr3eu/LEVpVGXBsD44keNXB52xHPOmImV9QFiLsASR1a1g4wljzw7cOFj6OKA4unuWuCg8z0v77QVoTMAboqHzK4zT83jrH9cDrNNaR6H5xGSbUf9EhV5FQS/PNPKcxJbMhXdv4jOesS5kMxy39peGg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 175a3607-c27b-46a2-9100-08df5d158185
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:45:06.0925
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LiPKoBaPTg1l9R1K3lHZTETTy6tjw0BFnYIVLBPlNVPbKngttcmA2zjeXbD8OeP1Qxx8KDjgozKBEdau3ubIBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR11MB5275
X-OriginatorOrg: intel.com

Hi Jirka,

On Fri, Dec 18, 2026 at 04:00:08AM +0100, Jirka Hladky wrote:
> Hi Chen Yu, Shrikanth,
>

[ ... ]
 
> Pinning (CAS off) shows why the trade-off differs from your Xeon:
> 
>   one instance, threads on the two cores of one LLC     2.55M
>   one instance, threads in two LLCs of the same node    2.42M  (-5%)
>   one instance, threads on one core (SMT siblings)      1.76M  (-31%)
>   two instances in one LLC (4 threads on 2 cores)       3.21M
>   two instances in four LLCs                            4.76M
> 
> So on POWER9 co-location gains about 5%, while sharing a core costs
> about 30%. On your box only 18-24% of the pairs shared an LLC with
> CAS off, co-location was worth +182%, and there are no SMT siblings
> to share.
> 
> What we would propose for SMT4 and wider:
> 
> 1. Count cores in the LLC busy threshold. The comment above
>    can_migrate_llc() says 50% avoids saturating SMT2 "and it is also
>    a safe cutoff for other SMT-n platforms". On SMT4 it is not: an
>    8-CPU LLC has two cores, so 50% allows two busy threads per core,
>    the placement that costs about 30% above. exceed_llc_nr() already
>    counts cores, since it scales the thread count by
>    cpu_smt_num_threads. Doing the same in fits_llc_capacity() keeps
>    SMT2 at 50% and gives 25% on SMT4 and 12% on SMT8, for example:
> 
> if (cpu_smt_num_threads == 1)
> aggr_pct = aggr_pct * 3 / 2;
> else
> aggr_pct = aggr_pct * 2 / cpu_smt_num_threads;
> 
>    A per-LLC core count instead of the global cpu_smt_num_threads
>    would also cover hybrid LLCs and runtime SMT changes. On the IC922
>    this equals overaggr_pct=25, which we tried by hand: the core
>    sharing disappears at N=4 and drops at N=8 (-15% -> -5%).
>

Good point. This could be another fix, would you mind if I
add the following patch with your authorship in next version?

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index a8f9602ad64f..426a9475d06d 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -11020,9 +11020,9 @@ static bool fits_llc_capacity(unsigned long util, unsigned long max)
         * threshold to accommodate more tasks.
         */
        if (cpu_smt_num_threads == 1)
-               aggr_pct = (aggr_pct * 3 / 2);
+               return util * 100 * 2 < max * aggr_pct * 3;

-       return util * 100 < max * aggr_pct;
+       return util * 100 * cpu_smt_num_threads < max * aggr_pct * 2;
 }

 
> 2. That alone does not help from N=10 on (N=10 -11%, N=16 -19%):
>    node 0's 20 cores are full, cores stay shared, and node 8 stays
>    empty. It is the LLC preference that holds them there: at N=16
>    the threads stay 32/0 with numa_balancing=0 as well, while with
>    aggr_tolerance=0 (every process refused) they spread like CAS off
>    (20/12, no shared cores, -5%). The matrix in can_migrate_llc()
>    should allow moving out of an over-limit preferred LLC into an
>    idle one, so something else keeps the processes on node 0; we have
>    not traced what. One idea: when the preferred LLC is over the
>    limit and its node has no room left, drop the preference so the
>    generic balancer can spread the process to the other node.
>

This seems to be a trade-off. Jianyong is proposing to encourage NUMA
node aggregation[1], because on their platform the cross-node latency is
the bottleneck and NUMA locality is their first choice.

On the other hand, you mentioned that nr_running_avg remains 1 for a
2-thread sem due to the division by 2, and we lose 1 during each EWMA update.
I think adjusting the step a little bit during each EWMA update would
mitigate the lost-step issue, something like:

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 3047288661f8..a8f9602ad64f 100644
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
+       if (!step && diff)
+               step = diff > 0 ? 1 : -1;
+
+       *avg += step;
 }

Each time we move at least 1 step closer to the latest number of active
threads, if the old value does not equal to the latest number.
So in the powerpc sem case, the nr_running_avg for each stress-ng
sem instance is 2, and it is refused by exceed_llc_nr() and aggregation
will be stopped. What do you think?

[1] https://lore.kernel.org/lkml/20261029022036.4002331-1-wujianyong@hygon.cn/

thanks,
Chenyu
 
> More generally, sem shows that some workloads lose even when every
> gate works as designed. Longer term, a per-workload opt-out (prctl or
> similar) would give users a way to handle such cases.
> 
> Thanks,
> Jirka Hladky
> Red Hat
> 
