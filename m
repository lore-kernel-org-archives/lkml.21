Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024903;
	b=F48QYWOIKzXnoRK+LP2bs7eh5joczLInjP3oxG3Nn2bU4W32HOMcY9y9wdvWeMl6dsTA
	 /k0+jG82TXwTzl1a8aWKSxL9afslYoOmtppVZ82eB1QGTtRmEy4GtDEb2xRD1jUt00RlN
	 /X9IYjLc7ou0RjZ+gSO+emKPE0sepQCSzYnOjvTtGDutwhwiWUBQp8zBEB/UqVfSVeSxK
	 wX1SJN4ktF/zQx2HiYv47trCjhA/1FMdGx53iVRayDTFGpnUvwD0VdJvZtwjiFny0lNt4
	 2pFwuTnyCHDwMU9b93ya1yYUpcaaVVpLyWaeb6RfoGY50Zpv2fnWFqOSD/LWqu8fycQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024903;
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
	bh=JMipTlI9W94FtqtEIrVGVqMNrwrNVYZsZl0+gFGsU0s=;
	b=EwHhh5+6cQclLWhfNXqYbT3x+46joiCiK8rAFFC97GepFRpX04EOKPmUqy41zC2EMdNV
	 ImZA4Cd7pMkcXLJUdwyQNWn36BDS1c/y2qjYGPChJzZVzwsjgfk5rhHZP+Js28uOKzcHc
	 Ej94zNwzdaDr3kDGbeeEccfxVDXM+F4EvtAFwBWLZwmcMnNdbpgTfBGTZkJdh1yucDpi3
	 H/77tSYr/YhQ59vqbuBlRCcms31YeZXqBGBtNnIrj52PC5WJNcTMp4kkppFdUES684SCk
	 edprlWSyViklpBZAbg7XKEYzL396xGa33dPSr3FpYftKPTtVh3Y2PgIaKfM4XoWfazA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QXjXWPiF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D691606A33B;
	Fri, 11 Dec 2026 21:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D691606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QXjXWPiF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797024904; x=1828560904;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=4pqePvtH4460DWMeZBu4mHDis22WoORBQFIWinOwFF8=;
  b=QXjXWPiF8DKrm9/YswBIaiUxWwFRtKOCGnLC8bN7Gn64Je+vwPe4jwjB
   udv3QSpv98bQ2JH1gcgYzJ6D6qtPZO7IYhHpqxFgvfychkK3J8HelDaXz
   cLvdv43FINISSuX1tdRzcr8LpYpCH7/hXMWcTvNLDfhaVrbSaaawDFBxc
   133NwDAjCpEs41xlJu73qBMhDzaHX3dqpyJ/06FmvyfRhKwBYP9klWJ7C
   qII0IVwHduavuHRVFPUzyPnCRN4/oD7Ku8I2oy/x9TMKXlRk75U/fa3M4
   HO/WZtldnn3yx23FDe7MlydVS3tDHOIwfXVTXJJyJeSDE6VSQjlzMq7cn
   w==;
X-CSE-ConnectionGUID: Mmc7+uzMSryiAmjW0Y+4Gw==
X-CSE-MsgGUID: mHCeFG1/Rk+2YQw8aQipaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="461516"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="461516"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:35:02 -0800
X-CSE-ConnectionGUID: 5faMA0bpSl6V3zhrAu+K+g==
X-CSE-MsgGUID: 8sn9s1rRQame8uMfkCDY/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16378158"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:34:58 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:34:57 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:34:57 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.19) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:34:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nTQEDegz/AFJ/yYCLMD80wwUjBRJq3JujEuMlN59UeMoNdSJ9INAYMVqWxrVzJOrCUG7uV5vDOltg+fmPtLOWE8MY/tWa/ulqSzbY244miQa2Y/XK0+EJoeiCjxHvZovMnOVxJ9nk7e4LVSvUJF06jBobjyoGTtxsB6DUwjymFQrk7leKRmwLBOjRumd4gjVlDkO7gTUXB5J4GV+6uGCugrnyEgd950cmfG/qvM3wcmBy7xQgznC0RvhBn28mQ5Q4Lq6F4B8dC3NnsMzCrezdbkEjozms3fNtZ+z/nMtjJIV5LuklcXzw1ZpdDp85JnBgpCjTkfN5CaNhVQDzF8pkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JMipTlI9W94FtqtEIrVGVqMNrwrNVYZsZl0+gFGsU0s=;
 b=fG5RM53ookt9rOaQAqm5swVvu99oPoP197ZiyHMkm5ydqzV/D0Nc2cCLHWxVUrq+QzvT2QrGtZ/l+kr/RPLsldeOy9BUX30Iq6QRCIEOBwbdcWE9QSc6tcqOF4zRuDXNH1aFFdC/aGOkLwQyg0zzYf2YdxDaSEhaQyfY1KrFYYwYQr3Vs7zT/1GdAyKObh3j8B12eidf9tq1tpEISJlinaDTjQEWffSgywUXyXnpgJH8RJMAS/ADq4TXClSgGXScBXmGnKBey+gPGL0oUw0+mBEfvcoz1XcoSuuLbDxjDBB4YEaYowCz580gREcbEX98rCAhu/dmbYEQyRMjbvg+Ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV8PR11MB8462.namprd11.prod.outlook.com (2603:10b6:408:1e8::12)
 by SN7PR11MB7419.namprd11.prod.outlook.com (2603:10b6:806:34d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 21:34:47 +0000
Received: from LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad]) by LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 21:34:47 +0000
Message-ID: <8ba37f86-c183-4e2a-9d93-9982ffe565ca@intel.com>
Date: Fri, 11 Dec 2026 13:34:43 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 1/4] ice: stop the service task before the PF is
 unloaded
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
 <20261202071642.2527605-2-poros@redhat.com>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <20261202071642.2527605-2-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0300.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::35) To LV8PR11MB8462.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR11MB8462:EE_|SN7PR11MB7419:EE_
X-MS-Office365-Filtering-Correlation-Id: 77bd12df-8090-4442-8f02-08df57ce93d8
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261021123027099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|11063799006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info: kAsVipaZiWOvbCMFmI7u/JVU8BGok0FsJ0JzQlifaN08ORggkvdXASkYFBc/TkFZZEF7VrfE/K2/2F5kBxX8wOl3P8UxY5dbNyFspLo0eum4Q1MmTDM4ppuHmMN95I1v/4YiGrVkpYs7gs2kwFafXnxzX3Axmy4nmDM+XXbBv/0H6bY7fORjjw06KKtUEslNGAvGuX1Z0QB3tPHV0UiY9oLKZsn8zCefpifbDoZWxrRLa4gRaAuMmRnZ8d1ubSN/2JAg357UR6lkH8YzxHuDbgadKTR7difgu7nVnMZ8aSd+Izx79I9FRfpTFpSJHDx9fPFeUKoBZx7CVbjOOnAgWV56TenkKBT10BxzSF35tkwY9LiBWjcLgHnJxeBWlr2OvZhXQziiyiqSFKFbJTnxRGfnQv8WpWmiVMoF65yFj6XX2Uqj0RS06NOvB7cynV4gdoOgnGcQmUr+b6wMmxAKynnMYJk2MlVv9TIQNg77dBf/CngTd8IJ+bJtLWpFW3I0LYnh1adN7IYZzItxUVFPr9U9sMu6ddnJ7RVTNNPtuGma+Aoj/go0UbhsAdtLB8ngGDaXIwJ5Zl5GnSa/Iqzi+dQWj9F1Xycxm8T+NIJQ1HmF16Za+5NFwrQ8dDPUC3Zj
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR11MB8462.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZnZxQWNHYkNjZG1ycnZ2bkZTVERjZVkyb2d2MnNhanVCV2NKZkc5MFcxSVVt?=
 =?utf-8?B?dUlxR01XQndEOXY0b3RETHlqelo2c1V4aUN0YnM5T1lVTWZxeG82YWpVbjhw?=
 =?utf-8?B?YWpDUytWbFpLbE1wZUVjZjRlRHdKWmpBZmJzRW1YMnVzc0NIMjBKdjdqbnBj?=
 =?utf-8?B?RVV6ZGJ5VFNjeGgzSHIrdS8vVjBzdksvSVVydUpxOFR3R2VpY3E3ZXZzNC9k?=
 =?utf-8?B?aEpmc3dpWndEa2RQNkRHaTBLelpjYUQyMEY4NFlCdmdzL2puYU1KaDhkRlo3?=
 =?utf-8?B?VjdGcEdLbFlhbXE4cm9EZm5icThvWFhYK3BmUHAxMFRhbHJNTmVMUk50TVRn?=
 =?utf-8?B?REUzVTNQTkVXemlSRktLUndPdHgxSGJjNEFEODQ0WjBOekhLTlByM1U5ZjlI?=
 =?utf-8?B?OVZmeTc2ak9jaW91TGsrRnBieldrRW9lbUxiK1hIa2swYVo3Wjg5bkh3bGt6?=
 =?utf-8?B?MDhDNTh5aElSc1RXbkJxZUZjWHRWc0RFY1lKVjhzNVBuZE5YSFlXenUxMTZn?=
 =?utf-8?B?Vy85WTNBYlRwY1lPcVhRQXA2UCtOMUhaUlovZCtRTGVOeEcwNmZLMEIvdlhI?=
 =?utf-8?B?UUdlYWtXdjRqZ0wxeTRWRmVhNWNHRGs1TWl0WGQ5aFNidENIMHdzcUpKamdn?=
 =?utf-8?B?NTlzaUpOUFRLVW5EZ1B2Y1g0SUdJTFpEaGl6Y0E0OTFTcm9BbnJ2R3NVUnp2?=
 =?utf-8?B?Ymt6dmM5NVlhVVRJeWQ0NW5tSnRjeklGWDR6bHpyNExqU3ZPRGV4TytIMldt?=
 =?utf-8?B?TnJnUXkwRGVadVkvVXZEblcrOUcvYzZnNGo3anRtY2paOWRhUEhHQXh5ZHF1?=
 =?utf-8?B?YnRKbUVFVEFWeFN2ZGJDRVduL3ZaZ256MkthZy9KekZ0L3RVeXhPKzlpbEQ4?=
 =?utf-8?B?SndtdDJKTFZJbWtYWG0xMkozaFJrb1A2UTQ5Y3dxRlNMTGN4WHZoWW9ySkRZ?=
 =?utf-8?B?VGJ1RGhYSG4zdWpmMWZqd1pWSVZROEVxU2s1cytmQ1Q3b3g4Szg5VHJkNVl1?=
 =?utf-8?B?MmxGWnp4ZlphWWdtanc4NndtTzFqcHZJNlhSbmoxTHduSmpScHRqTzVvMUNX?=
 =?utf-8?B?dUhEazNhdldoM05DdFB0NEFZL0tqaHVqQWE1RDFGNEtSMkNDOEthRjlmc2U3?=
 =?utf-8?B?UTVXamU1RERlYk5JR3NKVUtUbjlLYzgrdmx5K0xFODl6OCs5MkpFcHBHZmta?=
 =?utf-8?B?NkpSQ1lZM0hWcmI0aDVtQUlaL2ZzQ3l4bWEwVHNyMkdqdkZVcWFGYUkzeFRq?=
 =?utf-8?B?a3VRTmx2aW85SHpjbmNheFNGa0ZQUHJNeDljOCtaaUd0SmhOeC8wUDQ2MzRh?=
 =?utf-8?B?Y2VDUTAxdklQRzFQSWI0bUhjYUxFWldSWndySEU4RE5qcHdTeEtzNXNzUXNY?=
 =?utf-8?B?TnJxVi9DKzFjSEl1bTV1citrbWZQMy9naDd1Wm1jRW5vLzdBSEl1Z09BdEY4?=
 =?utf-8?B?c0JWRGY4U0pZa2VycU95cEwrSGdYczl2N3QxSnkramp3RkNQQXZUNUlaY0lD?=
 =?utf-8?B?UW5xaUEyVGZ4UERXSnpsWFpieDVCQko4b0tzNEhVbjczZmJoRGZCd0F3dC8r?=
 =?utf-8?B?K1VPbXl0OGoxTU5Ja21FTWF4MWFML0FWRVV4S0xWMGRDWjQ5TnNsWEw4ZE5h?=
 =?utf-8?B?WVVkWTZsaHBpTkYwOWZDRWpPYmlUOUdIUHVTQzY2RjJMRU9HcWUzVWc3ckhC?=
 =?utf-8?B?Wkd4OUFlNnVqMDdvYzRld1FlR0FhaUttR0hmM0hhaFEzNlRMcWI4RjEvU0dZ?=
 =?utf-8?B?Q1hHS2hYRitEVi9mNDdETDJoMjk4OEUydWRVYXEzS2pJbGp5T0p6akh5OUJY?=
 =?utf-8?B?dGpZcXUzUmFKWnhOa1dDK1RZSmw3UWx6UUxueWN1eHhEdVRQaWd6YVRRM3M1?=
 =?utf-8?B?UXQ0ejJWdHlaVzEvNnd2TjB5djNORFpoREtnQ2hwN2taaVYzbHZIR0J3SXhY?=
 =?utf-8?B?bHlxRk1TQ2tJeXhqVnR6elpCNUZwZ3dQZGRHN1QzajVyRjJXTmpNMFo2Q2Zj?=
 =?utf-8?B?OFF1djhtaVVlamg0bVg5NjJJVm9GL1dxdEo5b255QnRSV2RkNEZRTDBXTWVj?=
 =?utf-8?B?Yjc2ckNROVhWRHlGT05Fb1l4aWVhYUdkSnU5QjVzY2xBN3ZnWmJOZmFySlVu?=
 =?utf-8?B?Nnhsc1RFaVkzNmx5VDNhbUtOLzY4aml5a3h0bm4wWk1KZFd1NDBGcHR6bWhr?=
 =?utf-8?B?Z1VwV1FWUmhDaC9oVUREckFrSnRaSjFtNHNFYlhCOUErMHFOMURncXZ1eVdi?=
 =?utf-8?B?SjhKd0dENktkQ1czRnlIUFkrb29qSDNKcVh1SmJSdm40ZUlrMzc4VEhhWnBO?=
 =?utf-8?B?UEN0UGloVUd2MFNPT1VJU3p1dWVRRHNlY2d6bVRjVGFFeHlLTllDcXkrYTJI?=
 =?utf-8?Q?qKI/11+qAlqiraAE=3D?=
X-Exchange-RoutingPolicyChecked: HYRUjm4Uu53JGU0cBBn8NqfDfF1wAdwWMhgchaFgtfRyh2w78u4B4vpdQgrcquVIbW/FgER8xo6MUBGvw8lxfihyz8whblkEH+fDIPWxO7vD5bwoOtF4cZ3hag9dziXSoGAeHNCIhQkdEHQRUmewgF/D8UTia5hTxAaQSdelE0sbDYQk22oL0HvOdz3cXbx/Q3TvwnH8TuWS9+DsNPYw0KC2b7xe3D49oKS7en2ktcYHUGxljMIUE10We9j/OZJz3urJ5qiMYQ78wN5gbYE9VAnIIVhiT0KnZcTU5EMguiKz2TOH/kOtTtusQwOqt1Ch1++LLuIVSgHXIGHEmLRHWA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 77bd12df-8090-4442-8f02-08df57ce93d8
X-MS-Exchange-CrossTenant-AuthSource: LV8PR11MB8462.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:34:47.0639
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8PzQsU+hxqB+HPFuDEJ9MgPGXD8zcvqWjq7nS01mmyWIzj/ZBHxVpizAW4sTmTqzhgIZgw6nL5xt2nN7c7U++l3XntZChn/VgffDpa0HvNw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7419
X-OriginatorOrg: intel.com

On 12/1/2026 11:16 PM, Petr Oros wrote:
> Commit 8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit
> paths") moved the service task stop and the cancel of the AdminQ event
> waiters from after ice_free_vfs() to the end of ice_remove(). Since then
> a queued or running service task can still walk pf->vsi[] while
> ice_remove_arfs(), ice_unload() and ice_deinit() free the aRFS filters,
> the netdev, the LAG and the VSIs. A last run that takes longer than a
> timer period also arms the service timer again after the stop at the
> end has deleted it, and the timer then fires after the PF is freed.
> 
> Stop the service task and cancel the waiters after ice_free_vfs() again,
> and make that stop final. The new ice_service_task_shutdown() also
> disables the work and shuts the timer down, so a caller that passed the
> ICE_SERVICE_DIS test before the stop can no longer queue the work, and
> a run in progress can no longer arm the timer after its delete. The
> recovery mode branch of ice_remove() gets the same final stop. The stop
> in ice_deinit_dev() stays for its other callers. As
> before that commit, a devlink flash that is still running when the
> driver is removed fails, at the latest when its next AdminQ wait times
> out.
> 
> This only hardens the removal path. ice_devlink_reinit_down() and the
> error paths of ice_probe() and ice_devlink_reinit_up() also tear the PF
> down before they stop the service task, all three are older than that
> commit and are not changed here.
> 
> Found by AI code review. Validated on an E810-C (FW 8.1.1, ICE COMMS
> package 1.3.55.0) with a test-only 12 s delay in ice_sync_fltr_subtask()
> after it took the VSI pointer, armed right before a promisc change and
> rmmod ice. Without this patch KASAN reports a slab-use-after-free in
> ice_vsi_fltr_changed() on the freed main VSI, and the kernel then faults
> in call_timer_fn() on the timer function of the unloaded module. With it
> rmmod waits for the run and nothing is reported. Also tested by removing
> the driver during switchdev sessions and with four VFs bound to iavf. No
> kernel selftests cover this.
> 
> Fixes: 8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit paths")
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---

The Sashiko feedback appears to request an extra fixes tag that I didn't
think made much sense and shouldn't block this. The other low report was
talking about a pre-existing issue with a similar bit flag, and is
unrelated to this fix I think.

Reviewed-by: Jacob Keller <jacob.e.keller@intel.com>

> v7:
> - The stop after ice_free_vfs() is final now, it also disables the work
>   and shuts the timer down, so the work can no longer be queued after
>   the stop and the timer can no longer be armed. The recovery mode
>   branch of ice_remove() gets the same final stop.
> - The message no longer says the stop in ice_deinit_dev() deletes a
>   timer, the shutdown already did, and it names the error path of
>   ice_devlink_reinit_up() among the paths that are not changed here.
> - Dropped the Reviewed-by tags because the code changed.
> 
> v6: https://lore.kernel.org/all/20261130132107.1177185-2-poros@redhat.com/
> v5: https://lore.kernel.org/all/20261127085714.1207361-2-poros@redhat.com/
> ---
>  drivers/net/ethernet/intel/ice/ice_main.c | 22 ++++++++++++++++++++--
>  1 file changed, 20 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 47c6798c97e8f1..b05eda1bf50ae7 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -1707,6 +1707,22 @@ static int ice_service_task_stop(struct ice_pf *pf)
>  	return ret;
>  }
>  
> +/**
> + * ice_service_task_shutdown - stop the service task for PF removal
> + * @pf: board private structure
> + *
> + * A caller that passed the ICE_SERVICE_DIS test before the stop can
> + * still queue the work after it, and a run in progress can arm the
> + * timer after its delete. The PF is going away, so make both
> + * permanently dead, nothing restarts them.
> + */> +static void ice_service_task_shutdown(struct ice_pf *pf)
> +{
> +	ice_service_task_stop(pf);
> +	disable_work_sync(&pf->serv_task);
> +	timer_shutdown_sync(&pf->serv_tmr);
> +}
> +
>  /**
>   * ice_service_task_restart - restart service task and schedule works
>   * @pf: board private structure
> @@ -5375,7 +5391,7 @@ static void ice_remove(struct pci_dev *pdev)
>  	}
>  
>  	if (ice_is_recovery_mode(&pf->hw)) {
> -		ice_service_task_stop(pf);
> +		ice_service_task_shutdown(pf);
>  		scoped_guard(devl, priv_to_devlink(pf)) {
>  			ice_deinit_devlink(pf);
>  		}
> @@ -5387,6 +5403,9 @@ static void ice_remove(struct pci_dev *pdev)
>  		ice_free_vfs(pf);
>  	}
>  
> +	ice_service_task_shutdown(pf);
> +	ice_aq_cancel_waiting_tasks(pf);
> +
>  	if (!ice_is_safe_mode(pf))
>  		ice_remove_arfs(pf);
>  
> @@ -5407,7 +5426,6 @@ static void ice_remove(struct pci_dev *pdev)
>  	ice_deinit_hw(&pf->hw);
>  
>  	ice_deinit_dev(pf);
> -	ice_aq_cancel_waiting_tasks(pf);
>  	set_bit(ICE_DOWN, pf->state);
>  }
>  

