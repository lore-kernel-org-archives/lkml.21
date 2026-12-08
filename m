Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743939;
	b=5HpPYr2hpwDI2/tdLDHZTFgpM9aIi0X8uvCeUuNVY9Tfa5c4v+xecFfkq9XFDoFNp9wq
	 p6T20WUJKvGebBy6eYToOzdoPKc0O9zuq+3iEgYIVwGsp6g6TFtvZrac9l6tiCjEHhL6B
	 r+QnL9iMLEjNULws8jjBFo5la1O9W97KImCHHa4D42/RIN9zoiYQpQcywubRLsolxfzk6
	 rK6pVitLTX7yz1UGrwbhv0MZVx5RuVFqeRtUlniP0uKfKsAwzrc5Re6gvhIuHmb/ofgMc
	 GD+08hwqN4/btOx0af8ipgV685zqgNj8wVfIXCWnn0xjXAyEvL95IS6bmGGhyGfbkhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743939;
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
	bh=Z4igVnoGAZUogrimroR08baGe2TUkRDa9wnpL1NLUlU=;
	b=QVbJAwkteJxT+CbuhBsgWSFkjl7NtULgNUjg/qQe0Ra+KcCIJtxQa/Y9sgM7+X557EbT
	 Ft/Z9Xf9OnKy6fEVARJz0wzeCSVS3P4c2vRCah6NrnBioM31+ugv2L38FfqyBGMgRtg+o
	 9k4TuUly+8Wnox62NESzq8niwgK4TS00suboHXf2yxev7dbTNBZ6zUfKu/VkZiE8cuxBh
	 5e1cXTxR5YhevD/jsqyj+h9ITqTB5Auf29zrNpKWL7DKKyzqoOyjVfcSXuipvWLOAiGkA
	 IHGx+1cNMCnPEMIEip0sU3qLunnOjQBcrCuG6BasbEGfOnwW1iwlvHuUx75k1wyvFUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kfjEcsAo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37747606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37747606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kfjEcsAo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796743939; x=1828279939;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=oxnNgcXNMVrbK+c5Locy+b2MCscSUC6qTvZe/uq4YZc=;
  b=kfjEcsAoDhvwUpaQ+BXkaPr46Xi5KFI9qEu4CPcJira2PYom0PKe9eT0
   VSY1PiYi0slwiKBRNwUGn03OkjQ1W5zcaVar4T0M6nLl+d/9lDVgBP5KV
   EuuggpsemhBA/ftwp6+J+LFFcnGM3rP57E/pVfWucrMwX83V6eLNXC1xw
   kbb3AVmi1PKqdOZCb+BW9VsUnC/0h6bnNvzFmxP3wa9UdGv4foefXAhuo
   O/sTBBoXQwx2gfsBMxxF0ZQViHZFxV3wZge464LqZBPxJnFt8tm+HIETu
   WmNl8uUpCZscP4MQ9RiGHocfKlxkwNfN8WgZmWvkWekW7987Ax+JI0DrJ
   A==;
X-CSE-ConnectionGUID: YcjdztTATxqCQbtIx5Q6+Q==
X-CSE-MsgGUID: j/7Njp/1R6GUEw07XZuXPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="253425"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="253425"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:32:18 -0800
X-CSE-ConnectionGUID: JnBIvViGQXSyIJjHlCy0OQ==
X-CSE-MsgGUID: JiiwSQdPSdyAepHOwPQAkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14802593"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:32:17 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 07:32:16 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 07:32:16 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 07:32:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k1SH9/PaDQB/zFDUyTYfqFfnVyT1hK1Ise6nnKPesfTWweAQV1pXuboH98305iGY/yH+5pvi0MXb4o+LjmDNcGuHN1tYSq1QrWyhESvaFOkq1YjhMnXTEiTwHORaej9qlhNX5Q1RIiFsdRstJzKd0QzhbUrMNepjG79a72W6RKeWIIyHgoXxcrkZ/FJ0XxrXlHpWdhrx1MqqwCB9C3MGqaeKW+dLKREolj/28QBnTISTn97fI6N9akhBgDRS3THQupWU00DoShdVA535CTuKhgJdSbZ8jx41yf8pXca88NMFhmj54YSkX746J3j4saJezLt9OX0K9/tNKt6WUm3ZZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z4igVnoGAZUogrimroR08baGe2TUkRDa9wnpL1NLUlU=;
 b=B+RJAVh3UjbeglNXLjLS2QazhYhiPw65cLko7OtfYGTjLSG3ukSndd7AXCpbtwZ/hKve+YjD9Z1665YhwTntw2UW1MFTZG+xrHCfhitqpTlFqyL4i5w7lmiSnejd2gnA2alt00JvqyXI68g1sM4pzy1CCLbvZosOKGN1ygg03bzj7yW6UwKTDsLiMWGdYz9+oWr83r0S+lFZYzNnjbZiv8NUYbP85RA03b2Y9JYcoaoi2AYhhBrQaoqokc5fRFHrkVE5Pjy4yr7C7XKiu0GboCg8IgKo2TZ09vwO+M3C294MLLmADEuSf9rgGo1h+eKpG9kDOJuQm2FfeZMZln+oTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by CH3PR11MB8708.namprd11.prod.outlook.com (2603:10b6:610:1be::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:32:13 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:32:13 +0000
Message-ID: <d52b761e-1178-4d8d-b146-b47acb3df511@intel.com>
Date: Tue, 8 Dec 2026 07:32:11 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] fs/resctrl: Use open-time credentials for task move
 permission checks
To: Hungyu Lin <dennylin0707@gmail.com>, <tony.luck@intel.com>
CC: <x86@kernel.org>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <ben.horgan@arm.com>, <fustini@kernel.org>,
	<tglx@kernel.org>, <fenghuay@nvidia.com>, <josef@toxicpanda.com>,
	<linux-kernel@vger.kernel.org>
References: <20261208102742.26817-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <20261208102742.26817-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4P220CA0012.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:303:115::17) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|CH3PR11MB8708:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d41f7da-b9a2-4d3b-8d9d-08df55406e91
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|18002099003|22082099003|10067099003|261021121427099003|261009223027099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: A7TFmhMwgj16XAgW8DCdN4YW4Zgk6+op7Y4kzbCjEptrZ3+h5pLvBg0JaLP/bE3xJTTr/Tl6HofzvQ0ziJKLHF4G+6oWik4Yu1elQQmT4rynu4x6t+LEIqoHYWHtl9tgyZEfPVrNVT5BpgvwHkHGG9jgZ06Kspz7gQzeQg4rutjCb8P3MJyUSYOjbEgyvATDE2w1XMLTgfjDQCbuc+Va4/9J6frKWP2tsDk8/rlenPyoH/k9SyTNIsfZBumREaQX0iKG8ysguqAk8QeTFA+ZbwegHhxG4pXkWAgnJc+q5anwRMAj1NTalhbGM1KSlpostvFnUTyz3l2LlvLhE2SLeMrL5YFGb2PW1tWkbk5K1cuO684mZXdP0XX/jeXWh5bHc7qE2bGuavkQArj72NvTWtTPNM1A2nndVH+QPwZ5tYPPtOLKYwvn5z3PI+oSeqeK9nZIZSiQC9yWjD1St9jdgJUu7gNN+IZ7uPMxYzINMDLZEyn0qkGcfZQUPQz0+Zgu3/1MfSJJHD0BDw7+YuNttyUDdz7fuyDrx7QguVHFftmQtoi3VvIKr9gP2vDLZnnu+Hv4kIQUtR7dJTULXyRdlwp1enei8Rs5Rnt8fM8oT2PTFRUIR3amp+hs8Fbm1ZgjGCgHZ/j0ASJJKXD2kpll8JXpv7w68+VNlJzA81UlOgM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cXFoN3ZzOUVwK0RFZ0I4WGtYdEMyY1UxYTFhOUwyNzhqQk54TStwdnNvNVZu?=
 =?utf-8?B?OGoxSFpPWWMwMWtRSW1QUUJ1dHhpdjZvR2d6ZHB0eUpsaUVPMVU0b3VOSlh6?=
 =?utf-8?B?NEVYMkl2UVgxMDk0RENjbWdZdnRpSGxHRmI3L3I5bENlMVl6VjN2RmRJUERp?=
 =?utf-8?B?ekFXZS9FOGN1UWRmZnhvWjJyK2FsbHpuT3Q3ZkxDVklTMUc0aThyNkVQbHhR?=
 =?utf-8?B?RVd2RVgzbmtLdHlsQmtyRG1za3J2SkpIRlpYWmFBWTBYQzJLZllDQXhKdW9h?=
 =?utf-8?B?eEQyQUdBVnpKZUJxYUZoazEwYkEyOTloNDlUaGZSNnh1ckoreTdNR0V0amJ2?=
 =?utf-8?B?VWU3TldwVlhseUdmYkh0clE3aTdYL0tjMDVhcDg3V2FpeDJKcHhublVrYXRH?=
 =?utf-8?B?UlZSV0JnRkZDWGsxbUtlY251WW1MQW5uN2tRRS9qaGtyTGM0SEQwdE13eUlS?=
 =?utf-8?B?cys1OFpFL3BtemlMVmtyK3oyMkxwOGVnallpQmVCbllFMW5YVzBaZDBtR2F6?=
 =?utf-8?B?WGNnUXFZTU9xUzRhRVN6OXp4ZWMyNUZrMFdncEpGZWpxODNhTlp2cnpUZCtv?=
 =?utf-8?B?K0hFYjdXL3NzVHJldXl4akJHOXhJMDFicEh3WFdWUjQvZXhPWTdmeUEwWWha?=
 =?utf-8?B?dGtTQ1RuaXpPUTJncU9lWUtNdCtQcXJyQndvTjhiMWJTbG4yV3pQdi9pRkRV?=
 =?utf-8?B?dzJnSVZRdDJUNkVVSXU0Y2Z2dFhObC9HZ1BYTFBOUmdaQ0xmcmp4Q0xXUmc0?=
 =?utf-8?B?M1dwYWM1YTZ2TzkzOGNIQ2R3UFpWKzFBMW95cThtSWU5SEJCcFlOTWNzQWNi?=
 =?utf-8?B?UVhuZ1NFVkFxTDRlb05wUkZZQkZyWFpMejlNeTJVdEVyRGxoOEU3Ti9RUzM1?=
 =?utf-8?B?eWpSdFNyQmhaVzQyQXYwaVBQREl5TXVFN1RnSk9reG51MnRHU0xFVWRmR0pW?=
 =?utf-8?B?OE83NUVnMHRnQy8zcTNySnFJZmI2eXFCbUVUQ2NiWU9KekFUdDlYdzdLcUN1?=
 =?utf-8?B?R0lkYTNzRjZEM2x0S1A3SThyN0llTmpXeXI2blBtM2d0aERpUXBOREZPZ21S?=
 =?utf-8?B?Q0NlaUZRZCtVVFVCZDMxZFlKVnZla0VEVUlDWUw0QU5QYS9TcjNETzdEVTRq?=
 =?utf-8?B?V3hjWFluQXZvQ1crdTRZYUlJVkNialVEVmRhOE1iaWlhZi9yRFdidnpyWlZm?=
 =?utf-8?B?NWJMZGlicEtNRmJKa1NnNDBReVZZTU9XZThBMmlERUxGKzdBbzZTSUQ2VzYz?=
 =?utf-8?B?d2JiQVEzUVd1cDR4Ukdtc1JkTTI1Z0N3TUhVYWpOMzBERXVUT2I3OHlOUm1r?=
 =?utf-8?B?dlowNzFzNmhFTW8xM3pNcERwNHZ2amtaRjR3ZmNKRWk3M1lDWC9NUksycU14?=
 =?utf-8?B?UUpNbjFWckZybjJFRHYyV1lJMklVUFpYYlVCNy9jbi9KdUdZRUdRQjVjdVRv?=
 =?utf-8?B?a0p3ZlZNaC8wYitkSlU5SEEvSnhMS056MUtuWkFZazNqYzRud1FUOThPOFVx?=
 =?utf-8?B?Y3Yza2I1Y3lMRWtWVEpaM1A4SmlLTE5KY0NVYm04c1dYYkplcEliQWFJZVps?=
 =?utf-8?B?QzM5TWZDU2dRSUFuQUhtZmNVRVJudzY1QVp5MzlhSGtTMDRWd3FFS2pWT0lM?=
 =?utf-8?B?MWF2WmdBSTk0YllNM2c2S1pYZHlXUHFnR2gwVkJOL044REpZdTd6dHBMY2Yx?=
 =?utf-8?B?OTVZRENyaWc2dDFpK0IrT0pwTE00QVpONUFXTnhkQ2tROFJseTQycWo3a2o2?=
 =?utf-8?B?ZmoxZ052OGt3UHJCWVgrZEZzZThkekVQUG5zU0d4VXByVU05Y1lEbWpuSjZ5?=
 =?utf-8?B?UExEdlFpVnNYVmFvcUp2RkFtbTNDU2pBc2FVRGN2MFdOeS9PaUk4bkh0WHdP?=
 =?utf-8?B?OFZ3RmFNSXRNL0k0RWhnbXo3ZzdOcnU1ZnROYWpuakdtYVdVZnpWclBLSTRH?=
 =?utf-8?B?UlhoL1Y5Vi9YaU44TjVSTWs1VE5uejlEZlU0TGhZT2ZOZDQwc3F2Z0lrbmEv?=
 =?utf-8?B?RWlBK3dwSndnWWs0NVBxdlc4eDNoYUM1UUp1cDA3MG5yckc5WVNnbFNXenBF?=
 =?utf-8?B?bzh2bzFCZ2dXbXkycXhIUDc4aDNEdFh6VjYzZFhNbFpVMFRUOUdCMDhkcXNp?=
 =?utf-8?B?aWNKTmlGenZWWDI4R05zTzRrZWIvL2RRV2dnOEhUTktvZHB5Sm5IaEppMDlp?=
 =?utf-8?B?RHVwY3lEYmdaVzFPOVJqRm4zR2VKdVNQcEVQWk43b1JtMmVURGhpY3JMQzJL?=
 =?utf-8?B?K2I0K2RBQ1pad1kyWHk4eG5jbzhoRTRNUXF5Q25tU2cvZHpZNm82akZKTUx2?=
 =?utf-8?B?Z091d0dZSS9WbG1LSUR6MS9hdXJGallOUXNQK29xRy9icnE3eldkS3pYdEFs?=
 =?utf-8?Q?IstL23wArlZw/EpY=3D?=
X-Exchange-RoutingPolicyChecked: oNnxKVIDToQQW5XzXVoYwXuaMq/N4NPSi0z5fMe4B/FK/3LJdq1R35Ql0/Pf9CLORJ+3lHfiEElEFPJNqo6eK3Wths50Tj9V9Kx6Moghq+t2l+AV4Zpo8r9rv9LdQhbF845JC8KlLis1RhcNCDoXTnpqUsVrhfnujeJE2HDL6guScPCZKPATghft+D5wzVIHfDbQPft0k4DsdgRIQ9qU0QOEN0Xmw1SpKQgATCCJZ8c/JivMfYC/3yCc6Pdf8ZjRSO76NzXBgHMXdXNTQhsgk2Ld8nXhCE21y9WLDt/h0LJ/B0mHCHwLYaBw+eix6zGHP9ib/P6hgMU45Q2BGgYrwg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d41f7da-b9a2-4d3b-8d9d-08df55406e91
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:32:13.4262
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RCh8aO92UVROz/p/eL7kzlQH1zKK3SvW0ehamk6Kou2zuNIIGrZQPFEdH3/H8VY117B4jZc3RldI+DVtAoiR1Kf6EbEIGKqEaz5EGFmmwgM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8708
X-OriginatorOrg: intel.com

Hi Hungyu,

On 12/8/26 2:27 AM, Hungyu Lin wrote:
> Writing a PID to a resctrl group's "tasks" file moves that task into the
> group. Whether the move is allowed depends on the PID written, so
> rdtgroup_task_write_permission() checks it at write time, using the same
> rule as __cgroup1_procs_write(): the writer's effective UID must be root
> or match the task's real or saved UID.
> 
> It checks current's credentials. That may allow a less privileged
> process to trick a more privileged one into writing to a file descriptor
> that the less privileged process opened. Commit
> 
>   1756d7994ad8 ("cgroup: Use open-time credentials for process migraton perm checks")
> 
> closed the same hole in cgroup.
> 
> Use the credentials saved at open time, as cgroup v1 does.
> 
> Fixes: e02737d5b826 ("x86/intel_rdt: Add tasks files")
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> Reviewed-by: Tony Luck <tony.luck@intel.com>
> Cc: stable@vger.kernel.org
> ---

Thank you.

Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>

Reinette
