Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796857785;
	b=dgSLQEawQibh9cjD6/gzbJfFC345T7tepf5ijJMBzooWl8399dgoFCt0qvgDpXOO4jIM
	 LxkiCfuMjHtbAbp611G7BaLzz7NjYyVnKmSWTHVDYbsXMdTFjpUXYEESK3NoVrB13wUf6
	 08GIwNqB7XlWsZozJMWQUjvFc5OT95dchrhDLgdzGy1YDplM53ImJNOoEHDsbbXem3uGe
	 vYtUkzI948E+UfVPRE1Ray3bwYJtkyPOiF71cjRhKOQeYg+3VEPECVzy6ZJjd5G4JS0sI
	 F2eJ//YVXsrXHVSIWz6WHdoz3CxxUxrSBLR9ekz9cbPMhJODcxkIHBr8NHWl2Wh6FHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857785;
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
	bh=V7s0EhzEl+JUWHoFn3i5FJwD4h2/6egu6bPuv72A3is=;
	b=FZk5ZQMwbi+pVdAlaM652BaxPOq+2l5w8umN6bhOQGyuhbKJCG9aVQZFhXkAiFCPAToL
	 AqQOrGTtYj3zX4hhqFc6nLYTAjnWQ618ULatK162wyDOtebBxYttiA6q5s8KKVeVzEkmg
	 a6H9ozfjhm3L6ulozy+TXceAO+El/nzQVgvfEs/+W3jZFiqrFiy+bRb7Q0PDkijYs0gvJ
	 7G7eBp1GT9+Pp/Oy/IWfKetnlhHMgNGExCbniRNKKXMOLuzLYl9Ivoc4sF1TOwKW3SrjU
	 wv4iNHfvEYa4L4yPCllW0bXzFngUvfsB6+g41NSul+oY/G6SHACNvFHyN8UTF+2oC0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MveGCwoT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0588D606A690
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0588D606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MveGCwoT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796857785; x=1828393785;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=V7s0EhzEl+JUWHoFn3i5FJwD4h2/6egu6bPuv72A3is=;
  b=MveGCwoToZiSLluMPCZJBiJg1SM3p4aiIbJokycLWnSwyN7RHcEapoTY
   UEfw7Pd0ligpFZumLQ0pe5I477eXFx0YHSNzYfXUYV0iK+/F39AMAITkx
   ustBIkE2yTPl9sjiynNj41DG8frXu3rIemJwoO9FbqzavPrS6InQH6MJ0
   wv6xu5MEk+shn/+NMno5JQDAtT7rwGztC5DFwM8eCgfH3185gfTMJI6fc
   kXSAG2Oi9biwD97vsmmzkJgdUkQ/cNWcKZHmAwXZus5WvdRhAhJE8B3Uy
   JwMzvQnUCaMCI82sUw7799oTTUr2HU2WxEH4tSelsDeo1MI37iy1vjhh5
   A==;
X-CSE-ConnectionGUID: cTvZtlrLSeyInAAtyRIbNA==
X-CSE-MsgGUID: w85BSX06QB2EFwOOAPZNUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5956023"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5956023"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 15:09:43 -0800
X-CSE-ConnectionGUID: +zwfB+APQombQLeWZfZtdg==
X-CSE-MsgGUID: o4O4KDdVTE2zOF5w+jxuMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15316093"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 15:09:41 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 15:09:20 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 15:09:20 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.49) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 15:09:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WjfBzhIv5bqRTMErHES2q9vN+1Ob4HW+vKCLYZr8qzpEP+5CMvSsYZab2tUrsQknuVaal3wlMo5wrNLJBJjOwyKBC8AStUDvEE9Ndw95Gir1sDaFt3EfLriftWQvsvToZcqVbiBVakQdpxeYK1vuazG1R+wfM1WknpyqbMoXisqXhc9fNR2USXH2TX5ydNWvzlUJS5iRR9fxTRQNqUJrbwObWUxjhc3HXyF+thOkbeXCbEAnYasIBhgMOqAAC6wnZB6Fkmk1biMAM9wg7AH6gasPYEQLmC7l8bA4L+ew4U6so7IyD4PwmFuxmqEclzoH9Na2u1paVcatVMXcKhgzBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V7s0EhzEl+JUWHoFn3i5FJwD4h2/6egu6bPuv72A3is=;
 b=OhEo26voBRZvMn3Tpg/OzNgKCOion+qd4XbRVuv8fMSQlBgqd2vrKYyfOUxft+D/KxUqqSI6GcfCcsjTik6LduUM4BL8mtT2F+u1Dp4wILId1Qr1ITn2clJARSTizgogAeC1kUgz9+H5pj0WHCtMcjPU20Cl0D1a1Thb7wUp+02ldKDnHuMDPWoOtyBmsi+PPvJDr3KKDNml97H9Ib8p0a/XxN8kiUKgf5kQU9qj+5M6USFfIc92gFzWAtU7e+1iBb9ywlKVCJwQbwsWMcLausIVQFmEPSVAQv33oSUNgv45J4bzKY7Psne3kYbHmfAjQw7fU++N6Rvs0ufYy0+GKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by IA3PR11MB9303.namprd11.prod.outlook.com (2603:10b6:208:574::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 23:09:01 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 23:09:01 +0000
Message-ID: <c7fab4fa-dc17-4cc6-a3b2-eec259e1327f@intel.com>
Date: Wed, 9 Dec 2026 15:08:59 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
To: Babu Moger <babu.moger@amd.com>, Tony Luck <tony.luck@intel.com>, "Ben
 Horgan" <ben.horgan@arm.com>, James Morse <james.morse@arm.com>, Dave Martin
	<Dave.Martin@arm.com>, Drew Fustini <fustini@kernel.org>, Fenghua Yu
	<fenghuay@nvidia.com>, Chen Yu <yu.c.chen@intel.com>, Jinjie Ruan
	<ruanjinjie@huawei.com>
CC: Borislav Petkov <bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>,
	"Dave Hansen" <dave.hansen@linux.intel.com>, Peter Newman
	<peternewman@google.com>, "x86@kernel.org" <x86@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <b63d0868-68ad-4635-acdf-7a80adfc1346@amd.com>
 <e7888a66-6f8a-4688-8060-dcfdb4e892a3@amd.com>
 <4fae6b67-1bab-4c22-af5b-e251e2d40fda@intel.com>
 <849ea1c6-3371-4dce-b8ed-b4383ee7d1a0@amd.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <849ea1c6-3371-4dce-b8ed-b4383ee7d1a0@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR03CA0302.namprd03.prod.outlook.com
 (2603:10b6:303:dd::7) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|IA3PR11MB9303:EE_
X-MS-Office365-Filtering-Correlation-Id: ab6851cd-2066-4579-70ec-08df56496993
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|11063799006|4143699003|18002099003|22082099003|3023799007|261026140227099003|261028144727099003|260925021311599003|56012099006|260925021911599003|260925022911599003|261022105027099003|10067099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: EDLGBnyawXFMoxg5tJYl/LRE8lGCi/FKloR549OLNE0ieesXOiCwVAQQ4+Y+oU3vpwTQWLsd1qcEHsV2cdGeoz/eGaHRXtFdckj2VEFPEesUw1in0SgDA2K5kRqkXX/1Op3EfS1OJTnCkR4juY5elB0FriOC/Keckxd8Tlw4ZVmMtIJn12FjD2mRzYO/s3S40BuLe2vmCuQl0XPUVIENYX4qeLA4XMOgrPd5yLYuYbvl+skVpPbVeMH3Jej/taEb3NAwsvg53UwMCQP/XtV7+shtrOx2WTikRKnl1RvFcElAnCCa3QAj8AaSRndjVh6yKBdSOJVsQ2Kx0xMF1Q3WKSDftC1sBKejJH3vPVfmpYITwYpkeAX1msS9Ew/8SGwX0dRAAWCa7WxcafHHgCmW13pJGW+wsP3ob+1QHIUgUsmG4zblBhjbOXyQFu4Ig2EiURYWLLs3+LFJD8yCt5t1Wj5POeMeKMQKtinnAnohpsBtdC/6povmL6a1N+Tyolou9ucWwPDMWvd3nySneaJoK+UDY6ZvccIKmqYOvUWkvNIh5XxQ8Dh3/1+mn0Fb+5hgbJJCynBeiBNmsaQzJHcR4dJM0O8tevtbyWSFqusUQT6KHv1oBzCKa1UIHgw0mWWb
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(11063799006)(4143699003)(18002099003)(22082099003)(3023799007)(261026140227099003)(261028144727099003)(260925021311599003)(56012099006)(260925021911599003)(260925022911599003)(261022105027099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cTdGL3kxWlRKclF4V3NkU1hnV2RKbHZ2Q2hiZnMrdEt6Q0VaZVpIMktyNXZi?=
 =?utf-8?B?d2RtSnJ0R0RWeHFNbnozZDdXRVFCaDFHdklOQnU0VENSY25JMXpPR1dBQ3VQ?=
 =?utf-8?B?bW5vV2diNVpKZ1h0bTkzQ0F1akczbEtOMFFKSmtXRmtxQXh5ckYrSmVMVGtr?=
 =?utf-8?B?RmVGcm5zTDZlSzNPT3U1dzg2Y3AyY3dtREI1M1B6VHdNRUREYzNwenBxRVBK?=
 =?utf-8?B?OG85QzB4NUEva0QrelBrT2hDNmc4cEhPbXFNNXJSc2F4MWpRTWs1b1A5cWdU?=
 =?utf-8?B?K0xpME9hTitqQ2hlOUFaNHlwM0wvSExLOGdHV3FYMG14dTZPT1NLQTZBVWZ2?=
 =?utf-8?B?RWNrbGJnbDlwRmRjMFB0S010RDZPVDNlQmptTmRvdEt3VEtRMkwwSHluajlo?=
 =?utf-8?B?WWtPbFAvbWhpRG9Cem0wZCtRN1g3cEFVL2dDNGxmcjBiZmNaMWpMZVN3SDIz?=
 =?utf-8?B?WVVwR25GRnc2Tk1XdWQxNVVlWStlM3g2bDRDNXpGVENMclBJL0VIMjJEd2l0?=
 =?utf-8?B?Qjc1T0p5bWwxQWFOdE8xTHkvRWkrUDNYL0twenIxWmY4WjZmUXZIVENMc0NO?=
 =?utf-8?B?WjM5clZreUdFcGdObWZKRVNVOVQ0clRjbWFZVXdpTmNhK3ZJakVETk9UeE1h?=
 =?utf-8?B?UmV1S0wwaHNQakt0bXh4NVBVaTkwbHREZFk1U25FVDdWU2ZBSHpqQmtJYjZy?=
 =?utf-8?B?NE5YQkc3NVNNRDlmazJrclVjNll4eE91M0pzeTZZdkNZVElEdU50VnppeThj?=
 =?utf-8?B?dVIrcFdab1J0eEQvcFpPNHprUStFalJoQXB1U2RheDdtZEx2czFaSjRFWU40?=
 =?utf-8?B?TlA1WjZIZjhkMml6Z0dvNHFGcThlaVFndExKK0RUbFVRYXVlaDhjaVNlbHRI?=
 =?utf-8?B?Zld0aUYrOURrZU1EUVo4VmxGVUplbTVHK0o4RERCaFdqYWFMaXlVdVBBem01?=
 =?utf-8?B?eEEwbHFZdklzSnN3bnpnMlJHSjF2Ui9sUXVJRktmQ0xJVTRvZUpGNFV3akQ0?=
 =?utf-8?B?c1ppU3FXMFdSTVFHaHg4M280LzBmVWVwckVtdHRjMC9tL0FJN3ZsdGpRRVdh?=
 =?utf-8?B?aUo5YmlrN0NNNEJINE5hc3NCTHNpV3JLQiszOUxsREh3dFhxWmxLcFBiVnNl?=
 =?utf-8?B?S3NXUDBsV0dGd1N3Z3NuNDJ2eXdtVDdHbEJCb2RZU3NQRXQrZUZkck05Z3o0?=
 =?utf-8?B?eHIyZUhxKzlqSzY0bWxVZXB4QmxOOHF3NmVXaUlCMVdzUWJhTytSOXRSTERS?=
 =?utf-8?B?ajA1ZDNpdkg4U1dMWFJvNjMxdmhBSDdyQmdkSnJwaitiRTI4N1FuR3JVMVQ1?=
 =?utf-8?B?MHhtSDNNTU01NHdIQkVsV1BPZXh5aHRCaFlLMFUwZTlONkk2K3FTc2ExV1Fh?=
 =?utf-8?B?WFRjRkp4SXpnRG0wcUNzNHUvblM4R1hXY3IrNlRIanU5YVpITE1jRVR1eGgz?=
 =?utf-8?B?RTFzWFlZd0pKSDlEM0l0ZVZTZzNEb2R4WUlLSE4xQVl5K3ZjL3hRRHRzdERO?=
 =?utf-8?B?UkN5eWhkbGVBTStxcHo4SGd1bnNMNmM4WVJRUUR5UllWZDM1eTVOQXhtUkFu?=
 =?utf-8?B?cFNmM2xJdkJWMXdxKzlIWjlMRVhnT2ZURDNmdmVZYWE3UkhvYzNnTEdwUWlV?=
 =?utf-8?B?Z29lZGdzazR6WitXeklJd05LM2RvUTlkaWU0TE0vaHB3MUw0WXZMZXYvbWpv?=
 =?utf-8?B?Z1Q2bkp0OTN1ZGhtSjNHOWszSGRRTHNKWEJXNmgrRlNqcDlTSWk2QmZkbnBi?=
 =?utf-8?B?THgvSyt3M1hzdStsM203c1Jzc0NKZ2tPeGp0djMwUG5EdTl5WTJxUVduTnZX?=
 =?utf-8?B?L2d6RU9sNExZb001M2I3L0I3U3pZalJWL3JIN3BmeUp1VjlqOWtzd2IzaXRs?=
 =?utf-8?B?UUZndVRpZmE3WE5Nbi9DVFhKa001UkJSbDVVdWpCaU1Zd0tWRnpBRUJ4ZzlU?=
 =?utf-8?B?RHppZTdVOE5yUVB3dndDVzBybTRnQUZLMWpiZUNsMkNMQWRzWHhFa3kvLzNY?=
 =?utf-8?B?TU9XaE5QZmRlMCt4ZzJvSVIrK093TjJjZWFuNFl5K0ZJSmxOQXJhUzdYck0x?=
 =?utf-8?B?T3YwbW04c1RUd0dBVjIrTTJyeW9GNzIrQXMwM3JackdHUHJrWnR0amFBRHlS?=
 =?utf-8?B?TTMwamlsT3ZDMlVHQVRyVkt2UTVON080TE9NcTNQSE12aTdrSHF2c2VETnhZ?=
 =?utf-8?B?N0ora1dwM2x3ZXlYQkc5Ky9aQk9BOWJLQjJQV0RUbXhodlJjRTFKSlVMNXZI?=
 =?utf-8?B?bUxRL2Fsek9BZHNHei95LzZBeWt0T1lUQkhmUzA5NXJxdzN4Y3VhRGZRQmNu?=
 =?utf-8?B?R21nbXI3WGtwRzdpbE8rdDFRUnNOR3VacHQyUjBldXZXQUxTaCsyNng5Vjdl?=
 =?utf-8?Q?3Q19cE8hz5LXANlQ=3D?=
X-Exchange-RoutingPolicyChecked: NQNyzFYu2w1DjZdwz5DcWZ0d5dlpCzJoL5jiy4yUV8ytC0FUnu1rmdjlLZ6b2rw6n216x3q1bsMcNNBBmmDJL85J1KWmulto5DmEzcJRBbCHxihS/eHKgMRZvMRD0tdIzXnpB+f4sgHrJLlBvjkUVRtyxKm+xej13fQL479O8Qv6jODFSVvo4CcyW14+/IuMGyOHE/qLoppLHNhGfJVH+jaLQCowBpw+baC9KXIOINA+XTiyusYu5McAS9y28e0pJDWE1JLagwMtfPHfeFmbxoEe49/KJoCv/HRFouvPUzWvRKFbYgtdrpZp2Nok/EQ2GGdWFFZDM/IMpwQUOo2B6A==
X-MS-Exchange-CrossTenant-Network-Message-Id: ab6851cd-2066-4579-70ec-08df56496993
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 23:09:01.5416
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7nNbUdOyVnbfL+ezcFETWV14tbvhQBdlfD7J53T0JH4MeuJteKIncj2MH8Os2g1bdRORwpjQcscCJLtbTtxvpXWI32RjrNYUUEjqnP9YwyA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9303
X-OriginatorOrg: intel.com

Hi Babu,

On 12/9/26 10:06 AM, Babu Moger wrote:
> On 12/7/26 21:47, Reinette Chatre wrote:
>> On 12/2/26 9:14 AM, Babu Moger wrote:
>>> On 12/2/26 09:31, Babu Moger wrote:
>>>> On 11/19/26 23:04, Reinette Chatre wrote:
...
>>>>
>>>> Also, I was expecting the x86 msr_update implementation to be converted into a generic handler, as we discussed earlier:
>>>>
>>>> https://lore.kernel.org/lkml/6e440b7f-66db-4c4e-a6ac-2cb418739bad@amd.com/
>>>>
>>>> Do you have any plans to address that in this series?
>>
>> oh - that feedback did not land as intended. I intended my feedback to be a suggestion
>> how to solve the problem you presented, not an offer to do that for you.
>>
>> You and Chenyu may want to compare notes here since based on one of his
>> fixups sent in response to RFC v2 he clearly is planning changes in this area
>> (notice the "hw_update" instead of "msr_update" in support of the MMIO requirements)
>>
>>     https://lore.kernel.org/lkml/aoSCMZs-gwu2LTdc@three-body/
> 
> Yes. I see that.
> 
> https://lore.kernel.org/lkml/698e1e2d342df6e726cd5b5952923cecbd94c805.1785680802.git.yu.c.chen@intel.com/
> 
> It appears to rename the handler and follow the rdt_ctrl_update() flow.
> 
> My case is a bit different, as I need to modify the entire flow.
> 
> https://lore.kernel.org/lkml/a2a06bd290e68f902be9e7cc3ad35f0a2211b950.1776980182.git.babu.moger@amd.com/

I did not imply that you can copy Chenyu's code but instead that there is
already similar work in progress where a single architecture needs to support
different mechanisms to interact with the hardware. Chenyu is adding an MMIO
mechanism and you will add another.
>>>> I haven't ported my GLBE code on top of this series yet. I'll let you know if I encounter any issues, but from what I've seen so far, the porting effort looks fairly straightforward looking at the sample code.
>>>
>>> I ported the patches on to of your series.
>>>
>>> One question about the naming:
>>>
>>> User interacts with the supported controls via the schemata file. The schema name of a control is constructed as:
>>> <resource>_<resource_scope><control_scope>_<control name>,
>>> <control_scope> is dropped when resource_scope == control_scope.
>>>
>>> For GLBE, the naming would be something like:
>>>
>>> MB_L3NODE_GLOBAL if the control scope is NODE
>>> MB_L3SYSTEM_GLOBAL if the control scope is SYSTEM
>>>
>>> Is that the expected naming convention?
>>>
>>
>> What does the "GLOBAL" signify? It looks like a scope? Since the control name already
>> contains "L3" and NODE/SYSTEM scope that makes it clear what the resource and control scope is
>> ... what does the third "global" scope signify?
> 
> "GLOBAL" is the control name here, just like "MIN" or "MAX".
> 
> I chose  "GLOBAL" because the feature is called Global Bandwidth Enforcement (GLBE).

This sounds like the AMD marketing name as opposed to reflecting a property of the
resource self? What if another architecture comes along with the same feature and calls it
"Universal Bandwidth Enforcement"? resctrl fs is not a place for architecture specific
terms but instead aims to provide terms that reflects what the control _actually_ does.
What does "global" signify? Could you also please consider my question above?
Since the control name already contains _two_ scopes (L3 + NODE/SYSTEM), "global" reads
as a third scope that I find unnecessary and confusing.

I understand "GLBE" to control _exactly_ the same resource as the existing MB control
with the only change being that the user sets control values on a collection of
L3 QoS domains. 

>> I expected the controls to just be named "MB_L3NODE" and "MB_L3SYSTEM" as
>> highlighted on slide 5 of
>> https://lpc.events/event/20/contributions/2368/attachments/2066/4625/resctrl_2026_combined.pdf
>>
>> I understood from your message
>>
>>     https://lore.kernel.org/lkml/9f5c1a72-90cf-44e4-a269-7bdbd0c923b8@amd.com/
>>
>> that you agreed to this?
> 
> 
> Yes, that's right. I may have missed something while porting GLBE on top of your series.

There indeed seems to be a misunderstanding. From your answer I understood that
you agreed to MB_L3NODE and MB_L3SYSTEM. Do controls with such names encounter issues?

Reinette

