Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796248712;
	b=QnDmLcl6Mvq2oT99CGOjiYDhfmMCpWfSAw/MXTi0PEu2sqcfXHLB+qtrYA4LsAt0NIfq
	 CiQiVEEnHPcGXeBxxaCaTnCGMNOktYs69Sx3FvLsyiEcon2rPjLvrC2SZNunJc2NMcOsl
	 f1uCQL1jugRMeAlDzUfbCFywycVrfoglx5gkOmBKsIv/b2l+nkJP1bI4qsuU0IlIVE/kv
	 /xspixTaW37y++EqAmPxPkQwU8IEFDYTJPNtyaBh+zwtj+aza/yyjLDCp58CGhmgKL83A
	 2XaGGNxDp7O/dwwUKKf/P0rn4T5dN3wYSYCVAf4ih0J+PWLU58f0Jfh4RwXhu6UPV3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248712;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=ByIaLkBUr49od+Qm25V17Pjv9Hk9Gz7FAHC5tWETHf8=;
	b=rfhwNd61Q3L7qEzHgKZFpBgve8aWk3Qb8l/uRxjvMYeKO4hrIe7i1vK7UhoL5i6e4GxW
	 2/b3aUoCQh1ItSxkO1pAENT87oh/S1kQcMiynUBVmf2SKK9EyveF3HjrD8XEfAQS7rHcI
	 lkBUNTEYk3y6vHU99a5zmdgtoWCGupDS6UlJ4pTGps/Vj8reuyI4uboDJxzZUgX+3bl6N
	 IhVoR61zyVYxR9INRW6BnS2E+ZfLSiL83VtLPl/9tAaftXdlphROG0IVnDzbZzlc/+Jj8
	 LxN+f0KdYWtzYFtb9i0y+0DDfoBkqjACTtMLmB/4HL1/aauR6ya5a+7PvToUVTX50LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tx6KmT+x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEFB606A32C;
	Wed,  2 Dec 2026 21:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEFB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tx6KmT+x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796248711; x=1827784711;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ByIaLkBUr49od+Qm25V17Pjv9Hk9Gz7FAHC5tWETHf8=;
  b=Tx6KmT+x2o3KThZFS6XNehoyM2Iod1+IjVXq070WgtUouaOmLWM0Q0Tg
   JvouLfqrKhdVV/G1gwd+fUhY3Cv6YpjyMPByBQ1WaVhpepQNYdzBUB4FC
   F8+vKDgPUiCZ6JZogdLi7GAD1D45MsGOrFGy6SmaIXJzFaJ6VQjuiNgBp
   noiE2ojcZZk1BXMcy1byu24a9Jxbv9pbWVFguOCfVD458WCZo6gdKvzjd
   YCMrlZsSvKW33NiaU8znVXshpJBnFQfG8YLaiPLhBoQyX9VmpLVr+QAML
   Vz71gu57Ie1LVhDxrpVKZU0Z8m0QnIaN7RnW+I293POzqqi0I5o1Gz270
   Q==;
X-CSE-ConnectionGUID: TTmVCq6ARFe4vLqaXd010w==
X-CSE-MsgGUID: 1HoSMZCQTzO9MpwWBjylhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5192941"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5192941"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:58:30 -0800
X-CSE-ConnectionGUID: LYgJq0QJS1W3htvLMagLfA==
X-CSE-MsgGUID: CtyDal19T/6iaAW0PqkVuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15283768"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:58:30 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:58:30 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 13:58:30 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.51) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:58:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OzSq77ucwb4+AYzLn/9p8YiOdq8hRKYD4gz7+kA/7AteDb9jm1KYCigLdE5eI7cGL/ylBbiyYDOSbWUdFnnZgN45ECJf8UvdbXnRssbZhqIJBMjGuZFkOkvQeUGHFbOLe8XCy5nEtUHfxpcFmy97IescpkKcv0qE74m1hDRHV039O+5PyLi14pJz98PrdyhDq3dagFACdpPZqlsuvYRAIOVDijMurayn1+XJwnHeuapgLMJHgB39MRYH6XYSpmndEu5Ibn3RPFmLjtojJ4erz2Xramy2e5Qmu5jaJHbIhrxWQDs9mm79jNvXAmGRvz/xIavMn60eqwivp2xadgGlpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ByIaLkBUr49od+Qm25V17Pjv9Hk9Gz7FAHC5tWETHf8=;
 b=R0CdSpc71v2psfkqDyzs3eQX2Oe0Kr8CyoZfUXxcypoFHRulUBEn5jBBE8llxuGLiu6EVcaF6RyxOOssCSfdeePuSDeF/wGzPSUOFDHvSdYT7pMNIemAJHD7QJz6y71wGrEVKPrWPSah2NlnCeHIzJgWUa0nbVx9lZqUchpq6CWqGQ8vOo4wMoNDEoCkuE3Bz62+UkGk3LJWszk1oB8GrShLIG+QGlnJNc1S+Nk4nhwJao/5jgKpRIJ01j48js/hrW02h877XzNwB4feCogdlw4ZkCWC/FVa0MHTKcdQ8yRIE845QQhoxNWarCqIY70GYwNzWs6o1LxJG399lzUmkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by LV3PR11MB8579.namprd11.prod.outlook.com (2603:10b6:408:1b6::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 21:58:25 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:58:25 +0000
Message-ID: <2664f155-5266-41d5-8062-b1f21b71751e@intel.com>
Date: Wed, 2 Dec 2026 23:58:18 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] e1000e: rename init/exit module functions to avoid
 confusion with e1000
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, Filip Balluch
	<fballuch@redhat.com>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>
CC: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@google.com" <edumazet@google.com>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20260915122639.64936-1-fballuch@redhat.com>
 <IA3PR11MB898663C59013D40EDCD7A386E5B92@IA3PR11MB8986.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <IA3PR11MB898663C59013D40EDCD7A386E5B92@IA3PR11MB8986.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0017.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::7)
 To MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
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
X-MS-TrafficTypeDiagnostic: MN2PR11MB4645:EE_|LV3PR11MB8579:EE_
X-MS-Office365-Filtering-Correlation-Id: 3b6dc737-aed8-46f8-1d9a-08df50bf63eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|11063799006|261022113327099003|261009223027099003|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261102123227099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: dIZ+dKrYoZYfswmw0sCvtg+sIJw4i7ZHiIjlFWr8o0sO6OKtb21DvjjNLICrggI6E9+qrRDpPomdnR6EFdN0lF3g5Kk4BRh8tl2i/OgfgZgZF4bfBQyJJQrM3ECG5x6cGCsEgoMvrTjgxpE9RMNOXwIuU45pZ6PMkaNh85eBumwOgPg8RgZiTYz4nuTc/SMToH5/4tlBuN5ECUkMRAKDvj+9gaJQprEQFi2ypqWuhPoFNkaipU/U2Qps7E/JLPWGI2guXVSTw6UnouZ7Qoj4rMrr4ROM3MSjgPK2QXTh/hHU7o4l/HwuWNoIEim25JrBzgSFmxpD6sJ7i53qRxGU3ctBbpxQxdVe5SElXmRtGWNIyTUphDGEysqs5/36EN9gqhkgu8W5HtYQdEy2ZhyTcc5FzVJ6F2gQRvY2R2iOyjAhecNbRqFKgpA4xP/tE0gTkWmVc5GvVK1RuceGB7/OWEC8mt4R4uHVg7w7arNwNvhpGp8hA8nytQ6XsWfrdCoDEz8xRbp69ayGxqyTYdIxoHA5mKr0OKVgf7oRUSHsVBr+UUYxbJNR44NhWGaxpkKeypAcHKKNxQ1rcb9/ySOy92UihY6gK2eLr///1QE2QGBkcZWOXKVXXr3ke5D8i4ff5imJQKRObcsbDU07TBtLYjJVxSzD57DdwF+7bbOiaG0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR11MB4645.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261022113327099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SExVcVZGcU5OZ0V6bUd4dkZGTC8yVHBhTkdRL3NxQU4xenlZeUlzQTNWVWxN?=
 =?utf-8?B?UEtlZ3Jjd1hIOS8vR2JBdFBoS2l6Q2I1SFZacTlaVzFvdlVwcDVzQW8yRXRM?=
 =?utf-8?B?cDVrdEpnQ01CQ0Z6Q211RFBnZUFtY3gyUDMyck5xS09xak9aVzU2TzZPa2lQ?=
 =?utf-8?B?R2dveXdwWGRrcis0QVJ5cksyMzVrbEtWV0J5K3hiMFJoeU9VUjFXRGtSZnE5?=
 =?utf-8?B?MTFEcW5jY1JZV2ZZd0c2R0VRV2VUQlNTdFpNTERXTmFobjRETXdmcDNjOHFE?=
 =?utf-8?B?bnZRWC9RN0ZTcHpXbk1hUWhwcENxVjFPY25HRjBjU3ZpQmVHcnNRZU5MWUNF?=
 =?utf-8?B?a3VnZ1FGR2xFVjlhVyt6bEtQMG5vSEZYajhpTzM2NEE0MGhONUlxSUpUM2kv?=
 =?utf-8?B?ZkNrbGZ5UEExUkFlL1JkSmVFekhJbStnMHdKZ3ZRSk40TGxFY21PNzJ3Rnlp?=
 =?utf-8?B?Qk5nY0FML1dkNnkzREd4TnF3YktGT2dHUkpMRUptUVRlM1VxQitZRlhBUjRk?=
 =?utf-8?B?VW42MHRWcDJMNDM0Wlo1Wi9VbERlVCtSN3VMTXNCRFZjbVZBUVl0SFVPbmFZ?=
 =?utf-8?B?dW9vSFdHb0xJZUZtekdDcmxmRjE0b0JNZDZzUXBneDBhTkpMMlJsSmlqMTdQ?=
 =?utf-8?B?aUpmeUdFNGsxR3ZHTkJUWFk5aWp4NWhaSnlyenNlS2Z3SE56L0tVRjRUNk0z?=
 =?utf-8?B?NTd4UDlPYm9STTAvUkJCcDFrbnlMRXhYYmRGdDhaNVRtbjBIa3krTlAxdkkx?=
 =?utf-8?B?ZGRLWFhNL3Z6YmZoa2RaT2sxKzM4eWYwYjRlY05RZ3NYSE9LdzV2eU1CUmdT?=
 =?utf-8?B?U0tuRmlQZ1JiUmVjcFRCZGVjZ1NGUUtzZ3ZOSXZvNFNTMnpZNWt5RlZnKzNE?=
 =?utf-8?B?cmsxb21YeHh3QTBXejFJa3JhVmI1SVlTZDRzRHpWZnAwbjdIVzIycTRWQWhU?=
 =?utf-8?B?L0gvdENxTHlkZzNHVjhzME9xZEkvL252SDBVN0JpTkFRbzcwVUlMZnZsUXNS?=
 =?utf-8?B?NHVzYnY2L2pBUllzZHFIM3o5RzdZZFNPSWRsOTN1Y3FEU2d1Wng4MUwzTHBN?=
 =?utf-8?B?cVpLMThEL0NkY0N5R0xnbVd1cG9Fb094anhLRWlpbmNja0tHdUhaMzB3MkNT?=
 =?utf-8?B?MXg3dEVtMExUZnVqQUpXQndOOCtuS0NxdE4wSXVwRjQzc0M5enYwaU1tZHBB?=
 =?utf-8?B?Y1ZRaFFUTVFSbnlJb0YxTjM4TlBkb2VRcWVubzVFN2VENTJNYnc0bWtRTVVR?=
 =?utf-8?B?NzRxRisyVVNhTmRFQWJKRmRtaHQyblgxRG1kSDFCNnVLU1kzSFY3c3dVcjFC?=
 =?utf-8?B?K0p0SnQyWWtKWVJvZ2JZMmJxQ0VOMHZwS0RhWUpSWm5GSUpEQ24vNHQ5dm1t?=
 =?utf-8?B?a2hBc1VmRDRoWHM0RTloR205RUtIT0N5RUlXWnFyMHBQa1JVWjg0S3d3dTFj?=
 =?utf-8?B?L3QzTXdxd3JEOWM2akw5UUZGZWtXQ1RXWUJiL2drMDdCcnBoVUJja2RHazB1?=
 =?utf-8?B?dU9yaklKQnJWUFQwWU5DRU9TLzh5aGF5ZEVDcWp0V3pzQmwxdCtqQTY3bGtJ?=
 =?utf-8?B?aWpESnN5OWhRdExQd216UXI4aXN1WG1xQnFnVUF2V2FZeCt3b0lVVjJjU0dS?=
 =?utf-8?B?SGJZNVRZVEk0VFJIbUxBQUVpUUVjbzJiNndZNkthVjdmUEh1bFJHVXpYR1Bw?=
 =?utf-8?B?ZHhjcmdkamt1c0JINlVJSzUwcmJLWVhQZ3lsQVp3TitnYmtFdlNpYmRJUXcy?=
 =?utf-8?B?MGEyUXpTYmdtVTE4STgvM3RNSWExTHZMaDR2cnE3eUlIZnVJdkpVUDhROEFQ?=
 =?utf-8?B?aTlqd0dtaU1mVmR5WDJkYkpzRXNhZEl1UUVwbUNaZ0o2c1dTMjZUaUliSnBH?=
 =?utf-8?B?Vmx2SXhReWowMU9aQjlhTUk2NjFudTFsMTRTWkNBZ2lhRGlrYXA3OUwwa01V?=
 =?utf-8?B?SkVDU0lnUDRxQnhIV1hpY0pXSmhqeVRScGxReldTYzI3d1VPRTJsd25iUzho?=
 =?utf-8?B?U0lScmVCbGN0bDQzS29VTFRRbUVEWW9WZ1M3bDhIdjhqa0tXb1g5SmRObkpQ?=
 =?utf-8?B?UUpIVjhHaUtjdWEvVUtmZzJlMFBSRmlIMSsvak50NU5wTTVPRFN1NlVzQXhs?=
 =?utf-8?B?V3RsN0dtUUNheEtXMXJETzRPYmpQZWpUQzlTSjZ2NUtUa2EwYTVCV3MzOVk4?=
 =?utf-8?B?b291QXhMbk43VHRobVlOUi9vUDBLcW91ckp6c29GeDczYWpiSjJWcmVsYzRF?=
 =?utf-8?B?YmtRQldHZWxFZXJVNHZ4YWo0ZktLWmowRkMvRm5GYis1ZktvNG4ydGlkRzhV?=
 =?utf-8?B?ZUJ0SlVVTncxbHpJNFhXeFZ4cHhmOTNocXFYTkpIU05JZWlFRmRvZz09?=
X-Exchange-RoutingPolicyChecked: WRVunA2Z8syiW6uS5KD8wwOtV3ZJyhBO2QYK5JsZM2lAcu5mmTMr6/cwItdpfAZSKpRyMpDOeVlRWVegURsIyOeI2vtv18uqi1WMAVXY5ArcC3Hr/msM8Dxqb2Hd4I8t183ZesfsBUSABP8qhRswSWX1TL8uaPhpe2ZJ61nRToiHWnbJPYnc/bsUuYdBoKGBeL8Mnzdh1WAR4b1DOVKhR5dwHTlwiJDj9226QBUI2H4qn4TZC33BGyIA313djgU/5ly3I3De5y7ZpuHMEm04/LkPa3GbFR/SBG3n6JfcHD82C9qxgold1ttmmzRICpTHthu1+PxHLZgBDhe2a9LKjw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b6dc737-aed8-46f8-1d9a-08df50bf63eb
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:58:25.6763
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wPsuy8hyhhxCSoylHmDpeqsvTmSRQdplJC0cZtYWqpgtekEdZRpqiP8Cr8R4NOAsPLWsXNA7ruQg6aYcI8PCM6KXkkKzJ0EWfA6UY01Fp1k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8579
X-OriginatorOrg: intel.com



On 16/09/2026 9:01, Loktionov, Aleksandr wrote:
> 
> 
>> -----Original Message-----
>> From: Filip Balluch <fballuch@redhat.com>
>> Sent: Tuesday, September 15, 2026 2:27 PM
>> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel,
>> Przemyslaw <przemyslaw.kitszel@intel.com>
>> Cc: andrew+netdev@lunn.ch; davem@davemloft.net; edumazet@google.com;
>> kuba@kernel.org; pabeni@redhat.com; intel-wired-lan@lists.osuosl.org;
>> netdev@vger.kernel.org; linux-kernel@vger.kernel.org; Filip Balluch
>> <fballuch@redhat.com>
>> Subject: [PATCH] e1000e: rename init/exit module functions to avoid
>> confusion with e1000
>>
>> The e1000e driver uses e1000_init_module and e1000_exit_module as its
>> module init/exit function names, which are identical to those used by
>> the older e1000 driver. Rename them to e1000e_init_module and
>> e1000e_exit_module to clearly distinguish e1000e from the legacy e1000
>> driver.
>>
>> Signed-off-by: Filip Balluch <fballuch@redhat.com>
>> ---
>>   drivers/net/ethernet/intel/e1000e/netdev.c | 16 ++++++++--------
>>   1 file changed, 8 insertions(+), 8 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c
>> b/drivers/net/ethernet/intel/e1000e/netdev.c
>> index 844f31ab37ad..2a4cf75bce34 100644
>> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
>> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
>> @@ -8203,31 +8203,31 @@ static struct pci_driver e1000_driver = {  };
>>
>>   /**
>> - * e1000_init_module - Driver Registration Routine
>> + * e1000e_init_module - Driver Registration Routine
>>    *
>> - * e1000_init_module is the first routine called when the driver is
>> + * e1000e_init_module is the first routine called when the driver is
>>    * loaded. All it does is register with the PCI subsystem.
>>    **/
>> -static int __init e1000_init_module(void)
>> +static int __init e1000e_init_module(void)
>>   {
>>   	pr_info("Intel(R) PRO/1000 Network Driver\n");
>>   	pr_info("Copyright(c) 1999 - 2015 Intel Corporation.\n");
>>
>>   	return pci_register_driver(&e1000_driver);
>>   }
>> -module_init(e1000_init_module);
>> +module_init(e1000e_init_module);
>>
>>   /**
>> - * e1000_exit_module - Driver Exit Cleanup Routine
>> + * e1000e_exit_module - Driver Exit Cleanup Routine
>>    *
>> - * e1000_exit_module is called just before the driver is removed
>> + * e1000e_exit_module is called just before the driver is removed
>>    * from memory.
>>    **/
>> -static void __exit e1000_exit_module(void)
>> +static void __exit e1000e_exit_module(void)
>>   {
>>   	pci_unregister_driver(&e1000_driver);
>>   }
>> -module_exit(e1000_exit_module);
>> +module_exit(e1000e_exit_module);
>>
>>   MODULE_DESCRIPTION("Intel(R) PRO/1000 Network Driver");
>> MODULE_LICENSE("GPL v2");
>> --
>> 2.55.0
> 
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
