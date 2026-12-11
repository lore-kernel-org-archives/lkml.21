Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017849;
	b=Gzw+M02BfkuS4uarhCMhK0Zz50I9vCNpCCzL3UZdwYpeVpLr4b3ayvnzUmwbZWTeuw8A
	 B/l+O8Uj87vRzlWQJak54K34HBm4K0tjmP+16KuFqoBqtYjlLBgh6FpbJf20/78dTp/xi
	 zSUviPFdshfz0vpjQespO0vaB880f3mcbn94gCTNhqwV0U+nHhIuk5Ej7woTTNiuOl9nR
	 c7jdy8ypU+Vic7KfoA6Rk5fNjYtHv66hGr+hJ7qfGs8h4vTREQ2lQXZcfXTbE1alTN2ZB
	 FirfWt2SHbU4Lwa+GEoUO/yZkiWEP0Atea/VvxFMFPJt45lrsyCuoSgfc05q23WSRcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017849;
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
	bh=lntMej7Ija/3R43Sgg45lv0mPGBa0xTCqluj1ydmdQQ=;
	b=Qbp26b1OoadW6txtlag/ollzRzrUCOg8K5ijY+M+Cv5hCGBrwhit+4uywwb8GB5EuOhS
	 ezp9226GgtS4F0Y97ss97ODsDyiPYYOzGwwDnId9WpMzXqw8IOW1gS6/KJmLqwM/clQbM
	 cXBwv8fDuR/gNxSTlHQNZI36A0UcR7k7nH10F1wMRG11W+yl0oBjAMzXcl/g3hQxop56Z
	 bdmKZdcBM12WKToH89UuyGcaI8eSgsYsHumtD4goc1wdczpzVgyO/PaMiihuk+7IY8TE0
	 fydWPFgdPMXleWTOVqRrukpIlJdr7ZlxbsVroE20kt4RHKoSnfwYbw5/Zea3VUEIQ1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MhRI1f+j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DAD606A330;
	Fri, 11 Dec 2026 19:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72DAD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MhRI1f+j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797017848; x=1828553848;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=lntMej7Ija/3R43Sgg45lv0mPGBa0xTCqluj1ydmdQQ=;
  b=MhRI1f+jIzu2KY9+aimWovgsL1GNkwL0kMLvWgqYosxl7OZrjecBvIWG
   LIujGHT56oxP6kAcIUjOQyhvNZHkjTUdeY31BgS1hxN67Y/OndA2t4CIf
   4hw+tY3yUUY8meYnArJOeexPUOyl6aZyarog0XC1SqJDnzxa5W795Mdje
   J8DJb+904/o8a1ak47Ri4ZsBVMmDThQubR/KlDiSqqWANfmn51aD4MBMg
   tmb7303m+yFbp/bnEGGfM3p+WV+cxAGpq3OiaVe3LvBhiaqJHm5AF0lgc
   aoTi+0U3fes/5ZNW2SO66chO1xdZOLDLib1HcfLKuSfHhVWnTIufXat5y
   g==;
X-CSE-ConnectionGUID: m7bJ9OERQ/iGNB0f6Xt8Fg==
X-CSE-MsgGUID: VpE5qqWzRtu2paN2jUf65Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6065510"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6065510"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 11:37:28 -0800
X-CSE-ConnectionGUID: MbBKpKX0QbS3Xln6lH1Ccg==
X-CSE-MsgGUID: 6aAt4w6oQQy8PO1zWN+YLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15960408"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 11:37:28 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:37:27 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 11:37:27 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.69) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:37:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aTBvAgJsH/FYQ+pC3jfPSGxEESmweAr+MZEr57SEqGqutR81fu/nGPtYHcp8UTVLFNHijpfq4LKuN7iDx6Fv1dhdduNnZpP2n12Z3D/rINxh10V2H82UCVbw2g8gyoLdEnZY9taQXxY5g/1nhBZoyQhTfwqklNaUNXgyIQMjgcRN04QTm15eV8l47lZGhxTfr0JZ/8gqDsHWO65jr2PiW/R8ErBS6VFC+6YZVYjavqKcfKiHX+Tq+yNcyqsCW4XsXoEYYZtQvmJnYz2hWVPQjwEGNzNBP55b3mO6xitjNcFIGfI57bikcK4jUMSnX89VwZkQ9oATWX2nafbndBhb4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lntMej7Ija/3R43Sgg45lv0mPGBa0xTCqluj1ydmdQQ=;
 b=FHss8g0GgJ26UzQ0sZfGybHXMgkBeeFOVYMk1wQffDgjiLJumX18nEn8AWiucFBL8F1LCWOkIyhlbgi9nnPdEt/5r7yIbGL6revk7ClCKhsU6rMVV88Jk/einrMPH1CSP4aKWhgjbkhKo/6cDyjilhZvqMIE2Oh3ZcFD2pi6DjVVjH9ziM59VjEEOgZkZ0nCeioIzopgo+lMbgW1CB4RFjtdXDcnUEA7GCgxIxPi87nV6MLjZqo0BH1ZUaKJV9X+GnwqIl+7/szrwkxT193+64XMJgIiT4fKrX5b8XwY+94HZ8VkZwpcPSrrHdCdTo30Qi0Qm8tiM8jcIE10ZKAt5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB186312.namprd11.prod.outlook.com
 (2603:10b6:806:595::5) by DSWPR11MB9798.namprd11.prod.outlook.com
 (2603:10b6:8:3c8::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 19:37:25 +0000
Received: from SA3PR11MB186312.namprd11.prod.outlook.com
 ([fe80::fbe8:9ba6:fcd0:f0b]) by SA3PR11MB186312.namprd11.prod.outlook.com
 ([fe80::fbe8:9ba6:fcd0:f0b%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 19:37:25 +0000
Message-ID: <5c0524d1-63fa-4273-86aa-2b7aeebeca7d@intel.com>
Date: Fri, 11 Dec 2026 11:37:22 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] idpf: add read memory barrier when checking Tx
 completion descriptor
To: Brian Vazquez <brianvv@google.com>, Brian Vazquez
	<brianvv.kernel@gmail.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
	"Przemek Kitszel" <przemyslaw.kitszel@intel.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>, Pavan Kumar
 Linga <pavan.kumar.linga@intel.com>, <intel-wired-lan@lists.osuosl.org>,
	<netdev@vger.kernel.org>
CC: Madhu Chittim <madhu.chittim@intel.com>, Joshua Hay
	<joshua.a.hay@intel.com>, <linux-kernel@vger.kernel.org>, David Decotigny
	<decot@google.com>, Li Li <boolli@google.com>
References: <20261209164955.540174-1-brianvv@google.com>
Content-Language: en-US
From: "Tantilov, Emil S" <emil.s.tantilov@intel.com>
In-Reply-To: <20261209164955.540174-1-brianvv@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0138.namprd03.prod.outlook.com
 (2603:10b6:303:8c::23) To SA3PR11MB186312.namprd11.prod.outlook.com
 (2603:10b6:806:595::5)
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
X-MS-TrafficTypeDiagnostic: SA3PR11MB186312:EE_|DSWPR11MB9798:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e38c51b-8c95-403e-9251-08df57be2efc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|921020|18002099003|10067099003|56012099006|261022105027099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: OCP1CHSY2pBCC5t8gySUVqBDITtREgsMR/iSOvrZ5baE5QA7xw/yJYgyj/8XWQ0siEolQOsFCxzU5DD51oE8LU4TAsAgMDzQuZEJx2A5DOYkqJ7ZAA05MqMfRKcsaJkzjUy77VhKgDHiEnngt1WO+E+yhstYpkCk+1g2jwWwa9I1VKRpJ+kQ66bbh3ws5hr+YOdXHWLfCmN10uDz/eXx1QEsZH0ifJeg7IDuELAxCNwgDUyHX8Dp6S49FF7QZ4ScJ/NeJy3TSVsscaZ+T3/Qk7U7p4lmjDAhWZl+bAH/30LifqzrbuwqqY3b87djvlplHdyW/EULu/Mt3g5I/KZKbdfRzRIZyO6mAP0RaeQOTT+emG8YJdpgX2PtGjh3cTXLo3d2Llb4pmwVAGE+h7oZK6pev8DPKZaz+7mNfHMUVFHRLTcEouIe9p5qAe6IQFfArqDnOGYaf5G+fHrzN+kO4BzZfNYv/r+9oru2wDlGvYvbx/dvlcXohzMhEEBGIVvsXWpp0DHl5IEFbtPbaCpSJ4QBOZiUClEK7boTZOK7JBLfGhyU8btccRP1noC0McZUvxWpPBTzL12Mpw1M4MwYxZwPBG5VIqUlV+UY14mX01zYm9vKSFAiMIc08fu6q77Ih9ZESiXTyH5WoK9Uzhej217jl+VFDz3/9bDQmoi6cUtxIFaD6yGlxsBrdovuRIqHEjpS5Glr1f+hy1J0rNzGdw==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB186312.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(921020)(18002099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?enVxbDhHMFFnQkhIL2syMjh2Ui9WZEdtWGJLeTVBVEFmZk9KWWxkL0RyRTBn?=
 =?utf-8?B?SFNXL0dWUWxlTHlCWURrMFpKL1U0eXl5QTZ4aVNSVXV4RitNSXExWjNITnVs?=
 =?utf-8?B?Q3FON3hwV1h5S0h2N3cwNXZDeWNEbk04dVBIb0RZN1hZUENTSXFBaUIvWVo0?=
 =?utf-8?B?TUdoZ0dkTkpZWk5DNHpKMytYOHFqeG1uQThPVGh2SmE2UGY4RUlKWXJUcEhX?=
 =?utf-8?B?SEYvQVpsL2pIUDhJVWV2TWlCK2d2b2dVOWNyL2lTQjU2NTBEcnNXWVBhbkJM?=
 =?utf-8?B?K3ZVTDV1bndvUlovZjRTblNFTXlpSDZBWkY5Wk1xZVJOdmRibm1qampuejIw?=
 =?utf-8?B?L1N0VE5tdWw1NzRZUmhITVVqdnJna3NsSk16UzdvVUErVGRGK1QvVGhZKzVm?=
 =?utf-8?B?ZlIzUjdCNTNDdWs0dXBUTXpYeExpelM3OWduN1owRWF2S2laZngySVhEK2Rk?=
 =?utf-8?B?VmcwQjNZK1hHdHJZcVk4dlIwNVltaGxUZzZrTnhkdUV0cWlVMWN1ZEF1bkg0?=
 =?utf-8?B?YWFaRjgrN25pVWl3QnlieVZsejZRdFRJcDlUQ3FyL281alZSMnAwdG14S2Za?=
 =?utf-8?B?ODFGNFk3U1RlemVGT0lGYXVCM2xBTjFMaFhsV3Foa1NGNzEzNGN2Zk0yWU5F?=
 =?utf-8?B?TmZzWXM2S1F1UXNpYkNyVXFoalgwMTVmN1hYVVI0VmZxMmlualhUOW02dldE?=
 =?utf-8?B?Ymd2SGVCM3Q2VmkwN0JYY01zc1FDdklXM3BlQ3h3eERFeW5FeXhLc2MzM2ZD?=
 =?utf-8?B?MTJEVmt5eDJBN1Z2UVg4azUwK0doc0E1eVpHNU5WNCsySnAyUXM2dnR1Wk5o?=
 =?utf-8?B?M3VPbk1vOFQ0NUhjU0xxRFNIeE1qT3l2djYyMUtKUWs1dndOYXczVENpSWx3?=
 =?utf-8?B?d2VJTTRibUNDeTh0Y0syQkJLOFBJa3JvdEFUSnJTdGNBdXZvNDdUQWl3N29G?=
 =?utf-8?B?enUvKytEN0hnV3lHQ3d2VzYrMmVPM1VFTHhPMWpxczBhQTZ4cnlCcmR3U1Vq?=
 =?utf-8?B?cmh0bURMMHJFTWx0YStNUEc4TWVwa2NPOTBXQXIzVWk5RHRaSEZVTUpNdVFT?=
 =?utf-8?B?L2E2V0VwWWRNNGZ2TEovd1hacDFBa0h6dHd3S2hBT0dsajY5anVWTVpXSEoy?=
 =?utf-8?B?VlY3SWtrcW03MDh1NlBFWTFVSzBGZWlzeUdoajdxZFowczVDSk82QStYb1NS?=
 =?utf-8?B?Y0Z0TmtNWUNGWUdnVEpuNmorRGc0NElGRmZYUy84ZldwSlFIN0Q1L2ZuNU13?=
 =?utf-8?B?QVMvS3BrWnlTd2t0bTdtODRwUy9GY2x6aVo3M2kxWjhjcDJobk9keEM4SnZj?=
 =?utf-8?B?T0J1ZFRjVVgrZk12WldpV1VpN29meDhxNEJBb0xYb1ErZm04S1VibnRJTUJU?=
 =?utf-8?B?bmZSVC9jREFoNXJ5TTY5aGtncnpMTWR4bkprN0hJSTdUN0tTeXZLSzVaQVQ2?=
 =?utf-8?B?dE5IU1l3UXFPSFVYNjNhd3JNL1QwMCtHeWpZZFBkbHlSOU94UHV6blFMZXhU?=
 =?utf-8?B?RFpEK0tZSzBiVk13eTZtTFZweHpxVThocHVqQlFOWHoxS3QyN2cwZkQrd0dO?=
 =?utf-8?B?MUFlOUk0R05uTTZoWU83QzN5Q0pISjY3eSsrKzltbzNsN04rVWpTUWtmdEls?=
 =?utf-8?B?ZUhoNDl3V0VoQWhjZmR0dXJxWFBZQXZlalV1Mk1RZVdMZlFXdEZPeUxWT2JT?=
 =?utf-8?B?TUlBLzlvb0lZNk9ja0VXWUllSXNRK2FQc1BrNXNxODZCMmc3SDhYd1VKai9s?=
 =?utf-8?B?dUkrbVZWNGF6Qy9NWnV3VHlkUjdwbzQ2cmZ2SmQvU2Z0OWlMbUk0MkI4UXNT?=
 =?utf-8?B?VmMwN05Ha1RpRW5zS0F1T3RtY2hwTkNrMXdpVXdaaGl3VUhMRElwc25PdXp1?=
 =?utf-8?B?ODczTUxVSWFTclZ0SmRremhOU3N3Rmp3ZG5sckFWSUpBNGg4K1VzQmIrMVFJ?=
 =?utf-8?B?bGtaZnk2TUFmUy91Q3F5dUlaT1pZSG5tdlhYY1VyekhHQUNrNzVVU3ZMMUlv?=
 =?utf-8?B?TDZUQ25yMStycGZmUVJKNXMxOWFhdUJzVGhLeWdDY2JpU1lUZzZ5dTVpTElj?=
 =?utf-8?B?cDNheTNiNmNpYUxKcXEydjhoOHlkNUQ5UDhVMGROWGM4b0wrL3E5S1BQcWxK?=
 =?utf-8?B?Y0MrTG9QTkZOa0pobW5CQmRnK2xDRVpyZndMblBkeDB3MEYyYy94MXNlSEJv?=
 =?utf-8?B?YjlwS2tpVDJUM1dVRlZKWjdYa2wwZlFBbXFsMTViamJHZmtLNzBnOEphREZK?=
 =?utf-8?B?TVVoWUc1OExyQXQxakM2dVRORmhzRmEwaEpjRk1ta2FRclJnNjZlUmF0WjNJ?=
 =?utf-8?B?ZnNpbko1SFEyN2dZenprR3dJQUNJUE13dHdZZWhRQ0JqRWxuNy92UGZ3bzZV?=
 =?utf-8?Q?4erqQzI6zNO6PbKI=3D?=
X-Exchange-RoutingPolicyChecked: pGbinjP7vprUUJArDQsToq3qsY8O/fYiJ9KuY2VAZFZZOJ90vh9ZtinLwCId2eirMPJBLEfQrZDDY6E4fWk+rRBYIOln/jjPizI82qWbkSK/iy/o400YUY8jmhlujFVawbu8fHqiIAEzIbCJMh10X3EzvKnNM0CvE5HjrXZxqq1sedPr0dGL2IOvc5oNYA+g6F+VU0xbuTuH5lZgBTOjvIs9uqtdEtDO5HQCHJXfd4cil1Yzh9fBfXPQflucubTNb32ou16crOClxHGRcTNrBV8m6xlLOEth1YYs2zSC0/Mg7TxB5ZXBnxbLJKPcVokZe2OjsEQPr+mclS3WCJ4lgQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e38c51b-8c95-403e-9251-08df57be2efc
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB186312.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:37:25.4843
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DQyrUWvhVzkf6+Yj2bbIUN1UybPjIrZSgzBq590yTQmNsJ6o+856gBcmdChcYzTByhKD3mdyEQuJzjldvR0mcoxNBj2Gy5XJh5jc3tkE4yI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9798
X-OriginatorOrg: intel.com



On 12/9/2026 8:49 AM, Brian Vazquez wrote:
> In idpf_tx_clean_complq(), the driver checks the generation (GEN) bit in
> qid_comptype_gen to determine whether hardware has written back the Tx
> completion descriptor, and then reads the remaining fields (qid,
> compl_type, and q_head_compl_tag).
> 
> Without a read memory barrier between the GEN bit check and the
> subsequent descriptor reads, weakly-ordered architectures can reorder
> loads such as q_head or compl_tag ahead of the GEN bit check and observe
> stale values from a previous ring wrap.
> 
> Add dma_rmb() after the GEN bit check, matching the Rx completion paths.
> 
> Fixes: c2d548cad150 ("idpf: add TX splitq napi poll support")
> Signed-off-by: Brian Vazquez <brianvv@google.com>
> ---
>   drivers/net/ethernet/intel/idpf/idpf_txrx.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> index e3a68b4e97d5..113d18f182a2 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> @@ -2247,6 +2247,9 @@ static bool idpf_tx_clean_complq(struct idpf_compl_queue *complq, int budget,
>   		if (idpf_queue_has(GEN_CHK, complq) != gen)
>   			break;
>   
> +		/* Ensure no other fields are read until GEN bit is checked */
> +		dma_rmb();
> +
>   		/* Find necessary info of TX queue to clean buffers */
>   		rel_tx_qid = le16_get_bits(tx_desc->common.qid_comptype_gen,
>   					   IDPF_TXD_COMPLQ_QID_M);

Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>

