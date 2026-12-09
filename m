Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778555;
	b=mz0fJY1L2AsFK8DvLj38uLEbatsnVoMQUpX5KgYqJ2bv3RlJyK1odt/v+Q03vIBNQffz
	 slms1Eub49TsGAwWzJ9KiKnYrvXljq8eo3mBVHcUT8pQRrrYc/AHcrDaYDK1hjSYiP+y9
	 b97PEiu4H2/YigjOb9IfnNmbWVRSkXwEnGvpy+s2kzboU8wslxe31nbnok5+A7IjMSaOD
	 XudOyHxOH5UsgKSEK4QE1XQiMo9wghD6eGGFf8oxbJjb1HH5VeZyAnTBpNheqUhg1KMA0
	 6VnCgPAy1ME5OYtqYmq/d65bdsDiXuWo4v83KjDj6XmMc1Y9HzTqpnGcuKmJECWsKGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778555;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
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
	bh=FUlrcw5tkKxEu0MfXaL+GmEmYv0uOZQLAFHavQMVT0Q=;
	b=kzz/g24ckkIGg8QeTnIpjb8sGf7feh1OZzMF9jVC0udKI0Vk6dtgW9C87qFLMJrRzfKR
	 zFk6z6Usa2cFYTQ6A3nsk1cxv6/nPHP0Kxe56HgwuBnD9ZQh4/dCraiXysoSsZDJ6/HsK
	 lhJ3yJPC+NSnBWoyAGxG/XHK3EcGAzQWnb50XcKPpkLAX5uvMTu5Ndv/w38Q8Lm889a1/
	 SKU6O14sJ0sXgk8daWEqQuwXWIB8qdSFwjE4j66GCYyCP2mZGWL0lCdrrqMk5ORrmlFGN
	 llVOxcibvDvS/sayvqW4IEKNtJTnX3M5aMZ+4mJT1rBHBqcea9kkA6g4ol+jKQUSU4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fn44w2Ku;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1864A606A32D;
	Wed,  9 Dec 2026 01:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1864A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fn44w2Ku
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796778558; x=1828314558;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=FUlrcw5tkKxEu0MfXaL+GmEmYv0uOZQLAFHavQMVT0Q=;
  b=fn44w2KuwXdxFlinRz/31yGr2kLhWFGrVAL/BjZjygeA9wNoEXm8LBAv
   SyteDuUygI3fL14R5qZT+zIq2dUVVYTF6A8yBtVfnmTbxKH4eC0yXFWvn
   w6ietjuAmmrmGzuiH7Zlfy1zVuHkwvShjNiicviLk4IpTmJr3kHEEibLc
   km9IulXk4qo1x+amZ+FxLDp3w+8HUgHOFQuHBxsYdwrBTn47oJjM9Fy+w
   kbj6vn2CRGq8sy2+OutajMOJ46wvFU/e6WfTCDDFb+D6CSnyZo8ZXBYMd
   3DLp8qDbJJ6KCmaWhRwEb+ynpRokI3oNOMYgHUUOT5lu1fNgKKwbgNhoE
   w==;
X-CSE-ConnectionGUID: 3ZA7bTiFS3GAoDllwfkxUA==
X-CSE-MsgGUID: 7mXZlORaSzKVePsgaxRtaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5747022"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5747022"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 17:09:17 -0800
X-CSE-ConnectionGUID: bgsjCgDPSAm0BOl2ObvaOg==
X-CSE-MsgGUID: PJOOyIiuSnmEY/XBOeDbXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17098372"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 17:09:14 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 17:09:13 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 17:09:13 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.11)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 17:09:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XyP4lvgJ4K7DyGX/QM8deWdtthzfhAE9FWoeZsH+KQoPRLDccxA0C7ulRRDk7JvY0E3Gm2rv4yTYbOZ8VMpeK/UNvYtMpwSOSfMMUijXaV52SRGCdT7LbCLCGxqiIDbWKZH2qMkbP6IjRXeqBG4hPRNsLC3T2VYg1QIS7UCKyGVYcGBmqDRVAFaAA1rMP7i1kyWdENBzfiLytLRqBNSM2Y8ywwsUwX214QC/Xg8JG4p8eZGNUam+aQ1qItq5RMdkmkGRhc3k3WRQkycf2oR0MzecmBrTOEC0BXinUkWnDIYiyu0gPnGP4wXU1ppyk4wfFx2ivPFzlKcnpCF0YxRrKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FUlrcw5tkKxEu0MfXaL+GmEmYv0uOZQLAFHavQMVT0Q=;
 b=wkg/O9KXRabrDI2dbAoe3tXrmpOhUpqbFb26MWMDwgjxzKMMaswfFDYVjS8mHqUwNLBUEsYcR3ydwmQR0Zb6xUyMi5+GFQ4sd+9X7qxEkXXLvffhHQmzWxnHiOEY/Y6K/jkGCZlYYoy6Vtl7djUm9cN/J275Zubwv7oxcPq7emO3LUYd7dWClxxUHEsJf3RPvmxk39vXLKtb08S08ug4hbkmt+OXU3umt5omaHZgQk9PeGngKannG/gWc1B9RTqEzmyTTRnvHPczuSPcQELPi8+xOSoWOWjPmEqiwWknkg2XKEpb0PEoDLf3bE929dYg6znzrdY6W6IBBwV9tZF2fQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by DS7PR11MB6063.namprd11.prod.outlook.com (2603:10b6:8:76::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 01:09:07 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 01:09:07 +0000
Message-ID: <7bdbc60d-2824-4ab2-9ef0-91e6d71cc4ca@intel.com>
Date: Tue, 8 Dec 2026 17:09:04 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 5/8] fs/resctrl: Stop the limbo handler while resctrl
 is unmounted
To: Jinjie Ruan <ruanjinjie@huawei.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>, <bp@alien8.de>,
	<tan.shaopeng@fujitsu.com>, <gshan@redhat.com>, <jic23@kernel.org>,
	<fenghuay@nvidia.com>, <will@kernel.org>, <zengheng4@huawei.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <20261208120853.4042454-1-ruanjinjie@huawei.com>
 <20261208120853.4042454-6-ruanjinjie@huawei.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <20261208120853.4042454-6-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0060.namprd03.prod.outlook.com
 (2603:10b6:303:8e::35) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|DS7PR11MB6063:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c34ad75-cd4b-4388-feca-08df55910658
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|11063799006|4143699003|5023799004|261009221727099003|261009221227099003|261009223327099003|261009223027099003|261009220027099003|261021123027099003|261021121427099003|3023799007|18002099003|921020|22082099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: j5cN9GvnF5cFjYzkEHAqR2foQ3TTSlVY+nlA//BJ69eVk2yvQ22qNKsuFMiICnY2QYp8zsS7PDtAd3yyWRqtHUJDzA9qkfssaswyefrxt+UcR3jEf/cQaCQPoLuKydtOUsnu41lDI9jUQE9WNGp2WuukcttYQt8ucPGuIj1lGJVeOBSs8EbLlA/MIubJn46Mm2anBLLwskg9nm4U+GWcFMUKgjuoSgRYC6DUfgCmEwSvfLFcKc06l+UmwG7m51+I3E45IuHrctGRpYoVHqwZQ9LxYMG7AgYjzc2V0FM/W7/X9jUvbnzFuYIozba6welN7kCOlbvN14qJJzNZ1gcTw+wQ8JGjfNqr7J5FL2aTuHKzDpD+4s+NDZ5NmRguDqmJJjdtX4Wvr4ZevgXibvJD5kOZ59IS2VMYC+amFgp8e0jRz0TxSw+oERPXvOfbDzP4SeNZB3/SRI4sZlw3neO3+SIYSOsnmYgVBxCpGRcyf/Uo9kSj+uGo0C5FUEtykchMY0wmBQ6qotKYqH5a9w5X9AEsZu8zWCM/IO4x/k6I9NL1D+IJj4R06AlWVDK1x+Sd1zSREogX+5ZDABLj6O/1sObdUGtq5ICXnALq9LV/V4kl7V59o9QCa/IK0unTPy1uXScSoFli7R4l5VChFw5VYnIDl2HyRLEW71mQU43VjLs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(11063799006)(4143699003)(5023799004)(261009221727099003)(261009221227099003)(261009223327099003)(261009223027099003)(261009220027099003)(261021123027099003)(261021121427099003)(3023799007)(18002099003)(921020)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QWI0bnhhbmpBUGd6c01Xd3NNblhrcHpPelY0WWRsRUFGVTRKeWdDSTdBdnBj?=
 =?utf-8?B?ZG1HRDRhakQ0OE5IRThMTlNXMG9YT2JPVHkyKzA0cTcyNHhXQXI0eXpDbEpU?=
 =?utf-8?B?UUVCaDEwUEM1RHdMVWNRQjJSdHVycjhRdmdlbHpQMkhNc2dEZUw1ZkdQMXd5?=
 =?utf-8?B?VDJzMzRNRUxQVTJGcFJscTNINlJBVHp6djJTR1dBa1diejh0djZFZU1KcXl1?=
 =?utf-8?B?a1RjSlJVUWdneTBLN0tETWI1cCtXSVVaS0RaN0FTM2RkZktiSklKd2tRUG42?=
 =?utf-8?B?Ym52bWxDd1R2TURkaWdlSGl0a2NZamNTeEY0eEE2ZVI1RW5PN0hQYWxuK1ZZ?=
 =?utf-8?B?TER4cXl0ZlZNL3BkT3Vqb0VQMmZGVWpvczZkcWJDV0ZDcXVySzdUZDVvR0ZZ?=
 =?utf-8?B?Mzh5THltNnNYV3kyYlNBeDQzT2tHckx4UWx4M0NmeThTajhRSnBoT0R2c3dN?=
 =?utf-8?B?VlB1THpFMFUvQVU1TFNCZU93OWRhTW5sRUFYenVlOFNzOUZpcE9ZeWlINE1X?=
 =?utf-8?B?RTk1OVlRbHdwVitmNVZGZUx3TWVpdTlKZURON0xiZGZzbE9UUnc0RkhsbDdx?=
 =?utf-8?B?RTFXazFRbVdWNnF0aUdKWlpQQ09TbHY0TDBiSzFlWVNhanFLRFhJYW1oM1o1?=
 =?utf-8?B?UTJPVXI3LzYxdlZBaVVKWDF6Zlc1NmkzQ21LamgzYjdaMk1LcFVIZVBNTkFm?=
 =?utf-8?B?VzE0bnNWb1kyUGR2ekUwaVVvbUdkc2hjN0dpQXV3RTN2MlV4K0lnUUZ2Umxa?=
 =?utf-8?B?QklGdE1sRmZ1eFg4MjRGbEV5N3NlYU0vNTJreFd3a3J3ZUthVTVIalhUY0Z6?=
 =?utf-8?B?Mm1XcGNkclBzN2tQQUFzWlNwN2ZhNzdZb2lOcms2Tmg2cVJSSmJoOXBLS2Rx?=
 =?utf-8?B?L3JJUXRXb0p1QVE2bVNIWlJ5bTZvYUJwRlpUODdYTGlJSGJXQms3MVc0NlYr?=
 =?utf-8?B?Rk5CMWhwOHhPUnRqS3pIdXREZW14SDlQRkJGZFhuVVR0dkkrS2ZWRWcyS0ly?=
 =?utf-8?B?WUlwMGFmWS8rNUptbXQrT2JQOW42NnNCMkhPbTVUS1hEUG55Y3lJdnZrV0R2?=
 =?utf-8?B?YXNKeHE5b1dvb29sTDlhaXRkc3B3M3ZJLzA5L3BiSWZDQ0xGRTR4b2NaSWdW?=
 =?utf-8?B?VHhRK1Z0VmxHeU5GSlNOQ0lmeGJGSmZSTkRoT09UN015Y0RHeUc4WG5mRmRP?=
 =?utf-8?B?OGdsKzF4MEdFVVRMSzNCOTFRWWlXeXdkK0Q1NG5rVWFCQ3hNQVJaMnFQRFRp?=
 =?utf-8?B?YTdxSno0aFdJQ0JXeDYxUTF1bGpwaG1XcGkvNHNieTAvSUVMQm1nMzRoeTdj?=
 =?utf-8?B?dTZzbWx2bjBFSmJCelhzYjhTdThPbUJTb3pIV2o1V2xnRWpiZHowNURrNVBT?=
 =?utf-8?B?clhyVld5U0RVbkMvLzNMY2JsUGtYT3FYVU9kQzBQR2cxUVNmQU1DQVloU3li?=
 =?utf-8?B?N1F6V2lHUjF4Nk16dlB6bGdYQVRUd3VCL05URXQ3TDRGZ2pCdFdhYzNVZHls?=
 =?utf-8?B?amlGbWJGQzJ2aHliN1MwUllPYXpzYm95NkVOeE5DNDRaNmVFL3Q0cWpzK091?=
 =?utf-8?B?Wnk4Mm94a2xQUjZLNmN3Wi9ESXFkRnlUa3hldEwxYlo5cHZybitHTFd1ekc1?=
 =?utf-8?B?RHlVYlNVZnBONnpRVDFNUlZ2UU5VWllvOExsL3E0Zm5uZGlKUFU3aVFNdTNz?=
 =?utf-8?B?UnJLL212cStEUkFRTWEvQld3SVFuc05pekFYWEhKRCtKaGR0SkEvMmRhUUkx?=
 =?utf-8?B?WS9SMHNTdHNENFVVNDM1UmE1VmtzanZxYXVOMmpvZXh4NnlLdmcwVWtKVVZL?=
 =?utf-8?B?UmxWNFQ1Tk01RXkydFh6bnpKNnZUSXpOc0dNakFQWmpSNG9HTmlscVd1bTFG?=
 =?utf-8?B?N0l2blJ5Nm9hcGJjYUdtcWdOYmRGVlRLS2FoRmxCb2VtSmhpZkRQK0IxOE5j?=
 =?utf-8?B?Q0wrbGpxWFdEelFiNGlJZnlLeHgrYmNFb29zaVJTeFpTdXZGWW13bVg5Vk5s?=
 =?utf-8?B?Mi9ma0VxWExRNTlVQnYyQWxNSXNhMkFvUmJnSzlmRkdvSEZDd29HNG10VzZ1?=
 =?utf-8?B?eHBBd25pYVcxU1lFeGdMYnE1SUxudElheFVYN3J0T2d2STNNcWVpVk9wUDdD?=
 =?utf-8?B?U1BIMEV5OVN4SHQwL0lqMEJUMzNWdHdsTjVLdWlUU2lKUUh6MzdJTFlDWStE?=
 =?utf-8?B?Q3NrSHFDSEtrNmxENFhpZmRyNHpROTJOV0pSUHdCMGx2Nm43bUVza29hbU9i?=
 =?utf-8?B?Nzl5eDgzelk3dmxqUENlc1Rwd3NzdUxkWG5CWlp3ZndMbGlxNzgwM0ZEYzVX?=
 =?utf-8?B?WVcwNmtXa0cvOXlHMEY5S2twejdNQUN1by9sS01RTEZJc2doN2Naa3NEWmJm?=
 =?utf-8?Q?ft1SWZIeAi7j+TWY=3D?=
X-Exchange-RoutingPolicyChecked: CCDitCi6JjZvYhEco+2GucGTPI6iP7bbb6Cvx3nR/OFDM4yP3r26VoaCZqKn1Zbm570zuMDhvFs1AudUXMjbP5XnkGjVyJgnP/Dx/tgLP9/N+rKGdEXa99X/S/8vtoHfXaG6tvb7eALcSpbD7R4E2sRkUY2iMsvYjqzV24XnGMiGKpbHIv/IhAwHGzNKoPnMVMPmVR5Ca0EnYbEywrXV9ryUXONQ6StqB/cAbVQhn7qUj/2ISGkfZE8A8T7qH5bLFxNHHR1LTTZ9EDzB337VuNbejg9veQMV/WkfTav++iuUwFGxLQk0Y4K2Tu8b3U8rAhIOrKPqOajhVjbKHutdvA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c34ad75-cd4b-4388-feca-08df55910658
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 01:09:07.6956
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kE6cPU/MMbhYmWy+3Dy5Lf+ieDn8Y90SrbE231RSyY3jtuCVQMpsr6d1AaIJC1/P+qLaYDvVjcYAQhlaztFJHxsrW2gXRs6eOnPHptZEJLQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6063
X-OriginatorOrg: intel.com

Hi Jinjie,

The issue reported by sashiko looks real to me:
	https://sashiko.dev/#/message/20261208120853.4042454-6-ruanjinjie%40huawei.com

On 12/8/26 4:08 AM, Jinjie Ruan wrote:

...

> diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
> index 0aac9bf3647c..f85d698d9120 100644
> --- a/fs/resctrl/monitor.c
> +++ b/fs/resctrl/monitor.c
> @@ -852,6 +852,13 @@ void cqm_handle_limbo(struct work_struct *work)
>  	 */
>  	mutex_lock(&rdtgroup_mutex);
>  
> +	/*
> +	 * If the filesystem has been unmounted this work no longer needs to
> +	 * run. cqm_resume_limbo_handler() restarts it on the next mount.
> +	 */
> +	if (!resctrl_mounted)
> +		goto out_unlock;
> +

Could the patch make sure the limbo handler is neither queued nor
running while resctrl is unmounted, rather than only stopping it from
doing work? Then nothing is left for the next mount to trip over, and
queuing it without a delay at mount cannot be redirected.

That needs two things. First, wait for the handler at the end of
resctrl_unmount(), after resctrl_mounted is cleared and rdtgroup_mutex
is dropped, since the worker takes that mutex, but while still holding
cpus_read_lock() to keep the domain list stable:

	resctrl_mounted = false;
	mutex_unlock(&rdtgroup_mutex);
	cqm_drain_limbo_handler();
	cpus_read_unlock();

with

	void cqm_drain_limbo_handler(void)
	{
		struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_L3);
		struct rdt_l3_mon_domain *d;

		lockdep_assert_cpus_held();
		lockdep_assert_not_held(&rdtgroup_mutex);

		if (!r->mon_capable || !resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID))
			return;

		list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held())
			cancel_delayed_work_sync(&d->cqm_limbo);
	}

The test is the same as in cqm_resume_limbo_handler(), because
d->cqm_limbo is only initialized when the occupancy event is enabled.
The !resctrl_mounted test above is still needed, for a worker that
fires between resctrl_mounted being cleared and the drain reaching its
domain.

Second, keep the handler from being armed again until the next mount.
resctrl_offline_cpu() queues it without a delay even while resctrl is
unmounted, so cqm_setup_limbo_handler() could return early in that case,
the way mbm_setup_overflow_handler() already does:

	lockdep_assert_held(&rdtgroup_mutex);

	/* The limbo handler does not run while resctrl is unmounted. */
	if (!resctrl_mounted)
		return;

Every caller holds rdtgroup_mutex. add_rmid_to_limbo() is still allowed
to arm the handler while the groups are removed, since resctrl_mounted
is only cleared afterwards, and that is the worker the drain then waits
for.

Waiting after rdtgroup_mutex is dropped leaves one gap: a new mount can
run while the drain is still going, and the drain can then cancel the
worker that mount has just queued. Mounting and unmounting need to be
serialized for this to be safe. Tony's "arm,x86,fs/resctrl: Enumerate
AET on every resctrl mount" (v14 18/24) adds resctrl_mount_lock for
exactly that, held across all of resctrl_unmount() and across
rdt_get_tree() up to kernfs_get_tree():

	https://lore.kernel.org/all/20261019205031.16977-19-tony.luck@intel.com/

Only the part that adds the lock is needed here, without the AET hooks.
Could that be split out into a patch ahead of this one, with the drain
done while resctrl_mount_lock is held? Tony's patch would then be based
on it.


>  	/*
>  	 * Ensure the worker is dedicated to a CPU as intended and not
>  	 * relocated by workqueue subsystem as part of CPU going offline.

...

> +void cqm_resume_limbo_handler(void)
> +{
> +	struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_L3);
> +	struct rdt_l3_mon_domain *d;
> +
> +	lockdep_assert_cpus_held();
> +	lockdep_assert_held(&rdtgroup_mutex);
> +
> +	if (!r->mon_capable || !resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID))
> +		return;
> +
> +	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
> +		if (!has_busy_rmid(d))
> +			continue;
> +
> +		/*
> +		 * The unmount may have left the worker queued. Cancel it so
> +		 * it is queued again on a CPU picked now.
> +		 */
> +		cancel_delayed_work(&d->cqm_limbo);

With the handler drained on unmount there is nothing left queued to
cancel here, so the cancel_delayed_work() and its comment could go.


> +		cqm_setup_limbo_handler(d, 0, RESCTRL_PICK_ANY_CPU);
> +	}
> +}
> +
>  void free_rmid_lru_list(void)
>  {
Reinette
