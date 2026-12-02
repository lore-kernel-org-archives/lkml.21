Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796177211;
	b=V3eIQ6nta5z7c0RMG6b6vMb+JoBfdH8DO80w8i0+KJN9OD6KNVdAENUbMU+QzR+Qzfds
	 Mpi9rbBw5CZ8Y8yg1lBiZY32De+N/KyxFXqbxqRXL99c55dGKH3mG5Lw1uhsAA3NC9gAF
	 3u3OY4gObp6BqBQl02dayhv+sQXlJDBlsz/C9NmdAzSLKdt2nMg+6bEaeHfXmBdNDu5p+
	 Ivr5W/TgEHagYiH2ZqG7WbNzz+8ddRepA8pidEzNKZdxjnD2IUz0C5yNRA7bLDaCuxjGe
	 05JCOOv/2e/vyJOz3O2dM62vv8qfFOFCkw8rgmwXZAnyNFuP0ffDRrebl/ROoKZQnKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177211;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 Reply-To:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=joKhVd7Bi/96olDczsBeKs1iuB84TeVmGIZfwMXqIok=;
	b=w63oJFwmRMN3w75kHBfZcVAGSIRCmLjq2J4VuPokiywbHUHDp4dSOvqUzUIZ41Kfodem
	 gw81XhD6m/xYhst744qCKKCXHgV9rbvkRJamP7EfciMSSQLCQiVODdTvCPSH9q5bGqwJC
	 Xd905YWM3RAaIv77xC1Oly0khdQr0pE9xweb5Vnh0kZlr4ZObCkQUq0z3bL9n6zWKcP8Z
	 /BnNkyVS5ss7v5CYgk1CwW8pRHuPEmMJLzH0l3vNIATiOMWQbMeXQ/E9h1ugOLgjTZeVa
	 pAAoiQn7MJ76FwZBrzBSc+Qodb02NMCX6HsQ7SLUntzP0pobQ0b30DyIXsNPLO4jl2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m2oeXaPe;
	arc=fail smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CFC606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24CFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m2oeXaPe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796177210; x=1827713210;
  h=date:from:to:cc:subject:message-id:reply-to:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=joKhVd7Bi/96olDczsBeKs1iuB84TeVmGIZfwMXqIok=;
  b=m2oeXaPeOJtCiVZvdxKmPNzFbwtr4WNXR6GP2JUdcBbvkY1TsIqK3oiu
   uHJqI9rdt9NZHxpkNbyWI0lUXkB0wEiuVy4aDgZUKXeKGIYpaoewQF5i9
   Rvx5sQtIaXalJwignCs6Joju/fvThfnuEeN3kNBsXhG6YZPJ85IeclUto
   lJlE24IcWvNASF3UaJya9chG70yTIte/DfoleNT0jN6U3VfdamhqhT9ME
   tYdhxgAWKDGWz9SPj8oNJQTT66ZmhE6gJXy7Y3tiba+3+CC5vljdSClt4
   XsEqbwpyIMNaw7GgNcuDpUJuTbir1iubzhui2+MOp9eGRPSMuSebgACB/
   g==;
X-CSE-ConnectionGUID: WLti6PenRqCpAPeLfccMFw==
X-CSE-MsgGUID: thP1JNwzRU2qO4+vrNy66A==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5095445"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5095445"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 18:06:50 -0800
X-CSE-ConnectionGUID: DCJZE/zCRrmeJQIxnr95jQ==
X-CSE-MsgGUID: Zmbo7r83Swa8wh9gJ46hHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13680633"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 18:06:49 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 18:06:48 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 18:06:48 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.36) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 18:06:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tYPo4Jfw2RFqXdrUyCH1bivlqdnNWlCS7tP2VKmr9lVDWH2UxkLmFaZ8VPw9iz1gAGjoO2oRBDGbAHW9BFXC+TVmIr75GWWg7equM2sN3iTpgYyajEPjHmotB5e19lQAYe9MCzoeeH7WGPnBoKVCA41miB2fmE3SubPd5RRZ7VMusQUSIPVe15U72aAMV8u+8FYQtNyvHPde7pPKXHKNeM7LVeFQFk2TU0ko94hFNKataYSS/8o1jQ1zjBdD0O4yzqIZ9ctSYyq86rxfsAxu1MasQfAOcl+bXpPqsfHCv1731uo7tiQow3HPdRTqPPcnXSNNPjbjdpPaJo070L7x3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bo4m6jBzWHWC3AVr/4AZq2tl7zAhDR+ExdUW4LFEtO0=;
 b=PueKUuLqIwo0xlS7h4Bo6evN/G3yg2JipZkjRc1njfRVjFjoUidteJux3bFF861HKaZCuFl1q4UhvGNyOxI0X+MuZlUnplUHX4PsAZYohKn402vRxdR0FQRbD75Vma1CWJxzfIwDN87S4S4B3JdzTUxNwhj2IbKvG432SXm2jd58StmZcDusoM44b+SPAqsBlpTEkGgaYfBcO2DO0M1ChStu4nsTj/2RfM0YqVl3bPlzqZsd1nNxnwcPQfscve3UFnHGuplkuSbY4GJsz/aXSIzSZp/588zCnCO9RbPHOZd5ZL2Opvo3mQppR93BHt6bkQLpJZkzShNkSIWPmE4nfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH4PR11MB828026.namprd11.prod.outlook.com
 (2603:10b6:610:50f::20) by DM3PPFC3B7BD011.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f49) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 02:06:46 +0000
Received: from CH4PR11MB828026.namprd11.prod.outlook.com
 ([fe80::da9a:6f95:4772:38dc]) by CH4PR11MB828026.namprd11.prod.outlook.com
 ([fe80::da9a:6f95:4772:38dc%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 02:06:46 +0000
Date: Wed, 2 Dec 2026 09:24:23 +0800
From: Yan Zhao <yan.y.zhao@intel.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
CC: "Gao, Chao" <chao.gao@intel.com>, "Hansen, Dave" <dave.hansen@intel.com>,
	"Xu, Yilun" <yilun.xu@intel.com>, "bp@alien8.de" <bp@alien8.de>,
	"kas@kernel.org" <kas@kernel.org>, "ackerleytng@google.com"
	<ackerleytng@google.com>, "hpa@zytor.com" <hpa@zytor.com>, "mingo@redhat.com"
	<mingo@redhat.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "x86@kernel.org" <x86@kernel.org>,
	"tglx@kernel.org" <tglx@kernel.org>, "Annapurve, Vishal"
	<vannapurve@google.com>, "nik.borisov@suse.com" <nik.borisov@suse.com>,
	"seanjc@google.com" <seanjc@google.com>
Subject: Re: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Message-ID: <aw9zR0QE2Kalg083@yzhao56-desk>
Reply-To: Yan Zhao <yan.y.zhao@intel.com>
References: <20261126005417.976523-1-rick.p.edgecombe@intel.com>
 <awfqJfLIZkxprFiY@yzhao56-desk>
 <4b613304a9bf823c4045adfc9da7b3bcd1fee474.camel@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4b613304a9bf823c4045adfc9da7b3bcd1fee474.camel@intel.com>
X-ClientProxiedBy: SI3PR02CA0007.apcprd02.prod.outlook.com
 (2603:1096:4:295::9) To CH4PR11MB828026.namprd11.prod.outlook.com
 (2603:10b6:610:50f::20)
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
X-MS-TrafficTypeDiagnostic: CH4PR11MB828026:EE_|DM3PPFC3B7BD011:EE_
X-MS-Office365-Filtering-Correlation-Id: bd1e9207-7ecf-42e4-dd52-08df5018eb11
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261021135927099003|261021121427099003|261022075727099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 3pvR3xbbNjpQYTcH7Wrl0hYh+ojs5tmNkv9lzfyRtsWhdUHD1ybieRr+BYH9Tyf/x/O2XC66n4/gX3lBF++LXhyp4iMEpXmMWLOcGKn47QvCGpKTnDpCJJI0xgA2Kbkce5PV6wBMC73SVqUvT28G1VkO10OWArLIjxckIGR28hoCtSaoDleoRnCpkh5ILIZBy0PlUB/1b6Vh/hpc2Cp5zrjW3R5FtehSOVR80U5txKSudOHvKTTsavbQn2YypkfqiKwbO0u/8B8r9bIbziB0qT3Emim8GvvQCylbTqkZxd6LB0DizLhuxcJGtMIo8mJdX1ELpVEk3UJL4eb0aqCUswV22XSvp+wha2xpXxdSHlkfcTfDonRXqWTkVJwTvqSVjB6akf70S3XhTdwLJtWQDUibRsFh6iGNXM4dstR0iqmHuE+Mts6tEXdIGhAHB0RrDO5bHr1bK6wE6uk2R1de8x0TTqDmFmF4z4SKYQ9TyJEnEW5hQv1R4yQ6nUpBc9MDD+IIFrFn5H+i47LW7wzIIJQxqsCuFDIA46bCkL1bVVFHfmEwAu3glXxOvX46E9Z4Ka7xScdPji8yyOo1WUohBXFBisNMTB5fIhGXHhApGqflwdgX4fy7BHcy5h2WPMZ4tEMjbI8br+G6Sb8W6ABaCxjd1lDrxeOOzdueVyINw5I=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH4PR11MB828026.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021135927099003)(261021121427099003)(261022075727099003)(261009223027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?GTzWjpnv7JB/PFyKgb8ZhFkOhycdizbHCXsIMPryROYwaNtXljP0Q3/lqB?=
 =?iso-8859-1?Q?gC2FL1B2X8rjcies4/rWxcYdBtqovaTZi0hErpdPtglj5/o5tkGno51aRa?=
 =?iso-8859-1?Q?taSwkKzNbltP0SLe6Y7rfciZQjameMSvh08NO7aDJe+KGDk500V4lGsGYB?=
 =?iso-8859-1?Q?/X2A/jAghQxgH7VdExAYkir9ux5O5pYECxMaZxuQtRtGrbOrVRHQAH+LMq?=
 =?iso-8859-1?Q?GwjQet18tskvUADxO8iGyTOrEFOd8rp3WB64DAsWFPFZf5inVYPWi2XEXD?=
 =?iso-8859-1?Q?T9VlXgpDcpzLSBAzH2eGO9Bp072eLC+OmEjD9/PxJIbhlRjOJo2VA97CD/?=
 =?iso-8859-1?Q?BQ/L05hl12rCsiX1ZsHF6WRsMcJmdRv5Uf9AmTb7bdKUUPeAKijcgVedXh?=
 =?iso-8859-1?Q?ySzroWlUJIg5iiCjgrwMfob8LsKYILUFV2DaU9CuYcdAP1gdUShAgVcp7K?=
 =?iso-8859-1?Q?KXtzXexDA4cbKYiOMIFfBVd7pqbWEH8GVrOkHJ3BlPtQ3X9VCoehzpCPzb?=
 =?iso-8859-1?Q?AJFsbxg81BP84OqgRS7wrUU8Iy/v8gpEPqJH8MU41IvClL7GVS0ZQtCD5A?=
 =?iso-8859-1?Q?jcZGXUk2ljuqgVgnmfCfUAzxEjsB+nlYybSKbWNwUE2aasG2kkJP6Ib8zu?=
 =?iso-8859-1?Q?JjsGHDTzwWW+HtB1sa5jcX096QmyEfGmcsaAkDIYkW3cRH8JEGP227NY4Q?=
 =?iso-8859-1?Q?lD4CDTvpu4MJ+7cJGU2nLJyOFnkkRdY9CX5b+knkA8MYiY0CSOyrt6RBct?=
 =?iso-8859-1?Q?N6z68RB1thL+l91fhLxi6IJOeF4RX4yLKNpB8NUmrYO0pZLOn8syLWvJRc?=
 =?iso-8859-1?Q?IZaaDyUmLdWcv/HVKp16BUgTrpF7d0SSGAr1nePOmxY9bFcvFQVWuDlIiX?=
 =?iso-8859-1?Q?rvBESD7HceC2HXE6RiATGefINDQlI3/frTggQ7OGqH/90SYCVn6bsp9uKe?=
 =?iso-8859-1?Q?aVHj1B6DGccs1KtUwHDmrEq8uViHe9EkYSa2UB8hWtCwNvGsu9tQzyNczw?=
 =?iso-8859-1?Q?yLnhHpt9eE0JoLQKr4wAuWZLHIs+aw9lwTMEhzrPIXelCNVCGdOf4oVS5K?=
 =?iso-8859-1?Q?pOoOlTpo+3H01W+xKURve/ULyMxQOS3fvhwyMc9qIPuSuPOpScTx27INvQ?=
 =?iso-8859-1?Q?ccJBPMSuhQ0SKKsRQiMLJrYQTLpVF+QC8xhv0VU8VXmJlKeuWi/XTsGVML?=
 =?iso-8859-1?Q?mtioKWTxxvJQBSzdgd1drPmGeZ9lO0lOmPhDJU7PQ9M+fURLnmW4PlaTKV?=
 =?iso-8859-1?Q?dGk6rVf/YTlBA0KMBQ0FNBOEX0DtwdRIPtG5HmAY1DHWJyTluGcuHHw23x?=
 =?iso-8859-1?Q?ngbyHXVgm0sdJnGaMWSbna6JQ3XnEnFSGNqDRfSZfe6nvYP8ZeMxtcqBwb?=
 =?iso-8859-1?Q?5Tfi8JKf0uMU/lRjzYtqcHXbc9f+B7Wkim3YSK4oEAJfGmR6fupJ+FTFFP?=
 =?iso-8859-1?Q?0AvXghTiIrZ/zWnubRceIYAx0c3prMmPeUKJW90MayXlEprT7CMnBiH2FT?=
 =?iso-8859-1?Q?9WVmg9VEQmx0l3tUAgS9eQ41ZuyIagedlO4UNjuL+sV0U2qVscHUoWFAf4?=
 =?iso-8859-1?Q?dbxt0NwkIpoGgG3iOuO9hdNCzI69KGGv5y6WcrbxVUAQRApdFtdHQndT20?=
 =?iso-8859-1?Q?RRQCVdJ1NbsphwisvzJ6JPawycyuRxJI6+sDUkiJtXMoq3HyUOevI7DlvQ?=
 =?iso-8859-1?Q?KVGWGSCM+GDMqjlWxcgBHlhqavTRguV5PBKqJoe4AS/+azNbhEBpo8gkna?=
 =?iso-8859-1?Q?WiifsgN9eL3khOz71xBo/Txl8EkSWhf5+usOxgZnRo5tQAIyeYv6xAqjHa?=
 =?iso-8859-1?Q?DXhOfmFpeg=3D=3D?=
X-Exchange-RoutingPolicyChecked: ZwpqVYDowF8+8SjCXNQBnLjhwSKZYVG4qYuFv6wJ4ZaixZXd76cN9w43WRC/ZKDgnfnJ+N/nRxuHAlQMtR3raBOJh85yrxAoi6ZIQTwIp3c2DXVJ7HUxOHRj0Xd6Xfq39HvW89LBVsfKGmOUTQnAm3eLpPqNvR9bXAAF5l+bUsxX8IiKMlR9L+J5htFTI3Vn0/9RlfNfgIb6F6YoJtbFOsN+H/W9yoiZmCv7/adX0Ndme9Kgbvzn1BTqsGKiavFpG3mOd0pWrU+8IoEOoB1UTiaI2JIqpUywa8PNhIhINZ/MzfWIyhRstTDds3D/4crXlLv0OyYPuVS2/VnvfIz8DQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: bd1e9207-7ecf-42e4-dd52-08df5018eb11
X-MS-Exchange-CrossTenant-AuthSource: CH4PR11MB828026.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 02:06:46.4342
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vlKg5NA4vekTsHqdQpVVQeVaxz3K1a26ht7E9D8H2CKhVYvqZ7ZC2n1V9KI8uvyh+aGT+0IKzm6XiK9K7YsvxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFC3B7BD011
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 09:14:53AM +0800, Edgecombe, Rick P wrote:
> On Thu, 2026-11-26 at 16:13 +0800, Yan Zhao wrote:
> > > Also, I cherry-picked this from the last DPAMT patchset and didn't retest 
> > > it on upstream yet. Will do, but I'm not expecting problems.
> > Tested working with kvm-x86-next-2026.11.11, which is at v7.4.0-rc2.
> > 
> 
> Thanks! Did you test on and off? Can I add your tested-by?
Yes. On and off. Sure.

> > > +static int __init tdx_dpamt_setup(char *str)
> > > +{
> > > +	return kstrtobool(str, &tdx_enable_dpamt) == 0;
> > > +}
> > > +
> > > +__setup("tdx_dpamt=", tdx_dpamt_setup);
> > It looks like core_param() is perferred over __setup() for a simple typed
> > variable set from the cmdline?
> 
> Hmm... It does seem nice, but there isn't much use in the kernel actually.
Right, core_param() is later introduced. See

Author: Rusty Russell <rusty@rustcorp.com.au>
Date:   Wed Oct 22 10:00:23 2008 -0500

    core_param() for genuinely core kernel parameters

    There are a lot of one-liner uses of __setup() in the kernel: they're
    cumbersome and not queryable (definitely not settable) via /sys.  Yet
    it's ugly to simplify them to module_param(), because by default that
    inserts a prefix of the module name (usually filename).

    So, introduce a "core_param".  The parameter gets no prefix, but
    appears in /sys/module/kernel/parameters/ (if non-zero perms arg).  I
    thought about using the name "core", but that's more common than
    "kernel".  And if you create a module called "kernel", you will die
    a horrible death.

    Signed-off-by: Rusty Russell <rusty@rustcorp.com.au>


It looks like  __setup() is an old way, which fills "struct obs_kernel_param"
and gets parsed by obsolete_checksetup() during kernel boot-up.  __setup() does
not have knob in sysfs.

> > How about:
> > core_param(tdx_enable_dpamt, tdx_enable_dpamt, bool, 0444);
> 
> I'm not sure about 0444. We don't even want a sysfs knob for this either. It
> looks like if you pass 0 it skips the sysfs knob.
Hmm, a leading 0 is not a permission bit, but a C's octal prefix.

Only all 0 will skip the sysfs knob. With 0444, there's a sysfs knob:
/sys/module/kernel/parameters/tdx_enable_dpamt, with perms "-r--r--r--".


> > >   void tdx_sys_disable(void)
> > >   {
> > >   	struct tdx_module_args args = {};
> > > -- 
> > > 2.56.1
> 
