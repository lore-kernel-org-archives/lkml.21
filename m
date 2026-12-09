Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778692;
	b=hUHxZbf73i2W5j+uM1AVqryxG15BU48oeI/25S1lIptJ9I22YaofDjGLzeMCpz/PBbiL
	 HPlr+etvZqBCw/kmM/tM+2lNAq0IzxrAEP/Vl81NAHKYqmVEl/kV54UUk27FskCmK+QXZ
	 dOlH7riuBCOGGzMl5dWMoDtehSG8l8PCetbwiJMBlycsdV1F2ibBaVibYAHcEK2HvI4Vg
	 8kzBCh2eZ5f3qgfGxz9GhVHATPlbZm9XytK5njYweucGHSdYByLfuq3lo25ajQHdhA1MF
	 fUEv+M3J/zGmgqP4garLNHmmiihZ5P87RHRZaXd0v7iNYRkJfHPb3Vy9DULrXFv/i5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778692;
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
	bh=FoMFobP2f2HyLrSMxgGPQU1EcWyOyfo+qO7tmUeQcRo=;
	b=3MrCq2f/TxgXOe8FFzCEcLgDq7573yeTt2EbIUvKMQdxiW5WRIRv/VvlxS+xgL89LMrf
	 Djy3PJ+4Yr42HyDZgGGncwUen0XXsc8rc+Tu3pdEEg1LlkNVnCGMVFL510+H2MO7ZlC3a
	 u6yFy/gayGTeZ+I6Od6h7zwLfEixYpnblKMChlv8RJ2M/QCkq3hX5TH1J6Ek61B6H+bA4
	 9QGgSN7mVjZBbYrgQGoxjLUD/E5kvynloN/VwIiI8PzzFygomHYti8nrSPZB8nC8Dd0Vo
	 xfjOoGIM17nwVXpDqBKtkZ4OL1iA2CdTMLgdPOPC3qJqNgCuXBiPolI4baQSCnlqc6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E5jN9bph;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0064606A31D;
	Wed,  9 Dec 2026 01:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0064606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E5jN9bph
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796778694; x=1828314694;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=FoMFobP2f2HyLrSMxgGPQU1EcWyOyfo+qO7tmUeQcRo=;
  b=E5jN9bphgMPzzlVn4Q2zUI9hwSm3BMKG+SZ72f0I4leJ2e8fjCRLeTKB
   pBp06w10NBMb6RNDzWhI7/Zh2jGbfsXve/mI/gjMM+Sz7yoUio8Nerb28
   GMQs+IAJBLSDS+eMRWV5eEunX2XnKrHHKMGdJ2Ye1HkDV3gV85WEQ/eny
   9KjlwX2CidUeIat8D+dLvrvORVIs0Q3KF/bWgyzjsGv0R8bjaxcTydfnf
   kNlphN7IeJnE/xp9TGf73QwR1nwVoT2neXqsEwkNPmWjxTNrRJ4Y/PgR2
   FgRhZgMvwbSq9HKQLQmfFi2NKzDBcaljrKiyjTz9ynNeuefLBz42xInQR
   A==;
X-CSE-ConnectionGUID: GWGKpD+5RdeA1Dk/PvAl+A==
X-CSE-MsgGUID: AZ9iIFYETomHF+1zUvCDQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5678826"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5678826"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 17:11:33 -0800
X-CSE-ConnectionGUID: DguIhsUuRAKKXMPnmjauIw==
X-CSE-MsgGUID: t7jVeBquRN6p81vl6RaBYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="14927216"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 17:11:31 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 17:11:30 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 17:11:30 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.23) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 17:11:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ue9ndrm9o+XfffErt9Y776OR00n5pd0KhN0M1FuWB6Nbs3ARymKq6M0mwFRDQxiL4nxh8dIXJCk7VIBfLG6uTuQTSsc29Q7IWA2Q7losgMrLkHF4oKvdb7GjfYNEDO0JWPbZ+Ue+gKUpsUgkQI3nqq+ApMaBynf/x1/zH9Rlqj0nDr/Z5I11WMx4r7Izn64VYTHOyRNalWSR2YU0gck6pv0+zVxDPuFZSYEVCnL2Tn0hxyZt4PSwmDf0BEObV1OY/Pb3Us2QF4/zyHxF21UI/w04RONmPgMLs0dU0YO2Rkm0NZbZdSeVgPa9hTNPP6UasPrTLyMPX/+GERoUfamqXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FoMFobP2f2HyLrSMxgGPQU1EcWyOyfo+qO7tmUeQcRo=;
 b=hFg2Z+QhYv1ffYPLdC89WzXMPBsMYzNJh6hkLBBDhkbCLnaJUNI0YinzJ4jClNiId4EgLtVztF2c6ZA7YPtquGJTo6w23GoevhMCVzJG5A7Cs0ACknWHdmmAHIdZXz835xBAyX352EWtJ8HktBnEQZ5hhTWRumtOCbfdPu5SSFhJy6k5kLPG5xwnkLCjvHkpU+rQjiUvod+Gu2bcFWUQLAwoMU6AxwFAghS3r+7hOhUeAWDltS119ea7PgawwRSOMMFX4atirrrYhaV6cuqjLEVsUZMhCyI8r8eUVdyoMDZWzgQ5ofVNK/s02ztE7ZrmbjfnVK+27FdgNw0VF+YLDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by PH6PR11MB242266.namprd11.prod.outlook.com (2603:10b6:510:3dc::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 01:11:28 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 01:11:28 +0000
Message-ID: <8c25dfeb-f4d8-4e38-a5b8-24c0cb20e925@intel.com>
Date: Tue, 8 Dec 2026 17:11:25 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 6/8] fs/resctrl: Allocate the RMID LRU list after the
 CLOSIDs are set up
To: Jinjie Ruan <ruanjinjie@huawei.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>, <bp@alien8.de>,
	<tan.shaopeng@fujitsu.com>, <gshan@redhat.com>, <jic23@kernel.org>,
	<fenghuay@nvidia.com>, <will@kernel.org>, <zengheng4@huawei.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <20261208120853.4042454-1-ruanjinjie@huawei.com>
 <20261208120853.4042454-7-ruanjinjie@huawei.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <20261208120853.4042454-7-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0034.namprd03.prod.outlook.com
 (2603:10b6:303:8e::9) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|PH6PR11MB242266:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b6680ee-187b-4057-07cb-08df55915a26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|7416014|22082099003|18002099003|921020|261028144727099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261009223027099003|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: vZH7mIhJdewGPmhck0b7DjKUL9MYByPFVtoPyY6VyyfrJu96ZQ5/YZUPg8LBO+E59XvR0qfBToqS5repaxMF6Oia/1csVDhG+FZ79GbLPGsuWL6WtcFQ1NM959TGl7Uy46WUf407wEmtdOIqimSGWJYbkRTb/D6aMdoEYi1wqQmZQR9p7KHUUITwMGMo/2PerBGHlg1Y5O9gg9npkb6JiTN3jTCVQggzF4fWPI2P5emCpGTLt+2naXyTCUqUdpohBMeSYg3+2pA/2/SYogJKRkwOgZSQVfUPKlh3ynLzTZ5+dI7hAe4DMND7BJZ90PZk4/gBT9iFJdEQHVeRi8I/wfeLPUccParuNx0vCe9iiUvcxGvbRYFnJlBZ43QIlniY4n+aZ3q3TweA6pC+2lLLecs/jFki6GMIX2b/26fK7PRa98dVi9D8bUFibuBfUvkxNBWSA/E7mnoxEPiQZ2N+uTdlvrxMumh/POxaydW4Z81CJTUIr7V/S0YODQw1fibDAHYCQX+QLG3pWk450wVjX+A+YLRHy4BXLkMOdLsLxHKmtem7iEfH2zHmtGuZSNiBfWs0f5JCb1k9srHyzcewu1JAUAZUalb/Tmyivvp6u5DTtjgkWXX+ZVxWW/ChEI6m+tj9fm44/XHUBhyd7OHDNCYeJq+X8wE0uvVqNwRmGCLr5pSfUvvHwjEKbob0g683EpBkxEvd1yer6HT8FliAVA==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(22082099003)(18002099003)(921020)(261028144727099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261009223027099003)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SHI0YnpKdHpady9BdlZYVEE1OGZyM0t2Tk1oL2lTcGQ5SUpVSU83UmJzMnJr?=
 =?utf-8?B?TTY3ejlValkzL0VUa0RESVV6QTVUa0NkZkhhTElBZytzN1NqVER3OHNZa1lv?=
 =?utf-8?B?eTc4K1p1VFN4RFF2VmIxMU15Y05HUkloMk9pZVFBQlJzeHBLRGVnbVB0UHpT?=
 =?utf-8?B?clFHb2JRR1RUYzlVZmJaVlF6TG9jVnl0K0lPU0hUNHplcWdjNG96T2k1MndC?=
 =?utf-8?B?ODU3elNzclZYb0F0R1dkU0RzTWZDVm1MOVFCa3VUTHBtcVZLbXhPcC9mSG5J?=
 =?utf-8?B?MnNKYWw4WXZ0eWpoMUx5R0tyd1NaWUcvNUc4cGVQUWxaNzZTTmhvNit1Ymd4?=
 =?utf-8?B?bWJOWTBsS2pZSktGT2ZGa25MdnN4ZWZZSzFkd1ZTMFRkdEY5bWtiWE1DdXdO?=
 =?utf-8?B?MS80RU9pNHdWOTFIMDQxM1BHUk1vcG8xSGY0Q25UUFBVOWtVTW44SFhmRlNX?=
 =?utf-8?B?UnlaQnU3NWVkNkJjTXdFUHh6NGZyeXRiS2Z4UHlWb2R3VW5mT240NC9vL2lI?=
 =?utf-8?B?ZFRHcFBNaG1JUmg0azhFamVSZFdQNVozTTQ0b2VNNGdaNkFxOElUaGEzNUE3?=
 =?utf-8?B?UXRTY2V6blVvRWFWOWYrdUhuVUtPbERDNUd2TGExQWFjTGwvWlptSk03c0xs?=
 =?utf-8?B?WmxQWVhPY0lYZWl5WGc5M0I3TkhyZnE4cWVzNGRBYTVaYklZa3FMeU50eGxU?=
 =?utf-8?B?L2xOenVOcG5DNDNQMWpWdFdiaFA1WnRtUHlnek5yWWZUd3h4d1RhRTFGM2Fh?=
 =?utf-8?B?aUJYRzY4MkZTVzhhMHlSUnU4dDN5bDRGUXFZSllYZmVQRzV1c3BiNkJXTHJH?=
 =?utf-8?B?NUtoRVdickd4WHMrZUVzSnpxdUhySVBWdkNtZWpsRkpxeWk0aWh1bnMvUEMw?=
 =?utf-8?B?MkphakJTT0U3enZUTmJiZWVraFMzNzJ1RklMOVVwZkpHMWJpbzhiN01TV3Ji?=
 =?utf-8?B?NlhZaVpzRC9pZFV5R0xScG0rbURSQk5abnF6akQvSVljRmxVamlJQ25nRnZa?=
 =?utf-8?B?NXZUa0lZQjF6d3E2NUpub3A1K2lLemZ4am40eDF6VnFtcjN6RkFZUHJ5Wmt4?=
 =?utf-8?B?NkpRSG9jaWJnbjBLZEtndkZrUWJScHRzMGVyWStsVDhaczd0M25vT1phaXU5?=
 =?utf-8?B?eWw3dHB3Q0hhWjhOZGdHU0Q2WFgvT09nZXNpR3RuYzhld1BjMkU3anZKWi8x?=
 =?utf-8?B?UG93c0l3ZzJ5ZEhyYmM5YVBNN3lVZFBDZlZWNlJaT1FNcVlMWmpCd3VNNHA4?=
 =?utf-8?B?NmU1bFdWWXBLVjh1Q2VVUzJoVU9BMXlNbndTcXgvTGlIMS9tdy9nV2JaTThn?=
 =?utf-8?B?VjRaNjB3eU8yRlZidzhxUnhQMGVzR2xyV0hqTUZabEJkSzkzMGxOalRHVTEr?=
 =?utf-8?B?c29Hd2g4aE1WZ28vN2EvMWx5VHNnYWRPTmFVaXo0QmpOcERjRXhDQkNSVTk2?=
 =?utf-8?B?V0krdDNIT256aHpNSGlBMTJsOXlxUVBzcVM5azQySlBzQ3hLaUFqSTRiTjA4?=
 =?utf-8?B?OFVRKzRldE81MUJ4S1RDelcrakhVRFhwZ1NHVnUvTTNSVGJCRGtzaVM3NEtv?=
 =?utf-8?B?OERnK0NZYnJaS3dtNVFXR2FBWC9pZFNubktua2tWdFg0cmNORmlKaU1DdHJX?=
 =?utf-8?B?ZHI3UGM0YlIyZWVKMWVsWDZkM09RY0dOaGNUWmZwQllrWWxFWnoxcjU1QVpa?=
 =?utf-8?B?R3JkeWRRUHdycWRLVjJlOHZBQXBzZG1YQTFTaXhGQTg5eEswQlRxQmVGMmJQ?=
 =?utf-8?B?U0FvUkJ1SGQyazhyZytjMjJxYWlucWg3NzVjOThHT3dHQzFiNnpWZWthYnlQ?=
 =?utf-8?B?UjcxWDNkUlhtYzhOMXBkM1VJUGdiY1pVckZiemhGZ3Q5RmdzTXV6S1pyb09y?=
 =?utf-8?B?UzBLdnREbXYwWm9FSTVRN01pMFQ2TlNBQkc2VTVtM2djWWhBWnFTNERBNUlN?=
 =?utf-8?B?RFM3R3paZStnV216NGd0QmtTK2x3ak90WmlWVm91MDM3cEF3czBMcVppNTdN?=
 =?utf-8?B?MWlQek1WRGd3ZlRGblBNMkk2b2xJNG5xc2RsU0ZzVXRYVXlXa3V5TmJQcHJp?=
 =?utf-8?B?T3JvOEtUcFNDekZ6ajgrbXFUK1JxR2xzZFVvK3JLb0lKMG1BMFpLVzFQT2Ra?=
 =?utf-8?B?eUdUOXdaaFlEQ1BDczM1UndyaXJkbHI0V2U1NEl4Q3YyYlJaeG0yY0tHallS?=
 =?utf-8?B?YkFJYXY4U2xSdXpGRDBqUFV4b2hJY25lM0tEbHJZQmdvNmpIQWhIVXVNZXJl?=
 =?utf-8?B?YlIzeDBnd1phVDZJMThWR3ZVU1ZzQkNKa3JKTlhDQ25nWTArRDZzbmFSVzJt?=
 =?utf-8?B?ZFA5a0hPRUtxU2Zqc3paMENUZTNQQkFvVmhxUjN0bzBhSlFIQUsya2tkd2s0?=
 =?utf-8?Q?Bvq6F+/ksSeQbyJ0=3D?=
X-Exchange-RoutingPolicyChecked: DxUbi4DfD2t4WWcRb98U5m2z2y89jGEhhmokAEfxHuws/M66A9vICCwdoxLZZr6bLDgckRhsoui1yDsnh9lcIKpY79JESLJha++zEQvKUMvvtFe32qqMRcHlLFcicaB4stRQ+fBk/A0rLt3Yz2sreSiqD9Ca80QOUbbKFTaZtfCbJyvDKyfzlM0U2AKFHl1g0V+Keng95uF0FW4nbzlsVDEqntmZfFSCg/0XZE2BhTXbtAlr8wydS6w3FGWT8ftVWzuz1kPXCnrL97wxefUVmfBQdv7HBXHd+Gd2w6l/7+4BjBH3uk5O68KEcBW1VXYhXf9RqnLaZ6l2god5jcAs+w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b6680ee-187b-4057-07cb-08df55915a26
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 01:11:28.2537
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wOePA/yE2aiJuNdxTHZhyr5mGuBYh7weuHKy3IXWjsT7awuSdJbKeg/N1s4ReCpG4c4LFFiohxdF51JCiqtWRe5FZt9iGHSCo9DSZLeUOZk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH6PR11MB242266
X-OriginatorOrg: intel.com

Hi Jinjie,

On 12/8/26 4:08 AM, Jinjie Ruan wrote:
> setup_rmid_lru_list() runs before rdt_enable_ctx() and closid_init(), so
> the CDP state the mount enables and the number of CLOSIDs in use are not
> known when it builds the list. Nothing between its current call site and
> closid_init() uses rmid_ptrs[] or the free list.
> 
> Move the call after closid_init(), so that both are known when the list
> is built.

The changelog reads as if this is a bugfix. setup_rmid_lru_list() does not
need the CDP state or the number of CLOSIDs yet. It also only builds the list
on the first mount, so "Allocate" in the subject and "when the list is built"
do not describe the later mounts, which are the ones the next patches care about.

tip requires changelogs to have clear context, problem, and solution
( see Documentation/process/maintainer-tip.rst)

Consider below example, please improve:

    fs/resctrl: Set up the RMIDs after the CLOSIDs when mounting

    Every mount calls setup_rmid_lru_list() before it applies the mount
    options and sets up the CLOSIDs. The first mount allocates the RMIDs
    there and later mounts reuse them.

    On MPAM the counter of an RMID is selected by the CLOSID it was
    allocated with, and the CDP state decides which counter a CLOSID
    selects. Checking the RMIDs against the CDP state of a mount thus
    needs that CDP state and the number of CLOSIDs the mount can
    allocate. Neither is known when setup_rmid_lru_list() runs.

    Set up the RMIDs after the CLOSIDs, in preparation for putting every
    RMID in limbo when a mount changes the CDP state. Nothing in between
    uses the RMIDs.

The patch looks good to me.

Reinette
