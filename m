Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796678629;
	b=QbngmT0Sf46V9LvakPUl4ULVh96PSMvR2qvivNQVyXbsQC1EolLtdMBapDU2VPipBom+
	 uDOfyH9NG3v/Lp3yjvPsqqKdUS9mJd2w21DLMR5f6f0xRYnGPmeq3v2XcN+3ao/nrqvFy
	 VdGRqNcqXcpbeKAO2FcI8Tlf0H0NgEZogS9YD+NpSOKf/XJd3VhC+w8fzAlYKaqI3gMjj
	 xNcOnbACNVARPs+CzQJKMyyLljUQPh5SdcfxT+JUKP3PapC868X5d+k2FEcGHl4kWlrX5
	 1KAjF/siaT81NzKgFzLCKysSHClH3iDSReidx4Ac+OxdYX82QjI7E/X9Ho726N3OLAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678629;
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
	bh=9Yyg7pYdPCTo38KftPyXIubaSnTvUj9u3sZT9FOSvT4=;
	b=mb6wmnzr0nNmLZAFvjVmRyk7KPfkmVIbaWWJFksE01+Aup2b70CDEA4QDVjbgS/xcfh1
	 4yvm2oRzZ9+khfLJftWfUtZWmnWRif35lLQX4gphgkMS53vaKcXwnnc+g5/UE8m4FSLDj
	 bnG3QFLgto21XREamKcjPaxqnbSfdXqHl7XxNOrOOExXi7xS3CE5epdI+4NRGx+t6QaI9
	 SCbEJinDObnTFvf0w5UCvMrZ/pz6+3Fc6++gaXO303MSACQGmv6Ab6icC/XEOIkb6+c/V
	 JaZnYwQSVWH+DOBdB+dy57GDdleMqkjQm4frOkOFFQTGN+tUNgxjyPL3Wj13qemnOPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZN8NeJU0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C96606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C96606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZN8NeJU0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796678628; x=1828214628;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=9Yyg7pYdPCTo38KftPyXIubaSnTvUj9u3sZT9FOSvT4=;
  b=ZN8NeJU0SvFdehlDCRfqn0fIjatOKzjlckt/ANJxD1ms3Rp3g4b1AJjw
   eDzpD/jrFh0MOrN+uK9UYrXCwXrtKQbydY9vOcknq1Bsa2j8Y+98Cvlva
   nqFFUTwkyk1spHvTE+vYRLG6l9yAUC/XcmBkvKbfzmx4hSpqaPrPuCBgC
   e+0yMjtqgpiRHbSB2wgWvQiIoJC0mRAuAf/Xb6cWv7IN6FAfjtdU8kPca
   SOkoSItiWrPCHMnx3keBkQKe7Nr023a64D0ZacazfV0VP00+z3gGYR0I0
   WWio2JGuiCGZUc8f6dBNBigP2RRY9BtLcP1iPCeCR4E93Xez2kxVVHXly
   A==;
X-CSE-ConnectionGUID: j6MPybrHQLKpA3dkuOIdmw==
X-CSE-MsgGUID: 44YNafNKS2ujxAH/7EEdUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5545883"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5545883"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:23:48 -0800
X-CSE-ConnectionGUID: W07CR2d9TdSMa8BZCqZqvA==
X-CSE-MsgGUID: Rn45KGprTWqACNbmd31GwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6255345"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:23:47 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 13:23:47 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 13:23:47 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.68)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 13:23:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IUQAb5iMREUjYidjD4ioKzQu/QPNnAvAY7vgVauHHW0ukeYP0KKgMd0yNgvNOIb1vLoqHrTd40oiNxUDmeyE085e+5Q4arvnhXg69As/CNEGwPyY8TDJ8Cn/kG1QD66FZBgUZKaEBgYi1MiaN4efJHnwfxGurTphxloJuGcTFNylq8FKUxy+ff6BRQFevDx5Q0kwiiwUfZsNn/ZqtUcH90hCFvHiZfGp/bCgvhVoGyKeUBNrNRNAtYhg0bx7mNEBKEOSvvqrqHBQnJANeww6rGFi01JoPFwlqj9OgcQYIq8/g+guGw2wv4d3qbk1ntY4KfHcv2ysEzpLqYd1rIzs2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9Yyg7pYdPCTo38KftPyXIubaSnTvUj9u3sZT9FOSvT4=;
 b=Ko3LzHfs2MLBQG+GzzMF/DehMqHHmWUEqFGPfp/ojsT1/zVjrO5i7mPPaHs50EYdRK2j/3AH1nrGiYyNzLc7/N+FvghaABydylRZQJr2nBcQHA65G1VgCuFZZo1Q7nKzQvXISvi+tUUieCS2rVslmbRbzpxTVj3rhQkceQXdQIBU/UKgY+jj6M6oVJZRwJKZSZAPCjfj8JH0Z5EC+kQMCy5YB7WIx5xiwzoVMoqM1q7X9bDxv0NqD+dJ1xa71++Hd/fC7WoW7NornUrJ0KjfoLXtkjNMHFy5Nf3HZqChHFVwHN+sc6/+ZP+UNjSmrOWd4p/PxBXN6V4SqTXHiw0y2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by SA7PR11MB9596.namprd11.prod.outlook.com (2603:10b6:806:4d0::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:23:43 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:23:43 +0000
Message-ID: <8c1d7ac2-8d01-4d5a-9447-3f50848c4e02@intel.com>
Date: Mon, 7 Dec 2026 13:23:41 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] fs/resctrl: Use open-time credentials for task move
 permission checks
To: Hungyu Lin <dennylin0707@gmail.com>, <tony.luck@intel.com>
CC: <x86@kernel.org>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <ben.horgan@arm.com>, <fustini@kernel.org>,
	<tglx@kernel.org>, <fenghua.yu@intel.com>, <josef@toxicpanda.com>,
	<linux-kernel@vger.kernel.org>
References: <20261120090022.44526-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <20261120090022.44526-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0231.namprd04.prod.outlook.com
 (2603:10b6:303:87::26) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|SA7PR11MB9596:EE_
X-MS-Office365-Filtering-Correlation-Id: 3af05170-9d92-4085-678c-08df54a85ec6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026135527099003|261026121527099003|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: GVVoXHLGLXhY8dPSSltESHrn9viHfyLFHyPgmsjK2hz/da3UpPAnkYqLxt4uO2EaXvEqKEXDTw2PPgP4OBIMYHotLwju6jb5Ppi2ewKkZoylYZV0ILSCl1czQNXJ0r07tjqX4qvTgSxwOKl9HJ04UJX8CmxuR6xqJ5Q1PMNpsw7BapZehwkncQori6sOCaSW3EL5EkBH25Xbnl2ihvKBOvCPC1jTAo1HUR4A/Yx5Oao9capbb0qrT3K2xIY/raUvdwSkL1SGZddfLK0YaFoSBsnfLyV89CaeeYyhFVAboGxK0nMp2WuyVMYfDj9V3VKoKZ/109+Imp9EO0bbnpH86cSNzY+FazlAvfvjtgaA2ySq8yIj/u5p4Zf1wzGvpiTX+2q7MNsychIzF9O/aSgGZgqHQ80s4RceT1I4mg7YMdHKzA0GbNA/fVeHq6SP1tyoKSoSwrmnzykQUGdJ09/3ZWhgH1HAOWhcKqWsY6wyxLQnlirPsgFariOK8LsGRz1vvzR3pbKyKydYUmLz8FsBT1/WCXCA08ZLESsGAO/GI783aEhNJtY/iYFYRjGcCQjUHlv2FjsQBh3Nq0PcL8FSyOjrofzs9iSWIaYyBsVX5x3A72Hzff1netTap/zkk3x+
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026135527099003)(261026121527099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M1ZiVUNSNlY2Y1BqTkhENDllZnUvU2JDZnYrdWRmK0VuelY1ZXVHUHdoS2Rq?=
 =?utf-8?B?aEZaOEI4NTU3Qmo2RFlyYVpwRjFjQXhnWkJucU8xc2VYTmJGdWp1OGFHNC9P?=
 =?utf-8?B?S0JoNTBPS2tqSVkyM2JSYjgvTjhlMVBNb3ZYUWw5cy9IUGNQa1Qxam1vWjJP?=
 =?utf-8?B?WFhFUU1Jb243YlBIc2RyNk1zenJieWlGeDlQWCtsZ3Q1cUZTT0NtSXpMZDNT?=
 =?utf-8?B?d0oxUnA0bGoyMXNxNnkwWkdGRDZFYUg4RllSSnQwczViR3F0QzZaRmRwaURo?=
 =?utf-8?B?ZTVGd0ZpYVFQTFVDZ1NISUZuS25KdWFMcFpZdWF1aGJXY0o2RGtpUmFjeFI0?=
 =?utf-8?B?TkMwRkNyZW5hOWZLcCsvTjJCUFRmdkpjY1ZiWXZaemZ2a2RhUktqYnJGbitu?=
 =?utf-8?B?VWxNaG9HTDRMMHpmMFc4ZDNva2k3NXdqZGNRaWpJb3NUUWVmQlFhbVdCME9V?=
 =?utf-8?B?TUVWZENqMnRRZXc2RVRVcXFSbG05bldxRmtDRDBOWkszRFNmS1RmTld6TlBG?=
 =?utf-8?B?RjdDWkVRWmlzMXZsTEsvVmp6NjdJUVZkamFHbUlJVHFGTGl4cHlja2FvaUE5?=
 =?utf-8?B?MG5OT3RvZFlkSkJPU1k0YjFBQWFINVdVYWNIL3V2TnFpMGpRK3FyQzhWNzNB?=
 =?utf-8?B?L01vY0U2UmZ0UHFDenFJak0yS1puNmd4TCtIMkVKcmhKbmNhZVBqcWZXKytZ?=
 =?utf-8?B?TmJJMmNXRVJuZ3puQkVVSWdvRGlFSE9jSGFTUGpMbG5JKzE3N0NSWkpSV2JX?=
 =?utf-8?B?T2JJL09Wb1NVYW05Q2svNmd4YnhUOTBHWHFIelowZS93cUY0aUpTMEdOcEd0?=
 =?utf-8?B?TGl1MjVvWFNIVmJWUnN0UHdQbDFPNTh6M1Vaa0k3MUZ6TVgvUUdFS3hJcWtN?=
 =?utf-8?B?WmoxeWtvQ0JOT01XbmJpMExnR1k3Vk9RWHZzRDRIWUVkWThIYlc4WDNlOThB?=
 =?utf-8?B?UUUza0FjR3lienFHSWdwZ2gwcDBHeTVQOU1HNzNmUjRZeFI1NTdDUkF3UVZH?=
 =?utf-8?B?V0dlQVg5UFlGbm9na052cFBzRWFSMWx6VEZnRkNvQ0lvd3cxYzZLNWU0ZmNE?=
 =?utf-8?B?cnduSHI3REkwTk11UDNiWGllTVJtMENNMG1jang2VVpPV0FDKyttOVRVanR1?=
 =?utf-8?B?NDJxZzVJTllFS0RDTVN3OEFWQm5DK25mV3V2cEY1emZTenFvRDR0TkNWU0c4?=
 =?utf-8?B?N25pejVGMHRyRUVlV3A5R1hUTlBNUHR2YnVMVWc5SWRPaFVEejdTV3UyZWJu?=
 =?utf-8?B?NUJpdjlsTkxyaTlWWGlRT29hbWNOaVpEMVhGd0xlQ1JRUDV6cngyU1AyK2xP?=
 =?utf-8?B?RkFMaVdqMDJCaWVjaVlOMlNqTmpPVW83QnQ1Z0kwWll5QXlZT01ZYVJvV1A2?=
 =?utf-8?B?U01jazFFV3MrMm0zZ3JjaWg1c2w3QXVwc0IrY2g5WlIzLy9kRnRsTXU3Tjdo?=
 =?utf-8?B?bDVUcGhhSGF0Z3AzckRNRm5ENSttU0hpaXlVdlpHZzRES2o0YnVZY2luWVdB?=
 =?utf-8?B?YVhETm9uMzNUME5ReHBpZmxsWHIyemlhUEFOVnJwVHB5aDdYMTFyMzY4UTc4?=
 =?utf-8?B?VGdnankreHlHMHlkQ2lPR0I1Z0NWNEhqV0tnQjhFd1JDbDJXVjlhMnJGenhJ?=
 =?utf-8?B?SjA5NitTUzI4NTNmeThaR1VJNUV0RS9td2hqTmJ6eWwzSnpXeE9vcUFFeEJM?=
 =?utf-8?B?dG9NclVEcVBlZzNQakQrWWRnN3grZDhNMmkwS1Q3bHlScUdYaGgzUUVjeXRw?=
 =?utf-8?B?SmMyV2ZqdkE4M2RxRzBIWVBFVzBHWUdZKzNkOVZJUEZUVFBqUTVLN1pBMnN6?=
 =?utf-8?B?Y2VWWG5wcFM5K0l0SDhNV3pvUVV3d0hmVitHdEJTRnJtV1hZcHdkZTVJa2wx?=
 =?utf-8?B?Mk8ra1IyaFJjS0FsVElRNnlielM0TGV6MjVRV1ExY3Y5WXBoU0JGbVZNQ2pB?=
 =?utf-8?B?M2k1allRbTRtWGhQazJOTDJ2WkVlUUpDOVVPVUZEMGFwRUVvdy91dlgxM29N?=
 =?utf-8?B?LzY2YytrSjNkNHdBYjVVa1MvVmo0QTAxaDJkTzdjUEdyUGxpUnhqaG5lUUIy?=
 =?utf-8?B?QUM2RjcyamNhZkR3Zi9OdmptWFBTOXNEaHlMVFhJWTVnVk5RT05QYlJNNkZ0?=
 =?utf-8?B?MURNT0doWXUwdWNpVEVidmtsbzRIT2JUWnl2aHM2a1ROZ3c3MnJlZVpLK0pR?=
 =?utf-8?B?NXZ4c0ZvTUI0NytYbUJNcHBLT2lwMFBiSTcvcC94ZytRTEo3REh4WE5Palc0?=
 =?utf-8?B?NTBCUTJTTjlvb1hIT29VZ0p4T3NRU2EwVUpPaUdST1laUHV2RmNmbElRUTha?=
 =?utf-8?B?eEZ2NWlSM20xUUlFditkVjh2bk9memlQYUp6WG1GSzNPQ2dKNncwdWQ3dWw5?=
 =?utf-8?Q?3z7LPE5orrxNrH/w=3D?=
X-Exchange-RoutingPolicyChecked: CgpNeG8aKyNQUHHwMWMCNyHWN0HnX7E5mlsJ4u2OqxeKZ5NSrxeTWpSgqdw7Q3TWItUIPM0thv3y3ovmm8cAmHkXd3nQQYC4XqaPykWx4H+FVpv4YbEWV3c1YWrPmGUxAOeo0hLEhlCros9nm6W/AEBZTBq5u5/44nAnRe1wv8lm5dr2rGzK8CNV+BTjO1BdwtSlBhVAje/Xc6n6Bzw0AN7SmUgXj2jfcKE405Hc9ujHSIwAGbMns2IuhIkj8arFw1aAXE9hVSGRnDojBYmLyPsC+DTwdi5voMqB90a3VtSKt/M8wipH3AnoMlT88x0pNoeiVo/PoSoLhSI7+xjnJg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3af05170-9d92-4085-678c-08df54a85ec6
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:23:43.3091
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gDF0Wa36oqV4aoEtRxd33VoVvDDM2r48zSmFBwHnoInY0xQYtjIfTrs/FQY2uoaNYR7cC5/noDrzD3vqkmH8YXi2bhv1yaHKwsX6nhKWpfY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA7PR11MB9596
X-OriginatorOrg: intel.com

Hi Hungyu,

On 11/20/26 1:00 AM, Hungyu Lin wrote:
> Writing a PID to a resctrl group's "tasks" file moves that task into the
> group. Whether the move is allowed depends on the PID written, so
> rdtgroup_task_write_permission() checks it at write time, applying the
> same cred_ids_allow_move() rule as __cgroup1_procs_write().

cred_ids_allow_move() does not exist in upstream Linux (yet?). While the commit
you point to below exists in linux-next it is the first time I hear about it.

From what I can tell, this fix does not actually depend on cred_ids_allow_move().
Could the above mention and stated dependency just be dropped? Or, do not name the
helper but instead name the rule that both resctrl and cgroupv1 follow? Otherwise
this fix needs to wait for 

	https://lore.kernel.org/all/20261104-b4-cred-ids-v2-0-956213608f16@toxicpanda.com/

to land and I do not see it receiving much attention. 

> 
> It checks current's credentials. That may allow a less privileged
> process to trick a more privileged one into writing into a fd that it

"it" could refer to either process. Perhaps " ... into writing to a file descriptor
that the less privileged process opened."

> opened. Commit 1756d7994ad8 ("cgroup: Use open-time credentials for
> process migraton perm checks") closed the same hole in cgroup by using

This patch needs to flow through the tip tree which has a requirement on how
commits are identified. Please change to:

  Commit

    1756d7994ad8 ("cgroup: Use open-time credentials for process migraton perm checks")

  closed the same ...

For comparison you can consider the following examples of changelogs:
  commit 242c0ab4d51d ("fs/resctrl: Change last_cmd_status custom during input parsing") 
  commit ee3d4c81d89c ("fs/resctrl: Add monitor property 'mbm_cntr_assign_fixed'")
	

> the credentials saved at open time. rdtgroup_task_write_permission()
> still uses current_cred().

Doesn't "It checks current's credentials." and "rdtgroup_task_write_permission()
still uses current_cred()" state the same thing twice?

> 
> Use of->file->f_cred instead, as cgroup1 does.

Could you please instead write what this means. For example,
	"Use the credentials saved at open time, as cgroup v1 does."

> 
> Fixes: e02737d5b826 ("x86/intel_rdt: Add tasks files")
> Cc: stable@vger.kernel.org

Please place the "Cc:" tag below the author SoB. For reference, please see
"Ordering of commit tags" in Documentation/process/maintainer-tip.rst

> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
> v2:
> - Rebased onto commit 27369da9c651 ("fs/resctrl: use
>   cred_ids_allow_move()") in linux-next.
> - Dropped the comment change.
> 
> v1: https://lore.kernel.org/all/20261107093253.62518-1-dennylin0707@gmail.com/
> 
>  fs/resctrl/rdtgroup.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index 6e81b58e4cb8..c9b35fc2b513 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -725,7 +725,7 @@ static int rdtgroup_task_write_permission(struct task_struct *task,
>  					  struct kernfs_open_file *of)
>  {
>  	const struct cred *tcred = get_task_cred(task);
> -	const struct cred *cred = current_cred();
> +	const struct cred *cred = of->file->f_cred;
>  	int ret = 0;
>  
>  	/*

The fix looks good to me.

I am not able to tell why the comment change was dropped in this version, could you please
add it back? Just like you had in v1

	https://lore.kernel.org/all/20261107093253.62518-1-dennylin0707@gmail.com/ ?

Thank you.

Reinette

