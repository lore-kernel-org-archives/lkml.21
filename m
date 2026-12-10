Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796864911;
	b=OBRRxaqulsDhzbIX9SvUSzhZpVxSC6uRdeg5hCrMzrxw0p+3BmLzFDeMAUfpCk17deS5
	 jGzHc0gbkmOs9cK81siskQZwB5royY1CQz0h/dNJqnR0wjg+RwH49KDAtfr+QB4EtFqhq
	 kiDRfs2ddiaHaxJKhn89e16HetXjMiPi5Y+YnoY/gMj/iD3iGsFRPcb6O9ZYI9cBmThNS
	 vNTNxDTBhfyNdNjp1edIgdoZeGHviUcOHstKHn4K9B7u+hPjpgI/I9oO6v2bKkeHD2xPT
	 p9K0r+0fAD5Emf3RC4xgTeczMLIFpDfzVyhTPJ2Is6ecf+4Jh2JyTEEzBTUmy8nNFVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864911;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=P4l2ouStB7aUHjazgMai7y1xWNRwgkuweb+xuoZ2T8E=;
	b=bAeF0QM63PoIIuLeOoc4WG0Q0M9YLQ2s8s2wiZgy+P/Hco371pK4qXFFXf1CP5bwlfGN
	 L5AHPnWyOiDUG3GVQWzmNJtSYUwiQ2ED2Blp36Cau35bnI3bnMb0Lo3hxkjNfXiTHsSdu
	 Q0chYFvorhYbfrKQMW6us0sQuPFNR1eGsdt9J4EuXwV1ZoWD8enDVvVlaUh9nN7ozxs6G
	 ySEyf5uLVwAwYzezklNwqyORM42xX6aoNq1DCOaulAw5eEaON2Lrd0uAMNf1Y+Lcpi4t4
	 kFtAay3DR7iQCNyr6PcbbfpfV4+nYKPsp2+VFNecsNFbQAP4YpTIRA4otnlzRbQkjgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V2PECU3u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60736606A323;
	Thu, 10 Dec 2026 01:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60736606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V2PECU3u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796864911; x=1828400911;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=P4l2ouStB7aUHjazgMai7y1xWNRwgkuweb+xuoZ2T8E=;
  b=V2PECU3uL2Kypc5RcyCPDcVR/QXwq+IXAQhizR+ECnesdIKavD7EA585
   hR1QYpGFSFb6P+RcMl7nGCBfzUJzix8YzulvpcbIjfg6F9CZ84Uixd7Ap
   ExuiNb6i4Cag/SWIKS+weV5HNFKm9fKKYRIM08206DTX2x1JpL4eApeEH
   jjxNfPuDXOwNA3DLvyaupCDq1FL7slCsSj5HENsaaV2mS/68TXIULktsy
   Vns4AjlFKsMKDkXXWX6saFznegts2v1YZuszN9mTAdZYRpVXjBLWFDXyH
   eJMaN5i+phGFgP5kCRzaZvr3JPDoyKNH5xYWcDk1c478QdF0SkVCkTaOV
   g==;
X-CSE-ConnectionGUID: 8SmHa83BRqu5/DIufH2abg==
X-CSE-MsgGUID: S79hklEjSiGeW33WEPphoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5779248"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5779248"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 17:08:30 -0800
X-CSE-ConnectionGUID: DZ+KyRAgT1KvFHAsgCIuag==
X-CSE-MsgGUID: OfVtSSzWRfyLpIR3K18jrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15569504"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 17:08:30 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 17:08:29 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 17:08:29 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.33) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 17:08:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VUGnkM5ICjQKVoDQskznvoJlgQApXErZBwKPGsSOYKEiC265HjR9FQ5aIloD+jqwunOhgKGd7b3iPuYZ8hiIMsqWMHMzZKFlyRwm+adVQgsYqxGu/CAiktR5ulSzGVa2UkoXkY3SJc8ruu4EB2IkUc8Dyd44v8v/h+d8mT0Zm7y0UvFomLOKqBq3OcNbDc7FU9Bf7J7YD6krA3rlUJz48HqCHDYFx/UvFTAPWhKk+rtq9B4jVCip4pDkaAKvySjsti6b8zgqhvSOhD1/c+haM2gXm9ZcxHhapEehKStr57iuiyRXNcCMgAh122pwOx7hZiHKUHQHaCUQshVWLT1nVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P4l2ouStB7aUHjazgMai7y1xWNRwgkuweb+xuoZ2T8E=;
 b=J/uNSEyRVoJO3M4dzqlE4KfzXNJLZSmR7dmjCkAOAB7ho/rJEWDfRZiQFpYz6pdQSup6ylftcPDS0jjwMcOYDUp0kWIwqVQbC9pfVjuQi6pDUuTkQAmtwDCJMXkwq/3mKD0MoPz2P3HrvDATtgT9nGMJh3ulybSpuBA8gKRGgB+Q1iFVGXzhySFjDWhFvmF22/XacVcfiAsHLnE+d2pm7ikdjQ/+zlxMrP9aAkymDOIME+iwPPasOTYNfel3pPaVCODIJfrVUbCY49i/o8VjAxJ1WfXAwckbFQWq9uyuvp3AegqFz1MNLppmOwnmNVrdm9Q/VjPtu9SxXX/pdsTZFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by PH7PR11MB5862.namprd11.prod.outlook.com (2603:10b6:510:134::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 01:08:18 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 01:08:18 +0000
Message-ID: <0058b894-05dd-41de-8cc5-16d8476426fb@intel.com>
Date: Wed, 9 Dec 2026 17:08:14 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 0/2] ice: DPLL init fixes for E810 timing boards
To: Willem de Bruijn <willemb@google.com>, Petr Oros <poros@redhat.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
CC: <netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Alexander Nowlin <alexander.nowlin@intel.com>,
	<intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>, "Ivan
 Vecera" <ivecera@redhat.com>
References: <20261202211046.3007751-1-poros@redhat.com>
 <20261209101832.1108578-1-poros@redhat.com>
 <808db408-42a5-4f95-ba9d-7e58ebf570b8@intel.com>
 <willemb.7a267629888f@google.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <willemb.7a267629888f@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR02CA0008.namprd02.prod.outlook.com
 (2603:10b6:303:16d::27) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|PH7PR11MB5862:EE_
X-MS-Office365-Filtering-Correlation-Id: 76c4b18b-4f22-4d94-8fc7-08df565a12e8
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|23010399003|366016|376014|1800799024|261022105027099003|261026140227099003|10067099003|56012099006|261028144727099003|261009223027099003|261026121527099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 9MxUpso461OsVOK1h8vfkPfXSDKDQQHzHo8hTIpaISB+tSSNrblDSzQD4pyti41G4tvAwbOxoFb9aw2mqnH8YqtNtcHCfXpsyEdRo+OfpOJTQZCMbDANllVhHV6xvZ8HNbQ+51DAx1iNu7WFodAvObJLpI1MibQEFK4/UPxRA+vCm4x76fI5gf8KTPoGoG1khYep3QLT6e+apkwZv4R0+MWFy6nMgUeA/qn/FYLCDijMmbjjo8vOvp2MH4spZreTmk0T98LasmHpF7uF37AsvkMdZwAcIg42IMQAk9bFNI8Jn8aYQX6wj6/SHf46Qug6fyDnAbWrvP34i/2R85/jpOEZkRDv+D0Z0ep8OFciFXxrdUr6L0LSOunLm1Rccf2lZkpx1wHEvjY5+dxSFMfATLJnTACLFRI0WSH8IWK9msvevAtfZbNxb6wIXix1+1CGH7pExWi97Tl+I7hxp82n1Qq5Pg+o+hr6lVHNkHosyY8XrkzIoHlrPpRis4/7ZRsGnoy/b+lcJv13ARQBZU0ydPblxehe/Ql+S60BEL19JkrHjrg4KnHp3Di6K/yz4Q1wPIl5EWGlZ0Uq1Jhs9w1NuKG/wRChYZVPMpW4MoD6cueGVrKt95VNYcvhZXwqLl/A
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(261022105027099003)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261026121527099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S3J0UHBNd1hQZi9QQjU2eGRTalJyR3VxR0FtNXlmZW9IcFNJVjZDSGJMdm04?=
 =?utf-8?B?MzNVYjRvcUNhS2ZpUDQxdE5neEFGRmI4SU5zcWlvZXV5VWVBTlgrOXJFeUE5?=
 =?utf-8?B?VHFHUFowZWZQck4xMnd2TDQ1MndacncyeGV5eFlnaUljck1mMFlvQms4bE5M?=
 =?utf-8?B?N2QybU5VZmVabjgxQ2pCVytJQ1ZRRWljZDYwZEV4V21uU2NpY1ZyT09PUW1x?=
 =?utf-8?B?RHRJY01zOWtHMXloVk91ZEhCQitvaEw5c0draDlHUGlvNUE0T3U3NjNrYzR4?=
 =?utf-8?B?ZHZNTWlWS09XV2FRdCsyNWVRWGJscjFIb0ExbDAyN3Y0SzhzWWFNaWRGcXpJ?=
 =?utf-8?B?c1JRN05kTnp1Yk9xaktsWStBL1RrVnh1TXBjWllTTU5nZ3hvQUVpQ2orRGsr?=
 =?utf-8?B?a0dWQ0xGcnhwaUVrbU1YMStaS3YxcEN0MjdPK05ZUEFwUDhIclo0R0ZxdEdl?=
 =?utf-8?B?dFV1WGR2ZWVwaUM0RlhzclByWExUQXB4bFVraUNwMWtydkhLUFQ2QzUzeHZH?=
 =?utf-8?B?S05KQ3ZqQWFZZ3VER1RrbURDTDlUeXRQZ0taRVp0eEppd3JpZzNpaEpsUDJn?=
 =?utf-8?B?c2h4OUxxQ3I1bzNmRGZnRi82eVNYTCs1VlpBNlpPSk5aTHdOTUIzZEppSGJN?=
 =?utf-8?B?dmRTTHNTZFdZWGFrY1dJTHp5bkNYRFVtNUorS0I1SGR0UEtZN1lBWENia2oy?=
 =?utf-8?B?dDN0MUFxZlVORExWM3RFS3c4U1BsSnRhQ1N5NVpPREp1VEwraVZNRDBBMFpk?=
 =?utf-8?B?VlJaRlQ4WkdmMm5LcEl6aGtVOTB1emZta0lBblZ1dXlpaXdaZTRqOFRmQTda?=
 =?utf-8?B?MXEwUzFVUUZwaTFnUE5oWE5zbDhycUdzaEFSanFmWUNhenV1amM2N290WEZ0?=
 =?utf-8?B?L0FrZUp3ZEpRMWRyTlNnRjUrV2JmdTlQcnNaS0tuQjk5QWpUVTJpK0pmZE5Y?=
 =?utf-8?B?SzFROFpEWFIyRE1QK0UwbGVMLzJBZExKalU3bDZqa2ZtbW9WMFNBdnNFam9Z?=
 =?utf-8?B?R3NQWlNWRXpjajlHcnBYenVLaVFOUmFQazhOQ3gra1dQK1MvT3gzNS9GaW9J?=
 =?utf-8?B?RDluNzN1WVdnMTByT3puWlM0akc2L05PUjhiMGI5MWJhTEIzb2YrUUpVUm9q?=
 =?utf-8?B?RGJZcUorL1FjK1dqZ1U3QUxHOUwyM29Pa2pXaVN2bTcrK09TbkFQanMrSHNi?=
 =?utf-8?B?cE1xQXIrWjBmZ200Z3IyRmpHbGlaenJiTm12VWMrMVZ6NFRKMHJpWCtrWWN1?=
 =?utf-8?B?YjlIZU5GU2RNMUJZMlMydDgrVlZXc211VWJtdDlNSFFpSlpJU05rMjdXY0Ev?=
 =?utf-8?B?MWVOd3hvRVpRc255NEtCczhwby9pNmUwUFZpYlhzNy9LeXVDT2dIbjZjWUdN?=
 =?utf-8?B?cjdKTHdpRHBMUld5YXNoek1uRXNCVVIrMGxhOVFFVHV0VENSMmh3bkMzTEdV?=
 =?utf-8?B?RjZ2NXc5bEhueG9LcmQ2WXNJaDJieU4yRlVrY0NMSEJpTlBlSytKbGRlc2hE?=
 =?utf-8?B?UFlTQ1o1YnBkUXEzM1pUc3A5bTVJOGsyU1JDQ3R0YzR1Z0ZQcnpsT1RvS1g4?=
 =?utf-8?B?aWdKcFZGRnBNc0diMkxlMHdOSitDb0ZHR2tlZDY0ZklGWG11RHQvWURzOHVC?=
 =?utf-8?B?ejlBYTMrNkFRRkVBNDRFUE5YTnJIZ01XRjNTK1BJSEw5d2xWeFB4Tyt3OEVn?=
 =?utf-8?B?THV5ZXdCZGhxME1PdnhEWkRqV0N3MU9XS21tWXZ2L295ajEyakdsbnlyaGxO?=
 =?utf-8?B?UjZJZHhyakNvaDFSb1hxS2hMNiszOFBUcFZYSzVpV1RqZkhuUVhrd2dFaXRP?=
 =?utf-8?B?S3piUzdEdE03U2xZcjhrRi95Z1ZSZUxDa1Q3bXZKWE45VUMxbHlmVDhoK0Fm?=
 =?utf-8?B?WE1TRE9UWklWRjkxcW5HRXRJOXorSXN2NnFxL2pYbEUxL2RoUW1WZTFHN2wz?=
 =?utf-8?B?WE9rWlZFd0FNZjNPWS8vdUZLRkNxT3BCSTlhbDF3dnJiUDhNbXpLMTR0K2I4?=
 =?utf-8?B?cGJNa2dLN09ObjNMcXpsMXh2Y20rTW04V2hmUTF0MDJGbDdyWTNrS1lOV2NK?=
 =?utf-8?B?Sm5vT2gzK2xiaEQ1UHU2ZnR5Q21oejBhUW82SzZpeDBnUU9OdjdsMVZiTHhj?=
 =?utf-8?B?a1l6OUlBa1B3SW81UGFUSVZSbzB4SUF5KzlmTHhXM21jRFpsK20vdWtVU3h4?=
 =?utf-8?B?b2tlQmwwWm1QNkdrTXphcHhxRUhzZVRQOXBRODcxZkp6YmtxNlQ0cm5KN011?=
 =?utf-8?B?ZTZ6Q0lvd1dEcjJ6OGdHd0ZmWGpVWlc4OEwwdFdTRFl1ZS9BdEJlK0g2YmJq?=
 =?utf-8?B?ZXdjQ2N5RHoxRHRERTJPT0xLdS9HdHlDbk5TM1lPWE5ZZWlPVDNzTzFmbmhD?=
 =?utf-8?Q?2h8GpmJyF9A1kBLA=3D?=
X-Exchange-RoutingPolicyChecked: EBhK3MzoSItZ9VVbo1yFyfFMWiG7lIBbygP4wZiKavPzA9oKr0jSqhFtQ7UKyzsoaPzgS/ykQ9Y6qx49ea+CdUaN3SNNacx/C/6EHXYA+pCuIcEDIcMgZmsOPikAE1s4HP+r/wbdDe1Ee2LKfkItAlHGy3xVElbjsfQyNdz/AnWb7CiHtffWwtI5MqDra8F7EsJKf4T3nWaXK+iqEPiUbhSrWdSVUvGqAYmu7XJBKMRyBYOk5gfsUiZ02n4nC8+UqR1PK58FbM1g2MMWrjGSNEzWqaTvwwWUjsrDjI5tunYSKp2NOc2+3hKza6RRkgM7915DA9AvE99d7QrEBUKrZw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 76c4b18b-4f22-4d94-8fc7-08df565a12e8
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 01:08:17.8142
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rSZsXnwVQhjS/iBdJ7bnsGtxVph+JDvIOsBDKKWpx0rfTAPn4ctLEBEtmofVPjYC8WnssNKscaKThb/N4Idr1NcE8eNCYftZFVjxlQXS0Ak=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5862
X-OriginatorOrg: intel.com



On 12/9/2026 3:13 PM, Willem de Bruijn wrote:
> Tony Nguyen wrote:
>>
>>
>> On 12/9/2026 2:18 AM, Petr Oros wrote:
>>> Hi Przemek, Tony,
>>>
>>> this series is marked Awaiting Upstream in the netdev patchwork and so
>>> is v7 of "ice: fix DFLT Rx rule handling for promisc and switchdev"
>>> [1], so neither is in the netdev queue any more.
>>>
>>> Arkadiusz reviewed v1 of this one and Alexander tested it on
>>> intel-wired-lan, and v2 only extends a kernel-doc comment. Ivan
>>> reviewed all four patches of [1].
>>>
>>> Could one of you ack them so they can go to net directly? If you are
> 
> Why do these patches target net rather than the usual Intel process
> through Tony's tree?

There were some recent changes [1] that netdev would apply Intel patches 
directly with a review tag from an Intel maintainer or, coming soon, 
select reviewers.

Thanks,
Tony

[1] 
https://lore.kernel.org/netdev/20261125124652.3843638-1-poros@redhat.com/

>>> fine with a series, please add a "pw-bot: under-review" line to the
>>> ack in its thread, I cannot move the series back myself.
>>
>> Series LGTM. Not sure that I can change it but I'll give it a shot.
>>
>> Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>
>>
>> Thanks,
>> Tony
>>
>> pw-bot: under-review

