Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797628152;
	b=hruu58U/sbIcIvuiBwalOi4tOV+fmPEc+va3p1xOgTevGZXxD5+Bowa7EZopWxFbZldA
	 D1PcGnwjfN66Jj3+ItF4jqZarLsig8WHTH/CCKv990piHStPCCkLRmKKJJlcarvrVN85+
	 WgNgAOcpVPYHBerClWanupfnx3FoeTlFkpfbkYacDrBTBhHNm+W89bCUbl1wjkIcrlF6O
	 zWjvd2imrHAtz+lCdET2Sox38oOC7nYGt1mLos2rEP4lQbduVnR4n/ztwsd45GnBKIQqw
	 I4HYqrrHf7r3zeS3FCJQNywH6561c2wCgHLZ08X3/aGLLkNaYGPQhtBHQYVnHtw/tiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628152;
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
	bh=xN5SGQ1UcbET/+urORuk35dw5YXUYTNCzwFBHIyp1Ow=;
	b=0tbV4pD1HJEC56trtd4/Wg6WMg97M9uAzCwQoJXqro5tilWpHWYn5YIXwnMA80EANx2+
	 MD8RWFrTgPFxIEEvO7W1n/x/Gib1rg/rWly5Rbsm3qPluGwsu0a/jQrJggy9m6Yu2gKuV
	 4FSjeE0ITQg0+1i1rqh92h5Oh+HrulikCvvmeJQgFUFyLkudUenWFnujITLi9jWvfs9aY
	 1bne5C4YrE0t/JVuz5Jv6mplYRMtkxOOVB/okBrjuhM1QeJa0/HmA921yCrHzMOJWTsks
	 xuXjk+HMuIK0ESw3M/2F6XKmV7/wIALZzzc6KjCpHT2nByLOQGVUCIbCd50qw2Z9eCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NEicPMTb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72417606A32D;
	Fri, 18 Dec 2026 21:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72417606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NEicPMTb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797628151; x=1829164151;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=xN5SGQ1UcbET/+urORuk35dw5YXUYTNCzwFBHIyp1Ow=;
  b=NEicPMTb9DrD8ZmRYyGnA3SawXIa+KgjiQ8TqewhT0LCCpuW2xD9KFun
   9u04v6HJFPcytdDder/W1WWBeyqRbV36EdPm8/SX/ed5SwQoc1Ax8LQpn
   w9XwNpqvOaIOrWg/3HtoOb0uxKqcYl2q7xlsJIr0p9uPLLeKTQ7f3ag6L
   Uw2eP1DMKPpcSuWpZcKgh/oR0IGgHw8ZdyEs1ird+U/MRGXWNovtZy5D6
   lunpYZZ00o5ni140MOf9lgItQ+c3BTdK3tTe3QMYXjoAcxgOZiaP+JyOm
   VhtngXjOLYrYFud7mT3i2GomDwNeWSBscdqVkfwMNAs8CQaMQIazvV4zQ
   Q==;
X-CSE-ConnectionGUID: eoBwZB/qQyWpEqnTP99eQg==
X-CSE-MsgGUID: zIRFqBnORwSe30IqZHVyJA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6807433"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6807433"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:09:10 -0800
X-CSE-ConnectionGUID: 8T0AirZdSdOtvpH6ZHJr7A==
X-CSE-MsgGUID: 1gkImAh3So2INzn0yL7wKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="20087515"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:09:09 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 13:09:09 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 13:09:09 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.2) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 13:09:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KlrS2Dn7LILLxLSgkxj80PwR9TYzU5NwZdlHVg6/DLmdEz7PsPrW8TCSNfGRGFfjjGQ6YeGO0UAZ/OLlB6oKdB9cyuK+slrhkneC/wIeChvBME1wMOb7ZviyoWOJX+I8TayUeFw0ASycY+a15P/3l3hRbXMNSVLHexy5jAQ6ywRKmZqS/rKxp6kR9JqUsfMjmyGqvzuFDEYIPffsJIPOW8XyG7GB/ivMCbnVZomKDX4mY5eRE7F9s/zIenHxpyBvN/0WSj4ci884JKgHhaSZquN3IJWpD6Mq+uDchPl7VVdwycoCjJR4SZK+bmAXZWmmWyVeB0OLryNZvNDTWSs/KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xN5SGQ1UcbET/+urORuk35dw5YXUYTNCzwFBHIyp1Ow=;
 b=a72juz0EQAzHB04PAImYa3FZ/iIiWHUElVGr4wnKK3bdtSEeCmvvq16Dgs6LKizEVqfKpfDFa+TgwZ+JQTZIOAWtIeqiXo33QWzuzOI8InBD+kPvZVE2fmmxWBTGm+iZ1iL2ky13Cb8oOED+7UoLk35pXD6D/ojkQl9So/VecgTu/aojWmv5VB+vq0AE1pIvgsax4FgNChGxM4LA8ZL1X1SZFesxYdcYeCl8hZlBmrUwgwNmyqm4uCo5luToFF12OhvgtFBaIbpnmHfewJjWxdWWgQ3vKD2qLmkTk4R2+B7Vbs326nGMNiqw+jp27otCYsiZwPO2G4hhwBJOvN/VOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by LV8PR11MB8536.namprd11.prod.outlook.com (2603:10b6:408:1ec::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 21:08:59 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 21:08:59 +0000
Message-ID: <98d324fd-9c8e-438b-9ccb-e3c4598e4b6e@intel.com>
Date: Fri, 18 Dec 2026 13:08:55 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and
 PHY type dump
To: Jakub Kicinski <kuba@kernel.org>
CC: Alex Guo <alexguo1023@gmail.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <179670319189.1332326.8872307673988752534@gmail.com>
 <fb49e96c-1d94-4bc4-a57d-5c1a7ca35cdc@intel.com>
 <20261218114849.7e7887f8@kernel.org>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261218114849.7e7887f8@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0367.namprd04.prod.outlook.com
 (2603:10b6:303:81::12) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|LV8PR11MB8536:EE_
X-MS-Office365-Filtering-Correlation-Id: 652667a3-37bf-4a2a-26ca-08df5d4b217f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|4143699003|22082099003|18002099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: Y9tQpsel0wyIMeKDHdec9IVwJjhNeW+mVYxlLkcZNZvqnDb2GvH+ckBcuuQ2rTDgS5Tm5Xuiz3aMI6JtfMHw5M2Bfu3yfLO4Y42duA2Zmpl2vcIqL5nsoJm8NhsTUmNJdvrAabU9b3SGdbQoGJ0EtrQCG+WJuBX4xBdjIBzY8aAiwFzYOJ/MymOuyc0jJkjv9RGxThHep7WPvdpn6vtOSziaOnVjjCKeWVk6do0LTRqvaxCoX7qn9gCtnywAzNaFSPuq/Xp8BXWjQeO/Tn1QEe/h5/kVUab9YErAJVqshIbjimv6K9RyhVxsfI5l6Hecml26jpArnEX5MvA1w6EDJtpiLyEUi3GX4+a6CL4k0fmtIhvx5OTZ+bDP7I2Iq5WlJ/wQ1a55iaHzsll08LV0cHa1rJCBwTUpEuT9GCyDE2BKDdBdE7PGKYw93olLVZ7o9otmQxxp7hpsDMd3qxuLWXreiRy+iPURmHVWz+iaMqFuHS29Clie5Tk9+vVbjJU9k2xpyS1OMgFB9SDUZOqBtqF0aDt+Czk3e05GQqryrqiBgMHngX889RhF3EmfxsEer2N7mY8EVDUh/cphKU80DgXzuUy6PWsvC8FGTLcDLEkc1RsuUgqcmF3RF5ZnXZcO
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y0VoSFMxcVdJVmlpejFiUUdWTkpQQSt1OHFjaHFuOWpxTitFWFlDc0dUUzdw?=
 =?utf-8?B?VGk0dHBBODFmbi9Wd1FRSGRSZUhFR3k3RndtRFpxYjIrU0hRaFNJVk1HdnJL?=
 =?utf-8?B?OGtXbG1UUy91bDJwaWs2M0R4bEQrREU1ZjF5VU95UytobFoxMzlOL28yQkNu?=
 =?utf-8?B?RzBrSWtTbUlpcG9sL2M4elAzZ1ZoSktWcUI0QTBEb2FaWiszbklmenp6bVVN?=
 =?utf-8?B?NDVRK1F2RjlhMDVhVDBKV1pHOTlMS3RxUHdpcTNwNFQ3dWFBbGJGTmJiKzVh?=
 =?utf-8?B?SkJaS0RKbnUzeXI5OG5obHd3R05mMW5oZjEraEVBYkNaaVBXRitpRStpMy9z?=
 =?utf-8?B?RVAwTHkrTkZ2Wmhvd0FNa3dwNU8rVXJMMWd1cDJrYlUxVEJyQk16U3puUU15?=
 =?utf-8?B?Y0Q1bVc5b0NyNC84b0IyUXdhMGI3TTZNTWNuZUd3am5hZmRhTzROTjNQdGtT?=
 =?utf-8?B?dGVJT3puR1FBT3hRR0dBZk0rUE9QZUhjK0ZDWUs3ZjZHcXVBR0l3V3dySkZU?=
 =?utf-8?B?VGNpR0wzQUNzbExuMjNUbktIdmFuYUpBb0dpY3YxbGlDZk91UVNDMU1IazAw?=
 =?utf-8?B?L21hZmFCMmQvYzVpWHJyZnUyNmszVzFGTDU1TmJ6bEIvRlowd1R3Y3lURzlE?=
 =?utf-8?B?OENxUE9iSXp0SWI1cUl1eHQ3WU9JRDdrTVhqelIyVUpzQkZpMUJmL2taT0Jx?=
 =?utf-8?B?bTdENGsxUXB5SVVqekx6bUxqOCtkK1hSVTZZSzJvWVNsdHIxTW1lcnhmOGhS?=
 =?utf-8?B?Y3RwTnFlV29yUEtOVUxybG43NUlTbzA5Q1dEQ0RHZ3FPbXhoZ2o4SHBvVDhQ?=
 =?utf-8?B?TmFrRlE0ait6N2RXdWdERk12bE9XNm4vSWtlQXZEcGh4QUhaV1QvWUI0QUZY?=
 =?utf-8?B?YXpNa29ySWg1QTRGZnFZYjhlTDB6dE9SdStQaGlpMS9ybjBFQnNGT1RHSmpk?=
 =?utf-8?B?ZkdIR3ovdUxNczNzUzVaUkJSY3RRR0l4SDdxMm41d21zR2w4amNWdzRqR1kx?=
 =?utf-8?B?VmNZNk1EMmcxOXdvcE9JbldwUFEralk3WXdmYUJjR21CSXdLMkxOdkZNM0Qw?=
 =?utf-8?B?MzBrWHoyUzVPSThXd2szSG1CZ3hOdHRWODVMREJ4OWl2TnlZbytFcGIvemtH?=
 =?utf-8?B?M0tOWnkxa21mZGRxZk9iWkw1S0NMU2hCTEhpRStDZzZRSmF4TEJzY0k2NjdV?=
 =?utf-8?B?bjV2TzRoajFVc0sreXd5Y0RKZ0RQcmtnZDVBbE16cUtFTmRsS3prZ3drYWJa?=
 =?utf-8?B?WkpmM2JGSVU0YW9teXpkcXMwS1lKekdIUmNmL1haK0oxNmtLU3I0Z3phTVBP?=
 =?utf-8?B?Vk0wRWRtVVBSeSswR0hXUjh2aWVpU1M5Qk1ETkZTN1l5SWFKQkliRVhQU2Fs?=
 =?utf-8?B?VXJiK2lhNU45R205REFmamkwMGl0NnlFRmluZFNrcjErdjZlSnJ4ZVo1NGg3?=
 =?utf-8?B?VFVpM2hkNUVYMFM5eWZ2UThIdUVYL2JQcU8yRmJmSFVPbFgvSUkvajhSU1RC?=
 =?utf-8?B?eEdOK0dmN1lmdkxNd0FjemJMZ0c2bkNjdUxWdWs3Y25LTFJrTFVxWVdwQnJy?=
 =?utf-8?B?bTBGM2JsU0lUeWdMTHh1K3hnSElOYXhqNVFoT0kvTndjRlVUV29uTW85OWE0?=
 =?utf-8?B?N0didEptZ3E3WXJGSzRaVDNtYld5QVFVNHdSajhvTkdyK25qNGJPUW5qRUZT?=
 =?utf-8?B?REgwUkp6VFVIdlNQNkh4MDVFWHA0NUUvYlFKLzRqemUwTmhNVTRPVWIySFFT?=
 =?utf-8?B?N3MyRndWZE50K1FyVkExbXpTd2EwVU0yS0lvaTJ6Wk41aEc1OFMrNnFDV0Jv?=
 =?utf-8?B?Z0pUSTl5NlZydi9lQi9XM2pDak9HSExtRUFUK1BuVThWOEtISzlCT1dnUHkr?=
 =?utf-8?B?ZHdYa081TFhscUJoNHVoRE4xMEx0T3dFd0RIQll6aDNLd01DNllibmt4R2h0?=
 =?utf-8?B?ekFnS2tmWGJiMjY5UGlwMUR1RHRLYlQ4QVJqVTcrTUhUeWtSelVwTUhORUg3?=
 =?utf-8?B?M2loMXVqZ1FKQ1pYYkVaWlE1Ry9CeG9JNWRhOCtWNjN1NjRPaTVseERDbjY3?=
 =?utf-8?B?YTdwUzJzdGsxdjlacFFSdmF1emp0TzIvajlUQ0hzMTZzTm5aY3BNTnI4UlFs?=
 =?utf-8?B?TlJoZXVYRGh3MjdJcEZIVk1KRFduOXB2TGcyazRNLzNQK3RPZGU4SnR3TUtO?=
 =?utf-8?B?U2pXQ0N6Qit1YTd2Z1NLTm1SdWZZa1JjVmJYdWlKZVA4MTdlcXpaeS80TzVB?=
 =?utf-8?B?WDZpSWVWRTNQaVNobmpMMEJPWG5XUkZEbVp5Y3g0MFRiblZZeE9kSVJDemxv?=
 =?utf-8?B?U041UUFtcjRGZFVXbjBBRVo5RDRzY3VhTGRoUmpmU2taU3pIck5mQWlZRHp4?=
 =?utf-8?Q?in4Ge9YV69GvMzHM=3D?=
X-Exchange-RoutingPolicyChecked: H5jfo0YN4KRzTi9irFCyXjlNylGCV2Eg5By3jVQfslKjBLJOdkSXIuSVkR4F4uJSNKJm+IHrfwihLYm3rjTFioplE3oh7Tz4fkDE8LN4vH6kHGIB74V8HJ2UgyJnWgZFHDTLozJk6XqpVJrGIDOlyp6GM+12+ZqtOmQxvdH6Y6r5OJ+DGGHM5+JxOMFdNkKvcrzi9GHS3LoYKW+JAzDRwVyVcF4crcDgibr/Xt3yoFJmjgqqeQBdhBrowC5UO+XmJclV4xrxvnhEFaGqStwa9EKFHc1goA+75WypFQH0cgxMdyFkLLICq7lv4DZkd9v/zBslUNplhJ62CMjLWS0lLg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 652667a3-37bf-4a2a-26ca-08df5d4b217f
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:08:58.1938
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uflvJToEZRSlGFDmpiATPepWKdWtV+WLJQROjfsw1DZz2lsIBvAEPb7AHrlbOTip/wxZB7WH82R69ZiE9UWt+Gt73+L6MROpxUtcwyvtbZY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8536
X-OriginatorOrg: intel.com



On 12/18/2026 11:48 AM, Jakub Kicinski wrote:
> On Tue, 8 Dec 2026 11:04:36 -0800 Tony Nguyen wrote:
>>>       Changes in v2:
>>>       - Also add the 200G PHY types to ice_link_mode_str_high[] (Tony Nguyen).
>>>       - Drop Alice Michael from Cc; the address bounces.
>>>       - v1: https://lore.kernel.org/r/179665804477.1184304.5098156870738807181@gmail.com
>>
>> Thanks for the changes.
>>
>> Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>
> 
> To be clear - I don't think we will directly take patches tagged
> with iwl-* Please take this one to your queue

Would you be okay with us asking the submitters to resend acked patches 
targeting net?

Thanks,
Tony
