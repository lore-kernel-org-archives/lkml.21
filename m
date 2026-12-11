Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797025127;
	b=ThuuWtZRbPJ0apCnKlDVIVWP0/SaptybqRlKPuZCTWhGZT4ebmJXKlDoCD/yUcrXjzGt
	 ddvdGKukjm1pooVGekyOpTjHnFqwws9kmoUU1mUIiyDp62Pg83DaN+o0iUwt0bIs4iit1
	 qI5ShoaBHk1wfU0NUpl2Zu5QtLXZWm8eyoKQO4MBGOENDlGEv2gpB8mpHCtG/FvARMsgH
	 vX2j7MdmhnrMJrVkeSgivI0Par4z6i8Eo8kjVsnm9yzzi6y69fZViU3RYl3G78QaL7ydx
	 6oYe9qP4CL+q5c9obbe5wMrIgniJ4cbAW9EpH3L4w/ghwW9bHQgwEkOtpnDX4X0BDxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025127;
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
	bh=fpm2sKQbyBFb/AvwQx0Bj63lqVM7GrYxo+WesJe9xf0=;
	b=N9nVp4kY7JKTf9p0IEXlVYR+S4gcaLg4p6qTPDmgTN/ndHGmP8QEtqXo3DKH8NfDYLR1
	 /fS8ftQiDQXBE/Km8kMMsDNbXZ7V4ubFEVUdSkYa0maA4c1G2HP4S65hMea7Vd6/1hVbq
	 vv6RjX5dc6JcqUmeqe9VvQNxFGJflpvmnCffUpcz70UxlOp3Z2w0CVAHD/Dw4fwiDO7Bg
	 MguBCKyY2uDhLznTgYH9mBOXEUjSXyoDDGMnd1Na5QXzfaZZcqeejPM1djtQnxRaLYqQU
	 jT6VK80AxjeF/g9esvjtifcsBy7NFAXx4uneyKq90vRvZD89HzCvETcsrZ2skXndz0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YcDf+kZa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACCF606A31A;
	Fri, 11 Dec 2026 21:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ACCF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YcDf+kZa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797025127; x=1828561127;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=fpm2sKQbyBFb/AvwQx0Bj63lqVM7GrYxo+WesJe9xf0=;
  b=YcDf+kZa7Fd+TllliM3iYiXSy6kkigNVdxCD2KA83H0iYBS1OZ8LZYGk
   6n233tymaCzK8pSNa9MAkFFE6APQjUS3P62xtprQjP6982XtJIhDH/3b1
   9E5rhvHNyll3vBGryatXkv41acOFAbiyc7jamkY8DpCFYg2m8B+Z89l68
   9u5rbE1D+upNV8l1jFobKD3+nCxp5F5c74Kqdr8p6q+JQEGjCE2e8MbNP
   V8FoCzCET9NF54kD3e94iJUCMptQ0dI509Aldi/rAd1I4RukPlNd24xyA
   jT2vwqiS2gky7xPPQdHmRIuebVjzAg1b04oAOTi72sw7iZELEd+iNzeOS
   g==;
X-CSE-ConnectionGUID: fmzF2Zw/QrCrl1hMiC8Z3A==
X-CSE-MsgGUID: vuRcsGCiSuO5Kr19P/2uGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5969955"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5969955"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:38:45 -0800
X-CSE-ConnectionGUID: FBjeWv2iQay/vFlTmcgn9Q==
X-CSE-MsgGUID: gOs9uGQnRh6BCSY6pra94g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16097184"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:38:45 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:38:44 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:38:44 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.35) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:38:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b5/6XkySZhCSl1GJ8bntglbNdIiJWNTsrJsHw4WsexbF/ivghp1x+ZFv1FFZHbsOBLOnYis3xq12fS4Zd/g5LOvSOknEI3L5tbtM1D+RWD6Y/5X3V/7WRWC5dK/e2ZWJAzknnIHYGDuL11OkjhVX4lsHPEqG6GwTp55v+uBy9DmCiY4kb4vxcNyNYEYyXKVmLov5S/1tBKQRl0vlg7ckY6wJtOT45tm77Exd/EGMoAEqZtcJ/QhawJ0WN94qDR9n/1qZwlAn33KX/PAOOkFavkmA+EyKfAqNFSyMqTXXaXR9M+E/VwOFh9Ryq8eSO9ApGnJkyGwM8HSYvuNzy8z2UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fpm2sKQbyBFb/AvwQx0Bj63lqVM7GrYxo+WesJe9xf0=;
 b=k4qRKOazWfYKp7iITeDebJr7KvfsN0DbSksM3g/LkOK3zpLecLLWCrriRDuyT+xiu5008BgbOvUjicOswIvhFxuycsJ90OYBGsx5s5dbdmI/7UkJvj0YiMmXuqJdPb2nMeWq0teJ7euvg1vdtpWWLEFMdz5qkVQ4p7BXzqu9DwDWTjwC9NDj/MzoprDZMSR0GPnQ92K4DvvpQw8wUBCuvCWyp+CZTyE5GaRcca0V2kvpK7va4d363EgFSWfwCQS0HgU8pxd91UVzWS4YWoJl7gdmw0TItp+pbXlneQPVNf3fTWV3yxg2092HQxzOHYVy5SPCMyEltKGzbaFL1G1PgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV8PR11MB8462.namprd11.prod.outlook.com (2603:10b6:408:1e8::12)
 by DS4PPF240F42FB7.namprd11.prod.outlook.com (2603:10b6:f:fc02::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 21:38:36 +0000
Received: from LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad]) by LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 21:38:36 +0000
Message-ID: <a38d08d0-ae55-425a-bf24-c3c4dbac7bb6@intel.com>
Date: Fri, 11 Dec 2026 13:38:32 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 2/4] ice: do not leave switchdev mode while
 subfunction ports exist
To: <netdev-bot+sashiko@kernel.org>, <poros@redhat.com>
CC: <netdev@vger.kernel.org>, <anthony.l.nguyen@intel.com>,
	<przemyslaw.kitszel@intel.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <aleksandr.loktionov@intel.com>, <horms@kernel.org>,
	<michal.swiatkowski@linux.intel.com>, <grzegorz.nitka@intel.com>,
	<pmenzel@molgen.mpg.de>, <wojciech.drewek@intel.com>,
	<marcin.szycik@linux.intel.com>, <martyna.szapar-mudlaw@linux.intel.com>,
	<ivecera@redhat.com>, <alice.michael@intel.com>, <jbrandeb@kernel.org>,
	<patryk.holda@intel.com>, <sx.rinitha@intel.com>, <aaron.ma@canonical.com>,
	<intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>
References: <20261202071642.2527605-3-poros@redhat.com>
 <179628491563.3146.9047666199900210939@kernel.org>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <179628491563.3146.9047666199900210939@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0284.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::19) To LV8PR11MB8462.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR11MB8462:EE_|DS4PPF240F42FB7:EE_
X-MS-Office365-Filtering-Correlation-Id: 79027f42-cb20-4bcd-b8a0-08df57cf1c72
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|1800799024|366016|376014|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|261021121427099003|10067099003|261028144727099003|56012099006|261026121527099003|261102130727099003|261022105027099003|261102123227099003|261026140227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 1kq1+nCOuhrkaykt7kBn3UomeAN1cXI/CFpKggcHjmxxV9cjbWa9EFKkyey9DyMLDywbYsi7CGpUFM5uEv7SRxGUnziYvOG9lrC+4g6M9LvO01DHdRpU0JAK6wNpYE+YVW+2fQ8wFsqAO2uhZOLdQcDVbo6GYxLlkmt3TXk7MbtzdoxY/+2NjruAWyRYd/x5N0F5v4lEQwrWLkhrMdSKE47tPHBRAgmE1Rq+dVhfZgWz3QBbzEnX2foCSojDY4UVog/My8CTw+W0FpHm8AAE2fQ/YFubVwfjheuAWWKyF/2CKERR23R56OGRZvzL8NU70RXz0RwczgL1vNU7Leh0yXEqafXvmgP7j7Cucrng2myZy7/TdYbkl+HQD5qeD6CiDFCCS3OaetmU/ILoBxQLoLGK4YDMyM6owF1rm4qU8B/O8Wpkr75o+v6ENWLRF9Q8aJphLf26KFf/PokwoEVWoSbupM76U6UAeGMk/g1t4SfwNHLodBlKvB4eYlhG3zFnW/wANNG/pAUIwoTiz2U9dWEB+u/lXa2W9bbmXmYMb+BZ0zK5qY1mM6kGpOixuVZJR6uIGIfY6A0kqBw7YlqIVK/91useZFvZisBnCBiIWh65e12NGhuhxkxf4EbijH1toRcdxa+sz5l+Nrsg4RKj1y1mbN7n/tm19bAyiTX6YbY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR11MB8462.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(366016)(376014)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102130727099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bjJIQjVvTDhkQWd1OHE4TnFicjRKZ1k4RlpCTUhPbGloOGZublg4Tm1UMmpL?=
 =?utf-8?B?WmVWU0VFaWtiaUFBd2RpLzJNSVpaMm1ub3RDMUllamRLOTJybnpIQ3gxSXJQ?=
 =?utf-8?B?aEU3RTBrc0NvbytsYTNsTXpqYVhHYlFmUVpDcUtIYTZGTWVoK2ZBUGpPejd5?=
 =?utf-8?B?cGJOSjNKSkd0bWlCd3QvVmplNmVVOG1vY1lkQjdmNlB5MWN4VFpqMWh5OS9Q?=
 =?utf-8?B?ZjBUSmlPMituYld2eVBlNnJxNnRaemU4VE0yWm81UjJYblBRWHprTVpIaHdw?=
 =?utf-8?B?ZWx6cURFbmtpeTdoc1lJNTdja1gvOTdFVy90OURzV3ZnSWdjUFlndWU2LzhJ?=
 =?utf-8?B?VUU2MzhwYzJDdG1icStuZjRyQlg1a2toMnhxQ2s5dGY3RWNDVzVhVklwcDgy?=
 =?utf-8?B?d3NnOUc1Tk1NZEhHZmhIOEg1SUxCZUNPWld0ckRJNXlzdWZKQjl5U0FSa2M2?=
 =?utf-8?B?REVXUFg5eG9RYjdhMlNXZ05qandVYXlGc1oybVBiemUxZTYzRndKWFBhUzJy?=
 =?utf-8?B?VTRnUjAwY2x1TTZENEY0elFNWG81K252anR0a1BGdENSck1zRzdVQXBZNGtr?=
 =?utf-8?B?Zlo1MGR0WjBaRTFGVVFZMVBENm8wZk5ZNkRtNXNmQitmRGU5N1BacUJpckkv?=
 =?utf-8?B?bmsyY1RtVDI2UUdiT2ZXbGdRcm1QWjNhc2ZxdnVKN0gyeXorQ1N6VjJRdGtk?=
 =?utf-8?B?bkRXTjFzMGMrUkticFljUUhqems2V25NQjlJZXpkenliOHJiOVpZUFNmYXhI?=
 =?utf-8?B?VzYwTE12SktNMkNocG5uZWt5MWs0Tk1Rb3VSS09vT2JJQUQxRm9sSVFINndT?=
 =?utf-8?B?MWJ3aTNWT0tldFE4T0R1RTRwcnJNcytiMm1wSlhwVnJQZ0NST1dtTGc5Ukxn?=
 =?utf-8?B?WnYySGRBYmkvdlo0TlBvd2VuUEowbGRCRTB3MldUWU9HS1UvbHhRZU4wdHJ1?=
 =?utf-8?B?SWpNQnhNRkNDNW1TaXk0eWx4bDBJZnI0Z1I0bFI4SEtmdXpSY0VGMjBsNjlI?=
 =?utf-8?B?RVNqQlRwVDVZL0JxRlBlK1cyVHlNU1gwMFY4RTJKMklZUTVYZUxPWDhtRzdC?=
 =?utf-8?B?NlREakJicnVPMURlaFZGM1RjM214dEVNM3RTK1p1Mm5CM2pxLzVxTUZrSkdp?=
 =?utf-8?B?Vng2b2cvV0lLamk3VHU4VHBJaEsyU1dBb2xXbXFlc1lMQ1R0SDNHSkhJWGNw?=
 =?utf-8?B?NmhSQnBTd1JDNXRpNkU3dW9HUkdnd0dCcDM2NW1sbzc0cnNoMVNPMDIzV1Az?=
 =?utf-8?B?aXJMTEkzOWtCMlk1VWpzNllUQ2M1RGdLUTNDK1gwRm5zdmcvb2owTzluL2tU?=
 =?utf-8?B?NEc5MVRhTE8xNHpCWDVnQy9CcmxRZEVRbnlZbUllV25qUFdxSUR2NlhUcFBV?=
 =?utf-8?B?ak0rVWdLNThNbWNuUjVYRFRsb3BpOXppZzZvZFBvWVRlM3hpaE9uQ242cXkx?=
 =?utf-8?B?N2tzRW85dkVoeFdTUmF1YTFqdm1iS2FoRjFkMHZPR3RjUUpIVk9GTmFxMGhZ?=
 =?utf-8?B?anRPaktIOG90RHBFalRwNGlnd1JaTERFZGRnSXIwblZCenNmNDMvY3YydGp3?=
 =?utf-8?B?V2sxcytGVWRMOGRJdGhoV0xtQzk5TlBNNHBJT1dCZUpETzYxWFZYL3NldDFy?=
 =?utf-8?B?OHhBb3lDWnhVUVVPSlVqME42MUNrU2tJZ0FZdWE0Z3k4d0RaWDkxV2FQalZH?=
 =?utf-8?B?OE8vNUNBaFlYbC8yc0p6YTRZdm5jdUx4QmhSakF2ZEgzSW5Bd09HQm9ZOWdv?=
 =?utf-8?B?b1k5UjlyeWpVaWh0YkdFUm5VNUNZM2Y2eXYwOFpMalQ4VHB3U1A2ZUNqQU53?=
 =?utf-8?B?NTJySFJ2YnpnbkZqMDJlNjdRM0JOOUVjdms4YXNoV1lVTWFRZmtLRjUzTkpa?=
 =?utf-8?B?ZERmVWR4ZHZMcEd6bnZjNEt3MHJxZzN0MGd1QWFSVXEydDk3aTBMUm15dStt?=
 =?utf-8?B?UzVzaXMvU3VmMmdEb20xZWNMTWFld2lCd0JmdXJ3OEM5TTQxc2x0Q1NaTjMy?=
 =?utf-8?B?K3RydnZrcUhKN0g3VlVPeVJsVUkrdVowRHJQaGZiWWNlUHlmZFplYzBZTDJK?=
 =?utf-8?B?dmxuWDkxVCt6K0tLajBJWXowYmpQRVNKRW9zbGFMQkJTK29rRTlSQmFvT3Ri?=
 =?utf-8?B?Q2wzZFdkemdUa1pHR0JOSldsUWt2b3JvKzlKTWIzTS9pR2llSk1JWHZvTnBh?=
 =?utf-8?B?WG5oN1dPVGRUREdGVkxFNUdLZ0srVExxY3UzSTdybTlvbi93bllaQjVQY1Vo?=
 =?utf-8?B?M2c3T3BRR2tSQnlFZVhYc3BWb0RLSXdIazViZ1M2ZW1vSzVxRWZqRys3cDRm?=
 =?utf-8?B?cmxHZGp0blgrVHI1aUozMExUR3dCV0xTeFd0ZmllWHB3R0hhUFJobmxGTVVE?=
 =?utf-8?Q?9PgFvNMtbKH0ibms=3D?=
X-Exchange-RoutingPolicyChecked: cMaDTLEOoYpJNeJCjDGS4tj6kiCKlG6WtrhdMZfq+D/Af7uyFQvAxzp9J4AoUVQ3D+BuNxmgHb9QQ1d5taSGqXIHFfqIkDVaq9DMZ/+MbwhJ2U8mYlDn2o4pY4tS58eK4U3xUWgAxKCuq91/I2a3eQ+RgND79i783A2K5/Tgf0z7XIzcWqZUdvSyflwgdwwD9JNEocwKr8dPUXOnyqIjrxRx9HXIDnBj3urlCw+BAIAZQP40JROt8sG0BzB0lBPo79OX+xv7ke4P3/FbbKLNrwdS9TMM7+jcEl11/KTDbWr2Ynaxb5Qh7uhFqM8m7qiB3Dxy4SAR1QetmAVugJQBqA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 79027f42-cb20-4bcd-b8a0-08df57cf1c72
X-MS-Exchange-CrossTenant-AuthSource: LV8PR11MB8462.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:38:35.9325
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LQbG/IByEgsanSRdvNiY8wul99kz7LVCa5bKc2n8x5Wbr9ehjcprTM98rWGj6Il5WB0lxMSCdcFu5lgYDFKu2thBPJfGKNyO3snU29cj3v8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF240F42FB7
X-OriginatorOrg: intel.com

On 12/3/2026 12:01 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] When SF ports still exist, the new refusal in
>   ice_eswitch_mode_set() (drivers/net/ethernet/intel/ice/ice_eswitch.c)…
> 
> --
> 
> ice: do not leave switchdev mode while subfunction ports exist
> 
> This patch makes ice_eswitch_mode_set() refuse a switch to legacy mode
> while subfunction ports exist, by checking pf->dyn_ports. Without the
> check, devlink core can let the change through when DCB is active and no
> rate nodes are exported. The representor xarray is then destroyed under
> a running switchdev session, which later leads to a use after free in
> devlink_nl_port_fill().
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch.c b/drivers/net/ethernet/intel/ice/ice_eswitch.c
>> index 6e7bba4738989..44ef1fcfc6e4a 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_eswitch.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_eswitch.c
>> @@ -356,6 +356,13 @@ ice_eswitch_mode_set(struct devlink *devlink, u16 mode,
>>
>>  	switch (mode) {
>>  	case DEVLINK_ESWITCH_MODE_LEGACY:
>> +		/* subfunction ports have representors too */
>> +		if (!xa_empty(&pf->dyn_ports)) {
>> +			NL_SET_ERR_MSG_MOD(extack,
>> +					   "Remove all subfunction ports before changing eswitch mode");
>> +			return -EOPNOTSUPP;
>                                ^^^^^^^^^^^
> 
> [Severity: Low]
> Should this be -EBUSY rather than -EOPNOTSUPP? The condition is temporary
> and goes away once the SF ports are deleted.
> 
> The same user sequence (eswitch switchdev, port add pcisf, eswitch legacy)
> can also be refused one level up, in devlink_nl_eswitch_set_doit() in
> net/devlink/dev.c. That check runs before the driver callback:
> 
> 	err = devlink_rates_check(devlink, devlink_rate_is_node,
> 				  info->extack);
> 	if (err)
> 		return err;
> 	mode = nla_get_u16(info->attrs[DEVLINK_ATTR_ESWITCH_MODE]);
> 	err = ops->eswitch_mode_set(devlink, mode, info->extack);
> 
> When rate nodes exist, devlink_rates_check() returns -EBUSY with "Rate
> node(s) exists.".
> 
> ice only exports rate nodes when DCB and ADQ are off, because
> ice_repr_set_tx_topology() returns early if ice_is_dcb_active(pf). As a
> result, user space gets -EBUSY from devlink core with DCB off, and
> -EOPNOTSUPP from the driver with DCB on, for the same operation.
> 
> -EOPNOTSUPP usually means the operation is not supported, not that it is
> blocked until other objects are removed. Could tools that branch on the
> errno treat a retryable condition as a missing feature?
> 
> The existing ice_has_vfs() check just above in the same function also
> returns -EOPNOTSUPP for a similar temporary condition. So the patch
> follows local driver style, and that mismatch with devlink core already
> existed.


Strictly, I agree -EBUSY is a better error, but I also do not care
enough and don't think we should force a respin for a crash fix like
that just to make the error slightly more "interpreble". In either case
we get an extended ACK message that spells out what is not supported.

I'm fine leaving this as-is.

> 
>> +		}
>> +
>>  		dev_info(ice_pf_to_dev(pf), "PF %d changed eswitch mode to legacy",
>>  			 pf->hw.pf_id);
>>  		xa_destroy(&pf->eswitch.reprs);
> 

