Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751015;
	b=ZmvxIKi9tOPpWnCSwTOiEI98m4gtVsBqVK/POYcsDRbfk+tMD7qB6mLJmdtcLDx8iu8K
	 39yM5jhdJ/POvfjkmCG49UPQu1Qn7QmvaXRBIwbqxZOvRoZ8Jcp7fv0Q1qyHiwqRqf6Up
	 R46sj5V1rHLXmgITgijlOy8gvgUEa8w1WQAonRg9JcH5Wq+ek0bUnCy7MQ/efQfrmnVYX
	 5KKrxKEADcxEOpWOmdCET0CFHGmXt8r35SL11yr/yARSSoFbBUrLXaSg3dA8aZU7XNZtf
	 HY/Tqw5kf7Csgau8Ou001mhPnfcGNt+ZT0NlFKaqUdGV+xt8uyu+eV6LFDFbZCcfDmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751015;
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
	bh=jKAAdCDaBpbHZJ3/M7SsR7zivxpX5tqvvWffeFxE2eI=;
	b=nC7opAsHKaBuSah73+RnXEXU/b3nDUSxTvFg97V11NmhjwfskXM44ILuI+bdex/FuG7I
	 Fv5fzUko2e7dFzMARcwMuJNqWAItAvdUT9S7wX3eiSchyfxHdjkUGsmMVkKk6nTYNuBgw
	 RCmerJcpZn9w3odjyWQYcvoqoGRQePaCZwvt9rl+TXJfb7ZSrFNt46BD39vPUbBljhOfN
	 SyqySnc4b/hpjFQFasDquIqQqVqJUP0/Yljw9lFOx5ZyDPfcIOwOJiaUmQJsx5ixACBTI
	 E7K9zygi+CD5VgHI3aVyUWhDdMttHsvGxfDaxugh0vpC2yVubGpsAPhK0g9tb2J03CQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Eg/ruXm6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293E5606A32F;
	Tue,  8 Dec 2026 17:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 293E5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Eg/ruXm6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796751015; x=1828287015;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=jKAAdCDaBpbHZJ3/M7SsR7zivxpX5tqvvWffeFxE2eI=;
  b=Eg/ruXm6Lk/c4/TkTGwT4jPtubqrEqI2aBhYPF3SEksLETn3Jrq1z3+j
   aCSKPsTRBBKmiJFECY0NemPpXMA9URwzQKj/95dB95Q6M1u4ZpJldr99W
   5nMiI9VjGWulIELd2SmAc6vZFoEoo/6FtYn4hmHcSyv6LCLuDjf9XwUk2
   rrMwLqHM9fzOFKJlGDxJ9VLOIW10OACFxYdfoW0xY/z9vkEcptbVvQNBR
   /Q6fl12vAvWjyjgLrcU45xrjdAkukBg4RuH/I9cXoGgRvc5p17s+5Tvra
   QGMDr5BDA/B8X7gyem7XRopsMsrdcTQvC7ODYTcKGqqjgiz79gYpHrz5R
   g==;
X-CSE-ConnectionGUID: bxtgwWHGTXCSXjoQo2LPBQ==
X-CSE-MsgGUID: qgyX3rGUTNe9NCC/hz60Nw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5601628"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5601628"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:30:12 -0800
X-CSE-ConnectionGUID: C1fuO9weSJ+O0+frOGjuyg==
X-CSE-MsgGUID: 6xzVt12WSpCh7ACAxcRHsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15439012"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:30:11 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 09:30:10 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 09:30:10 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.59) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 09:30:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qEU5tAHRRSuC0hJb+wum3r/sZZwhSTYmnUjIDi/H7Zfatvi3J0MHe9LoFX3hW5hrEtFuiaNiNnRW1BKUKHICEx1Qw67voCRV8N7AO34mo+/WHbfDK0tbzAhgyzCARYF92s6Z8PG3V96FT/y27sDdq8qn6rUGZehT4Yw9Vfzl8pAzaaQ6Jf8y1kVEBz3uINgA1FsKS/toLxle33BZsJxOjxkfs0S8BDZhQVqxJi81VRJ0SCtfDp6XXv1HJrOVwpRcKAL1J9avGvHdMGXGXS8BaWsxLlZ++vMwcrIhfd8g3QfHFZ00Fzu/pqw1a0VFkYuobY8wdTnqlwlmnPdSoKBviQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jKAAdCDaBpbHZJ3/M7SsR7zivxpX5tqvvWffeFxE2eI=;
 b=c9oFgD5Wn2hUFByy401qppqitUjKnWPovuyS+ILgXXFKaOtS4e7RigwUdlj0F0M16f+zyAvmQSumMu3W2Yb9SGF/1hJblyOJARG3LZZfS9R8Npgh18cXTxvn4e0jjG9UL1UupYFqlaDORyhb/qWIrAoeBvC8buA9/rEmMQr5fOpJVnbEOtuQCyZ2iJYfJp0LBZxvh6O/Wk+L3iTh5pKor7yU0KpTGm1i8lj9Iq2QaMph5PDWjnohTP4cbB1e8AdCmUVXNOT5d4YaujdDqcLq9oYHTIuBEY0RRxkPgVnNl4pst1ShOw0jcSQbqF/bm+8PkcNE+TerPv07L2p6INsSLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by FT1PR11MB618251.namprd11.prod.outlook.com (2603:10b6:170:34::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:30:07 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:30:07 +0000
Message-ID: <ec1efb17-c270-42da-b43c-b5745b97be4d@intel.com>
Date: Tue, 8 Dec 2026 09:30:03 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 12/19] fs/resctrl: Introduce kmode_cpus/kmode_cpus_list
 per rdtgroup
To: Babu Moger <babu.moger@amd.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<bp@alien8.de>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<x86@kernel.org>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <rppt@kernel.org>, <arnd@arndb.de>,
	<kmehltretter@gmail.com>, <dapeng1.mi@linux.intel.com>, <elver@google.com>,
	<enelsonmoore@gmail.com>, <jlayton@kernel.org>, <seanjc@google.com>,
	<ewanhai-oc@zhaoxin.com>, <binbin.wu@linux.intel.com>, <nikunj@amd.com>,
	<ashish.kalra@amd.com>, <peterz@infradead.org>, <superm1@kernel.org>,
	<thomas.lendacky@amd.com>, <prathyushi.nangia@amd.com>,
	<kim.phillips@amd.com>, <ricardo.neri-calderon@linux.intel.com>,
	<darwi@linutronix.de>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <cover.1794437052.git.babu.moger@amd.com>
 <918bff3f72298c9f0925831498237b6ee975a71d.1794437052.git.babu.moger@amd.com>
 <5182827e-28e9-4241-a96f-eb42175ec6d3@intel.com>
 <afc1985e-c061-4b74-868f-13325ff61e28@amd.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <afc1985e-c061-4b74-868f-13325ff61e28@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR03CA0173.namprd03.prod.outlook.com
 (2603:10b6:303:8d::28) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|FT1PR11MB618251:EE_
X-MS-Office365-Filtering-Correlation-Id: 147ddcd1-5daa-4e23-599f-08df5550e6c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|23010399003|366016|376014|1800799024|5023799004|11063799006|4143699003|6133799003|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: YBitnH9P/E4TBUitokr+xrf7MnwgdFi0WPVPIqIphyfH0SBIETmsN2YDO4rfM85yBL4sahdCkptrIo7WuDdU1wT0oQ4T0xxt26FENCHQMru+Bqo5c54Ogx03K6QjX4p+f/LDW1r2vS7BbD1S5TlMIM/VaIbY0vx9GaFgSZxkQyN8m1mvG7qbFtCjo5Id7/lXAMa85S7UC2eHoiW4CXIgWLxrk9lrg6PvR/9IKZk0bGLuPpmAvdbqBkhM/dBgTVQ512tzX/9iwtseDDzUdx6U7qo4wuWHOPHTiSTlsBzq3yXSfh1R5jbSEep7VSZy59T75iLO5BZp9o0T+BV+VVLfH4cnXd7dlmXCSMXMIUIEvrjEFgcs3soIcfU3EWhP9hLkFY6G7k7N/14/SSJQQANgbF7AB2mtmixuOql6xBr3aLhRYrL+z+umfq/kJBO9Qd8ASbU4tNDDZN6ALQvDYBwsPyPrIm+GwG77YloWWQ+olegasB7Hn82tSWhfUsts4JmkB2N2nXuNweFB9kKAvp6qxYWiZbxk7huqei2h3X+9i1vSmhNOvhC/0o+0HmzIvzKAryXVqnWrGZyDFykea37QoKX0TTGofCGttiV78KX/+3CXF8TTNSw3LqyMPbsaiX2b14yY8A0Yz7FFCMwlgWLahiBVIGh2RcOIIbTMC5fy6Ak=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V2FCYnhrQmlNUWhYcnljWmdFbS9MYURScVE0VUxrWEZES2x2NVdkVGdRWmZJ?=
 =?utf-8?B?SUcyWVhGWDFUZkg2VnAxQVM4Vml1cEMrbjBvSzdJZHJqL1JSZjNuemlOa2ZW?=
 =?utf-8?B?ZnF2Zllhc01BeENrbyt0b1YvK0lzSkRsKytJWVVHTTJwTVNTT3ZyQjlqd2tk?=
 =?utf-8?B?MHppczVEajdTUWFOY3huVm15S0JHWmtmTjVCM0xUd2oreE81dm84eTFyS3Vh?=
 =?utf-8?B?Sitrc0R6S2xXL2tWNGxFNVFTM0pubGtBU2lZWnR6dHBXcEcwalphNzhIOTZO?=
 =?utf-8?B?bEtVcWRVY2duK054WWh1OXExTlhGOHFFS1lEOXdOMEx2cXd1VERRWTd2eHZ1?=
 =?utf-8?B?TTdLcVJ1d0hDS3BZY1c0YjkreGR0eGpYL0wrZlAxZVZzazRUK3B6aG9WUHU1?=
 =?utf-8?B?ZUV5d2MrdmZXSlpTTTdXNzI4YUJ3blhnNUFRZVhvVFl1TE9HTWRPekhmQ2xx?=
 =?utf-8?B?RWVQMXZkN0lhUWw3VGlDUnhSb3RNdHJuR2IwUG1wL0JaTEsxUVAvcTVDcnlj?=
 =?utf-8?B?OHlBdmdhb2paRktaT3NJWDhuMVZvQnVjSWNtWVBpYitBN1dTQ0R6RE9pKzFt?=
 =?utf-8?B?SzkrUkIxeEJjU0Zsd21JWU11aWpNbmlKQkRQUWtwRVZiTlpmRjh3cCtEbjhr?=
 =?utf-8?B?aThUTkM1SlE1cFhYSkxzaXRLcS9DZDh2UzZEWjZKRitaU0x0WnZ3QjJTTWZs?=
 =?utf-8?B?eWtFYkxSeFNpZXNkaUNVSEh0dGVIL1AwaGpnMEROUUpMTVJ5N1pTVVoraVlX?=
 =?utf-8?B?TUIwU2thUHd1bEo3TWhyZWs4TXJvb0ZERTdMNzdHcUFRV1dpTGwvcTNwOFhE?=
 =?utf-8?B?L0hzSis4RFJKRFJ1SnIzWkkyNjkvMkpjOEJ6b0Voc2tRZkxyaHFoQXUwVXJn?=
 =?utf-8?B?UytMTnVnNDdNdEpGUU1WREhzRWZQWEFhSjJweWRxb3R2YUhlOHBpMmNvSHQr?=
 =?utf-8?B?QXE0WFd3bHVqbG5Eak02RWdqQ1dXbXREMzFDUzZneEgrRWVUT2d0allPT1I5?=
 =?utf-8?B?bzZWL3ZHUWlmdWVwQS9sbkNYZmlwdWYwQllFNXJhK0VRTU9WdzRZb25NL2Zy?=
 =?utf-8?B?RTc1TVJYZ0pLZHJtbVJ6UGRzeCtxcVJhb083SGxJYlB6MmtlVzIzRWlkTXI1?=
 =?utf-8?B?YkhrNEdhdkxiSFE1ZTVzckRWOWtOd1pnM0VjWVpmcnkwZmZOUS9tY0RFOE10?=
 =?utf-8?B?MFlmcS92bWhZaVoxSEcvNlJ6YU5BTjBmVnFSRUduNXBBVWw1L0ZaMWJUekQ1?=
 =?utf-8?B?dEQ2ZHQ4d3RwV2RiVElRMHJBcDYySzBpeGlQSTFYVDB1ZmwxbzdrWms5Zlc1?=
 =?utf-8?B?d0xsMjFtaFJ1WVlDUUZnbU9JQlNjUXc3dkxYYjlLdVdVd3Y0VTQzZjc1aDNP?=
 =?utf-8?B?MmVSVmptQVFsVFNzRXBEWjRobnQ0L0M3ckZVYkVmeVJQUWVJbklPV1c2czJJ?=
 =?utf-8?B?QlZnUVRWaWI0QS9WS2pZZnhuWWdxWlRyc2VXYUttd0ZKWUF5bENmNnE2d25O?=
 =?utf-8?B?bW1tNC9samJKVFJSbGp1U25IU3VQd1VKNmZ4Wms4YmJjaUNvNlNYMGNpNytw?=
 =?utf-8?B?MWQzUGRhVHFGbmtZYll0N2dsaUozM2VLb3RRV2ZSRUNaVkVmVGpRYXBMMUN1?=
 =?utf-8?B?T1FjV3BMYm9zVTkvcnZnTCs3OXJyM2ZvNVpJbzZmeFVNbThBVjVxc2N5T0dl?=
 =?utf-8?B?ckhoTGNoMExFZUJFdVpMUGJTYWdFeE9zM2h1Z2l0L1phaE9UOTgxSVFEN0pM?=
 =?utf-8?B?cTh6WWNmSTRKREVSTDEwRzQwYk5aV0JyanB6WkR3b2V6MG51YUxvcEphQ2ND?=
 =?utf-8?B?aEdaRHR3dUxWb1FhTjhGQS9LdkkzandnNDA2cXp2aGxrT3BZZXdYQzlRN2tx?=
 =?utf-8?B?NkdwbnM3V05VdFBIOURiZWdPWVhGM2g1eUdBUDV6dXYwdjlBSXRPazNZRlZw?=
 =?utf-8?B?SmxUYktKd2JMU1QxTmllWnN1aWh3SnVXRDNWbjRjMmZITTdhY1pmLzhtNUEx?=
 =?utf-8?B?bENRckdXaVdyOEgvU2dSZjFNdDFML0lNY1RVbjg0QXI3SWFEWS9kYWVMcTdN?=
 =?utf-8?B?SFBsN2dFcGRuSCtiTTdxSldVWjhuOFp5U2RDbUtVUW52ZFlGVHZtang4Unk2?=
 =?utf-8?B?TVNJRm5SV1V3dWQzejEvY1grOTZOUjBTU1RRL2E4WXdxUWNpTjlRUHdlWExn?=
 =?utf-8?B?UVczdE1XbkRzZDIzbDh6eTNKRE8wWkxLSUMzVnJlSlhCbG1Gb2xBWjVObWlX?=
 =?utf-8?B?QTdudDN3b2tjdDZpMGVkT3gveHg2U0U4SzIzTzJrOC9FOG1FT0tVZlRtM21J?=
 =?utf-8?B?aTg4dFNEUjRHaThoNDhEOE9HOHYrOG45dUhZZUkvTHJmOFlwd2ZmR2FmTitR?=
 =?utf-8?Q?t25gr0pmMRRb+p1Q=3D?=
X-Exchange-RoutingPolicyChecked: J7YIlQ1xktUoJaWUyWSfycg8npyHwZu3lmcAWvxHnPlJaROAx1hoAUuIudjbWtpu3LiTDgPfLQDlim7eYgA9gWYOiDe4JtvJghIsi8UI0JNtGgCvd3FCAImDVJLsYdlrPDfnIje1K3S21IvP3GN5cl/JTu2WS0dgfcUYEZt7bc81t8SH1hDJPZyHbc/R+HIc7zF/LmSmEBajcmhKMVFzISD7uMf9wNF0yffYeWjxypCGFFR++SvxrbCk6bti7k/03NWIbv5EZKgtdiCvdgBa6dAOQRqYV+rDt8N4DSowSHIvtu2HwgbWFdwArr0b5GNVb3aVUbQJPX5UrKqnuVbSzg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 147ddcd1-5daa-4e23-599f-08df5550e6c6
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:30:06.9518
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /dwtYubPHgAJkmaPCN6Hg8rGhSYZ+3sd/aw/Zm9HQTBE3lytmDocWbt8BV4iGXshmpcOaL/VVqmHq6JA8Ctv71IG2bxUCS2RvAQJZN6c33A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB618251
X-OriginatorOrg: intel.com

Hi Babu,

On 12/7/26 9:48 AM, Babu Moger wrote:
> On 12/1/26 23:00, Reinette Chatre wrote:
>> On 11/11/26 2:44 PM, Babu Moger wrote:
>>> The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode allows CPUs to use different
>>> CLOSID and/or RMID associations when transitioning from user mode to kernel
>>
>> (same comments as before)
> 
> Ack,
>>
>>> mode. When active, it is enabled or disabled on a per-CPU basis through a
>>> backing resource group.
>>>
>>> Add kmode_cpus and kmode_cpus_list to display the CPUs in a resource group
>>> backing the active kernel mode.
>>
>> This does not sound right. Without this feature each resource group could
>> have CPUs assigned via the cpus/cpus_list files. "the CPUs in a
>> resource group" reads as though it refers to these CPUs?
>>
> How about?
> 
> "fs/resctrl: Introduce kmode_cpus/kmode_cpus_list per rdtgroup
> 
> The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode is enabled per CPU. All kernel  work on the CPUs where it is enabled runs with the CLOSID and/or RMID of a  single resource group. The mode is enabled on all online CPUs by default.

By default RESCTRL_GLOBAL_ENABLE_PER_CPU is not active.

> 
> Add kmode_cpus and kmode_cpus_list to the resource group backing the active kernel mode to display the CPUs on which the mode is enabled.

Above does not describe what this patch does.

Above describes the end result (with all patches of series) instead of what this
patch does. Although, the new version you are preparing clearly does more and I do
not have insight into that. What is missing is what this patch actually does: files
are created hidden so nothing actually shows them (this comes later), and the CPU
mask is not filled in.

> 
> Only one resource group backs the mode at a time, so keep the CPU mask in struct resctrl_kmode_cfg instead of in every struct rdtgroup.

"keep" implies that the mask already exists somewhere.

"keep" -> "store"?

Consider example draft (please improve):

  The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode is enabled per CPU. When
  activated, all kernel work on the CPUs where it is enabled runs with the
  CLOSID and/or RMID of a single resource group. Activating the mode enables
  it on all online CPUs. User space needs to know on which CPUs the mode is
  enabled.

  Add kmode_cpus and kmode_cpus_list to display the CPUs on which the mode
  is enabled. Create the files hidden in every resource group in preparation
  for showing them only in the resource group backing the active kernel
  mode.

  Only one resource group backs the mode at a time, so store the CPU mask
  with the kernel mode configuration instead of in every resource group

Reinette

