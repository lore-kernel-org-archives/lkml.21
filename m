Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238834;
	b=4B59SRHCBB/dBiDRpz0Vmf+pQircen7q+wNm+lTYxMzdf/pm379TUsfGeOz1VCfHSxUg
	 hvr38pu2OlCMo7k+MoGZSV5QkiAZZAYiGzWxubrsmM2BW9/eZY/E/O4hJ15n/1DBe9SwA
	 gGWIv8hg4Z71hdsSAjQaiYe73FWQ2OpEXt1cquvMnL35VdTntwrw+RmwO69t3lzUDd8m3
	 JYMVBMbjUEQkuidNs2/JwC6ZlZB/JI5vshwVVTMVPCGqn4uufK0vo19R2t76c9lFoCjou
	 CbA0nZD0UzyK/QlWJOxtGlGDQJAqjIF7E3cVnztPG2LNLe62xeC6pL11Yk2DLIdrnhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238834;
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
	bh=BZfM18LUeLCvYzXj17gb7W35vX2nD1c2Dv19uugOeiQ=;
	b=kByrmS+SaG74X2U80yAxzjxaNINwIU1NuqPaWxA6BY3fbi2iC45xx2GA0HcL0DsH1CR3
	 PhoRVjOhoWFqsZoIHhFhv6jepdTUfvLeJkfCfBFE5ZtAmEc5BR7SNR3jfQRtk8mB+gWtA
	 hd3g12RpYDI/IynDXnzvgItp7fEcB87snqk7R6zXENODnv5LKGyyHR6AhC5P1gpwuyRTE
	 uBh7GjtxqmA18IwbnF76isbjnhUtvHaZb0wB4ptlXNBEX/K5vvb8nTlaQ8cKeV+gIhH72
	 vJd8lscfDpwxhu/w/d2ZEHWVbfD76LtrTrdo5Iw4JH+8JzibhEM715nyEjTAm0g8hiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AqnQ4mhm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210F7606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 210F7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AqnQ4mhm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796238834; x=1827774834;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=BZfM18LUeLCvYzXj17gb7W35vX2nD1c2Dv19uugOeiQ=;
  b=AqnQ4mhmbGOlqavh9rB8L4nzA5BTytSx6zJsAQqEg8AUmny/jjLYizDP
   tbKUmxDH6UButWa/Z734CTTOVsayehOq6CoOU/rb/1xVfT9XcNC7zkf1h
   W8vOtsysMLLt+KNjiSF1vuiNiDxVMILt9Lsiek/kzFGlNFXtiMfPya1Ls
   jQiIjeCUeBxduYW348tMjSpRk/OhKYIQCjYMsD06TUiYjwrU8YkzGsLMq
   gDCiwzuem5fGyEaQ30hqQHF+wgIWx/Ezw2be3lqTdJWWyXgBR2Qrh6Q5v
   A4J6H3JhYhTgMiTx6Lr7UklqyGDECRG8WWqNDIZ4iRyyyuRsxhINHhsHj
   Q==;
X-CSE-ConnectionGUID: IcEofkVZQIemSvRVqIja6w==
X-CSE-MsgGUID: Lo392g4HQ3WkERXLnSzVXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5073088"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5073088"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:13:53 -0800
X-CSE-ConnectionGUID: GTT0MZNSSi+Hb+d6udB1tA==
X-CSE-MsgGUID: 4u2ddawbTlSORe9y+HGPhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13618678"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:13:53 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 11:13:53 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 11:13:53 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.33)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 11:13:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ICbDCeCTEh4yeDTI+mVziEQ8xgyK8dBXAY7zvqlgS0A+aBanxjaIfRFyI4HjG7c8MEk9TMgZGKLqxED/UZramSAojdnbDf9Fh1MtAR7eGpZm/oZsF7c2LYln7EsD8GhN2ZoZs/BN3wCF0e+3n2lZjadlp0O0HK1D0N5R4yjMhW7FQyGYEKp+dPWr2UR58098iHuJjVuvr4Ep3IY6BVts9/+X1yMpeXobKaJsBb5AifOuCgVKoRKD3ANUXDxcsJRBm5FHZyhRLI4XqNnI5gP2+dicNe3MrOyHdxnf4fGuZgbOd1I4qcgLxP1QVMZ3AUytqcsUtm/vM+CvLfsyuJynrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BZfM18LUeLCvYzXj17gb7W35vX2nD1c2Dv19uugOeiQ=;
 b=N6bvFhXrzVroTa16voNRETQ6I7te0Rs2Ad/KPFbvLvhGty4lDW8VmnVImYA2dOldxdZ+g3PWANGkiczI63trP6A1cJytei8DW6FA5UXH7oo9O7wtqn+UbI7PJF7S+7VdcaMBO2w7Zk2/6hlN8n7XxKM6PTIG/J20jopkvZCfO7VNlp2fUyZU/r2eB5uGKDIhqf/2Pfsj/DQlDqufCqeVeKyP6h8UfoY4geXk6Z4EWUrwwcr0fBNBPIrt194+hK2TctBI0vR2TGtWAYHn6HkLNUWCQzuVsPR72kBs/gjiq9/kDMrdv+uXX5z3saTD+85yDFjugKKiDEcI2J16EOJoOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by IA1PR11MB7869.namprd11.prod.outlook.com (2603:10b6:208:3f6::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 19:13:45 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 19:13:45 +0000
Message-ID: <ee713b32-7072-426c-9d4a-8b32b1c1392c@intel.com>
Date: Wed, 2 Dec 2026 11:13:43 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 12/12] x86/resctrl: Add MMIO-based LLC occupancy
 monitoring support
To: Chen Yu <chen.yu@linux.dev>
CC: Chen Yu <yu.c.chen@intel.com>, <tony.luck@intel.com>, <tglx@kernel.org>,
	<bp@alien8.de>, <mingo@redhat.com>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <fenghuay@nvidia.com>, <babu.moger@amd.com>,
	<hongyu.ning@intel.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>
References: <cover.1793864720.git.yu.c.chen@intel.com>
 <7bed6c8ff93d549d82c546010933d8e6c02aa44b.1793864720.git.yu.c.chen@intel.com>
 <c3662607-96c8-456f-8ea4-9e13b2851f4e@intel.com>
 <awwXlnV3j_TGuTlO@three-body>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <awwXlnV3j_TGuTlO@three-body>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0221.namprd04.prod.outlook.com
 (2603:10b6:303:87::16) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|IA1PR11MB7869:EE_
X-MS-Office365-Filtering-Correlation-Id: d9fd3b75-49e2-4902-c495-08df50a862a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|56012099006|10067099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|4143699003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: YSR6xsl0tqeFYf3aXArG4hMFHQrReRULruemdCBkQA7h3hsDWi7qKvPcIksSvKQnfDv/X4Wh/cQ7jasVw+ekh3Xi6nXsrpbHSmHK4dtpqzRYNHrDESM3nUH9e8p3WZ5qx32Th9650f98XItdtkQyxwRo6XN2N8+N217QUqwB7RpJhZiYZQ6Gdo5gMkbcXyCjeZH6GZk89QNN/cRu/aNE6/ZCnyMrtAofqNxfcCVOFgg6GJGCCv9w2RupHDhdI0x05vhykc6s5ZU92262HRG3TUg+uIPOMvqwhC3Dn+IVAph7PDkhCNL2lwDJlsBRokODeWP0YVyUEFZyEIzOHS45pghDOqXgjuc1NLEeSD5vDcAoPDcGjIxS8meAjZCFrxOPlIfYDwvZGML6P4M6LP/0yKZ60czyTeLBOYDx0yp4GKZGbfydhmVzqtemP3CYM7cV3cwJWSjZLGDtG67QPoqZCJ+01RN8cEoEKt4b6ynAViUAuE+q1vuzFvOgVpMp34c/fluDwZ+jenDGI/qQk8DTX/7OfGjf7Y9IjxQbfTSwNZV1qTearGHtrIqu/ICajlxuTcuTYGY7QxGWywxH6vYdsqKYFyf8u57m6vo7Z2Di2dUW+f+ukFeyd7khQgAIkm/TJ2rHJ9eh6vYCk26q+OmmfRTkpJ2EHh4mRlp15654bEU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(4143699003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2xmNTFsNHplcENWTzFLSWMwSTRIRGJRZzFIeklYRGxzWVRCbUJLV0tXNVNT?=
 =?utf-8?B?Q3oxenJGcVVML3lyYkw4NGxVbzA0S1FycU1Hb0gyZ1lmTWRZeStISG1PNW1q?=
 =?utf-8?B?TUlKQVROb01yNVBTcGNOSHYyRzdHU0VOWDR1YlJxNXkrZnVEaVZPVHZRRVps?=
 =?utf-8?B?NmFCNW1WL3VkckplMEdZcndUZFVXNmtabHZrUjhhemRlZjlJODZvbW1hN2ZJ?=
 =?utf-8?B?VUt6K1JrT3pDbEFKTnk4Y2x1U0VWb0haTE40WXZ0OTY1NzlYYXJCNktHVGEy?=
 =?utf-8?B?U1hiRnZvS2pTL1FxODQ0U2V5S3IrMm5sYWtTSEVxbFhndTFTSE5zRUhvcjZJ?=
 =?utf-8?B?YS9ETWt2VmJ2ZnBlZ1NOUXdKcGlqcXliNXA0QlRxcGtHb0lLZUpnakdpNC83?=
 =?utf-8?B?MzBUZEcvbStYcmg0V2tWa3QwdGQxRHdlRG9xbTNFVUtPYm9JdEZYU2RJWG9C?=
 =?utf-8?B?U3Z3NEdDb0ErQ1JZd0Ixd3ZHSFBHeFBoL2pxSGhkZVNLY3ZhQjhPVzBZV1JB?=
 =?utf-8?B?THR0dzdtVi9CeTZTRk44cHAzWnNJTHFrSmwrdDZWY3FvSXV2S1o2c0xERlVH?=
 =?utf-8?B?YnJGY0lOZFB2eHRrcnN5WEFSZnByaDRxM2lPSnYvcU5DVVZMN1RzUnkrb2Zo?=
 =?utf-8?B?Y1BZeVhzY1ZRenZ3MXRDczd2VFJtWFJCRGxnZGJqajliQ2krOXBod2JHb0ts?=
 =?utf-8?B?ZnZTUlFvYlRQT3NoSFQvVFQ4NlI1b0xPSGhqdVdTTmFMdWVPaUEzbVdlZEE2?=
 =?utf-8?B?V2ZwdUViZ1N1S2I1b0pkZnpQZHdLaWM2b3ZZd3UxUXZPeXVNKzNwK0N4aFF0?=
 =?utf-8?B?WVNSdHhuWjZsZkhNRnJqNUJXYTNaeXl5dGFKSnZLSUdVOVg3RTBuakt6eEQz?=
 =?utf-8?B?VUFQOVNsaU5aZmk5L2R6Y0lveEdxZVZhVE9nQmh5emFIQ2NiWUZMc0pOZktG?=
 =?utf-8?B?YkhYWUlZb2dMSEYxOTJQV1JKNlhiS0RncVpaSUtMazVVdGZidE9ZWVBpS084?=
 =?utf-8?B?SzMvVWRSRVArbzMxbnNHcnJ1cVJXdnpZWU5HZU8vOWZOOVBka1ZjYytUQmx6?=
 =?utf-8?B?MDVieDFobkRZSlFaK3QwWndqZGNJeG5MR3FPMFJyWW4zYmNKT0VjeU5sVGJv?=
 =?utf-8?B?L1k1RDNLV1cyczFZVWgxOFpqNXBJbE43a3RKTzI0NWdNWWwxRDhRUWJyaDJR?=
 =?utf-8?B?VzBmWUswbDd1YlY1a2paVUlHRTFNekIwOHY0VWZaeFJFYVBiMjlwS1BrbTNB?=
 =?utf-8?B?Y0tOUlRkUDhRYjNYUnpPQUQwZGpuNmJYN3ZDK2ZhQitXZmlMWUFZQTVxZXhF?=
 =?utf-8?B?anlqK1M0eE9SYXcyWnl5YWNTL3BsSnhJbUJrdFphUzlVeTJUU3k2Q2d4aHVt?=
 =?utf-8?B?dStsQVY3UkJpUG9mQy81aGZYdkFoeHQvUVlra2w1bHZIM1B4alREcGUydWcx?=
 =?utf-8?B?TU9rYnpVQUtXSEp2VTdJYktMZUwvSWszN3oxNnRjUWRKZWRQVGU3cGVsRHEw?=
 =?utf-8?B?SXcxZDNUK1paTGdwKzFHeThSV0twNkpXR3dpTUtwRVUxZEwrQ1BKVVVMWi8y?=
 =?utf-8?B?dnM2S1hwOXBlemt6NEZDTlMvbVRFOEdybTBha2xNNlc4eWpoNWx0NjB1T0I3?=
 =?utf-8?B?U3dEenM4WkZZTmhCLzEzS1lmRVRsb2E5WUxMWHUyWHFManFNWEgxVXZ5cTJK?=
 =?utf-8?B?WkN1NHFWQnl6aWR5VktBMXZSeHRFZEs4a0dtakNOUnhQeGRKdW9DZjRxYWFl?=
 =?utf-8?B?d3hjVGF4dGVhRU9GSWd4Um9rM21QR2R0djA0ZUMvcDRYL21mdWhtZlQxdHFH?=
 =?utf-8?B?QVFEVTVuLzJqNXRyWmpmcHRaS1Y2bDJ4Q2VycUk1aDFacGIwbDVjbExld3I4?=
 =?utf-8?B?K2x2Mk8vSzhqblhDNFMzdG04cmFZZEJMbSs1Qkx2S3BLeUh4RzE5NW5KVHFv?=
 =?utf-8?B?WUVFRENiWm9YZ253Vit6UVZrVWRvR3N4QmFTeTBKZnVOZmp1N2NsdDlobjdi?=
 =?utf-8?B?Rk1jZVd0emFmY1l4VEIzMzhzWFNoQ3JWMlNDbHdIcFd6Q08yRnlJWkpzNEpL?=
 =?utf-8?B?RzJubldRZWJRRkJoZlhXRkRxeWVRRzl1OFAvNlgvMndBTHJSMHFJbCtid0M3?=
 =?utf-8?B?YlhOaGZOZEhNalAyVTd4VWVlQ0RDeHZhb0pQcy9Ma1FmZmI3RHg3VXZYUjdy?=
 =?utf-8?B?cUNVUW0vdGhMTkdFK0d3NDREQ0ZmSlJVbkIxbjkrSzNVdVFGamtIVytlNjlQ?=
 =?utf-8?B?bm4xRnRmbE9WM00yVlJHbEpOWEt5TUFjbklzMWpWWHVITUJjeUJyQ1pYZ1RQ?=
 =?utf-8?B?QmVxTXl6RGk1Y053Z3FIYTllYTdBSzV5YlFkaHRLaXVWN2szVUExN05ONmdv?=
 =?utf-8?Q?6gAsHzdPIE0TgFDU=3D?=
X-Exchange-RoutingPolicyChecked: gnEJ+m9wnDu3DvIe66xacLZ/vyCm2BbVbsVBAQkD27TgtiaFN4kewDLW30UW+ZNm6MPgZzp88kqFFglsXf2nGeZuAA/4Lj8b3745+fZZrRHwY3CZlv2xYGK9+ycU1K4m/CP98hecL8k+E5Pt2JwGDWi4Jb9PDWHqZEhlrNt1Huk7TWGecZkY/tzdQg7MqHQmu6eoC3lTXpZGyEAjIA2ghlt7BFgiEHK2hWmOjBU2fe/RBf/35vuQ/OY1ikd3noXSXzZ8wwtyga/RYu6fN2jVbJJsT1tpLavTv0R2uNGjobfydWTXNxIs4RPYrfP93OCI9ZaYtzrVKDL7jePQBZekkw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d9fd3b75-49e2-4902-c495-08df50a862a8
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:13:45.3179
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dXxco6vbutJEQrRu0rmuhC7R+3xnEQS7slImAiDxwwYQ9UChN3TxEEDKag+L66hvQuBEOcQw3taiQDvZIpNiiJRW6Xe+PvEaAhNxLFtgSqY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7869
X-OriginatorOrg: intel.com

Hi Chenyu,

On 11/29/26 4:16 AM, Chen Yu wrote:
> On Wed, Nov 25, 2026 at 11:13:11AM -0800, Reinette Chatre wrote:
>> On 11/5/26 2:10 AM, Chen Yu wrote:

...

>>> +
>>> +static int erdt_read_l3_occupancy(const struct erdt_domain_info *d, u32 rmid, u64 *val)
>>> +{
>>> +	struct acpi_erdt_cmrc *cmrc;
>>> +	u64 l3_cmt_count;
>>> +	u32 offset;
>>> +
>>> +	cmrc = d->cmrc;
>>> +	if (!cmrc)
>>> +		return -EIO;
>>> +
>>> +	offset = cmrc_index_function_1(cmrc, rmid);
>>> +	if (offset + sizeof(u64) > (u64)cmrc->cmt_reg_size * SZ_4K)
>>> +		return -EINVAL;
>>
>> This looks like an out-of-bounds issue for which -EIO is more appropriate
>> since it is translated to user space as "Error" instead of the
>> "Unavailable" that -EINVAL produces?
>>
> 
> OK, do you mean the ACPI table parsing error should generally return -EIO?

If it is a permanent error, yes. -EINVAL translates to "Unavailable" from
which user space can expect the system to recover.

> Let me check all the code in erdt.c and adjust it accordingly.

Thank you.

Reinette
