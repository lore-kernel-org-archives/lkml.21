Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796188325;
	b=Kzj6gqhiqLmREhJGQGS8514jMlOHJD5r3MIVWcMrQ664kPu7VY0gQawhGxmA6h6B31H+
	 6G4uIL7WP7q4Kl1lJ57oILzcEVnSe5/GF+hyNOP8Cw6yxFDJkKIMt9XRwXKsbE1tuZ8eI
	 ldx9N9JMafI/TOJ9asdSAivXeOnOoYydbOahd5+sBxFHfQmLDGZUorCxWz0sGzPZ+niOm
	 ll0eJPFVqKhPBMPestCBYuHBdP5EAIvBum+ljO1l6PzZXO4ysTO5t8vhORliYqhXdGCBF
	 R8dSJDCGsUz2F0VTKyc+KucyQ1SZdT8qrIZo6Dkwe12BtIZh1gqo2pIDyD863rModtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188325;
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
	bh=QOqBfdGS+1xDHSaX8ALAP0eX+EXFGC8rq+rFAxeq0/k=;
	b=eCM+VM78aKZwcYJvL+958soFdWSC1GI3UC6iNTs3yopA7XKVbDR8PvX9eeFFEri0qHt+
	 SazeoAa2Cl7wdDX3eBSimM8aGa4GbitzMCbfj8uEguBbE6izSHWVpA6NEKb8prMYBquh5
	 vpSWgtKopOBIACBtfBobb4qxUnnx0IZR1sgetlWKkAxxVXqG19MoubZlel6wermDkTI5g
	 AKcBoSRby3WxzhIKolF0o0isHpTQWoLMWpJ5+G4sc5Yt6NXHBCKm1Psi/1spXZI6SlxK0
	 tr6ln8BKFoX7LVf9upkMZZB8Bb1Q8sMhxJywGYj2Y4M8pdNRfjLblP8o21b9HJejIRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V9aGVmCY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9439A606A31A;
	Wed,  2 Dec 2026 05:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9439A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V9aGVmCY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796188325; x=1827724325;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=QOqBfdGS+1xDHSaX8ALAP0eX+EXFGC8rq+rFAxeq0/k=;
  b=V9aGVmCYbFgbWu7ZecRQ3Peyt0CFIEp02yS1Q10Brx8a00llZPVsgxPT
   h5mp9PEUEbc5ebGNfCEjrs36L9eRj6WT22+fcb7zi3Wd7ixsaERZOAiyw
   J6edwFkeKMMtooNzE7TCc5mGqUIRQisf8bq0cGPDs0sJJYWHo8uZrFlnB
   vkHKFVcBuu6N3dts2Q54pHo9AzX7wwpN2COhyf0N2vwteIL94tgLdM/uD
   B51FBSeJ20r26jK4ESqz8g/hmxmima6cAizDi2HTYcVD9hcSRnT9MoSGd
   tMkreR8x1UocXF4fK/QWi1aJmn8lSdDe5JbaNodasP/y5oWgnoVtQJXFC
   g==;
X-CSE-ConnectionGUID: 6nUHidkkRnuaEtTEs373Hg==
X-CSE-MsgGUID: E8jwKKxjQXO9Iua5JyqJHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5001709"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5001709"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:12:04 -0800
X-CSE-ConnectionGUID: JgjLYHNWRjGNlw7WY3ORYQ==
X-CSE-MsgGUID: W+B39FTbQ1WreU3YWQQWxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="15180417"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:12:03 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:12:02 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 21:12:02 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.21) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:12:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xAnhkdYJez6aRbSmIFU9GdEC9R7yGoDbZ5q5qID/xvvByVW4+V9yx4+Oo+mgTmaVA8Q2B1UtoCe7xne4j2GR5zvolkUx23+hxJeO4wjK8yLnlGUfxpedGO9bfgOaWO9I09TQIzusHRMoE3IjjN2H+U3EUYNrZETANFo+vZvvjTfMly/SBP7hWojC3tANvDcZ/0hQ3UcDbRtlXRR3KIEIykoNv6ueAhT9h8dFbx/xvNBP/qmokrBn8FBp2z4Nf6BA4rITGylXglWNGZrZcfC2RmwLdszbSQFzoF7/67FWC9Z5EZbOC9XljIfAj+/8EdAwPq4UZ1TgL3LEW6NTG98lTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QOqBfdGS+1xDHSaX8ALAP0eX+EXFGC8rq+rFAxeq0/k=;
 b=f+meerciwdFPquTK4clBTnfYn/KlDpThe063l7hMURPCqWUzmKI6/SVYp94TbzwexuelFfX2UgyaMcunaoIhPm2s8Ce4aMlOUlQgPld8Qh4xdgFT+c0h1hDLuhspw+EMcOM02eFhBSwipHpxR5NHFhn+q+lL8vQDwCRaT9ocOfvgTlIGB/LGvJ81wWXPw+gNTA95vI900ZZNt1+LU2sJjvi126ISiqrrcbhslPNU4DsGuvmgC1AWqj/FeoQ3/59PRO2QOtOiY4yRKD0vg+DwDeAmcF5iz8zmZu4LMa7zn33w32kbJgbAkIA5gyV7E3oHSulQmKNvcbZj3OBG2X2R9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by PH7PR11MB6931.namprd11.prod.outlook.com (2603:10b6:510:206::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 05:11:59 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:11:58 +0000
Message-ID: <36f63c34-6ade-4ca1-becd-3043b4c8a6fe@intel.com>
Date: Tue, 1 Dec 2026 21:11:55 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 18/19] fs/resctrl: Allow userspace to write
 kmode_cpus/kmode_cpus_list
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
 <f236e7f6d752b59d8871e13e439357221ee2c503.1794437052.git.babu.moger@amd.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <f236e7f6d752b59d8871e13e439357221ee2c503.1794437052.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0079.namprd03.prod.outlook.com
 (2603:10b6:303:b6::24) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|PH7PR11MB6931:EE_
X-MS-Office365-Filtering-Correlation-Id: fad2380b-5540-4423-ce48-08df5032ca6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|10067099003|56012099006|261026140227099003|260925021911599003|260925021311599003|260925022911599003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: ePDSoXaT3xlq17oezIggfcM7iHhQ5jZ/L26PBFeeGbZf75em4MoKudIKORlf0QgFQQcZO7wUwxzqMmfaq6igbOJmCzqh9WvEn+QRkkRNKHrLfB3geDst8EH4pEwMj6CTXRWM3Eb1i9wMYMjlRbCV23ZJeZ1y4pUcMI7Z83LDhIWIROsXLaSweAl5fOpyqa/5RE73bhrtdJjJ+5pRYaKIWS/0H5eZHMtuW3XYh57vhxPRCIuApBssSD7+Xuk7hYjHMUYz5t0wliAlvAouLtlBfWZuBtBBc2OQ8HFf3IeHmqtyFqfYOq5iRwSMdWjPbukDqYXy+5TlV4hjjnBBsmAWszsZ3H4j24hMbgMC/ZgviFfv9+fshxQeeOaXOPekTdP37SyiVtSxmbTHi4mdT9fsxSk/IBNlh1LuHcU9+px/7O4SzJ3YvYFG0pZbC7uLGaN6sJSqtJee7hAxxI3KYa4fBhfsG57otLHog5ikmBpZlRpn4XPZB3B+tsFefiuON18AlTF96BQJC+pTmg7R5ZeApnOcrpusSiUEx4j2zBDB+zbRpomqFOM3Od6EBVjcUafSvofT7PXwL8XMmN6cJeDGZbRESoT54AsfKtmTDfQp5F7zpcPYsBTfQQlyBEDtWSarYAdhdJ7xnZ5OC3s6gm1ruxYzUfwN5pXRMCxADd95S1g=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10067099003)(56012099006)(261026140227099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U0Y2NEIrV3dOTTM1VVFPNUVwZHQ0SjJtTFpBTWo4S0Myek1aT3B3eTl2NFpG?=
 =?utf-8?B?V21neDlPQVFKOXhFa0hVRFlrU1lMM3RWbVViTnQxN2hlUUdUbm44NmtTNVEw?=
 =?utf-8?B?L2p0YXc0eEZPZjVicXYyRHo3cHVxR0xCVDU5MFZnVTBpRWt6MVJMOVNmNjJD?=
 =?utf-8?B?RUVIbm5reU9DSG1yMkxxSHJCSlZ0MnkrWGZpYUpJdnB6L3JQZTFNdkgzQ3Z1?=
 =?utf-8?B?ZjVQZ2tmMDhWVmFIdzNQc0dCNjdWRFI5ckdqS09uSGpVU1Q5czVGS0R0VVFY?=
 =?utf-8?B?cWl2MnZ4UnFTMkpvMnYyWkVkY29tN1ErUzFYbG1FMnNwb1RKdDVDT25rV2Zn?=
 =?utf-8?B?VTNWU2toQmh0ejhER0hKd3hqaVVlN3Z3cCtMU0pWZTlEeHdhcnUvZzB5TDVj?=
 =?utf-8?B?NWV0R05rWFNrT2FiRGl4Z29vQk03Vm93KzFmL20xQTUwYjdvTUQ1UVhaSlF5?=
 =?utf-8?B?U0lnOUMxN1FTTVNYazJCVDh2OE9wVUZJTHhDSnIwQXB1MU1raktmTXZEakhN?=
 =?utf-8?B?WnVMVlErRmNKc296WVVlb05jSWNLdGNabFg3Q0ZOY2U4YzFvSUNna1FuZzNk?=
 =?utf-8?B?OW16N0QvbUdsSzgyTk5mbVR3ZmtOemFQRjlPTXRnelp4ZnNUVzBEb0w2Vit0?=
 =?utf-8?B?akdIZGVLMFJpalNEMWV0UHc2QnExVnpSWDdBSnYxY2pwTW9FamxUR2NMd2xm?=
 =?utf-8?B?dnhMYzJRbWd1dXJ0L3pORFROa3BoaEs4T3g0K2xEMWlIOXRtRkp1bW1qQ3BL?=
 =?utf-8?B?VkpLUlltcnJTcjRjQ2VQQXpTeTEzdU9WVlQ2TkFsdWtyM0ZqQ21lbzNBY3B3?=
 =?utf-8?B?alBtLzVneERvS2Uxb1daTnhYWk1qbFBOMjdYTGZBYm5nUGNtamcyUmc4SklT?=
 =?utf-8?B?RkZZVFF4UTQxQmpneXY0MTdRZ3huZXE5SDNlQ1dVSW5LU2hWRkEwcnVEaEl1?=
 =?utf-8?B?UmphTEk1Z0lnRVBTWjZNU2l1a2sxZC9wZmErVXRzWGIxdFFnL0xTdy9hTTRm?=
 =?utf-8?B?dXhtdmxiWTJCTC9Xc2JNUzI4RFRuUDZua0VwRVkzT3R5Kyt2cTVDOXBlY3dG?=
 =?utf-8?B?UDZ2T3JQMTBOcFB0QjFRa1ZtR3p2WVd2WFFKdUloc1NPWkcxWml3ZXFKTWE4?=
 =?utf-8?B?WmhrZUdZVkpuUHczSmRoYWdaNCtMdlVLQ29oUVN6ZFl1TXZhRno0Q21zR1I5?=
 =?utf-8?B?TkcwNExKN3RZYjAxd1BxRHZVcFlEWCt4MVVyZzNSc2hOQW9vd1JpRy9RZm11?=
 =?utf-8?B?NWJWREZLc1l1WG1WRThnc3ZUSndLOFdUUWZJci9QSkZIZDdscjlBcnlGRnJZ?=
 =?utf-8?B?eEZUQXFyK3dFSkZleUt6d3R1dGUwVEpNU1huVE1QOUhqTlBzeWlTL2l2bTVl?=
 =?utf-8?B?cmdTakdyWUJWbHVobHltL2ZCSFgvK2FFTC9oM1hvMW8zZjNPR1Zla3ZnRDF2?=
 =?utf-8?B?b3ZHMTdibEhHa1hUS2tKVmhYM1NyZlA4WGlDV1VOYUdsZjJJdUtrR2FiRExY?=
 =?utf-8?B?ZmFyNUh2RjNSSjVaTGNiL3ZnS3c2N3YrWDVrQVR2ZUZ6MW94RnlNSjA3UjR2?=
 =?utf-8?B?TldiYmR0Y0xpVFdUdld0bG1DTHphT2k4R2lDSVRKbnoxc3JKd3NEY0ZSdDhS?=
 =?utf-8?B?eW05akRzWVUwSG53czJvQW90Rm1LTmE4TDRDR3hGRVpUWlkxTzdCem5RV250?=
 =?utf-8?B?Tll4RHUvZ0NncWlSZXdqK0cwNENRZTIwYjVkSjk4dHcxVDlxRUFQSkZQYlpq?=
 =?utf-8?B?QXdsSEhoa255SFB0TnFER2hTcFdFL1RXT3E1eEtsMEFxSk9iN2JxQjlzL0hv?=
 =?utf-8?B?TTljOXgvRHdmQTlpdVFqU291T2p2MTAyQzlkTnF4a0plV0dic0svRk9heFF2?=
 =?utf-8?B?QU13aVhNM0dxQkxRdEVSaUdWOTBIelg5UGxsd3oxV21mSTdKeU8wV2VWUFNS?=
 =?utf-8?B?QzZ0WlBVZjNHa24xb3ppU204cEVLVFFkU1h1eVQ2THdlcmpWYy9nYytBWDM3?=
 =?utf-8?B?ZXlGaDlrU2g5VzlFOXFCbWNTMWJUSUdQMTBNbDlURExMNFhZblp2Y2M1SVIr?=
 =?utf-8?B?TUUyamhSR29CK0lwbVZ1cDhlVERxVUxKWVBUMGh6L0sxaDNrWkZMUmFlTTJN?=
 =?utf-8?B?SldPZnIzUVRjclVsZ0lLcXZRR0g5RlpxZWVtSUpJWHVCK2U5LzArU3IzTk9K?=
 =?utf-8?B?OTlXazRMNnN6MkpDRURNM3JpSzVMd1dNd0J6WmtlVW5acFVhMERFbjdRNXhk?=
 =?utf-8?B?dzBwY0ZZNmNiM0JSWHo2U24zeENDd3hMclZtQWF2b2JESDI0b05PZys5RDVI?=
 =?utf-8?B?eGZUU2VRUTRQcVVyejhHb0JxOUt1VjVnUU56U0xOWndkMFUvc0Y4WUJPZE9S?=
 =?utf-8?Q?08PWXZ6wK9IL2p40=3D?=
X-Exchange-RoutingPolicyChecked: KUrbsS629f8AcejKVq4SyFPx5v9v75aA5kRwYj6+htNRtAobjQfAfwCwCPuVYVTyWTiUItEhE35iPtGvqoalN3ZW2Oq3+p9TxU+Eti7tyXDkR9OY0QLP643Z9i1QYSmP07SDQgMk+BIacX1KQs04Ubs40M/BL2p0+ecaIu8+eEWHh1CCFQ6ZhPZe2MtttHKIl8TVzwF2kGyfNZyeGs2sBpEmfEcWAycYyw5Mkf1r03fpz6T879YeTvsqjXGfwgk1hgCCxMuGWa3dCDPHSyFQOHzr3Lu9LlPSU7LXUTBLUVX1NDAW5HV0IEZJXkWdRRtYqU/seDLW5nzCF4LoUbYWQA==
X-MS-Exchange-CrossTenant-Network-Message-Id: fad2380b-5540-4423-ce48-08df5032ca6e
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:11:58.6188
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vstgZ/M+r0ct0QEt0ndWftwWhelYWvUZMuiEsuqjI/JHSDpZXN2mNj9o8PKh6uQjtg3CnogUtI1pTpERkkphfGTLv8J2xJ31gJKvCKEkPCI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6931
X-OriginatorOrg: intel.com

Hi Babu,

On 11/11/26 2:44 PM, Babu Moger wrote:
...> 
> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
> index 1a1877222624..2f0f6f01766f 100644
> --- a/Documentation/filesystems/resctrl.rst
> +++ b/Documentation/filesystems/resctrl.rst
> @@ -716,6 +716,36 @@ All groups contain the following files:
>  "cpus_list":
>  	Just like "cpus", only using ranges of CPUs instead of bitmasks.
>  
> +"kmode_cpus":
> +	Accessible only within the resource group backing the active global
> +	per-CPU kernel mode (see "info/kernel_mode").

I think it will help searching documentation to use "global_enable_per_cpu"
instead of "global per-CPU".

> +
> +	Bitmask of the logical CPUs used by resource group backing the kernel

Similar to earlier feedback, this can be something like:
	"Bitmask of the logical CPUs on which the global_enable_per_cpu kernel mode
	 is enabled."

> +	mode. When kernel mode is activated through info/kernel_mode, every
> +	currently online CPU is included. CPUs that come online later are
> +	automatically added to the group.
> +
> +	Writing a mask replaces the CPU mask. The mode is enabled on CPUs
> +	added to the mask and disabled on CPUs removed from it. An empty mask
> +	disables the mode on all currently online CPUs. CPUs that come online
> +	later are still automatically added to the group. The mask must
> +	contain only online CPUs; masks naming offline CPUs are rejected.
> +	Errors are reported in "info/last_cmd_status".
> +	Example::
> +
> +	  # mkdir ctrl1
> +	  # echo "global_enable_per_cpu:ctrl=assign;mon=assign;group=ctrl1//" \
> +	        > info/kernel_mode
> +	  # echo 0-3 > ctrl1/kmode_cpus_list
> +	  # cat ctrl1/kmode_cpus
> +	  f
> +	  # cat ctrl1/kmode_cpus_list
> +	  0-3
> +
> +"kmode_cpus_list":
> +	Just like "kmode_cpus", only using ranges of CPUs instead of bitmasks.
> +	Writable with the same semantics and restrictions as "kmode_cpus".
> +
>  
>  When control is enabled all CTRL_MON groups will also contain:
>  
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index 86bd6a66812b..0d67e7086e25 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -427,6 +427,114 @@ static void resctrl_configure_kmode_global(const struct cpumask *mask,
>  					    enable);
>  }
>  

...

> +
> +/**
> + * rdtgroup_kmode_cpus_write() - Write kmode_cpus or kmode_cpus_list
> + * @of: kernfs open file
> + * @buf: CPU bitmask or list from userspace
> + * @nbytes: length of @buf
> + * @off: unused
> + *
> + * Update the CPU mask of the group that backs the kernel mode.

"Update the CPU mask of the group" implies rdtgroup::cpu_mask, which is not
correct.

> + *
> + * Return: @nbytes on success, negative errno on error.
> + */
> +static ssize_t rdtgroup_kmode_cpus_write(struct kernfs_open_file *of,
> +					 char *buf, size_t nbytes, loff_t off)
> +{
> +	cpumask_var_t tmpmask = CPUMASK_VAR_NULL, newmask = CPUMASK_VAR_NULL;
> +	struct rdtgroup *rdtgrp;
> +	int ret;
> +
> +	rdtgrp = rdtgroup_kn_lock_live(of->kn);
> +	if (!rdtgrp) {
> +		ret = -ENOENT;
> +		goto out_unlock;
> +	}
> +
> +	if (!buf) {
> +		rdt_last_cmd_printf("%s: Invalid input\n",
> +				    is_cpu_list(of) ? "kmode_cpus_list" :
> +						      "kmode_cpus");
> +		ret = -EINVAL;
> +		goto out_unlock;
> +	}
> +
> +	if (!zalloc_cpumask_var(&tmpmask, GFP_KERNEL) ||
> +	    !zalloc_cpumask_var(&newmask, GFP_KERNEL)) {
> +		rdt_last_cmd_printf("%s: Kernel allocation failure\n",
> +				    is_cpu_list(of) ? "kmode_cpus_list" :
> +						      "kmode_cpus");
> +		ret = -ENOMEM;
> +		goto out_free;
> +	}
> +
> +	if (resctrl_kmode.active != RESCTRL_GLOBAL_ENABLE_PER_CPU) {
> +		rdt_last_cmd_puts("No active global per-cpu kernel mode\n");
> +		ret = -EINVAL;
> +		goto out_free;
> +	}
> +
> +	if (resctrl_kmode.rdtgrp != rdtgrp) {
> +		rdt_last_cmd_puts("Group is not backing the global per-cpu kernel mode\n");
> +		ret = -EINVAL;
> +		goto out_free;
> +	}

Another potential user of a new rdtgroup_backs_kmode_global() helper?

> +
> +	if (is_cpu_list(of))
> +		ret = cpulist_parse(buf, newmask);
> +	else
> +		ret = cpumask_parse(buf, newmask);
> +
> +	if (ret) {
> +		rdt_last_cmd_puts("Bad CPU list/mask\n");
> +		goto out_free;
> +	}
> +
> +	/* kernel-mode association is only programmed on online CPUs. */

Please pick one: "kernel-mode" vs "kernel mode" and stick with it throughout
the series.

> +	cpumask_andnot(tmpmask, newmask, cpu_online_mask);
> +	if (!cpumask_empty(tmpmask)) {
> +		rdt_last_cmd_puts("Can only assign online CPUs\n");
> +		ret = -EINVAL;
> +		goto out_free;
> +	}
> +
> +	kmode_cpus_write(rdtgrp, newmask, tmpmask);
> +
> +out_free:
> +	free_cpumask_var(tmpmask);
> +	free_cpumask_var(newmask);
> +out_unlock:
> +	rdtgroup_kn_unlock(of->kn);
> +
> +	return ret ?: nbytes;
> +}
> +
>  /*
>   * Update the PGR_ASSOC MSR on all cpus in @cpu_mask,
>   *
Reinette

