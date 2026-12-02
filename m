Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796187832;
	b=JitEAJmJzaJS/yZLgYfuSns4bbdYs3gZgOPRMBDL1AbCqEPORvwG0ExWdq1UCtw8Hjw7
	 T8GVCl1GGaWgjwCVTVDYCK1NfVB3uZjAreyFebWl4jrGSJDr6pr3FqSkgyUn8Umfuhmxz
	 kVY2OANgqr5Nt4DMcHr22iooRAIVuBChnqk+aFojC0aIDjJZpjzDhWxEIgeyECqcIQU0M
	 yfRNLiFjZAGtTbbfj/DT3RKkmUI5qA4p4NgcHEMrfn7GherJ9O3oYXWrHpVAoRt7GtoE1
	 WhjOSKTagcL2nmeZT3/tBZ3HBHzA9UMsixpe33vq0U73A7YEISG6B7RUQMmjpUrHUYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187832;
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
	bh=Am8/KpQtPrWLLlpeHZRq/CfI4n6LpE6up+FJWTYHiIg=;
	b=vInvbXxq3ZhkrGP1HqAoYu7gGxtOjsyrEEn/yavzkSzxAi2Un5pYaE0GbQEhnG7FQocf
	 WwD3DH7JwsByno4lZBawb2YNoWvRXCLJ2rl4JdJMLhRWMnjzkdSQXtMHrcJDCG6wZH+yT
	 jfU0caswnZPrML9bbRDuf5N9q+4EFvLkMNwYsmdY191Xn2m7dvHcBun+6dmaNxXWogHFR
	 bU6oWlUgaIMvCudPpmCgeSYj/mCTZdIlBH1NZgm9y9mq2Lo1lgBSZ07UJBac7+J4q9sWq
	 ++thmVGHIgY94Bf+m80cLVYq8toaeejNRtC6qRaPp14ot1bNoiqStYbVUzc6L2qTQEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KunlNqV8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD42606A31A;
	Wed,  2 Dec 2026 05:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KunlNqV8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796187832; x=1827723832;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Am8/KpQtPrWLLlpeHZRq/CfI4n6LpE6up+FJWTYHiIg=;
  b=KunlNqV8s+LIIMiz+hN4ovLxUVwd3auWH4GNPQGGjunYGsDi/+Lfub9n
   ksgpbNhaV2jh4ofsThjEP3zHXNkKVDjTDy68PTMUX1xNm7wZFOb+vRrvv
   30zejpQUpaK96Uo6TbW7kwKMrO9giFUBJYatfbHRphR2So7uQ/ps8mfHC
   Vm0LoUfnXQabx0lLj8Ok2qrhDHzBkxgEDGwI+7sUR8Kiw37R3xlw8vlhm
   sUCWxM5OoVuNpptOf09GW+MrI/yCIHEfBEcx2DS4/kpLmoOEnqNP+6kO7
   Qzq6c30dSLTreybP/fNstpLoennfITytuiaET2EeEWtPTh2cIOGGGKpvO
   A==;
X-CSE-ConnectionGUID: L6e0yt3NTQqlaX5Jftag3A==
X-CSE-MsgGUID: awNkxkaHSqyD8Yv3GOziuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5163938"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5163938"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:03:51 -0800
X-CSE-ConnectionGUID: zeOlgPWjRUWHWosPtLcSKQ==
X-CSE-MsgGUID: RjD+UbhER2WRlbr82tINXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13416996"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:03:51 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:03:50 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 21:03:50 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.20) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:03:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u2/tbN1OSzC2KsICLonSg8ofPWC+kVYwsYnt++/HrOyMuJN5zZbvGmtDNRe1AqzUhLRIQCGwlJefIDc1CY+d7y1cDgPE7osLVDXWmPvp7paHafLzT4SlwDu/s6w9TuKCvCuHojrp12D+FOLKNWdYviL/3QjDbXsbNLS7TDKPEm8P9F5HgQIv5WgZo0zC/uMN4fnbuXbCXq45rqCn8Dw0BnL/FeUaCGcz7azfeX3DYADbpqUeeljfpMMdToQFyQNwWiEZl3jXce24px4wRhCx4m5G4QPhhnw9KYl81VE4Yg8UFtKxcuh/erH5ifeRwL6Iy6WrpNJyMlRJmOYIYdohrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Am8/KpQtPrWLLlpeHZRq/CfI4n6LpE6up+FJWTYHiIg=;
 b=jpLgrT1uqHiOtBY+XaFt4hxf3/hDLP2kH0ejhbEnZUoYfl/j/OEkquAGHKBZev5USwPkIekC9Zpnp70FdcM6ukGDODed4M+pXgUALg3XZb+1DTM4ubLkm/0siJ48hASwqjEEkxqXdG/adiX3qOXfGNHiKc4bQZG7yhalNGPg2U7eagw5iQyJJM3PHsHDQGMacyx10n83cRnxpQBoqBiaJifEQhYFrMtH6YkZMFzoMT/3Eqr5Tl1TL9/YpZCSwMx9TLBmLqhc5/XrA/P3+XssUkIahdAnIKS5trwI20f1jmnJKr7S3stZmvOHXQvHGJAKYNoTYHMXsdaiZotIdyMxQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by LY0PR11MB041356.namprd11.prod.outlook.com (2603:10b6:404:215::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:03:43 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:03:43 +0000
Message-ID: <1066de2a-d7af-432a-8b8d-c036a973668d@intel.com>
Date: Tue, 1 Dec 2026 21:03:38 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 14/19] fs/resctrl: Deactivate kernel mode when the
 group is removed
To: Babu Moger <babu.moger@amd.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<bp@alien8.de>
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
 <6fd68005ba028de370e1bb68058823dab1a42867.1794437052.git.babu.moger@amd.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <6fd68005ba028de370e1bb68058823dab1a42867.1794437052.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0316.namprd03.prod.outlook.com
 (2603:10b6:303:dd::21) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|LY0PR11MB041356:EE_
X-MS-Office365-Filtering-Correlation-Id: 0093b64f-c3f8-4e39-7c2a-08df5031a25f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|11063799006|4143699003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: NYKrgQQDlkNLRPuNcK7PeWiZOoKhrs1/ZLiTp3c2TBbY4LKBC+kodRVPMnxe7IygoM1Z9tXjyUhk0U3Vtk5tzWe3n4pLqgkvbnsW2FLqJ4i52t2rSjRs2bPT1IekQAt3s3Y6nbXyiWmJQH7UW6jFe1K8Xh1+A+X/Vbx5ebvocRVv/WhLfl5Pi9JLYIZWdDszCgD1WyVV6W79fBiMEiE2W/iJrQQ9324pYCKR4VNIPhvw+pwYi2N4IMC5LuZg6el5NDOdNhjl3yzkhiCIpLbKryReaQiy290jFQQs9jdCQRwTX1B9LT48lapB2YsR5GxgGv6sIBbXPcLeol1nbJmCfeWG/ZUNpXd3P1C0EZPGWQYjpckxCObRsyo9W8VoFo1cxiZy3nbCw0zLf0m/YDBMP9A2EHJoQh1l9XGKDD8XeB/KwOGQgdhHlsWUBL5n07kN38UzS7nfIzSOAXlAdeuhOnA0JnmKuwOsY/77v8NRqJaYu/EeyjEryOFRSDSIRkXlfQviXGjJTAObuVdYPJKwsGk1Hf3PkWKjVnl6h7FZoPzktUQXFOY2YOU7pPQRXbFBHTZ7ntfGMX49J1Hd9pDtwRv6V14oigM/2VhvpaLdenuohqn/1qgjp9HOU7pkO1ur
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SnpyMW9nWmhzejlUejhnM09Qc3pXd1dacEZmUFhtS1hIRGE1eHBuOUlFS1d4?=
 =?utf-8?B?MTBWeXB0bHVhcHVuM0IwcUQxU1N2eG05U0Zra1czQUtqL1BkWllCVjMwdUl4?=
 =?utf-8?B?NlkyVThEQTBWdXQyR29ad0tWVWkrdXBPSTgwVDFOZm5MSk9MbThyVE03RmJo?=
 =?utf-8?B?cFBSSEluVUxOd3VycE9IRDdZOXpWelV6REhGcEs3cXJNME9sa0hWOHNHMjNY?=
 =?utf-8?B?VVVjZytlS2o2UnNIK2o4VGthODQ1bUM3SWtVUjZjU0pUTVA3THhnS0h5TzV4?=
 =?utf-8?B?R3laTWszZFhqVFZsZk93ekN3dytDaGI3clRJUks4cVVDZ21KT0NEU1JzZkdp?=
 =?utf-8?B?cjhFclEvcWcyaDdjSVBZU0JDZzRNUGZRWDRvQWg4MW8wcjJpQmVFK1pIS0sx?=
 =?utf-8?B?N0NHWGdadHVWRzN4aVVWajRRQ1VLcHVxWkQ0UDdkblhKRElCL3JuL0o5T09P?=
 =?utf-8?B?S1pINmxqNndFdEdLc1l2WFExeGFYR2dZQ0JxQ3FObklBZURVanJwRDJ3eFZt?=
 =?utf-8?B?Wm1uL3pPdDZtYXFEdmtxcUEyNVVBYWh5c29JOXN5TG1rZnpKdXBTTys5VWtZ?=
 =?utf-8?B?QnhjTFc4TnREQjVqeCtReVplakNpc0Z6TkJtN2VGczdiQlI4L0wrcmp4ZDcv?=
 =?utf-8?B?SmEwTk1QdE1qYmduNkdiTFhhTE1jWFRDajV1ZWlyOHVtWUFXYlFVTUlLNEls?=
 =?utf-8?B?K21nLzdrbzN5dndJcjloNTc3cjQ1VGRWdVA4U2d3bW9Rd0lHVzlLSXd0U2gv?=
 =?utf-8?B?MllzMHBxZDNSTjRBeTdXZ3JmYVRaWHR5ajJKak9OeDFxN1Z5dDRyODBPREFU?=
 =?utf-8?B?U2E4UHp1TFRDUU1uQzJpdmU1bC9XeHEwZzdlbHcwYUFPY2N2NVpabmV5TW5V?=
 =?utf-8?B?UE9lTEk5VWc4a3hFdzJhdUlybitoVU5vWHJ1TVd3QTFXZlRmWFI0WktYY1lS?=
 =?utf-8?B?Y2RDK2VJbEU3SG4rN0NRRGYydVI4REJubVFtcFZRS0Z0ZWpjMG9wL1l2MVN0?=
 =?utf-8?B?WlBZaDJjMmp0Tmp3aHVZeitBYS9LeWJRd0RjdGk4bjNRSGYrV21XbDc1Z1Vp?=
 =?utf-8?B?OVdtcTVzSVkwN0ZFT0dFYk5qcXl2MWZjSTJ3NitwVTdMS25POU5HeURZNGlM?=
 =?utf-8?B?UHRRSkZ6Y0ZMYXJIenN1bHI2dXo0VnlMMDhvWGUwekJ3ZS9lWHRoTE4vMVNI?=
 =?utf-8?B?eS8xdTlOWXp4VWhUaGl3akg1Ri9XMGJyeWZtWEJISUt6dXRRVXMxU1NiVllv?=
 =?utf-8?B?Sk44VndWZWxvRkZxV2ZsUmRmOExodERIbVVNcUlvZkhUdzdaSnU0OVJ5WHNS?=
 =?utf-8?B?RnNFb2Q3bzJkT0RPV1BGRG9UYkovWUJoRGlBMEF4SDczdkhaa1RKTVNaMHow?=
 =?utf-8?B?WDcxem5XN2I4YW5IeUFOeTl2SXJ0L2kvQWI4ZjlHYUJpSDRGZzdoT0FZYUo1?=
 =?utf-8?B?L3ZJVWE4NDFoMGlSNFFIT1Q4bjdLTTZUbkxGeVBpcXdzSlRmUlFLS1VjVXd2?=
 =?utf-8?B?UTczcHhNRHlOWDQzdm03NVFBUHVhV1U5TGZiUk5KTDZkSDMwaFRldXJVWkZH?=
 =?utf-8?B?UkNWRjhhbjcxbnVlN0tIeTNEVm5DL2k1NndXYmJOaHpVVVBzb3E4Vm55OGho?=
 =?utf-8?B?WlY2WFViMnpwL2xvNzAwcEdhWDU0andLU0x5Z0VIR29VazRFVStmdVhKa3l4?=
 =?utf-8?B?SXloL01YSHNjK3lxMHFiK3greDRqb2V0aEE3OEF6U0hvWnRGQzZFYkdJN3Bt?=
 =?utf-8?B?MDhnaTdGOE4vbzhYaENiNFg2MTloMHNPeU5EN0p4ZkhYNzU5RGZXREF5ZnJF?=
 =?utf-8?B?MWVhV2txMWU4L2NWM3VBcGsyRFJTSG1FZlA5Um5tMDFNWjhyQW44dkMzcmNp?=
 =?utf-8?B?eFBuVEh2ZzU1QnNiWWdHYTlLc0VsaERnNTVaS3d5bElxWnpWaUsrRERKMHV2?=
 =?utf-8?B?TDY1RjVMaU1xZStGSVpVNUdDTGNWTmhHcDh4NXQzV3RxejJha2RuTXJyNUl0?=
 =?utf-8?B?RG5USFJ1MUM1cTZmN0hBL2xzakxwZG8vQlRCVC9ZSHZaRGFPM3NtQ1Q2RHJk?=
 =?utf-8?B?dit5aEVyS0MyL1Zub21PTmNUc2krQy9vaHBkVVpmcmpJZUhDTUVQazNlZ0Vm?=
 =?utf-8?B?eWxrOWNTcnUvMmFSMXFRU1lSMTlnalVtQ2U3SUNVN0R0OG9JWTcwNGV1MXJF?=
 =?utf-8?B?WGhmTjJKMHA0UUI5T0p5UkhFWHBUVkpRejkyQWNxcGZ4cjJvU3IxSXlIWERV?=
 =?utf-8?B?elVMYTljdVpBSjl5azZuQ0pUWXhNY3YxN3JWQ3REWUphMG5ySVhPenNQSC9T?=
 =?utf-8?B?emVmQWh1VEdNbGdIU3NmSmFMVDUzTkp4Y1lCL1kybE9qRmdlUVVxTGEvektl?=
 =?utf-8?Q?IVQcEFyOZg34BKo8=3D?=
X-Exchange-RoutingPolicyChecked: CaCNZfA1RdHgaUOaK403cs3F74M+QLaNuPADVoZ9KKgW0NZIt5/8bfkgx6RGsdTm3pNE2zDFL1Mo0I9yEYgReeQ0R4raJnKOyiyFIeNptZkASqM8sikaBQSIhln2zY4If7iRhj9ctwb8GaikjDJnHMePEhFCaEbSgFdxa+Rhd/A4i765BK8DDPYbfW7ZbjUEC+pXJLWCAvQSVsxYVfCdRItQuXjH0HSN5XQ/8YLn9Mbd1qVPoyAXVcAwXoNuma6T6juU5NOp1+0aXEWxSvh5KFcbvIqFOsHcqDdSdj78S4SjaKNxz7n16ZjNyB5UbaR1KL1Q0fpivTBOSDCJjZjv1w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0093b64f-c3f8-4e39-7c2a-08df5031a25f
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:03:42.9171
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FnftFfDMXxzgdIQ1zEB92WIWni3l4c2fbOfITfjJw2Q+/IIMJP0uS84xCdEvA3KaLvedPMIdsXknAOQOkmphM95NykpDuS1QGvK58pmvFVg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB041356
X-OriginatorOrg: intel.com

Hi Babu,

On 11/11/26 2:44 PM, Babu Moger wrote:
> The RESCTRL_GLOBAL_ENABLE_PER_CPU allows CPUs to use different CLOSID

(missing kernel mode)

> and/or RMID association when transitioning from user mode to kernel mode.
> When active, the mode is enabled or disabled on a per-CPU basis as part a
> backing resource group.

"as part a backing" -> "as part of a backing"

(above is mostly repeated copy&paste - please make context unique to patch)

> 
> When the backing group is removed, the configured kernel mode settings are
> no longer valid. Deactivate the kernel mode and restore it to
> RESCTRL_INHERIT_USER, the default mode in which kernel work inherits the
> user task's CLOSID and/or RMID.

I am not able to find the explanation you planned to add about *why* this
behavior is different from other typical resctrl flows that move a removed
resource group's assignment to the default resource group:

	https://lore.kernel.org/lkml/71285fd5-6094-4114-a0f0-7d55c049edd9@amd.com/

> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---

...

> ---
>  Documentation/filesystems/resctrl.rst |  3 +++
>  fs/resctrl/rdtgroup.c                 | 30 +++++++++++++++++++++++++++
>  2 files changed, 33 insertions(+)
> 
> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
> index 033d405338c0..e57361dd342e 100644
> --- a/Documentation/filesystems/resctrl.rst
> +++ b/Documentation/filesystems/resctrl.rst
> @@ -594,6 +594,9 @@ The top level of the "info" directory contains the following file(s):
>  			When "mon=inherit", or monitoring is unsupported, a CTRL_MON group
>  			is shown as "<CTRL_MON>/".
>  
> +			Removing the backing group deactivates the current kernel mode and
> +			restores to "inherit_user".

This is the "global_enable_per_cpu" section so no need to be vague with "the current kernel mode".

"restores to "inherit_user"" ? restores what?

> +
>  		When the mode is not active, the output lists the supported parameters
>  		and their default values, which are used if the mode is activated
>  		without new values.
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index af4c929d7ed4..97d99406de00 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -1178,6 +1178,29 @@ static void resctrl_kmode_global_offline_cpu(unsigned int cpu)
>  	resctrl_configure_kmode_global(cpumask_of(cpu), rdtgrp, false);
>  }
>  
> +/*
> + * rdtgroup_kmode_global_deactivate() - Deactivate global kernel mode
> + * @rdtgrp: Resctrl group backing the active kernel mode.
> + *
> + * If @rdtgrp backs the active RESCTRL_GLOBAL_ENABLE_PER_CPU mode, disable
> + * the mode, clear kernel mode state, and restore the default
> + * RESCTRL_INHERIT_USER configuration.
> + */
> +static void rdtgroup_kmode_global_deactivate(struct rdtgroup *rdtgrp)
> +{
> +	if (resctrl_kmode.active != RESCTRL_GLOBAL_ENABLE_PER_CPU ||
> +	    resctrl_kmode.rdtgrp != rdtgrp)
> +		return;
> +
> +	resctrl_configure_kmode_global(&rdtgrp->kmode_cpu_mask, rdtgrp, false);
> +	cpumask_clear(&rdtgrp->kmode_cpu_mask);
> +
> +	resctrl_kmode.rdtgrp = NULL;
> +	resctrl_kmode.active = RESCTRL_INHERIT_USER;
> +	resctrl_kmode.ctrl = KMODE_ASSIGN;
> +	resctrl_kmode.mon = KMODE_ASSIGN;

Please see response to patch #13 about this function.

Reinette
