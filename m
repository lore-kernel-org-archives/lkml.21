Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796691666;
	b=DSul/fOyI+ZO/0HZZWvAPNwCueRuHWuD9Nda1gHLAzcnRCb4zGwZ3FzI4TsbOu7b2hgn
	 VirDJAf+1KU4W2RQxaPXHw4z7PDuyoqWsECL+78VZ+ssJtH5+uxsTAdV/W06Z5WoJtqa5
	 UCT/h0/XeFUhguOmqFdG0uki2XqtBPOsvRstr7fotAX+C/QWEVin1WO7NiIi7kfRk91CS
	 /uLAmepoKCtwTrPlAQuFtcJKf65W50DSoC6Q//XAmkcW/tgRy9L6g0TT970zU+BVfH1YX
	 5q+9H9xbpFdSrUq2TSYhK/OWJvEESrScGjrQlPK3xsofhuC+6f5gnvF9JQdW+iVP6EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691666;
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
	bh=TslzqcXFIfH3cWlaxSlkHR/Z2aPP+M6krygt3VrBxL4=;
	b=QlPdJIt/K3aDfpAFtJeXm9tQKXt/3Zy+5ki8ENPhDnATHCm1lx28HcwONSYpnSrn7XPN
	 PgYhYIP/TKRawmCfVBvZqsreICpGijwNuc7Ek76F9TQkJWcKuQAkY3T6ifbrUySnzmRfA
	 +7AZmplBzXLeXDDQrM46QC/n91FPz/34iaiI5YijMbqrnkMA/mgKmwVOXOgyTfz/pWiXD
	 2+a7/SkmZf7EkkOZ/oimKpVFedl2hsaopH3ByHGFkeyAH2A3ponJO3ilwFLWnSKVpeutw
	 kl0LtYWi4/ErFWCTV/NPLKob6ldmrnKn7hgMILfwLv2yQyfwO41I98yiKQEEqCRWrQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YfIPnBhV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F658606A31D;
	Tue,  8 Dec 2026 01:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F658606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YfIPnBhV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796691666; x=1828227666;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=TslzqcXFIfH3cWlaxSlkHR/Z2aPP+M6krygt3VrBxL4=;
  b=YfIPnBhV3d8dwVVZbs8HNfJnb9wEWq6HwG8OYuj8wuEOTs4G5A4NnzhC
   hLVjGo6BQ6/iN5+lNJCvmlgUqya0Bsza8pEqyBtzFJkoaktH5Dlim9VXU
   5CHo0J33vau/PJSeNaJBedEb3/iNIk/XPLs4DXz9lqhfWJCxHrsMpM34x
   Gi75ifCEcr2YU+/2pbBbFAyZhhYkvhAVrtIpiKBr9RygoEmLw8r+us18x
   HVvHcszl3N3Ze3JhrJltlmAHa8LV/JsYOi4zLBJKBi453SM4HmPKvS+02
   1xo7WgD80+Fmk0fsiA7WF1aas9gEWFfLxFp75CV5FBI1RBER39yJ/SEuK
   Q==;
X-CSE-ConnectionGUID: iUlNCb5LRXm2zWisTu8huA==
X-CSE-MsgGUID: xqx0CbKCSbe7lquOXiwk7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5668396"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5668396"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 17:01:06 -0800
X-CSE-ConnectionGUID: BgjP4VxxSkSymh0lhH0Ncg==
X-CSE-MsgGUID: 0vdfPWxVTzurxXAaPYgg8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15363530"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 17:01:06 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:01:05 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 17:01:05 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.33) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:01:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FjVpADkWmTq2bIOJxQLt3M5HCCVWKDjvtSuhXer/eCnxvc6F5aZlG3FzW1qXkzBfW1L5+pSMsK7jL5KsovuZwdc/7RFKPVcwhjrFsk2ugsTNVm8FAuFNKluz3YZzJSKw0dhKwolY4/HCPcAPrqCK2NH4796sSeLqwuq0gd8jP3ihEKMQx/Q2sawHkDTiuSBOJTq73AChO8PtDO4tvAwqLTp8j3QFPJl+nS/d5tgh/IdM3lGJtLwXYUbyC4wnEc3VF3tpaEn6+7EgGp/zY8Inc9DIQb10h6qq9KxROkh5BXAdp9N9At8Ee3H/TRSWAoht3nByiasxTqUZd+OPlmCEZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TslzqcXFIfH3cWlaxSlkHR/Z2aPP+M6krygt3VrBxL4=;
 b=nmIO9hQUoKHq7Cay0QrgPqhTjpmm6gA/quR8vx1uHUg9bFBKhBA9xFeFu1qs134cctDPzTcosIMrJ1B3oDBFgSj8m1mVUllt8BeyG7+uWpITkEcaRxT4lVbNUdDmqvnEpT5yn+T0g6st7XaH+uxlrG0h0iJQjF71ODfFgsJzX6mtO5DH/ASHcP739hr9tFDWSN2knCpgTQnPIib0zDasKzBeHkltTOor45UgfLsD8k3vsrnqk85Puv3WtkoshKaNsQ2jmcSl833qCknV2ACE8XygW1qzE2JWB83XY0rs8Hk588K/qW8AxAyMOTe4WRLeB1DIhTqyKUTiULi3bN/Svg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by DS0PR11MB7382.namprd11.prod.outlook.com (2603:10b6:8:131::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 01:01:01 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 01:01:01 +0000
Message-ID: <acdfe008-d451-4ad3-bc4a-2394106af08f@intel.com>
Date: Mon, 7 Dec 2026 17:00:59 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] ice: map 200G PHY types to a media type
To: Alex Guo <alexguo1023@gmail.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <179665804477.1184304.5098156870738807181@gmail.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <179665804477.1184304.5098156870738807181@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0342.namprd04.prod.outlook.com
 (2603:10b6:303:8a::17) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|DS0PR11MB7382:EE_
X-MS-Office365-Filtering-Correlation-Id: 40c27a35-0fed-45ce-e1c8-08df54c6b9d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|56012099006|261026140227099003|261028144727099003|261021121427099003|261022105027099003|10067099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: alagmhERPKw8c6B7AYbwsd55G7skb3LSC7d6CxQto7+l61bHioQvSPuxpcImgJeYIsXIfD8R1IX+VcmOa7PNq89L+DvzK1evsSJma725Ncnbxi1Ye7PPytnqk0vvfFOH0lyReG7PJneSwVd/GCQkbXAiJzydYHYjjC7nN9ZLdDxiW8fwsAyCATe7T3Ym6PINUPDS6PFkbXPfj8aLb7+Bufbxc9MCvQ7F5RE18WLUJ6KXY9IOGFBaHAsGiPDGDQGe8xQVHd0iWtNp20NL9CTVMX/QHP/+fazupixQhJcQKPvx2Xp6eOmF/b/SLj1iY8xuxOJHjQrCo1lyotYeWOopjAfuYPO+1nEj04tfKCYt+HHOrA4WBZC1WKo1i9MhfSzcCTm8MsyKsFac8o6xKj1O+hKvVrVmnI8STpTtATxHV/hNVRac8mhnfhHlkDaRjnNQAKA9rZyNYY9Hyo1yxBg5Dmhrl1G61Rd/Npdi1eGbJ3gy6BE89X5q15brJYzDqVf6d3uWOU+H/cXtlQakC90/s4tAqG7rIQ4SWi/ODFHySdoL/7Z2WPYJyN7/XKYWOgOxBQsYA99J57t69os5DpfBNqy7FVwnqH6T6MGjlJCT2TNPq+RXhLxpvXs65h7JPsSX
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(10067099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NUd2NURtcG5jRXVCcldZSndacWVKYXcwdGlZTXFLOE1OTW5xT1YwR2R0elBn?=
 =?utf-8?B?YlRoSGd0S3JyU3pqOWs1VjdJOWJCbmlRNFA1L1F0ZmV6TnZmQXJhRkRyYitE?=
 =?utf-8?B?Q0lTa25RaEpuM0tmVW9uSnFJOHc2T29zTW1GUGRlYjNZYitYYjlVak9LS1Yz?=
 =?utf-8?B?TE4yRW1URXc5ZUpKVTV1cCtBM2gvUTZ0Tnc4SUVWcXhuenlseGMwWjRpVXF6?=
 =?utf-8?B?V2t4Y0pDdEgxQ2VGSTRScTBTb3N3dDg0T0k2dlpHSlQ1ZGpkSGkyZlBoaVpw?=
 =?utf-8?B?eVAwS3ZncDhHamxybW03QTFxNGVQRFAxd2I3a25INmNpOFlHOWxhaVVKdVFK?=
 =?utf-8?B?L2x5YWEvYVJSaXRIY1J4OEpZYXRTVEJCa1ZUbEFCTzlEelhpWm82YitHWDVk?=
 =?utf-8?B?NFFwWE5mM0YrenlLdzE2dG5zT2pKT2w2QkZicmg5VTVYTUs5cHhqTDRrbllN?=
 =?utf-8?B?VC9ZdHdWV2ZlV0lIMk1SeTVaN1BlK0xtcDJwdlkyQ0M4d1NmekFaQ0R3K1Ew?=
 =?utf-8?B?YTVwYUpHbjJsMDNXeFhoa25FUExZOEIvbkdpQWd0TlZBOHNaNUVIL1NiRG12?=
 =?utf-8?B?eU5lT2tSUGRUbUFYNFYrR0pXWStSdWlrVVFjTE0zWWJoZkpPWitPSDJiVzha?=
 =?utf-8?B?V21OL2pScWd4anU4eGdNREszL1ZzSXdtb1plTVJhcXdiZUkveUlkb0hPYXJW?=
 =?utf-8?B?QzdncjI2ek1wcjZ1bGsyNDdvUGZValZvTkg0d0Fmd3dnazJMTkJaZjJZZ2pD?=
 =?utf-8?B?VEgrRDVYRjIrU0ZZNVZRY05rOXF1TnNZVm9NU2JwZHRwM3NkSTZKRVdqQk9X?=
 =?utf-8?B?SW85N1NtVnNZV2g3blU5VWtxZXduRnJmQUdSd3A1aFA2WnpKV1htcFRaN1pT?=
 =?utf-8?B?WHhDVUdlR1QzeGVtRG9iNVo2eG5SWFFaRDJPTDl3NG83QXRiU3dKVjNqaHNw?=
 =?utf-8?B?K29UTG5vRytCby9JYXZTM2hzTWxSOFJRWE43L1AvcmxsSkkxUittNzVaZFV5?=
 =?utf-8?B?OWJjUzBNSlBubEJsNVI5U2puS21BcVQ1WVVHVkszMzFUQ3JoKytSSWw0MHpW?=
 =?utf-8?B?M09QbjNtWXg5RmQwL2VWVnQ4bWJuV1F0cjROTGgrM2piTmlRZVRjT0FkRGdP?=
 =?utf-8?B?eXMzY3d5WktYeG5oUU15OVFadnpHbSsvaW5vM0lMakhwWmFBVERDRXcrSHhk?=
 =?utf-8?B?MmJjSml0SGRlKzZrT2tlRGRUTWRIYVhDc0twNC92Y09hbkNPd1NxUVI0T0dY?=
 =?utf-8?B?eHdXSDhmU3lsbUQyZmdZdWpuRStrdWRDQUJVUXE1U1FKb0VTSVBvZ1kxOUxH?=
 =?utf-8?B?TFFvdm9SWHU3M1BEZWFoclg5TnBKV09DYVRCSVdCL0ZsMG1LLzQvczlLcXpl?=
 =?utf-8?B?aCtmU0dkdUFUaHgzNjBRUXBYVW5GYlMxalV6Snc1MSt6RVJuNXp2bS9JODlm?=
 =?utf-8?B?VUpyZzNPclNmNFprNjdVMlM1RHVtOTFMQXJnaEpGYVdRNG82NmFZblZQR1Uz?=
 =?utf-8?B?cVBBcnMyL1plZkhNMWFwZmdKSnV5ejV0UzREaGMwN3o2V3FUNGZ3R2pDeXhQ?=
 =?utf-8?B?ZkF3cllkZjVPbVVCVmJNWkVaU1ExcXNtWk56bjhMSjVHWFpmWC9wMkFiRWVS?=
 =?utf-8?B?N1RCc2pyV3lqOXBHSmtDVkJiNkFrUmgwbTk5WXAxRXdqeFMvQW5tTGRnc0xy?=
 =?utf-8?B?K2dhSjg3VDM5UmhmZC8vR0lELzNkTU1mcGZ2YVNNaFlHTVErSVhrZ2ZDeXho?=
 =?utf-8?B?aWdjZU54TGdRZzdhUU0zSEFqa2NHSitiNFA3M04zaW9hZWlLZUpUQlIyYWV0?=
 =?utf-8?B?Mi8wUmNROVI3UHExaUdmUWtVV0Q2aTd4U2NmSXBqUzJJOFJTbWk2eGFXR3h5?=
 =?utf-8?B?S0laYXI3NHVZRVpxVXdkL0tPbDloYlpoR0hXUTh6ai9jZmxMWHMrNHRDS3U2?=
 =?utf-8?B?VU9seXU2NUMwb1ZyUFZoVEdzaEZqZmxLeDZFR05JcG5tdkhWSUFaaUtGeDVn?=
 =?utf-8?B?eVRxdE5IcTFVOE44dzNSdy9NSXF6R3RYL1lEbGFHeTZIZ2llSW0wSmY1TlhL?=
 =?utf-8?B?SnlzMDZOWVoyd003a1R1R2JkZnBCQ0ppK0NaUGR0RUh5OW80Wi8zU1FVZ1VT?=
 =?utf-8?B?amxsU0d0VFBPTEFaMW9tVzBKRUlFN0paTy84RU5zck4zOTFPQXpqLzVpR2tG?=
 =?utf-8?B?QW43RjNDYnp6a1gzUUNxREkwY1VBSWttL2xKbVl4cC9RcVYxSFBmUS9RaW1n?=
 =?utf-8?B?RUUxYUtKYjJpVlJNOXh5c0RnNU9GdlFKbXhjTlVIczZzdHkxZkxDaUhHODZH?=
 =?utf-8?B?NWdaTjQ1eXlrYWx2bEl0OEl3WXoyMURmQTdmRWsvT0F1OFpPdTBnd1J0TnA5?=
 =?utf-8?Q?Fg6RL6g93tUrqOfU=3D?=
X-Exchange-RoutingPolicyChecked: SqxrWlka2P9+d1kSWOlS0caL4eNtRCV2H8DIXMDRcT4vrayL+IOs7K+e4JZkLFeTD4weos5HBwaqJxTRPStfEGcnB7NfINlkIlqv/hAbhFZ2XzH/A28BQZjxP6lgZ12r/8G794Cgdm55tzUDxz7lP8eLsLI+mAJL0F+4ZqNcaAcDOLhWMQERP4dvoOcLN45kLOeBToDXqQpEqjiL8iWxdwc+1p7S/KIibw7H6jbikvjX01Tm+2RBi+jgP1c0ITcixsFtVAaQT/u6esy7o5gDnCdGIP9oGkTXcpa1bQu/d8HR+eXGmoqWRMkUxADjQTZcJolLIX3jPsEvQuVLgm/XOA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 40c27a35-0fed-45ce-e1c8-08df54c6b9d9
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:01:00.9776
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rdOySkUlS2mfMSDDi/dgH0wgXA3FC9slnhSrJRCSitPqmnVTOTWbs2ndFAkO/Z64HOT1oJnWwlUIfiYKOQYmDZNz88vS7yFGOfdY5Jj4uZ4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7382
X-OriginatorOrg: intel.com



On 12/7/2026 7:40 AM, Alex Guo wrote:
> ice_get_media_type() translates the PHY type reported by firmware into
> pi->phy.media_type. Commit 24407a01e57c ("ice: Add 200G speed/phy type
> use") added the 200G phy_type_high bits (ICE_PHY_TYPE_HIGH_200G_*), but
> did not add them to the phy_type_high switch here, so every 200G PHY
> type falls through to ICE_MEDIA_UNKNOWN.
> 
> On an E830 port with a 200G link, phy_type_low is 0 and phy_type_high
> holds one of the 200G bits, so the media type becomes unknown. As a
> result ice_get_link_ksettings() reports PORT_OTHER without a media link
> mode, and ice_set_link_ksettings() returns -EOPNOTSUPP while the link is
> up, so the speed and advertised modes cannot be changed.
> 
> Map the 200G PHY types the same way as their 100G counterparts: CR4 as
> DA, KR4 as backplane, SR4/FR4/LR4/DR4 and AUI4 AOC/ACC as fiber, and
> AUI4 as DA or backplane depending on whether a cage is present. This is
> the same omission that commit 2a6d8f2de222 ("ice: fix 200G PHY types to
> link speed mapping") fixed for the link speed translation.
> 
> Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> ---
>      
>      Similar fixes:
>      - 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): the
>        same 200G types were missing from the link speed translation added by
>        the same commit.
>      - c1eb3b6b6868 ("ice: Report AOC PHY Types as Fiber"): AOC PHY types were
>        missing from this same switch and reported as unknown.
>      
>   drivers/net/ethernet/intel/ice/ice_common.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_common.c b/drivers/net/ethernet/intel/ice/ice_common.c
> index 90e01eb49ea2..ce51f74f2535 100644
> --- a/drivers/net/ethernet/intel/ice/ice_common.c
> +++ b/drivers/net/ethernet/intel/ice/ice_common.c
> @@ -605,14 +605,23 @@ static enum ice_media_type ice_get_media_type(struct ice_port_info *pi)
>   		switch (hw_link_info->phy_type_high) {
>   		case ICE_PHY_TYPE_HIGH_100G_AUI2:
>   		case ICE_PHY_TYPE_HIGH_100G_CAUI2:
> +		case ICE_PHY_TYPE_HIGH_200G_AUI4:
>   			if (ice_is_media_cage_present(pi))
>   				return ICE_MEDIA_DA;
>   			fallthrough;
>   		case ICE_PHY_TYPE_HIGH_100GBASE_KR2_PAM4:
> +		case ICE_PHY_TYPE_HIGH_200G_KR4_PAM4:
>   			return ICE_MEDIA_BACKPLANE;
>   		case ICE_PHY_TYPE_HIGH_100G_CAUI2_AOC_ACC:
>   		case ICE_PHY_TYPE_HIGH_100G_AUI2_AOC_ACC:
> +		case ICE_PHY_TYPE_HIGH_200G_SR4:
> +		case ICE_PHY_TYPE_HIGH_200G_FR4:
> +		case ICE_PHY_TYPE_HIGH_200G_LR4:
> +		case ICE_PHY_TYPE_HIGH_200G_DR4:
> +		case ICE_PHY_TYPE_HIGH_200G_AUI4_AOC_ACC:
>   			return ICE_MEDIA_FIBER;
> +		case ICE_PHY_TYPE_HIGH_200G_CR4_PAM4:
> +			return ICE_MEDIA_DA;
>   		}
>   	}
>   	return ICE_MEDIA_UNKNOWN;

Thanks for the patch. For completeness, we should probably complete this 
out as well:

https://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git/tree/drivers/net/ethernet/intel/ice/ice_common.c#n78

Thanks,
Tony

