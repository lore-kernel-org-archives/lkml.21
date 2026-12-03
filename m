Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310110;
	b=V/ySsxRNCxQFjF7dObtOvsvGSLk5FqJA5DNQ0xKS/amYSjxg5tOPbUC310u3YfN9AZcY
	 gS5HPKGtNfq5euMb2yB9ys58WAERC0vlc1jyuC0qoKMGoWh+g7nfB3jW0dSZMQ0Z/Bsj4
	 UFxpFPIIU0qdlKFg/GRMj7smRHxl/v/Iuk2QPY0Jujd3gGn0Qlxt3Xqnlk7CxY6X49OKu
	 tA3gZUizW9bFX6SehUSAgxLKzzPuda4ukfSCOUsHq1mU7sWrMCdEFgGqk5QrJOh6MsTCx
	 bKs28KjtkuCosUU7LVppQ4KlrnmTlKs0PsZHsb+9TubQ5YmjrVtvkk3/JVr6w2GvA1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310110;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=qkqY02k3NxnRiLAdrVETeRgbEmShtxvFHxNvynQxdGI=;
	b=YKohoy/2nN94baUZo2pccj0+xBsggSJkJsaE0n0riCRPWBDi5cFw3Y68XSt3/OOOJ9O2
	 HN6SaJqtZSHA0Bfvq97jNHhyMTjS5e+8kZienJ2vjsqzmISfDMZPMoa/e037aSw+o8QBF
	 IiDf22kgcfecm9wbU7Iat3wcwYa8auTHhA8ebrC5qfRB6u5jfpyRx9mXrsu2LJCs8GjoE
	 Q2wKI2RXXd+h47Ef4g2SHk50R7xs7N3sjX5sWC711Wbe+F0TUUofuQghBWksw71KLVoap
	 d4ZV5EPVR/zZlvevb16YZXz2lXag25/GBErXid32bTjKPjNQHkNmrNv+gjKFsLW7DRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QxiMEhKO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D771606A33E
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D771606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QxiMEhKO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796310110; x=1827846110;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=qkqY02k3NxnRiLAdrVETeRgbEmShtxvFHxNvynQxdGI=;
  b=QxiMEhKOGDKhRZSAi48wPujgUm9ihPjmJE3hXlwtx89MftW+0LGaXfK2
   Qvll/zrNmLcLhJlmTSmWRo4hWyOG5uGLUQia9ZEIOND3bItsot1rrFB0G
   hSTPfTw7N5s4oZ79CNHSbCVPi9IlN7T2RMILgXl7qS80wcjDxLyIr4A6A
   ENN76QdgAk9FN6mc1q/IoYA8KusfGOuIpTxj5+S07k0XV24/cvLEepSzY
   XfrXi/6vHk6NqAqDHl82kjRmJXJ/7YcAdXxNehcMcTN4pd7+ojXUYUL4y
   bquoCoBuyErLmdCq281FcZlbdQl/hE1dEJzDFH9poppEKSBtnS7xUD/FJ
   g==;
X-CSE-ConnectionGUID: tSPyHrO+RPqG5s6uuVl4Kg==
X-CSE-MsgGUID: Q6CuNDk1QEiWBUOSeaysEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5288661"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5288661"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:01:49 -0800
X-CSE-ConnectionGUID: lsilTwlkTNGK6NVI5AkXuw==
X-CSE-MsgGUID: LuSr1aPNRJGIOP3+CqccfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13664190"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:01:48 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 07:01:48 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 07:01:48 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.37)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 07:01:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rtpxC2CSRYulNA0AsJFlzkBGFRWeLm14RZSr6l4fT/JKVvZ3VBVY1YxfLb6Cuo/HspbtwRUh1Q8Ohg6EvQXQEOblXdE9q+B6EXQ4M7Lac2l43YiD8Jpgu25AzWBOAOd0kwD5gJ/7U6Rlb5Vf4Q0FUX6CblYZntkk3cJWC8BVA3U45gLPLn6oduOfeEgOZkitUivzUfM1bovcAT3bPbIIPh86ZMaFb3oVp1ONhd16lywrJ/gSSzafM8377aGhZvKFg5uGJ7yTYTXhg3VUPOSiIZH6pcwCep1pKbVyJTXsMn1y42uohHfATylDSW1rq5Z143hgcTSkAfR7nwbpi7Ve7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qkqY02k3NxnRiLAdrVETeRgbEmShtxvFHxNvynQxdGI=;
 b=sWLUOZ5DrUR9eKJ1TwBmboHU1rCg7jwkBhjrObNlsEcet55dIr9WIXmOiJXdBoCq9Iklbhy3YL+qzpmzDmOukD5RtaG+la6TNMliIvpjs/tTNHQUQW79DjMwUIQuYASILCv9rP9YmSEX1N+E3m0IH0ei6VImOXedbHVdjOp5wny//rl72yjtGBynInUYOL9uVlYlOdMF8+L8zsH10B0PxtM8gU3hkn4vRdRDvNs5xRZhDk20UfZetOVLCyMrB79Uz+IC5LkmxOah6OZXdrw2Cu83V+0jOggieR2IYwl4omQpyCRui3/QG63KEpR+2iaKq3tVAhvneYvTxTjDKuinZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS0PR11MB8737.namprd11.prod.outlook.com (2603:10b6:8:1a1::15) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.12; Thu, 3 Dec 2026 15:01:40 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 15:01:40 +0000
Date: Thu, 3 Dec 2026 10:01:36 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Sasha Levin <sashal@kernel.org>
CC: Matthew Brost <matthew.brost@intel.com>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>, "Tejas
 Upadhyay" <tejas.upadhyay@intel.com>, Arvind Yadav <arvind.yadav@intel.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	<intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] drm/xe/debugfs: Fix the indentation of a return statement
Message-ID: <axGEUMoHXgmPR0M3@intel.com>
References: <20261203133429.3922057-1-sashal@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203133429.3922057-1-sashal@kernel.org>
X-ClientProxiedBy: SJ0P220CA0011.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:41b::31) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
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
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS0PR11MB8737:EE_
X-MS-Office365-Filtering-Correlation-Id: 5198b41c-eeb3-488f-d2a7-08df514e55bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|6133799003|261009223327099003|261009221727099003|261009223027099003|261009221227099003|261009220027099003|22082099003|18002099003|56012099006|261026121527099003|261102123227099003|261028144727099003|261026140227099003|10067099003|261021121427099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: fxlHSOgigjtWxBvJmFAQTeYWF4upUWgC4pG04roE1FQZnmudDg/BZGqeMzUKY0UuhIKABwh+eaS7jSI0dQGOoRiZbVIiwjXco8SfBHF2g8fV2j2xBUaX8f3/7klyZG2VcrM1fhOuTvzXPWHYbGcCFZSfTGR1xsXPwzVhWPtGjQrYCTqzU76evtO4q1KmoBGa4d9ZE0F6IC5XOrgK9h0ZnB79swwrIh5G9iEheFOdpIEXGVBS5TyHyg7vfXhILts912+gcwP7aVh5EfO4fkn+BdkbLOLc9TPBSSEQQLY34atv5s3A4b6nK2O971sVmIUakKFKbU0Nd1F0jH12AfJ3gwJpgUgr3Y/Rs0hDYs63gfbJuJrhyW9EenRiMc2uS8jJgTx9rjjRgVmoJOiT49wt2hwEaaBLeKSXZuRVim3mqmW21s8Xn/RoLm5HTzG9ErfpJ5+uxwGBVa78/9tgQT72MLt5798ZUbO2F8Gh0r7U2GSex54DEuqlIg4iinXPi+/cAyvlgZQvyB4fVdQBsMiWWLI/sVTdO4Z2TIMJc4RPInOz4H8nbNrX2eWR5zcJjVv73DombrShfWHvd6htrgqmd/uVArQ8KMJq2OVHBCwviizuT6/u+HzQZGoOfSZk9msM
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR11MB5990.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(6133799003)(261009223327099003)(261009221727099003)(261009223027099003)(261009221227099003)(261009220027099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?S0nGEqA1mTeG/JIFBO6NnH38d+cqzQgDqqoBcEMLFR/L3tDBv0nnk0CiSgSP?=
 =?us-ascii?Q?vQvu7WKijYgbsQXCUjHH/TsdHQ4T7bPchWql1vcoqASHtiQRm/pxE+m3SRlu?=
 =?us-ascii?Q?xgMeSR0mgGGcr1ZE29t90bE1nU0hGsIhS+L60L1w80REuDe75HjW9O5pkIP7?=
 =?us-ascii?Q?AdkyVBQ7K4Rjrh0cGp/tmlQGlxbp9psxTRA2QzYSdARcyb6YhFf/TaeL1jrX?=
 =?us-ascii?Q?fKNm5CG9FVvzjOMuUModtOr7dwNVolF5ovgFXwqKmDU+eiXSUfFi3n/hG+FB?=
 =?us-ascii?Q?3OFYxUQBQRMIfVke9UmWy7V5lIxApfsygbdFNolzkupvZsWyRlri0+jZbvH4?=
 =?us-ascii?Q?BEFeOUV3n22ldQvO1I2J1yoMAkNjFU0xqiEXoPpMUJGCcXoup/gbrB7Q0nxq?=
 =?us-ascii?Q?3rJUU4p4aEwYWpOuucD5Y7nYST7ArBSkVP9H8K8Bke1FHdBs8w9KbnytEUVc?=
 =?us-ascii?Q?zJIeF5Tcy4jRESaa3h4W19Yzpg5y0RWWY3KgLx1iDkyLomHiJ/CEaSy65uIb?=
 =?us-ascii?Q?Vg9ubH/j61jVmOjfdkJJVG3IZbJYJ1hE3KvybpxYD8K+zWa/Q8FN4LdJQGfh?=
 =?us-ascii?Q?cn+EbM8fJcneAjbGiZYcQuRNHm06CW3bAgWUIw49c4ljGoXVbMoavu+jI/YE?=
 =?us-ascii?Q?JocpBBzKdMKKPq4X6f9f9a4FBsSTaZcOEFXc/tfetKlf4LrCP0RtbO2NpaLO?=
 =?us-ascii?Q?Aak9xxOdd9+7Lnf54Sgj7Pz5J+SOUI05G1QDwlxD6TRYK1v0EiL8b2LY1WwO?=
 =?us-ascii?Q?qSf97ovYDqf8mOFx0nQcvsx+7StulF2FnJLjpZSLyHrKbW5DawR5CsrtM/NP?=
 =?us-ascii?Q?Co5yT6TDtOJW2q6mTTYoLiuc30rOnh9NFfT5+BKdML/v/EDcngoEnZ2RkU5o?=
 =?us-ascii?Q?v85iQAQMupgaLHp0k5S0HPXFyF5eJedRCubCuE8Wgi29jhKcSNu4IQUvBwnl?=
 =?us-ascii?Q?+bqO16mZETWFFFovsbGkRabcCD9UK8sFpFsf6od2tFx+iU6+49OEl8BAd9AN?=
 =?us-ascii?Q?KKW1Kr7MBxr9fbXIKrbAMIfNDFyo7YW62f4HwQV7WbRxiVZa/PeOgk8LP/zX?=
 =?us-ascii?Q?LMu2UObI3Cb0K0F3L6Mqvk80Hg9Vpk/QDAXzBJmqqKzgfbIKr/XOikwkOl0I?=
 =?us-ascii?Q?08fzapmOhIflXcJzmoEu0lzkLJ+ywGVn4KRobXoL1KtaChve4HSVNfW3hYZS?=
 =?us-ascii?Q?Zw+bFNEmU0+SgcOSKGACqk4c+YVFGuRvYXbJ5ht3PEeGnkfTHb/795/pO7dE?=
 =?us-ascii?Q?uX0aIs2YFcGlmQRlyLBbf7GkCcMPqhALlLfF8EVwcXRyFV8CLHaUGZB8OeIz?=
 =?us-ascii?Q?uCvYS60wjW4G1wavP2lzhVOYhF/5/O7F1OIaCywNHcPpjxNVDRzNnvFXP8tS?=
 =?us-ascii?Q?Tu3Pb7F4EHDpnWRmuRW1uQBIdxsreJZ1Iu53HeDtB6ZnUcmd2qIPc6+j/quD?=
 =?us-ascii?Q?bxPZ6qiOMQMZvRtwWjlxWfNYqWTruf5Eb0+pH/o/DDqglWBDozPd1oD2O3qG?=
 =?us-ascii?Q?XTyMHPS1MlRyK3JRe1eZawAjUoijIqpMynqHqyR1k9KsGHhKFHk3U1cQCbAD?=
 =?us-ascii?Q?yBfJdh6Zg+LdCJcmlL/QRg4mqucjxrBXsVAlwa+076delaIJP/bTy/ZDnVjZ?=
 =?us-ascii?Q?XM33oYKYc7UtZo++lEINrN/vfO8a6bFo7n+iq8Wr+ktYQLXbKvLHLl4W8GsB?=
 =?us-ascii?Q?ohOoE6+G0/VxIH/w2gf4GWROC/fjjK9QClZPCpYmBKRuVuByL4gqXqRuwarq?=
 =?us-ascii?Q?5msn+AKcvw=3D=3D?=
X-Exchange-RoutingPolicyChecked: GK8ahw4Xw2Fv2bbnXIjSzmEVWkq2wR8Kw/DkEz5s0dPjdIHMCdAKhivXDS+otANV41omRd7+f37zyVe/BAc16p27KncgbKA/iuFe460f+o9+zZfhlHcFfIS+mf0uHoOY3yXHwLkwfX01MdSVY4+drhVEGt3TOqY9d0IAUE6061e4m8LTYTpIVtGvGg37FKzMZ3ejgpFrrc1gjEIb/dFWREGrv8iYPYsjo4gWV6P7vwiXEQiaVQzDjxyQg/AIdQlrzaD5MDnr+3FeYDAhqZ6t/mYg8f3nm0KoboBOt/jupCDNRk8EkpOJkz4MvnQFwrtG7GzS4syjouuMboqsumuoNw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5198b41c-eeb3-488f-d2a7-08df514e55bd
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:01:40.0132
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D7Vn/1i/OQ2d7AusACMpkHEi6rgRfJhoWzTx9IOxTKWpp++Mf/aXGOP6lyLNDf4vDQPrIgcFBVVgY0wHtGZaug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8737
X-OriginatorOrg: intel.com

On Thu, Dec 03, 2026 at 08:34:29AM -0500, Sasha Levin wrote:
> Commit b2d368d1b266 ("drm/xe/vram: don't let firmware-confirmed
> permanent bad pages decay back in") added a tab in front of the last
> return statement of inject_mempage_offline_trigger() when it added an
> argument to the call. The statement now lines up with the body of the
> "if (pfn == 0)" above it, and with CONFIG_WERROR the build fails:
> 
>   drivers/gpu/drm/xe/xe_debugfs.c:124:3: error: misleading indentation;
>     statement is not part of the previous 'if'
>     [-Werror,-Wmisleading-indentation]
> 
> Remove the tab.
> 
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261203111901.XsHwVygi-lkp@intel.com/
> Fixes: b2d368d1b266 ("drm/xe/vram: don't let firmware-confirmed permanent bad pages decay back in")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> Based on drm-xe-next (9aebc8e32250). Built xe_debugfs.o on x86_64
> allmodconfig with clang 21: it fails before this patch and builds after.

pushed to drm-xe-next. Thanks for the patch

> 
>  drivers/gpu/drm/xe/xe_debugfs.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
> index d4e7fd0b11012..52c50496fa352 100644
> --- a/drivers/gpu/drm/xe/xe_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_debugfs.c
> @@ -121,7 +121,7 @@ static ssize_t inject_mempage_offline_trigger(struct file *f,
>  		return xe_ttm_vram_inject_fault(xe) ?: size;
>  
>  	/* User provided PFN - convert to DPA and inject */
> -		return xe_ttm_vram_handle_addr_fault(xe, pfn << PAGE_SHIFT, false) ?: size;
> +	return xe_ttm_vram_handle_addr_fault(xe, pfn << PAGE_SHIFT, false) ?: size;
>  }
>  
>  static const struct file_operations inject_mempage_offline_fops = {
> 
> base-commit: 9aebc8e322508d912451d9904b124bad09fa8dae
> -- 
> 2.53.0
> 
