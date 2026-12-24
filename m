Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798121891;
	b=SoVtrOheNRzin0+2ZfqYIIYDYUI/qNtCpknv3NTrYmPHFFZV9Vz/BRvChLUrTW0bzUlK
	 W6DwoMolfp7ZsqdJJhvc/cWjxV4OHB+jz8fVQCEUGzjRcAEClJf6hOJC9Jd8uVEKXzFz0
	 gw47GYICDBGSVAMcyTg5SEwrSCk8HavIM86ekeKRixtFRegDPF4NCXjjo2xAY/+v5NE9C
	 SRee5nY5mMS5Gw35piUzN2tFUHr4Vr80yiI+D88p+kZqqlFXbfDPc8qesOA0K/zvWZm8N
	 Go/W+fVAAw3twCdSeLvQYfleJwtKKuysoNpXvI8DNnCfHEmml2eejfkj/8q8qoDau2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121891;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Content-Type:Message-ID:Date:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:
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
	bh=ZqExSK1/NgFTBB6ewdsJzVFN9o6O4HqmcBvQ2vwU30M=;
	b=YL1VOiZ0aU8jOM+kQ6IVjhD2x2U8Ka5pOsWpYprHcgM/1ndNS7+trmTQfx8VnGt+QBlV
	 wwpwIlFfLxf5piIeRbvx4cfwN9MFnAbszYgV4ryJB+SRTu5RX5X/tBO66TbXx2Af2fDYn
	 KlQwq3VNKmrVfEZvDdCKiDg7PPuRrnJdtPQl4vGRKEiYq4CPFAKObZWq3J7kSvYA/GFTO
	 y2qviLALQUwJ0ul8I4UOnpOFVqsbadydip/PTH74DT7mEkVlIqslyhzjiGHgBNvmSFmon
	 Q5lXYP6E5rXGaXJ5fEt+KvvUnW87+WhA6DHaFpuqG4W154KVNf6hwINv+YjpiwuF3gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EEO7nQhR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC00606A31A;
	Thu, 24 Dec 2026 14:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EEO7nQhR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798121889; x=1829657889;
  h=message-id:date:subject:to:references:from:in-reply-to:
   mime-version;
  bh=ZqExSK1/NgFTBB6ewdsJzVFN9o6O4HqmcBvQ2vwU30M=;
  b=EEO7nQhRGUAVN/6uft9UUAQ9s9o59MEiRqXJ3vNyPbqn2x3rVwDUXa3Q
   ggvHDXyLSrGhX7/SBTK5S7X6MUk6Ty0Cls+Su+TUDwhvhCpNTO+w/Xqyf
   JIZwgvkneQrw91068Xt/MYoIveqjgjKmIswFHScVFsnkYXqavGX+ymOYs
   dQ8lmBJ5VSBNGHummlcZMwhBXxB3WgNzKc7ni5hFABbuKZ8amkk2pAHD/
   xaXkn9/9nFQ3ObCD1nQcWeC4KDVWNavX4EpjBBFCrZpqo8LzPZlWzjolp
   akZlc2WpGURXSsPauNj29DOHr9Qq87YVPyBxD/At3hkzaiyNRtvFkWKHF
   g==;
X-CSE-ConnectionGUID: 1pVkeKI/RhmoM9OCkrK0AQ==
X-CSE-MsgGUID: +H3B0xJ1Rjut1lzh3DMAfA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7202639"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208,223";a="7202639"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 05:49:13 -0800
X-CSE-ConnectionGUID: d9nolPRMRnawbqiL7UYnDg==
X-CSE-MsgGUID: npKunB1JRNSPKBVeVYPBZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208,223";a="19621629"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 05:49:13 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 05:49:12 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 05:49:12 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.2) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 05:49:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vKFXjJEli4zes9v1k9Yx1caDUJ+qEr2z8G6XjKgEz7uGmZhRonjWBVimcLHVtWf2pMjg/jUuQdvaEfGWIVoWI6G/5jRu51FDBOEFavk/99IJNTO8OPGVSzGIQDwtsY0Icz9W2dVH31Lp2dCzyBcJdi1mpQIOozy3T6ZKcdH0UmvGsDUsIEnz1Z7fWXBWL5vWNsZeWhHxG22vjBYwGHKBgZ4B8cQxWnXtoGEaHrdgxcupqqFCRVL/2j7kD+yKfHUqfRMjCH08BPtok+31KaFr6zm0E96xAtTrubW+AE257mkQ0wKOHYGSgGimKbJ/R2yu9/TAJKyEv4apZX7hwM6Rkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZqExSK1/NgFTBB6ewdsJzVFN9o6O4HqmcBvQ2vwU30M=;
 b=mYE9/NX7q0PxpiAS6D75L+q9GtzvJePFsZT2fz6NQX/v3XTPErLbsnGY3jb+Xe7tswqRzAvGvwmrtj8IkRlZ6GZzlt01gCUDNvUP6LxtGv+ywuRUzIzg+2oqHAG2vwsWizZWD6rcXrfZjG7Gy/4DvcFsHfgwKSgdJShVBh7GfjG5+knPz9SxFg+IGlVf44+cCJCrpHvB0lzzFvPkZtyIDG5L2NrxECxEV3M9s3E8YxHL1Y/AOSoh4gYcBtINxcDZ94+/V0xz5j2t0shbLf2UlDqLJALF8MKx1MO7AGZZ28v7xkEpP4RhmofSIWAFozlyvEfwkPjIjsFbHjX0Du234w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by SA2PR11MB5177.namprd11.prod.outlook.com (2603:10b6:806:11c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 13:49:03 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%6]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 13:49:02 +0000
Content-Type: multipart/mixed; boundary="------------oDkqoIIVPIztWqIU6I03huYv"
Message-ID: <867b03c6-258a-4b0a-a79d-c67f35f60876@intel.com>
Date: Thu, 24 Dec 2026 15:48:55 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] e1000e: disable K1 by default on more MTL+ systems
To: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	<intel-wired-lan@lists.osuosl.org>, Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Ye Shu <hello@shuye.dev>,
	Vitaly Lifshits <vitaly.lifshits@intel.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261119001818.513503-1-acelan.kao@canonical.com>
 <20261124022233.1234651-1-acelan.kao@canonical.com>
 <087a9cf2-bd0a-4f57-8dcf-9b0962186fe1@intel.com>
 <aweXIb8RzSVHmTwT@acelan-Precision-5480>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <aweXIb8RzSVHmTwT@acelan-Precision-5480>
X-ClientProxiedBy: TL2P290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::10) To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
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
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|SA2PR11MB5177:EE_
X-MS-Office365-Filtering-Correlation-Id: 9083d721-ea85-44a0-826c-08df61c4ab66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|261223233116899003|6049299003|1800799024|23010399003|366016|56012099006|11063799006|4143699003|6133799003|4053099003|921020|18002099003|22082099003|261021121427099003|261022113327099003|261026140227099003|261028144727099003|261022105027099003|261026121527099003|261022075727099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: U1MoQVbh78yBkFBmlQ2aPXr7+uKqY6FQjtfYsMTKfxXF6h/BysDr1xwIcMgjORLKQcQW8Bgvq1JTDQ4dIVtIgsJOLelbM9odnWFiZxtEm7T3Rzi7drdt84r4xcz68tfKI8l76z3TFzQCwj+OJAIal9BzyvGy0s1sSFacySHsEayR1kbArsxNrgcM8TfaMr8hlGEef7zi8vod5NTywgdPjSuQhYLGdMUeyvJtuZ8ww0gaOrDzmr20E+ynrPAvDyI2BO/kWoqktEJk9qRn/zlbmOQZFZ9lMb45fKwZvmCNHnOLTmK5bzfQcDEwRUxO3cMkFIQ5TMT9384Ash1tqacXAABVftEytV1y0pYkHKgiIrGKalWxSjTsDlIlmiQUaibaywploBJDyUZcc4Tybn5ierOCizDmA6XSEabR3ccMrfQSlp3DheskI+DgZqE+yXJToVuussQoj2Qmpgab9AUjcmO4iNRjI4TqXcbChn4V8ngcYftkCpVp3+Shnhy1kAEt1TZoH8OIo7CXQ3rjL8X8z8u3P+vZnAEWAPgNyfn+VdZy2lr5TqBJsEDnhanLbGVEW2HjIPRA9OPnDuDihOCSLUf5excJ/t1sUvNuekEVB1+PL5n14YejtUly7amCHQ0cOniTwzuVOX3m5sVs0rA7fneM2ubwyHpE8GF1lqnLzynUTeQSPUc1GCSazILSHDPr2FzlD3S1lJ0v05rIf2lS/g==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5630.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(261223233116899003)(6049299003)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(6133799003)(4053099003)(921020)(18002099003)(22082099003)(261021121427099003)(261022113327099003)(261026140227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?LzJLeW8vNFcyY1R0TjdKUU42aktLellyTGhsLzJyTXdrTU9VbUVvT3NpeTRH?=
 =?utf-8?B?U3pjYUpBeUxFRnEzMmpPSFRNcEhkZlplYXcvcjhJdkpFVmNSMllUM0VYb1E4?=
 =?utf-8?B?c09abzRHbmlQUkN6NDZkZUg5cWxBV0wwSlpmaVFKOUQ1cWlhQkczRVJOVVdH?=
 =?utf-8?B?N3A2TGRseFZOV0taMDRMRkRnL3VPbkRyMVVHWnVMNDVWaVIvV0hWVk96RVUr?=
 =?utf-8?B?T0JzdzF3MCtENW1DNTNlQmFsUTc3azBSY0RML3k1UURmcHRmVVoza1lVZ3c4?=
 =?utf-8?B?cHI4WWxkWDZEK2Fsa2JOTWtnQy9qVGVJK2pQME5lcnY1dDNMUHZnVU1NcE5Y?=
 =?utf-8?B?cjFvNWJvMXhNN0VmbVB1aWxZNVh3U3oyeVZpMDU2YjdHd0ZWSWhOcnRUaXpV?=
 =?utf-8?B?V0lFQktKbUxvQ2Y0WFFtMVN6dFNsWWpOcmtYeGxpNCtxbXo3eEh5WVVmQkpu?=
 =?utf-8?B?SEZ0Q1FiRlFNSHdHMUIyMC9rUXZmRFRwRWE3TFFmaW9yd3Q0UHd3cHFreUZY?=
 =?utf-8?B?cFpSYlhGRnk0eE5RZHdqbkpMUVhpUnQvMzdlMGhhUVJEVWxRU1hmN3hUZ3Fh?=
 =?utf-8?B?Q0ZHazFRSVFkOGpZaWlvekNLMnhORXNwMEVaVGIxMTNOUUhWdkJET25lT09x?=
 =?utf-8?B?TWJzU1VOREtDd1NjamJCR09tTHdDNEU4azh4UzNHR2lWRHpmSTBFYlpGdGJ0?=
 =?utf-8?B?aXRuMWQxUUJxUzdXMWNiS25NSnhKR0tXSy96T2ZzR1FId2g4bTVyM05Mc2xm?=
 =?utf-8?B?UDROemhOdSt4SHlsMWV0cVN6dkxIQzJzWFRiRzZTeXZKdE5DdFA4RWtFRXNi?=
 =?utf-8?B?bW81UEI2RXd5dnNyYWVQNFdlSi95ckFORXUvTEZaZTVNSTdNOENZbjE5T0xm?=
 =?utf-8?B?akpkUTRwejlabmlMNUdDejVzNDhwTlArM0U5ZHRGUU0xUEF3RW5vendnVGVL?=
 =?utf-8?B?ajY5U1hiV050ZGFWOXhXRllOWGEycWxlWkFWb0N6dEpaVkNOUjhkRlZySlBV?=
 =?utf-8?B?T2tNUEV2aTdXMjdKWHQ5SGk4WkdvTWZJczVvSmhxbzg4S1JFV29JdHdMakc3?=
 =?utf-8?B?YkQxcFFCYnJQQlBEV3VQK2hkaDNTMVR1YTlNcTdWM0p0Y3BraEplcUhXNVJ0?=
 =?utf-8?B?cU9JNVUyM0JGa0YzZENCb0lqQmdwNU9PSTlYRDB5R3A4NXM0bFBOQzRLc1dy?=
 =?utf-8?B?MDVRQlloVVRyKzVNV0JIWDc5c2lseDVBUzFrTlZObUZVWHVVaTVVaW92aEV1?=
 =?utf-8?B?UDkvREZIUzlwKzNheCs4QVVPcEViajZmSmpnOEd1VHE2Y0ZUVXFDZ3FZYitR?=
 =?utf-8?B?WVVLbE9qZDMyKzdoVFNUdWZQOWVyUVhRNnhzSkM5bUNxaGNqaWlIbVV5bFZi?=
 =?utf-8?B?VytGQjloU0J3cWRtWUdCbEVwUUZMR081WkZyUXpoeFBjYlUwVGhlVHRDWFZH?=
 =?utf-8?B?a3ZtVFFONUR5NTR3US9BNlRST1MwNGZ4RStRVERsODZpa2JQeEErbWJya0lD?=
 =?utf-8?B?VUt6eXdMV0o0L0tUbXE1V2pML0JWWjFJVnQxMUtkRTFoZHZJd1dzYUNWbjBE?=
 =?utf-8?B?NXE1b2xBWlMwQTlOVkF3eThWOHRBbDFQZUxVWG1UYTZXbm9yQWxSenBDaHVZ?=
 =?utf-8?B?ckxpN0FHMVUvS1FrSDdMSTlMQnVua29zUUR1VnNweFppbTNzZmJSM01od3gz?=
 =?utf-8?B?WVNid1ArUmRIRVZDVGFObmhUQkZXZUg3ZW5DUFlyQWdDQlgrZFdXQUx4S1Jq?=
 =?utf-8?B?eHVENXpzd1B3SjJTVmw3OU05amFwdlVNZk5sNEdxZ3d0bjNEYVhFcUpnRDhy?=
 =?utf-8?B?MVRWNHpGVW5zNytDRnRORWpaSkpFNG1naWFaOEFiTTBtSXdZVFV0bzJCdDRZ?=
 =?utf-8?B?ZEFZT0NvNndvVk13bHZxamFLaWtQbGlndFNHOFcvbHN4UThwcnJwRHU2OE44?=
 =?utf-8?B?bzZydlU0L0pUNlY3anVtaTZsZG5RS1c0WU1sWHFJYnUyUTM3QUE4YzZWVVBV?=
 =?utf-8?B?eTBlSmJzWkk0eXRkTXY3QysrMXkxUWNTRXJnNEl0UEdySFgrc0lpSVZkVTI5?=
 =?utf-8?B?K2pHVUdmQjRaWW8zaVh1TmF3ZDlHVGx3NnZVS200V2dFYjBqRjZkdTBpNjFr?=
 =?utf-8?B?LzE4MWl2L1c1TmkwREFrZXRYa0RYc3FVMmxHVHpDS1hLd0ZrRkg0Z1pCVldp?=
 =?utf-8?B?Z0YzTXJNK242T2Z3SWRhNVBIQ2RJbVhwWUhES051TUIzQmJybStRR2tKdnEy?=
 =?utf-8?B?UWtmVFA2U0gyaG5Wb0kzUVdXQWQ5bHZzOUt1RlIvYVE3UnBOdDl4MHNKa1A3?=
 =?utf-8?B?MHdXYzlSZDFGZXFhREZxa1ZYMDVNalFRRDhjMUxSNUtJREUrbGR4UT09?=
X-Exchange-RoutingPolicyChecked: m2lUDKXIO0khTomarkmLJsWRDiDjX8IC7aK+NVwgXwI1CeYhqIND0ke3lydQf88jrEXRAuhkklY9cch8Z6nGNhM2r93oscQ2XHt+N1fvew4qw/v9tvwLXv8oIIjkrBnrASMQ9qYN9qE6b1HEUJclvP2MadY3MmRoMDvHqi7PgXyqZVOIvMzlEkYwP9qj4wWUHySCjckREVF/LMZaufta1u7J2khTery3zoo9xthwn5lkpkc+mEXqGkmMg+N3t+eCHE0IWqfzQQaOy/mdoD1TBKO9dljfV+3WZDc8YWmbb2bwuFv2HASxscWBgon8wQ9Mr9fu0mDRxn5Qs/uX/VAm1Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9083d721-ea85-44a0-826c-08df61c4ab66
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 13:49:02.8561
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bLC8iyzV4Auzzh4I8aKMQkL01VhSf/2yPh2EvwdzwsM8vGBEuu8j5vbESxkKihqv0IjAi/gSamfiBdmCwkG5VA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5177
X-OriginatorOrg: intel.com

--------------oDkqoIIVPIztWqIU6I03huYv
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 26/11/2026 4:26, Chia-Lin Kao (AceLan) wrote:
> On Wed, Nov 25, 2026 at 09:42:20AM +0200, Ruinskiy, Dima wrote:
>> On 24/11/2026 4:22, Chia-Lin Kao (AceLan) wrote:
>>> Like the Dell Pro 5 Micro P5M1260 added by the previous patch, other
>>> systems with an I219 on MTL or later no longer enter S0ix during
>>> s2idle since commit 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake").
>>> Every suspend ends with:
>>>
>>>     intel_pmc_core INT33A1:00: CPU did not enter SLP_S0!!! (S0ix cnt=0)
>>>
>>> Each unit ran 3 s2idle cycles on kernel 7.0 with the default K1
>>> setting and, if all of them failed to reach SLP_S0, 3 more with
>>> disable-k1 on. On the following systems the default cycles never
>>> reached SLP_S0 and the disable-k1 cycles all did:
>>>
>>>     Dell Pro 14 PC14250                       [8086:550a, 57a0]
>>>     Dell Pro 3 14 P314260                     [8086:57b3]
>>>     Dell Pro 3 16 P316260                     [8086:57b3]
>>>     Dell Pro 5 14 P514260                     [8086:57b3]
>>>     Dell Pro 5 16 P516260                     [8086:57b3]
>>>     Dell Pro Max 14 MC14250                   [8086:57a0]
>>>     Dell Pro Max 16 MC16250                   [8086:550a]
>>>     Dell Pro Precision 5 14 PW514261          [8086:57b3]
>>>     Dell Pro Precision 5 14S PW514260         [8086:57b3]
>>>     Dell Pro Precision 5 16S PW516260         [8086:57b3]
>>>     Dell Pro Rugged 10 Tablet RA00260         [8086:550e]
>>>     HP ZBook 8 G1i (14/16 inch)               [8086:57a0, 57a1]
>>>     HP EliteBook 6 G1i (13.3/14 inch)         [8086:57a0]
>>>     HP EliteDesk 8 Mini G2i                   [8086:57b3]
>>>
>> Hi AceLan,
>> Thank you for this investigation.
>>
>> With a list of systems this long, covering multiple generations, this
>> suggests a fundamental problem somewhere, probably not what this quirk is
>> intended to solve.
>>
>> Furthemore, as I said, I am not aware of the mechanism by which enabling K1
>> can prevent SLP_S0, and the GBE_D3_STS as a blocker seems particularly
>> strange.
>>
>> I have asked our internal validation team to investigate this, at priority.
>> First I want to understand if this is limited to Dell/HP systems, and if so
>> - why.
> We have Dell and HP machines in the lab, so only systems from these
> two brands have been verified.

Hi AceLan,

We have managed to reproduce a similar issue in our lab, and also 
received some internal reports on Nova Lake systems.

Our debug root-caused it to a handshake/synchronization issue between 
e1000e and CSME on I219-LM. There are 1 or 2 bits that the driver 
currently sets unconditionally, even though CSME should set them too 
when it power-gates. This has not caused problems before, but I suspect 
some recent change in another place (timing?) now exposed the problem - 
the driver initiates an "early" power gate, and this somehow desyncs 
with CSME and causes it to not complete the full power-gate flow. As a 
result, the GbE blocks SLP_S0.

I am attaching two proposed patches that move that part of the 
configuration from unconditional to non-ME systems only. One of them 
touches one bit, the other both bits.

Could you test these patches on your systems and let me know whether 
they resolve the SLP_S0 issue, with K1 still enabled?

Please cover both cable connected and cable disconnected scenarios, as 
in our tests, the behavior may vary.

> 
> We also have few Lenovo workstation/server here, but it looks like
> they are not affected.
Could you compare the CSME FW versions on affected vs unaffected setups? 
This is just one component, but it may help us narrow down why it 
suddenly started happening.

Thanks!
--Dima

--------------oDkqoIIVPIztWqIU6I03huYv
Content-Type: text/plain; charset=UTF-8; name="e1000e-s0ix-k1off-mpg.patch"
Content-Disposition: attachment; filename="e1000e-s0ix-k1off-mpg.patch"
Content-Transfer-Encoding: base64

RnJvbSA5YjU0MmQ5ZDYxYTg1YTMzOTJmZDFmOWYxY2I3NzEyZDFiMzkxMGM2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBEaW1hIFJ1aW5za2l5IDxkaW1hLnJ1aW5za2l5QGludGVsLmNv
bT4KRGF0ZTogVGh1LCAyNCBEZWMgMjAyNiAxNDo1NDowNyArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
aXdsLW5ldF0gZTEwMDBlOiBGaXggU0xQX1MwIG9uIHNvbWUgTUUtZW5hYmxlZCBQYW50aGVyIExh
a2UgLwogTm92YSBMYWtlIHBsYXRmb3JtcwoKT24gc29tZSBNRS1lbmFibGVkIFBhbnRoZXIgTGFr
ZSAvIE5vdmEgTGFrZSBwbGF0Zm9ybXMsIHRoZSBDUFUgY291bGQgbm90CmVudGVyIFNMUF9TMCBk
dXJpbmcgc3VzcGVuZCwgYmVjYXVzZSBHYkUgd2FzIG5vdCBwb3dlci1nYXRlZC4gVGhpcyB3YXMK
cm9vdCBjYXVzZWQgdG8gdGhlIGUxMDAwZSBkcml2ZXIgZW5hYmxpbmcgcG93ZXIgZ2F0aW5nIGZl
YXR1cmVzIHdpdGhvdXQKaGFuZHNoYWtlIHdpdGggTUUuIE1vdmUgTVBHIG9uIGFueSBsaW5rIGFu
ZCBLMS1vZmYgdG8gbm9uLU1FIGZsb3cgb25seS4KClNpZ25lZC1vZmYtYnk6IERpbWEgUnVpbnNr
aXkgPGRpbWEucnVpbnNraXlAaW50ZWwuY29tPgotLS0KIGRyaXZlcnMvbmV0L2V0aGVybmV0L2lu
dGVsL2UxMDAwZS9uZXRkZXYuYyB8IDIwICsrKysrKysrKystLS0tLS0tLS0tCiAxIGZpbGUgY2hh
bmdlZCwgMTAgaW5zZXJ0aW9ucygrKSwgMTAgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJp
dmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvZTEwMDBlL25ldGRldi5jIGIvZHJpdmVycy9uZXQvZXRo
ZXJuZXQvaW50ZWwvZTEwMDBlL25ldGRldi5jCmluZGV4IDdhZjkzMWQ0MzBjYy4uNzkzNjdiOTM0
NWY3IDEwMDY0NAotLS0gYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9lMTAwMGUvbmV0ZGV2
LmMKKysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvZTEwMDBlL25ldGRldi5jCkBAIC02
NDUzLDYgKzY0NTMsMTYgQEAgc3RhdGljIHZvaWQgZTEwMDBlX3MwaXhfZW50cnlfZmxvdyhzdHJ1
Y3QgZTEwMDBfYWRhcHRlciAqYWRhcHRlcikKIAkJbWFjX2RhdGEgPSBlcjMyKENUUkxfRVhUKTsK
IAkJbWFjX2RhdGEgfD0gRTEwMDBfQ1RSTF9FWFRfRE1BX0RZTl9DTEtfRU47CiAJCWV3MzIoQ1RS
TF9FWFQsIG1hY19kYXRhKTsKKworCQkvKiBFbmFibGUgSzEgb2ZmIHRvIGVuYWJsZSBtUEhZIFBv
d2VyIEdhdGluZyAqLworCQltYWNfZGF0YSA9IGVyMzIoRkVYVE5WTTYpOworCQltYWNfZGF0YSB8
PSBCSVQoMzEpOworCQlldzMyKEZFWFROVk02LCBtYWNfZGF0YSk7CisKKwkJLyogRW5hYmxlIG1Q
SFkgcG93ZXIgZ2F0aW5nIGZvciBhbnkgbGluayBhbmQgc3BlZWQgKi8KKwkJbWFjX2RhdGEgPSBl
cjMyKEZFWFROVk04KTsKKwkJbWFjX2RhdGEgfD0gQklUKDkpOworCQlldzMyKEZFWFROVk04LCBt
YWNfZGF0YSk7CiAJfQogCiAJLyogRW5hYmxlIHRoZSBEeW5hbWljIFBvd2VyIEdhdGluZyBpbiB0
aGUgTUFDICovCkBAIC02NDcwLDE2ICs2NDgwLDYgQEAgc3RhdGljIHZvaWQgZTEwMDBlX3MwaXhf
ZW50cnlfZmxvdyhzdHJ1Y3QgZTEwMDBfYWRhcHRlciAqYWRhcHRlcikKIAltYWNfZGF0YSAmPSB+
QklUKDI4KTsKIAlldzMyKEZFWFROVk05LCBtYWNfZGF0YSk7CiAKLQkvKiBFbmFibGUgSzEgb2Zm
IHRvIGVuYWJsZSBtUEhZIFBvd2VyIEdhdGluZyAqLwotCW1hY19kYXRhID0gZXIzMihGRVhUTlZN
Nik7Ci0JbWFjX2RhdGEgfD0gQklUKDMxKTsKLQlldzMyKEZFWFROVk02LCBtYWNfZGF0YSk7Ci0K
LQkvKiBFbmFibGUgbVBIWSBwb3dlciBnYXRpbmcgZm9yIGFueSBsaW5rIGFuZCBzcGVlZCAqLwot
CW1hY19kYXRhID0gZXIzMihGRVhUTlZNOCk7Ci0JbWFjX2RhdGEgfD0gQklUKDkpOwotCWV3MzIo
RkVYVE5WTTgsIG1hY19kYXRhKTsKLQogCS8qIE5vIE1BQyBEUEcgZ2F0aW5nIFNMUF9TMCBpbiBt
b2Rlcm4gc3RhbmRieQogCSAqIFN3aXRjaCB0aGUgbG9naWMgb2YgdGhlIGxhbnBoeXBjIHRvIHVz
ZSBQTUMgY291bnRlcgogCSAqLwotLSAKMi40NC4wCgo=

--------------oDkqoIIVPIztWqIU6I03huYv
Content-Type: text/plain; charset=UTF-8; name="e1000e-s0ix-mpg.patch"
Content-Disposition: attachment; filename="e1000e-s0ix-mpg.patch"
Content-Transfer-Encoding: base64

RnJvbSBiNGEwNWVhYjVkNDI0ZmZjZDJmZTg2NjMyNDkyZWY5MGM5ZjUxZDA2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBEaW1hIFJ1aW5za2l5IDxkaW1hLnJ1aW5za2l5QGludGVsLmNv
bT4KRGF0ZTogVGh1LCAyNCBEZWMgMjAyNiAxNDo1NDoxOCArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
aXdsLW5ldF0gZTEwMDBlOiBGaXggU0xQX1MwIG9uIHNvbWUgTUUtZW5hYmxlZCBQYW50aGVyIExh
a2UgLwogTm92YSBMYWtlIHBsYXRmb3JtcwoKT24gc29tZSBNRS1lbmFibGVkIFBhbnRoZXIgTGFr
ZSAvIE5vdmEgTGFrZSBwbGF0Zm9ybXMsIHRoZSBDUFUgY291bGQgbm90CmVudGVyIFNMUF9TMCBk
dXJpbmcgc3VzcGVuZCwgYmVjYXVzZSBHYkUgd2FzIG5vdCBwb3dlci1nYXRlZC4gVGhpcyB3YXMK
cm9vdCBjYXVzZWQgdG8gdGhlIGUxMDAwZSBkcml2ZXIgZW5hYmxpbmcgcG93ZXIgZ2F0aW5nIGZl
YXR1cmVzIHdpdGhvdXQKaGFuZHNoYWtlIHdpdGggTUUuIE1vdmUgTVBHIG9uIGFueSBsaW5rIHRv
IG5vbi1NRSBmbG93IG9ubHkuCgpTaWduZWQtb2ZmLWJ5OiBEaW1hIFJ1aW5za2l5IDxkaW1hLnJ1
aW5za2l5QGludGVsLmNvbT4KLS0tCiBkcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9lMTAwMGUv
bmV0ZGV2LmMgfCAxMCArKysrKy0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCsp
LCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVs
L2UxMDAwZS9uZXRkZXYuYyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2UxMDAwZS9uZXRk
ZXYuYwppbmRleCA3YWY5MzFkNDMwY2MuLmM4NGNkODUzNGQ2YSAxMDA2NDQKLS0tIGEvZHJpdmVy
cy9uZXQvZXRoZXJuZXQvaW50ZWwvZTEwMDBlL25ldGRldi5jCisrKyBiL2RyaXZlcnMvbmV0L2V0
aGVybmV0L2ludGVsL2UxMDAwZS9uZXRkZXYuYwpAQCAtNjQ1Myw2ICs2NDUzLDExIEBAIHN0YXRp
YyB2b2lkIGUxMDAwZV9zMGl4X2VudHJ5X2Zsb3coc3RydWN0IGUxMDAwX2FkYXB0ZXIgKmFkYXB0
ZXIpCiAJCW1hY19kYXRhID0gZXIzMihDVFJMX0VYVCk7CiAJCW1hY19kYXRhIHw9IEUxMDAwX0NU
UkxfRVhUX0RNQV9EWU5fQ0xLX0VOOwogCQlldzMyKENUUkxfRVhULCBtYWNfZGF0YSk7CisKKwkJ
LyogRW5hYmxlIG1QSFkgcG93ZXIgZ2F0aW5nIGZvciBhbnkgbGluayBhbmQgc3BlZWQgKi8KKwkJ
bWFjX2RhdGEgPSBlcjMyKEZFWFROVk04KTsKKwkJbWFjX2RhdGEgfD0gQklUKDkpOworCQlldzMy
KEZFWFROVk04LCBtYWNfZGF0YSk7CiAJfQogCiAJLyogRW5hYmxlIHRoZSBEeW5hbWljIFBvd2Vy
IEdhdGluZyBpbiB0aGUgTUFDICovCkBAIC02NDc1LDExICs2NDgwLDYgQEAgc3RhdGljIHZvaWQg
ZTEwMDBlX3MwaXhfZW50cnlfZmxvdyhzdHJ1Y3QgZTEwMDBfYWRhcHRlciAqYWRhcHRlcikKIAlt
YWNfZGF0YSB8PSBCSVQoMzEpOwogCWV3MzIoRkVYVE5WTTYsIG1hY19kYXRhKTsKIAotCS8qIEVu
YWJsZSBtUEhZIHBvd2VyIGdhdGluZyBmb3IgYW55IGxpbmsgYW5kIHNwZWVkICovCi0JbWFjX2Rh
dGEgPSBlcjMyKEZFWFROVk04KTsKLQltYWNfZGF0YSB8PSBCSVQoOSk7Ci0JZXczMihGRVhUTlZN
OCwgbWFjX2RhdGEpOwotCiAJLyogTm8gTUFDIERQRyBnYXRpbmcgU0xQX1MwIGluIG1vZGVybiBz
dGFuZGJ5CiAJICogU3dpdGNoIHRoZSBsb2dpYyBvZiB0aGUgbGFucGh5cGMgdG8gdXNlIFBNQyBj
b3VudGVyCiAJICovCi0tIAoyLjQ0LjAKCg==

--------------oDkqoIIVPIztWqIU6I03huYv--
