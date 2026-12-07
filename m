Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667271;
	b=l2OHWPnPd8AWbxQoi1EF5IR6y0doI2v1zSsibzTPCNvGPnNCISq1t46S4UTuaLXiX2gD
	 vkl35ds7LiSzJPtk1o/sMGvRF/+uqPM5MNNP4sZhwXdeBDl2IM+WceVvMK020uE3MyfnW
	 cpl8cSF3bFwswwU9tITfAx6O7vfUcSKMJ/HNfSqIcCWl9Tt/UwOhX17T9LiXEcVuz04RA
	 RVSLdPPUd92IJB0gKv1UULlW4irhxFAPWKg1vzP7LLAxIfejhVtHVCZR51n4zm5vSarjL
	 LhyxUQnSTIlucbTcAZc2C9DctCVBzzQMohxzQaYx5Mpk1ZcG6/MUibXn/7Tx07H1K7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667271;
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
	bh=hsDJSnOZzcWfu0WqDwbvb2T02dg4AopiKxqsVPSCFPQ=;
	b=B1bhzvn4XcvIjiR3RzNGj7tB76d1KrtOZvJwD22y5MhZ87YbE0KI1A6HqcKLf/uFqnn3
	 ZmpfB/uiCzpKcwRh2HnCiVHTG38roTB+dUBVFBUvZzdU9Rg+xO/wW6U7pfSJhsUIZiDKf
	 v6O7jwxbeSKCoEiU/6pO87E2BzRc5Vflc6yDytn6cspFkQ3rvhDgFkrS+Wkd3DKzu4aDU
	 6ymj7uDWhftAZeGWU6D7+4tzK1bypg6DHz5h7W3sXfnzQZWGoxnik9RcF22t5lzlR78Hd
	 C/DL5w25WBa6ku1IYJOfSfM8LMMYuj+4fN1vVEl6JJ09VPazHPYH1YzqtRiQYKwNXfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JMsWbfO3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A7E606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JMsWbfO3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796667271; x=1828203271;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=hsDJSnOZzcWfu0WqDwbvb2T02dg4AopiKxqsVPSCFPQ=;
  b=JMsWbfO3aGXpEID1EFCxMJv4F8vbso6sGxRb78aDQTxKauIgXPjFsJKW
   IqWr/UB6HJjogP3zNLXuh0533qOFpIwZe52LPV0vxjS4CaEulnLSiITzU
   FsKi+vMD8w35WvF9UzO4NYViXnGeaRBv+blLuybZk1iL8SOFxwbjTh8M+
   bDfLjLv9+bvdh41r6xNKAAWLFt0Cvm4/Wrib7FJ0qQEoj9aXRj0VKG5vD
   j0az2XuvN9gn0svGkksmXKsGBk9pGfeE7E4VN7R62l1mkc8Aiih4TZqKZ
   BG/hyRd498jVQLB7pgL+CEHEylFaUFnMQIbrm38d/9tqmhRACWcwHOO2u
   Q==;
X-CSE-ConnectionGUID: TzM7nyuDSuGTRVOJpMeFog==
X-CSE-MsgGUID: A6O+ZdrOS4Cmcrfkctf+Pg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5638310"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5638310"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 10:14:30 -0800
X-CSE-ConnectionGUID: 3qYj7ATNRGm5vLo/gp7EMg==
X-CSE-MsgGUID: R5yY2s10RkytTydhcFktng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6224244"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 10:14:30 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:14:28 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 10:14:28 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.50) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:14:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Uv2hFz0545yrFOTk33LIDey0+gzodgsvnEdIQiRL3x7oaGzLghcU8gKehFFcESx3zA9W4E9HxlgSnnK6rPyonu28RQIoI6QR3+YmWEhKz41UPBNnbsFLeg0TjABt6ncBVnktvk8nH8Aa8RzP4wljo4mNfRClWjNBp6mk9wnZwK8iVw6cVt/cADjL3Zdnf6bOVY8ECc1LJ79RcBY1d42LpR1dlGP4BO/BtyIF5fgoSubCtCemQYyUoFqF8cSYy47eL0l9v+rNKOE0c40nERZPK/iD4qDwMSfuuxASmgubEp+2F4LBS6aZj4chV2lq57ziK+RVCJIIKw+xBxayE1VXmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hsDJSnOZzcWfu0WqDwbvb2T02dg4AopiKxqsVPSCFPQ=;
 b=j7wCYYOYoj+1/tVKTsmvIPdE1wi5m6HwiIqIlNDLzGaMmbeh4snL/2R98gAWvbympL0EJCpImYIDFk5CGSc3IZD1A6GTshr4hWqFh513XOVs9KBoX4UumLVR+fhHS5iK23ckuYR5dq52Zz5OydnUku6Tn+Io8Q8qpWBxFQje8+0y5jFyRmrxFRjNkEUq5+GXXNzja938xiU899PWMiE5Ieglv+XAr2pgAmZNVfWQihNs2/ZFWrA7JEL4DwukF+H2GwUMhZ+KPSQFmpkaKrSdp8jW2FYFW432Upl+CSNDN3L/I20o3BHEFxlKk8jwJpYCwGrelRsvpUEafO8VHDqWSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10) by IA1PR11MB9517.namprd11.prod.outlook.com
 (2603:10b6:208:5b1::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:14:21 +0000
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de]) by CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 18:14:21 +0000
From: "Luck, Tony" <tony.luck@intel.com>
To: Hungyu Lin <dennylin0707@gmail.com>
CC: "Chatre, Reinette" <reinette.chatre@intel.com>, "x86@kernel.org"
	<x86@kernel.org>, "Dave.Martin@arm.com" <Dave.Martin@arm.com>,
	"james.morse@arm.com" <james.morse@arm.com>, "babu.moger@amd.com"
	<babu.moger@amd.com>, "ben.horgan@arm.com" <ben.horgan@arm.com>,
	"fustini@kernel.org" <fustini@kernel.org>, "tglx@kernel.org"
	<tglx@kernel.org>, "josef@toxicpanda.com" <josef@toxicpanda.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"fenghuay@nvidia.com" <fenghuay@nvidia.com>
Subject: RE: [PATCH v2] fs/resctrl: Use open-time credentials for task move
 permission checks
Thread-Topic: [PATCH v2] fs/resctrl: Use open-time credentials for task move
 permission checks
Thread-Index: AQHdeM2oSm7q0583qkChoWAiSFfYJLdNazkAgAAMv2CAAGBeAIAEIROA
Date: Mon, 7 Dec 2026 18:14:21 +0000
Message-ID: <CH8PR11MB403433BF184FEA13E3F05C32E5FC572@CH8PR11MB403433.namprd11.prod.outlook.com>
References: <20261120090022.44526-1-dennylin0707@gmail.com>
 <CAGEkeHcFgMC52C6JTvFNvf764u1Ywk=4wRF8+CX4nhLwEkO5_g@mail.gmail.com>
 <CH8PR11MB403433CCBD723F063E78BFFC25FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
 <CAGEkeHcBWzb_R_sZa9-knUn2H802WQpzhdqOJnj87hkB3o7e7A@mail.gmail.com>
In-Reply-To: <CAGEkeHcBWzb_R_sZa9-knUn2H802WQpzhdqOJnj87hkB3o7e7A@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH8PR11MB403433:EE_|IA1PR11MB9517:EE_
x-ms-office365-filtering-correlation-id: 75ff11f7-ce71-4798-28c4-08df548dea8e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|7416014|23010399003|376014|1800799024|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: gmBlLymSlnJjRH5vikCrXWFoRB8GqxjdyByBWVdMObqNL64cG0EEqOH+8KszSJRb4QgVAp+K5CM07a5ftis1m/7sFdtsHKLgo1uuGEopj8JJRZpfAw9tVSfLcnz9bRznoyyniejIJeZk4GwJnv8VkrkBK7h29KSRxoce0fvTqAres0rc7W17+R1Pw7rY++17SWBvVWR5YW8j7G8+jadLQfCXS6Kk95ikPgEx7a5VLCSqo5RjrIrXqCO2u4LsNlFjGXJYYlyu/l7JF2OaDIxvh6cAGsH8QdWAWGgaWW0mbIEEiNIhzHhp5tt0d8CShWfSQXZN8ri/DZY5IDezNVdw8OG56H3T3wB3ysh4/Bac1SF+1Sb1JitD03ZWdZ0dr068lWGAPY3Dg4kdNPgTWjG3HknPWlBsfq3XxHNpC+Odk4nYsceckovb/tzWAZP2yGMYspIdtavvOrp+Ms+rAEX4YSrPgCSicX/7H/69xVp97hFUbTItMdlCJIwaZPnKOCY0daq8Ltb5BLuaxHXKvL1zWKi22l5M+poR7M6P6uTtF/Put41BmM84Oo+66prLIKFhk4ag4wrVtwfG9FcY4pczH7BaVxYL7Q2j5OphKVx5jv++6uYDIxNV3auejSsNfy/U3ch2xGgnVNq96O+wuqKBmwgdt5wGbABvf/XMgFZ3G9aNGPGT+MJ/YX3coIg0KF//7DRkHhM0LnKck3l7CwIeWOHh6fAVNf0U6VF+/pzAri8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR11MB403433.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bS9QOFhwRzV3RkhNbEZZbTE1dE80THR4KzNBcXdqZnRpdVZONDMyeWRzOERP?=
 =?utf-8?B?WlQrZUFCWkNmeHBUNHVVZXp4RGgwM1JXYmtGRTB3VVdmRGQ3QWl0MWVOMFFT?=
 =?utf-8?B?aWZjV2ZyOVAyVlVQbDNHcUZzT1BiWS9aK0loa2xrYUNrdWhOcEcwV3FtUmpx?=
 =?utf-8?B?UUVVdnNZaTJuOFFPbk1FVm4vci9YYzQ3T2JSNmcvaHlHVGNBT0VmTGhlbWdF?=
 =?utf-8?B?ck5hWDhxS2NaTUpReEJaaHVFaHkrYkdPQTVZaFo5VU1WdjBoQ3NDaWhsZWNw?=
 =?utf-8?B?OVJkQ1UwRkJ3Q3NYdUxCaTZyOGFWSGc4ajBQWVl5WklPbENmdXEvKytuVi82?=
 =?utf-8?B?QkExV3IrejhYT0wzUUdDZUY2RjRzdzF1bWdpblpyL1orSGxHK1dPQUdERXNG?=
 =?utf-8?B?SE5nbm1VTk9WRVAwandqN2dNaDI5OCtpUUV1bURLVHhmTXpnQkxIV1YzaHZa?=
 =?utf-8?B?MHE5a2RLQzJGbkpzSkRwYkdNVVl3SERvUnVQVTUwSzczTUwzWEFaU0tsYlN5?=
 =?utf-8?B?a1k0RUkydmtjd0pOL0Y3WkgvYlE5QUFBOHU5aHpJWVd2S3NkNnZESEsreUxQ?=
 =?utf-8?B?ZGxVK3lCMzFwVW5STCtmRnU1RERxQWJ1UytoZ2lQa1NsZ1VhRDdDNjNkNWxF?=
 =?utf-8?B?YnVYT3psa1daaHozZi9TdTM5WU5pS09aWmYwd1lFYW41K2hidVoyYmNrU2Q5?=
 =?utf-8?B?V1hmUW9zZlNUdm9YQzNidlArZHpWc3FIVUR3YzN4UnE4SkZlVW0xelBOWlJr?=
 =?utf-8?B?WEQ0OXFsMXFLd1FERkxuWXllZ1BjV0Ntb0RhWG5pSkJ5TVQ3ZFl6U3ZOTU5a?=
 =?utf-8?B?UEt5TGpLYzk5WGt0KzhrQWVLY3ljTjlpNUdidTl5OFhRVElFQzV4MUpNRWxZ?=
 =?utf-8?B?T1FpaVVwMHRnT1l3MmcxQzE5cHlxNGY2QWg5VFB6cUMvY0lQVWNyWGltUDlt?=
 =?utf-8?B?a3dyU2s2RDRPM0YvbWNLcGVqNldmcy8zaEpsR1FBMnVWMzl2NmxDMjFETHJM?=
 =?utf-8?B?NHVCT1pwU3FnQkpyZ0d1MHBJTkNhdTNwTmU1UXh1em1KNHh6OFJndjc1SUdp?=
 =?utf-8?B?OUxzd1EwVG8vQWdMaVZIZkxNSUZiTHNUNmpEV0JwekIvRmxWajRTY1N4dkpO?=
 =?utf-8?B?RzBpNWRiRXN2UUNmQUZhM0NsYnk3NjgvOFdPVDFGSHpVeHA3MTMwYkRjNklP?=
 =?utf-8?B?SklGS3RMMmlJZjZYUW10T3ZvZEkvYmp6VGxQUlRqK0hjSncxZHk5ekY3NzFt?=
 =?utf-8?B?TlQzY3VMdm1VTVFYT1NSayswUkZnWG9VSjg0NlR0WlB0ZGk3OHk3c2ZkeDdY?=
 =?utf-8?B?b25OUGk1VmdmN0psUnVSNmp6cjVIZmJVck8vQk5WVVBHOEFTMXVzK2hLQ2t5?=
 =?utf-8?B?clRCUzN4TWR4dGF3VFp6YjEwaWk3TFVWT2tzQ2pDN2xXZ1dMQkd5YkNDanJZ?=
 =?utf-8?B?Y0x6RzVvQkRmK2gzWW9CR0xXOVZ1TjYveUdWWm12Z1hackVyMGgyQkFLNThR?=
 =?utf-8?B?a2tOZXBuUDd3eW9xMEl6Y1BaajFOeDJnbkp2NEdVT1FFWlJuMHZocUtNdWI0?=
 =?utf-8?B?VHdIMDdxVTE1dFVxdkxhTTZRWDhLaHp0YVptNkxQdVp6dG1GN3QzOWtzZ2JF?=
 =?utf-8?B?YWFHZjhjai8yaFMrUDhhWTFyQTFpTkEyM3BreTM4RGdpd0s4MGNjUXd4RGhC?=
 =?utf-8?B?WnU2ZUJsQXhWa2RmY1V4bWhGQlFkNGcvQWdDcVYyeVF1QUoyaTNWOVhaRHhx?=
 =?utf-8?B?Q2xWMWpDbVVhY1o4ek1vTWF1ckJBU2ZkVWhKVGdPa0dFNDE2c0lOajJjUU9V?=
 =?utf-8?B?S25lZnc0YWhXejhJUVZVS3VKeGpPVjZFT20zdkxwWDRCRkZzdThaVWJpZmpJ?=
 =?utf-8?B?SUlqbUEwaEN1N0M5UUpieW5RTkVKTGxkYU1XSmR0UHZhL3AvNE00UDVsM0x2?=
 =?utf-8?B?c05sMHFvakt3L0lTWU5temZEOUQ2bG53aitWVGx5L1JCY25WS0UrRGljRjJC?=
 =?utf-8?B?cVpxbE45VTVQYkY4YXdkdjZuNGdiZGJFUmJiZkVNL0podFJRTC9hYzkzcXZH?=
 =?utf-8?B?MURyN2o0Q1B6cDhCcDBPSlJUL1gvR0ZEUHZwUithVXJoMzdacnRGSHZMUGRW?=
 =?utf-8?B?cGlucGZ3LzBqL0s2SWRuWitGNnduaE84MEZJTVBXSDZEbHM0NDB6blhNOU15?=
 =?utf-8?B?cG5nSlZieWlWZmRDVG9VUW5oVGZlMys2YlhCN3JBU2xCZE9ESmJZUmRNaW1w?=
 =?utf-8?B?QzhXL3lQSjRkMG12K09XUkJ1cjlvQlBYaEw3WTJhalorSWM2ekl4VHBWU3po?=
 =?utf-8?Q?BEIMaTFx7fPp3LtN1X?=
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
X-Exchange-RoutingPolicyChecked: jyesngZyfJx1pmTZM2IFXPF8H3g2AeUoPhbXWR3vTcBeA2mGrhv62EOylOI+R6UlWVXmJJVGzoUZ1LMNBEayGWfpxHZQ7zf/+mNyVr7l73FFqszDY8jYMOpvMdFMsywnLOZtql4uOYhGS5dW4jZ7T0gJwx5uAeIzp83BtFBgXMYHZhKxA2SlHAiW7ud41aMm17RG1qlZR2d747QEwig+150ZgT0kWzHglXSRqHlV2RXSXS5OAh8JgpGgmjoUteXq0XMtcgEAAF7j/PKkjyVH0ao61BKaCZNy8jF2MDfGGyaQZOPBXTKMYftth7Bv39/4ofjtH6xcZ7IjloUlA6uGig==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH8PR11MB403433.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75ff11f7-ce71-4798-28c4-08df548dea8e
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 18:14:21.1935
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VJUki5iMm1b3menpNzwubCNwYpNr1cmxaPSWudjQ6DHGkZJpI/tPsBCxEoZIeXYGb13/tnnmRE41vBXetjLKcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9517
X-OriginatorOrg: intel.com

PiAyLiBBbGljZSBydW5zOg0KPiAgICAgIHN1ZG8gLVMgLXAgIiRwaWQiIHRydWUgPCAvZGV2L251
bGwgMj4gL3N5cy9mcy9yZXNjdHJsL2cxL3Rhc2tzDQo+ICAgIHN1ZG8gd3JpdGVzIHRoZSBwcm9t
cHQsIGkuZS4gdGhlIFBJRCwgdG8gc3RkZXJyIHdpdGggZXVpZCAwIGJlZm9yZQ0KPiAgICBhdXRo
ZW50aWNhdGluZy4NCg0KVWdoLiBQaWtlICYgS2VybmlnaGFuIG1hZGUgYSBnb29kIHBvaW50IGlu
IHRoZWlyICJjYXQgLXYgY29uc2lkZXJlZCBoYXJtZnVsIiB0YWxrLg0KQnV0IGl0IHNlZW1zIHRv
IGhhdmUgYmVlbiBmb3Jnb3R0ZW4gb3ZlciB0aGUgeWVhcnMuIFRob3NlIGFyZSBjcmF6eSBvcHRp
b25zIHRvIGFkZA0KdG8gYSBzZXR1aWQgZXhlY3V0YWJsZS4NCg0KU28gbm93IHdlIG5lZWQga2Vy
bmVsIGZpeGVzIHRvIGF2b2lkIHRoZSBzZWN1cml0eSBpc3N1ZXMgY3JlYXRlZCBieSBhIHRvb2wg
dGhhdA0KZG9lcyBwbGFpbiB3ZWlyZCB0aGluZ3MuIDxzaWdoPi4NCg0KUmV2aWV3ZWQtYnk6IFRv
bnkgTHVjayA8dG9ueS5sdWNrQGludGVsLmNvbT4NCg0KLVRvbnkNCg==
