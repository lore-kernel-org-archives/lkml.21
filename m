Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796852112;
	b=4Z9sE7iTX59jeHD9TYF63FvJ2SLzXHPH3ADm/rkjTz4lrtSdyWDGKlJI/Z8twf/j478d
	 vCUV58OquKqahEMKAk4pjCXCrfMZJsq/kVc1yNl1txZTMQ1+Kj8Zx8n/5zbjavWRqPfDI
	 L5HPH/kp6t1hdhEDn3R+0R8UNjedYcZdsw91hV3WAqpxrobZheWuhGRL/YSl63jQCJUcc
	 ObyI2dJOYEx31Ft/RjSv8riZO+wlQGKl6n/yOHYMTMuZaJxtMVcfr1F8KGSzmEE+XTyn3
	 7cT5+inj1KVAbiTK6aPzKs3d4JOluIRRcfExyJ/PLb22Ip6NXfsyBBO5buubhVY1+eQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852112;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=NrI9DVrzIT8eamnnJOq6hwxHZvHh31/L6wcmVKgyzss=;
	b=Z9gIKy5nTuNsfw58kcueYpogjim3QFhlvxpmDm1a+SHGOIkJtbEsaBRmz/9a0a3IpfN1
	 cjPKXilUF8YQ5rNkp4BqMcPgsl8qAOXNwJcTxfC/HTI6kv0FXKYrixpqHpfLdCD8l5fto
	 OHVIEzNttc0fhIhgLsSasqqlYb5R11ynJSgoz2F/jG59pr7JChe/ohvmkomezyxm+zNhm
	 biCRviPpTwlrQ7Lfwuxh/ZAwkpnRWDQSstotafM9r1zhgSrrwa89tvQLDd28Vp4BvJ3uc
	 vJj/x4ZU+NouWqxp3njxZHl9QCIBBgaO7ZTAOswOML23H8SFl+rxWKCimqb1598xv8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NwaiGUZ6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C08606A31A;
	Wed,  9 Dec 2026 21:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NwaiGUZ6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796852112; x=1828388112;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=NrI9DVrzIT8eamnnJOq6hwxHZvHh31/L6wcmVKgyzss=;
  b=NwaiGUZ6goiTzIxEv3Gszrfem3xSn2ttehLUzwjiS56Kt9E57ZVmt0i8
   UQsRduu/9sqwJm0qLQ0Hbj+B2WK7dL8gNxMY/d2/uvhwdFw3H5ZeXHHW/
   W8fLq8nB1qDW3vC9ReitjERvpMtbaVAe7iaBeHnGNAXsgej75qn+rUIfy
   O614xdN9sFCrdQ8w7xjZrw9Dp3bB57X7uy0gAsE6L7ST0yMcrdCBAQBxo
   L0M8pd0x9Gk1qq0QaqBvffHE5v3AAlnUoKZTRF0Mdh4vthNZCw/9nsAGf
   RnmBBb6VPlNFyuvscgptNkFS7GcCR8vGKCDpNKOq8z7AHpHIp8eKzBo/L
   A==;
X-CSE-ConnectionGUID: caKipLfEQiCqwJilg2SzCg==
X-CSE-MsgGUID: bgo5fjD3TnmhrzmOugHmHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5864108"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5864108"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 13:35:11 -0800
X-CSE-ConnectionGUID: /C9w+zHGT+y4kN7NvsNx/w==
X-CSE-MsgGUID: HCx37M6sRfaebigLY5TFAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15356793"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 13:35:12 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:35:11 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 13:35:11 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.18) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:35:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Oc04ZkHP7la0gJSvGywRpxTvHnbRDbeTTa7pWgo8PDRS7VD4SQpYiB5RxTZq1DdPwXiGVGBYwfnCAoD4a2kS1hRn6rCQOrMEmT1/vl7CGcRcoS97XbzvepUE8loALKsEk7EzfFeHorLAWST4HQMaH/c+yU/+ziJDfK05rP0aswGGaRDynhwLE76GkXQb6j2Gy15LhPR9yDXUCWZldI+tXxS1vDFW8vinY8QeRBS8TKnrOZoXf8KHxkE/t6JkxwdLBtDz8Fr2bsmAKqHAfI+IurrDeMGyWVt95jBUIKe/5HzkUd1E4zBMuXnbPeI5zhCNi30gnfxatquVd8tZILjqgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NrI9DVrzIT8eamnnJOq6hwxHZvHh31/L6wcmVKgyzss=;
 b=nWZSDgJaXwBaJ3vcH9qT9woxeP/d3mXsJmlq2znqCKWLGEJqbLzl4u7BTFAwY+uNelVvk3yjkqwpXOrauRT0dgUibszbxW5wdt5b6kqDj2xzs+QW1irexKeozSeTrwKmYNznqGjnxWRoATUgZ4FnDpyxKqNxUgDWytZyqyn4tqpekKlmd7BSYEO96E/OlmKy4mMlA6JPmlpcdeL7N4Mk/qAGuuFEsOGcD8RTw07hbONLNrSl+JWJAlDUWDQX0GaeOYgetjoVEeTW5EsIsPXO1Oq0we+zIpXITjHWELmia2lXLHdv04uDGuRrkK4fOUETxTYLgf06B9Xdapl1dqZw9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by PH0PR11MB5949.namprd11.prod.outlook.com (2603:10b6:510:144::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:35:02 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:35:02 +0000
Message-ID: <808db408-42a5-4f95-ba9d-7e58ebf570b8@intel.com>
Date: Wed, 9 Dec 2026 13:34:58 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 0/2] ice: DPLL init fixes for E810 timing boards
To: Petr Oros <poros@redhat.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>
CC: <netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Alexander Nowlin <alexander.nowlin@intel.com>,
	<intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>, "Ivan
 Vecera" <ivecera@redhat.com>
References: <20261202211046.3007751-1-poros@redhat.com>
 <20261209101832.1108578-1-poros@redhat.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261209101832.1108578-1-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0355.namprd03.prod.outlook.com
 (2603:10b6:303:dc::30) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|PH0PR11MB5949:EE_
X-MS-Office365-Filtering-Correlation-Id: 65171735-e358-4f82-7701-08df563c4811
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022105027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: nZ5Uv0C513NQF8+sgecnvIcxuqOHp+EFUOWHwYTcxaLXhJZlmXQ2rd6/U/k/IKerCn7vBe0UYOOJ0cgap8/8PEWkdlHiBbEBOpw+cs9chPIDBqauuKHGx6LVfbvwVqqOdQ1QfvGusi7NLp2fkD6wJuwHplr0r2yWznV6unMYB93AwzJz+cfBZntePsYjyy8QFT1NrNBWGagANcym7tTVBN9JK0kAC5iSokHJS6dfHYJMMpVEvAC2zdducc4TpXXwlI3Xtu/RGbSMj1IbtVJdJP+Hr6ZcYsI/Dr+xQ9I6uim2/mwlojOWXBZAo+gTsA9fr2m7etAER9CdNAGrB1RxsBILthVoQslRH6oe1I8vOiW4p58qTMULoAygtI4x6I+FBGxPgNog35DKFqQoTHjHVCwv9js7fOHAmvFRu6MZWsSeW4ss//AReo+uwE80FWD5MUALj6tTWNU0crAxYicntG+uZdsTggce7UaXZQSfWX7SyJUexpzGj90L0XHlPiNw1Cd85XVShKMYuhzcZj8bTdu6HlhNPd7ZTKWJA0AUHFMP8QGIfhEza6rj0wyCCHPjJGqqnqEET+XK0mLbFdEIKxg6faJ5Btph0O+Qc930tDPU5oTG/DX+Ef+1RN2/zu+T
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bnJDc0FiaWdNRTB3RmttVU1XNWR6WnZoVDZaekpFVnhOT3ZWaW8yVlZrcndK?=
 =?utf-8?B?dHhNQjNHd0RaZ3FIKzdPOWJtNGhnMWQxQlpJZjA0Q3UwSU41Q25GTllRbS92?=
 =?utf-8?B?cDloVE41UTJXNENHM0s0Qy9JQTJhVkd5aXRRZjFBaUw2bGZJc2x2azV3NExz?=
 =?utf-8?B?azZhT0ZnVmp1L0JON245elBLbTFEWnN5UUl1WUI5MWVVY1NxelVKTWx0b25w?=
 =?utf-8?B?dE9vcEt6QnNIU2tnM21qMjlDSzJLWUFuSFk1V3QwZWNFenpWTmQ0YUlObXJD?=
 =?utf-8?B?cXFOUVJDcVl3dFc4aFdRUVZueHZab1UrT3lqZWY4aDd3bGtXZkNNaHpZTlBQ?=
 =?utf-8?B?RWYvNE9sV2dIRDlVeHZ5U3dPOXQyViszOXlvVWpjZnZEeEY5QWFHeTRqUjRs?=
 =?utf-8?B?cWRud21nS0Y3YUViRmcxalBDZmxINmIyeWdhdGprdGNRWUU2QWM3b1dPaFFP?=
 =?utf-8?B?SUZEUGk1cTM4emJQN09DMkRzZm9QMGNyZnV1N0VFVmhGeXhqendLTkxnL1Iy?=
 =?utf-8?B?YVI2cnNzZCs3bUJGRW9vRXNYbVhic0laQXJnMm0zQnQwMVU3ZVpCZ2dLUVR2?=
 =?utf-8?B?L3RRVFZ2RmdwNlQ5V2FYR1NLdkJkMS9INUxBZVgwbGtlN0xadTQreDE0cTgv?=
 =?utf-8?B?SkF3c0ZTdVpvMmd4TzV3Y3ppdmI1bzk0N3hOSWFUZ09hQ2dxaXRGdHVTQ2Fs?=
 =?utf-8?B?VGJGRmtjU0JnSlk5LzZYWC9uNFpLYzF6d2pTYm5TZDRpeDlaZTJzK0M1dkZl?=
 =?utf-8?B?Mkt0Q2MwVnh2cFhSaTFSb2RJNnFFd3RHV2RYL3g4QU9QZE5vZ2FVM3p0NnR1?=
 =?utf-8?B?RHZ5THlFdnQrY1E2ZVFXWW9TZmFWTlhSWnBHTytEYS9lZmo1ODVGaU9la3Nv?=
 =?utf-8?B?S2t6YlR2bzRJa2pBWDVFNXUyZHV4TkoybXAwZDR1VWFmMVQ4STRHWWxhR1V6?=
 =?utf-8?B?aFJ3R1RRMzNuUWhvU3VCZjZvTXVYc2R4dHQ2ZUxCWEtGSzV5d00yRjRmUGRC?=
 =?utf-8?B?cVYzRC9id2FLTkRGeFBIaFBERGdieEpLQkF0dnhmZ1RyRVd1ZFB6b05ON25L?=
 =?utf-8?B?ZFVONzE5Rnp1WFhaR25MSU9zWklBNS9RS3FaNjU5V0ZhSWd5NWk5RXJFcEo2?=
 =?utf-8?B?M0dOeUxCWWtTOElSNVdubFZCMjRHTTFDS0pZdFkxZGhuUS9mSWF5cDQxOHhR?=
 =?utf-8?B?d01FZDdCKzN3ZjlEKzhjQS8zUmRPQkNJV2FTYjh3WGhEQTVJQzBNV1AyTk8v?=
 =?utf-8?B?N1V6d1JjQlgraXdSd2t2cnByYlBKS1JSNW9nYlNpR2V4MTg2S1ZveXk5VmEv?=
 =?utf-8?B?bXdsTmR4R1NzRFlQZFhsV3ZBMGR2MEIvRlB6M1kvVmt6S3NRWHlIV2VkY0Vo?=
 =?utf-8?B?VGVYdjBvSUd2a0Z4ZmNyT2Z0eFNVdndPWXM0Mmhwc1Voa1drQVNZVHEyWS9O?=
 =?utf-8?B?RFE5RFR1S3lzSGIxTERoR1BuU0hOdkhSVHEvSm5DcXlHSzYwdStZbE9hVDVm?=
 =?utf-8?B?SkwrcXRyQTdjYnpScE1Pby9yUmlIS0lsZXNLcGRuWGh2NTJ2UWJUWlplYjVG?=
 =?utf-8?B?ckt3ZWxyZ2s2TTRYSUdSYVBERWtMSVdNNjdjNjdqM1doR0RyOUVTbkhQUkQv?=
 =?utf-8?B?VmUzZ2dITHQ5c0hZQ2hxTWFyM051bFo5c2NpOW1ua0N3eSsyalI3MXhqTE01?=
 =?utf-8?B?ZXFXczExYW9QR0xQNFE3aThkem02QXc2L01Ca0VyN25CanZ4eXhqcUdGQnc2?=
 =?utf-8?B?TFA5U1BuOE9wQzdPWUVuZkpxZ24wdjlSSGY3ME9MK2F1aGNiVUVmZDA0bTA4?=
 =?utf-8?B?NkxuMGV5MTdNWGhTVlhQUXo0NUlrRi9NaTdIRHBuOW91M2tNVnZUUk9WWE04?=
 =?utf-8?B?SHBoYjNhWUxSQmIxOWp2ZjVIZjhTb0kwSTdFOUxEQ1pjaEtONExXTFIzcnNB?=
 =?utf-8?B?ZW5CZytEZ05lcEZEWWVHbXZUalVrTTM4eFRML0YrVnB5VTE5ZnkrOUFPV2xU?=
 =?utf-8?B?WUVOdHZvTnBpbVZzQkZ3dzNDNFRjOGtldGZwYklXUDMxUUI4MjMwQW1SOFc3?=
 =?utf-8?B?RzFIaUsreTZ4dnZ3NFZFY2I2eXUxcnRHTVhaYTRQSThTdTJCVmxOdTIxdUNU?=
 =?utf-8?B?bE92T2EwNFJlaDZIa0pUdVJXaXR1SkpROXVTZHpiM0p3eWttem9KaEVmcjNI?=
 =?utf-8?B?OWt0djFTYzNXbzdhRzRjM0tuUjI0a29vd2tGUEE5Sk80RmNWSHhKaXhxdUNl?=
 =?utf-8?B?N3AvM3hlaDZLaUtTSGFVYjRLaHBlMm00WDc0dWFaTFByZ0VpWmx3SkNFaUl4?=
 =?utf-8?B?OUlrODg2RGVlOU5iQlVRMmVYbFB1SE5QNUNvMUppalZrclZkaGt0dUVXRTEw?=
 =?utf-8?Q?1Foe1+q2OQoYZBtw=3D?=
X-Exchange-RoutingPolicyChecked: D3R1jXas11xpqwIGQVbO5492LyiBXF2XfrW0jvQpyb39QDDIKJftjSDGZBSlSeOCzj00ckAucZaIJcfuC6ui9i09kKQV54QS6VdqB1wpV8PdkxbRqi3UBplAYbkbKj91USKPG1oroMGnEjkB0TlY2Ynhj8/LLngDp9j4lIErgPXW09KHt8nxap8/iv5Z4fc9xi8u80E0GQGBmsGPozjM12xkXqbr+gmGonSE7NQ6lKEdb/hfo5jWgwGN9Nd+YQepbmy/pYFU/ns/g2a0yYPZ1H2mr+UI7QNwXr+84oEbKtMGSBZ1rMO0HmFVR2tUDOmgSt3WE8lp5/BQ5d+DnraZ6Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 65171735-e358-4f82-7701-08df563c4811
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:35:01.9426
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0+hyhzmcFcPf335AMK9xx+Le1d0ciHUAmDlAOFhvOsiOjXrfX6POzUicWoWq/vCiHH9OTzg/5CCm+5NEQ1+b5xwIOrNoKryZS/AbSzNwDrg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5949
X-OriginatorOrg: intel.com



On 12/9/2026 2:18 AM, Petr Oros wrote:
> Hi Przemek, Tony,
> 
> this series is marked Awaiting Upstream in the netdev patchwork and so
> is v7 of "ice: fix DFLT Rx rule handling for promisc and switchdev"
> [1], so neither is in the netdev queue any more.
> 
> Arkadiusz reviewed v1 of this one and Alexander tested it on
> intel-wired-lan, and v2 only extends a kernel-doc comment. Ivan
> reviewed all four patches of [1].
> 
> Could one of you ack them so they can go to net directly? If you are
> fine with a series, please add a "pw-bot: under-review" line to the
> ack in its thread, I cannot move the series back myself.

Series LGTM. Not sure that I can change it but I'll give it a shot.

Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>

Thanks,
Tony

pw-bot: under-review

> Thanks,
> Petr
> 
> [1] https://lore.kernel.org/all/20261202071642.2527605-1-poros@redhat.com/

