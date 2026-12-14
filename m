Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269950;
	b=nK+cbgqZ7hKp16AX74okHTDF1TGi2SPAVIIsi1SuSDsk+yyBiAGTvZeSf6Xtr8n3HanV
	 JzM5rK7AWZSgZciaUeQy6PhLnK+wtPisYP2CoLsUwDVk9xBk+Dfv5R0gkHGOfuK9spGzn
	 Ye9S1L+USV/zAViicoMgVDazqmVkYTagnKt0+66ACDm7LxE0OkrkCQkyoxcsjzvia6yTg
	 XmJbxtcf0d7kXY/TRYixroV80FdnoVvoM9rief1FPOkoZ2JGzRXmtfQx5MYCUsdjAjKG7
	 L4x/y0XSE7E6CwV7Xt6dlZ3q11z0ubB8jjo9CwAoWnEUsT3dYCl9pREAfsrBfNy9+bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269950;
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
	bh=smD22C/+BTDma1eDTRrib/Ym/WcSYD2uIDVmnOq7H/Q=;
	b=3+P9d2CUEdalCfP/PPNqDcvKY3b6xLyDb+rXv2549bdk08xUmkxb5TzJpDa4sEi89/53
	 QpAMfUTcKgAw288aUFBhT0QGxHg+xAqIHZsI8Z6ITEiRnJ5xnhyvP/woNZQaGp7gO4owP
	 oHPt44bPF7XI1mBYyKohlk9M+WD+XW9o7wR0I26kmWGcKfWFcmk9H8nvbwcU8vYF91WlT
	 irCWacZ5X7q2pOOJMvca8z8dzCZsSR7yf5auI9k8699EHvIXhYowdUoGjPBI8q7feAaCt
	 fZDGV9dWm0nT9qJq9PP8/38R14NYUBhuu+YEqu0KDNdQjtgOGYItOcd/Owu7P6VcB/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ZRwwu8/5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA5D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZRwwu8/5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797269949; x=1828805949;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=smD22C/+BTDma1eDTRrib/Ym/WcSYD2uIDVmnOq7H/Q=;
  b=ZRwwu8/5an8KzR3ELyu4HJVpEB3J+HzTcYyPtVcdi0c6i6DVCElUVS6j
   ddnv32eTHyc/bPsg15DrWf/DzLvJ5FXTEmXpOavM63aN3jNriPav66Wnk
   dq9NRMxioevyBlQIhSu+uW7Bd4mSklJH3ouDWoxLPj2yBzWfkcsCBdAGY
   MSeiWhXmvbPQygV9cbqFEAqbnDretsIfM0RbnMM1vmJxkRdqZOVtkgxAc
   au1aWGltCVVr7gtSEEudyjyw/J4w6G5piOu4ZMwAmDYCkeu+B0g1Vys+e
   CoNarJuxB2SBz3SNS7XVC4c5CVDLeEj7RiMhfSvwJ1qkK4EZ28kndoExj
   w==;
X-CSE-ConnectionGUID: mwe45lA9QCaeAUPaE1q07A==
X-CSE-MsgGUID: YxbipjN4QxW5iyW5IjgJpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6423916"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6423916"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 09:39:05 -0800
X-CSE-ConnectionGUID: s29nKtYJT6yb17u7E9MypQ==
X-CSE-MsgGUID: nsji0FB2RKSs/PqyGrcOng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18442514"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 09:39:05 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 09:39:05 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 09:39:05 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.24) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 09:39:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N4i9N6Tq8y6vhm9BfvQd/E6Uy4L+ywX87EaXvzF+3e/wHcTgjCyYi729EX+GULQUfB7nunGWJgb0snyM+nMygXGYd41bszetR1a0Sj82i/orA/89AnB3BsMDsrJULmhNFchpD24UhCxSUBYa1ASvwKRQ3gxOi/9cuje3gkmSzRvi21xJJt4MrNuvsxXXgt+9/DcSWtyIz+p+m8Lr1FNQBPYuQ6Rd6eIDJbSVaehPnuqMHmifbXTaAJ8RcQqLEvIGiIF3BbRlss/a0iunKRLbALfpSn0B6jhbd8tHuRN7vmXbCsj8kyBwiEYwYDwt4pxGxacb+Kx3tcbs02p7mwX7Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=smD22C/+BTDma1eDTRrib/Ym/WcSYD2uIDVmnOq7H/Q=;
 b=fqGkxnJd5IKyHY9QdKROQlTnJTb6fsJgavN7ZE9v11XndkEVqL4i39TikrjQ82D1RhUuB25PcRUg9M5e2OAyODYhSyGGawWCYVUh4b8bPbdazLHaIvfZ0ynRJ0ljoHjrxhLoyQF+H4wVNG1YKpb3IbQ6KAi0Qo5z1AtuYMQ7PR0C8qpdIlJJGzFZCPD2Fk98AbffFwyjmY6O8ub5H0ZaweUJiThg0SjZ3aH5MpbRL5DOhUEEYtDoUm3/nB0J7eS6qP8Pi+uiD2PQ0zlO90cWxvqFG8NC6G7BYRNOCXJ3XW6vehRmbwTbxH9wlcQNpNd4xFhkWb2E+dCjwFVh5+uteA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by DS0PR11MB6400.namprd11.prod.outlook.com (2603:10b6:8:c7::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 14 Dec 2026 17:38:55 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 17:38:55 +0000
Message-ID: <7ea32acd-7610-4f55-8be8-eface9fa7028@intel.com>
Date: Mon, 14 Dec 2026 09:38:53 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
To: Ben Horgan <ben.horgan@arm.com>, Ping Li <leeonion.muyu@gmail.com>,
	<james.morse@arm.com>
CC: <sashal@kernel.org>, <andre.przywara@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<fenghuay@nvidia.com>
References: <20261022062335.758832-1-leeonion.muyu@gmail.com>
 <2f70c83c-b009-4c55-a021-c0a31ef02057@arm.com>
 <d9f19728-ead1-4fb0-bfab-4c775c2c5409@intel.com>
 <1e8be796-6648-4e57-aab3-79f8bb680ad3@arm.com>
 <f9cb20db-41a2-400d-bd41-15a05eadc1e2@intel.com>
 <977141e0-02cb-4be6-a413-aff13e9995cd@arm.com>
 <206ab69f-a1a9-4be8-8d52-b4c5ef1613ff@intel.com>
 <334735e8-6023-4115-8f31-f9965485c378@arm.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <334735e8-6023-4115-8f31-f9965485c378@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4P223CA0015.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:303:80::20) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|DS0PR11MB6400:EE_
X-MS-Office365-Filtering-Correlation-Id: a79999f2-8a6d-4b51-d7fc-08df5a092048
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|10067099003|261022105027099003|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261026140227099003|261009223027099003|261026121527099003|260925022911599003|260925021911599003|11063799006|5023799004|4143699003|260925021311599003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 1Lu7vWo19vI4v4YqK1av/pPsREQBJzOkuqbmorjTAYKwmqCmWC0t4hYFxch+n942Vilu3Bvp1bCtlYGQ61EbhKP6xZdCul5OJMWFs1qyN+2Pysk9kC4dmeoPkiRWFduDb9xo15U9lWoWso8ZQvzBGreSYQU6cC3fJZD0AqFcrXjUciXzbrG46Ykq0ur/+Ay0P7j/gQrYYSfDRftCUM9Fvbfl+lMbuDFu4DDZe19ySf0rttWdrZwLhjjjtoNDuinklv+9ZZGwl8eILC5Ku6ukJpjjhsFZRfhIlmVUmjI5YVo0uek8Mq4rWpf86aNBbkaXjj1n9/WPeIoFLltoYIgkvUk6VV6e7AvN04ZqUz9dfro+FLgLxy8qpQR6bAa0Qa40uHW0p6L10HXLT6KsdMx0Aaec+uueZwtsmRuvDkWYeuSJQgy6uepATPTgpFKVZkw8uQPXXXXlqSew/DtC7Pd4aj755P05gAo9vicTHQJY26RV5eC43ftuZDKfTXOYuHYcejQLUswLZF1JgaR01yVo+6GVkVckpGWxv2E3VWyz3k+lBRQsislEvmltGqfglD1Qdl1Wq+2t5+jjapsiX4/z0ZDWMDIAm2ytuL5C5yK8dwbeLiAcBWBa1Pg1/3ur8Wum
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(10067099003)(261022105027099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026140227099003)(261009223027099003)(261026121527099003)(260925022911599003)(260925021911599003)(11063799006)(5023799004)(4143699003)(260925021311599003)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d2dtSFlkNnJZYjBSOGs4d2VrRVFRYjR6MUJ4TmVvWXpVbVQvQ0R5NlIxSnQ4?=
 =?utf-8?B?YzJ3eEJuaWtDM1lxdTB2b3BhOXlSaWpxRkd2ckt6SmV4YWVWczczbWFIUERT?=
 =?utf-8?B?NjA2WWgyOUhDNm5aWUtXdXNrRHdaSnp1WUtpdjBYNktUK2tPQXd2VWpWM2lP?=
 =?utf-8?B?d2Mwd0FhTUp4dlBNcG44TmRtcWE1eDB3V1NwWmxIdWZPaklPUkUwNFVuaC80?=
 =?utf-8?B?Qkp3cE9MMTNLZjFQdCtHLzkzY1crOWhLQmhqUnBtM25WODFmVERUczVyQTBM?=
 =?utf-8?B?KzZEUGFEZ1VkYzVzTkpySVA5aG9DMGhmNVhFOUlUd3VrdmMwZUN2WkE3VS9U?=
 =?utf-8?B?amdFa3RtZ2VrSCtZdDh5YkU4SjIvbGpuRkNNeWlnV2Jtbm1mcWlhYlNvNVd2?=
 =?utf-8?B?V2R2aXcrR0VBYUp0cGRBeXFhWEhZMVo4RXQxQ0RFeEJVOSt3K2pGV3BCNEZi?=
 =?utf-8?B?NXhLQXBzbEZxMHRBVU1PVnNZVVBYN2FONzdibVE4U3JiYlFhWCt3MlQ4cnNO?=
 =?utf-8?B?RFF6N0sreUFRQW56RnA3Vk01d3RHSFpuZlordmt0eWtCUHhMTEdMNFpkODZx?=
 =?utf-8?B?VXMwV1JmcmJpNk10RW9IeUJJVEpVVEFxM2JnQ3oycVc4WmEveVhreExRRmRR?=
 =?utf-8?B?a2dycVhXU0V5bFg1ZEdPWWVzOFYyTnhsWkpQZXdWVUR6MXhqeUJtMlVkU3JJ?=
 =?utf-8?B?a1hKZHh6WVA5NG54TmpqYXRLSlVYM3NpTGt0Sk5yM0tOYnZhTjZtRTVtdGZK?=
 =?utf-8?B?akN1U1dkMUN6TEZEWnV6eTZ1T091bncrOURvVUVLV1pVSW1CeGEvMXpxdEk2?=
 =?utf-8?B?TjErdmNlU3k4VDFPVnFvZDVWd3Fadk5PZ3dpRitVME9yaThNQkwwVUNVQmNU?=
 =?utf-8?B?YWtVOUR0Si8yN00zWjMvVE1YOU5TSExuUitvZnRuZHBRZWkrT0FqUmRIdXJQ?=
 =?utf-8?B?bG1pc3JUcThtNkoxaXR6MFZGYjR6Ukg4djQxZUZEeWxhb3RnRDI2T0ozOVpH?=
 =?utf-8?B?dG51Ny9SVGhPY0h4NEF5NW0waktuZmN6QWN3WUcrc1BMTmZobVNWeFl6ZTQy?=
 =?utf-8?B?TXpJTGh4NzlRTEc2OVgrRGUwY2lOSC81cGUzVmc3ZHNzTThoU0QvclFVM09u?=
 =?utf-8?B?WVpRNTJXTjJhSFg3Z0lqSW5DYU9yb1dwQ0o2djZNS1pNMlhDcjJYTHRQY1lK?=
 =?utf-8?B?cE9FZk9Mc2hWYmpvSzZhaDMrZVBLRzN4VXZUUlloTkZqaXlxUG1pMEdnOVMr?=
 =?utf-8?B?TzhrblNZR0E3UFN6NmtydXB3TUU3bm9EYVpzZUhaMnM3aGpiak5FaUROeTBa?=
 =?utf-8?B?QjUrU2hWb29yN3lxNWhvM2tTNmluQVIyNm1KL1BScUxPV2J5WHRIQmkxNk9o?=
 =?utf-8?B?UXRMQ2hhWjFyN3FqR3VFeGdEVStJZkJnL3Z0S1I5V3VUYkhsM0pBaVZQUjg3?=
 =?utf-8?B?ckREWjdIQ3BIOGF5U3hhYm1iNnh0VWJUbFIwNXIwNjlHYWgvRmNyWDB4WHYy?=
 =?utf-8?B?SG5sQnAxZTNPbGZZL0ZWSXZrWWl5aDJQWFNLYzRQRldHUS9uRVZMUSs2RjVS?=
 =?utf-8?B?czBvMnN5ZFF5eVp5NVRhSzdFYldBMzdvTjdMZmptRkVnU1JFbnhDZU82MThW?=
 =?utf-8?B?Y2lvdkJCVWxEYW5EQnNZcjF5b0tEcFpLdHNFV0tWTG16allaMU15Rk5ablBW?=
 =?utf-8?B?di9OM3pzdXh3aCtIS0FiWWxxN2RHZXEyL2FWaEJ5QTJIczRLckdTL0RXakpn?=
 =?utf-8?B?L2ZQWEZLSnV6N2dzc2VvUno4RkhXcGsvWUVVSHdvM1ZSb09YU0FQYm9pMVVZ?=
 =?utf-8?B?N3A4K3VXYzA3TjdYcXdLYTZQdUlzdTBGdkFRZE40NXNUVnpQcERqZWhwNjNC?=
 =?utf-8?B?WERYVW5RZ29TbHU5U3lZTUcwOG5pWkFaYjFpeEs3MFgxOU05dXNvbStST3NK?=
 =?utf-8?B?bUFLejlOSUxTL1YvZTdDWktZZ0FJQ1IvbXRLUEs1cDkrOVFuOHVmSEM3WDN0?=
 =?utf-8?B?T3BVL1Y4d3ZZaW55WlRLa3pvQlJnZVBBV29Pdms4cVVzc1Q3Nm9uZUVpYVk3?=
 =?utf-8?B?VUVZUjErZW1NdUtjNUlWaS9qR3ByVmllWlgxL2pRMEpldHlua0g1NkZCRUN2?=
 =?utf-8?B?Z0p4Mno1ZWU4N1Q1RjJhM3p0ZGI4VXYycXhYbnpUU2J1c0xEdDV5UUQremRU?=
 =?utf-8?B?MmpRK0dwYkFTcm42TXNQQmswdnhYSnV3ZUhyeUVLRW5uN0lQZzIzWTRIWUxV?=
 =?utf-8?B?eWptZTNMRUtyVWhWT2VsUzQxM2VibGt3WVhCRVYzUUh4Yk5sUS81U2gxbTR1?=
 =?utf-8?B?dmw1YXZRNDNFdnhqanhMZmE4Mno1L1hpYThnK1lGZVdVWnNyeXMvekpNa09F?=
 =?utf-8?Q?2urAmNDfDQa7AZIs=3D?=
X-Exchange-RoutingPolicyChecked: jnn1TntkINMldoEuICu0y3HI/e7aqaFOwlFR4+0Embu2y73X6gyc4hXg/rB226EY6WmcGchZLIP56Hl5FboKst2kCKxVGIYT6G2gINX88kmP4TUu6g6kxTt7nKr4mcqiGAP/YaQhawXUHB/ghvoAP9XsFWYVyJy1YJ2smUwT5LL2gQKiLRSYnTVRdxrpn2GUBTWEoCPL7R9WrBY6juy44iak7QZPQ2y+5bcbpQtCwQbJx8EThQvuBswhn9FLlT7n1umSQF7Q+Vuw8bVaN3m2KQR0Z8oUZgfjUw06IQNWrI9fYUNIrAR/ZUs3SgK9pJQwGXwXah6K3SYvDsAJ23FK4A==
X-MS-Exchange-CrossTenant-Network-Message-Id: a79999f2-8a6d-4b51-d7fc-08df5a092048
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:38:55.4480
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: szjHTBg1RZuet0+GeN0FjvBKeBbeuB5X9s2FRbC9iSkRVyDSpNlnfUgWQOnSxTyj0Vrxp82U9KcrtNhhvq8r+MHT44GIodrmZ7hjNGYTQHU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6400
X-OriginatorOrg: intel.com

Hi Ben,

On 12/14/26 6:36 AM, Ben Horgan wrote:
> On 09/12/2026 16:34, Reinette Chatre wrote:
>> On 12/9/26 2:24 AM, Ben Horgan wrote:
>>> On 08/12/2026 21:34, Reinette Chatre wrote:
>>>> On 12/8/26 11:17 AM, Ben Horgan wrote:
>>>>> On 08/12/2026 17:45, Reinette Chatre wrote:
>>>>>> On 12/8/26 8:52 AM, Ben Horgan wrote:
>>>>>>> On 22/10/2026 07:23, Ping Li wrote:
>>>>>>>> The mon_sel_lock guard class reports -EBUSY when the lock cannot be
>>>>>>>> taken, but every other failure path of mpam_mon_sel_lock() returns
>>>>>>>> -EIO.
>>>>>>>>
>>>>>>>> Encode the error with ERR_PTR(-EIO) in the guard class, so that
>>>>>>>> ACQUIRE_ERR() reports -EIO as well.
>>>>>>>>
>>>>>>>> Suggested-by: Ben Horgan <ben.horgan@arm.com>
>>>>>>>> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
>>>>>>>
>>>>>>> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1] I've reworded
>>>>>>> the commit message to include a possible user visible effect where resctrl treats unknown errors as
>>>>>>> success on monitor read.
>>>>>>
>>>>>> EBUSY sounds like a temporary failure. rdtgroup_mondata_show() translates EIO as
>>>>>> "Error" that indicates a permanent failure while it translates EINVAL to "Unavailable"
>>>>>> that indicates something that can recover. 
>>>>>
>>>>> The mon_sel_lock can only fail to be taken if the MPAM-Fb interface is being used and the call is in a non-preemptible
>>>>> context. This should never happen in the existing code but the error is returned to be defensive against the callers
>>>>> being changed or a new interface to MPAM being added. There was previously some consideration of using a perf interface
>>>>> which would likely fail the check.
>>>>>
>>>>> Given this do you still think a error other than -EIO should be returned for mon_sel_lock failure? If this is thought of
>>>>> as being called from an invalid context then -EINVAL makes sense but if its thought of as broken code maybe -EIO is ok.
>>>>
>>>> If I read it right this patch modifies the mon_sel_lock guard (ACQUIRE(mon_sel_lock, ...))
>>>> but I do not see how it reaches rdtgroup_mondata_show(). From what I can tell the
>>>> monitor reading code (mpam_msmon_read() -> _msmon_read() -> __ris_msmon_read())
>>>> calls mpam_mon_sel_lock() directly and __ris_msmon_read() sets m->err = -EIO if 
>>>> mpam_mon_sel_lock() fails.
>>>
>>> A human hallucination I'm afraid. The ACQUIRE() is only used in mpam_save_mbwu_state() and mpam_ris_hw_probe_csu_nrdy()
>>> which don't return to resctrl.
>>
>> Only until a series of MPAM consistency changes that switch mpam_mon_sel_lock() within
>> __ris_msmon_read() to the ACQUIRE(). This patch indeed prevents the resctrl filesystem
>> impact side effect that such MPAM change may trip over.
>>
>> ...
>>
>>>>> Is there a reason that resctrl treats unknown error codes on monitor reads the same way as success? Would you consider
>>>>> letting unknown error codes just return 'Error'?
>>>>>
>>>> I am not aware of a specific reason, I suspect the handling is just focused on what
>>>> x86 was known to support at the time this was implemented.
>>>>
>>>> Returning "Error" for an unknown error code sounds fair. That should not make the architecture's
>>>> choice of error code matter less though. The text displayed to user space is the only indication
>>>> of error encountered by the architecture while the syscall returns the resctrl filesystem error.
>>>> The architecture should thus ideally continue to pick an error code that maps to documented 
>>>> meaning that fits best, more can surely be added.
>>>
>>> Understood.
>>>
>>> One other thing is I noticed about errors is that the mon_event_count() discards errors when reading monitor for a
>>> control group which is fine if it's for new counters that are effectively zero, as per the comment. However, if an MPAM
>>> error interrupt or MPAM-Fb transport failure happens during mon_event_count() then the counters returning an error are
>>> unlikely to be effectively zero and the value shown to the user may be lower than the previous value.
>>
>> Stepping back just to ensure we are talking about the same thing ...
>>
>> mon_event_count() returns the event count of one domain belonging to a resource group.
>> For a MON group mon_event_count() returns the current value of the event for all tasks
>> in the MON group. For a CTRL_MON group mon_event_count() returns the sum of the event
>> values for all tasks in the CTRL_MON group _and_ all tasks of all MON groups associated
>> with the CTRL_MON group.
>>
>> When reading the event of a CTRL_MON group without any MON group then only the CTRL_MON's
>> event is read and no error is discarded.
>>
>> When reading the event of a CTRL_MON group with MON group(s) then resctrl returns
>> success if _any_ of the groups return data. In such scenario only the successful reads
>> contribute to the cumulative count though. Are you seeing different behavior?
>>
>> I do not believe resctrl uses a count when resctrl_arch_rmid_read() returns an error.
>> To handle errors resctrl uses the pattern found in __mon_event_count() and 
>> __l3_mon_event_count():
>>
>> 	rr->err = resctrl_arch_rmid_read(rr->r, rr->hdr, closid, rmid
>> 					 rr->evt->evtid, rr->evt->arch_priv,
>> 					 &tval, rr->arch_mon_ctx);
>> 	if (rr->err)
>> 		return rr->err;
>>
>> 	rr->val += tval;
>> 	
>> Above should result in cumulative counts only using the results from successful reads.
> 
> This is all correct.
> 
> Let me try and rephrase and expand.
> 
> If resctrl_arch_rmid_read() fails then the user won't know and may be shown a misleading value.
> Consider a CTRL_MON group with one child MON group. If the the CTRL_MON and the MON group have roughly the same
> occupancy then reading llc_occupancy for the CTRL_MON group will succeed but show a value about half that of what is
> expected with no indication that it is inaccurate. I would contend that in this case it would be better to return
> "Error" to the user rather than a wrong value. For memory bandwidth counters the values could be seen to go backwards.
> 
> If there are cases where the architecture code returns an error on reading counters but the counters are know to be new
> enough that they could be treated as 0 then the architecture code could be changed to just return 0. (I thought this was
> what was going on with RMID_VAL_UNAVAIL but I'm not that sure.)
> 
> Essentially, my query is why does mon_event_count() discard errors when any read succeeds and should this be changed?

mon_event_count() used to return error when any read fails but that was changed in

	064855a69003 ("x86/resctrl: Fix default monitoring groups reporting")

Now that I understand AMD's counters a bit better I think there are a
couple of things going on that the changelog of that fix does not capture.

As written the changelog presents the issue as resctrl behavior without mentioning
how AMD's counter management is involved. I cannot recall if the issue with AMD
counter management, and the subsequent fix with ABMC, was public at that time.
This is important since the issue described in the changelog is not actually possible
with resctrl behavior since resctrl always reads the counters when a new monitor group
is created so if a counter always returns "Unavailable" on first read then that should
be invisible to user space.

The actual issue is now clear to me after the discussions ([1]) around
	7782a6a8dfc0 ("x86,fs/resctrl: Keep mbm_assign_mode in default mode at boot")

The actual problem is that AMD's counters can often return "Unavailable", unrelated to the
first monitor group creation. 

I speculate that for AMD returning success when any counter read returns "Unavailable"
is "ok" since it reflects that the RMID has not been counted. This is not completely accurate
though since it may have been counted for some time, but those counts are lost anyway
by the time the event returns "Unavailable".

Whether we can change this back to resctrl returning an error when any read fails is
not clear to me. The original bug report behind 064855a69003 shows how the issue is
encountered with the default behavior of the pqos utility:

	https://bugzilla.kernel.org/show_bug.cgi?id=213311

This same default pqos behavior is what is behind 7782a6a8dfc0. pqos has issues with supporting
events returning text values. I assume this is because pqos initially targeted Intel hardware
where this is not possible. pqos team is aware of at least the issues described in
7782a6a8dfc0.

How resctrl should return errors to appease pqos is contentious ([1]). Please see the
changelog of 
	7782a6a8dfc0 ("x86,fs/resctrl: Keep mbm_assign_mode in default mode at boot")
for some details about what needs to be considered. You can also consider the pqos
bug 

	https://github.com/intel/intel-cmt-cat/issues/311

created in support of 7782a6a8dfc0.

Reinette

[1] https://lore.kernel.org/all/8cb66e18e32e4087a9712c1e68ee6da614efe244.1784322818.git.babu.moger@amd.com/
