Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566767;
	b=4/D0kx5UJYQHvDwXuSQZqebv7GJ8hheRpJPe+Nnrbwcdj+0tXuKOZPGV+04rxo1pYMhX
	 uHuW8jJO5JSLJJxpmrrTDxyimnKOzsIxdtj0FGFwHeRibMG8uwSTQnbcXLP3N4VXJK2ct
	 3LcbRCF6KhjZaKzKhPPyQJEJMu37wVQDklhrVnYaO7d5fiFuxOwBbcL/06EJ4gBIkHxLF
	 +WAzHsp7JSn2X1U7cXG3s1vNINrrLwb9CGPcd7Pw5MimenHtqJOKBUxixuGpE5ZSa9Igi
	 ooU2dFGxk4+PA4goJDrcwI1Lil2tmzrgGxpygj46Xf6d02ieeYKNIxT+277XqIDQFfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566767;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=EbL5AmYi2ibtzMYuDmujbDJy48Lg9ktWu8KhT0uhAvw=;
	b=iUzmPv34gY6UYZXgojSLFNlJwen6GPKrWUJoUQ3ofEmzTX4iDfPRBkfiTVd3ALh8DAM1
	 QkwSGfqCo9E/Qkffs/dBjM/9ebzjdnF32aGw6GLiWHCaGdiKRnjwwVOl+EAiQ9LIZtmQC
	 DbujDvEFQIj+AL4xOx72MXloKemMkxTEkOOljbjDP1Jjar21P/OvWcEc/Hsc7GG0xA/jV
	 hTyzWm5AB1Nx9JFz+eEZDkobDhTKo/99ki3pHK0Ega8bn/dTB+NUWjNv4xva98+s6ngw6
	 YLjflatgiNp6xa19tJNCMh9rJN6O4L0fmHJv2VwRnYK/gebu8NA8xTQQgH6V7C4yoHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cVjY8iwX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBEE606A31F;
	Sun,  6 Dec 2026 14:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBEE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cVjY8iwX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796566766; x=1828102766;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=EbL5AmYi2ibtzMYuDmujbDJy48Lg9ktWu8KhT0uhAvw=;
  b=cVjY8iwX/STo/QmL8gChQQKIjIyyO7epWt2iNosc9nl8avvB2kGVD1r0
   K+CsYuy2L6ynKxoqQfqaGBSFZKXeECSiWdwviTFmqM6UP9/RDnrxeU+2P
   PtqTELZLymD0QQokum7YX6hbbgkPNzNlaDQBx/yumNsSkCJNDoOdIwj2x
   c121zP0HWKs0eZCRA+1jNFwD8ApicDaTT2ihPC448A3riKKtVLIp7ltDp
   WUtp7w+SC5u7SincYJcSenPAzfknotgFE3Y8EP2xDDUOG5/VA0xfh0kXK
   aOmha2w9SPZCkpYdEBiivvkDxsYZQE/1kExQqMCvCioqPf/rMDnnxZgxz
   A==;
X-CSE-ConnectionGUID: eQOxPN7YQfiddw+Syj0zFw==
X-CSE-MsgGUID: J53Lzlp6SBSK+u/7cyB4bg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5464976"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5464976"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 06:19:25 -0800
X-CSE-ConnectionGUID: R7CuY3v1SPOyle1W0HADCg==
X-CSE-MsgGUID: pwdP2U4QQuqzQhItgB4vKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14991944"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 06:19:26 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 06:19:25 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 06:19:25 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.27) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 06:19:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mlx6BMWnzY0MhQsE+BqswE64KGPyr8xaVjlv05MZY068Ki8Ct6f4eagS22WMX5P57juHu4Ku2k/Rjd8JTlh3We5dnVTosQL60x1FzyLv30ebEMvNrYDi7PMHOQ2bhpRqy7U+zXn3i60Uzm9ox0l6DBnJvgn8LJA6tvAoO2rI/rXcXpOeovTHojRXlJEhwFaMYmWiPA39I+OHe/5fMR/8Qc1CaFkCQOltV/xjAUfUOMDwzfIq1tyLQ/VxAmd+Iq1ZDK4T7p1Of4aJ6PM2XfJr0SmI0Z9s0nJtg2Or01U1Vvn9OMj1UVGAvuEYI1aUBgYmWeMmYUHCziOScnVuSY0DKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EbL5AmYi2ibtzMYuDmujbDJy48Lg9ktWu8KhT0uhAvw=;
 b=dBg/6AOtCdS3/IIWxwiNvYM08png8RHHdxTTKZaom3Xuqafkj6roOoMuHW3vTWHrRatWMsSbHO6EQLLnq9BmzS5zDPieVNpMCQvG91zr8Je/jj9h5zbu3a1/iRat8BBl7yB4DD4mq7D/pCCbp17ivMD6tYtcxhRkKUMGc7/kDiByK+4T1elnWoGJ45JgrGNNu0SaOnUhLKYuXbi62Z5+UV3fh0WuHkB7CeVdmW/Ni0SpU8CueeeJDQCobt/zAlFz03PtymmYitzj5j0hgiDJTYzRrC0Jh3mp7ptuRL6Q1n2fuiJmox+wdnxrWmq4Lh2ZhCKWiHh47PxfMmVcDuP7YA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 (2603:10b6:208:626::22) by SA3PR11MB169024.namprd11.prod.outlook.com
 (2603:10b6:806:588::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 14:19:22 +0000
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805]) by IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805%5]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 14:19:22 +0000
From: "Korenblit, Miriam Rachel" <miriam.rachel.korenblit@intel.com>
To: Sasha Levin <sashal@kernel.org>
CC: "Berg, Johannes" <johannes.berg@intel.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH iwlwifi-next] wifi: iwlwifi: mld: annotate
 iwl_mld_rx_with_sta() as called under RCU
Thread-Topic: [PATCH iwlwifi-next] wifi: iwlwifi: mld: annotate
 iwl_mld_rx_with_sta() as called under RCU
Thread-Index: AQHdhYwfhql1HAr9SkWnkPjPEckmvLdQDmVQ
Date: Sun, 6 Dec 2026 14:19:22 +0000
Message-ID: <IA3PR11MB721313DEF62483F29C1FCC4778A3482@IA3PR11MB721313.namprd11.prod.outlook.com>
References: <20261206141422.4042246-1-sashal@kernel.org>
In-Reply-To: <20261206141422.4042246-1-sashal@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB721313:EE_|SA3PR11MB169024:EE_
x-ms-office365-filtering-correlation-id: a70b06cd-051d-4efe-492b-08df53a3ecbc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|6133799003;
x-microsoft-antispam-message-info: Q/qLO8d3BWYSmkWJmS8buGCXag6RVB/cnRT7OrP0CUx93eT08q244sRSxFR6jUHC8cK0nkrhS3bMBXOpvy5ycD5zL1xua06IT9kNznhxkEOwzTGaoP01L8iHcafxsq8gQeJqqM8PzKfxk4ntFDpt2eWzBCpqnDU+JDPc28b65FJXaHAFYhgR0OsPK1DhA+dHknxFexdO7lzZgfk1TOoWKuvw95LzXJLvHR/P6YNDfQ5xzmpvVlEfJ0CtxVxLmL3sFokVWv2Xo3Cu3xD0W9M1pytGt8hfP1Y5QDTz+8kKolEauCdDxHrVizBmQf4rDboSA7KTYfQHYIROJElHNbzoQ8FtVpnYbaOKwRzh6MlpCqI6O7wCFDsbR6sFgJ/a+wfhFCTQtnxmQkd3wiWNrPTk0C5PgZx/BbNA/veFI6A6wf1GsHhIo/wZRHUTrWKwIyFgjA8Xs6+XMAD++/ArWV3fyFQ3J6XYGNIbJXDAz8okQeUf+mepUyzRMB6w7hjC83I1dPJUo9nbflyev68wVnVwy7n2oNljNgaR+wdEnYRy9lurx8r+AXlSOcqOvFSUmQNuvhaq1zoWfXEHDe38m4OKzyjH3o1AW68XSIncZb1xJd9vDdS22MxGtidFCSmX57zoRwU0vVkRyJ8e9KR3kvymyN7A92iSvTKEXSm05bNfwcc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB721313.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UGMxeDR3ZEw3UmtLT1VVUFNvTnZzRjlWQUtTc2szOHFZV2dsSm94OVo3eHA4?=
 =?utf-8?B?QXp2TXM0VDliOWt5ODQ5WDRUdmJvYkRnYzFSTjhZMWtKdkdrMXpCOGMycGc4?=
 =?utf-8?B?WnlpUmgyZXFBbU5MZ21Vc3QvcG94Y3BuUVBxMWE1MDE0NDUwckR4bVhhS2d5?=
 =?utf-8?B?dmtQNk95ZHFiREZtMi9tSjJPazZoRXJER0trNk1vYmtlazA0WG1ZWkxNYU54?=
 =?utf-8?B?TkdCK29URWpBejhvME5aY3YrbVpUVjBtc2dScmpNQzNKcndDTEg4MDdVZjJn?=
 =?utf-8?B?bHNHMjdIS3JzR3pnZm40a2ZDS3V2YUM5QStwemJVdXRnSG4xcER4VG8wVkNB?=
 =?utf-8?B?OXRuNkMvZ2pOZ3VlU1VhMFJVc2RwTG1saWRXVmNlRUZ2Umc0ellVS0lYd3Iw?=
 =?utf-8?B?MzhlYUVYVFQ4clJNdVZjY1JiemJTUFQ5NGNXYVR2bUU4N214cmJCdEQzdXVt?=
 =?utf-8?B?WDJuRFp1dnZKL0VzbGMyWm96eUN5czFvY2tNdUE1YlEzUEY0eEZvd3pNVng2?=
 =?utf-8?B?eWhiWmJVdTRXN0R2YU5UN25qdEh6dEtIR2tPc0JrUkl6cUpVdmxJVGNhU3FZ?=
 =?utf-8?B?djB2RlBVTUFKUFdtSEowc2lCZnl1VUM5NkZvY1lhS3QwUWtmUFc1bjgwbHUy?=
 =?utf-8?B?Zk9NdEI3RnlCNFNoZ3NiWHEvZGdYSXVMd1BKNWRxRG1lUWFHUzdvblBOV1U0?=
 =?utf-8?B?SXRpTHc0N1BYRy85WnJkS09wZ2paVXRKR0R4am5VSDdFN0pyV0ZiejlHQUEv?=
 =?utf-8?B?U3o3RkRKZFhBWXRBNFBWTzFSOTBSUTIxZ29aeUlSN1c5T1lqbU8rNllLVks2?=
 =?utf-8?B?aW0zazFsZmpSN0t5YkcrSFlOZEVsb0hqWXRtcG0vTHpxTUJZaUZVUGk5ZFdS?=
 =?utf-8?B?UnZsKzZOR0M4UENXcDh4aVAxOCtad3l1N0pOWVpCaXJOMnlCTUlkSFdVVWpt?=
 =?utf-8?B?VkJjaXdhSWlUKytrcytBTlJySThYeW9qd0M4RWk5WFpwRzluTSs2SFpneEt0?=
 =?utf-8?B?YzhKVzc1RmZaejdDVTZSOHEzZ1F2Mng4ejlRamJkWWpwM3ZVaGh1cVJMcW1N?=
 =?utf-8?B?QkdDWit3M0lUb1lLK3hXL29aWlAvakE0eUNVc1pQSkFwRHFYQWxoRjhVZEpa?=
 =?utf-8?B?bHFtSHpnRkJTVjVNbkdZM2JVUjRCYmF1VmlrTGR4RHljRzNsU2JDVzhiYURC?=
 =?utf-8?B?cWtVMzFQYkdzL0xhUDN4a2wrQ25BL3NuUmtUOStQRG1OdW1ub29pcElrNCs2?=
 =?utf-8?B?cEZ4UjRGdmx5Ym9aZ2VUbEZodmNUWlNndnkvRnY2dDRlTXF6bmhRVUF2bklp?=
 =?utf-8?B?ZUxaeGhNL1J2SmlBdjI2RUJ4Q0E1eHp3SGIweGFlazBFK2gwVDhxaVNuTHZv?=
 =?utf-8?B?azlkQ0RYdCtLTlhCMG1NdGhuQU16TDk3UDNzTGZyVWhIVll2MGZhMS9wRnlE?=
 =?utf-8?B?V2RMS3ltT1dIckRVRGVXL1dxSWI5MmlJcjIxTHJNNmVPT3krQ3dDd1diTDd5?=
 =?utf-8?B?UzdNbi95c0xOUTBUUy82YlZ6ZXhvOHkvZmxFbjNSQW9ucmp6M0M2SU5hZThR?=
 =?utf-8?B?VzhJUHNzTUw2VXc5eWYrRk9HZExsdnNUbXIvRnppeXFKNnlrZC9XTTdGSXNw?=
 =?utf-8?B?K3NrbjJEajdCazBERk96UFd0OUJSdGRneVh3U3htemxmSXptM2hJOUdDUDNF?=
 =?utf-8?B?MnJLZE80YmVHZHdyNzVJaHg1OTFZOEdhTU1ESHFHNVd5aFhXMHVTZE5ZOWRR?=
 =?utf-8?B?bEJHVTRqUnlyd3FSUklVRmVZNXBnME5odmp1TjFmc2VoNUkzdW9BS08vUGdS?=
 =?utf-8?B?SEJ0bGMydE44cmpPVC9lSjJ1NDFvQkRoNXlETURoZFVNMlJjSzkwWmx3ZDhw?=
 =?utf-8?B?UFFTanduK1dhMWJkazRhL01hUDhPRDRTeW5NOUxoalZnSFZNQWoyU3FhUnAw?=
 =?utf-8?B?UlE1bFFkUHl3ekhBMWtDMHZ1cEVJVWNiUW5rQXowaHBlRkQvL1J5cjEzalFJ?=
 =?utf-8?B?R1k5MytQcThndDdYSUFqVHhmaUJvTEZtQzBJemFyUVJLOGh5VWc4N2JoZTNS?=
 =?utf-8?B?Z21XVEF1ZGhNcUYzK2ZCMDYza1dubXBIVFk4MG1FdTBuQjR1UjhqcTNYZ1Vo?=
 =?utf-8?B?UGh3ZE5hWFcwRXZXbEpNbFdKTnJjR2pTU09UZk5nNFA5U1V5dlgvNXNocks4?=
 =?utf-8?B?dW5SSHJRYi9TbEQ3eHFOMXM1YjZMeGNsSTF1MlBCTlJBNXJocWwzbHJNV2pV?=
 =?utf-8?B?SWMzdXFwdkpna2NOTWtlK094ZW84amV6bGFYWWdYOFpmUGZzc0IwWWNwejRh?=
 =?utf-8?B?dGRuUTlYa0V2S2lsVjNLbVVCMjdsdHFLNG1ORVFnYzEzUHRBRDV1MHYxYnZz?=
 =?utf-8?Q?vwusHbywMqkkUer8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: eXZb/ymmo7A8PVvgW+HnTUzp6Zx4u3l8fumVM3jPPZ7g3/QvZmHOlaGpnIolboCbbjlN9rtpJwYr3F4tKtQ2MRuyVcBx8ZCZRbyGUVRtMSjP/XKU4xrN7Cz6ec6ICgJp2C48Z7+B7G4GgATTvtjwZ0rCb1aJ1nzSR4zqDoaieXWVCxPVD2QlpNWp21MfxqwAm2iUoBw/Szm8vmL5fe6cQz2eSaZkLG9vkcf5YSIIduUEN6GUCbqep58ajYzrPESONVfGQRybNQwOJdH/bSzrlUY0mq/3/Kav44odjuReLT54DPZ0uiaXjSOx1IXTu2Gz5arsvTo/+RKfSi+286HFSQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB721313.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a70b06cd-051d-4efe-492b-08df53a3ecbc
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 14:19:22.5959
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: q1tYvUCcvZoK8h36TZED3uqlKJ4Qx7dIUHK3cEAzkkQAVD/fe2yhrOl3W7aQrYPYKu52iXRlB8lia1U1LKc9ieoo/cNJ6uj9KjwdxkI9PLSMdmk8J5xCl8QEzm17TUi3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB169024
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogU2FzaGEgTGV2aW4gPHNh
c2hhbEBrZXJuZWwub3JnPg0KPiBTZW50OiBTdW5kYXksIERlY2VtYmVyIDYsIDIwMjYgNDoxNCBQ
TQ0KPiBUbzogS29yZW5ibGl0LCBNaXJpYW0gUmFjaGVsIDxtaXJpYW0ucmFjaGVsLmtvcmVuYmxp
dEBpbnRlbC5jb20+DQo+IENjOiBCZXJnLCBKb2hhbm5lcyA8am9oYW5uZXMuYmVyZ0BpbnRlbC5j
b20+OyBsaW51eC13aXJlbGVzc0B2Z2VyLmtlcm5lbC5vcmc7DQo+IGxpbnV4LWtlcm5lbEB2Z2Vy
Lmtlcm5lbC5vcmcNCj4gU3ViamVjdDogW1BBVENIIGl3bHdpZmktbmV4dF0gd2lmaTogaXdsd2lm
aTogbWxkOiBhbm5vdGF0ZSBpd2xfbWxkX3J4X3dpdGhfc3RhKCkNCj4gYXMgY2FsbGVkIHVuZGVy
IFJDVQ0KPiANCj4gQ29tbWl0IDk2YWE1ZjYyNjkxZiAoIndpZmk6IGl3bHdpZmk6IG1sZDogZW5h
YmxlIGNvbnRleHQgYW5hbHlzaXMiKSB0dXJuZWQgb24NCj4gY29udGV4dCBhbmFseXNpcyBmb3Ig
dGhlIG1sZCBkcml2ZXIuIFdpdGggQ09ORklHX1dFUlJPUiwgY2xhbmcNCj4gMjMgbm93IGZhaWxz
IHRvIGJ1aWxkIGl0Og0KPiANCj4gICBkcml2ZXJzL25ldC93aXJlbGVzcy9pbnRlbC9pd2x3aWZp
L21sZC9yeC5jOjIzNjg6OTogZXJyb3I6IGNhbGxpbmcgZnVuY3Rpb24NCj4gJ2llZWU4MDIxMV9m
aW5kX3N0YV9ieV9pZmFkZHInIHJlcXVpcmVzIGhvbGRpbmcgX19jdHhfbG9ja19SQ1UgJ1JDVScg
Wy0NCj4gV2Vycm9yLC1XdGhyZWFkLXNhZmV0eS1hbmFseXNpc10NCj4gDQo+IGl3bF9tbGRfcnhf
d2l0aF9zdGEoKSBoYXMgb25lIGNhbGxlciwgaXdsX21sZF9yeF9tcGR1KCksIHdoaWNoIGNhbGxz
IGl0IGFmdGVyDQo+IHJjdV9yZWFkX2xvY2soKSBhbmQgdXNlcyB0aGUgcmV0dXJuZWQgbGlua19z
dGEgYmVmb3JlIHJjdV9yZWFkX3VubG9jaygpLg0KPiBBbm5vdGF0ZSB0aGUgZnVuY3Rpb24gd2l0
aCBfX211c3RfaG9sZF9zaGFyZWQoUkNVKSwgdGhlIHdheSBtYWM4MDIxMQ0KPiBhbm5vdGF0ZXMg
aXRzIFJYIGhhbmRsZXJzLg0KPiANCj4gUmVwb3J0ZWQtYnk6IGtlcm5lbCB0ZXN0IHJvYm90IDxs
a3BAaW50ZWwuY29tPg0KPiBDbG9zZXM6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL29lLWtidWls
ZC1hbGwvMjAyNjEyMDYwMDQyNTQuN05wY0lGNkstDQo+IGxrcEBpbnRlbC5jb20vDQo+IEZpeGVz
OiA5NmFhNWY2MjY5MWYgKCJ3aWZpOiBpd2x3aWZpOiBtbGQ6IGVuYWJsZSBjb250ZXh0IGFuYWx5
c2lzIikNCj4gU2lnbmVkLW9mZi1ieTogU2FzaGEgTGV2aW4gPHNhc2hhbEBrZXJuZWwub3JnPg0K
PiAtLS0NCj4gIGRyaXZlcnMvbmV0L3dpcmVsZXNzL2ludGVsL2l3bHdpZmkvbWxkL3J4LmMgfCAx
ICsNCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQ0KPiANCj4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvbmV0L3dpcmVsZXNzL2ludGVsL2l3bHdpZmkvbWxkL3J4LmMNCj4gYi9kcml2ZXJz
L25ldC93aXJlbGVzcy9pbnRlbC9pd2x3aWZpL21sZC9yeC5jDQo+IGluZGV4IDA0MDFiMTlmOGIw
OTEuLjE5OTNiNWEyYjRhZWIgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL2lu
dGVsL2l3bHdpZmkvbWxkL3J4LmMNCj4gKysrIGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvaW50ZWwv
aXdsd2lmaS9tbGQvcnguYw0KPiBAQCAtMjM0Myw2ICsyMzQzLDcgQEAgaXdsX21sZF9yeF93aXRo
X3N0YShzdHJ1Y3QgaXdsX21sZCAqbWxkLCBzdHJ1Y3QNCj4gaWVlZTgwMjExX2hkciAqaGRyLA0K
PiAgCQkgICAgc3RydWN0IHNrX2J1ZmYgKnNrYiwNCj4gIAkJICAgIGNvbnN0IHN0cnVjdCBpd2xf
cnhfbXBkdV9kZXNjICptcGR1X2Rlc2MsDQo+ICAJCSAgICBjb25zdCBzdHJ1Y3QgaXdsX3J4X3Bh
Y2tldCAqcGt0LCBpbnQgcXVldWUsIGJvb2wgKmRyb3ApDQo+ICsJX19tdXN0X2hvbGRfc2hhcmVk
KFJDVSkNCj4gIHsNCj4gIAlzdHJ1Y3QgaWVlZTgwMjExX3N0YSAqc3RhID0gTlVMTDsNCj4gIAlz
dHJ1Y3QgaWVlZTgwMjExX2xpbmtfc3RhICpsaW5rX3N0YSA9IE5VTEw7DQo+IA0KPiBiYXNlLWNv
bW1pdDogMmUzODQyNjgzNmQ3MjlhMzk5OTIyM2ZlNGM5YTlmYjBkMmY2MTUzYg0KPiAtLQ0KPiAy
LjUzLjANCg0KQXBwbGllZCwgdGhhbmtzIQ0KDQo=
