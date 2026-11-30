Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079967;
	b=V8L4ChA9XG2G0zwpQfXX8eyp6aOURAXjT+j0HP4qE4qJZQi4ghIeQRD2JFmXV3ri9rkk
	 KITrqAdgE7HEWvsUWyPT5Aijg29VO9vvjDyGJBuNB/Swi54QYBqUIfT9djzzfdyxU49BK
	 ESpEkK0Tt+NiTfky5GU9uW9QSEZLk1PyZG2P03qVskziDKFK+CM7dN94jgAnNnTkYacYq
	 uA8p3pELNDOoDSgxb4J3Z5QhnK0qFFL9MfpKTvmgpvo6h/qWRXWf+kX+KjgKDzb4mJ4Mn
	 WXMIAz1tvUi3RYbs0lnvV1+nVFItHby8aSnJj52e8fJyYomJY6+T75WKu8lXVNcgRdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079967;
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
	bh=Df20ofwy8Y9kDPr2MkAUNbQy5CClv+GPQ4DteSXMUD0=;
	b=yiijRCtLmUEG1350et/e+9EtGfDt3E2ZrVncnSqnZ9eB7RBLPKhfqfYbLd8V0wOGWWHA
	 m44FxvxvXqjxAkvUiCwhGiUNShhg+0oRyUKue90fO32NF5J8UqPQ72PzMuNbEF9z0iZMd
	 VGfW4u2UNmgxKRtc+tx3mJGXPAGT6bRcAQC13/yYfoseMIa+SeTb6xCEY3sXPgqb4OdzP
	 K0vKPeE7AsgG7UtwNGvIP+ilGe0OjdH8CpM0XzCd3sXUybjIUJ4tJpiaTsmdQlh+0ci4+
	 NfUxrieZsobLxD/VNJpbz7OKtYtiBe3DbPznsLtmzkR5DBvS7ckqohKXeCaaFS28COw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j8aJ178R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D380E606A31A;
	Mon, 30 Nov 2026 23:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D380E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j8aJ178R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796079967; x=1827615967;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Df20ofwy8Y9kDPr2MkAUNbQy5CClv+GPQ4DteSXMUD0=;
  b=j8aJ178RwOjBihtpLRmnoISkFP95oSb3wYjeFCnGJqYva/SbOjqQNNgg
   lMgODWsZmf75NqgnziNd8XeW3vYjjNuw6gx0hZIYvezwT25SYgMDrcy9o
   dVgHntQe3/2ET0gnJjKWs+8HudiizIJwKQMJlUX1ITZkxw6fy4XFKzU0O
   QA/7NtM3Kyv851yn0bZl3NArUmX5KP/unR4Ceu3ml7W5/+xhQnjNO9mlw
   BHD91/aq2mbXfCFfAYVioe9Q+sNnCHdFaURd/r94ghy05DikLs9kYoGrq
   LlBGrYF21pvVJ282+jIAmZWqhRj2e9YCZcq92RksO2mAiXf7iQKX7Gz6b
   w==;
X-CSE-ConnectionGUID: B5QSE7AiQw6A3r8P7f5cKg==
X-CSE-MsgGUID: VYNx5ww1Rc6cOWpOVO2zfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4840336"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4840336"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 15:06:06 -0800
X-CSE-ConnectionGUID: AAyJVda5TASRnZixY7Ib5Q==
X-CSE-MsgGUID: mPK/3PTVTmeCl3KWJgvGjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12913567"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 15:06:06 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:06:05 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 15:06:05 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.6) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:06:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HxU/cbRDd1sYxOiXwGkpbQ5qVsdAmM43KCxqtUeh3+ReeANtFld35aY/tl7sUWme073X7Y0W75KLa3hiuZKksiA+Et1BUDS2L6ZMN2fkVtjf6SXwmspD0Pmsd9T3MRRcn6QmPfA0aXttUB6ooD3OpSbV47q+/UmyA8duVpT+6nMPpdQEuxmEce/XT3fJHj9KD7gos5CtYQM2arWATIUF1qMHIv/1QuJVASq2iHH01ArUkOR8kxNgi7Zl66THXqygIli10SH4WA8oWXa6h0n2tA22sGeMoZCSchyynd3WjZE0xYzBENFPmX78jwGPQm6w+Z8dDVP5gtZceqVoezriKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Df20ofwy8Y9kDPr2MkAUNbQy5CClv+GPQ4DteSXMUD0=;
 b=u4+cVR8bjOy2cukyWVAh8ugavbmEyD4+yOWtnd7FH0dZXw6e1HWbJpg/uBhw2GqiwOgelu+xWdSfkTtjvnkKOiDJ5gq83bngHFDYivPXfnV2gIfO7ddwb6TxD37cAgNR5sZXk4QZWQMIekGqSSmBSOU+sH2ov9RGbb1uxHz2dj//YEcT4KDrbTQtu21+IOUEvtnN0kfUgChpb/QhnPY51ZFSs0/1tFJtzT1xoIhPpov7Od3Jefzrb+Jr+rWKiXWhY5knJUtvxY8LlqoDaz03T75Q/+DTT6d6blNSHmiZo9syB1kNLuadtXGmIrFRmywQ6zuBaJKGZoHndev2+ZSyCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by DM4PR11MB7325.namprd11.prod.outlook.com (2603:10b6:8:107::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 23:06:00 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 23:06:00 +0000
Message-ID: <4f519241-e96a-48cd-9dc6-6fcfc7fdc011@intel.com>
Date: Mon, 30 Nov 2026 15:05:58 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/5] ice: retain the adapter throughout hardware
 initialization and teardown
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>, Aaron Ma
	<aaron.ma@canonical.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, "Andrew
 Lunn" <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <netdev@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, Eric Dumazet <edumazet@kernel.org>,
	Alexander Lobakin <aleksander.lobakin@intel.com>, "David S. Miller"
	<davem@davemloft.net>, Richard Cochran <richardcochran@gmail.com>, "moderated
 list:INTEL ETHERNET DRIVERS" <intel-wired-lan@lists.osuosl.org>
References: <20261019105155.3793063-1-aaron.ma@canonical.com>
 <20261019105155.3793063-3-aaron.ma@canonical.com>
 <62a43d55-f114-45a5-824f-c09f87bea537@intel.com>
 <7cff0760-9b01-4aa6-87e1-45f43186f9e1@intel.com>
Content-Language: en-US
From: Jacob Keller <jacob.e.keller@intel.com>
In-Reply-To: <7cff0760-9b01-4aa6-87e1-45f43186f9e1@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0353.namprd03.prod.outlook.com
 (2603:10b6:303:dc::28) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|DM4PR11MB7325:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e55eae3-da9d-40ea-82d8-08df4f367ff3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|56012099006|10067099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261021135927099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: IOrQCzeS0hBk8nkCVhxxY0I3xTBTlkHU+NBdKEynozLuLinZ7r1xRslJ7TEk57Y0g1EOayF4dtBB6jFAWVARpYwpPCGvLl4KYnzNguPqC46E4cTx5x3dhn0yyHTYAO6zJcYVCIn5mauHK0tUEEWnjTlBp6FWgAKkzICD/X9Zk8hFcn0aNIekqdDSTmQG/uiI+oupAzF1gxbBotvARKwjt7PM0pgCmCT16Nra/vLvKa9Kl62wgzZdiWVrzd2TJZoA1XXZez64LPDsJqHBhZUp7kxh2vRVRVoWYnAaQ3pxFqajY+AxGOmAlaPU7nU5qR0YTpMvUf4U/Ve+QgEwKyjHGCuDZaOz8wQvoN9o/GhTKRp9p+Ba+z1lpjnbVSSlEXqBoBpw6aP60t7X/q+C6KDWCEik25SIvzCrprFyLFczBhzcvxfCw9BG71/l+u8+G49Qm5AY2GjqYFvs21Um7K7LzYTIRzaOayOWPHL4HcQzFPU3CYgGXYMGfbbIJRQGhDrbjZAaC72rEjjggh11vCVwDT9U17aqjsHXo9O/MBG/yvnptUegruAAJBADtaJdFZXfTU2BMpYgFQ3erhskEa98vOIPtrO2wXJd0tsKNO+61xuWOF3JVTvjt+b6LGRTb1xV
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8451.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021135927099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NngxcFlFMm9CcHFmZGRhZ2VEc3lyU2d2V1ZLN2FTVUNYUm5TSmpEa2hhZVQv?=
 =?utf-8?B?bUYxYmxVbHNONGwyVTdtbG83a0p5SDRMVS9NM1d3R0pCNE1FRmsxSnNCT2tz?=
 =?utf-8?B?cUFTSTFVbk55NWhHeTZxNS9wd0EwNjlVYmIzYlBOVFlnOS91WW1hVzZoWUV6?=
 =?utf-8?B?VmNoeUhHMEFMaHBXUjhNR0cvMm53elNTK2wwTkdBNjVPRnhvcHROY1dFd3RM?=
 =?utf-8?B?Z29vV2xxUkducUhyT2FvRWMxRE91bE9OVmNjUklvd3BuV3BOSHNOQ3FnNXEx?=
 =?utf-8?B?ZmtGUC9DL3dtaUJEOW40SkVlOUNwWFowakhPN2M0aEduNm5SOFNjZzNERk1a?=
 =?utf-8?B?dUZ0cVcwOElvOVFhMHNMVDV6V3RBSTJWcWZuY2RHS0lkQzhYQklINnM2UkVS?=
 =?utf-8?B?K0NGeWJ4N3k2ckdnQk1GOHdhTzd2RWJkUnUxbVAzdWxGVlNJdDB0NkRrbjZw?=
 =?utf-8?B?THg3OTVZMUtOUXdnOEpuOG1WTnVpZjAwcHNiVGFRQmlhM2tJKzhtREtheGJ1?=
 =?utf-8?B?eFpqQlhiR1Z3aUwwS1JDTnM4Q0JQL1dYMkx2N3JoRFlKOUhRRFFqVnM1eFFV?=
 =?utf-8?B?RkFuM0Vka3NLMUl0TjJzV0k5THB4Zy9wQmNvUnB0T0lPUk9qK0ZPb1huaDFv?=
 =?utf-8?B?cjdFOVJ6empTWi8vTS9KNjAxVUw4YU5Tb3BvUUplUTlreklSWlhyWksrQi9l?=
 =?utf-8?B?LzBsclBxZmJwd05QV1ZlVGF4UUM3b25vQ2dqNFRjSkRGR2ZEWG5iMEdDcGxL?=
 =?utf-8?B?eDd1SnVyV3hBZlJSaDluYnVXaWlGcEdocGYxQ0tPVWZsYTRLL0hHblNUR3kr?=
 =?utf-8?B?UUJGUXZ4SmNWTGpRSmlxMGQ3bFJCSCtOZkhqUTZyaERSNmI0QVRwTXBYV3Jy?=
 =?utf-8?B?M1gwaXlCS1NCQVdDNkY2V1orKzRPNjlJNk5NZGFzTHdGNzF2MDVCVExBSUwz?=
 =?utf-8?B?OE1mb2U4K2JUTUFUQ0xUTXB0bWRZekxYbVRhRGJpQXRvaWNmSWkwa25VTHRx?=
 =?utf-8?B?UkR6bEtVMVZOeWJYQnAxY1krTFFQSFF1b1VGa0Rrb3dyek5Od2NaT3hTaGNs?=
 =?utf-8?B?dEU1VnhGWFJrTWRleHAwQjNodWtRaFJDQW5FelZCNlJKN2tjczdkTDAwUGNp?=
 =?utf-8?B?d2lkczAxQnBuQWhBeHRTNmRsVjJha0YvSkU1eFk3RGROSnNrc1BiaUptcWw1?=
 =?utf-8?B?NjNzRURSRFg3ZXBTTkdXK3ZJSFFQY2FnQlhJUTlYVTdxeXZiMkJUSi9lNGQy?=
 =?utf-8?B?WjhUNVBRWWRRUGVRQXFKSUFKT2ZGVnNFemlTbzN4VmpadGxYWHRPQ2dXSHFh?=
 =?utf-8?B?aHJiUzQwdWZETnVvMkFhRUZNVjZuekV4dWNMV281b2I4alpReWJQSzJQeEIr?=
 =?utf-8?B?a3BOaFRSNUhGV1ZMQ0RiMFNQS0RaZndOSkdvWFg2YzN2NWNMZlNta21Jc2hM?=
 =?utf-8?B?MFhqNktuYzRFR3duY2p6M1VBL0JJbHJIcEs4OWVNbWVVL0wvTTFRQncxS0Mz?=
 =?utf-8?B?UzlPTE1QVDY0QnZMSVdKTHNWc2Fickl0WUQyRTZ2a3JwRWt2aXZEOVNjNEMw?=
 =?utf-8?B?UThiU242cDNabkhCR0pBNTF2aEliWEdNT3lneXVPZy83bUp3a2FZSk1Lc1F4?=
 =?utf-8?B?U0Y1UWFlbkNvZk5wd0xzSDRweDFFcGpFblRGY1RndHdWY2JQVVI2T0E2WXBW?=
 =?utf-8?B?OFBIMm5rMTJhdDJ0dTlSSU9aWEhZeld4eXJpeTl4SyttMzRFb1BHRFNsS1A1?=
 =?utf-8?B?YzVja2VIM0VNSzlBcSt2K01iNEJlTkNyWFpGV3RaaG0wQXNzTXkyM0lQVkpB?=
 =?utf-8?B?cGJLdXUySzQ1R1ZVL1BEakgwWWVzZzJPN083U2FlY2p1OHl3WElJWm51amEv?=
 =?utf-8?B?UE9GeVBaTlZCTWdaMjV3cWtOeE0va3VvUkRKdjh5ZklkVVJwekpTaHNVOHVo?=
 =?utf-8?B?Sm9WZGpQdDRsMzFHK2JSK1dacE53S3E5SE1XL09oNk5KMmdPNk9kdktBbTNO?=
 =?utf-8?B?WnV3MllaQ0ZZekZ4YmpzdCs2Qm50Q0lBWjZNYmlqRG0rOWIzbWJzMzVSdGoz?=
 =?utf-8?B?eXBkMEh5R1pnVDVXRVZ6dkNkc0NQUEE2S0xnWVZWN2NYcjN3UmpWcndQOXkv?=
 =?utf-8?B?dEF1OTRvZTBlTGhJRTJCcVVxMElBanpOeitDU3NqcGVqV0lRa1BJS29kcTBy?=
 =?utf-8?B?ZXZ2czJ6cWgxSlVpa2ZpMmVpc2tiL0N1Q255emRZbm5wdzVVT1dPSEtuWExn?=
 =?utf-8?B?UTRSczVtSFVaQk9LWWVIVXNqK2NMcitJbksyUHlQR1ptNTdPNXNuK1B3bjZh?=
 =?utf-8?B?VCtMOVhHUGVRTHVhMzdkNGo1SkJZUEZxT0ZqRUgwb3k0MzVGdWMydz09?=
X-Exchange-RoutingPolicyChecked: pX2THs6uBczxi0usnAeAyjc52v+4h1qzPOq/vzA4nCI1+1zt0KyypofRof9IOP2TVKdvgWU9Mi1UFLP/byZxZ2a2mzwwcnh0rpbJju/eK0ZRxfilg94FueFPSA194vDDRplatQCenvRf4o/5jmeTtA3M+vUpYFD37vVyvbov/JN6TEgn4Kh54SGdRTEcJt5X/Z413mLEYpFe7kfYTu8Z0jYvNmVFqSanpbBw+5RppItvIa2i5h9zxHWC0r6X4n5K8SuNbvO6dNF9dkwmqV81IA873bifTKphi7tmlSbXQDWVEdAuWzlcpPfgnPbF9QrqL/VY4BiMfrWiGo2hTvazcw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e55eae3-da9d-40ea-82d8-08df4f367ff3
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 23:06:00.4819
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R09cpwLN3dgQmBqzeqlnb6WfngR6zqzOmChel2bkGnxMAh6lyfGXVzW356GTHOCaWacstfU80h5eXj0KPhfmUo8Va8suiZM9uoZ7lND36ag=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7325
X-OriginatorOrg: intel.com

On 11/26/2026 7:12 AM, Przemek Kitszel wrote:
> On 10/20/26 11:24 AM, Przemek Kitszel wrote:
>> On 10/19/26 12:51, Aaron Ma wrote:
>>> Adapter-scoped synchronization must be available to Admin Queue users
>>> from initial queue creation through the last teardown command. Probe
>>> currently obtains its adapter reference only after hardware and package
>>> initialization, and error cleanup and removal drop it before hardware
>>> teardown.
>>>
>>> Acquire the reference before either normal hardware initialization or
>>> firmware recovery-mode initialization. Release it after hardware and
>>> device cleanup, balancing recovery-mode probe failures and removal too.
>>>
>>> This establishes the lifetime prerequisite for moving package ownership
>>> exclusion from a module-global mutex to the shared adapter.
>>>
>>> Signed-off-by: Aaron Ma <aaron.ma@canonical.com>
>>
>> it was me to move hw init before adapter init, to make hw details
>> readily accessible to the adapter
>>
>> but I agree that SW lock protection covering HW reinit will be great,
>> and my needs could be achieved by other means, even if less elegant
>>
>> so, I'm happy with your patch
>> OTOH I have a big series that git-conflicts, would be easiest if your
>> series will be merged first (so I will adjust), but I don't want to be
>> delayed (will be CCing you on it going forward)
> 
> this was merged (just this and 1st patch of the lined series):
> https://lore.kernel.org/netdev/20261117094913.100756-3-
> przemyslaw.kitszel@intel.com/
> 
> to make your and my needs met, I think the right solution would be to
> move ice_hw init/deinit into ice_adapter constructor/destructor
> then holding ice_adapter devl lock will be both easy and natural
> 
> the "init_param" param of ice_adapter_init() was initially meant for
> number of PFs (taken from ice_hw), but I will pass in v8 of my series
> ptr to ice_hw
> (talking aloud to make it easier for you to base over it and/or comment
> early)
> 

I need the ptr to ice_hw or something equivalent as well in order to get
the device type for the timecounter series :)

Thanks,
Jake

>>
>> the real thing is of course the 3rd patch not this one
> 

