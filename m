Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027653;
	b=X9lgDjB9YMruuhxD5295Tvr8VGeWUvlzsTMDAW+aklmn8Vb6a/WBcYR11Us8JBEySPQG
	 LhX9Fd0pyHeOrY0OonI5AMZ5RBAb+XTmrH4WZMMUl1wfu7BCX88CdgqUYw559C2DSVGI3
	 JhMgEcfU/jvaVOCryM+VZ/nQUkx/AqNkn0DW4adjxef5afneaIKLBbiZ1Tuen+hZOZjQo
	 kewd1DHc+yXPNdXDtE3+Ui0OBah0R2zxM5jfSv2Ql3VYORP+R5joN90LizgJTNnAFDF1J
	 GplO7RsqwkbcGMDKrpNAYKkpj7u6t57tUA6fvtiTSl2R4gW4m7gmWA5Pr6JII6mrGJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027653;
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
	bh=Ty7Z8zVXy+Fu4QOLa2vDiTGyLGj4WLgJRcaloGyA4Q8=;
	b=kExzZacOO4LaNMZ9seNF9u4v2TjbkkMGLowgZWUYYo5g3T3dwibdpqUfVim3ZM/4bA+1
	 spFulnGVRmQdlO3iaGmXpCHOGiT+yJh0xTRoyjIuv54uDX0mMiBeZXq13pvDoUl0NFr7u
	 x+8DjwgIS1gZCrqJXc1K6qvcmXeB0EB1HboGsRFSRl9UXQgCIzpRhPY3BnBNJLnOZOnY9
	 whZXWFXkM7b+MwH19v5vZTQRwQddzBpbL0WwZiA39k3m2pfpn4rfGKKftedwKhHMfTIsR
	 cQRlo1FXChXfr3i4wEKjCSoE2gNcQUHGclFKzNWkPrsv5dM7blkWvy1q1b5WmRBih0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OAYCS4AO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271C8606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 271C8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OAYCS4AO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796027652; x=1827563652;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Ty7Z8zVXy+Fu4QOLa2vDiTGyLGj4WLgJRcaloGyA4Q8=;
  b=OAYCS4AOjDxdOC59gJ4kaCSA/wYRBIiHSpt2K6i4MHe7ZZIGIOMHQm7v
   6GM7vPWjgK5SXBa7wCCh/FlA7nhNjH5TlQHDR5fOMFhJGI2kgJ7aMm5CN
   zU2Hh1DQ9OiQPvflAli7zx3xmglI/3RttkP0p4Q3K8VdSrhJd4hC8k/EB
   I5f1x1Zc2kMORDNJ/2mx0QZ4MrRZZnpEYXkuzAmiQ4z8tbbWbBP8Zb0ok
   DYGuqPT7vU3cwyRhqBZLJDDpfbuhkYT0HQ7+PCL78gY5gcyhvUomQ9KAw
   DdP4aQWS+s+0xcmeMbit7c0gplnud7RS6hGSFSSJW2IY4zGTDHaPpYOxJ
   w==;
X-CSE-ConnectionGUID: LOTeBz6ISAm6FtnjDkMPkg==
X-CSE-MsgGUID: NuJmhBsaTBCOYDEQfIVi9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4897434"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4897434"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:33:48 -0800
X-CSE-ConnectionGUID: snZ5dgkQQQmP1iz2a3EUEg==
X-CSE-MsgGUID: 7AmHYKlpRT2iAuqQLBgN+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12910437"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:33:48 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 00:33:47 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 00:33:47 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.18) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 00:33:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eL6Y2Kyc0GYg5/1zhNyv45wJs2Dgmy5mPOgL934UY68fd30D8AwIw7jnu0K7A/bd2hXVzX++R2w6Ou+IsQfdCdGH8iuvI1ZorYUpHI/AyL8gO26WCDdX6ZTxZwTZQmtWZ1Dkb2uaWYmHZCaPUtDqSxDvn8fEwuVAtE5L4RyXGizvkVfpoobATosAoFTGqeqJjDbdjmmPuEywsIidFZj5Z2Jkky0NPW7NQ7F/r0tlfDRQqyda4rmmobMqMXA7eFreDmYZa0pAq1g0F17fnXcQ9l4wyjPtXo5yig9xkPl3QOPrbPknIFQK6soJcy6RHPT37/2pzqcovgo9JbSujkHEyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ty7Z8zVXy+Fu4QOLa2vDiTGyLGj4WLgJRcaloGyA4Q8=;
 b=IRpHkbCi8L3oq6A+i23awKZunmye3hq1RnKmqPzHfOdh8UfYVpjD+eGwPgc7iSgOS9POFbB+eFOQVozFt8OPSFQlmIXtbL0d5hqwHk5/ZDjeONWsm/+mevyrse29KO9REVyijVCHQHhIVnBPTZOB8EgRmK1D1JrSV9SwzYIdvCc9NvqIxQXvgB12ekLb/7xDcWfqITptrVPkgyo6boQ6zNmke/+QOBXgcKIYE3EoLym//v3kw+Ei7mQD7yHCMxbJoUWbnH/VaA2+AngoG63mc1JFBfKOd76YYWvq0WWm9S8W1pFYomEOpvlVFwW823SQaoAOt6FgM2klSRHkj4G3gA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 CO1PR11MB4995.namprd11.prod.outlook.com (2603:10b6:303:9f::22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 08:33:39 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:33:39 +0000
Date: Mon, 30 Nov 2026 16:22:37 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: James Buck <jbuck2005.linux@outlook.com>
CC: Peter Zijlstra <peterz@infradead.org>, Vincent Guittot
	<vincent.guittot@linaro.org>, K Prateek Nayak <kprateek.nayak@amd.com>, "Ingo
 Molnar" <mingo@redhat.com>, Andrea Righi <arighi@nvidia.com>, Juri Lelli
	<juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, Valentin Schneider <vschneid@redhat.com>,
	Usama Arif <usama.arif@linux.dev>, Tim Chen <tim.c.chen@intel.com>, Yi Lai
	<yi1.lai@intel.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "chen.yu@linux.dev" <chen.yu@linux.dev>
Subject: Re: [RFC PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC
 system
Message-ID: <aw0yTWSYRAprFRJF@chenyu-dev>
References: <20261127094038.3422499-1-yu.c.chen@intel.com>
 <CY5P221MB0926FCB31B205A45024736C2BD412@CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CY5P221MB0926FCB31B205A45024736C2BD412@CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM>
X-ClientProxiedBy: SG2P153CA0022.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::9)
 To DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19)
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|CO1PR11MB4995:EE_
X-MS-Office365-Filtering-Correlation-Id: 94ccd95f-bd0e-474f-58b0-08df4ebca253
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261026121527099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 3iVfeBE59yg5jd3VGL7qpDwciCrFtk3yWGnon6KAGPFDYTC+pGSnsul4U9Ahf0dXTAZYStvf/lboEC9JXkqWN7QKloR+71nS5q0La0qMbNnbQwqHSJVJLPkZkn5cixmdSle//zX5i15jFljEZHnU4mAW/nJQ1d48je6iL9LYd9hLEt7q+AqFDfz0LhAyXu2qK6TOMtwKCmkZyzZbve438omp5600deMQmRem25mwkJyz7wUsZUVodHthqfbMTAWnhzwCEDAnkzHhY74kVZ2JnpAMMTWrnKd+QjnHiclMws5IdwbQHQ3zItoGwPKjzkMHTQJbkpZg8HU0lf9pXfUoSFRKgPAK1vgH3HEyPcVwSdszNyaCk1L3fCCXn55pkQqRJwQwQvmWBoHkIaIDzJuqPvbpG7pnVGG5ojkowXp1IXzZWymehcRc64IQnz0s0bGj9hWuKOQ4uJTPH8UvNZ0zySJY7Ofa1TChvYwLORXTBiw7QOlmu0ZKh+XVncvROIrb4XYhMW19ScLcc1HX3WLJeV+L0jWvBPGyZOpHjFX6X2HKEPp1KM6IOeexiUjcP1Md8G5BzuJ2cbrP75EaSEcPYT3AwPmI8j20exymfJ5j2aevzpPMFN5TXBdOWiiHzRw7iGDxkxDjUgH0MXmForEBtbLx0FT60W4jvQNQw/rnqEE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261026121527099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?maJS4CeUvSLQQF1WVFC1+OfWKQiYk0lmPILFm6Ksdby7FaSOHdZ7IlV3CqU/?=
 =?us-ascii?Q?vUimhlgxmS/1BSSr+MTPgZPy1zZ5jC3xEFIleztr6E9cdx+PyJ7n03nnkmVe?=
 =?us-ascii?Q?H6nMHinpy9lJD/9zWzR+YmlKKLKeE28PMzFQYwW3eTWKX168lGw6exbHvX9/?=
 =?us-ascii?Q?qRPaEwHrLdSb6lfOcTGDrNs8xNYX34Ifbz9DvvNplzRRY0OGyFAq4UUaJ6Xl?=
 =?us-ascii?Q?9WDSgwtO2U7qCu7KUx/lZ5GWjav/LEJg2kHAEMbe7zToJOo3x5JmsPO2ckK4?=
 =?us-ascii?Q?e+yusW5EGQJR5dQCev9gq7o5fDnLslXubOzxUxco1m/PFis9G3FpmQG8trgQ?=
 =?us-ascii?Q?BRdw0ugkuGInC0GroInoG2xgRvzS4FVNZR6NbK1ELji/xx8DeP+bFl/usOpe?=
 =?us-ascii?Q?3rdFquT/gfrBwAkFRDyy3c8RFjTwpwBIs7hMSg2RIMaCiaZCSReEtatsncgY?=
 =?us-ascii?Q?HANI9EU2z7S4NAUwFL3AmnCa4A7WZrXrw+S03Ku0vj0bicmy1FlP8QICpTTT?=
 =?us-ascii?Q?CoSN/bl4eDKgGlRquYSTzRpiUZlqDgiZHsgwOaL/L6UpyxWH4je73Z1Oy8Bn?=
 =?us-ascii?Q?zCJXbIeZyoZQNRbXFFeU6E3DyUGN/gM13i+X2rBKj8xaqpWclZZTBOwM10a3?=
 =?us-ascii?Q?o5/83rogP/XrAydsgOv2aXAj1W3Z0wThcCPiKOQPZQet0RoGJYGY49ixvz5b?=
 =?us-ascii?Q?yB+21ICBBHx7Nw0OQF0V4yuvTi4kcmvqLZbgwcEfOeYgGwPYJO9oKvMlpVh5?=
 =?us-ascii?Q?FHxRh7rPV+0IBivs3bD5j6utdx+JRa95FbMUaXSRJRFX9r0kTl6AtdHBo6/4?=
 =?us-ascii?Q?ZjeFGFVCXomN3CK5p26fFWBVAozZ0yv9XlaUVVDBJiBtCBGjvaZvdYBltTRe?=
 =?us-ascii?Q?lRPjQ7HXD4DUIC2IVieOpPRezr4m7Yf/b7Il9CojVQE7OpKRgOhC392GzIu+?=
 =?us-ascii?Q?tqmOvK0kOI44mB/aeQg4FSweUXEV9WUvZ8dHt3YOwMAA8E72t+3jKkrtP5aY?=
 =?us-ascii?Q?2NarUDEDOQl09yw1iLZ5i/F2PtlX3oYb0iSQKrgIHhux45v6Y5tAJSvbIwMl?=
 =?us-ascii?Q?OkSpTwKQU/zl3tvJGnS9nGXNSOYKCXvxEM5yIwJwmDpwm0Ap7INLj3D/9UZP?=
 =?us-ascii?Q?NoDRz1FtxqQJXNzESQM80+rUsYAcifHQormEhqgz6jwJEaAPHJAKuOWFr+nS?=
 =?us-ascii?Q?Rj8cpaDx+BRgmvONViF9gMDldqkq5x7pdmxoZzbqg96NuOCwcci2KzkyDXfr?=
 =?us-ascii?Q?wZi2mSuEzTnb4sIRWdF//CvpiM80ciAt8obyG5xkS+kfi0A4tmfy+1HcK8s2?=
 =?us-ascii?Q?3LkCRiqmf3EQjqHTbUdEbfpnEgWLJ70AipZeekZvp7mcgYm4b4mo9vM325cl?=
 =?us-ascii?Q?NzVa2jDW8VgXH4nPz0jQ4oIUQmab6vylF06ppIa0inegOE8s6N2W5Z8kOV2Z?=
 =?us-ascii?Q?Up8m2BTm7ybPBSmrT2pg/38q8rr0Rachc1YOBeB25GkMdMlAxjTq3riKsRvP?=
 =?us-ascii?Q?TxdLx540D9w6Qv0u6irrlgDNNasWaMDbp0+y9GNZm5rCGR1fnx9Kx59hVRB0?=
 =?us-ascii?Q?sek6mCZ2WpF/0aejqUv4Sl4xI6lp16nKqvGqj4VbhCc9yVTxipRTJ3/g1kFg?=
 =?us-ascii?Q?cl4jCJMiQ2PEjVDDC1oR8vuxRvF5KTqPbShGU2LIU5xzcoXI3bvtSJAB/dFK?=
 =?us-ascii?Q?wdR1uctkLlaUvpBCLVQmt5MvTYa/YzbAAg6Ep6/RNZIrG6KxpZ88co76PLqp?=
 =?us-ascii?Q?NxeOPl8Xyw=3D=3D?=
X-Exchange-RoutingPolicyChecked: UufLjIP+2NGDZvpDnCALL0TlM5JsvzgZp1LkDsje6AxQpKBhW5+yjjiTVO69q13nNcQwdXb3UWvo6eY2brnupjZcz9flGqLiGZ0DPwVF68inLwgw0HflDsJDwO3inQmq/z9sGePugmqAEkB0924tTZL5u/RoNPaNOYyDVizk9IhdWVs3wtgcGBWhxjWV1KZ9uXM29prr9gLEOkCBV92EMMFx66L0lJTMC30aprsmg/V8st3lSmcaq86e+LyaorxfgRxE1VELWC+LO9xk5i1rzxheIVYHzDm7oL9tq5VRm7Ed7PoZZpSpdLcOwmgyjyChD3oVY5/gmIW2jfowEn8HQA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 94ccd95f-bd0e-474f-58b0-08df4ebca253
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:33:39.6130
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hW1tk7iRlqgtzEuLrOGwLZcDn4gt9a+J+gBvmvq9+TIdysgfadO8nEcaH3m4lksZoCGTjDDz8UVCaEaZxOAZGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4995
X-OriginatorOrg: intel.com

Hi James,

On Fri, Nov 27, 2026 at 03:37:28PM +0000, James Buck wrote:
> Hi Chen,
> 
> Tested the formal patch on the same board (CIX P1: 8x Cortex-A720 at capacities 
> 1024/984/905/866, 4x Cortex-A520 at 279, one 12-CPU LLC), on v7.3.5 with my local
> select_idle_capacity() workaround removed. llama.cpp on the CPU, Qwen2.5-1.5B Q4_K_M,
> 8 threads, llama-bench pp512 / tg128 in tok/s:
> 
>   v6.18                                                                 123.5 / 36.5
>   v7.3.5                                                                109.2 / 30.0
>   v7.3.5, NO_SIS_UTIL                                          121.5 / 35.5
>   v7.3.5 + this patch                                            121.7 / 35.8
>   v7.3.5 + this patch, NO_SIS_UTIL                      121.8 / 35.7
>   v7.3.5 + this patch + idle floor                         121.6 / 35.8
>   v7.3.5 + this patch + idle floor, NO_SIS_UTIL   121.1 / 35.8
> 
> The patch fixes the regression here: with it, SIS_UTIL on and off are within noise, 
> and both match v7.3.5 with SIS_UTIL off. Your idle-CPU floor follow-up makes no further
> difference on this 12-CPU LLC, as expected, since the scan depth is already full there.
>

Thanks James, for the test. The idle-CPU floor is supposed to have more impact on large
LLC systems. I'm curious about the impact of this idle-CPU floor change on Usama's NVIDIA
72-CPU/LLC server. I can do some basic testing locally on Intel large LLC servers to see
if it becomes more work conservative. 

thanks,
Chenyu 
