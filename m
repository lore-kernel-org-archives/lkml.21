Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132380;
	b=Bqtcj24nYxBfj8AEFaM0Kh27aVJ8xh5AYVKUo+wx+vE06x7c23Bp75BAy+l2yg5TMpRh
	 RD1KCstt5hcXlsp5vIHMzj2aV7TkKUyLQOqY9hHp8RHUw6eN6dN/YmcYBMK/0hgbcvePp
	 AHEl49130hUHJ3SOGEbGplkZgfgEeXak6Y7N/791V+vaOdqrEZ/jnjyUhZDUbS2uMnWoo
	 LrdbsubzS8IrOa16MOwyA81Wt3T13vOCW/gASgW1V+TpgBuo0tjx3U2ZE75r/IaMKAyZN
	 rz0zr/Z0DqMn824cINvzoMpm6qxrazMB3kV2K7DDxh5o/XlaToOroCoDgiH75agWMZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132380;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=gUtTe3X7qbVdl6GXzqV9cuLm/SBVjWhnPdGty6PlgrM=;
	b=Cx3ASTBsig9lzIqePgmbDb9NtD/4l0pk2+4Ce7Tq/TuD8+neVKNTGNABoo6a8EEEN8Ta
	 MFhDt5A2RtdNoNirAmLEizv1OiiqU2fOol7yfxQ8pthqz2ztjsB4Xll6Ovj7aot9Tk+zq
	 qICD21wbo3kYQPcXK58zKJHB58YKrXTVQ3by0usU6cUB1JC5cF3sLFzrR64CNGZ3Fzq2G
	 pRL6FYIfBUWcSiEojFTbgCy70OmyJhyMQWuietbCSrT9QJDtkMZJEHO5DNzT7PvE+m/0q
	 VAvr6KIetvpqFuGfNoeN/zjFSdMH6psRd0H6h0ZgDKgkuByLY9mpMh3x8Y60XiCZIZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FYeL8dKF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B75606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FYeL8dKF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796132380; x=1827668380;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=gUtTe3X7qbVdl6GXzqV9cuLm/SBVjWhnPdGty6PlgrM=;
  b=FYeL8dKFLKMeKdy2wotoa4zKVcmX0w0rGQfwU/Xs+hOZIjIGtkLWl5o6
   ufGQlV0++9cbIiM4ZeLUoHsVo/ymvXsPJWahME+DrfK6bi0es40SvsnWI
   Y/867f4czXo5+n4204OlrG9AUu/HyJqWuIMnvhhqoBmpwOC+PzDlsuPH+
   uZ0uHAqFIZX7bzGYquQ2Zib2pWWs0JfCYn4V/UElZDMANIgtIiPhw7e5V
   6gXU4zd0StCe35FV6xfnv43W0Tq55rN8Xmtts6jxXTvmpTANmWVK3+y2p
   IQ1F45T8UrmqgPrhZvnSCheEnHPg+A0ALXgsxssnRghExcym7Ibc2gtGL
   Q==;
X-CSE-ConnectionGUID: dwQnvl62R+KOtByw3gEFsA==
X-CSE-MsgGUID: T557tHyySECykY2pbJCfGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4916976"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4916976"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 05:39:39 -0800
X-CSE-ConnectionGUID: fbwlmbjQSMuHFUuDZJOBOQ==
X-CSE-MsgGUID: FrDZR7TzTwyGPqu2nTOzIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="15209472"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 05:39:39 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 05:39:38 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 05:39:38 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.51) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 05:39:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WLOc9XXaWLl+qa70f4SPEdVeZIqh7csOX1nIKS1uDHa7S6p1mRTtZnKe+eQaHhcu2hUM+jlODNRPwrELvw2Yt+YLwY5ta7+j6nVMEd1Iv6rw3t/cvHwICaeB9E+Hk3KetnPF/yDAfMkXrD4dzx7uDC1dYr+Nw8p9Dn2MVeouBomvL0Mx4k1Kjpvu08T0aCPRyqCyGbar71rdwtT7Hm/QFkE/8J4K3rgycovlI9RHhLcV+ywGG2+p5euyCDDLcNeFLfaTfqL1iN6j7/Peh1V8E13GtU+li3X5KBI3izvkDo0bUFHJb6qD+C9ib27I332BXTp48cvN1RPSkoaMkfdmAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gUtTe3X7qbVdl6GXzqV9cuLm/SBVjWhnPdGty6PlgrM=;
 b=JbHZmPIyq3qJtRVZ6n6eUtB/fxh6MJvmyKayKtURNEy8P0c73iAen5xBogwuEIBnifHX0J9g+bVbC8d1olYdiXSe6IgsnfAuNctM9Xs1YUWoyRiPHyEZo8/3SJqwQf/zsw0QoH3XnOSYgjBYPi8z/7n/L9WbV1tEcveqXuKQv/z2VqLBNDpvaxq1mWugDJte+JeBcbKRAHUaIpddIrQJvyt/5luxmjNo7fWvpNyBE2syOqEvSRlrGkZPt+rGohkOz/kUlDuo0YDnM/KjBv9VOjSVYLf+CpG623W8vGV/LKLimYfpE0aJOFX6cmEtIT18kREfjVMZpaoZSAjcQzuEAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 CY8PR11MB7009.namprd11.prod.outlook.com (2603:10b6:930:57::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 13:39:34 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 13:39:34 +0000
Date: Tue, 1 Dec 2026 21:28:35 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: K Prateek Nayak <kprateek.nayak@amd.com>
CC: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>, Andrea Righi
	<arighi@nvidia.com>, Christian Loehle <christian.loehle@arm.com>, James Buck
	<jbuck2005.linux@outlook.com>, Usama Arif <usama.arif@linux.dev>, Tim Chen
	<tim.c.chen@intel.com>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC
 system
Message-ID: <aw7Lg5KYThW4wtWG@chenyu-dev>
References: <20261130081607.3814336-1-yu.c.chen@intel.com>
 <411e9712-b75d-48aa-8018-516760ed8204@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <411e9712-b75d-48aa-8018-516760ed8204@amd.com>
X-ClientProxiedBy: SG2PR06CA0237.apcprd06.prod.outlook.com
 (2603:1096:4:c8::20) To DM4PR11MB6020.namprd11.prod.outlook.com
 (2603:10b6:8:61::19)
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|CY8PR11MB7009:EE_
X-MS-Office365-Filtering-Correlation-Id: 10c20d64-87c7-41e9-e490-08df4fb08935
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: Urha1nM+sbwKPdWI1CbhEXxG71r5zbzmgP6EZnIppNp/kM2kFIOQ33kDx0EcAsw+awmZR68n7OhEbBSxg5bYbas1JX+5Rv4xRparMFFftsH1mMJNyzm+PP4qf79WY3wWPNDUnfPoD37WtGSGGcBpE4ttPqSYWrhd6nHBc8Rf/qjPp2e7eRBVi1X9R/aBOkUWbn9W1BfpxrCB1PSBtbDRjekb5VPEeDuGbXP3SyVJtcTiOtKAFnuwEtzk/nlX3EuFzJ+un1fQMOPlywb+TDwWtgn4lhqpbMUNeSsNV+/K1j6fdaic4K8i4FsGY8rujGfECvQax+hQ/iVRtk2QYmh4cdjhqWNTYj94zRpcEliJBg7rnqP3kzMI3mhDOqWH4IRc36AXaO4tVpdFi5hVp5a2IELf6uD/rO4djA2RROWrj4GWSfr/5njk4VPFY+nm2OXs7fKRBgICCPhkJEL6niJyk0iR1znceVPRfZ633eFiNMlavCfwPddQKrgKPWWUMAH1ZvfgMxTyElcYutNZ9Vugn5K9Qmw62MHorfXd+pqtbCdNPgDZvv56tDC7lquwlmitN7/imi4MOe6edrU+HS0/xHUaMjKJaoA0C/XvSxHqilQr+96ApHoJSD00EviQ+czqAe1uuo2QfxAieTbkbK848/7vNVAr9Dne+hRpPbXh09E=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cBoE+B/znz5EwhDmylR5MqyUCFlNNrWes0G24RT3bgVZh6u2TCrJKt4FSoy0?=
 =?us-ascii?Q?N3mwWGyxo3HHEQMZ2YT5p4jAHmCakaYuWq+egnw2+KdizSBEmYkDg8bBIX3w?=
 =?us-ascii?Q?wuKMQ7j+237MkmP/c3b1VzWC3DdK9VadBsNhy1ZQ+odoYPitHSgjd7olRJmL?=
 =?us-ascii?Q?mm2PN33Zc2I36F2plOZ+Xb62dlzfNwHbudfHpUzS/bC47OsA4HEWg4q1qL9N?=
 =?us-ascii?Q?kmSIVRmtXADoaoax3a6tiFUZUhXJQUp146zEpyES8mj45AgLAQdCNfiJFYUO?=
 =?us-ascii?Q?tTf1vdg5zl6/rExy2ee1epB7FE1DTWPOLmW1hL0UQg7tgYaWb0q26zdF/CLS?=
 =?us-ascii?Q?M+GfLoISO7hU85KVaQ+NLjv3OLqi2Y+py6VFDwVZOJGlcUePXuOgc9NrMM5S?=
 =?us-ascii?Q?sIAlRU0NZnuqyJiUEjDQ9Czigqr3SjqiRoQDbfY7RjqywT8a7B4UdqHVjDEZ?=
 =?us-ascii?Q?74sYC8/wwb2VilE+adQXlxP8Itldxn0po75VJWkS3kqHYXhS2QpBMwhHPgOa?=
 =?us-ascii?Q?kPXwce7uyE7C8U/jSTTxb7W18RyYrmXOeQwb6ZivTzrA6LnttznzDa5dtY8I?=
 =?us-ascii?Q?bpt8vH/N4/mfB390bO9fLhuggxQ1JjOtozjVUAXoYs8eh7Oo5ws8ixtbbM+P?=
 =?us-ascii?Q?YR7PJ7Z++t3kNRmhZO6k/CpHx1+d/WAntqnz9AkQ69HEB4yVMsba/PjOuBya?=
 =?us-ascii?Q?7LWj1zysaoQS2kLfpGnbOQiUL01EiseZsGPlFUKD+prVa+qjW9MhqNR0w7Ad?=
 =?us-ascii?Q?+ts9CU0hTTOoBEhmmkV9EqJ1JG/SRLtgLh+wQ99UwOlF6FpkqrDNa7S9AYG4?=
 =?us-ascii?Q?8BBP5srhjxgeiRepHD3cebUZnA8/jAEmSX76euo8gwRrygkg0e5e5LVNRxLx?=
 =?us-ascii?Q?rG3xz6EtpqvMCXK4qNOwi41+hanK4P6Cm4kEs40upt9ZxI/gwDeWVEamm3ka?=
 =?us-ascii?Q?NFTV+zSbHZQ9I42Cs4/tINZwEx3iZhuhWNFw2cXv2xFoq6ym7nIw2Xs8VNce?=
 =?us-ascii?Q?VfZ7W872tXjcxV/WOPxcNPxL/bKzl/8X9+513/swSwqrl2qQqTwp2o1KKlBw?=
 =?us-ascii?Q?1D0QL5dJsUntZxIZkNGsy+cYNuNJB2BB8rCUgVkpBjXKWkDfnn4W2W8I3WhM?=
 =?us-ascii?Q?NbOyeI1HLfm1fFde1hCP4OuU0yegVTPJDKPmOkVptASMUvspEkKBOg0E1ElW?=
 =?us-ascii?Q?+gCiSuuqqwsdVvCLhMB5A5qT9vslMz/F7MhUG4HnxOscLziLyo2/SNO5SRAJ?=
 =?us-ascii?Q?XhEDS+VU1c0AFqf+7FOaAG8JSR/EJuRIf8yDPwEse2L0n47nfQcGa9BkKFtP?=
 =?us-ascii?Q?No3YmXQYibw31upNoKB0LQofmMVt/kktGVrxtjpAtG9poco/cA3iSADXPnTJ?=
 =?us-ascii?Q?fJjmZUFKR9gSJPfCZDfqHotwx65kCOnupvAfhPTJUt7GlcmmIr4YLY9LZh9C?=
 =?us-ascii?Q?yMhCmtNL47B10FEIDroIl14SeQtbiJ48Z/wQgIdLhlyfxku9toK9Y+wJ/9fu?=
 =?us-ascii?Q?MZrmiHnwL2S9LC9ANaP8jqSZCiXSsQrYEbE/W6jpvcCbmpPm5Mfdp7GaSbP0?=
 =?us-ascii?Q?bA0Ba9AJP/Gxya1nHiwQ1a/AZ92KmUIk89Rnt6Ywm+9R7kXjNtUy6XrQ70z5?=
 =?us-ascii?Q?JSm1l29K5gfMMg8Evjp6TM/rYQy4D1vVQpIt4if4WfZcTq39MsGdJuaFv3wf?=
 =?us-ascii?Q?BQM3R6CupFXVQ+dKE18OsUyvnpWSwMaqIpYgb8jzeTtRS5saps5f2mDqPXHj?=
 =?us-ascii?Q?NqhtGM4kRw=3D=3D?=
X-Exchange-RoutingPolicyChecked: d70QNAfaJwI5uhOVHl98gfheco/ub4y/5Kwbl5dJYhR40Chr/peDz9B4xHI0YBcnqbJkzJr7Qj2ZYi8Tz6c5/7aLOfGN2bGD3Cf7/1LoMIpXQUSnCPklJjt3Oxb51fEDPxcbbxwsE1NRCAMUofli3osRyZ1gJ0b8P/PkyNX2hfxWfugwBuCexsSzwPSEAyiWFIRjI/i3xp8oi176+KmzdHuFjnzhW01VkNWGnYyuZaDw5UQunDfzWwIp5FWZOoIQGAREmZHIEaRkgzk7txtGX+7x2iFv7AFMJP809wA7HOr4ymWrZVnOcZlGOM80ist4WIuH+RK9jZ/AL3UnLaiwNA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 10c20d64-87c7-41e9-e490-08df4fb08935
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:39:34.7425
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SirGAQbHV8G/hMls3UByC75K+GJVIqrfTy1Fq49OwQfzYRAjiRvwtEWJwQ3yZino5gC0mT/Ot5L5Q5lBi19tYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7009
X-OriginatorOrg: intel.com

Hi Prateek,

On Mon, Nov 30, 2026 at 03:58:09PM +0530, K Prateek Nayak wrote:
> Hello Chenyu,
> 
> On 11/30/2026 1:46 PM, Chen Yu wrote:
> > It was reported that scanning more CPUs on a system with a small LLC
> > benefits the workload more than limiting the scan depth, because
> > scanning more CPUs does not cost much and work conservation is
> > preferred. After commit 61ea17a63719 ("sched/fair: Add SIS_UTIL support
> > to select_idle_capacity()"), James reported that one CPU-bound
> > multi-threaded work on his big.LITTLE arm64 board Orange Pi 6 was
> > impacted a little bit.
> > 
> > Expand the scan depth so that systems with fewer than 32 CPUs per LLC
> > behave like a 32-CPU system. This way, the scan number can be scaled up
> > for such small systems.
> 
> Following are results from my 2x128C/256T Zen4c server.
> 
> tl;dr there are no surprises and a few winners. All data points that go
> negative have run to run variation and the stable ones are neutral or
> better. Feel free to include:
> 
> Tested-by: K Prateek Nayak <kprateek.nayak@amd.com>
>

Thanks a ton for testing!

Chenyu
 
> Full results:
> 
>   ==================================================================
>   Test          : hackbench
>   Units         : Normalized time in seconds
>   Interpretation: Lower is better
>   Statistic     : AMean
>   ==================================================================
>   Case:           tip[pct imp](CV)      SIS_UTIL[pct imp](CV)
>    1-groups     1.00 [ -0.00](11.96)     1.01 [ -0.53](10.38)
>    2-groups     1.00 [ -0.00]( 9.23)     1.05 [ -5.11]( 3.15)
>    4-groups     1.00 [ -0.00]( 2.59)     1.01 [ -1.28]( 2.08)
>    8-groups     1.00 [ -0.00]( 2.72)     0.98 [  2.15]( 1.98)
>   16-groups     1.00 [ -0.00]( 1.66)     0.98 [  1.91]( 1.18)
> 
> 
>   ==================================================================
>   Test          : tbench
>   Units         : Normalized throughput
>   Interpretation: Higher is better
>   Statistic     : AMean
>   ==================================================================
>   Clients:    tip[pct imp](CV)       SIS_UTIL[pct imp](CV)
>       1     1.00 [  0.00]( 0.60)     0.99 [ -1.21]( 0.11)
>       2     1.00 [  0.00]( 1.34)     0.99 [ -0.52]( 0.11)
>       4     1.00 [  0.00]( 0.25)     0.99 [ -0.75]( 0.10)
>       8     1.00 [  0.00]( 0.05)     0.99 [ -1.24]( 0.47)
>      16     1.00 [  0.00]( 0.17)     0.99 [ -1.12]( 0.28)
>      32     1.00 [  0.00]( 0.09)     0.99 [ -0.77]( 0.03)
>      64     1.00 [  0.00]( 0.23)     0.99 [ -1.11]( 0.18)
>     128     1.00 [  0.00]( 0.39)     0.99 [ -1.26]( 0.09)
>     256     1.00 [  0.00]( 0.16)     0.99 [ -0.90]( 0.33)
>     512     1.00 [  0.00]( 0.91)     1.00 [ -0.17]( 1.00)
>    1024     1.00 [  0.00]( 0.07)     0.99 [ -1.33]( 0.30)
>    2048     1.00 [  0.00]( 0.11)     1.00 [  0.09]( 0.44)
> 
> 
>   ==================================================================
>   Test          : stream-10
>   Units         : Normalized Bandwidth, MB/s
>   Interpretation: Higher is better
>   Statistic     : HMean
>   ==================================================================
>   Test:       tip[pct imp](CV)      SIS_UTIL[pct imp](CV)
>    Copy     1.00 [  0.00]( 0.56)     0.98 [ -1.55]( 5.30)
>   Scale     1.00 [  0.00]( 0.61)     0.97 [ -2.73]( 8.24)
>     Add     1.00 [  0.00]( 0.45)     0.96 [ -3.62]( 9.34)
>   Triad     1.00 [  0.00]( 0.44)     0.96 [ -3.73]( 9.41)
> 
> 
>   ==================================================================
>   Test          : stream-100
>   Units         : Normalized Bandwidth, MB/s
>   Interpretation: Higher is better
>   Statistic     : HMean
>   ==================================================================
>   Test:       tip[pct imp](CV)       SIS_UTIL[pct imp](CV)
>    Copy     1.00 [  0.00]( 0.30)     1.00 [  0.46]( 0.26)
>   Scale     1.00 [  0.00]( 0.70)     1.01 [  1.33]( 0.25)
>     Add     1.00 [  0.00]( 0.48)     1.01 [  1.49]( 0.25)
>   Triad     1.00 [  0.00]( 0.45)     1.02 [  1.60]( 0.30)
> 
> 
>   ==================================================================
>   Test          : netperf
>   Units         : Normalized Througput
>   Interpretation: Higher is better
>   Statistic     : AMean
>   ==================================================================
>   Clients:           tip[pct imp](CV)      SIS_UTIL[pct imp](CV)
>      1-clients     1.00 [  0.00]( 0.10)     0.99 [ -1.40]( 0.30)
>      2-clients     1.00 [  0.00]( 0.25)     0.99 [ -1.14]( 0.27)
>      4-clients     1.00 [  0.00]( 0.27)     0.99 [ -1.05]( 0.23)
>      8-clients     1.00 [  0.00]( 0.28)     0.99 [ -0.88]( 0.23)
>     16-clients     1.00 [  0.00]( 0.20)     0.99 [ -0.99]( 0.26)
>     32-clients     1.00 [  0.00]( 0.51)     0.99 [ -1.19]( 0.55)
>     64-clients     1.00 [  0.00]( 0.80)     0.99 [ -0.90]( 0.69)
>    128-clients     1.00 [  0.00]( 1.20)     0.99 [ -0.89]( 1.07)
>    256-clients     1.00 [  0.00]( 1.08)     0.99 [ -0.69]( 1.17)
>    512-clients     1.00 [  0.00]( 1.98)     1.00 [ -0.38]( 1.83)
>    768-clients     1.00 [  0.00](27.74)     0.99 [ -0.61](28.47)
>   1024-clients     1.00 [  0.00](17.72)     0.99 [ -0.59](17.95)
> 
> 
>   ==================================================================
>   Test          : schbench
>   Units         : Normalized 99th percentile latency in us
>   Interpretation: Lower is better
>   Statistic     : Median
>   ==================================================================
>   #workers:  tip[pct imp](CV)      SIS_UTIL[pct imp](CV)
>      1     1.00 [ -0.00]( 6.54)     1.00 [ -0.00]( 5.88)
>      2     1.00 [ -0.00](19.21)     0.92 [  7.69](35.25)
>      4     1.00 [ -0.00](18.56)     1.30 [-29.63]( 2.86)
>      8     1.00 [ -0.00]( 8.25)     0.89 [ 11.36]( 3.88)
>     16     1.00 [ -0.00]( 0.97)     0.98 [  1.69]( 1.97)
>     32     1.00 [ -0.00]( 1.31)     0.98 [  2.25]( 0.66)
>     64     1.00 [ -0.00]( 2.64)     0.94 [  5.84]( 0.69)
>    128     1.00 [ -0.00]( 0.97)     0.96 [  3.66]( 1.53)
>    256     1.00 [ -0.00]( 2.17)     0.95 [  5.39]( 0.22)
>    512     1.00 [ -0.00]( 0.51)     0.96 [  3.98]( 5.43)
>    768     1.00 [ -0.00]( 0.49)     1.01 [ -1.43]( 0.70)
>   1024     1.00 [ -0.00](11.28)     0.92 [  7.57](10.34)
> 
> 
>   ==================================================================
>   Test          : new-schbench-requests-per-second
>   Units         : Normalized Requests per second
>   Interpretation: Higher is better
>   Statistic     : Median
>   ==================================================================
>   #workers:  tip[pct imp](CV)      SIS_UTIL[pct imp](CV)
>      1     1.00 [  0.00]( 0.15)     1.00 [  0.00]( 0.15)
>      2     1.00 [  0.00]( 0.15)     1.00 [  0.29]( 0.15)
>      4     1.00 [  0.00]( 0.00)     1.00 [  0.00]( 0.00)
>      8     1.00 [  0.00]( 0.00)     1.00 [  0.00]( 0.00)
>     16     1.00 [  0.00]( 0.00)     1.00 [  0.29]( 0.15)
>     32     1.00 [  0.00]( 0.00)     1.00 [  0.00]( 0.00)
>     64     1.00 [  0.00]( 0.00)     1.00 [  0.00]( 0.00)
>    128     1.00 [  0.00]( 0.15)     0.72 [-27.71](18.44)
>    256     1.00 [  0.00]( 0.44)     0.99 [ -0.57]( 0.44)
>    512     1.00 [  0.00]( 0.18)     1.00 [  0.20]( 1.35)
>    768     1.00 [  0.00]( 0.91)     0.99 [ -1.26]( 0.00)
>   1024     1.00 [  0.00]( 0.60)     1.00 [  0.32]( 0.44)
> 
> 
>   ==================================================================
>   Test          : new-schbench-wakeup-latency
>   Units         : Normalized 99th percentile latency in us
>   Interpretation: Lower is better
>   Statistic     : Median
>   ==================================================================
>   #workers:  tip[pct imp](CV)      SIS_UTIL[pct imp](CV)
>      1     1.00 [ -0.00](30.82)     0.68 [ 32.00](27.25)
>      2     1.00 [ -0.00](18.14)     0.33 [ 66.67]( 0.00)
>      4     1.00 [ -0.00](16.75)     1.00 [ -0.00]( 4.84)
>      8     1.00 [ -0.00]( 4.08)     0.92 [  7.69]( 0.00)
>     16     1.00 [ -0.00]( 4.43)     0.92 [  8.33]( 4.56)
>     32     1.00 [ -0.00]( 8.13)     0.91 [  9.09]( 5.00)
>     64     1.00 [ -0.00]( 8.13)     1.00 [ -0.00]( 8.13)
>    128     1.00 [ -0.00]( 0.00)     1.00 [ -0.00]( 9.01)
>    256     1.00 [ -0.00]( 8.63)     0.95 [  5.45]( 2.02)
>    512     1.00 [ -0.00]( 0.00)     1.00 [ -0.00](34.62)
>    768     1.00 [ -0.00]( 0.15)     1.00 [ -0.00]( 0.00)
>   1024     1.00 [ -0.00]( 0.56)     1.00 [  0.41]( 0.59)
> 
> 
>   ==================================================================
>   Test          : new-schbench-request-latency
>   Units         : Normalized 99th percentile latency in us
>   Interpretation: Lower is better
>   Statistic     : Median
>   ==================================================================
>   #workers:  tip[pct imp](CV)      SIS_UTIL[pct imp](CV)
>      1     1.00 [ -0.00]( 0.14)     1.00 [ -0.27]( 0.14)
>      2     1.00 [ -0.00]( 0.27)     1.01 [ -0.53]( 0.24)
>      4     1.00 [ -0.00]( 0.00)     1.01 [ -0.53]( 0.00)
>      8     1.00 [ -0.00]( 0.00)     1.01 [ -0.53]( 0.00)
>     16     1.00 [ -0.00]( 0.00)     1.01 [ -0.53]( 0.00)
>     32     1.00 [ -0.00]( 0.00)     1.01 [ -0.53]( 0.00)
>     64     1.00 [ -0.00]( 0.27)     1.01 [ -0.80]( 0.00)
>    128     1.00 [ -0.00](24.01)     1.10 [-10.35](29.02)
>    256     1.00 [ -0.00]( 0.23)     1.00 [ -0.00]( 0.26)
>    512     1.00 [ -0.00]( 4.83)     1.08 [ -7.58](28.30)
>    768     1.00 [ -0.00](11.38)     0.82 [ 18.47]( 0.75)
>   1024     1.00 [ -0.00]( 2.33)     1.00 [ -0.34]( 1.75)
> 
> -- 
> Thanks and Regards,
> Prateek
> 
