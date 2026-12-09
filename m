Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796779180;
	b=giNPO0OqssLd0e+kFlZCeJIxpGlcg23CRIrk61bG8M43Wt2K31mzJqq86OcKYXcmbktQ
	 LHppd9ou2WS8AtRVrqGtMBVZcJpcZo9QxpfAtd0wEqA8+Ou8iNcvuT2ayDHAAJuE9XcL6
	 DJ3swWk3JYG3eV4Kd1IM+y2yWPuFzE9SR6HVucSYbe3L3L5mjeIjT282vXrbmC+RVuLB/
	 bEM46j6u7DM6sNJqgN4TZAHO4sXLDOGxkp5AQfh6fU8QNRyN4dxHsY0iCmrRftr2SuxXU
	 +FT9Wbh4DUOQRNJbXgF+BZlwhpER2nSBgYbR5+gqnBl9YLSRPn3oB7DuVu9z/35g0jQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779180;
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
	bh=8PdDLFWVQXWfck0Wwaa39mJcbu4q9/V9kzbT1U1soDo=;
	b=OXtdnS8IFc0n0xW5hbossIVvvp3VbAWvKlVuFx47CAqGy0GBj8FbV6CEQfpjukqvXVwE
	 5vekdp9svvv9xIDJ42t1IaLIQeZ8SbY5M2BoIMcVlgF5cTPYsKw1UfeVBI3+ebnwlFqxY
	 OA4kpSYhNakbIRESGyvhWJD7hDMPvHqOG4KPRCC5fJOOd9YWP+oDXI4iN0o6ueuLl2TGj
	 cxRPrUHtf0FFuqhIwXCbhiBCtSw4V+8sLJPhr36/Q6Es9uGTlDvNVYpSuPLK3gDYU/FUC
	 L1Pw8+hakSdjLOhNmvmSmmeRafPLwx+dOtSNJU5hDkz7pSmg/EJzOIxMvpl8KFAroIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Db1l0w1V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEAB606A31D;
	Wed,  9 Dec 2026 01:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FEAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Db1l0w1V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796779183; x=1828315183;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=8PdDLFWVQXWfck0Wwaa39mJcbu4q9/V9kzbT1U1soDo=;
  b=Db1l0w1V1j7TMYm8qVFfGyKA+AFm4QVw83ZGRLhjCzZn83PEwEtZhAiF
   7qelJwSeACZgab4LT/nn9j+mV4FZ4oKeOZe/MbYvbOz0k5SVc9eSNsJgx
   tOH8tclPUiOMtNYlthA85EvV6ld7zKVAn363mL/4txcavaSCfOdYijiZr
   HFVLYFmwyefN3eXMRfD/stULINWzVAk6pKGBZlt7PLATEXNDuAnjUfJrH
   x0AqulTghgh6a16b4icUdPL6cR+kd4RHXV2nl77KH62lZaRSjSAdQZfFs
   GTJx9wJ68Dz0HyrUd/UWQjQCs3YfIe4pfX+QBot0OwsKv08HQvkas2Btv
   Q==;
X-CSE-ConnectionGUID: OCRFnvCGTiKnQ9n61v/Xrw==
X-CSE-MsgGUID: 67l6ELlTSlaJB0jL9R/R0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5656723"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5656723"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 17:19:42 -0800
X-CSE-ConnectionGUID: eeQM89hFRy+XGGEkXoO6/g==
X-CSE-MsgGUID: Snt+d1LOQMOvr9tI62beQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="14951738"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 17:19:39 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 17:19:38 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 17:19:38 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.21) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 17:19:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vnNqKgCIBIMdfMEfhjkuZItztth8GFuhgrDsNJg5ALxMASzWk5XDSlH93Y4I22j7CgLTlglrJ2Rt7oHDMnLg9GkUlwHipd7uRQhp29nWldsiZiP4sCinu1AYsGSMMJL4g2A7WN6dNng46Mjp1Qp/4vDCPvpJt2gJouezts2te2848JIj9jX2dCY7KoQIKFCC9d5jV2nUR9u9Crb+rUr+b/y2QvGWeGOdnDGFN72c/Ku8bv6WGcnQ8o9easF48p0fW5Zk9SL40x29MYgw1ZgmXiMQiUQvyOgwiuzQFAOeBFe7Wi56IFVSxcW+4T1bYbvdGdYRZonEMeVEruEzwG0NCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8PdDLFWVQXWfck0Wwaa39mJcbu4q9/V9kzbT1U1soDo=;
 b=BfLeIWP+URnAM3UTJ3md+3o1dcAZLyt7NtskqoRafxRo60e8eJFNH61EZD1EMN36Xze0yVw+/r0I3Vizh1Y9LoivF85eiAeLMFXB5E+hMq1sUGb3Dw2TcfBJnzc9ihsEjmVwUKIlBR/LPLwBBfTZqbnKKuigtLk4ObqiUGAypXPptD2elEMBw13VOjBzo4m6pj8iNZWP+uJB3uFA6mKJLJoPXOakV1LAmmweXbiYlA3hhhArwqIVRLPXf348eijNbntmpiU0UIxzN8NsRt2H7pZNGL0Y6CbCP32sC/YlkauNqFfT8wKZhca3nfLkFCZTP1b8cAdeHK9+rx6H8UDAnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by PH6PR11MB242266.namprd11.prod.outlook.com (2603:10b6:510:3dc::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 01:19:36 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 01:19:36 +0000
Message-ID: <2561b791-4f54-4b99-8bf4-c9252fe78b01@intel.com>
Date: Tue, 8 Dec 2026 17:19:33 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 8/8] fs/resctrl: Recreate the dirty RMIDs when the CDP
 state changes
To: Jinjie Ruan <ruanjinjie@huawei.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>, <bp@alien8.de>,
	<tan.shaopeng@fujitsu.com>, <gshan@redhat.com>, <jic23@kernel.org>,
	<fenghuay@nvidia.com>, <will@kernel.org>, <zengheng4@huawei.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <20261208120853.4042454-1-ruanjinjie@huawei.com>
 <20261208120853.4042454-9-ruanjinjie@huawei.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <20261208120853.4042454-9-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4P222CA0014.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::19) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a6804b89-ae8a-4237-4e13-08df55927cbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|7416014|22082099003|18002099003|921020|261028144727099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 6MtZ7X2cMOMeZE1O+vllK0mQzDL09QkOK3yIvlO9schXkfE8eUkxWJncOvyIOyrdqFqAp2+DXUEALXjFpRi09Vwyua3JGnYSrWAC1Qn8q+k7kvtmtlKkCiBqIbUA/tYb/vEzh+5DvF4bsEf4GOAKPLMK1GjabspP7aUFeLdQyQPCMgu0gJQs2U9RlD9WbjdKRxPPw1s4oXPYbqmBj8taPrY5mB67s3lGZwQTyvBFYqHRZXiUPhx4GmUK387fu2Vct7gskCz5Ck//2rir3zMhnBUyMltQxNEtjnllAn4zL/t84cXo1qzolVasXOoo+Ym/P6J7LY9D3XNCaL+9SYuxK3ictSQbO/NWVGOQry33eoh5hVl6PMtpICaXaNxEVWF/Vj9SkmizPyA+xZ/QAK7aaRNqGe9R2RgafIXgn5WRygS5S7xih9QU5l6KQrSoXsI4pGXAt6h+fM98+xd3X7h+LlReDavd2/Is1hnS873XW/7Ehw/Rh503Xb1PDJdPeRr4nkS9wLLfdTLBeQqdROfrCrvm7E3Gert7h4gJjTTm71nJXPWUSVo3uxOVz12d9I23cvgqiaLhVjzapmye/kizhNjHxlq6Ao7Xx13GyyGavwv2b3b0dRqMtmuHhj3d+4g3HhUDM8tEq+SoegVV28+xfw==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(22082099003)(18002099003)(921020)(261028144727099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SE44YWpWRExBM1dSOW1zWFhYdVg3YXFZVWtsY0FrcGxYYit3OEhuVUdGK0g0?=
 =?utf-8?B?aVlOQXZBL1ZFdTZiSTgwb1pQLzdqSy9vZXRpSmRIWVdhS0JDOWFoVlFUYUJ0?=
 =?utf-8?B?a2VrejEvQ0lsZ21uOFdhQW10UFl6SkRqSDFUTlIxQ1dSdS96NzhZajNCcFZw?=
 =?utf-8?B?ZU9waVFSb2xxN0V2d0JwZ2pScVRQWmc3cG9icmVsNk01cmplZSsrMWpFY2RN?=
 =?utf-8?B?SXYyVDNoWHpZNDRYeTVkU0E4b1NoV2dyaU1PMjRqeTlGRmk5VkJwQS8zWnFH?=
 =?utf-8?B?VXpKeG5zb011ZU9nQjB0TE9KQTZmMjB6VG1jOU5Yb1RVanRCMmdCK1VEQytB?=
 =?utf-8?B?M1Vzd0dZT3E1UlpKMnE3V2VTNHJQbFpKcnEzYThMWHRrNnVKWEpZNkp5QXF6?=
 =?utf-8?B?VHg0QkNWTHdSTHNrTUJVcHZubVF4OUk0c0Iyd0I4cHczNlRQazZ2WURLMmxD?=
 =?utf-8?B?VjlwUER3ZGt2OFc0UlREelpNV0xOaVg5cmdvVFJ1dXV0eTRWUUxuSUdUMTZy?=
 =?utf-8?B?VE5wZHMwc29lWUxWczU1SFlVR0REaTYvZ2tlSTRVWllZRkl5Wm1DMlRYOGFQ?=
 =?utf-8?B?eU9mSU1tNlFIUnRIa2NqVVN5cVZOMEdRcDFKcnVmMFNIUm42bXZwUW1FRDMy?=
 =?utf-8?B?aStza1pRd3ZibXpvUVNmNnBBRlk4L01uSmZTekNrdjFHQ3ludFE0MWpHVmJl?=
 =?utf-8?B?VE5TTTF3RGxGaFRhVU9DM21iN05qZTQ1UmlVc0UveTZxbElqMlI1elJqRk9y?=
 =?utf-8?B?QjI1SmZYQlNLOUFlZkZrOTN5dFdKdDY1MlRETW5IdE1xb1MxR2E3ZFlOK1JP?=
 =?utf-8?B?RkxBdU9XYUNOQTBFckY3Vlg4ck54NHBSVGx4TFJvMlU1bXlJazBoUExVTi9w?=
 =?utf-8?B?YTE1Yms2dzVCNk5YYWYwYzg2b2k5aHFKY0VhWUQvWEhWV0VTWVgxNDdoNFJD?=
 =?utf-8?B?bjFoUWVrSktsQTQ0ZTNtVHNyeG9RbkVpbXFtOW9XWS9kamhuTDdUMWhBclV6?=
 =?utf-8?B?amJSYytWZXRJcFBtbkJTVXh0U2kzbW5WeWhlaGZQTFkxSDZ6Q0ZmcVdid2sz?=
 =?utf-8?B?cEVEaVAycFU4UmNqRms2c2pBbGk3WWFHajJIcTliZEFjeXRjck8wdENOc2gw?=
 =?utf-8?B?bEZDU0FMMGJyNENDdUEyOFBuWk1SUHg0NHFYTkpzYkNDZm9sVjNZQlNyNE1t?=
 =?utf-8?B?SmtyVTJkcUhzZlVyWXFDLzI4cHhXK09SZWJUVEsvWGhEWC9aeEJLMWRHQXJj?=
 =?utf-8?B?M0ovTXM1YlloZEJ5N1k3cnRpcFZBSHFMNFJBNFBla3lpeG81UlJwckMvVHBq?=
 =?utf-8?B?NE4xNkw5WUNNbzdsb3ZwaGlpSjRiRXpuMkE1M3B1eU1SN2toYWNkdmZIMnVK?=
 =?utf-8?B?TjN2U0thS3JmM0JMQ25uajFtd1VlYkYyajZuWWZ1VnloenM3RlArV0VjbElN?=
 =?utf-8?B?dHFjRFVpT3NIMXRJOHRqVGszYTk3eFB4c2tvMzVKTzFhYWpWVTJDMWJ2YmpP?=
 =?utf-8?B?YUNiL0lNZDVqcGd3RVFUeVFiSUhwaEh0bDVWUGVILy8waHVsRFNRRTg5a1U3?=
 =?utf-8?B?SHV6QnYwUWRjTGJXUGgvMmIvZnlWeW5xNTJBVWRJSEtNQWV6T0Ezd3JzaDQ0?=
 =?utf-8?B?YXRJdnVOY1J1VmNxYXBtSHZ1THhvVk9jZUt3RXVUZmVZWCt2SnErRlhOb244?=
 =?utf-8?B?dGJlTGhScTR4ZDExU3Z5VkVkZDRlSmY1NENmM2w5UDYrSUtweWdIYUZldW5z?=
 =?utf-8?B?bG1aQXlpd05tZTlqVDlZNlZjZ3duSVVuSnRiWVhwdXQ2TlN5dXR2LzIyd29p?=
 =?utf-8?B?TklMcHhqQll0SjRrZHQyY3FJZnRWZEdnb0ZwU2NVVVJJRGxkS2pLVVBYSHdv?=
 =?utf-8?B?TDc3Nmh6VnM3Vk5IQlZnQXRvUkhST3B2SzVQU1ZYK0daLzM2c01ldXJOR2dF?=
 =?utf-8?B?VUJRZDZ6SERkOEs3Z28wS3c2aVFTUWVSbFk4NFpTaGFYdWgvUE9sTVRrRGh3?=
 =?utf-8?B?bjlEN3ZCTkk1WGREdjFSY2VJVzJQbEFIL2tyeUNWRUJjSGIyUVVidy9oSVFj?=
 =?utf-8?B?ZzZZRFJVYmprbGVkSXQvcjhvd2tZTzFzMUd1SVZYeWViaDA2ZnkwTXM1T2c5?=
 =?utf-8?B?M2M2OW9ENWlIQmthekx0TWZGY1oreHNTVnNVaC84bEpaZkV5THpCUllNSGEv?=
 =?utf-8?B?dlRBZUhJbFphZUdJSGRBYUxmTm9HUVFJRE53Z3cxanRnbmlIbGdab2EyRzR0?=
 =?utf-8?B?WWhOQjl1elJyd0lnbThTbzJrZDdZajRmRFZWa0dKa3RsK2U1TDM3UFhXZWRY?=
 =?utf-8?B?VFVheTdGdENHVjNtajhFdW9Za0pTTW90ekdHemR3Y3JCekZ2VGJkcHNWaThp?=
 =?utf-8?Q?XrxaOS7B1qkoRQPE=3D?=
X-Exchange-RoutingPolicyChecked: Wzq/mtE+c9RsWeDV0mL2St0K+DiGV4pfeO4/eLs6ecOrs4qTdUul9m8GIYY5rJY6uGuingg1qNoeyAQAwSvO6og8wQ7g8erNrQNVVrmYgEs5CQV964WbqpJLLJN6OMGReIY+Z8jN1SM9UdSbNkVSK4gceofQw7cVq2a2RAveQjWGNwgfcP1M+977YQ1iqBfepEPickbcpsvufoD7dPAUsUA25mB6dBbUXNuyDwOSS8qdVz+f8KXScpEUcYoOblfzYRQNkiUlARxr9WT0L0FZiTlrv32nEBltx+Zn5Gx++LRHpTcfTXGMdglAl3ZqcS+QHmz4nz+/R82gOGPUlOEggw==
X-MS-Exchange-CrossTenant-Network-Message-Id: a6804b89-ae8a-4237-4e13-08df55927cbe
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 01:19:35.8967
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FTTv0Jk1nctR0l/8PwsUN51+FYVBWZxXRlbHL7ez36gjygzGVPSuTb9X412QzASoEP7ev6WKdXaufZqZfcuR0mSwfuCkAwGFJZd/r/FWgJk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH6PR11MB242266
X-OriginatorOrg: intel.com

Hi Jinjie,

On 12/8/26 4:08 AM, Jinjie Ruan wrote:
> On MPAM an RMID is read through the PARTIDs of its CLOSID: CLOSID c is
> PARTID c without CDP, and PARTIDs 2c and 2c+1 with CDP. A mount that
> changes the CDP state changes how every RMID is read, but the RMIDs keep
> the dirty state they had under the previous CDP state.
> 
> With 5 PARTIDs:
> 
>   mount                  CDP off, CLOSID c -> PARTID c
>   mkdir g1..g4           CLOSIDs 1..4
>   umount                 RMIDs enter limbo with CLOSIDs 1..4
>   mount -o cdp           CDP on, CLOSID c -> PARTIDs 2c, 2c+1
>   limbo handler          reads CLOSID 2 as PARTID 5 > PARTID_MAX 4
> 
>   mpam:__mpam_irq_handler: error irq from msc:1 'MSMONCFG_ID_RANGE', partid:5, pmg: 0, ris: 0
>   mpam:mpam_disable: MPAM disabled due to hardware error interrupt
> 
> The other direction fails silently, and the free RMIDs are affected too.
> With CDP the default group's code accesses tag cache lines with PARTID 1.
> Mounted again without CDP, a new group given CLOSID 1 and RMID 0 starts
> out counting those lines, although that RMID was never in limbo.
> 
> When a mount changes the CDP state, put every RMID that can be allocated
> in limbo, so that each one is checked as it is now read before it is
> reused. Until then, creating a group may fail with -EBUSY. The RMIDs of

Could this highlight the cost? I am considering the sashiko report here:
	https://sashiko.dev/#/message/20261208120853.4042454-9-ruanjinjie%40huawei.com

How long that pass takes depends on the MPAM implementation. Whether it is acceptable
is for the MPAM folks to judge?

> a CLOSID that is out of range under the new CDP state can neither be
> read nor allocated, and stay free. Compare the CDP state of every
> resource, since CDP on any resource changes how every CLOSID is
> monitored. Leave the limbo handling unchanged where the RMID does not
> depend on the CLOSID, as on x86.
> 
> Fixes: 6789fb99282c ("arm_mpam: resctrl: Add CDP emulation")
> Suggested-by: Ben Horgan <ben.horgan@arm.com>
> Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---

> @@ -1032,6 +1039,13 @@ int setup_rmid_lru_list(void)
>  	if (rmid_ptrs)
>  		return 0;
>  
> +	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID)) {
> +		struct rdt_resource *res;
> +
> +		for_each_rdt_resource(res)
> +			limbo_cdp_enabled |= resctrl_arch_get_cdp_enabled(res->rid);
> +	}

The sashiko report looks real to me with this missing a CDP state that a
failed mount enabled. Looks like even the first mount may now
need to rebuild the RMID list?

Could the need for a rebuild be decided from the mount request, before
rdt_enable_ctx() changes anything, and kept until the rebuild has been
done? For example:

- limbo_cdp_enabled is the CDP state the RMIDs were last made valid
  under. It starts as false and only a rebuild changes it.

- rdt_get_tree() sets a sticky flag before rdt_enable_ctx() when the
  requested state, ctx->enable_cdpl2 || ctx->enable_cdpl3, differs from
  limbo_cdp_enabled. Nothing but a rebuild clears it. A mount that
  fails anywhere before the rebuild leaves it set for the next one.

- setup_rmid_lru_list() rebuilds when the flag is set (on the first
  mount as well as on later ones). It records the CDP state the
  architecture reports in limbo_cdp_enabled, and clears the flag.

The flag is set from the request rather than from what the architecture
did. This may thus rebuild once more than needed.

This drops the need to tell the first mount apart. Although,
first mount with -o cdp after boot rebuilds while nothing has been
used yet.

With this, cqm_resume_limbo_handler() only need to restart the handler.

The loop that computes the CDP state should only be needed once?

> +
>  	idx_limit = resctrl_arch_system_num_rmid_idx();
>  	rmid_ptrs = kzalloc_objs(struct rmid_entry, idx_limit);
>  	if (!rmid_ptrs)
> @@ -1058,11 +1072,45 @@ int setup_rmid_lru_list(void)
>  	return 0;
>  }
>  
> +/*
> + * A change of the CDP state changes how every RMID is read, so any RMID, free
> + * or in limbo, may now count cache lines left by another. Put every RMID that
> + * can be allocated in limbo. The others can neither be read nor allocated
> + * until the CDP state changes back. Without a resource that can allocate, only
> + * the default CLOSID is used.
> + */
> +static void limbo_redirty_all(struct rdt_resource *r)
> +{
> +	u32 num_closid = resctrl_arch_alloc_capable() ? closids_supported() : 1;
> +	struct rmid_entry *entry, *tmp;
> +	struct rdt_l3_mon_domain *d;
> +
> +	lockdep_assert_cpus_held();
> +	lockdep_assert_held(&rdtgroup_mutex);
> +
> +	/* Only the default group exists, so this frees every other RMID. */
> +	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held())
> +		release_limbo_rmids(d);
> +
> +	/* The walk below relies on every RMID being on the free list. */
> +	WARN_ON_ONCE(rmid_limbo_count);
> +
> +	/* Skip the default RMID, which stays allocated. */

Comment left over from v7?

> +	list_for_each_entry_safe(entry, tmp, &rmid_free_lru, list) {
> +		if (entry->closid >= num_closid)
> +			continue;
> +
> +		list_del(&entry->list);

The issue reported by sashiko looks real to me.

> +		limbo_add_entry(entry);
> +	}
> +}
> +
Reinette

