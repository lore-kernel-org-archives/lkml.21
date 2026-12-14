Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273979;
	b=GkplTBlIuxm/q7kVeenZePvptt6FZAK8J6hv7OZFQweNYge+9C+raTa2G6cBXsKXvbwF
	 wAfPHUk/lxxG6pBtNnkh3JH+HVEr36NMLWY6mTsGVoSZsJ4LpFGRNAjD52wLEY6FuiGZV
	 9C1h+zibR+BAs85X0UvWzsk+sl63sCi4fdzf1H5ow6d7xTfzVqV3Ypl5Q+ipschhbtY7y
	 b1d/7LXPdJM+Gzoka4JQAMMaMigFa/F+hdjAH+0XNixMGlmVCNz6o27lPxM+ByULADHZs
	 WFd7Z0gzDc/3SkFgiPwCjczhy2TUCfF/oGIjzcJ5Mwly3sc6I6gmhAIbcyWKNXcsYnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273979;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=nmqBW8OMNM5cYszMaNA5Vgcz7+fXTa0U/ZBfpI/rAZo=;
	b=HfeJV7p4mGZTZW+GFdimJlBRWwb5WGLxzdcS27NohncucO8ZY/Abjjxe9ld0AKRGxOqw
	 uWoDD0a8Zk5bRh9vABjFkhuAiTjPIDOxR0ARPP82qXTETk2K/xlb0pyoMVrNR6PGOUdxf
	 9+ohE3Gt/ulXBAxzW18uqeE8S497l1FZ7kozfP4nJWujibij6pcdLAHUJSj10Zb5xQA18
	 6bo5QkunXHmBwq0IgJ+mtdrhGtSwg+JvJ4v7olXkhCDn1va1pWAQEcKjwAzjxKiNJVTjZ
	 L+fhXbE+Vsfa0+bDMlD+BFwztRN5C3hpcZTTL/Phi/R9s/14W9y6NmBzRCiW1hu1Imw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bu0EDgct;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1828606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1828606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bu0EDgct
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797273979; x=1828809979;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=nmqBW8OMNM5cYszMaNA5Vgcz7+fXTa0U/ZBfpI/rAZo=;
  b=Bu0EDgct0+5cLocKSviFYXsOQB7C4X5NAGZgBYKvRyiNiT/fJCfCeIzE
   sJt/Wk9syRcqdHzwgwMbA7V4KBSD3A4YkHMRCNbIVfz8OKwM4RtRTmpJy
   Eevs+jfTOtwNyeWj5dHeMJXdt6sCaLd5XcoZH062h7G+cSL2W7esFNNMc
   XBOZhRP9is4hq1cCeupQgVIpW1JbAf5cE644L6eVRBgdIyYhPnFlalO7h
   ET52DNjmr7rrg05szpJbaXfpYu/+8/I6Wcmgf0PsI2T4uMFmaFkePVpGV
   YPy8pj44IFYdFy0WNAnraLYqpMOed5/zDmSOv5EzTE+3lOLunnHq92CuX
   g==;
X-CSE-ConnectionGUID: UvtvtvpKSgmMPzU/o5ds8A==
X-CSE-MsgGUID: wXhnVDw3S6KQXwfU+6UKCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6259834"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6259834"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:46:18 -0800
X-CSE-ConnectionGUID: ddpnDswrS1uVMoRxntadlA==
X-CSE-MsgGUID: piEIVa/YSv+Y47A8IaHUgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16670757"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:46:18 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 10:46:16 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 10:46:16 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.51) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 10:46:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=htrPCen2+Fqjv2dOGJBDJyYJL9jHLLjmB41+GbM7jaIIPx2izbZCTqWdG0u9bWWXKGkIHdk/DacpQtSvk38ccqrHzUKDLqqGhDzivRJt4SFI6qV5XS727kGTBe+c2ECtprwQ9E0UW3Rq2/pNka717ifdgrtqnaiZzwTCjIpOkW80xcmNzK437bwf0KiketCOYaxARMDo/n+lxTXIZY2Pc23rsxvI/3aJVqDQvaS+zOgRD5PBolHvzCv/rV6T4hH6cJiGfofiu5ngEfoswWhOic/1X6FLC8EaePd1LZmdd8BddJVHJv3CHycc8QIe7Zdw8rDSJj9jK2Kw8cbjVlvskQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nmqBW8OMNM5cYszMaNA5Vgcz7+fXTa0U/ZBfpI/rAZo=;
 b=V0TxLx+YJUwtgvi7HUrnz9KOsfCorljF64N7bIDw7DVpfs7CZU47CN2IfvCP/bxQtHuTv7FiVLJkSaZJKV1yiYImrsVNMbbv7sSC4rDmo090PL6K9MkgoUEq9rLrAXhdu03yVTE7xS5g6dVaQbLte1lJZULzkfNAIxt+Lyo/0onDCl8oc3PB6/7a75MmXiAivUfq+aZ9Iw7WsTbAwDmuekYO3wDlu4PaAYnxhD9GRh0ISlqWTnx1FPzTalOFn/cPJYZeQBa/Zugky6F2c/vq520nH4aF1w54SbUnXr1iDA4pP4yz6PLVpecnK51iBUiLY6xaiSqDZINbjtIVHH3Z9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by PH8PR11MB7118.namprd11.prod.outlook.com (2603:10b6:510:216::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 18:46:11 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 18:46:10 +0000
Message-ID: <9a68ca65-b844-4d1d-b5b1-d856953826e7@intel.com>
Date: Mon, 14 Dec 2026 10:46:08 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
To: Chen Yu <yu.c.chen@intel.com>
CC: Tony Luck <tony.luck@intel.com>, Ben Horgan <ben.horgan@arm.com>, "James
 Morse" <james.morse@arm.com>, Dave Martin <Dave.Martin@arm.com>, Babu Moger
	<babu.moger@amd.com>, Drew Fustini <fustini@kernel.org>, Fenghua Yu
	<fenghuay@nvidia.com>, Jinjie Ruan <ruanjinjie@huawei.com>, Borislav Petkov
	<bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, Peter Newman <peternewman@google.com>,
	"chen.yu@linux.dev x86@kernel.org" <x86@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <awOwIrJLVLJJVWNq@chenyu-dev>
 <c8f156fd-bf29-463b-9b42-fa572ce87c5f@intel.com>
 <awZtxwVxIRx/oyOB@chenyu-dev>
 <89f56594-9088-4b3e-ac7f-0cf911e08731@intel.com>
 <aw66r2eyLGOTHXXF@chenyu-dev>
 <b093f7b6-384a-4d16-9b98-caeb4161d825@intel.com>
 <ax6mOplf4BRS9w4C@chenyu-dev>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <ax6mOplf4BRS9w4C@chenyu-dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0269.namprd04.prod.outlook.com
 (2603:10b6:303:88::34) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|PH8PR11MB7118:EE_
X-MS-Office365-Filtering-Correlation-Id: f0039b4e-099d-4cec-a1b5-08df5a12858d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|261021135927099003|10067099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|6133799003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: Ln7f05MAt11R+a3Bx8n0igQXrMPuLRKNUHop0MHuRlQgqNXx4UNyxhZFBdnqegkBzzHjtLsVjT0K0cOspYvKeifYHnuuz7KAh8tkZmn6LJDOyGe9A2q2jkFNemhnSx35mvK950qRykI8iUwPnZGY84qb/nZT/1GCLy3VDPn3zwQ4GXTXeWClJH4SuKoJkb7oYZmOEYBnqpz5mcfe2DTBxLSUUI87UZDGXAZ6urTJ2TskXxDdnO6pomiUes39U4icSm9rqjln7T6rgoizyNuqDvMQspoB/DCCbx0rnAzmVKqquxPrOjgpbfV22uEwIZB8jPDx22O9632w9eiGuen4Ym6/Ka5XwMgu93D4EoPHDSGpknF/UjCNAr2tYkp/XRim7FkKCXhZS9EKiL9V25GJfOvqTOUwmkD2BUlpSBwUnY1YUZbpkerNLb4mVi3GSQxx/2oEozWKBU7pAx+XS874/xs+dQnQGEvigQMFZudwqa9vh1amTmmG3xzIWHPtsAB9guFMrrR8gUqw//s3VMS3lOjPfTaJCeTS2Mqt76NnNm/5cOnbXyzPIENT5orKJM2yCXltFxvft6VSW3MSY+2OWvtoWqnuc8z2JzJFIbShgER3sMX+NKVhM55S8qDOXg6q
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(261021135927099003)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VUt4RzJjQjBKRXpaaWVYRjRveHNmWmtKbG9UR3ViWkZpek1XUVMwN01zcjRB?=
 =?utf-8?B?WjlZUHMyRDlCK0FEWlNpTWtCYk9zRWZXcGpvcXovUWswZk9aWHZnMzNvaUdl?=
 =?utf-8?B?eFRXRjBsT3RnTmNOeHIvcllMbVMwWDYzaGdaYmRRSE1FUGpVak1IYndxYlVp?=
 =?utf-8?B?b2MyVllIY3FmbzlHUjBOb2NvWEx0eW5NTE9YMEE4VFg2YzdRTVVPMll6cjBp?=
 =?utf-8?B?bms5M3Eza1k2Y29xK1JqMzdlcktDdkhoa1hTMkp4cWpjbXRabHpJRjVTZTRE?=
 =?utf-8?B?ZCtsUjl0QlpOVG1mOEpOWWlXOHozUG1TaHVnRmw2MDB4T2k5WGdFOGhYNVRr?=
 =?utf-8?B?YS8yYXhUNXV6SkVkSzkrZXVTZDYyL1Y4NzkxT1hMQmk3Y3ZJdnN2eDkrT0tT?=
 =?utf-8?B?VmdGU3FwU0lTT0Y4OTdIWEZ4dUNJSnNaaGVwUTc4UlFhR2w3UHZUMmlPWUNw?=
 =?utf-8?B?ZDBRYStVR2RUSURNV2M1ejZBWG9JejM3czJzQWlldGlSN3U4Vko3eEJXQkFB?=
 =?utf-8?B?UEVLeGdOeGZHaUgzSkc5TENaSTlySy9aUnEzc3k1K3h0YnlVakRIL3BYM29I?=
 =?utf-8?B?UldYWUVRb2xUNDNPTGx3STg1Mk5nQkIwYitMeVNEWU4xUDBIajZwRzlubjJl?=
 =?utf-8?B?WjJ4M05JSVVMUytYeUVZWkh0UFVxSWNSSGNtaXUrNk44Yjk3dDdZMW05SVBS?=
 =?utf-8?B?T3MvQ1EyRjh1RU9wdXQ4djN5bnpUTGt3MWxvQkdFK3IrL2NnN3pzOWpLQ05r?=
 =?utf-8?B?UjV6SmdpUFpsSmdybllzeGtTc0d5M1hlZmI1SU5NWmtsYnYxcjh2ZkRYNkJ1?=
 =?utf-8?B?YkJTOTFvc0ZhWXo1Vi9GN2pZZk1mMG9Ea2x0MnRiTkNYejFhaENNVlhjbnIw?=
 =?utf-8?B?YkJWalVLaEtpbmxJcFhxaUViSGZZa3hJOEk2Yk9EWTU4RklvNFF4SmhtU241?=
 =?utf-8?B?QXhFR3ZFbmNvQ1JheC9keEZNVFZCYmFxQ0NqeC9ubXhJV0w4S1AySUJmVWdZ?=
 =?utf-8?B?Ym5IQUJveXhNa2pic3dJamFBU25mZG1JYUNaN00zTzkyTnR2YkZWelQ5TDkr?=
 =?utf-8?B?MWJTT3lIZVZaUkErcUNLSHdOZHBBMEx2bEx2WjNEeEV0UWRBU2FHTmdWZXI5?=
 =?utf-8?B?WjdRZUhPM3p0ZkNURzlGWDV4TnZ5TDRLRGlYOGRweTR3VEVtNU84a090aW8v?=
 =?utf-8?B?QUNmMzFhdHdFRm5kWGdaZnlXTUhUN09LNkFxMmJ6SDkxSytxTlkrM0Q1R1NG?=
 =?utf-8?B?RlJNQ0VMVkxrL3NUUXNYUUpmUVZ1SVlKbys3WGRxSE9FTkxrc0ExOWNnNGhR?=
 =?utf-8?B?ZVY2eUVDb3hYdmZxTUd6ZmxiSkdrRGtxYWRTYmRXSUNDaDI1NGtwZXQwMkVN?=
 =?utf-8?B?clErNDdlOGxHM2ZMeEFiejlrN2Foc0xBL1FzVXQrWmFRYml1NzJXY29mOHhl?=
 =?utf-8?B?Tmd3ZEMvNnQ0YUlxdFI2WVRhT0poV1BlTW8vajBrUWs1S044Q1E5ZHFsb0s5?=
 =?utf-8?B?cXVwQ1dPZWx3UkNIWUpnZ2hPN1hJdnJITGxkeTVIRmtZNDZTd2xWNjB6ZGN5?=
 =?utf-8?B?bHBibi81N01GWG5tRHZPY3Fsd3ppYTJRMjhRUXduNTFBcjU5eGRxd2krTnpV?=
 =?utf-8?B?VTloMWJCMHJjY3hLZkluZWJCTlNQYmZJQnpSUkxGLzEwMzJkNHlNZFQ0aDZX?=
 =?utf-8?B?WUs5TGVqR1l4OW1OUXU5WGg2a2N2SmQwY01yM3kxdFdPbDE4enRXb3dqdmpP?=
 =?utf-8?B?V2ZVQktZQklTbE5jNktzTFBDTUh6VkVGQ094SVNKQ25ZaDZZMmIweitWWGwv?=
 =?utf-8?B?OThzNHp3eGZPUXFCNDJJbWl5UkVhWTJvMGNrNU1ybGJkUS9ydjhNQVJjRExC?=
 =?utf-8?B?RHBtdEdnQmhpQ2FpUTdGWjFlN2lLdTFaUjA3RENJRnIrRU01S2lnQmdHSlVs?=
 =?utf-8?B?a1ZwOUpmQzd0bEhUVVlQeUZ2RU1kV2k5ZEo3VXZXV1FPWUFYRE5iWXZBYzd2?=
 =?utf-8?B?d2EzZTJPKyt6WXI5SERyV3lzZ2N6em40V3g5UTJVRFdUSTNDWDRBWC9rWTRD?=
 =?utf-8?B?ZFZVOWg2eGFvYVczT29pdEhhQTMxdk16bzEvcHZYRng1S3Z4cG9uYkQwbmxy?=
 =?utf-8?B?dFFVMGZTTGFHVmplc1lTN2dLMXdSZE5BeWhiVFJxb1RycHE5RS9YN2U5d1NE?=
 =?utf-8?B?eERlVHQzQ3dtNzloeTRPeUhpemhWbEVMZyt4eVBqNVJ0ZHgvWWJ0NE5vZWdw?=
 =?utf-8?B?WmFXdGZ0YlFKZzVET1BrbnBMd2hhMHh3Y0N0Ny8xL0k2ZE5BVTEzN2JsNWpq?=
 =?utf-8?B?cG5HZ2d5OE1HOU1IM2pmRm8wMFRsellMT0FTU2ExQ3RwcDFoWHZVa2xRWU94?=
 =?utf-8?Q?oGXl0H2XkJO4V6IQ=3D?=
X-Exchange-RoutingPolicyChecked: DDzTf1GuK30WLr4bLovWRFoYoNIFjNBKmcLaulM+qMfxB1UD2kuCQzJBizjCj8G0888Sfa8fxLktU/U7+gzWvyx34+B0EDcjuHshEee8bGAW85aEEO8qPtlfhkLwBaPDkAkZQNq9hG0JIMtHHI317kkbN0Ch+LwlVd0laFuCSN+YKNEnBI+WxBP1CzmdBtgfUxOJ53CER2s7wXdztl+Q0oXpfuRytCRzpl5Sr4yuOwU6iFxU076BrbabOiyrN/ARMjzky7QsyRIcfzNt+1tAbS94wioqp8c9G3/R5gZx/8Q8JIFR6dj0ld0NKxrvUGC6N2DpY15WEUxgP1X5W0VFDA==
X-MS-Exchange-CrossTenant-Network-Message-Id: f0039b4e-099d-4cec-a1b5-08df5a12858d
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:46:10.8368
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Imd37MxejRgOcdakmjVtTl0T3ycV5JIFUQ+2iD8xFV/xrq+mHkTwi2A9hPLZkR/Oc+Nh078mSDLaJFMpUrGy882lhNUe7pznZLDesseM+us=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB7118
X-OriginatorOrg: intel.com

Hi Chenyu,

On 12/13/26 6:05 AM, Chen Yu wrote:
> On Mon, Dec 07, 2026 at 07:43:32PM -0800, Reinette Chatre wrote:
>>> [Open1]:
>>>
>>> If I understand correctly, control_mode determines what the schemata file
>>> displays. I thought that in "legacy" mode, schemata would show only the legacy
>>> controls. In the MPAM case, shouldn't "MB" be the only control displayed in
>>> legacy mode? Why is "MB_L3_MIN" at the same level as the MB control? Did I miss
>>> a discussion about this? I expected to see only:
>>
>> resctrl always intended to make new controls available for use via schemata file as
>> soon as they are supported. Even so, a new control may have an equivalent
>> control that is already supported by resctrl and in this scenario "control_mode" solves
>> the problem of which control is exposed via "schemata" file.
>>
>> MB_L3_MIN does not have an equivalent control already supported by resctrl
>> and can thus always be presented via schemata file.
>>
>> The history behind this can be found starting in message
>>
>> 	https://lore.kernel.org/lkml/aNFliMZTTUiXyZzd@e133380.arm.com/
>>
>> where the term "shadow" is used. For example, quoting that message:
>>
>> 	"multiple different schemata entries that shadow each other (i.e., control
>> 	the same hardware resource)."
>>
>> The original proposal was to use a "#" schema prefix _just_ for the controls
>> that are used to back other controls. You can follow the discussion
>> starting with above message. 
>>
> 
> Thanks for the explanation. Let me check my understanding of the
> two control modes:
> 
> "legacy" does not mean that only legacy controls are shown. A new
> control that does not shadow an existing control, such as MPAM's
> MB_L3_MIN, is shown alongside the legacy MB percentage control in
> legacy modes, and MB_L3_MIN is also shown in native mode.

Right. "legacy" is intended to refer to any controls known to resctrl
before switching to the new info/<resource>/schemata interface. These
are thus just: MB, L2, L3, SMBA. For any of these resources that
currently have controls with the same name as the resource, "legacy"
means that the schemata file contains a control with the same name as
the resource that accepts control values currently supported by
resctrl.

> 
> "native" does not always mean "hardware native" either. On a
> region-aware system in "legacy" mode, MB is programmed through the
> real legacy MSR interface rather than emulated by the MMIO controls.

Not just on region-aware systems, on non-region-aware systems also.
"legacy" represents information about the resctrl filesystem interface.
Specifically, "legacy" indicates to the user what can be expected
from the user interface self, not the underlying hardware interface
that resctrl filesystem abstracts. 

> In that case emulated_by expresses mutual exclusion, not emulation.

This is not clear to me. Could you please elaborate?

> As I understand it, the mode switch makes one decision for each
> shadow group, that is, a legacy control and the controls that shadow
> it (they program the same hardware state, or the hardware can only
> use one of them at a time). The schemata file shows either the
> compatibility control (e.g. MB) or its finer grained controls
> (e.g. MB_L3_MAX, or MB_REGION_{OPT,MIN,MAX}).
> 
> If that is correct, would "compat" and "finegrain" be clearer
> names than "legacy" and "native"? For example:
> 
> # cat /sys/fs/resctrl/info/MB/control_mode
> [compat] finegrain

It is not clear what the benefit of "compat" is when compared
to "legacy". I do not think I understand your point. Is it just
a proposal for alternative text or do you find that "compat"
better represents what this term aims to communicate?

Regarding "finegrain" - this does not match the intention of this
interface. The only thing that resctrl can indicate here is that
the backing control is not the same as the legacy control. The
legacy control may be a proportional control while the backing
control is absolute, both supporting different control values.
There is no requirement that the backing control be finer grained
than the legacy control.

> 
> A dummy control should not be needed if we assume that the definition of
> control_mode is not tied to the current user interface (such as a percentage
> for MBA), but rather to whether we want to show the emulating controls.

control_mode is absolutely tied to the current user interface since its
aim is to not break users of the existing interface.

Reinette
