Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796328314;
	b=cQ2IypxDYrkzER5INjvOaW2y2uYKPGREcnwzzZe/iC/Cq57ZCV1cQk9MHyZGpoqvABc4
	 ivdT8IDH2tq4AaLRBjSVa74EcxEeJsK2Z9a1P9e9qu/w66Y4YSLFUX6H9Kfba+bWTI6ez
	 +PAj4Tf6fCLHfxcfXSHJOLJr5Bh7LYQTwFgubYfGYXtYF6bdC1L/F6JFaoQwbuMg0h8LQ
	 SO2RDuVH+BgybwJIH35+xGhDZ2tn3/B/xtFim8jQA0fXa9qM8b5o+Emt/ZjzWP9iyRyos
	 th5otgDlUmWd1HP6tvuMe6XpoLPlHNLwA8VIJisZnUTvTd/ZXpAlCFGEho4syRhp7Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328314;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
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
	bh=3u1WkhNNR/3klK92zupmEaV0q77Fk0KYYGxBPHQl1J8=;
	b=B4YfKEteFbNFn8ljGrJkwb74b9HXcRfG+oE18C8O0QzexyA2yoUf5zQG/P6RLFsc1Wii
	 4cHEkg665vb3VMj+UK8Qm+NT8Rd6icxkr3fXetZ3DlyntdzunCpG8JWb4+1fTH/NiYh76
	 l+K9Bkg92exmyC3kButa20ZyPtVUVAj0E2O8wOhvVYT5o5qjcA0v0rdvBpYuF3sUOP9q7
	 gqDbVWWlRaHxE98/V5e1Zn4VED7k5rbdLXJsRlj923vX+OzKCjz+Ino2+hCfwuyNXyKtl
	 abDuV40rbvtTXHmLbzWV2CtuhC1sohFB9pqjU1jeVRKjNzmfyxC4nl8j6n56vqzdWNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fs+ICPnd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0914A606A322;
	Thu,  3 Dec 2026 20:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0914A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fs+ICPnd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796328314; x=1827864314;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=3u1WkhNNR/3klK92zupmEaV0q77Fk0KYYGxBPHQl1J8=;
  b=fs+ICPnd+tPEgglgBuR040iS03w1+42LhgbH9eJaRd/o6ix3cDj81l6R
   sCdi83eGqhpUlkpH9T/CEfav8vKzzYb5F6r6P1i+lt7WRR3I4BKDCC0Di
   KmhYC+12bU8if9zdId9JR83t7kfAI2+MmsS+4mpWiwO99lus4N26uDfEj
   Rdbxu0QaOCTg+OWNXjfEb9AfwM3f3RpENTQnWeDXmmClHN46cfN35uHXG
   kqk973y9t0q9CrDKxjL3NHYliXMpk7TXbVgBpckDPW5UcSKUWBoZOTP5L
   0lv6ppVoVHv10tCbQHtBRYXzO3WBe7QoZjJYjafnKNm6So1qkFzBh+vZg
   Q==;
X-CSE-ConnectionGUID: Vn2OTU1KTeyBDHTQvRyx3w==
X-CSE-MsgGUID: Ds+95hkFTr2zRBz4uWKq8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5406610"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5406610"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:05:13 -0800
X-CSE-ConnectionGUID: 1HqfH7irQ1+vLsO+L5sUag==
X-CSE-MsgGUID: osI/I0ATSdqqQmGp9Wuk4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13722983"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:05:12 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:05:12 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:05:12 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.9) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:05:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Efnx/HkFsfT/aS0E8dnPwyQ8QH9d2GGlYcBynekCvgokm47hPbsRQ3AfrJG3mIjP471sQKMiLfVzXj/TtUSATO2aqWMqrvZvLwzYxemUl46itdUCFcbHA2BoktK2nTE2bvXrC3OvgR2pgKvRezd0xOn4bTiQQHKlPiwci059HJC/FQo3eNTM7oRsZUw3IfGIVq0/mO/9/BYh5Fr+UJmJEGNlSd4F2CdDxOGdov/fnp0GgobqjpZMPbKovOKwaUQaJX46/UWxUXyVwqnj1qMXRzMGPIV18FhAlpF1hLQakU1nhaLyDfiEYfz1tDs9ucPNEjagbAducO7pPCAMPVNtQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3u1WkhNNR/3klK92zupmEaV0q77Fk0KYYGxBPHQl1J8=;
 b=n4zLis9MvBli32aGCTbZq3KDWJ+dU/GEDgBfB3jsVGK0LnypLZGfWQt7X4Y99qCxZtKPqn+NkxO3QLBBB07Tt/vKytP23p/XfkzL70v9D+zD+Pa53gfdiyPOMPPEwkbigwf85A8EAUIQf7rtUW0abV4SqJWFMwetmS2Vjp15QiMQfRG/HNH7BWl4yJiLpVcVV9K5V31hly+DxLU4XvcKu9RLBqNV6UBuzV3BOP6WKd/x9xx2uenRRDWcSmsj8b3FddF5IM19kbGIezqyD5/WCMqXDjMCzCIalhiBhX/G2fe+a3B/0orhDqOHCSw2z6dyjcS0im5EbC+1SSvP0EhuzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by SA7PR11MB9541.namprd11.prod.outlook.com (2603:10b6:806:4cf::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 20:05:09 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 20:05:09 +0000
Message-ID: <c862ea1c-3e22-424d-830d-0778f078a9b6@intel.com>
Date: Thu, 3 Dec 2026 12:05:07 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 0/6] fs/resctrl: Fix some resctl bugs related to mpam
To: Jinjie Ruan <ruanjinjie@huawei.com>, <tony.luck@intel.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<bp@alien8.de>, <tan.shaopeng@fujitsu.com>, <fenghuay@nvidia.com>,
	<will@kernel.org>, <gshan@redhat.com>, <jic23@kernel.org>,
	<ben.horgan@arm.com>, <zengheng4@huawei.com>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <20261126095038.2276975-1-ruanjinjie@huawei.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <20261126095038.2276975-1-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0193.namprd05.prod.outlook.com
 (2603:10b6:a03:330::18) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|SA7PR11MB9541:EE_
X-MS-Office365-Filtering-Correlation-Id: 37acf1ed-4963-4c0b-1650-08df5178bb77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|23010399003|376014|366016|1800799024|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|10067099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: L0F/ihdPa5+2FfADZNEWjSfwHogDMZZr7UDX1kVvZ3RGebA71qRlYDGepuckFqGvcZvP6heq5hOBq29uRutoKy+HWtg1M30QXCm6eEyf8tC70dveo7hwMqDgVAU3U8wQphTvyRodB4STLy0/BKYi/UTD744glZFWgCmFcrf0iiPnaTC3oVjSoAeKKuu8l4x1GBdEu7blpaG78H6AYcnTQ95+FXwae6Imx23qrMsougm2rVnD2CHs62FE9zQaS1cBanTx8v+EO6KtCdgECU6iYl4QlYpd7IQbqSvhXREou2FWY0dFiW8W+7yeVunzbN47uruTVfyVWNKJ3NZJfQXpBpVMAucW/4H0soAV9U6ODABekbBV+C2iVWkJs9j1sVwTmCV5m9ZBVfFmQhdNAGIrkdWJ1RtY+6rMWc5bfO638hij63Iph0WCCVf7dx3ztJRnsdl2cTnayo4dEJ+vwoo2s1mm3WzBt1tJ81/eA1cPdwfYs84nWeC+ZLdLzSs73IgNtfUesOtl9bqd65KrogiGIbH/mw1mjbb9BahMD9y3dCjY6kpGPfod0nLiAKN9EgFXiRY+GH/KCrscXH0k32fbHx22cX4TZ/+KGc7A4e0OuX58xmmHQE2WQ2VcfDpZYfc5GRF4Phq6VsR3Ea9dyRZmsqlnW2ZYKpWuSlZr2oAyVrM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(366016)(1800799024)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U0FzVitEOE1GcGZ6MEdSbFJKd25ONVIyZHhxeGFqRnN1QVFLT3dQaHVsUjZT?=
 =?utf-8?B?WllBTGtRSkVVMU8vOWxMd3R4ZmJBcEVqeW5sTDRES21LajVHRTI3Q01yVGxQ?=
 =?utf-8?B?VS9qRVRQbXpERDFyUXhkTmZEMjV3R2FsVnJvUFR0RTBKL3Fud0syVFZ5RjlJ?=
 =?utf-8?B?UWhDc0w4eGRZV2RPcDV2UC9RR21iSlRrQ2FMbloxcXhZcmZWcnJ4TGNDejNI?=
 =?utf-8?B?ZWpYaFNGTFB2L3lYY1A4cXFFaVAwWkdkdGZHdjM0S3dzeXdraWVYZCtUNEFF?=
 =?utf-8?B?TURBNEc2cmJTZ0oycXFWUDRaNERHRG9rWUpYWTN4dWxxSWZTRkxMRHM5M2FJ?=
 =?utf-8?B?NG5ERmVTaFVsS1d2NUY1emcrTU9QU2w3NXlSTTNKYlBSajlUWGg4Uk5EUEx2?=
 =?utf-8?B?RmYza1pRZEptNDQzL1B5MVE4amNoYmNZcm9SSGxaMEExeXVjZXpFNnlvOEpL?=
 =?utf-8?B?TkZIZis5bmNjaHo2VFZSV215c1FiYUJlYWVQeUY4RjVXNTA5NGdYUWFhUTNJ?=
 =?utf-8?B?MjlIclNmNjR3Nnl1QlN4Q3Avc3BMMTVtTGZ0ZCtBV0dwSUZ6YlVpS0dLYXNR?=
 =?utf-8?B?WlZwYmNEclRIS2ZPQmh6a3BRZEFEM04xeExzQjRvS0NHMUdXSmJLanUzTzl4?=
 =?utf-8?B?M21lVFc0aHo0MSszWUxvM0YrbjRkSGk3VkIwZ2pJNmNNN0hZYXc5MitXd0ZC?=
 =?utf-8?B?UzNFd0ZaaG1YTDB3bXhobkFFcXNTdVFkMWcxc091N0ZqaWpsSHE1TlJzV0dE?=
 =?utf-8?B?T0lqWW9WbllqZ3ZPVmhJSWNYL1IzWG1BN3pXUTBUWTNLS1dNWFR2M2ZEYXYw?=
 =?utf-8?B?Mm5SSVJGQ01uRlVKeGEzNnkyMDJJOGd2REpBNHBWTXFoRk0wbU0yTVY5cGtu?=
 =?utf-8?B?NjZSQ3loUE5tNzFEaXI4MExjbmI1K05TSjc3azZFSCtkWDNMeXNyckJ6T3NJ?=
 =?utf-8?B?c3V2OUlZT2xOaFE1V3dYUlQ3Mm1CZ0ZZQWMzVlBwRThyRmlSeGVNMEZIMUJR?=
 =?utf-8?B?S3AxM3FLNld3OEl5WmsrN3d0Q05ZQ2tacHhscmhPcWRLaUQ0QWw2WVIxOWlC?=
 =?utf-8?B?V1pBeTVBbWxDRmM3VUo0ajhCVGxWckY4aURGbllHbzREZVdqNDdBZEw1ZTJm?=
 =?utf-8?B?OXd0eFFWc2Q1Ykd3KzdpWXdxNUhzOWNlSTBoK080dFNqOHhiRzlXeUZwT2lT?=
 =?utf-8?B?NGg0ZnlKYm1kZ0t2Y3pLR2NZUVFVSkw1Z2F1djh5YUJ0ekwzWEloR0ZLcnlk?=
 =?utf-8?B?QWpramM2UU9PbmxmRjJqTnBlYkt3bm5DTHBZZUYvOFpJODNNaTZhMlhyNnh3?=
 =?utf-8?B?ZEZrTGliZEtPYitlNTNENitQMmFEeCszeUJVcXRqRSs0S3c4WkZoTnRDRWVO?=
 =?utf-8?B?RHJlU25EeHdheHpIQ1JyR2pBcEtLY2RVSUZTS2wwQnZZRkMydDRQazVWVDl0?=
 =?utf-8?B?dnh3RWtCTEdCWjZlT21XY29vZVE3WVFmaFNBTkF2RVB3TEhka0o1VUNXcDdi?=
 =?utf-8?B?cjdwbXBwWHF4OGJyVUVKMzhacVNKa0JCMTZYUyt6YklweDV2NnVnZzIvM2hK?=
 =?utf-8?B?RWhOOExTZzUwNHQrVDFFRG51cG9kYVRiakVFbTZOUlJnT1BDeFpRbnNUL2ti?=
 =?utf-8?B?VDU5Nm5LWUpkdktNNWNvalZjbENzb3RGcjRXUFp3aS90UVhSbndrZ1hHcmFU?=
 =?utf-8?B?M21kcVdRQ0ZodHJzVWhTVVNsTGFLS1BLZGpScW9FY2xadTJvYXRra1Y4SzQy?=
 =?utf-8?B?ZWVWRkNIeG1BWkh0OW53bnJjT2xELzJ4UDBMbk8zYTBVRmFpQU1nd1JReFNL?=
 =?utf-8?B?eDdWOE9RRVc5NlBiTDdUcEZXNFZkYUdtcnZKK0JyckJkei9FM1c2eDBXUm8x?=
 =?utf-8?B?YlRKcTdYeFBaOThValQ5bDFudmhpL3YxQ0FhdjhmSEx4RVA3bER0N0ZtQTFV?=
 =?utf-8?B?bWdmY3h4dXVEYXZndTgwbXlRVFUyTndXaXNaVlVkclY0ZHNOYWxOd3RaVXQ1?=
 =?utf-8?B?aTF4YWN4Mm1ST2I4SEttcE9IRm9QOE5OcnVnd2dnRmhVMFlGYVc4S0xZL2hh?=
 =?utf-8?B?MXd6NDkvMDZ0Uk1mWmlWK2Nob0JGclhwNXJDQlQ1TzV3KzRWWTZhMmo0dExU?=
 =?utf-8?B?MkdRa3BYKzAwSEpKREhsMTY0ZUpCaHFneXI4ZHdwclZlNHMvMEFVMTdGajRD?=
 =?utf-8?B?VE5WNXFwcVBqUWtTTTZtYWthbTRac2xRV1oydzJJUnZjbWsreXFCNFo5ZEhF?=
 =?utf-8?B?ZGM2ZFJOS1djSHJaY25kT2hTVVhPUFZTZzhkelVoSUpZblVFUDFJKy9WUTVL?=
 =?utf-8?B?R3cxRUlobVl0ZG9wTHhsUlFPVUpra2pPRjUwQWVRY0ZNWCtHY0ZLL28rSGor?=
 =?utf-8?Q?mVyXEuSsYMSxkAyk=3D?=
X-Exchange-RoutingPolicyChecked: MWeroSuaDCKJUVFNhYOE3M6rhy4gaeWooEcdROcXhK6mv7+IQFtF/lTo9ycZ5JyLUi+01hSHzNxKAyh+UyVJh30plTbSP7lOwUQ5CBYysqkE67eoejKHAapZ8tcEmwtied04U5WG/j2dj/LAu+EKY5BbGUtjTSrdMdpf+O+AhVmAtfExc8UDy2j/PlcyFb9LL3MtA3spCYHTjih86bU7QdiLahqbHzl8MKKsKlQqEkv30evJV3eYMyG7BHjDcO8m1MeNHwq7CIKdtwMwqMQvfs+Y1/ybc4LexD+aeJtMJVSzN/4lBFjm9VkaKxQVV/RtfcDVpSgWPWFCxXAgi1ksZw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 37acf1ed-4963-4c0b-1650-08df5178bb77
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:05:09.5319
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pTyO5Nbmmogpv/YMjTUPuZixsddGAnDXAlSk9YVRGTtiknhdG9MUSSB+xc66sD861qOZNvBVVko4XsT3XKBAcuP1omc8C3T52Eee6b24wL4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA7PR11MB9541
X-OriginatorOrg: intel.com

Hi Jinjie,

On 11/26/26 1:50 AM, Jinjie Ruan wrote:
> Fix resctrl RMID allocation to report a retryable -EBUSY only when
> the target CLOSID actually has RMIDs in limbo.
> 
> Split the domain-offline path out so it releases busy RMIDs without
> allocating a monitor context it never uses.
> 
> Also unmount resctrl with the CDP state it was mounted with to fix
> another bug with mpam cdp.
> 
> And do not allow monitor group move when the RMID index changes.

Looking at the series as a whole, I do not think most of it needs to go
to stable. The problems fixed by:
	fs/resctrl: Clear the CDP state after the cleanup
	fs/resctrl: Stop the limbo handler while resctrl is unmounted
	fs/resctrl: Recreate the dirty RMIDs when the CDP state changes

all need CDP on MPAM. Ben reminded me in his recent message
	https://lore.kernel.org/all/eafea8c3-589a-444d-9a2f-24a882456fb7@arm.com/
that for MPAM CDP is under CONFIG_EXPERT and looks like MPAM already
prints a warning if a user attempts to enable it:

	pr_warn("CDP is an expert feature and may cause MPAM to malfunction.\n");

"fs/resctrl: Do not allocate a monitor context when releasing limbo RMIDs" is good
to have as robustness but if I understand current MPAM design this needs a small
GFP_KERNEL allocation to fail in the domain offline path, which in practice does not.

The two that stand out to me as stable candidates are:
	"fs/resctrl: Report a temporary RMID shortage per CLOSID"
	"fs/resctrl: Disallow monitor group move when the RMID index changes"

Could this series be re-ordered to start with the above two patches and only
they have "Cc: stable"? The remaining patches can keep their "Fixes:" tags.

Thank you.

Reinette
