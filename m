Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797941746;
	b=SQqFQKa9EsMkwAq5QjVpLOp0aAptUzng9jaXnsbsb6H6xgat0rrOZAaYBbfkSokOQ/CJ
	 pw7wtzmhrXMoiw+J3OAcey6WtynKv7WppNCKjYH9zOy9e+ybp6lKu5JRCuJofiFl83KmE
	 Ju+bXJ1YOhMeBG2IPEDQ+BE6/UjFs8Ppm6O7VBBawHfmlVKrXPWAplfB/VpWDmyWaY+sw
	 xP64kvK8dYpi0Kj0hWnRxRHBlaD+2qdmvmj4nCF1L293hwDw/Bop0rO9BawKwvfS2DH1n
	 Bf6j8hN69QEtYJ1GX3Oz0CRNkBRAQaxKt+RUDUn6rmVGwns7FNpRx2wh7pnR21cILVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941746;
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
	bh=cF9XVLamUTqojiKfU+YwXFU6SVV+V2O116V59jUFA0w=;
	b=wvAS0DaF5p2ffsUxRKeElVtmp1Z1RtB/VShkyLaJq1Ifmj7GzDe9Kew0LdPS00EKsIcT
	 xEls6z9n0c6gWeGBmGEdyPeTKlYDpziI20/1Q+S+blvSqcy4mdEnj7/zOAbzWd3OLg7B0
	 v/odqtWt03ZPKKiqMMR2z2bxSyEYNxuP0D+xwbVuwKq1S4TEAiKye6r0MrXKdoT0hyqEs
	 SgV04wJE3j9D4Ifiu5WkPi940gHbHR2BtB4VouIprStge6tqc/DhyPnvzSp2lk7ueJNoI
	 zZRRborSAhdA7VGSpTaJNN25NB0g9tkx30DqBwdtaxiOhZshs18vgF+GIoKjwoF0sRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GbaVa2kn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C76606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GbaVa2kn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797941745; x=1829477745;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=AaHdjdVyVdeZw7dnUN5TiO4v8Czy01psxOmTlRIwLK4=;
  b=GbaVa2knE8du7wl1pW5i3r4fApyldjN5Z4Dxlod49FYjgK5KYoHDSl0R
   1wt4JfpgemUO6Mty+t9FWP55b4rvtrHklFf8klocjKmf58/PpmKF16Nl8
   E3uWQjNiJq8yvnxuWOF80kFu1m3v8nX2Y0T75HgEMetu+Jg2qaK+T0+GR
   UzeY8row2I+bAuq3/28EMlE6AI+KL37bnaW1hR2XvEZioN7mttm7i7ZHO
   jjJM3/9tMzSeeUN/74PRbiL2JJ3QlkFY8yPL8CkDQP5cKcbNtHfuKxDKW
   L6wmrdxOBU9L2OcQtsjmpOc5FTIcrJwsu7bjrPo+CJZJx56GXkhPNd1GS
   Q==;
X-CSE-ConnectionGUID: jQRyJBWORC+X2RCPs3ahbg==
X-CSE-MsgGUID: 4e8LQsefTMKyJKru3U5IWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1802283"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="1802283"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 04:15:44 -0800
X-CSE-ConnectionGUID: 6dcFJx7bSg6GXvsD9roWpQ==
X-CSE-MsgGUID: f+/jKl7ySN+G8EgYIPcB/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18921212"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 04:15:44 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 04:15:42 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 04:15:42 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.66) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 04:15:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IIK0VrVS05PfLcc9y8/46CeOJMkhMbqC7LkdFU3YYiWLLTqVJj5prmv98Rwj38JCcexlvQK24A2nltODUIcNpF0FI3cr1fTbVS8eLCnde+09SUYRG7eMTFa4bPzrcpuqkwh/fTlKyDuEr92Pmx0FCl0bXiiO/dF/jxPUP22aw2JpSDTE5JkW59fYGT44UeB5EWmW0b0B8hzxV015by+moldcc1ueIyj1AuFrBLTThjQlMc/iW8xwyCUbLL4lF2zes+fv/yt08aSNPWgKd6xrJ4jPAgBafMRT/EjKzQSxaGtTDECyzZULnhf5zA9X9vfZ1ROUIgOZGA+SG98VFI6BQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cF9XVLamUTqojiKfU+YwXFU6SVV+V2O116V59jUFA0w=;
 b=BXrIBQmpdXmkzdZ26py3rBdJ3ul6Qi6HLGA18Yg/bq9S2Gqv7gUVkHO4NpNrh/HKUI7UAwKyEFp/lFDzdpXitGiwJkEXESaokBbM1Rg2V9uQWb7BcYW24l0IiZxbf0KLgz71qlmHLqjbmU3SqR5L9H3w/Pskdd7LhclXTvPpygz49MV4jG9Te8hWltmrNBcbDmn7Nskw8RU9qqdWUX5Xmkoe3GUhTu+6y/nQrZSAgN07BCYFVWasilsFOxhzhW1xwuzPdFevkglwJwMIlwOce490zoMxAWW6ZQoNqjkJJ3SPQYJtnrnuUl44WycvxuqH1L6XqpKVM180CVQ5hlfULw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 IA3PR11MB8919.namprd11.prod.outlook.com (2603:10b6:208:576::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:15:34 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 12:15:34 +0000
Date: Tue, 22 Dec 2026 20:04:38 +0800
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
Message-ID: <aypnVpzrHOQdIQ3A@chenyu-dev>
References: <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com>
 <CAE4VaGC8Ek3_k+pq1uUnjEOiDnv2SooeW3Cfb+CvNKO+2nezmA@mail.gmail.com>
 <ayKEhIygu79WYH5t@chenyu-dev>
 <e1cd8c93-0831-45ab-ac3b-5ca517f1cb51@linux.ibm.com>
 <ayPS74A51duCV52t@chenyu-dev>
 <CAE4VaGBNw4ZzGGbOv6BXJSRxwqMenh0U4hJWjsbCANJ6E5dMGw@mail.gmail.com>
 <ayVEYKSx7ZYzgVNi@chenyu-dev>
 <CAE4VaGAW7Lu+gQHCQ4DMDUrPS4kLKeGiYmfWyQ=9HdPbFh2VJQ@mail.gmail.com>
 <ayZgw5nw2kDLoYW0@chenyu-dev>
 <CAE4VaGBb_T+cFEcbYWvsZhK1j8Y=P8X1R4r7i1ExYFh8tk19Tg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAE4VaGBb_T+cFEcbYWvsZhK1j8Y=P8X1R4r7i1ExYFh8tk19Tg@mail.gmail.com>
X-ClientProxiedBy: SG2PR03CA0115.apcprd03.prod.outlook.com
 (2603:1096:4:182::11) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|IA3PR11MB8919:EE_
X-MS-Office365-Filtering-Correlation-Id: 65434774-0bfb-43d4-9312-08df60254739
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|261102123227099003|10067099003|261022105027099003|261028144727099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|6133799003|56012099006|4143699003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: +6dV0BZYvmQbV/xPfR5vZYUJEPVdkvXBsQplkaZRJYHBFJSRG0uqhJzhLCY/bQln8dtvGTUoeMr3Xg5fbZLalyZnkqUyBBpCLvv8Mm5SPFqIZ1KjO0EiTo+yuUTOh+jJv3khiy0gcNZvgpJF/kHlVIbfA7/N30Znb9sYcZMkxbz+2Zk1DAj/iCrl9/LL8dIm0tM46v7UvRBiUB+GLvnsdPMyHeArAt5n/lw5G//HFQulSC4znNAFQSgKKLkLFTsbUoB89X1KDGmULjS73o/WsNYXlzMTrBNtuhVrNXXrBKUQGf980m+VygAs/cyuEs/zVZ7mj5laMMJMnnBp7Mg/CEywvUfbSuU78vnubr2rj1EaXto8FsZfGng84YDu2ZMH1cLPjR0ntoQ1hWLSL7ETNhVsfpYDq0vkXZA4WL6mQlnc23NZ8M0Gj8Bz+qLZc8lTJUz7fDc9MFlqfPp0+zngUM0SkBZktEi3wcEJrauSDTkIsTeqKJRRL2yIV2ZGbkT5lRORjZTn5dzEqjspOT2YlG5jSNxset5u5+0TmDFuUjjWjthC+lAQ7daRIi9FCEXmnmleQsa/Ke1wmucB4VxN93u9kAK76lSiibnFEBoL5x/QF9RxHZAPhZWAOoDhexaY
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(261102123227099003)(10067099003)(261022105027099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dW1xMmwzYVQxa1JFQjVqV2trcmdKNXFoZm5RQkR3cXFVMGRySmpsU3JuR25n?=
 =?utf-8?B?QWNvZGp2T1ZaM0F2bmlsdWd3dmVkYmlzeEh0NHRUNFpIaU9raFBUZytOek53?=
 =?utf-8?B?Y1hmR05YYVlMSllmV3hqaEp5blp3K0xwU3lrWkFLV2thMEJvREExanc3Q2Qw?=
 =?utf-8?B?ZHRJNmNpbG9uZWl0clc1VXA5OTF2VjRzejJNNmlITTRuaWlhTnF6YW5nUjhH?=
 =?utf-8?B?OXprdmFBakw3N3FaVHdqemRWcXZGcnEzWEdqeE0wWnVyRFVWVlQ3MkJjYytB?=
 =?utf-8?B?SzdPS3JXWHJ0dXY1YnRlNFpJWGhpUEMzMXhFbzd0T2VFR1VTbk9CYit2bmty?=
 =?utf-8?B?SHg2QTloWUo3Zk1YRkkvLzV2MGFrUDMxNm0xTTVVcUdhTGFkNHI1dzY1Skpj?=
 =?utf-8?B?RENNWGRaRFd5WnMvTlJBUXd1dituaUJRc0NOKzl1dWk3cTFKck4yUWFwaFRk?=
 =?utf-8?B?cWw1WmVBZ2t5aExIZDh2NGk2UC9kTTFtSkNqL2NxMXBkR2tYZHY2dDVxU1NY?=
 =?utf-8?B?UlhiamMyZVhQcENRL29KejhaaHJvMkV0WVhiRUZXZDBJdXpBYTdGM2N1VXZQ?=
 =?utf-8?B?cGtvTmlqWjkwdmxBTmswNTErYzRtS0NwQTh6SkNWa0pmZnBLd2FpUitvc0ty?=
 =?utf-8?B?NHJ5bWFFeHhJOWxpL0laVkZaZTFaQ3UreWVIUnFXTm1jSzhSNnpWQlV1YnBB?=
 =?utf-8?B?Q0xXT2ZzNHBlbmJoT3ZBb2w2VjdrZDNZT05hOWg1b0JPbjUvUy8vNFNPbTRh?=
 =?utf-8?B?c2FKMXJaODZjcEhRdklWMkl4d21rOUlQOVdjdzN3Zk5jT1BTbS90Ny85SXIv?=
 =?utf-8?B?VjJZQ0dUdEdEQytRNXF1dmM5MkFBNCtMdFdGMHJQOGhteFBkdXVJMlBadGFu?=
 =?utf-8?B?Rm9jTDlMWTdxczlDbVROMTRzT2pKbUpBMHhRN2E1VldjLzVRdUNaMjZQUHo0?=
 =?utf-8?B?NnMwWmdFLytBdCtrTS9PeHYySENQTmNVTnlFNUU0UGxqTHRGM0dQNWplcGJp?=
 =?utf-8?B?OEs5UGRiNDE2WDhRMnB0UWhhYXpKeWRiYWNwNVZETmFZeHpWek4yZU1vMHRW?=
 =?utf-8?B?amlFNTFkZk1BaG5DQzdHY0M1N3ZOV1Y0QmV5bTdwbHhGcUZHbzdqYmFPOVAr?=
 =?utf-8?B?NHl1Z2F3YWN1N2UxNldLUGY2Tk10NGxTWWlZcnVvelNwRlo5UllPdm5rN01x?=
 =?utf-8?B?L0RBYlFVd2JuVDdEQTBZRVFMOEsrMWg2N0VWSDZIL21yZFVSVitIRDE5V3dm?=
 =?utf-8?B?YTZVNlh5Nm1YMnN2d0xwRjZpdnI0QmJJZGUwUFhrMzdPQXV3d2cyWTBaUXpU?=
 =?utf-8?B?YkU5QjBmQ3VvYm41SU1vL1lHWmwwOUZ5cmNlTkVqa2p2R3ExS2RhQnE4a0Nm?=
 =?utf-8?B?aHhweXVUYWVnWlJ2d1RiUkVYOE1xNG5NQ09JSkVzZENmUTdKYjk3cHdsODNs?=
 =?utf-8?B?dnRhQU9OdzhMMFBxYTczbFlyeU5MZHdwWUIzMDBMcnpQbXNDVy8zKzFxUXE4?=
 =?utf-8?B?MEZjNUVMaGpHY3BWOEV4U0h5YTFPL3ZTVmgwSHphaDdqVmtsYnpIbHh4NDdR?=
 =?utf-8?B?TUxBTE5jbGdtV1lvZ2Z2WllXYzFQWTFhZENOMHBKbHFCZDVmVCtUc3AxdGpQ?=
 =?utf-8?B?UExQN0dWZExHYlJmTmluNEVyYlBYcFRRUE8xamVDUlh4VVNjTi9PejJibXE0?=
 =?utf-8?B?bE5KYVRqbGMvZi9wald0Y0lKbFJkcDBvbFBwcjJlVEtycHZCTXRodmRvV0Er?=
 =?utf-8?B?MzVVQ1U0S29QSDZleWJBdWFpR0JaaG0zNDgvOTBXRlNTT1grdTQ4NnViNnZC?=
 =?utf-8?B?OWYwTXZHdlhBMDcvV2xCbm83cm14MjRlamhTaXlmcTFZK2VOcjZDa3lUN0xh?=
 =?utf-8?B?TUN1cnFyOG9saDhZcm9iMTMxdUQ1QzB6R3Jrb2FiTFFNV2dnb0UrcGdod1V6?=
 =?utf-8?B?MTNYWUl2S1NVZkozMmczcjZnMDhJQWVoNnM4a0FFRUVIbktpckZyYW0yaDZ0?=
 =?utf-8?B?Z3JNNTVWUE0xNWZ5Rm1rTlBKUmxaUVhiSmlTN1NHSG93akZyNkllNFRvWVJP?=
 =?utf-8?B?c1YwN1ZvNEllNksxZUdTZUR3YTZUY0ZYeFd1aThjdkZjRjl1VytMZVdhVXBS?=
 =?utf-8?B?WVRzK3J4VTJjT0hpZzNwUFpObkVJMUpKdGV2RUNSVHhFK3RuRzBoYjZVQWNz?=
 =?utf-8?B?UUNLQkphMEtqSVZtOXMyNFgyTjRFbjR4aElSL0NxcHlXanNRNzl2dllkRTFv?=
 =?utf-8?B?RncxdEpoNktrOHNsajhPQ0NHVDNGYVQ3czdscFZSaVRWa2VEdjkxenFCRW16?=
 =?utf-8?B?Q1FzbU9lcnltSUhWMVpMM0NXcHFGaFFzM0t0NDRCS1BPaGplNW1RUT09?=
X-Exchange-RoutingPolicyChecked: EF4CDkF2wlcDjUxE+oJAmbauN0qxKEe9q1Xkq0qCvffsRW65O59MeG+h50hpj1aNdRFq1s+bfN+HD3bPJmVkgvrXHj+rWGhu0HX2Z+AXSaeQIedyhSdu+iMCSXeIw/VJJwH0z84i6HeMO5JCYFpF+MSDyUa2WcRBQbG88bdf6RvtqcG5LpdxmBlKE6sfkt0jvk4cKBHzw+eFePozlMtFARmSUBVuxkaXTSMlDcLqcpXhZc5q0g1Qh77ncdFSw54EKOyKgKWCV4E9el4V/aXnjXuOvwBJm9VCJAN4M2MJjnoDNKaA1Etlvfq5XYlLv6TrwPT+REfPA3l3tV238oO8xQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 65434774-0bfb-43d4-9312-08df60254739
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:15:33.9135
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Am6a8+5d6T1tOYMkrgByoqzShngruCbv5sNzcGyD07WTwUopFn0N14NRdxYIFG2UakqapxKVN1HTBs4OME5fsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB8919
X-OriginatorOrg: intel.com

Hi Jirka,

On Mon, Dec 21, 2026 at 04:33:52PM +0100, Jirka Hladky wrote:
> Hi Chen Yu,
> 
> Thanks for the quick follow-up. The short version first:
> 
>   - Your Dec 18 changes (the SMT-scaled busy threshold and the
>     nr_running_avg step) are the big win: stress-ng sem on POWER9 went
>     from up to -24% to about -5% for up to 20 instances.
>   - Your asymmetric step is the right design: once the processes run,
>     the average never drops to 1 and no process gets a stray preferred
>     LLC.
>   - The remaining ~5% is not aggregation but the cost of
>     account_mm_sched() on every update_curr().
>   - N=40 still loses 15%, from a startup window that neither version
>     can see; your visited_cpus idea should close it.
>

Got it, thanks for the testing and detailed analysis.
 
> Details below.
> 
> On Sat, Dec 19, 2026 at 11:58 AM Chen Yu <yu.c.chen@intel.com> wrote:
> > I suppose this is the expected behavior or trade-off that, for a system
> > where each LLC has only 2 Cores, the bar to do task aggregation is relatively
> > high to avoid resource contention. Not sure if other powerpc has LLCs that
> > occupies more than 2 LLCs.
> 
> Agreed, and our numbers support it: on this machine co-locating the
> two threads of a sem instance gains about 5%, while two busy threads
> on one SMT4 core lose about 30%. As for other POWER systems: per
> Srikar in the "Make LLC id continuous" thread [1], POWER7, POWER8,
> POWER10 and POWER11 take the L2 as the LLC, and that L2 belongs to a
> single core (an SMT4 core on POWER10 and POWER11); the arch_llc_mask()
> you proposed there encodes the same split. So POWER9, with its core
> pair, has the largest LLC. Elsewhere the LLC is one core, where the
> thread check refuses practically every multi-threaded process anyway,
> as Shrikanth worked out earlier in this thread.
> 
> > Good point. I would prefer to bias nr_running_avg toward the increasing
> > direction rather than the decreasing direction. And yes, we can even use
> > cpumask_weight(grp->visited_cpus) to estimate the active threads after
> > "sched/cache: Reduce the overhead of task_cache_work" has landed.
> 
> We tested your asymmetric step on the IC922 (same RHEL 9 backport as
> before, symmetric step replaced by yours), and on top of it also
> seeding the average with the first sample (with your step the average
> never returns to 0, so 0 marks a fresh group). stress-ng sem, CAS on
> vs off, median of 3 runs; differences of a point or two are run-to-run
> noise:
> 
>    N  threads  before  Dec 18  asymmetric  +seeding
>    4      8      +2%     -3%       -5%        -3%
>    8     16     -15%     -6%       -4%        -1%
>   10     20      -8%     -4%       -6%        -5%
>   16     32     -20%     -5%       -6%        -4%
>   20     40     -24%     -5%       -6%        -7%
>   40     80     -20%    -14%      -15%       -15%
> 
> ("before" has neither of your Dec 18 changes, "Dec 18" has both, with
> the symmetric step.) NAS MG class C stays neutral in all versions.
> 
> What the asymmetric step changes is the mechanism: from about two
> seconds after start, nr_running_avg is 2 in every task_cache_work()
> sample, where the Dec 18 step dropped to 1 in 4-13% of them, and in a
> 12-second trace at N=40 no sem process had a preferred LLC. The result
> no longer depends on what a snapshot happens to catch, even though on
> this machine those snapshots did not cost throughput. The seeding adds
> placement on top: up to N=20 it matches CAS off (N=16: 19/13 threads
> on node0/node8, CAS off 18/14, asymmetric step alone 26/6). Seeding
> does not change throughput or the N=40 case below, so I would not
> push for it, but here it is in case you want to try it; it replaces
> the plain update_avg_scale() call in task_cache_work():
> 
>         if (!grp->nr_running_avg && nr_running)
>                 grp->nr_running_avg = nr_running;
>         else
>                 update_avg_scale(&grp->nr_running_avg, nr_running);
>

OK, this seed would trend nr_running_avg upward, in the beginning,
let's revist this after the major issue been addressed.
 
> The remaining ~5% up to N=20 is the same with aggr_tolerance=0, where
> every process is refused, so it is not aggregation. A profile shows
> what it is: sem calls sched_yield() after nearly every operation
> (about 25 million calls per second across the machine at N=16), and
> each call goes through update_curr() and account_mm_sched(), which
> takes rq->cpu_epoch_lock. With CAS on, account_mm_sched() takes 1.1%
> of all cycles and acquiring cpu_epoch_lock from it another 2.6%; with
> CAS off neither shows up and nothing else grows. So every task in a
> process with a cache group pays this on each runtime update, whether
> it is ever aggregated or not. Batching the accounting, for example to
> the tick, or avoiding the lock on the local path would probably
> recover most of it.
>

Ah, thanks for the profiling, I think we can avoid the lock on the local
path. account_mm_sched() is already serialized by the rq lock, so cpu_epoch_lock
is only needed because fraction_mm_sched() also advances the epoch and decays the
runtime of a remote CPU. If fraction_mm_sched() becomes a pure reader, which takes
a snapshot under a seqcount and calculates the decay and the occupancy in local
variables, the cpu_epoch_lock can be removed IMO. As the overhead is around 5% in
this case, let's do this as an incremental optimization after the main issues are
fixed.
 
> N=40 is a startup effect. For 24 of the 40 processes the first update
> finds only one of the two sem threads on a CPU, although both exist by
> then, so the average starts at 1 and those 24 get a preferred LLC for
> the first second or two. That is enough to slow the initial spread:
> started on node 0, about 10 threads leave that node between 4 and 15
> seconds with CAS off, about 6 with CAS on. Neither the asymmetric step
> (the average starts low rather than falling) nor the seeding (the
> first sample really is 1) can catch this. A visited_cpus based count
> should, since both threads run at some point during the epoch.
>

For N=40, I tried on a KVM guest to check the task placement

1. Boot a guest with SMT4, 2 cores per LLC, 10 LLCs per node, 2 nodes,
   and pin each vCPU to host CPU

   -enable-kvm -cpu host,l3-cache=on,host-cache-info=off
   -smp 160,sockets=2,dies=10,cores=2,threads=4
   -numa node,nodeid=0,cpus=0-79,memdev=m0
   -numa node,nodeid=1,cpus=80-159,memdev=m1
   -numa dist,src=0,dst=1,val=40

2. The guest kernel: sched/core + this series + the SMT-scaled busy
   threshold + the asymmetric step.

3. Start "stress-ng --sem 40" on node 0, then reset its affinity to all
   CPUs.

4. Sample the CPU of each sem thread every 200ms, and trace nr_running
   and nr_running_avg in task_cache_work().

At N=40 almost all the processes are refused within 10-40ms after their
first scan, the placement after 12 seconds is similar with CAS on and off.
Does your kernel have 953f9fc86e54 ("sched/cache: Reduce the overhead of task_cache_work by
only scan the visisted cpus")? Or maybe we can have a try on
cpumask_weight(visited_cpus) to get accurate active threads.

thanks,
Chenyu

 
> > As for keeping the previous preferred LLC, once nr_running_avg is
> > handled properly, the sem processes are rejected and do not reach the
> > LLC selection, so it should not matter for this regression.
> 
> Agreed up to N=20. At N=40 the processes above reach it once at
> startup, but with a visited_cpus based count they probably would not,
> so I would leave the tie-break as it is.
> 
> [1] https://lore.kernel.org/all/ahUogeqIq5km7JSr@linux.ibm.com/
> 
> Thanks,
> Jirka
> 
