Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796187159;
	b=Vl2i5sV3ABHLZR3eKG3s6H+zPxQTJ9TtWxCdkrbwkvvDf5z7YRH16EJRoo0BMBYtoqBz
	 IGoUaDHkGD9DLqfifMO//QrE8XXtjmoehNKlP9YE8ATM4iCVVETl+fwVSDgG/rpMB99WL
	 nfpbIo6DFTgVkrIWg6u7dk3MwhpDzoMLQKYdEt504cvlLqo2yaSzusplkd98gFV1MOH9b
	 VnbFY8rIpWkGMf6yhFIvpfcpXvHkWCkmngqqTZvqBN8UUlyX9do/zYkwJp4wriVO9zz58
	 1fVkl37KOOmp1EdE/8HjccDjxXprtDTEo9KeKtPWf1BAuS/ZkO1QTYEmNsNVMYRATbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187159;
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
	bh=DX/CIdjzK4ePMOV34NUWaojKSH7Au6tg0hSoquMBQfA=;
	b=0HELFdR0wv4+vVyQ9RotB2NXHnv71CQxT1aO7EckfDxs0cPrtajahszZNsRBYkAljQFE
	 TpiRrQkV7K9f3jcoKK9Mgaj9kqmpDSeMQNL10vG6VvbUqqLU9Qw64vQ/yc8oj+36kJD2g
	 DPMiUgbaNxGarA95AOEs80dtGgwSY7iE+y03ncmjTwECvrGO5qJWDAPU1Hg1gmcmyrmQ1
	 Akc58cA+rS+Kqbajjz8p1ubXqczZz2NecnOqk1M6l1F0O4/5QZi6LY+WhzVV2aIG54xlt
	 zmTInPnEoMBW2JjlMI8KDfZNXSgpPOVIkQQ3aiteEY5vuSN2lj+5yS8+XTU5k1Xf80g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NqleXNgp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084B1606A322;
	Wed,  2 Dec 2026 04:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 084B1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NqleXNgp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796187159; x=1827723159;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=DX/CIdjzK4ePMOV34NUWaojKSH7Au6tg0hSoquMBQfA=;
  b=NqleXNgp1oMt8c1dt2qk8QHE89wnANL2SllSVxbl1GacH5nT8MgKzKe6
   x6EJwk46MxDnIgnsT0MflO1kFh6MEQ3yp7mK16RSBPkPCNf3kUg27uU8D
   kiBKR2mGxygsWxKG6bFkm3KOl6WJCCQzOuNf/3ylZ5GNNF+mWatRTn/Dp
   fMAdfI/Gnr8XoZbzF8juX21c+3svNOJiWqyBAwJnwTaNYAJXX9tZbzI9x
   CJuoaHTBye+dJ5Bik630dHVwyzJtTPUJll0aLjXUIp5k1QtMUwhv4Bqvt
   wkaqt6J6jXs8Lihg4xtrc0zpB89UjyE4qVK2RkOGGTIpmN8JZgXu+eeEU
   g==;
X-CSE-ConnectionGUID: Jocl6LQnQbWpWg9so9PkBw==
X-CSE-MsgGUID: gulV0IDKSFCr1Uy9DQCKEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5107294"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5107294"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:52:38 -0800
X-CSE-ConnectionGUID: RFh5KauaQ2mtAf6bZ22KLg==
X-CSE-MsgGUID: FoRWiIqaSw+SD6oW81+94w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13409751"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:52:38 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:52:37 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 20:52:37 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.58) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:52:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GaXeukuOm6me1RE5ajQ79tKHJlYy5/CwuMeVvkhgk3GSaU2iEaloyl0kuMlri5SJow6uu5LnWH4vdYAynLQSzC7TaqAiBNXUKBlxdXi/ePKLa8HgAsrQStNu1WGyJIkUWQgZOzE3EdkYWKvc84/BiNH/wCifk4nyGn7/utLGP5PDzRMcaA4oUHEZPdkK49o/fHFMjAiD3t2oc4qFN2aZLZcksQbcSuz3K5AAQSz/KnBRzRaSA86zCLaZ34tygMuQBttCbf47usRoWvpJbiRx14w+BQgHBERPDSiXdGTe7FNFCcOwbBbyBWISCmxfuihy6Cow6a1Uc9Aie9AKhnmbZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DX/CIdjzK4ePMOV34NUWaojKSH7Au6tg0hSoquMBQfA=;
 b=Ghp83CG0eez2PDFR0rekMXLOg3OanSJEO2jFBBBsHet3cPTZG2S7qEPm3uzwALPEqrXHR4wV7CfhsZ0EsPvVq2+EK1YUeoSL5XDqMKYd59/3SjAg6WD3czdxpY52bMDf8nLu9tFAP69TVW3yg/R8onzdJKMNKAgXPHSYUeYM8qPkmA4B1yKTLrgLsBwa0nn8ZmYPILLjnGhHiaxuosdsz8OyO3h1JfG8G9A/S8CQB4sg1L25o6gm62T0IGYRLFaumLQlTDrgguoVsOVUGogizZTbNe/qkJG1EOJ0tzomv1bmhpkW5LEtOT3lfWzx6YQ6P7IRDGxAHMHyFfiVDp8Dlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by LV2PR11MB472797.namprd11.prod.outlook.com (2603:10b6:404:302::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 04:52:34 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:52:34 +0000
Message-ID: <1552a999-ed6d-459a-ada4-635dd90dfcad@intel.com>
Date: Tue, 1 Dec 2026 20:52:30 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 07/19] fs/resctrl: Introduce
 resctrl_set_kmode_support() to register supported modes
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
 <e56839aa69cb287fb92a814403ac9b88ee35c6f0.1794437052.git.babu.moger@amd.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <e56839aa69cb287fb92a814403ac9b88ee35c6f0.1794437052.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW3PR05CA0001.namprd05.prod.outlook.com
 (2603:10b6:303:2b::6) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|LV2PR11MB472797:EE_
X-MS-Office365-Filtering-Correlation-Id: c45107ba-d259-4a23-b835-08df50301494
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022075727099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|5023799004|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: o8b9UJXUSj+4BDpO4Rq9iYpfJVNkD9yJj+W8Twk/DQgof90QfN7hXDLfcbEdPO1BI5p/ipZmcwEj1jAxm3/P4tU9lVIDLf1yJw+lO+UUt1jO60XUrQHepMVZQSy7X9HLW0ScXiZK4ab6Yk23S4ePHe6VPbvF7KguvrU3fpu0N3sCxh7jaH+jMud6P/7CE4LQil1eByBYerlpoJjH1ku1xQ2FhJR3ZDP8rhNoxPGprpJfywpELGMQsMdBRIr55UkQgfiPzJLEoY0huagmO408ZYUvekf2FPc13XUMlaIuBxYEFja5zQE+VfNBwFHRJ5ynl64PcHIeupnpmZwgRfhmJqTlChfRZ3K1CCoa+0kX7qqFeSRz/qrc1QrnZ4z+cRRg7n3XtniiKuF24xqDAqJZf8Igp4F3YKMm02uYZlK1XKyPgkGa0oASJdWlOPabwQOOpwdCsJVRsyY0bEF7P+hE+QyNWJiM8UVzhG9e94SyUHzGTBi6zmwenvhC0SMKGkm5ci4dP7V+viPb1CRiuQHwr7Wrm2XV6rs+3Bi3iVBseWYRsD/kJXdMF7ml0I03CG4Km98WW21WphBWNqcaxA+9V0vxjyQGe7fewa2zwPNF8mYkFRw7phlX41/7B+/bjNqCsj3QPEK0Y5foY6adUZmtBOJp6QMQBSzggdXsi6tiSp8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(5023799004)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YmxmOXAvZ3VydDdIbUNHT3BzNnZGL3FRQnVTckVuTnR1ZnRHb3dqdzdBVmYx?=
 =?utf-8?B?eitRYS9wekhYSGR5U0VHRVNFL1BkMnNhVC9IZW1sZk10c2JIcjBqYTA2djIr?=
 =?utf-8?B?WXlMZDN3YmptSzIwRnFOVWZFNmo5SnNKTklCb3RtSU1PN2dMU3JzbDFFbE52?=
 =?utf-8?B?VlNnOHNqZHNVcklYNHJiU2RSaUl2VUtBY0cvQ1hlc3dCRENpeGRrTDVaU2ZN?=
 =?utf-8?B?YndNNHBVVTZDYWpYTTBOZWdBVXJuUU0vbWNKNFNpSm5hUjI2UldKY0VCdGM0?=
 =?utf-8?B?K3QwYURMdEthU2dyRjNTelVjUmV5WDJ4RllLUU1nd0phbmhnLzRKOVV3a0Vr?=
 =?utf-8?B?ZW1KSlpQWEsrR25QTHhKQjc0OVlCYklWZTdXNXlQanVZeTVKV1RjaURQZDRq?=
 =?utf-8?B?WTJZbDE3RWRmMlN1M3U0ZnV2ODdDZHUrZ3FCVXRHZE82UGpxd2VZcUdydTdO?=
 =?utf-8?B?SjdRZXJWVzZNcHI0K3dtTUI3TFE3ODhQWS83ZTVON0hlSUsyc2xJaE45ak1H?=
 =?utf-8?B?T0E3NlEyeThRV2tHOFZ4NUtjYjBVN1BYLzJPQ1Q3ODV0NkUySEJxVTZscVJr?=
 =?utf-8?B?WTFNWU5ia0k0MWgxK3FJcWVVMzZOZEJCaVRqNUJkZG8rUWJiRHJoREhGWXVp?=
 =?utf-8?B?anNhTXhCWXBWeFgxdnRTZUIyNDJxQWp6cUVwbmZPM2lSQS9jNGRWQ1ViS0Rp?=
 =?utf-8?B?bWt2MmQwNnBWSDVhMFFlUmpxTWR6L0tUSVZaaFZTZnBYeHI2MXY2cVd3OWRw?=
 =?utf-8?B?REZVQlVwN0pxaXY4d1lWTE8yVXpaZnhqdm82RGZUSzBQWEgzYnlYUTlHNnhu?=
 =?utf-8?B?OUtQUHZ0N2NxeEhFVVBXOHVPUDFXeTA1eEVsYjZ0N1h5RDVDRXBIYXpXMys4?=
 =?utf-8?B?NU1oMHUwK0RVWjBkODZxZWwyVmJlcEFtbVpZdjR3M0JXa01yMklhTDk5cjB3?=
 =?utf-8?B?ald6cU5hd1JOWjYya3FxNTRINVNPU1V0VVRyN2lQcitlVDBscHhXNzVjTTFw?=
 =?utf-8?B?TEU2ZGkvdkdRcmZXaFVnKzJIc3MvcjdjYlJldWgxYVJmZzNTeTEwOWVnSVNy?=
 =?utf-8?B?L25yNzlHa2p0aW9nQnl5MHE3cUlSU0dXZTQzU1E3d3BXdzhEd0d0SGl3VllQ?=
 =?utf-8?B?dVkxMzg1VitMWis4dm9kdmhpamFhYmlSeC9BTU82Vi9neExnQ2owUkUrNE1u?=
 =?utf-8?B?ZmZ2ZERob1pmbjJUWjRHTGs4RWNSWVhCdWJxVU5YUGRZaG9Uak1zUWFFRVZq?=
 =?utf-8?B?UjgzVis0Y2NsNVV0VGs2N2lMYzJLN00rL1oyeG90SjZ4VVlPRVhyRHNlN3py?=
 =?utf-8?B?WlprMHZxNnJiS2I0NDd4WnRseFJlT1YwUmdianRIM3BNYmVyTjk4TjJPYnJ5?=
 =?utf-8?B?dktCMXpkSVQxelplKzlZSXJEMmxNQS9ia3pteXI3SkIxS0JpQ1REbi9xNi9r?=
 =?utf-8?B?ZldaTGJwWW9NVERBN1BXdHR6cGhXcnRzbEJvMWg1NXJtc3NoTkpkdmdSQTJW?=
 =?utf-8?B?MTBIem91Z0E5RmF4YkhLVGhMUmRiM2VEWUJnSlgwcENaRGZteTlLNjhUTnpn?=
 =?utf-8?B?cEZiRitCbzZpSHo5TlZuOHJIOCtLT3ZrQndFU2RkSHNqRWhYZDVkNkM0OTRH?=
 =?utf-8?B?bGlqWGtzSWFIU1A1OHVBMzJMOWViRkVBbks4aENCVXQ2cHJxaUxVa2k2TmZK?=
 =?utf-8?B?ZGpKUFZaOFJjZTFrdHBCU21ET3F6S0YxeFgxczIxT3ZWb3dFdE1tSDNlclNl?=
 =?utf-8?B?N242TzBhUkFOMjJxV3NJOEpVbHRKSVFiczJzNWZIUVc2VkdKZ1JnLzMwb1Jz?=
 =?utf-8?B?bUpJNzRoRmxmMWxHekFtZ0hrWEJrZ3didmRodjQvaFVobEowODBoYW8rNGhk?=
 =?utf-8?B?YWg1dzhlZFJFbUd1NC9FelFBeE9HY0duYmhsK1IxN2xiRlVQbXlpbTFNem8v?=
 =?utf-8?B?NWRqL1hjT09vNTJEaFhnZWEzT1JQL2RZdExMempGUitlZFR0UEZyR0Z6VXpK?=
 =?utf-8?B?ZkorKzFmSnpGY1JpMmd4SEV1TGRUdVNVWWRpMXJaOVN0WHB6a2VyS1lDM2FZ?=
 =?utf-8?B?VmVuR25QYktOUm9IajBuWGhMRmlOazlSNlJqSEVia3NFVVFPV0NHdHNxdjIv?=
 =?utf-8?B?aCtIcFFkSlJ4dnVObGdwY0ZRVHQxS0Y5anZBNDhHY1BLK1g4b2tzaHl1Vk5X?=
 =?utf-8?B?TDZqVGNXR1JLSXBVQ084MS90b0Y1bTBDZmFYN2FBcEtGUTAxRnhoUUVCS2RP?=
 =?utf-8?B?c3BuNXhNSlFtdzQvSHRiZzkvRkt6dXk0RnI4ODR2TWZ3VEhsUWkyVE1YRXZu?=
 =?utf-8?B?dHk4eDVBZEY2K1FqejloUG5PSVp3ZG51TVRVQy9Xc1V0MFdvMVlyU2RGNWQv?=
 =?utf-8?Q?AMZcFxB8Yvk4lUcE=3D?=
X-Exchange-RoutingPolicyChecked: OPIKhcGMExv9RhnuApA4QhO4Bx8Ynnd2mo8rLjbcRQCUjkLXcGKa4zwYMT958JCJCHDbzaEeC0cOZZ2awtFAQn2/4GVZE38dlTZios7+D48TF2uDf2eM4h2J0KOr20DCVkCGAzOMY7ETUW77BF7T/8PVE7HEClt8MUBJVal6zqvAB74sFAku3jEJk7kF68iUHIygiD5P9RpyloASs8a2v+augjAlTFUX4Ueh7adlNJnaPPFHqg4Jf7+d4tl6qafqHgt91snKvxgRYYrcqgPuHLOH4374izJ0HjdxbUGO/SA94DR1pROd6B9RwoKVtE0g8tOayAr8fDes/xXp45HyFQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: c45107ba-d259-4a23-b835-08df50301494
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 04:52:34.6157
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z0tcwLsvCpEhHHx6Hyvd0ccYcj0oDlH4Z6G/PSFX+KiS8cRFyhPD7bJiyXQlV2EHCtfHcV8eJaJa6n4JXB4wL+8Y13KsTcs29zf+8K17qXA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB472797
X-OriginatorOrg: intel.com

Hi Babu,

On 11/11/26 2:44 PM, Babu Moger wrote:
> Architectures may support different kernel modes that need to be exposed to
> user space via resctrl filesystem.
> 
> Initialize the resctrl_kmode data structure and add

Could this please motivate why it is initialized with the particular values? 
On its own it is a contradiction since this simultaneously state that it allows
an architecture to register supported modes but then proceeds to hardcode a
supported mode. Apart from the supported mode there is also the other hardcoded
values without any explanation.

> resctrl_set_kmode_support() to allow architecture to register its supported
> kernel modes. This is preparatory infrastructure for future kernel mode
> support in resctrl.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---

...

> ---
>  fs/resctrl/rdtgroup.c   | 14 ++++++++++++++
>  include/linux/resctrl.h | 12 ++++++++++++
>  2 files changed, 26 insertions(+)
> 
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index 443b41a4d467..28bd4c4d98f2 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -76,6 +76,14 @@ static void rdtgroup_destroy_root(void);
>  
>  struct dentry *debugfs_resctrl;
>  
> +static struct resctrl_kmode_cfg resctrl_kmode = {
> +	.supported = { BIT(RESCTRL_INHERIT_USER) },
> +	.active = RESCTRL_INHERIT_USER,
> +	.ctrl = KMODE_ASSIGN,
> +	.mon = KMODE_ASSIGN,
> +	.rdtgrp = NULL,
> +};
> +
>  /*
>   * Memory bandwidth monitoring event to use for the default CTRL_MON group
>   * and each new CTRL_MON group created by the user.  Only relevant when
> @@ -2297,6 +2305,12 @@ static void io_alloc_init(void)
>  	}
>  }
>  
> +void resctrl_set_kmode_support(enum resctrl_kernel_mode kmode)
> +{
> +	if (kmode < RESCTRL_NUM_KERNEL_MODES)
> +		__set_bit(kmode, resctrl_kmode.supported);
> +}
> +
>  void resctrl_file_fflags_init(const char *config, unsigned long fflags)
>  {
>  	struct rftype *rft;
> diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
> index e43415ae6e0e..519c28c63bc7 100644
> --- a/include/linux/resctrl.h
> +++ b/include/linux/resctrl.h
> @@ -741,6 +741,18 @@ enum resctrl_kernel_mode {
>  
>  #define RESCTRL_NUM_KERNEL_MODES (RESCTRL_KMODE_LAST + 1)
>  
> +/**
> + * resctrl_set_kmode_support() - Register a supported kernel mode
> + * @kmode:	Kernel mode supported by the architecture.
> + *
> + * %RESCTRL_INHERIT_USER is a default mode and does not need to be

"a" -> "the"?

> + * registered.
> + *
> + * Architectures use this interface during resctrl initialization to
> + * advertise supported kernel modes.

Architecture should call this *before* resctrl fs initialization (resctrl_init()), no?

> + */
> +void resctrl_set_kmode_support(enum resctrl_kernel_mode kmode);
> +
>  /**
>   * resctrl_arch_configure_kmode_global() - Program RESCTRL_GLOBAL_ENABLE_PER_CPU
>   *

Reinette
