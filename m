Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750929;
	b=vnJGz/PFR7dNIQhGMOTb8LPO+a1HXih2YCgat4VBOAchwLUjlePK/i+QKymPNv+bXBQJ
	 uM/VanWzFq2F3k3w20NRnttsbeGdOBow0xvixgcIM0jeJItlJx3ljrtcgWzuDkmP2ke8x
	 k6+KI/EGqUOAhv3ahr29relQZyLeke/cTJb/seXym7zIH5LdhgeDSjmuA0SLCSDxtD+NS
	 Bj0AqGn4ac+piYdzgTEvaoDqbn9wkAAto7nB0ycJk3qJLDi9wjoH+zigZPvCxSTSKfbbb
	 IpbVriCQ5pPY2izvr/8Gfn67ZIsjXtP5dmvjB0hp57YKbl7HlfgwX/TIjyFk5tji56w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750929;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:From:Content-Language:In-Reply-To:Content-Type:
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
	bh=SL1hhzLhXbWTby4iOCzHp9RwwjXkFg6pgDf4PdTX7Ks=;
	b=BFqrG2Au4pb2jjSuZcyQrzExhVZud24zlK7ZUtGuWgv3IAWy9o2MoxtRuzGdgt8ehSS6
	 PZ9soA/2QpWshXY9+n+TEcfm4pKIvn3VYKb5V2Y8PE7+vrQKBhHaLW5YyYaGTbz2rg1N4
	 0yfn27J6vQcGLiRGIpOSXS7NHMFC6oWXYS5ImE5pwd0fsARt7MevqXf/zMXqIbIThhOoI
	 jK7iPHNVO0lu6G/LbZHHsWc1i5m3Ofx5URa8X44My7tg+1L+l/6ebqytmkOQQF5jnNDra
	 8IzsWIMsRwwSIl2qyvpoD+5P3XNX2CWJtbjpRfIeGtKTaK27HyqLjyta7csMspIxhog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HDajM9FX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DC9606A31D;
	Tue,  8 Dec 2026 17:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3DC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HDajM9FX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796750929; x=1828286929;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=SL1hhzLhXbWTby4iOCzHp9RwwjXkFg6pgDf4PdTX7Ks=;
  b=HDajM9FXFgicQzo1K/GvyJ4hjK5iIiL0oYENy5r36V8ze97pXD/pzaa5
   2L7ehetGhbURQeC88BZlYZ/MB97FkS4WL4VZbvbxAxdjuN66DnQ7f4opQ
   +ykfK9xLo4sZSI9zz8iI+v1GCsT4bbQv11yNqYOmb5azTh6ZGocF6Vpcz
   0D7ewnGQBQ3lH/ZDq/H0tT58BZsW/y3FmBi9/DcjWFqK1jVoKIQusNQl9
   8uOnFQfGzHly/CKGhuieEOFNs0h9qUbdzf9MmlwFwl60Id0N1MG1Nvb+i
   DP2LU2K8ipj5eZO/buwV7jPxLqSpEsbNrpCNMyL6gfGYKFePNGbgRrS0y
   g==;
X-CSE-ConnectionGUID: /j95QBYuTOGOhVjjyoXrvw==
X-CSE-MsgGUID: 2oAYBGWoSsaO8ON8UpJCMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5619664"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5619664"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:28:48 -0800
X-CSE-ConnectionGUID: ErXdCpwDRgGSZEfN2IFsbg==
X-CSE-MsgGUID: 2FJt0vMkTfGpy1sLq5gtRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15529235"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:28:47 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 09:28:47 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 09:28:47 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.16) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 09:28:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mT5vrSh2HrgR4PN01bbqu/GfeT5G09P110aYjnlH6KezF+F/E5ZQqGV/uMsolSZqLaLqtRSw0NeWwDZ2n5SdW1Zg7pcSNxCmwDmIFWGt3XzVePHeWUrsVMTHnDJfMuTDBb/Kew/LsC1oswougIXnXJBlcNxGqJjbDK0bVFypSaJn7joMf6wKIwdOi/vSLq8VsT9vbtnMAmfICxQ63gKsMlAOio8ZlnqZmoHfJfFlQ+2fOE+tK6CEQWOlAAA4cgoGvP5oPpbBFHU6iB5VWfiTpJmPORrHGjm9qaQnpH83xgLPpg5dhsuboGjs6rLypnWdexidOtmfL2rzG5+w8am4Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SL1hhzLhXbWTby4iOCzHp9RwwjXkFg6pgDf4PdTX7Ks=;
 b=vXtQu987qNmAiBWxWezrdVdYDEQDyqerJGUbFgtF99y33/MTkgj4mYYQ2PCvUmMzBhPlM8TIXITxFvr/Msv40w1GoywMYtUD2hN02t6IW75gPltYCw8jIiBWygZc/SS88cWLtwT5cNfV02yR/0BFScnIn8qa7gQtPdar3O8d+umJS+YCtxb17ZdM0Esdr7YTeO3U+v3UK12UOAG84KO40hqJl8XEpBOG5zd3pmlo09onWujrha8zu5d5OW1BUr0bwUS3Ry62h6U0zO99/UnY52kBKvNVhpXIrd93MreW1R9ROQ+vB96gKz+GIJb0tg0nHgitcG2EwbhjXxPjunq7Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by FT1PR11MB618251.namprd11.prod.outlook.com (2603:10b6:170:34::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:28:43 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:28:43 +0000
Message-ID: <ce77939e-8606-4050-b5e5-3d00e187c327@intel.com>
Date: Tue, 8 Dec 2026 09:28:39 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 07/19] fs/resctrl: Introduce
 resctrl_set_kmode_support() to register supported modes
To: "Moger, Babu" <bmoger@amd.com>, Babu Moger <babu.moger@amd.com>,
	<tony.luck@intel.com>, <ben.horgan@arm.com>, <Dave.Martin@arm.com>,
	<james.morse@arm.com>, <bp@alien8.de>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<x86@kernel.org>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <rppt@kernel.org>, <arnd@arndb.de>,
	<kmehltretter@gmail.com>, <dapeng1.mi@linux.intel.com>, <elver@google.com>,
	<enelsonmoore@gmail.com>, <jlayton@kernel.org>, <seanjc@google.com>,
	<ewanhai-oc@zhaoxin.com>, <binbin.wu@linux.intel.com>, <nikunj@amd.com>,
	<ashish.kalra@amd.com>, <peterz@infradead.org>, <superm1@kernel.org>,
	<thomas.lendacky@amd.com>, <prathyushi.nangia@amd.com>,
	<kim.phillips@amd.com>, <ricardo.neri-calderon@linux.intel.com>,
	<darwi@linutronix.de>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <cover.1794437052.git.babu.moger@amd.com>
 <e56839aa69cb287fb92a814403ac9b88ee35c6f0.1794437052.git.babu.moger@amd.com>
 <1552a999-ed6d-459a-ada4-635dd90dfcad@intel.com>
 <57a546ec-dee0-48a0-9f9e-74bb9c8bd979@amd.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <57a546ec-dee0-48a0-9f9e-74bb9c8bd979@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0151.namprd03.prod.outlook.com
 (2603:10b6:303:8d::6) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|FT1PR11MB618251:EE_
X-MS-Office365-Filtering-Correlation-Id: de7224c3-f2c7-4f3f-90b0-08df5550b50c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261022075727099003|261021121427099003|261009223027099003|5023799004|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: KQFPfHGdlbmLeXMFHbK0ONLqMMcQfcDU6aQulZ3ZfnPAadhgG9NS215CMwWiGHLaPjewBHp0GUjFg/hiDQ/vlj0Li2Vmc4SYMsbjNrGx+W5Lc7MOwVifFR5w0yBfumTRPsl0W7E5BaK03Tp4JB7nIFg0HZGxt+g3CMieKmYXVZe459tk3d2oGhHJsqw+J1ylsbT2GgvmTL0hfS0fijjmEooDkpK92A96xQsYWW6QUltHJtFlaht3geAQzHgVrU04xiE6QTVWUDYX4n3OsXxJUnsPT6BitytlCPzTt/GavcAlHl8CBr3BdpprlxwAllIlZdnA2tiGKZkHR9Lr8jZcBimkbkXAAYTNRT3+RF2ZWSTDobUAUXVGQILAYsFRWdkGLDmeWx+8enisz2LnwYW+tUMf4Vvof6/LC8cw3vYnTa9u1wCF/Px+755i/ELAj8WSje9c4/KFq/lgGGh9TreWLJe6PGS2JdBZeA1ALkT8uHGo1ZI2bTdnikZTL4J1qce9olaP6Ji41gJFtT+BahHEAOny9sCVwu14jNbbeiL+D49CqwUgph3E1UCSPn28Zy2SDkk/4SEldHBrx2HMJWy3gPoYY0AAtUuuaKEXlnjdHonL/IAW5GkZPq2lm3XCIwN7B3LkI2sT2/ytGIYOyn2l8MVoBnNJIGK2aBEzwg+7cUI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261022075727099003)(261021121427099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RWhsT2hwSmhXelJ5d1A3MWhrMFZYbHRWN0RETlliNkhZYWZXd3p2S0dibUhl?=
 =?utf-8?B?TEUvbHNNckVWSXBkWE1LQlBtVzJ4dzA1SHdqK3NmRHFTcnZCMDBKMnVDWlpX?=
 =?utf-8?B?YXpmM0gxTUtOOEVsNmJuSXd4NlhDUHNhSVBVVDcyQUlhMkhUYnd6cm9HTldq?=
 =?utf-8?B?TWp0SnBjdHJXVTJybEhYSU9STFozM1dJN2l4cVdIVENhMWNpRXNRVTMxc1pm?=
 =?utf-8?B?V3RjNE54WWx0czQxUU55K0wwS2hnbUwvMTdLU1Z3ZjlnUnpJOWRaTVVQQ1g1?=
 =?utf-8?B?SStjcklaUjlvdlFBMURsVXE3VkE1QTJRc3NnUjhSeitFU05FODdsS0hxeVlK?=
 =?utf-8?B?cEo2MkNTM1FxQis5TDZUNmdHcWUvbk1zL2U0UFYvV01JZXl0L2pla3djcUxt?=
 =?utf-8?B?OHM3YVkwUktmVTlWUng3UGVDdFZGWW96NHk4T2U4Mm9STG9hV0NWd2tnckRm?=
 =?utf-8?B?M2NkOGF1ZllDNmtKekduNC9CMTNha3lFTmptejRjWk1qaGFBZmxFY0NQRlhX?=
 =?utf-8?B?dHZLWVFkc05zM1g1U3VQaGFaaHRJdy9kYUxNNjRZdVhwdXk1cXhqMSszeG5J?=
 =?utf-8?B?Y0ZER2M4bmVBSmg3ZFJsQS94eFV5SUEwMGtuNityMFJ2ZVdzajhyNTRDTG5H?=
 =?utf-8?B?M1dNNmFNQUJPc0xuTUc0Z3hYMitHNFhGTDhIY0ZON0ZpRHlZS3pFcUtUTVp4?=
 =?utf-8?B?a1hTcmY0enlGb1ZtYWFuWFpSeHJXMXJUaGtselozRlFJTTBJa2h0bitNdEhn?=
 =?utf-8?B?czdxQU9JWXIxanByMG94bjFWbW1mc01Qajg0SkVwc1c2dkdMRDdKTUV1dlIr?=
 =?utf-8?B?bnpzNVdxdG9KMFJnMzdhTUZCckVraUhqa3lZZXFVQnp0dlNPYTd4OVQ2M1RQ?=
 =?utf-8?B?Y1BrcFdRQXZKMTNtcmFWdUFrSWVHclVIcGIrc0E4TG1HVk1Gb2x2N3VhdEts?=
 =?utf-8?B?eHNlNmswbitLRk1HSGo4QTdJRm5ydmp2VTdLUmVjU2NSMUtpbVk4czFMeDJ0?=
 =?utf-8?B?c3kwWExicDVyVnFnSnRIMHNYQWdEcXh1aVBQS2ZGa2R6QmdyakQ1am5Ka2k1?=
 =?utf-8?B?WmlaaEFuekdRU0I5NFVNZ2lUN1Y2VkdZMHVXazRCUXkvVEcyZlYrQk9aQ2Iz?=
 =?utf-8?B?ZklXT2xoWkpFam5PMVppd3pTb1M3OHk3Z0JmMGNScjZzVFk0aGpIUmlxUXds?=
 =?utf-8?B?d3c4RXNhQTJoSFgzaEU2czRONjl6TEhUK1FvTGRqZEVScStHbXZzOW5FNStL?=
 =?utf-8?B?NHo0eVJKKzRZK2o4SjJnQmYzNklnajdwYXhGUWlzc0tqSHNteU0vSDlVRnZz?=
 =?utf-8?B?Y29LSVFLMHdrdmYzbXhBaVpmWnBvUDJ5L0hRNXJpNkxCU21NK2RtOGlkSU9F?=
 =?utf-8?B?MlhnSk5ZRE5TMlBXY2tiaUZNVDk0NGl0Y3hJaGJKVmgzcHFENHhtcU9YSHJW?=
 =?utf-8?B?dXJ6THE5UEdSWTBEMUFsZWs1bURaNStLU0Y3TlNKVTJxNEdlZ3FUOUdSZnVU?=
 =?utf-8?B?c0FVREVHalFnQW8xN0FuZ2tBSml0aGdVNzZQUU5NUndtVkdCS3NCdXdJREND?=
 =?utf-8?B?Umw3cGNtMVhhZXZGY2dyR2ZES3M0RDJoNjJES1BBak1NVHFlbm9pT1RMMHUy?=
 =?utf-8?B?R0JHeXlyQ1pzd3lEcHhNdU9wMitDMStkNGFhaHM0QnZpdVpYR1BBM0gybFpv?=
 =?utf-8?B?cXV1c0VxVWpOdlVCN1pLbU8vU2xzZko4VjBIN1RFcngvYTFWS3VyWTlUdU9a?=
 =?utf-8?B?ZFBNZVpuTzh5ZzBNUUp6L2pKNVZKa3dDcS9oMG5VV2V6U0ZBOUNzSGI1azNz?=
 =?utf-8?B?c3FXd3lPdSs5ZG05SjdhMzR3dWt5eFgvSm1RUW5NRm9zNnYvL3I1V3VUSzhM?=
 =?utf-8?B?Q2JyK3d6UktHNVd0b2lyVjM2TElCd25NOGNzeWlwYkhzRnpQY0RlR0cza1I1?=
 =?utf-8?B?UFRVVElIbG96WUFGSTlsWG1ZOE0zSm1PMWphUms1NFVVZU9TZGpMNEozY0ZI?=
 =?utf-8?B?ejdhekZaYStRWUdpajlteENhNlBVOTFuZHZBcjB2VHpFaDYwV0tTZVVTeTNL?=
 =?utf-8?B?L3hqL1J0QVpESUV0dTV2TG9NK2VWd2x1Qm8yYTNYd3lzWVMvVVBONHBreG43?=
 =?utf-8?B?a1V1SU1FVDR4TGJYYndXdUFVZFJWejJtL3M1K0M3VWF5dEZIeFZaUzhyV3lr?=
 =?utf-8?B?MnQ5VXh4YTdISTVRRjFrb2lDMEVuNkVEdGNHVVJSZGpNaVo0dlJvcjF2clBX?=
 =?utf-8?B?aUxuZVgrODlXZWFoUkZOclZQM3ZmNGpFU2FtREpqS2QvTTN3S3g4MDlySVBV?=
 =?utf-8?B?VkVVZ2JBV3VCLzk0RmtHeXZMZThTWWgzMWM4UzQ1WlpZSXhpWmNhSUhYUWRP?=
 =?utf-8?Q?QvNIS5u6J1utDR10=3D?=
X-Exchange-RoutingPolicyChecked: MdOv8lZG1mwlvO47qc/aKPQIqt13Pkqj7RWJfGxoXwWd6+nAezkVyP6SssPw0POqPfoZWz7AsGQAcG0PpebMOgIOr/2r+0e9NKr3AHAWMAvvl3RtWWxgGtXZUsEBVGFR8NHFPXhV8Z0RqMFb4qBX8BOmpjvF49WgkJc5abvih3Mb30an+46e+FLFeadMk3P0/gsg1HqzWnT4d+Baxk0ZxrP1RCmA/MdsaHgOxrvTE3xKj4bqkgzCSU6+umHv6X/OaeVfJsU5fVht7Z2bKK+mSt1EFh1x15TXVM8f3RT0LZv41IEfNnr8I+I+NRdOPVxEPWGNVRtPv1SMUuut6iFMJQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: de7224c3-f2c7-4f3f-90b0-08df5550b50c
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:28:43.5418
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qmxo/mCWSo+pw29BE2UbwOl8LQWV65l/ojSRIDj4ljYtNDNfi39hAZ+tQTeTpwxfdRcTRB9sBAljDQRa0bh2vvUodkNeqQ4DZTP0LwAI6a0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB618251
X-OriginatorOrg: intel.com

Hi Babu,

On 12/4/26 10:18 AM, Moger, Babu wrote:
> Hi Reinette,
> 
> On 12/1/2026 10:52 PM, Reinette Chatre wrote:
>> Hi Babu,
>>
>> On 11/11/26 2:44 PM, Babu Moger wrote:
>>> Architectures may support different kernel modes that need to be exposed to
>>> user space via resctrl filesystem.
>>>
>>> Initialize the resctrl_kmode data structure and add
>>
>> Could this please motivate why it is initialized with the particular values?
>> On its own it is a contradiction since this simultaneously state that it allows
>> an architecture to register supported modes but then proceeds to hardcode a
>> supported mode. Apart from the supported mode there is also the other hardcoded
>> values without any explanation.
> 
> How about?
> 
> fs/resctrl: Introduce resctrl_set_kmode_support() to register supported modes
> 
> Architectures may support different kernel modes that need to be exposed to user space via resctrl filesystem.
> 
> Introduce the resctrl_kmode data structure that tracks the supported kernel modes and the configuration of the active mode, and add

Unless some more changes are planned I believe "Introduce the resctrl_kmode data structure.."
is what the previous patch does?

> resctrl_set_kmode_support() to allow an architecture to register the modes it supports.
> 
> resctrl_kmode is statically initialized with the state resctrl starts with before any architecture registers support:

Needs imperative.

> 
> - RESCTRL_INHERIT_USER, where kernel work uses the CLOSID and RMID of the user task, is how every architecture behaves without kernel mode
> support. It is thus always supported and active until the user selects
> another mode.
> 
> - ctrl and mon are the defaults user space sees for the parameters of
> RESCTRL_GLOBAL_ENABLE_PER_CPU: the CLOSID and RMID of the backing group
> are assigned to kernel work. They only take effect once that mode is
> selected.

Please use consistent terminology: selected -> activated.

> 
> - rdtgrp is the group that backs RESCTRL_GLOBAL_ENABLE_PER_CPU. It always points to a valid group, the default resource group until the user selects another one.

"until the user selects another one" does not match implementation (it
reads as permanent) or terminology (select vs activate).

An example that addresses the comments, please improve:

  Architectures may support different kernel modes that need to be exposed
  to user space via the resctrl filesystem. resctrl needs to track which
  kernel modes are supported and the configuration of the active mode.

  Add the kernel mode configuration and resctrl_set_kmode_support() for an
  architecture to register the kernel modes it supports. Initialize the
  configuration to describe a system on which no kernel mode is activated:

  - Mark RESCTRL_INHERIT_USER as supported and active. Kernel work using the
    CLOSID and RMID of the user task is how every system behaves without
    kernel mode support. This mode needs no registration and is active
    until user space activates another mode.

  - Set the parameters of RESCTRL_GLOBAL_ENABLE_PER_CPU to their defaults:
    kernel work is assigned the CLOSID and RMID of the backing resource
    group, and the backing resource group is the default resource group.
    User space sees these values while the mode is not active, and they are
    used if the mode is activated without new values. They take effect only
    after an architecture registers support for the mode and user space activates
    it. resctrl ignores the default of a parameter that the system does not
    support.


Reinette
