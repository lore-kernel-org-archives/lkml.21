Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797025629;
	b=yTPR10DpfsSsAJtCLEt1lDA41TeuygZYY3Cg5qfb0baArRiLujKf3wzleKS+h9XbOtqi
	 BsfFs159/PPkle2m9FS6oNZoFrgc8x6KaJ1XdFOae7OceyyuElQr+IDYv/BTGUCDWQNTz
	 V2b1xzWZIPwsvRFYMKf2oahdMOc7RsmuP8VL+7mqrLutF7VdfoW7yZmtd9Jo/il8pXA9M
	 A4pc/OYPtTrVEhAC/vB22RsXIJtLt+NrZ0AXk67awINq71SrsspzXghNgVDFkCpGzxAbu
	 VaPI/UF7QFIG7rHiQQQ6CzoTa1NIUhrPRBL1mSY0uYZ/WizdVYLOb0Q6Qc347yLuGLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025629;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:From:Content-Language:In-Reply-To:Content-Type:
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
	bh=I76L5ZMdNfwMDGpHH0B5OdIHak0q3yA30rNhkqGCCVc=;
	b=HeRwHM6FKEeDEnS+l9b0//b42AAMAqnGMFJSLMgyxyFS4D4ZUpijytHKbuXxaJRH5t4U
	 xtdSUBlBx3VkXuZrkBvparlWlTfD90ymIPqiICL4A681W7bh+b5ZVda2xs9eyrFif0XZ5
	 HLyRZdS2q4yIno33Q/7SrOD7ndoS9wlIQjJX6fhfGXeu3oTmaINuwISgWvejJ4ZzHNEMa
	 4WMWKxWEPUbhRXqlS7Eqq34Nnazp9SW6mzzWaqlClrBQP99pTZ01qbTOQBXEDUgZOdapA
	 4uXjXrWmfb8LnSh2D11pzBrlbKKYCOs07pcqmBolf1AX6tkcXtjUyBd+UzYziEMQTNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YPqQDlXP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDB4606A31D;
	Fri, 11 Dec 2026 21:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YPqQDlXP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797025629; x=1828561629;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=I76L5ZMdNfwMDGpHH0B5OdIHak0q3yA30rNhkqGCCVc=;
  b=YPqQDlXP6ukzGi4wtYPTe/dPLMptaKWySHGqkMTfaBbSL5JBlbzNM0ag
   xQGr5NrCcyJDxTxw8kqgngb0IYJs5tDEmJIqjOoehAyjEyCbzZTeXgQXa
   P0hZkKo+EMNX3eYr8E3rEV27j0d47+gYweSpV9rnisaByUvqrgloUMTo9
   ipMrPhlN/J/8SOqiNCvlfjf4Vb0cNv83fvr0hNj3o+5MplGWvXVNHOBVf
   q2umpL8FAP8NrCc3Vi+K6AQYEpW42HV6CRZheQFUcxx4sn3mgAIwmYwvI
   H0/q4w4y3NGrWi49eMD3BtpgWSLWDD+4iZJ0pnEv85QhOHjbjUYuFf1KO
   w==;
X-CSE-ConnectionGUID: Ru9wtKTUTPKeuHJ7ypacTg==
X-CSE-MsgGUID: NY1zF4OeRR2LEuODuKwlrw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6081280"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6081280"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:47:08 -0800
X-CSE-ConnectionGUID: TNc6vINESuKx25kVqroOlQ==
X-CSE-MsgGUID: 0Ejx1zhfSQmZ3e6fPeVTzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17615684"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:47:08 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:47:07 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:47:07 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.33) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:47:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n8fwgXhH0kQ0e8ewG9++PTpEQFh1LFf5/epgzyoi8PXgIe8NQh1awfp4LVIDTbi1ZXZgBrYk9uQ8S5XgGGBOsnMM4vgfjlAFXig1dBPcKHPNiBcASiMfBnSl4li/f4biMGS0xLDMaS72YC/pqa7wKIrSRccKn58YoNyeiqObIE2IU9EKkjMNuk0R6nTE+aALIZI58v6F/8drV4fFIIncpNZjF7H41V40sPv6tsdPT+L87GsprBaDOb8GaBpQWKGEX8wQ4VBsVEW/eO6Lj7xhfoDYfJLRl9jAMcUKvHeiOeNEimgM4qh5WrPvATlZd4X/aMrcT2eHrGjsbpth7jd9zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I76L5ZMdNfwMDGpHH0B5OdIHak0q3yA30rNhkqGCCVc=;
 b=WREtUwN/AHKeM7PfNeDhT7t/Zjxn2kDJw6t7P1+mDx1sYxZ8dDOUbe/0z5jEMYb8/9DJVRrIjvcE8bNzmURDE8i+bY9mVU7+k2ZpWLp2Mx5IlSjVNNhaYb23Lx+CoDkG6IfSmFhwxfKZXww64gdzTbwx4N8BZpXF4DDwH68WI0DaxJjQ+jBi5yQ0xBu871eV0ITL1Hm/nBUc+GyFI/GhMwQAPMJHB3wy+jH0nXIDlWDDnRWacEpjA2aLmpmNzv4T0gPKJ0t27cKZjnmxhkI4NzD3JGIX1DQJ2S+r5Snjp8OJNnPVMC+efGAb8ET0x5qcR3uN6bNPf/O7RFbxI8viyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV8PR11MB8462.namprd11.prod.outlook.com (2603:10b6:408:1e8::12)
 by DM6PR11MB4737.namprd11.prod.outlook.com (2603:10b6:5:2a2::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 21:47:03 +0000
Received: from LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad]) by LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 21:47:03 +0000
Message-ID: <3891eada-4970-4494-a1c5-9097559e6f86@intel.com>
Date: Fri, 11 Dec 2026 13:46:59 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 0/4] ice: fix DFLT Rx rule handling for promisc and
 switchdev
To: Petr Oros <poros@redhat.com>, <netdev@vger.kernel.org>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Aleksandr
 Loktionov" <aleksandr.loktionov@intel.com>, Simon Horman <horms@kernel.org>,
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>, Grzegorz Nitka
	<grzegorz.nitka@intel.com>, Paul Menzel <pmenzel@molgen.mpg.de>, "Wojciech
 Drewek" <wojciech.drewek@intel.com>, Marcin Szycik
	<marcin.szycik@linux.intel.com>, Martyna Szapar-Mudlaw
	<martyna.szapar-mudlaw@linux.intel.com>, Ivan Vecera <ivecera@redhat.com>,
	Alice Michael <alice.michael@intel.com>, Jesse Brandeburg
	<jbrandeb@kernel.org>, Patryk Holda <patryk.holda@intel.com>, Rinitha S
	<sx.rinitha@intel.com>, Aaron Ma <aaron.ma@canonical.com>,
	<intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>
References: <20261202071642.2527605-1-poros@redhat.com>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <20261202071642.2527605-1-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0033.namprd05.prod.outlook.com
 (2603:10b6:a03:33f::8) To LV8PR11MB8462.namprd11.prod.outlook.com
 (2603:10b6:408:1e8::12)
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
X-MS-TrafficTypeDiagnostic: LV8PR11MB8462:EE_|DM6PR11MB4737:EE_
X-MS-Office365-Filtering-Correlation-Id: 8009d25a-151d-4b10-d042-08df57d04aab
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|7416014|11063799006|261021121427099003|261021123027099003|261009223027099003|261026121527099003|261022075727099003|261022105027099003|6133799003|22082099003|18002099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: OJioj9z/w52LylRyySqro8peiIDs9TO3sEjc9Hz0LLViEIsIkpYaHHLti842pWYxFjl5z++ZChQa+Uj0U/QQkabJFHvza4LdDLJWtwTvnGXMWYb7TqYdMWxPyJhTR81iel68hHbWamZNWDkyH+hBbKEguPA0IoRpX01ZyLsslZqdsx+kENEG6wTF/NTs4HVeNBCq+M/Fw+3/6GXfXYMntZLssyEM2Qu+b7X/2gv7Y2necohUJx7103WMM3uZAr8ei3w/7gg8bBoWiANQYydSM9VNNWHpEAP/UIDV5WKAvK6KP6dzFonX21ZP4ZK8nRn/D6loR/6u+rfPrSsnhr4tDna8+4tPxQ3PN2RvVBRnb4SXIXdzumJrTd43xd2YwwL/qzXekcYcH0/PaSgH1y0eJZNfak0tKoE7lRmfvT+cajYpqGR0xVvlNcebcyPzXE6YJVVjQhJowBGHHI26kScDEWAC/y727iu7wTjqTe9xh24kDUod7ITzb4YtN2pej2kdGF2jJ6SZ7bTgXtdjnfDj81nAnjhsuc1w7MfvDxrJX6P1giKpMxTlnK3sEEQo18ZWIQmrQDUZETn2aPj8PWp1W32N1NT00geNfFhPotYTiZz9swJ8agl6LUdPF87WadDV
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR11MB8462.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(7416014)(11063799006)(261021121427099003)(261021123027099003)(261009223027099003)(261026121527099003)(261022075727099003)(261022105027099003)(6133799003)(22082099003)(18002099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eWFxUG50ZlFMZGRKYUZGbWxqVk4zREs3U3ZJa2xwRzkyU2RoazBGYzdWZHpV?=
 =?utf-8?B?em14Q2tTd3g0Z1NiS2ZnYURSTEV1Q3EwbzNxYnkrYlltMDhGZTVQdGpadjZu?=
 =?utf-8?B?TUcyUk1rbC9nTFR6NDl4eDRydXVHaUIveCtpcTZQR2ZNYW85dFRPU3FpSXc1?=
 =?utf-8?B?OG9PNjdxemFZY2Zsc0F0aTBzWTNuM0hrZHJQUXk0QTJ5QjI5YlI3Qm9SN1M4?=
 =?utf-8?B?RUJ0SWNvYjhQcmN6akhTSkhLOFQ2NldIZ1Vlb1pUMHA1Qnd4azJHb3Y2V084?=
 =?utf-8?B?aE04S2daemg3Y09nZEw1ajNpZ3RPSENQZHpVTEszajJDWGpVVHBDd0ZJYVQr?=
 =?utf-8?B?dnR2dk5wWTRwcEtYR1haSW9uRUt3WTdOZjVkZ0R2STNQNGkxUnFQWmpoOXI0?=
 =?utf-8?B?T2xVUUhNb1RMb244dWFscnNBanhZY2dpdklxSFMxaUtZdzBXNmkrZkZMSUJJ?=
 =?utf-8?B?OGUwMzc5VDRuUzJWRGkwWTZTZDZvUWg0dmIreXA4SGVIeXRabExlN2Y0TEM3?=
 =?utf-8?B?ZlRmYWlFdTAvb0p6L1BPVG9MZElSTFc5L0dQSXVUTTg2ZGJ5TUZ0aEpyTlc2?=
 =?utf-8?B?ZHBFUS93R0szODVsU3pmNFp5MERaMjRpVjlLVUUxcnFndlBCUDJOdUhqdWpD?=
 =?utf-8?B?bEdCS0dUM25vWjlrUXVMVEtIejlzUFFxdnFYNnp6MzVIdDlRNW5pL28rTklB?=
 =?utf-8?B?RStoZFhPL1pMTzRkN1ZWVG5IaEJCOGp1RHg3NzAxSGQwNStYcHREaEh2ZXJX?=
 =?utf-8?B?cHpOcG4vZHM0SE9ZZUg2V1NpRTFBRGVtM24xWVUrd0FPTDd3UVJUZk41OFRx?=
 =?utf-8?B?YkRpUjJNalBVYTMzTGQwZkhuYXRTQVAzYVUzY1FiSlY1aFhqZ2RVOXFhc2Zh?=
 =?utf-8?B?cGJ0R3NDZnpLdDdJUk4wdlJZVFRMUUVMbWRaMDlyNi9RUXVmRFZTN2xEUVJi?=
 =?utf-8?B?Y1J4eHR0aXpoZ05nK3BQaGM2VWVVanp0VEx4SCtDZDM4RlI0RGdsK2J6M0NU?=
 =?utf-8?B?NVp5cTdMNTNUZU1lZEVlY3dpdkxSajVGamVjTjV3VjFjSVp2Z291MjZtenVE?=
 =?utf-8?B?RmhHVTJmUnBhejdLd3VJNFhzc2xlN2QxcjVONkVVTGVObmo2eE1JcENCYUVW?=
 =?utf-8?B?cWUwODM3bWI0d3RydkkyYkh5TGN6R1RaRFhrTFU3UmVpd0Rmemk5VVJ0NE4z?=
 =?utf-8?B?NzJlTDc4VEtvalFoWDE0anU5dit0VmdoOFFZZEJJVHRMRTIydXROb3QyRkJD?=
 =?utf-8?B?OTNVWTROdk9hSGZTNlNPNUVSNm8zajVLSENDRDhlUHVMall4R1pMQVNHbXQ5?=
 =?utf-8?B?R0tyWmFDaEJuVXk0UkU5K1F4ZEkzamx5ZmtFTDRJWnM3VWpIdlF3c3R4RHZ4?=
 =?utf-8?B?Z0F0S04zZGZIblhmd3ZOTXRUU0djaFM3VHl6ZjUrVXlaZGExZEMxU3dmazg2?=
 =?utf-8?B?Mk9oT0xKaHdRcE9XajU5bjNLRDgxeDhBY2NscWpSNVo0bS83RW1ybEZuVnVj?=
 =?utf-8?B?L1dNZGM0bVJEeDVZYkhySXFRWDlYUVkwcS95VjdGQUlJN3FiZDhwMloxQ01K?=
 =?utf-8?B?YWJ3Mm1WUTNRVk9xaDFKaWZTbDhjcWhPZklsQUU3UTdRcEt0VmZLWXpiazh2?=
 =?utf-8?B?VDB4UG9mL1VwekIwZGE1eTBWY3lXRzVSNXdiK0o2T1VFaVVxQ0lmQ2FkSjV1?=
 =?utf-8?B?RUloMENCMVV6dkJMdi9KMVZHdGlTT0JIR0taWUt2b09ZUXdUWGY3c3Y5Qmhv?=
 =?utf-8?B?L3JmVjNwdUkxZUdxL0hoT3FXc1ZJZGNsVVVicGtiYmozeUhaRXNRK0JFbm1h?=
 =?utf-8?B?Vm84ck44QVlFSmJwdm01OWRjLzd2ZURzbDlSaEpOT0tkYXI5d3RJa3V5bC9o?=
 =?utf-8?B?VGlsd21IVTFrYWtVMEd3ZDF4eFEwRzlZSGh6U0txN0RtMzdNUlhldlM3bUFJ?=
 =?utf-8?B?d25XM25qNzRtNXhpazFnRW50Um8vM0xCdmtjcnpmS05hd3I4SjFXMkFlaThX?=
 =?utf-8?B?R25yblZENm42cTVrOEVDeTNDR1NrQ3BqQ1JyeXhzT1FzVm9WZWphYVAwOVYr?=
 =?utf-8?B?bzV1M3BWbzA4SXlMbnE2MGdBZXJwR011eVM1enJqSkp5M3dWRzhqT1BMa0Zz?=
 =?utf-8?B?aGVQcWYwSTJQOVRvVjl6MVkzbm9rekhhLy8yMFdTQllPVklCbUZJN1M1M3JD?=
 =?utf-8?B?eTBUdHpoUStKd0NpWk4veUZuOE9XQVdiWW13UE1IZm1mOHRmcUY4VTROeWNq?=
 =?utf-8?B?dURqZXY1elRYUnVIcjR2WTFueTZLK0RnYlo3Qnp0OEhkUzVmL1NLbTl2Y0ZV?=
 =?utf-8?B?SHFnK0FWWktXUlR4Q0FQMEMyNlhkVkNIM050TnVZQ1lDWGpYRWo4SXZNdmhD?=
 =?utf-8?Q?fhPfbuNWXMb1M0/k=3D?=
X-Exchange-RoutingPolicyChecked: TSlZzw41spf/yfX3Z99D1jIeQMy2h59dK9WU7GGDhNsyBEWB/+M5maBFYml2gkRoL+rqHQp4mjOUbm1fWJZyqyyxbdi89j49iSxysgS374+ea3+QyAk/XKal7QFoROe8YzyjXhBXJr1Qz3RA4xUTinn9+8TJ5DVbdeb/2b/GmCkHiRXY/rbk3xwf8Z9b2EokMuuwyCzaUgW4HD+JSV/xncxwun37/s1ZT+AOzQBW2VqPUQor171Rf/y4e01oXOQ9Qsnpznq45nMkOlb3hTviCYJ7YHuHGEA++LK/tFfF8dz+ezuEBqRTj/GHY+5UBO2M1sVFR2BC68wm03gXVw4SLg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8009d25a-151d-4b10-d042-08df57d04aab
X-MS-Exchange-CrossTenant-AuthSource: LV8PR11MB8462.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:47:03.0210
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iXoQszMCLH0CtWvGHn75NzEpbDox0rTGWA8550GzyeWFQhFwcXUNaEk9B1w3TR408oBEAv4B7emKMU4+acY2C95oHloST/T23HtfMJE7Agk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4737
X-OriginatorOrg: intel.com

On 12/1/2026 11:16 PM, Petr Oros wrote:
> Fixes for the promiscuous and allmulticast handling of the ice PF VSI,
> and two fixes for the teardown paths they rely on.
> 
> Patch 1 stops the service task in ice_remove() before the PF is torn
> down, where it was stopped before commit 8a37f9e2ff40 ("ice: move
> ice_deinit_dev() to the end of deinit paths"). Patch 3 queues a filter
> sync when a switchdev session ends, and a session that still runs when
> the driver is removed ends in ice_remove().
> 
> Patch 2 refuses to leave switchdev mode while subfunction ports exist.
> Leaving it then orphans the session, and patch 3 resyncs the uplink only
> when a session ends.
> 
> Patch 3 lets the eswitch own the promiscuous configuration of the uplink
> while a switchdev session runs and resyncs the uplink filters from the
> netdev flags when the session ends, so the uplink no longer ends a
> session without its catch-all Rx rule or with a stale promisc state.
> 
> Patch 4 subscribes PF VSIs to multicast with one VLAN agnostic promisc
> rule pair instead of a pair per VID, so a wide VLAN trunk on several
> bridge ports no longer exhausts the switch lookup table. A port with a
> vid 2-4094 trunk goes from 12292 to 4104 FLU entries.
> 
> v1 to v4 were posted to iwl-net, and v4 went into the iwl pull request
> of 2026-11-13, where the Sashiko review found real problems in both
> patches [1][2]. v5 reworked both and replaced v4. Since then the series
> is posted directly to net, with intel-wired-lan in Cc, as discussed in
> the thread on that pull request [3].
> 
> The series also differs from what I described in my replies to that
> review. Patch 4 no longer keeps per-VID rules for any PF VSI, so the
> per-VID re-add, the rollback and the vid 0 recipe swap handling I
> described there are gone, and ice_clear_promisc() clears only the VLAN
> agnostic pair. Instead of skipping the allmulti branch for a promiscuous
> VSI, the subscription is reconciled from both flags in one place, and
> with patch 4 the resync of patch 3 no longer drops the multicast rules
> or clears IFF_ALLMULTI. In patch 3 a new VSI state bit keeps every
> filter sync away from the uplink promisc configuration while a session
> runs, and patch 1 makes sure that the sync queued at the end of a
> session cannot use a freed netdev when the PF goes away.
> 
> "ice: restore DDP state during PFR recovery", which Tony sent to net in
> the pull request of 2026-11-25 [4], also stops the service task in
> ice_remove(), but before ice_free_vfs(). Patch 1 keeps the place after
> ice_free_vfs() that commit f844d5212cb0 ("ice: Fix removing driver while
> bare-metal VFs pass traffic") chose, so that VF drivers in the host
> still get answers from the PF while they are removed. The two apply
> together without a conflict, and ice_remove() then stops the service
> task both before and after ice_free_vfs(), so one of the two calls
> should go.
> 
> Patch 4 builds on the ice_vsi_sync_fltr() changes of patch 3, which
> needs the switchdev code from v6.10, so 6.6 and 6.1 need manual
> backports of patches 3 and 4. The loss of the uplink VLAN filters across
> a switchdev session that patch 3 mentions is older than this series, and
> with patch 3 it also shows after a promiscuous session. I will send a
> fix for it separately.
> 

Not sure my address is accepted by pwbot (yet?).. but...

For the series:
Acked-by: Jacob Keller <jacob.e.keller@intel.com>

pw-bot: under-review

> Changes since v6, after the Sashiko review of v6:
> - Patch 1 makes the stop after ice_free_vfs() final, it also disables
>   the work and shuts the timer down, so the work can no longer be
>   queued after the stop and the timer can no longer be armed. The
>   recovery mode branch of ice_remove() gets the same final stop.
> - Patch 3 uses READ_ONCE() and WRITE_ONCE() for the is_running accesses
>   and releases ICE_CFG_BUSY in ice_vsi_sync_fltr() with
>   clear_bit_unlock(), like the new sections.
> - The remaining point of that review asks for a mutex instead of the
>   ICE_CFG_BUSY bit, that is a cleanup for net-next, the bit is what
>   ice_vsi_sync_fltr() and the VLAN ndos already use.
> - Patches 2 and 4 did not change. Patch 1 changed code and does not
>   carry its Reviewed-by tags, patch 3 has carried none since v6.
> 
> Changes since v5, all after the Sashiko reviews of v5 [5][6]:
> - Patch 2 checks pf->dyn_ports instead of the representor xarray, which
>   ice_sf_dev_probe() can change without the devlink lock of the PF, and
>   refuses only the switch to legacy. New title, was "ice: do not leave
>   switchdev mode while representors exist".
> - Patch 3 drops a pending filter sync when a session starts, so that a
>   session a reset creates again does not run the sync queued at the end
>   of the old one, and adds a full barrier in ice_set_rx_mode() before
>   the is_running test.
> - The commit messages are corrected where the reviews of v5 showed them
>   to be wrong or incomplete, and the message of patch 1 says which older
>   problems on the other teardown paths are not changed here.
> - Patches 1 and 4 only changed their messages, so they carry the
>   Reviewed-by tags they got. Patches 2 and 3 changed code, so I did not
>   carry Ivan's tags there.
> 
> The older problems that these reviews found next to the changed paths
> are not addressed here, see my replies in the v5 thread.
> 
> Changes since v4:
> - Posted to net directly instead of iwl-net.
> - New patches 1 and 2, found while reworking the switchdev fix.
> - Patch order swapped, the switchdev fix goes before the multicast one.
> - Patch 3, previously "ice: preserve uplink DFLT Rx rule on switchdev
>   release", reworked as described above.
> - Patch 4, previously "ice: skip per-VLAN promisc rules when default VSI
>   Rx rule is set", reworked as described above. It now also keeps the
>   multicast subscription of a promiscuous VSI when allmulti is cleared,
>   unless another VSI holds the DFLT rule.
> - Dropped the Reviewed-by and Tested-by tags of v4, both patches changed
>   too much to keep them.
> - All commit messages say how the problems were found and how the fixes
>   were tested.
> 
> Link to v6:
> https://lore.kernel.org/all/20261130132107.1177185-1-poros@redhat.com/
> 
> Link to v5:
> https://lore.kernel.org/all/20261127085714.1207361-1-poros@redhat.com/
> 
> Link to v4:
> https://lore.kernel.org/all/20260708125755.706263-1-poros@redhat.com/
> 
> Link to v3:
> https://lore.kernel.org/all/20260701133601.2118382-1-poros@redhat.com/
> 
> Link to v2:
> https://lore.kernel.org/all/20260622113428.2565255-1-poros@redhat.com/
> 
> Link to v1:
> https://lore.kernel.org/all/cover.1781786935.git.poros@redhat.com/
> 
> [1] https://lore.kernel.org/all/179495967132.3136.6714105968141020753@kernel.org/
> [2] https://lore.kernel.org/all/179495967304.3136.16113490698897758196@kernel.org/
> [3] https://lore.kernel.org/all/20261125124652.3843638-1-poros@redhat.com/
> [4] https://lore.kernel.org/all/20261125224428.4126195-1-anthony.l.nguyen@intel.com/
> [5] https://lore.kernel.org/all/sashiko-outbox-238568@kernel.org/
> [6] https://lore.kernel.org/all/179585820824.3135.14448452752875011743@kernel.org/
> 
> Petr Oros (4):
>   ice: stop the service task before the PF is unloaded
>   ice: do not leave switchdev mode while subfunction ports exist
>   ice: resync uplink filters after a switchdev session
>   ice: use a VLAN agnostic multicast promisc rule pair for PF VSIs
> 
>  drivers/net/ethernet/intel/ice/ice.h         |   3 +-
>  drivers/net/ethernet/intel/ice/ice_eswitch.c |  48 +++-
>  drivers/net/ethernet/intel/ice/ice_main.c    | 262 ++++++++-----------
>  3 files changed, 158 insertions(+), 155 deletions(-)
> 
> 
> base-commit: aa40afa831ebfe45e40a23721711059f2ac584d4

