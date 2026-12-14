Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273878;
	b=uaFgCNIbDMBAOI6LxH3ntnsHI3SKJTaFxzo9NpviSqcQLlGZSEuUO1xD5aMKo9AhQnsZ
	 huu1vM0gFKvKE+FJCIf+K05l0occI49afGOrtz2Ud/36SlFvXp1I7OcF11rspCjvG6ONk
	 6Eu/0pLQ1R0lpzQz57+mlKeGll+3MJ9uzz2U3gA0H0TPI94QWVT8nsH2IfZbb0uMflxQW
	 yr+wFqiuX1HwcPj7nJnu0zoUeaaC4meB4+p2vk7kb5eVaZJHPiMqygcTdsBBeZykrCEBT
	 x6SCL0zoimn+veoxy1Mg5GosJ71aKk/U60Ustr8j+Rep3E/NtLi8ONBMcx7BUsJvklw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273878;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:From:Subject:To:
	 CC:References:Content-Language:In-Reply-To:Content-Type:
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
	bh=ULi5cfgVk/SRjaZETQh5V35cO/hPZ9m3zM7INquFD6U=;
	b=aqV3Mk4s85Jb+QWG1fCDHNm1T/LZiOgrcNX0hOBFkjU0hhlmx4Q/C6Ly+KhJsVcgfq5X
	 I7nohTxD/WLFK7V7+qrnvs/PBTTQcT0DVRM6pUug91UnoHNODCtAOjlGIjuU8A0OYq9GT
	 djobxw6pSQpMmx1+IT5KuvoGm82qlqVJAjRL0Ux+el/vnxDabwZsHqUZUGdSVst8oC0fJ
	 oVqZLQ+YkcJWeUK80zkMqyize2S/O4eQM8eqkSe+X5KBU5wPUicHkn+RCx5htT99oO4r3
	 76j1AzBjOqpNuPQ4KzB9zGbKGzsV949dgpd8U1F+V22N+F2YJD2pm9iQ7tRzcOX/uDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GsPfNnPg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E69A606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E69A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GsPfNnPg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797273877; x=1828809877;
  h=message-id:date:from:subject:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ULi5cfgVk/SRjaZETQh5V35cO/hPZ9m3zM7INquFD6U=;
  b=GsPfNnPgxZkM+NwnP5T/19BTCOk0LjXHB4K1zdQiuXig7IxK6r2JJnNh
   fjJXHSPtIoJH/26IAd4vahb2EZcnNJKCYQ/B2Y1Yk0htWIfwmQnDCjcvG
   onZNzM+GXPDqz5zCfo0QExOLTINmH9UmtfvSxkCyKrLz9QWqlXYtU7dEL
   +rtKDXRJvSEOkZWJSFhFD3Am0TO+fLHgGo7SLH2AfbBGs/hAd9pfmrYDZ
   ZrGAN7tVnh49iQ167DyfXlpwHTQ4TimemWtLSZ1qSEeg3B+o/5lik/CCa
   07EeBnnAvdSDDM7+vaJDRYgtTZOW3SeKmYBd11rp0NWB7CCwULi2imnw3
   A==;
X-CSE-ConnectionGUID: 5H6m9KLfRCmLR4Y+2A5wOg==
X-CSE-MsgGUID: WRhSqVICTTWsDMjn4fpn1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6259549"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6259549"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:44:26 -0800
X-CSE-ConnectionGUID: kmIPntdhRRGRESxAWrv10A==
X-CSE-MsgGUID: xqdQeSVdQKO8SEyAf6xFfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16533846"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:44:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 10:44:25 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 10:44:25 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.15) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 10:44:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GKUy4SMMYKj+1xuDmYJAnrBxfwbfYlp1qyFQnf50sqkTKmKfJS2GhJxEoFz4Co9kuwwDDNjDg6jCcXsViHvMe5/tid4qVdcFQSNYN+N5VqNkPGuD0SgqELMP/BuL1Pn6V/lefaA8m5CKV+yuGxS9JwlqobTHfGu0jf+oaE2K8BOqKkaDFHA28KpqMToX9UddHGWZwRw5KuP00nFPACxeGZe5u0rFAxd/d5sFhieSwwv7CLr+uwSzh3fZSMP92d/mMunJGJ0k85+Ns1fFcYkbSY3hn0w7JiciQXvg69gkNj+bO+vqi9ph4vMFst7I4zOKF5XDrwmVF3M7Rr96AkmPTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ULi5cfgVk/SRjaZETQh5V35cO/hPZ9m3zM7INquFD6U=;
 b=OIrVSinBaPFyUFYfjdCkj0fD5F5m6dYhTfbCT++RKVQxtSTeK0f4g2jkEV6Tn1GQc4W6/LchRkCPrm2ynOxzdsk2+/j0kmL4f1vqkHGQPeDxMdI8/xHgnABcmC1ErrjLR2QxqKTMQ+BeDQal3leXJLrtg8klwuKnUnx0wyqD3uoCPITjT8MZcyp2lTy2y6WNCGfakf6DnoYMgpF1ZGrLbqDIfwFbHzsRb18R5/KRbLfrSuzPOd9oa6nY4CpzKnZaDiwbBBZV8hvu2UIc+6gdVcC1a8nFqHnW0CwPwqyCsopTEs7mAiDIzcZC37cX88206UmhK2841volMSlO6Acn4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11) by SN7PR11MB7603.namprd11.prod.outlook.com
 (2603:10b6:806:32b::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 18:44:19 +0000
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2]) by SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 18:44:19 +0000
Message-ID: <b6e74389-d006-4a91-af8a-e1cc14d9ee7d@intel.com>
Date: Mon, 14 Dec 2026 10:44:17 -0800
User-Agent: Mozilla Thunderbird
From: "Chang S. Bae" <chang.seok.bae@intel.com>
Subject: Re: x86/microcode: Cold-boot hard hang on Lenovo ThinkPad P52 (BIOS
 N2CET76W 1.89) without dis_ucode_ldr
To: Borislav Petkov <bp@alien8.de>, Starlight Glimmer <57glmr@gmail.com>,
	<sohil.mehta@intel.com>
CC: <x86@kernel.org>, <linux-kernel@vger.kernel.org>, "Penner, William"
	<william.penner@intel.com>
References: <CANf_YjBNqoTsvycdqP3Dr6Vt-_ZPhNEKXmsWKPU_j9OsCSnrXw@mail.gmail.com>
 <20261214161844.GAayAW5Fq53XVV1hVQ@fat_crate.local>
Content-Language: en-US
In-Reply-To: <20261214161844.GAayAW5Fq53XVV1hVQ@fat_crate.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY3PR05CA0038.namprd05.prod.outlook.com
 (2603:10b6:a03:39b::13) To SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11)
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
X-MS-TrafficTypeDiagnostic: SA3PR11MB819107:EE_|SN7PR11MB7603:EE_
X-MS-Office365-Filtering-Correlation-Id: f5683842-a390-4e65-fdc9-08df5a12433e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261022075727099003|261022105027099003|261022115727099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: /UIpaYY2dPPK4smp1nqnsdykE8JeO3naHBoyq8VgmC2ZPl9/xieX6rqA5S9i5uQCK/Zb+wnNEboOFXpfpxmxFVyH84zY0aQwkXThiCJpbdbSOsQBTC5SdakHMsFNPzJNRooBW12qZ3sQVv/gHCc8EonGtRDI1I2QleYyyuqyjRia9fgG7ZFvZ3xgVI1zVhp7sSYVXEndP0wYRLQPSsjwWj5tuGTjrDSUlvrkdttDzFvChrNmEpzfqf7odYKhdRxc22nWjOhYgqL6ipxcVIP+q0IHqJXKpKaPmRe64aKephHNxTVeDNrNPbm+HVfHNnmzfW07L2J+QwaqAyD6AOjZvug5yORAcVvAHUlQOCJvS8+Zbj3yvitNZWeorEStNbU+7l+lzgyeDyBZyRG9FDfPU8gadBKL7y7Lgv+Yz0JPME2FdhkrVBJufRjrDA7vAYEqCkq4RTdlUHf9bCyhxS7SxT0k6mJsyA8on0CKWBUNiQliOZZZQOLxebfruGCm1pDhCa3SNSmotxBLBRpObSLBWkyJoAO6DCxwh0Q8BgyNpGfQM0PHQKvGHrnNiZlhSo7fVEJT7nzPtcIF4+ithgWTCuhz04kAoiDDQoUNZWU2XMmspnF6Lnl+KlSF17CSrTvUWVFVI7K7ru64WY2j/UHz05GNClBcLv8ml+77HIZyoic=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB819107.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022075727099003)(261022105027099003)(261022115727099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q3ZDOTdSbDdHTVAxUjN0OVVNNVJHa3phT2FxckNqZTgzaG03TFNlSWlUZFdh?=
 =?utf-8?B?c2x1NmduUktESlVhVzRWOGlHYWhMVGhtRnZwdGp2SWdUWkFEejRvNU1aU1Vu?=
 =?utf-8?B?NlBSTmFwVzBTbEU4TkpubXd3RFlYNnB5aVhZbXN5amV4eERBOU1JSmpTMjVt?=
 =?utf-8?B?NGFLcXA4UXlYcnJNNUlNV2lyNXlKMDQvR2R0MzB1WU16MTRtbFdyTTh5NWpL?=
 =?utf-8?B?dWFUdDc1bW40a0pOaHlVTWN0MUZNMTJqOVNEUHFvNjUwMGsyOTlnakFPV0N6?=
 =?utf-8?B?R1E4UTFUNUJMdTdMMXE1cTlPZ045UWI4YnNOak92MzZLRSt5WER2d0Z3MWRK?=
 =?utf-8?B?ZHpndUhXQ2xuU1NKSThXSzc2c0U5SENWUnJUTzViM2V1alF6ZDVSTHpLaXdR?=
 =?utf-8?B?em1OcksybjNTNStzbGtadG55RjhpK2t5YUY1Y3EwN29UOElQNmlJVXhqVHh5?=
 =?utf-8?B?bGpTNWh6Y3FwcENSUFY1YjNvbjdFUzBsWmpGWmlrTjZhMGVhS0o2bC90UzI2?=
 =?utf-8?B?NUdRb0FiL0kvZTI4T253ait4UXRvZWVCb0c1NVpUS01lWWhyQ1RremQveitN?=
 =?utf-8?B?Q2xkOHNNM3IreDRYcVBzRFJoYmxaYmNRVytwMHJzWXdJMmF3c25CZE9nM1ZO?=
 =?utf-8?B?NUg2aUVkN0xsVlpUWCtoTkk5aHBNNTg2RGZWT0lxSW1GSUl1cjY2MkpkK2Zw?=
 =?utf-8?B?UUdSMS93QSt3bUdDWCtXdjMzdUhONTYyMjUveGxVQlBUOEIycERadHNHSGZw?=
 =?utf-8?B?b1poRHFwWHo5YWt2WDhxNTZ6QzBtb0drV0ExUlJkK2E0WWlDa0R1QXJMcFlR?=
 =?utf-8?B?QWdBRHUvNFBKM0tOOHNkVkIwSjVGcXowMkxiUkVUT2FWd3MzTVRhRkZPRDMy?=
 =?utf-8?B?b2F1cUhHamh3MGQ2Y2VqdDNIMWNHT2xOemFmR21IOG84aHpZYlhvcEZ1TXV6?=
 =?utf-8?B?S0c4VlQzdUl3OTg5TmttYTFKcXhXaVk5UUZ1eFpZa0NIZEhGV3p3USs5cVFu?=
 =?utf-8?B?SVVmNHcxV3FDT2FBNThNOElnby9LRGZKdGhpa3VBM3RkRkZXRjd2bldkRnRl?=
 =?utf-8?B?ZDlUTWFqUHByYUQrL0hnUEh4Y2VJNUovZWFjUTRPRFpTYXdVOVRpQUIzejRp?=
 =?utf-8?B?cFptbS91ZjlWektJS3ZtenZvMThKTFVYeG5EUG0xQXRxNFRDT2Y2WlJOYWxh?=
 =?utf-8?B?ajYxUFBGV0pOUWcvaTE3MnJuSEc5ZW1jMndlYWhGL21DU0NHUVdQQzE1V1l3?=
 =?utf-8?B?YXBxaHh2cHAydzdsMTlWQ0ZxdU1DYjlzYkx1aTlrck5QS3RoSjBhVFJzRmls?=
 =?utf-8?B?R3FOaTY3RFRURkNEUm9xUzBnT3lsWCtqUUkvNjI1VzNOd3JpU214MnBxYU0z?=
 =?utf-8?B?NDloQjVsRUV4bUczWkNndmxWS3hIenhzbm8rTWVLSXVKaVJFdFFDS3k3WHU1?=
 =?utf-8?B?d0NrcHoyZmNTVFQ4ekkwNDlYUFE0WmQ4OE1qR3ZyQWZKcHhtNXdVbXpEWkkw?=
 =?utf-8?B?U2JvTVVmOUNrbDRvVTU4OFB5K0J2anZaZCsrdjd0ZjUrbmxKa1RNSWM1MnZ0?=
 =?utf-8?B?UE5yYWh6aVVrZmNrTDJVdEt0eDNsSkx0cmNhSy9HdGVXUjhaSmhaVjk2TDZB?=
 =?utf-8?B?WE9GMjE1b0NzTkdnYnUvVzl0bkFiZzVCSm4wRVpBNnJBUFFxNjNwUDJTT3h3?=
 =?utf-8?B?STlLbU9jbHEzc0VFcGhNaEJSVnM3VHBtL0JOWnJBUGRDTnkwMDNEaThzcWFD?=
 =?utf-8?B?TGFCa29wUE1RRkRsdGlWMEE5SDhMZWFUeXdpZkpySmttdUxpMDR4MjJ4Rmsx?=
 =?utf-8?B?TEZoT2MrNktFTlV4Zk4xdVBqcGt3aXR5QVdjTFViVllpT1Q5QWNnUks2bG9V?=
 =?utf-8?B?ellxdnBiL1dybnhmUG01UU1nYUt6dmtZSnZXMUFtM1AzcHFMTUNLTnE4WUtQ?=
 =?utf-8?B?WHI5T3dLUEF5ZzFrYUdHTjdOZ3UrcUJKNFV6alFOVmFySlZjQmdKRHVucGZT?=
 =?utf-8?B?UTUvbWgyTnc0UXNFNStzZFpOZ0RhTVlIY1ZhR3RRdFQxd3hjZCtUcmZQQ0RR?=
 =?utf-8?B?VGxtWTRYK2FQZVUxRm42Z1hrWjNkYzRtWVZPWHZTczFDbURhSU1pS3hxVytW?=
 =?utf-8?B?WFllZmswbURaVXRMUWtJaHNpVkVrNXNKREdoWDdFUUR3MHpIanorajdlcDR3?=
 =?utf-8?B?dXBOR281eUlubURCUmVYR2w0QnoxUUFtVUgwUmhUMEVrdDFncisraklXeGdV?=
 =?utf-8?B?enR4OGxNSmRPaG04RXpESERVSXNvMWZWV1c5ZWRMZ3NiL0ZZdzZuWVQxSytK?=
 =?utf-8?B?NkRTSHVWUDhLc3ByNUFyRUlnR2E3MXM5aUI3bG9GUi9SaUh2MFNTZz09?=
X-Exchange-RoutingPolicyChecked: aJgeL1otiKxcCLLwpKTnWGj3G16G/slmbQ9RzJINdzVrOfqqGGeKNclCSZaOryhTMCMEXRRqR3dasL11v1ebEPXQgSCGCWb0IhCJBnFKJynVOilZHKu8h2pKS7uDUvot32I8DJZlBwzJCgkS0/BrX9ScL9v1Ig8tF/3XC14Mp5CvkXj0gKJf9OkJuOyeIU03jgBmq2xpYwNh/fAuFp74gQbb9sDmc0zjMNPsAo3WPvwbgLidil7NXl+4gvyZqTvpvbh0ufe0/Z5Sa+24K46etwlKw8u2/SKFvf/jaxSKogNP9NHkIl4PK+zOodEyU/o+3xkMP8oTNNMMF+npf+oT8w==
X-MS-Exchange-CrossTenant-Network-Message-Id: f5683842-a390-4e65-fdc9-08df5a12433e
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB819107.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:44:19.5322
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r4m/0yHoRhsHEy46FBurRyCyXqZ2XyDibBK3hUnPUlqdeIOukB6vbH1ppq7V6mhHMIxoougDON9w9XiI0JP7M7qQyErQOV0ouHi7t7QelFk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7603
X-OriginatorOrg: intel.com

On 12/14/2026 8:18 AM, Borislav Petkov wrote:
> On Mon, Dec 14, 2026 at 02:02:18PM +0100, Starlight Glimmer wrote:
>>     Hi,
>>
>>     I am hitting a reproducible cold-boot hard hang on a Lenovo ThinkPad P52
>>     when early initramfs Intel microcode loading is active, which is 100%
>>     resolved by passing "dis_ucode_ldr" on the kernel command line.
>>
>>     Hardware & Firmware:
>>     - Vendor / Model: LENOVO 20MAS04N00 (ThinkPad P52)
>>     - BIOS: LENOVO N2CET76W (1.89 ), release date 09/25/2025
>>     - CPU: Intel(R) Core(TM) i7-8850H (family 6, model 158 / 0x9e, stepping 10
>>     / 0xa)
>>     - Active CPU microcode loaded by BIOS at POST: 0xf8 (all 12 threads)
>>     - Distribution / Kernel: Debian 13 (Trixie), Linux 6.12.94+deb13-amd64 (#1
>>     SMP PREEMPT_DYNAMIC Debian 6.12.94-1)
>>     - Microcode userspace: intel-microcode 3.20251111.1~deb13u1, iucode-tool
>>     2.3.1-3
>>
>>     Problem Description:
>>     On cold power-on (and after full battery/power drain), booting Linux
>>     6.12.94 with early initramfs microcode loading enabled results in an
>>     immediate black-screen hard hang before console_init(), efifb, or
>>     systemd-journald initialize (no journal boot entry is created).
>>
>>     Booting with "dis_ucode_ldr" avoids the hang completely and boots
>>     reliably every time.
>>
>>     Additional Notes:
>>     - UEFI firmware N2CET76W (1.89) already applies microcode revision 0xf8
>>       across all logical CPUs prior to handoff to GRUB, and SRBDS/GDS
>>       microcode mitigations are active when booted with "dis_ucode_ldr".
>>     - The hang occurs when early kernel microcode loading runs on a cold
>>       boot state on this board/BIOS combination, even though the CPU is
>>       already running revision 0xf8.
>>     - I am happy to test patches (e.g., skipping early MSR update when the
>>       current revision is already >= target revision, or a DMI quirk for
>>       20MAS04N00 / N2CET76W) if helpful.
>>
>>     Working Kernel Command Line:
>>     BOOT_IMAGE=/boot/vmlinuz-6.12.94+deb13-amd64 root=UUID=<redacted> ro
>>     loglevel=7 i915.enable_psr=0 pcie_aspm=off acpi_osi=Linux dis_ucode_ldr
> 
> Can you reproduce with the latest mainline kernel too?
> 
> Adding some Intel folks to Cc.

According to the Intel repository [*], 0xfa (release on 02/11/25) is the 
only update after 0xf8 (baseline here, released on 08/13/24). So this 
doesn't appear to skipping revisions... Ofc, such update should have 
been validated.

Let me cc someone involved in these releases just in case.

Thanks,
Chang

[*] 
https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/blob/main/releasenote.md
