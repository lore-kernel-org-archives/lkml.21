Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145841;
	b=BzAsLecZGYtvmeCJnGvm1VJqbfRMWyA2OYh7iwIU4HeNM6bo0pagdq2A68UQjKlwU4je
	 wPFRV7LbrGAVMLkeI2mQsmcGql4FhLyK9m08fQ20VtoOKg2e0EzU2pz9qy6hyY9zSRWC2
	 RK6RtNJ8s0WBoZ5Z0Ymt7keF0byTEjPT75A4Yf+GmIYKg5GLIC7WdK8Tobuv1gfDT4JwT
	 1y2p8HXqKBzs2kxNcleNS3J7kY1pebGFKNTXycu4MU1Z+FVRPEDEC7Xhhw/LrfUzxidwJ
	 jIhufIshxfFWp1mcQhYHs7Vm5qFKgic4Lpf+FngZDKPzsWrf9mY1ODMWL0lWntl2uZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145841;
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
	bh=ZH6yZwFU35l4O9Gr1L4KVg8vDvFQdtdeHUF6ox407Do=;
	b=bw9GYwFLtxBzOjAHgUD3uw1LCAdfCW+i5PubRETB98O21UDyM16bXQGx65NQVmCFs8FG
	 3JXJiHPyHi4ypXcIXKUmR3ZiLJeafX7Ex/IqRr8TneNd/iuMCipaOTDi8W8K8SiBFJQ01
	 XMwZ/BGg16O2e9df38O1PSKgeW5hWZkgFtqWn3JYePlyqza7yvdaKd8hxq+C+MRRpvWL3
	 wHytscnxKHWrIAqsHuV9Y6Qx4wmz+Y24H+iAMzeEM3xp4z8v8yQjntbB+YKAA9mLjl/e9
	 sr5SUcai1oFF7Xo5Of3GCN72XJkyTPblSYUGDVeaB2wQmHlyX6k4nmu1PaA1uYaoPwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n+eKD5E+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAADD606A331;
	Tue,  1 Dec 2026 17:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAADD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n+eKD5E+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796145841; x=1827681841;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=ZH6yZwFU35l4O9Gr1L4KVg8vDvFQdtdeHUF6ox407Do=;
  b=n+eKD5E+uhWxMFb8xVwfbAmV+7C9vjSdxDoJIY8LhJwtQqpJxdIO0Sl4
   4kqa5Kn8oyYqKBmyCY/VDgaA8w0qUYM1j8PWH90n9yyEHpLZfMHW44sRH
   iZ6CWayja93kcQObzNDgcd0G1ilTM8XP1ewf345GeBly9LCg0bcCqWneb
   mGSaG+MbeAup8Eu9Nqeqb6XknA0IUoITBgTFcjqb//W67okvohB4KHO+K
   M691PzwQvmgD+qm5X4yvthWt2gnRcto3iAabvs7Q4yIk7V17k5aslwyDx
   7243T4dmEpiABvgJvTAsZWJss10Jx/JHBOaQq9nnvUDwnXkScvQ7HkaKP
   A==;
X-CSE-ConnectionGUID: OqE03RekSKyG906IuubpKA==
X-CSE-MsgGUID: EsT6BeGjRpymi4iNJDRCtw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4943833"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4943833"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 09:24:00 -0800
X-CSE-ConnectionGUID: rUMOwlrJS4ydP9iqd+Mtxw==
X-CSE-MsgGUID: DaCpX/8GQgOYYwTVYE4AYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13073685"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 09:24:01 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 09:23:59 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 09:23:59 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.64) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 09:23:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S7dzGxjHVGXBMtuK6PPyUNB4HEQjAFvmzyHxruUP8K4SWKENAsHyjXiRJF5MgVoo5Bpdt+yNkhPTuK23aUhRC4/QwxB6c4LhLJvKioqUubtAGcSkGPx++znaetVi+R3exZ+xSTsgYy8ORyysfemotjYHhdSk5Aapx9GDpD/fqPayMS3Wx6IcXLa37UTfslWLHsMe9tTlv7uQ7fanoKwuwl485PhxmJdQ94mVkq2f0Y58ah7rKW7YHCN7h8o2G0VUs130BfqVifv6S2sqDXG0d3TXYjyqsFtwegUoVo/pLM9HJS4oAyrn8xmtptYz77HRe0bFqrvFSpMqwa8kURR2CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZH6yZwFU35l4O9Gr1L4KVg8vDvFQdtdeHUF6ox407Do=;
 b=tb4zYOo7iXiEAdH2zzXhtcRKHeHEqjwt68lc+Z8G6xYmwrxJsTvBSbWjFyITBKSc/FCqwPB0DbJI0BjddBwfn5nshCODhLkyNlq8YJUKqHldQD4JK0nzAlZWMiCnjmeiGh8FS72vcsXE9MsWIGAg0sQhcVyjBrYxYtKEIMhFot4Mb1m5hksH6eMOUjxgbXK8vNvA8jMHY7fsUCPUKLKGAki8uzANT+lAAPMNkb728nrnrzsaeWN783Yiy26WkwUQ+OcUsHreOerPAD7e2iETselt0JaRgbfLC1g14SXRW5sWB4i9MevXRBFJg1UStLtEAGiIroobGvoQBNxhdHlFQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10) by DM4PR11MB6310.namprd11.prod.outlook.com
 (2603:10b6:8:a7::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 17:23:56 +0000
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de]) by CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:23:53 +0000
Date: Tue, 1 Dec 2026 09:23:51 -0800
From: "Luck, Tony" <tony.luck@intel.com>
To: JianFeng Gao <jianfeng.gao@intel.com>
CC: Borislav Petkov <bp@alien8.de>, Qiuxu Zhuo <qzhuo@nvidia.com>,
	<linux-edac@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Jie Wang
	<jie.wang@intel.com>
Subject: Re: [PATCH v3] EDAC/igen6: Add Intel Wildcat Lake-R SoC support
Message-ID: <aw8Cp0_XANGBbpQ4@agluck-desk3>
References: <20261201071730.3689683-1-jianfeng.gao@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201071730.3689683-1-jianfeng.gao@intel.com>
X-ClientProxiedBy: SJ0PR03CA0207.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::32) To CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10)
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
X-MS-TrafficTypeDiagnostic: CH8PR11MB403433:EE_|DM4PR11MB6310:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c67295c-b86a-4dd7-598a-08df4fcfdf6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|56012099006|11063799006|10067099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: s4eqfChiK3ZNTah56kAvja4iQgIEYNgNwQV1lJkDSLOy43KM2xoEuJ3xkbi8qc1HvCx334990oMSZtEGjp5m07bJR4YEGV6a1Zn2r1D9m3BbHsQJI0XyVFNG3TAsrsRcveGCmwS05HoUrL6RIqCfUEZcvdZFDSo6lAvMriDsPYBJLoMHmDQRQZgv+AYmudqURkavjRo6Q4Cp5OjfYggVRHIb41QkUmqMUacU0Sq51G2opj50WInydSZhv+hpsjRaNvcN0HcB2SxDd6wiAGrD9AfaiwfdqD3+Q4Qrg7TQI0uJB9BGI9SPSlJmtxp1Bzfuqv0qkzuV5Yqnt1UKao6ERPa0rbT01e3C0W2Q3E5KPlMfaDo0m/pQFm+5cSYQ99Zx/DspT1bcBiC/I9bPbbVElhPCVdrY/X96ZmM1uLcf5zrRWCh1UVongptvpxK2FwLPLhmw9IIqSfrtKO+gGTpgfPncNjoVkKJUE2i0iI3qE2jX1btIu+k1xh6AXwWPq/7s0Q53yDqzAZR8o0jcsrwwQra/arLMr1c0LxQFZ/9VlPnUAMJuk976GBvIhaEcPSIcfGj4FvT9MlAPyXC23eh63Nr4qivWwFjhPOtZI0ejZ1lDD5s5fYCxsxZ6U32wcC1Bm9L9vMv/6Jiv4MtkJ+MBFVx2UqyBeOWYtxHGNUCS5gE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR11MB403433.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(56012099006)(11063799006)(10067099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EaZjeQ7QkFZCZ8mscClEeiMyXbktuSHcmTWsoXxWFUtmqWF2nasCGl2NyS7c?=
 =?us-ascii?Q?0oNC8knEAO71V8gKEMzYwTL4IKdBpBIqh0ZNMRMmVDRzarafnAAyf5OtboNL?=
 =?us-ascii?Q?14GYRTBET/U2qb/Nww4hQoyxjDW3RCU++MYJa02qlW4JZWP0L5cjUTn6ke1n?=
 =?us-ascii?Q?WX5OcryZtXVW8FyjrZSL1Ifd3udlAeI9JAUeDZMN7hwC6ev1g9H/sKA2OQ1y?=
 =?us-ascii?Q?K2dltOSQKTTwXFCvBzYpgstrNruj19zHuWxzR5AKcJt0VkeRu5SKub6FPDtD?=
 =?us-ascii?Q?M2fZn6HJ8/bGm6Sm9oDoCPARCNhUa6SArzZ+kvBMt1xEyNDA/7rUcB5Mkz8/?=
 =?us-ascii?Q?IL5Kzdg4CQRzAlKgy1zE78SOGLBar8xoA8UjPJwgQL3cHOF5RKvnX1FPVdsG?=
 =?us-ascii?Q?pkGRgSPZeXCg8zkAf7xdEsqwQptmhsnBJZmLt9zhwGcgGrBHaGILHgyfEOTs?=
 =?us-ascii?Q?eEstjSOMtBRqthPlj7EAjBrYhIPpub8kQNHcJ1pg2nbWIzF5NlAleXiv30Cc?=
 =?us-ascii?Q?ft+sX9ymtG13my5RrO6Wa0nu8nbVWiqq1dn9Uc/D4O9kJtnysf2Re7rrbRDq?=
 =?us-ascii?Q?eRZrP/e50DIKezf0HsyF+kvAcfzBpiBbTd2fxYwlTJa+BpGt3lVuGqE06ylp?=
 =?us-ascii?Q?LImTijpsQd8G0vqC+drkGHCDQcsqP7NLlwN+jD+DClfSQUQTMW3pt3CEqZPI?=
 =?us-ascii?Q?w3EAifmR/EYmUY/7BTHmdBDTxv7NZnMZixCQMIfrkdygV3Ma3MdCcTF2FGGh?=
 =?us-ascii?Q?+QooVq0B9y9a8EDWyWRuWUjPGjrcupENHiX7lX9iK8jwiztJXWCCkx5XkiVo?=
 =?us-ascii?Q?p7pNiSrD/Zo3EdKOhYfYflK6LpGs/AEGXqvh7QSSeHiMdzPcwmj+0af5W7BK?=
 =?us-ascii?Q?2KgHvZFHLeJ3SjMXACmwl5BjCcHr28h2eG0mfJtkhetGnAOjspiZXzHzx0Wv?=
 =?us-ascii?Q?X8JG7zyed9gM0P0pg76GUMzceAEAMtZduhKWgSIAVIRabbtRQlZByFgQfauu?=
 =?us-ascii?Q?vgvPULrFhzq/rb3KbABhzJ5He/SC/qGiImVma65iVa45V1hTB9tj4gG/nunH?=
 =?us-ascii?Q?gXIvc2RZE8YtlPW34yir0enmnBB9b1S2z1EObPZU8htDxRgePdQHbSvAmiBO?=
 =?us-ascii?Q?ORpNLi7h9M3ZukV1Sl7ym5o5eMXIz0dgdZCmQmlukummkiiL2QDAeXjuHJah?=
 =?us-ascii?Q?MlIrlo0jhacwKy6hSeLTV8206dL8Xo41qF4d5bCKnga6sH4e18HovNcu7nLQ?=
 =?us-ascii?Q?A2zIuwnpdbSUUQplZV1IoCZRj8b3XqxdvJNGEhWBHGaolqzZyqATndhGQGjy?=
 =?us-ascii?Q?NDOLmUmcDVYUqJpRCcTcpOxDUxQldIEQmuICoAvlHBEHLNkuLlXy6DMHK3Xo?=
 =?us-ascii?Q?0QucAhzcHlpDYy/iERClVa/mjpqUrsN6lifoMSuQ+e5Vs36B4L6qy8A4ZYzq?=
 =?us-ascii?Q?BIdQiitta0Sv5CENipA6QgtYHBqPHr+By6MD6jIJDIBQ38x/aqI/plCUUkTV?=
 =?us-ascii?Q?EcwbuthmsbXa9OIZAm6QC5q2KTzdBH5JgCmh9oyAcaKimaMwAS3t2Oj7mMRb?=
 =?us-ascii?Q?86ZQx03A+aOqHwuwavWrbq6uiVjQdDGtQ2p32yJ3V/e3P9/sYPXWhW0BGhDa?=
 =?us-ascii?Q?6+vwK4OVS6X0U0fwg7n2PribyXUgQNvBqpENXrrZ6WXy6ubive+IQVelNEbA?=
 =?us-ascii?Q?XFqTiDTisGK7QjkQNPJPPIxHOUWU3XFS50HF2CIJhg9/C0VqtGs/XBlhEDCO?=
 =?us-ascii?Q?T9oIVNpspQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: bNkWjTtwfIG9BcsvzDnoIog6w+ZkBSWbwCxXvWs+xHc4W2WEgQX+8nU3kP4pc7+LL+VS5FLozFcUk8M8mI/wxJagtp2HJ65AoTjmNyZ/gxO7TzaeNMf1m6aAC/IQwT5W0sZ17Mg8yteec0002ZdEC6BEkLC1HTnEQpsJhfmbP7RgbJudmZRNMKgc8hv0DISjFmUdqjED20Zg66u/YxIOLNL7vZ+U4Qr73xxRha9wJWuNqkVGuV54viY3jsOFNDAoBIgwSzuCN4dg8afaCKmky2TX5W0j2aqaJmjeenP0pv90R53RB0uvPEPHEYFvOnDN3V2/VcbppbaBt4OMiub9Ag==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c67295c-b86a-4dd7-598a-08df4fcfdf6f
X-MS-Exchange-CrossTenant-AuthSource: CH8PR11MB403433.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:23:53.6240
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pKwphCFPnxWqpVtTG4+v+6EnpkIlyZa0PkzrYm7Dug44ZQREuY/Cil7kbrrR1xGilQCdrmxfX+IIGpkvmNXe0g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6310
X-OriginatorOrg: intel.com

On Tue, Dec 01, 2026 at 03:17:30PM +0800, JianFeng Gao wrote:
> From: Jie Wang <jie.wang@intel.com>
> 
> Add one Intel Wildcat Lake-R SoC compute die ID for EDAC support.
> 
> Signed-off-by: Jie Wang <jie.wang@intel.com>
> Signed-off-by: JianFeng Gao <jianfeng.gao@intel.com>

Applied. Thanks.

-Tony
