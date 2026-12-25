Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798198544;
	b=sIXBlEvxzMM44NGKC0kwBYZU96KqNgh5F+M1pHGK0L554aTVfuDpL5TQZWIV6R7+04XQ
	 AhuL6YxHs8v1EkO9MT/MSEhn5WA4xe8zcZjKURpFvtdhTFUEyhlq/xC//UAWvyyyNmPMb
	 t1NQJVdtyzT3aXuNWcGUmmsEKNbgSwZkvaK+1k00sfYul6TJWsWQ6ExKXFwmUZcCbSoFi
	 YcrQSXCGVhiziaVUyTmXDdJVCwCHcvwqjdJZlzosNM7WQ+J8TPlgFA7wyYW/aKRAfDG8I
	 0ZG2I+09u316009n8MaeOvBKP8h5EjYLFZtKuNH/huXHdAqkp+/MaNRQGHdqw3/q2KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198544;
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
	bh=Q1grcNrHNH7ZVuZVNOs4c6qgKqvcBILyI7WrkEiE+AM=;
	b=Uru/Hz7AHqi9NZyTdx5QV6gdKZ20Tgmwchfl/jRL9r9WpJwrgZxZ4VkTd3lWSCO8SVm+
	 g/7oKMVcgwjFD4qLvmbc9MHsEgI5Rt/jduXy1uQVx6RELVFnWaQujWlh0fs46APm16+TO
	 vSGunSm/9k0nPjs/stigzrThVwqT7Ett+bpZOGABcBMMbqyWFSMoqCLTzxezLviGckZ0Q
	 XipXPgB4P70BZmSaI97qjH/nrNmX9g7t9FFZD0nQQDRnmHO8NYjS4R+m1nRH4eskJNmnw
	 xtQxCBfwfIezRsXDEuXhZRSzUVuYXD/u9V4dsxw5JaBuiZAL4uVVvtrKQIYr2t4yT/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j5OQENzg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F033606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:35:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F033606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j5OQENzg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798198544; x=1829734544;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Q1grcNrHNH7ZVuZVNOs4c6qgKqvcBILyI7WrkEiE+AM=;
  b=j5OQENzgGNz2bum2pulBW+cSvw8toT7GyYwKyL/GhY3iAMFn7tfGlJTH
   FC9uO+b+MvXrd04UazoI7kM6meFRuGx7skPW6CG376BB394vpkZb+QVD6
   kDKcOGbXaTTwHqidiYJtU6ZFG82QXYOIdp3otRjvptFjLPU/YJu1rGtWY
   LDOZOM4loQiB/9tfpJ8thyKYX2hcs3d7jmkfcfIcJsLVtVnku2Amq2QUu
   puBnczJ4BwWFrtG994CZhgK/530f//eFtb2Jt419g5t/T92fFakhVK1+e
   Y/fMFSfzTFaH4RtzqkmiAgJQw3iJ9TWK4F4mwSK1g19CvW3Y1FtAtz7mt
   Q==;
X-CSE-ConnectionGUID: uFMdcRgCQreq2l5KE3L9Kg==
X-CSE-MsgGUID: h9okM3RMTJ+blZo9yCyImA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="6882267"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="6882267"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 03:35:43 -0800
X-CSE-ConnectionGUID: o0sQhhAMSNalizmM/puyUg==
X-CSE-MsgGUID: j51pLFJQT6+N2nankjEnpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="21442709"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 03:35:43 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 25 Dec 2026 03:35:42 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 25 Dec 2026 03:35:42 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.41) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 25 Dec 2026 03:35:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bw0MvRJY+5ET8nWiFFEiC6sCzPfEulwaraVq9FB8sga3BRDYF0BCtGH1fmGJyfCCyF9lv0fHRh8KIOqORChJTgAqVjKROYMuooXYjelrYAfG0mBEoaefRjSyn03pfq+o9pDQoLEq7txkfYhsINksnEtDYemy26WPOPDay9edkI/mvrkr20UOiNn/Rdm0nMDipuRx0jUtIfvexvKFsRRtDxy0ltdvKEOFzIDh63E9WBn33r/kImeyvGFKacd98BcyzxqB/f1VmUPwZVP8LH7z3YjdjQPprJg60j/MwErYjEGpKK8wAuPmwkO7ME0AoNJEUETTmB1FMpz60HvgaeHJPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q1grcNrHNH7ZVuZVNOs4c6qgKqvcBILyI7WrkEiE+AM=;
 b=uwIjDV4zDzgA2HY6zycrglp8O+YXuJf9B6iK4GVJ36aVc9tiBimtvCJ6wuh4zQyC3A6TSRD4pXJzFs7LCWh4kOyuYdRpapqxSwNYGjvE+mBQbHUnpqOQqI+/hqjcbdXpBf+5uCsPMxyQAiJrQ0n0EqfArIPQy2cWIyYpiVRWGS+LbgCnjuT0bjct79MY6E3VGeMDyQjj4kqg7mZvTFqPfWj0Mb/CfYXtNcZeeXBx6Sxe8wZCzrzm5ctTILvFumDKm+jKcuCJNGgnI7UybcHhJk5U9i/RjfjGRohGo7KPfhY7NKtTmNXJ1+iWhjBNZ3k8gpa+8TV/yvrvUU/DQnY79Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 IA4PR11MB333279.namprd11.prod.outlook.com (2603:10b6:207:14a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 11:35:40 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0755.012; Fri, 25 Dec 2026
 11:35:39 +0000
Date: Fri, 25 Dec 2026 19:24:46 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Luo Gengkun <luogengkun@huaweicloud.com>
CC: <hang.zhengyang1010@gmail.com>, <bsegall@google.com>,
	<dietmar.eggemann@arm.com>, <jemmywong512@gmail.com>, <jhladky@redhat.com>,
	<juri.lelli@redhat.com>, <kprateek.nayak@amd.com>,
	<linux-kernel@vger.kernel.org>, <mgorman@suse.de>, <mingo@redhat.com>,
	<pauld@redhat.com>, <peterz@infradead.org>, <rostedt@goodmis.org>,
	<tim.c.chen@linux.intel.com>, <vincent.guittot@linaro.org>,
	<vschneid@redhat.com>
Subject: Re: [PATCH] sched/cache: Round nr_running_avg away from zero
Message-ID: <ay5Sfn2TSwKYm5dB@chenyu-dev>
References: <34ee7023301c5f1afa10fa0b87b26dbe43057540.1796981894.git.yu.c.chen@intel.com>
 <20261225093928.3548663-1-luogengkun@huaweicloud.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225093928.3548663-1-luogengkun@huaweicloud.com>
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|IA4PR11MB333279:EE_
X-MS-Office365-Filtering-Correlation-Id: 121c0561-c800-4f48-244a-08df627b3397
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|366016|376014|7416014|23010399003|1800799024|4143699003|11063799006|56012099006|261009223027099003|22082099003|18002099003|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: SCAAtnER7VdXW+Gf5gOODYdnLvHcFzC7QkFBpvNLbsWAajMGFkQTjGszoov2l+6XfGl3mbP4FVF5YFRMz6kIRcCa70ISOKBDNNHgshR0GtPdsQ/nc6bHt1x747m8GhVj19Sp3YIENHucX9T97Hj7cf9e1f5H6OaHRevddQaHDY/mwCkObHlQoZz9Dv69FSzuzYAGtjLkRCtM9qUvLn5ejq8GDIubu/U8/U4Q+0mm2yeZKa0JQ25TKCzNQx8yt26KozWpQsjnAtEotXqK2Nsl+gG7I1rYUMBDiMALdaJpnIlnMFLUnoz62aBUxebGEZDsICNep8OqoafrY0amuxurijOSazSRpevbDKrjEQwZnxNzn0JYIIFADuuSvSflfqt2rvrUZvOL7HxC24Dvyqca+bFOHYCA/HA+M53PFU/L0/yaiQ8FBeZdDxq2zi4KLpXt6QcgtQOYnYe6m1+RGIvT7cKKwmngfJbe3KYBnzmIZ/fq6Q6JmZzR4uh11ZYPtdGJuMAWGM359JipcpvP8zGlMjhRsmXms9LQz9fBInToHktGIt42YRQnQItpsIyerPvx8N/08+R0TO1cz/O6FQ0PGEIMruIgEIDbcLEFZCylhe9vQ/HcSOsL3XLknHhDKelW
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(376014)(7416014)(23010399003)(1800799024)(4143699003)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8pfXrXLa8RiRVS8jRpUO4clkepotpvw6vd1n5/dmGqc5AC3linkIlhBTu+6Y?=
 =?us-ascii?Q?HYRF7ekvU2+ecZEySIN+9are8bzhqp/B0rTHXZdO/lZH7A4YUk5dZfqqCIso?=
 =?us-ascii?Q?DgLjHZAdJgLq56B1uzS/ZRfGWbTvZKvGOG1x9AZdSdwekTRq1gl6wte1gL9Q?=
 =?us-ascii?Q?MV6KfQd0F8+7BJFLoDHYnXa+Xs/kJU+NQiCO7SE8uuC6+l8kkE6ToI+iRzPV?=
 =?us-ascii?Q?O2xPzllxgrMiFjBnHVZmX5k6sQ90Tif5qmRazieetP6yMpkRjglAHuO2Yop9?=
 =?us-ascii?Q?eS7DxiOTYq7Eq7337KS2ZGzdCL5InqNdg11ro7gStQDqBoxst1uLTtFsDf0C?=
 =?us-ascii?Q?IVt6dKEsMUVZvnctXeO1riCHPEqleNFVExJmuqA6QW0DgwI6ARdqP1RMSKgc?=
 =?us-ascii?Q?fvOiqOHq8t6szJbo+WsG34ZX0knfYqg8pyNeSYZXeDa1/7feKcsP+D5ZzxHw?=
 =?us-ascii?Q?FTndDYq9cxEDAvOWRgpanubRrNFsEsp0tEhPSgwKrLoURgFvnJF0Ur8fPXPK?=
 =?us-ascii?Q?Ctsi9g0eCtefOoffSnQPczbjr70gZBCb8T/JH/MjrZ0U+ptjKwLboLnkfXBM?=
 =?us-ascii?Q?7wb7SYfd7xt2K+b91QwIIBx9zSbHXvjij2E6nnIwGPOFlE46urlW5xi8QVYV?=
 =?us-ascii?Q?62tyoTG2wGyTJ/RYC+DYuR8BVaGUvakhJXO5G2NBGJ4k8LwTauURrI+jUnzC?=
 =?us-ascii?Q?Kv9DLGYl8+dluCnII6lIpfLfFrqd0D9mAQFg/cka2539+t9hmfcEqaBOneHZ?=
 =?us-ascii?Q?VkVxzXXeIfJkUT2B+s9GcRBOAf0DB2PwyKN70tPPQbopGfbSQjVbRGL0zloK?=
 =?us-ascii?Q?c9zFVnJ3L5W/0u+A7HCDeTOYa/lVskZH6VZHz3qRNMZIB5W4f+7ZN8pewzcC?=
 =?us-ascii?Q?Ca28EdrUj0MZgeXhOs0gEeBKl1x3vvpINiC9NCohXCBzss8Ufs3DcM+N/xNG?=
 =?us-ascii?Q?Q+1QQKmKlP946NYIr2GKKSjE1mkz9vdmessn9BftgcF/QXHuGYLNBMmjWMIR?=
 =?us-ascii?Q?eECKCmhetKtrLGTX8kvwzlGHEGhxjNcx69wGH5NOMmQOHqFfBnhBPIbM8tBk?=
 =?us-ascii?Q?kOGB2q8QTvQhyL84iOVp7CZi2FzU9GOZ8DErxjJLa00nJiQH8irrvWzvm7cZ?=
 =?us-ascii?Q?3LFjDavtf+ZmPJEVRmMairwXDRzxyYuLteXBFtO2PhT1ci9RQC3Q4iaK5ak8?=
 =?us-ascii?Q?jvK8ZJHh7OEevvwfxwxvqQBdtwqUvUp4ZA4DDBMp8138TFB+JGaFLX1LikE/?=
 =?us-ascii?Q?Uie9KR0TyjauUciWBdRE1rh3O5ToouBXQ1nojhUZmfgFu5KxJY2X1l0DP0y1?=
 =?us-ascii?Q?SnhKAJdgCS3V4FJdAyjURMfnQxH2ObQAB55krinTq/nzHm/26XBcdEFpNO+W?=
 =?us-ascii?Q?PApJNVltMH7WPXmgW57jvH8gdRlU7VW/SiD3f2QCPDRj1AJR9Meoac2iUhvM?=
 =?us-ascii?Q?vI6JQKlTCXBKdr+wJUmpRXjaOWrH9ObH3bIthnZVTjm3G/MDuLIVUuhsR/8L?=
 =?us-ascii?Q?mZaalo4r8lRF6pYD5oHcbF6s6mEzKQgd2l1LCkmwX2qdD3nT0S9BBul6V8IZ?=
 =?us-ascii?Q?RP5TIF/sie1tLrn6gaGy+knXtW6ok+3clvuvCoeePax4EpfbsK7a7S/cvbKz?=
 =?us-ascii?Q?IkoztfBPuYKum/0HpD7n817mxg+e9k1RMvcRjUgyNiB1PscxJN++Qky6JlZf?=
 =?us-ascii?Q?L30k/jnuEpjghQCWT0C15IK3sO0Dwc7PDoAzI+p1D2ymkyQ3L8wrrLJAUuA3?=
 =?us-ascii?Q?XZFjjDPTHg=3D=3D?=
X-Exchange-RoutingPolicyChecked: pOp4B+KmZGGbUJyJNMlJ3y2bgx7QQoc+Wumgnb47gEErdLgMWigPTg/fYOHJC+PYoA9E3fuVD5YVqiz/qwxDkcqzZGqPDiTgRHPko1QZqQ3BfHgAnYCctGvkg3QXO0JS7Mk9Q+7gyRt03wDxlmSyOOATF0gTGBAScEXWxfAWz4g5f1Cdv7xzkKTRFDRI9nPPsCIcKu0FzphPhV0pE68COtjvzkwVFV6JUaB9nSYmTgP+hc5wTyvK0xRDrvYdvE+KiXmrsnQz4WoEt0PQeC19ephHKX9RNQTL5EKgxXxLfk2TCQxlcHNiB+qL19YddjEatL48PdZ+e4frs04SgwVcjA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 121c0561-c800-4f48-244a-08df627b3397
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 11:35:39.8350
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rOGcPFWEkaIZap4jS7HP7qtMA4E3E5sNfC+vOagA/lBr0PyEPUHN2j4L5PuY+i/hnZc8P9SAE4hrKFcEcf+FTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB333279
X-OriginatorOrg: intel.com

Hi Gengkun,

On Fri, Dec 25, 2026 at 09:39:28AM +0000, Luo Gengkun wrote:
> update_avg_scale() tracks nr_running_avg as an integer, and
> div64_s64(nr_running - nr_running_avg, divisor) truncates any delta
> smaller than divisor to zero. Once a thread burst pushes nr_running_avg
> over the LLC limit, the average gets stuck and never decays back below
> the threshold, permanently disabling cache-aware scheduling for the group.
> 
> Round the delta away from zero before dividing, the same way
> perf_adjust_period() does after commit 62c0b1061593 ("perf/core: Fix small
> negative period being ignored"). A nonzero delta now always moves the
> average by at least one, so the average properly decays when the group
> shrinks and converges exactly to a steady sample.
> 
> For example, assuming an LLC of 16 logical CPUs (SMT2) and a divisor of
> 4, nr_running_avg behaves as follows:
> 
> 1. Steady load (sample = 10):
>    epoch:   1  2  3  4  5  6  7  8  9 10
>    before:  2  4  5  6  7  7  7  7  7  7  (stuck at 7)
>    after:   3  5  7  8  9 10 10 10 10 10  (converges to 10)
> 
> 2. Load drops from 10 to 4 at epoch 11 (LLC threshold = 6):
>    epoch:  11 12 13 14 15 16 17 18 19 20
>    before:  7  7  7  7  7  7  7  7  7  7  (never recovers)
>    after:   8  7  6  5  4  4  4  4  4  4  (recovers, settles at 4)
> 
> Fixes: deee5e27d5b6 ("sched/cache: Disable cache aware scheduling for processes with high thread counts")
> Signed-off-by: Luo Gengkun <luogengkun@huaweicloud.com>
> ---
> Hi ChenYu, Zhengyang,
> 
> While reviewing this patch, I noticed a remaining edge case with
> nr_running_avg. Even after updating it before exceed_llc_nr(), integer
> truncation in update_avg_scale() can still cause nr_running_avg to get
> stuck above the LLC threshold once a thread burst happens, preventing
> cache-aware scheduling from ever recovering when the load drops.
> 
> Here is a follow-up fix on top of this series to round the delta away
> from zero before dividing. Any feedback is appreciated!
>


The same truncation was discussed under patch 6/6: Jirka saw nr_running_avg stuck at 1 for a
2-thread process on POWER9[1]. I first proposed a symmetric minimum step, which is nearly equivalent
to yours, then made it upward-only because one snapshot that misses a running thread drops the
average from 2 to 1 and lets the process pass the check. Your example shows that the upward-only
version can still get stuck above the limit when the load drops, so we need to handle both cases.
Maybe you can consider that direction and create a new version?

https://lore.kernel.org/lkml/ayZgw5nw2kDLoYW0@chenyu-dev/

thanks,
Chenyu
 
> Thanks,
> Gengkun
> ---
>  kernel/sched/fair.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 44dbc3a02668..cb751f707cb7 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -1984,6 +1984,18 @@ static inline void update_avg_scale(u64 *avg, u64 sample)
>  	 * factor of EWMA in update_avg().
>  	 */
>  	divisor = clamp_t(u32, (factor >> 2), 2, 8);
> +
> +	/*
> +	 * Round away from zero, like perf_adjust_period(). Otherwise,
> +	 * small deltas get truncated to zero, leaving the average stuck
> +	 * above the LLC limit when load drops or unable to reach a steady
> +	 * sample.
> +	 */
> +	if (diff >= 0)
> +		diff += divisor - 1;
> +	else
> +		diff -= divisor - 1;
> +
>  	*avg += div64_s64(diff, divisor);
>  }
>  
> -- 
> 2.34.1
> 
