Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834063;
	b=gPVmGJ3RdLXFg8xoUW1edZ/vf2jdY+PlSva3zocKk48bNf5PwxqKxvmfTJwGkFS+/LDK
	 d2VsMiPgfp3lUfDmo1Ei/JNk29fnL+WfvcAyxiYgh8qSFsv5ot/viB7O4VRHce8IdFX+F
	 baTiS/Z6VvVy+5N2+PGYXwpwmYBH6A80fWdEhitKFZHJj6xRomlstdCMIf3kSUWq8cCy6
	 ToLTXlDZ0mZTGBoWqBIGh0S6C/OnGlnmRhIYSDXV5ZXMAcj8scgmbI+r8XlrlsJI8cwU8
	 X+86VrR2Bpk/NNKCNcouZLy/JptmHEbf2H61lRPaDeqqKkrP+ErT3MBa9CWkVrq2dmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834063;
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
	bh=sQsx5SR0uyU3YXx58enMW7xzncV0sYva5Q0OV3tOCKY=;
	b=ilsTBAblrGRSscUJoq8dyU/U6iynN8DHzDTVk5UAb/Q+6LG44KEbek2LGAOMHaJaRuXk
	 CGbfRW2NIcbEZnP9juhpmDeIx9EPxHtq4hS+Kzw/qHwleuqyL0OHhL2hvStZgVvrIJCqp
	 yJJB4DHB/NRx9UHhZiQ2epuNSPriNQqCTDQhxdwuANBuqFhxB0h0zvpA/3XF+vJ9lviWz
	 8Q5CELVUyk+IZoc1CsU3Pp8ubykdyPrlb+C8JTBdD/qHD08V/XkrHPlimX67et3e+/xSA
	 NymkNIbkf0EzN17Q78kJw77M0IyhOyx+8UqFwMs98OPhERPSY6HkUFeEz5NG1rjDhRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="SuM7JWE/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE737606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE737606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SuM7JWE/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796834063; x=1828370063;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=SRoR9Vr67K3+TYS2pkwmvTlNOtBgL03xLjMfZ8Ka18E=;
  b=SuM7JWE/FyXXV/kKGEhavTNxNrDSu2WPHcl2h33IricjuZUoIogHOSrC
   P2sfk1SJaJC4UARsx0sAfZDPWk1AHdf8ZaOmnVGr3q5R6vp8ZzoVbIuTg
   ZKbxKn1ZxqvXoaQxP6iH4qQx578mRotRO1lxrD9HLrKj1eG8lc77Bl/j9
   fENtM1dTqo+l3loJbUYHJ7llYOqXYdSFwkJyEvSNcOWewWWhxswEbRIi0
   57+3k6/fMuEgrNPcOA921vTJsbI/UCi3plQxKAUzs3jgAwCQQuZVEcHJ2
   A2FSw9hu0nLkLbU+u+e0faY5641n8KKAz0uPaAmq2DbKEVcis1HaFydjj
   Q==;
X-CSE-ConnectionGUID: n2UNs44xRV6zR8yuJAmCew==
X-CSE-MsgGUID: 3oHqKapRQhubn3Sa1OfYQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="569307"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="569307"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 08:34:22 -0800
X-CSE-ConnectionGUID: ir7v9ROoSiO9/34XYwB8bQ==
X-CSE-MsgGUID: HHC4OLEyQVyna4gImyBBkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15336216"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 08:34:22 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 08:34:21 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 08:34:21 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.6) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 08:34:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K45Dv5768L6ZE+4x48qiyt8m9tfJlTSyeJVATxmyMzfwpJYz2inZcxJp8IFiJox8dzJc1yAxo2upDP9+J0RLCqBVqejlfGywTn7VSLo5lSkVGeDFpy2o/YII8GTbyBLBSRZWK2gUvOj2+CQNUvLwNvDsiQweSI1l3ougvbKC901IwSj4QaaDATHlNWi1vSTCaQPsi5jKd+u6tKfS5l+ZfP2podr9EqlteOvyfHb2cxPMTFzPLjlKEGG7g5PS06SAauTehCnL0P2DATLSuYRTS2C3uaFZCSX6HOGrm7K/vZs849Qi3fcLv+HFbxghAbgW1F1ZZrrb2eynQcHdZ642ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sQsx5SR0uyU3YXx58enMW7xzncV0sYva5Q0OV3tOCKY=;
 b=FatojanoLo6OIHWMbwoNz5gSXlXnJTEkhDwk5upCOJyEJy4grAW8Thp3A9L5nSszT2mF3E8IYbPBdWaxtZXMFj1ITPEyOkTx0cwUyKJotm8Mt+DT0LcceFPvl1K+QXtnvEAyEkLbhogz/bW5mz9Qe8Uvha8plD8UDxfWcgEiCeDnztZPxCeN+4boPKX69/IABVq+oYzg3JmMqJwdA8RxmYwG9TLpI1e4BzKp1kU7LNDD6GIaNbOelZmIeKaKg1+k5ICTS/9fNVIYkLH9Nmv6lNCB/vBOejzDRIciY19PnUblvvt9mwNHVdTZAYBmalkoZ4Kcq1TMIt8s4PFFnMzDPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by CHAPR11MB9656.namprd11.prod.outlook.com (2603:10b6:610:2fe::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:34:19 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:34:19 +0000
Message-ID: <206ab69f-a1a9-4be8-8d52-b4c5ef1613ff@intel.com>
Date: Wed, 9 Dec 2026 08:34:16 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
To: Ben Horgan <ben.horgan@arm.com>, Ping Li <leeonion.muyu@gmail.com>,
	<james.morse@arm.com>
CC: <sashal@kernel.org>, <andre.przywara@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<fenghuay@nvidia.com>
References: <20261022062335.758832-1-leeonion.muyu@gmail.com>
 <2f70c83c-b009-4c55-a021-c0a31ef02057@arm.com>
 <d9f19728-ead1-4fb0-bfab-4c775c2c5409@intel.com>
 <1e8be796-6648-4e57-aab3-79f8bb680ad3@arm.com>
 <f9cb20db-41a2-400d-bd41-15a05eadc1e2@intel.com>
 <977141e0-02cb-4be6-a413-aff13e9995cd@arm.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <977141e0-02cb-4be6-a413-aff13e9995cd@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0122.namprd03.prod.outlook.com
 (2603:10b6:303:8c::7) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|CHAPR11MB9656:EE_
X-MS-Office365-Filtering-Correlation-Id: 7829132b-feb6-43d5-5534-08df561245b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|5023799004|4143699003|11063799006|261009223027099003|22082099003|18002099003|261028144727099003|261102123227099003|56012099006|10067099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: hN5oO+9CudJQgMMog+8/5NaSw/BGroP3RiLFlAJm3j39m0wUY9odiC6btVP1QEbxtsxJKBhIbacixq6A8PMJujURLQdcvehcfpf2OGz7JqGiR5DPTr2wMBi9skb/I61KIHpMxHHkgd8OTJcZUlbQrHYMjMzw4vQDiImddIazOKt/8stN9rllUSKxPvjJ8RIgjcxKcJwZJYJEHSag16K95xUEetrQSlXU5kbvx0pP4lKJql43CdOZF+MqK3Bdmjfd9p5ZfbxOhoFWGMiw5moFHku2tAl7CUiElk7tbKdmzD0lRVfv7yg5/LgNv6y6b2L5NQwS/UmgYS0TPwR3Si3CTxBIoU/gbTatOWc+53MRj4548IoIa17Cx+kaVlvqT9TiuoiqznvK/nyX2G5c7bxz2BiJ9p91dJ6hKpB83y7vOG7ilPbmyvc9WHUKSRpLAS9Azt3gZ/H2rGSb4Xl8gOoc8qB5/M44EFo2hAj2auLh/VYYRci7nGB3rnlkU0DRTx9Pco0QVxPQUoR01ghyMpS0H8j5xU9MB9jY90WLby7RALKzSUSKlw8PMS4XnigqYEKYkSmuLWkUV3S5BiwrAuJkrWz+BElUyCP474GI8WHBPJYX7TzrYEAB3eAB0nyanXHDWztrMsanAusjAVfHi4F2w27n/uMGSVtaF4lUn11qLog=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(5023799004)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(56012099006)(10067099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RFVNNnVVWWlRODlhYlBWd2cwK1BPWnNNaWcwMGJpTjBRRlNpN21QUThZRkJl?=
 =?utf-8?B?bTJUelE2NGpPOVpTQXcvajVtcXI1RGwvRXFrbFdiaWw4M3lDckd3cnZYK2Zi?=
 =?utf-8?B?aFh4V0VvdDJYekhncFozY0tEcWRGVFZQWXlGczRBeGs0NENlaGN6d05rMEk3?=
 =?utf-8?B?aFFCQnowUVZrWVlDSTF1UVhscnlYRCt3UlJGdjcyZFZ4RkNWUmY0bUR3TCtZ?=
 =?utf-8?B?NEtRdzhweDRKM3JPVlFvY1JET1doNDJZd2pvMVVmRWlBSEhyL1pmL3hvWm1y?=
 =?utf-8?B?V0V2eUdENjZmemVIM3RocGJER0lMSzFnRlQ0WU9lWXdOVVlpdSsvT2h1d2hQ?=
 =?utf-8?B?R2t2T29EcWlQNTFLU290aUgvZ09CbUNWZ1FvMXh0Q2JFVTEvbGlXMXNqYnJS?=
 =?utf-8?B?RlNyWENJbVh3Mld0eWZLN2x2UjNMdnV0L1BBSE1iM2FFS09ZRk1xcWxOemMr?=
 =?utf-8?B?R2haZHkwZWl0eE5WRlBPZEFJTnh6VTJ4Yi9MaXpTb3hsVXhBQXlSeHpjbEtm?=
 =?utf-8?B?WFdGbG5ETU5TZTNpaEdZNWR2NElwUjVRVU9VcWJpdk1wa3E4NE9NVEFodkkx?=
 =?utf-8?B?QTIvZWNTbm5PMCtteW5uZWxxV21LMEx0N3lLRnRCY1VINEFVUFhDbUJueklD?=
 =?utf-8?B?S3pVNlFJRGl3MTh3T2YrdDRFelhTZUYvN2tUMUQ1MU9KR0pTdXk2d1dsV2tu?=
 =?utf-8?B?dVpYclNFc3hldkk3eTg1aHpOT3FUNjRNbDRVdkpKazRKNEo5N0R6L0k4bHBy?=
 =?utf-8?B?R1VEQmJUQUNSV21pWVFrYW9Fa1BTdFBoVWJzNEZSN3B4U3VYbFpzTUxrQ1Ix?=
 =?utf-8?B?T2RDdzhZSkg1SWpYdTZTZW42Qmpidlo3cFhEWml2emFxeHhFNWlvekhYZHdy?=
 =?utf-8?B?Zk9WaHA2dDhoRGxnRGJTMnZyclE4OG5Fdm5iL0tMTHdad2xnN2N2RUZmcHpv?=
 =?utf-8?B?aEhUTXZHL3VsUmxNUEtaS3gyUGkwVmF2TlEwZWZBdy9ZSDB1YzVlczBFVUpX?=
 =?utf-8?B?NlJEdng1eUZtTVYxWTVGTU5SZGljWWRPd2pkRVp1VDRWN0VrM1Q2Y3RIeWg2?=
 =?utf-8?B?MHJ3T2FjL1ZHcDgrV0xxOXp1cnNnQ2FUR215cDZTSEp5QUtObHVKM3JCMEl6?=
 =?utf-8?B?V25ONHJqTFdta0FGUjdSZVJ5RmYvNEI3eVpmSUdtdkFIVkNDbGMwNW1mU2hn?=
 =?utf-8?B?MHBlRGxFSnA3ZEc4Y1pKZzBpQlBhaTYrUkoyd00rb0VJQTZSN3daOHZYdDkr?=
 =?utf-8?B?QUR3anVQUFVWdy82dVR3WUYxT0hIcERzUTFyRmVlNlluZk1XZGVtdlcrZi90?=
 =?utf-8?B?SmlmdjZ3L2Z4d3ZkTU5vNFpZZG5QWGJLWWJ6TE1pU0RKYk5Yekt6d2xlQmxD?=
 =?utf-8?B?eUptMmNVTUNqWHY2QW9nZXlBWElMZm8xcXA2L2IvcFg1T3pTU0JOQ2h5NndJ?=
 =?utf-8?B?ajhaZmQzdjNCZzg1TUtCdDJJQy9IUmg2dUxtMlk4LzBHYmlUd1grMDVRQS9k?=
 =?utf-8?B?L2RKTWpIanpIV01HMkxlRmtFNzVjb2VFcGNCQkRwMkVrTjJGWmxDa3Z4T1Vo?=
 =?utf-8?B?VWpOSERZOU9NYWJUbkVnNTB2WUJINWlWdDNPYkNzN0RxdVhBNDhWRGo1Qmh0?=
 =?utf-8?B?OGF0c0J2YmN6Q25PQit1Wit1Y1c5VlQ2RjhnRFRkR251eXp5cFJuWHBuVG9D?=
 =?utf-8?B?cE5ncFgzOGQxZUxLZWhYcTk2aHdiSDA5dzVQSkFIbE1DV01rSFRvTS9QcHR6?=
 =?utf-8?B?M0ZvVkx2RkhpUHFpd0tjcktCNWZnTUJPUTMwR2FHRHRVKzRPMklIYllGWmRQ?=
 =?utf-8?B?bU9hSVdBU3FZa2xCOVcrVVhJaFFTZERlMVZxSWM2OXRGMnFVcW1MNVVLcXVV?=
 =?utf-8?B?WjVCMEwrZG40eWFuSUR6VmdLZlZIVG1UNzd3LzluTjBDNENTallNL2NHVVB4?=
 =?utf-8?B?V1RkYU9DU3NFb1ZVdXEwcGIyWmk2ZFZucjQxVStQd0ZKWGhQajYwc1BYL2tw?=
 =?utf-8?B?aGdZLzRETTFFaG52T0FpU1p3bGtaUHBJcHRYeE8yWnhwcGpMSDErQ3ZGMWhj?=
 =?utf-8?B?ckdrTFA5RUdlM2p0b2JhbXUzNzg4Y2Q2KzdqcUhQSDhjOE1LMUNEenRxUnU1?=
 =?utf-8?B?YW5Ga0RXSG5ZQWpuQS9PNjArYWhkcUdmdlROcEI3ZS81Y0hZbXhDU0Zhejkr?=
 =?utf-8?B?NmpPL0tQbXlLRkJhZFhBbVBGWHNNSklBZStmUjg4dU50cHUrMzlNZVJ4VnBk?=
 =?utf-8?B?aWR5WWtVWDVEZlVpWmtmWi9RSVNmcGh5Ti9GUjZjWEVnRGRsU29iOHc1Z2hs?=
 =?utf-8?B?cEcxVlNTU2FaTGcrUEo3T1YzY2czQUFLL3BreG1nQmR2d2IzZWJ3M1c4eW5Y?=
 =?utf-8?Q?1acCF1zl2BmlRF3w=3D?=
X-Exchange-RoutingPolicyChecked: KBpguF3lIdimP2k+Hs4ye8PSR6/BSilxPDm+fgvs8iASeLJQZzaEzfN7E5CSX7k1vsdUC7XPVXqQ6azSo0D7uo5corRLy5Fg+CIyWYKaoz4H7X/RCNr6h/PDF/MN+DadwiMSj0jIoP0lPAQTBrcL1TqyXGzp/neViyYWiRZskHhykkAvtkDbv0MrFr5fQChvlTuRF9SlwILg4uiwlywre+Sy8jUkieLQiCoBka/8qxs/ppdpr/amSGgi67/8ToztodKKPf7q+2TrVeFku0toPMfoJsTOhSfoiTxH0Ud0y9UsnMbyexTbsPuob6vefLIx3BtvyBJw8Uo7yaRcHWUNKg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7829132b-feb6-43d5-5534-08df561245b3
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:34:19.2315
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WEkbXmoiHail0SvZ/TZ0Jl9AS2CqmY3m9M4ygbCuYsgEYGEsk2iUXvTQI3oBAR4BtBmNsFX2ekOeQwGc3T1YVeiiWtlLUIdAn0Ry7Kt++34=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR11MB9656
X-OriginatorOrg: intel.com

Hi Ben,

On 12/9/26 2:24 AM, Ben Horgan wrote:
> On 08/12/2026 21:34, Reinette Chatre wrote:
>> On 12/8/26 11:17 AM, Ben Horgan wrote:
>>> On 08/12/2026 17:45, Reinette Chatre wrote:
>>>> On 12/8/26 8:52 AM, Ben Horgan wrote:
>>>>> On 22/10/2026 07:23, Ping Li wrote:
>>>>>> The mon_sel_lock guard class reports -EBUSY when the lock cannot be
>>>>>> taken, but every other failure path of mpam_mon_sel_lock() returns
>>>>>> -EIO.
>>>>>>
>>>>>> Encode the error with ERR_PTR(-EIO) in the guard class, so that
>>>>>> ACQUIRE_ERR() reports -EIO as well.
>>>>>>
>>>>>> Suggested-by: Ben Horgan <ben.horgan@arm.com>
>>>>>> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
>>>>>
>>>>> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1] I've reworded
>>>>> the commit message to include a possible user visible effect where resctrl treats unknown errors as
>>>>> success on monitor read.
>>>>
>>>> EBUSY sounds like a temporary failure. rdtgroup_mondata_show() translates EIO as
>>>> "Error" that indicates a permanent failure while it translates EINVAL to "Unavailable"
>>>> that indicates something that can recover. 
>>>
>>> The mon_sel_lock can only fail to be taken if the MPAM-Fb interface is being used and the call is in a non-preemptible
>>> context. This should never happen in the existing code but the error is returned to be defensive against the callers
>>> being changed or a new interface to MPAM being added. There was previously some consideration of using a perf interface
>>> which would likely fail the check.
>>>
>>> Given this do you still think a error other than -EIO should be returned for mon_sel_lock failure? If this is thought of
>>> as being called from an invalid context then -EINVAL makes sense but if its thought of as broken code maybe -EIO is ok.
>>
>> If I read it right this patch modifies the mon_sel_lock guard (ACQUIRE(mon_sel_lock, ...))
>> but I do not see how it reaches rdtgroup_mondata_show(). From what I can tell the
>> monitor reading code (mpam_msmon_read() -> _msmon_read() -> __ris_msmon_read())
>> calls mpam_mon_sel_lock() directly and __ris_msmon_read() sets m->err = -EIO if 
>> mpam_mon_sel_lock() fails.
> 
> A human hallucination I'm afraid. The ACQUIRE() is only used in mpam_save_mbwu_state() and mpam_ris_hw_probe_csu_nrdy()
> which don't return to resctrl.

Only until a series of MPAM consistency changes that switch mpam_mon_sel_lock() within
__ris_msmon_read() to the ACQUIRE(). This patch indeed prevents the resctrl filesystem
impact side effect that such MPAM change may trip over.

...

>>> Is there a reason that resctrl treats unknown error codes on monitor reads the same way as success? Would you consider
>>> letting unknown error codes just return 'Error'?
>>>
>> I am not aware of a specific reason, I suspect the handling is just focused on what
>> x86 was known to support at the time this was implemented.
>>
>> Returning "Error" for an unknown error code sounds fair. That should not make the architecture's
>> choice of error code matter less though. The text displayed to user space is the only indication
>> of error encountered by the architecture while the syscall returns the resctrl filesystem error.
>> The architecture should thus ideally continue to pick an error code that maps to documented 
>> meaning that fits best, more can surely be added.
> 
> Understood.
> 
> One other thing is I noticed about errors is that the mon_event_count() discards errors when reading monitor for a
> control group which is fine if it's for new counters that are effectively zero, as per the comment. However, if an MPAM
> error interrupt or MPAM-Fb transport failure happens during mon_event_count() then the counters returning an error are
> unlikely to be effectively zero and the value shown to the user may be lower than the previous value.

Stepping back just to ensure we are talking about the same thing ...

mon_event_count() returns the event count of one domain belonging to a resource group.
For a MON group mon_event_count() returns the current value of the event for all tasks
in the MON group. For a CTRL_MON group mon_event_count() returns the sum of the event
values for all tasks in the CTRL_MON group _and_ all tasks of all MON groups associated
with the CTRL_MON group.

When reading the event of a CTRL_MON group without any MON group then only the CTRL_MON's
event is read and no error is discarded.

When reading the event of a CTRL_MON group with MON group(s) then resctrl returns
success if _any_ of the groups return data. In such scenario only the successful reads
contribute to the cumulative count though. Are you seeing different behavior?

I do not believe resctrl uses a count when resctrl_arch_rmid_read() returns an error.
To handle errors resctrl uses the pattern found in __mon_event_count() and 
__l3_mon_event_count():

	rr->err = resctrl_arch_rmid_read(rr->r, rr->hdr, closid, rmid
					 rr->evt->evtid, rr->evt->arch_priv,
					 &tval, rr->arch_mon_ctx);
	if (rr->err)
		return rr->err;

	rr->val += tval;
	
Above should result in cumulative counts only using the results from successful reads.

> 
> For x86 could resctrl_arch_rmid_read() return success and set val to 0 if it knows the counter is new and effectively
> zero. This looks to be assumed when RMID_VAL_UNAVAIL is seen in __rmid_read_phys(). At that point mon_event_count()
> could stop ignoring errors.
Are you referring to new counters assigned via mbm_L3_assignments? I do not think
MPAM supports this though. If it is related to new counters assigned when a resource
group is created then resctrl sets a flag (rmid_read::first) that will result in
resctrl_arch_reset_rmid()/resctrl_arch_reset_cntr() arch helper having opportunity
to do needed reset.

I do not think I fully understand the issue you are describing though. Could you
please elaborate where I missed the point?

Reinette

