Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798107449;
	b=ppeHDyw3TejJgCOD++s3FoASXW6sRmcZyJDzpHfCdRKiOdIxL47kd69a//CypcvnmKdM
	 +/QvS+Lju6Cj9TEv6vUwbvMr+1c3rQWrXo2AzYxCP1SZxmV+p1c2wwgIkobZ4xtUeXMO3
	 8gq1EFyzDtZ//5pIsXWiLNcYw43T/iB1SD71i6hVpDBzyxv6R1FsV/w5B2aUPmT02Fafk
	 DfSCoh1lheM1VzxWGlm0mzi4PWIFnY6kFgOOcIdQz42Eys+LQmC8mRJCUBnpgE1DamZze
	 3NRRxgsr9rfUspyylnnXE/5+UvamfecMq7B+65BYV1i4Mnzysh1yGsHwqJrQSqac9wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107449;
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
	bh=M6L4dr4oe3RRF9w70SbrXFfSRKrs26BjmAzPoy0y1XQ=;
	b=2wS1N6SscChytO+mDBzvAkCEctOS2/X0HOVZqC+qtN2OciVPAAzA/ZgT1dHjW5kdIs51
	 R5+k7+ih4IaU/x1LZuvDISAAYgBV6i/rsnmEKcFPtKcLEVgv9VHQuvIfn0SPtbpOaLxWo
	 yTJIs9AYyS0JQT7rK9SnOPptpD/RSCUYwxoGjaMZYUZdhwHjSw6+HV3aFq5FzsTpzejqx
	 zHWvo6C5uIO2J/wBN3cJsEWt54m/253wfcJ2XoY+uh7Pbe5Qa3wNqegae2df9UfuB74VH
	 dg7yHClJYz6qz1bHm6jSWsh/2iQlegba5BlLY/ywqIzISbL57sy3xvR+5H3LWH6GZQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c6VBR5UB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24BC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E24BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c6VBR5UB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798107449; x=1829643449;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=M6L4dr4oe3RRF9w70SbrXFfSRKrs26BjmAzPoy0y1XQ=;
  b=c6VBR5UBSVA96360QK8a0MksuXXD28wEaHzpH6gWefHWPgEevRpxi/Xv
   nXiu79Vxe37MaD6teVcFqjdv6FoJMu8/Z9Mb3JshQ5256NGeMycTSXbPw
   FkgCVzXLqhmcdVzthaR39UOlns5wL2ZRQCveK89SlwlLLfDJqCl+L84XJ
   wG0EjEuNjnoV2JUp9CezLeP4Y+DI0QJAvG9mOBLlUl3dgeeEFyzz2UrHV
   qPsIaPL3C2jFGUPaDVysSlvKLtYbWaGl2Ts0Mmp51J1ZvXw0qQ9Ix5gx/
   SSGh2CplOnbvkS98gyrT6y9WfpYrr3Q1Qz2A+9txZrty31jKELKf2Fu0u
   g==;
X-CSE-ConnectionGUID: TitxUjWZS4yLVXlQEBo1IQ==
X-CSE-MsgGUID: J52Bk7nuRgGuF0r7D3X8pA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7242405"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7242405"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 02:17:28 -0800
X-CSE-ConnectionGUID: O+aUhHaHQDS31do0OeGl1A==
X-CSE-MsgGUID: L7+zqrY+TL2cCy4gCn23BQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19514859"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 02:17:28 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 02:17:27 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 02:17:27 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.67) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 02:17:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zB/6BvHYpXZTPxWKa/QkHx/2UMdG8oxVo/JJDsV20/5JiUWUoRVKDi8d1oGCi4OxilcuYfce9CKi1SklFmo0VCQUu3h5LmbG/D4TQB+uf/qfUhi+cKaFbCYciyXoGNxwD/XPCYG4g0qYPRn2VuZpH1rtAh+MehYBC7WAOkG7dId+UoE3YffcSpQv25bn8+rU4JdyfL9UGvvAPuz/YdmPE+NBpdz9xAv1jUfBY6MBd7RYL6FVt64xk4RHDo/PWtPy5Ot+QtvkPNemt5Aa4aKyEcHSH8ev4Tj3/QPOrwPGimc/OF+M22gtY/QZ/ClQfHONJsvwPY6SbsUpIgJLUfPOFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M6L4dr4oe3RRF9w70SbrXFfSRKrs26BjmAzPoy0y1XQ=;
 b=ywnxVv/R5UKSERUpkRuuNUfeWI+/QPLRWRfFbbVdgWjSzxIJbosytzug9UQeZmvHwiZJcATwx5KXYz5q27z22XFMKbtGKZc50U8kCGaR3e/f3Ytjha2xmP+ixbutG4QSRV9yYYHqDdj1QH4cs9jGgkltWGEL9FvnYIFF/YRF7L9Z12bIK7K3kPnbKvaN15DS79q086ynUD5r3DBVvJHfn1RZcbo7gmJiwNf8mHfQBE0JzYbKVe0koEVYXfR8UZEUKk1gipHz2W1ioIvsqkFXLLrPcLxUGuFkst5gjZzoqi+olwGiPltDqcGFnsIJzcaBg5N89wofG/xskKEOwS2+UQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 PH7PR11MB7099.namprd11.prod.outlook.com (2603:10b6:510:20e::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 10:17:23 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 10:17:22 +0000
Date: Thu, 24 Dec 2026 18:06:30 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: James Buck <jbuck2005.linux@outlook.com>
CC: Yiwei Lin <s921975628@gmail.com>, Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>,
	Vincent Guittot <vincent.guittot@linaro.org>, Andrea Righi
	<arighi@nvidia.com>, Christian Loehle <christian.loehle@arm.com>, Usama Arif
	<usama.arif@linux.dev>, Tim Chen <tim.c.chen@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC
 system
Message-ID: <ayzuprqCYlZMH5XC@chenyu-dev>
References: <20261130081607.3814336-1-yu.c.chen@intel.com>
 <20261222173026.53806-1-s921975628@gmail.com>
 <CY5P221MB0926805181AD86B48BBAC17EBD27A@CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CY5P221MB0926805181AD86B48BBAC17EBD27A@CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM>
X-ClientProxiedBy: SI6PR03CA0015.apcprd03.prod.outlook.com
 (2603:1096:4:285::19) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|PH7PR11MB7099:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f809ae8-2115-4ed3-44c1-08df61a7192e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|376014|7416014|1800799024|23010399003|366016|4143699003|56012099006|11063799006|261102123227099003|22082099003|18002099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003|261026121527099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: /YdX4hrXa8e0YAhOSJ5FDGAEyE5jej9D/1ioMi9DMDDX7hsNFJmUWllv6RPuITwuS8//c+B+AEwPnMETurXxMeaEeG+wgJkFQxOjZwwf8gEYota1ua0zFr+xkIIHBZlKPIIlhjqNQf4qnOkkKitC/L7evk88f0HQQnHucwVDwd7RatNmz6+voOg+sh58exewxGPxgKwkucxKEbiEPCFMKQmid5OsJFUpHeEQt9HHnU+lcmdCFrd5RAR2Dx+Abx++lDNRhX6+wJR+LNfyw0uVJIFFzL5exiCBylCYDUe8VUiLpuVMAwc71meEIvE3BT3U7STNGxvPjWUkJoIqfa1e2dUz54FPtUfAD/68qSE8xTF9OgByv1LXDdbyWzp4m3gVXb0fWaWFPUFQAQXEcBYGIdteEa8YltoQQ3UED+/fC4XR/PFdH76hz+sokBMf0k1AaVgqBy5gmzt2gnQXtGO51rLwM+T0gUNEvOwJMSUAQH4y1TsV0g4YL8EUgw19arHl3RJSr1Pa+uPq2L/NTwHcREDjJwXOxPqsmPBQwyuPdkwcJj2S2wGci29qCxJh/KWELaEEq4CKmZ1JQiNmcdUbMN6yhQ/FxymJ5ZsdCLg03A3velHi+Wh0Sk82HqAyUcI2
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(7416014)(1800799024)(23010399003)(366016)(4143699003)(56012099006)(11063799006)(261102123227099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QTJrBLBCcqbkGZfvB5EfnnKrMkE6+PNIPhaQ9818ducU3KlxRE2Soxj4Zcx5?=
 =?us-ascii?Q?XztnvDlRc24NoakozCQALhwdhJh6hXIMhIabL8WGfCkCwXItcU90c/oT02Ut?=
 =?us-ascii?Q?Pk5dMYWxAnkl451eEwnpKxESFoK45Knsn+i7+nr2AKF2pgUCCSqCKIldvkr5?=
 =?us-ascii?Q?qr7NTxl+oVcWkQN8OhmYOXIUt/Zf4TxajsOxwpcJepZeGrkXLXPi2FwqBq3H?=
 =?us-ascii?Q?2EOnKEt4bM8iRf4LPqtIYqw4teAq6I2OKx09UvbTjJ2WPNTjEkosdrJdUIkI?=
 =?us-ascii?Q?kXHYEH8WVfvCHJZLYG4D3MSeawnYnIXqHc0CqxjisA5/Sk8FfUuDvRWAzrdB?=
 =?us-ascii?Q?y88kQtoITTVAM7gXx7rj2WA5einuGzu1zTHv2xUfx06IQciQAlDDMpUMRJQc?=
 =?us-ascii?Q?BEjW1xzWIkZVWFf8IL7nh2sf3/lgLV2mUSC+EAtKtOpkGWiNhE115YCO0go8?=
 =?us-ascii?Q?h2xTxV60/bcipMInBBnxH6vOGbfHJ7lJ6W81nFloGVJz2VuCNJIO5J8FpLVf?=
 =?us-ascii?Q?NrA5XMWzLfnHcuDCo7Ci/2naAMgdrE3tXJrXmPqp0HpsvSo12AsQYdgIXeE4?=
 =?us-ascii?Q?PJcme2R3G07KuA13jogU0UI8eqqYLMm5BYtKbhIEjEHqjlGhxtTxArjtdht8?=
 =?us-ascii?Q?vwrUFdA7aPMYoWhMF0Si0vUJYEhGlX1Crc6e5Ar4ihY21DFNBjlksNbzcRHZ?=
 =?us-ascii?Q?Dq8++IDcxxaVltVoxTaXehQMz61lqaq/PH3/nS9I76PUn2JvzJMl0MhHXsOJ?=
 =?us-ascii?Q?OxeWVRTTh2FL3Ye1LHwQI7zfiTLcqvcnxfTGiaSvUUy4p3PR4yU4nVCYh1XG?=
 =?us-ascii?Q?lEyES0B6aWNjh5zwMwj/vTEGKJkf81sVXYouRAlRfzmSet6JyT3pppxE10SD?=
 =?us-ascii?Q?+RQ3ZIsuYEm+gpHsFk04pnlnJ//otDiBHKuRjnUGuc6TbKPpQV7PVKEj9sFn?=
 =?us-ascii?Q?Ie5iw3YepGI5Q8eaO8NFW/N5hu7QVbDMJsb4fFnBH7rLye//PHtWt33RvvIJ?=
 =?us-ascii?Q?x6g+WULZn39/w2pTZWo23qt0/vVdVNtNGSpC7jdQgs3QHjEyFSeDhJoD+TQt?=
 =?us-ascii?Q?v1yIJjmezTy37/6NNlawoWIr+WidgVgndhj1UEwKDiSJmtJmtXorh5H2IJZA?=
 =?us-ascii?Q?woD4xiUIWT68oTSheNvaChbdB34BgkhcGx+D8qnVbaugAMfb146Xuxg0+rCI?=
 =?us-ascii?Q?WkA+5V4tBOfXWSlkZHqzsn7L3pzlCocYN0U7feMK9Z2E89yDkYEBcsy24qMR?=
 =?us-ascii?Q?r/Sjw1Zx+IVA3kzQYmhYQ959O9hqByC7flDPZYgNGZ2YH+kbiy4gPfzPM/75?=
 =?us-ascii?Q?NVu7DPkDyaPlQZEBLizVEtsqsd/TJIy0QdA0dHqRWstF+ATf0vOJPVRUrZ5G?=
 =?us-ascii?Q?YjAyZ3uFmPo/9kAvVf/+DnGGrJ6X+rO4LCjDYQ0mELC+qFGPfqpoWOktKKob?=
 =?us-ascii?Q?8j0Y30XaI1dQG/v6x4PV4aHrRJpBfKoK4ZNMXF0lDw4yG5McMNBUcE8dnC/Y?=
 =?us-ascii?Q?a7kOM67wFzUvt5k5ZapwbYT7CNHMLYIrnIYeaMeMRFV0MtACRFGXKQtGFhhN?=
 =?us-ascii?Q?swOHnhzITNXCQh1VyEtn5YhDAyFwZorPh/mFM4PuZ34pkTtR0g2h+S8oJT3D?=
 =?us-ascii?Q?abl8vxknC5PV95OB4ejNFDeOelnjuLvs4hHCLEA28eDQaxA6VlWcwAehSCG1?=
 =?us-ascii?Q?g0UAE2AUWODycxpi/rzx8gQF+BW+Mz3yGgIt6AgccN3lG3S8cNFSQ3GKzCbz?=
 =?us-ascii?Q?/rew8Y8iTg=3D=3D?=
X-Exchange-RoutingPolicyChecked: PqUfzqaZpqxLFq9jPyUSQW4SLFhqXOo5KMeWbfuQBz0+axsR3PNhD2GnS5+6KhQa6uJRZX6c4eOK1I4PWfannPp71vte9URsrNN4cYxebnlkwBfebOIeZ/UI3vJM4ntj1r/BjnWlb8r2VQGINMSn5onCR2h2MZJUaxEtFaYTvbNd/9M8r2odr/QY0MBTud87RUjn5W5ce+JEXOZzsfyebqh0Oiou0EVDj55IXf5XEEIHCzEZqX3FaK8X9QV9P0dcxHhhG4Ao2xVCnTISkkbgpbRMM7vRCdugIGl8oNwRF8HBWv6wJw7Bql2jNoOaCT/2pb9P3zRRg64YIYHn1cx82g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f809ae8-2115-4ed3-44c1-08df61a7192e
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 10:17:22.3124
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JlzqotftAu0l4X/xqJuej7/ieA5/0xacPgJKNpVrArPGumFs0JM688KEd3HU2Yx+yo32gmd1Xs5hgCDiEp50Yw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7099
X-OriginatorOrg: intel.com

Hi James, Yiwei,

On Wed, Dec 23, 2026 at 11:50:18AM +0000, James Buck wrote:
> Hi Yiwei, hi Chen Yu,
> 
> Another data point, from a non-RT kernel this time. The board is an
> Orange Pi 6 (CIX P1, 12 CPUs, no SMT, asymmetric capacities), running
> v7.4 with schedutil. A is plain v7.4, B is v7.4 with only this patch
> reverted. I ran A, B, A, B on an idle board:
> 
>   perf bench epoll wait, ops/s, median [range]
>     default, 20 runs   A: 48,301 [46,116-49,611]
>                        B: 45,025 [43,460-48,901]
>                        B: 44,762 [43,685-46,030]
>     -n, 10 runs        A: 44,758 [42,122-45,571]
>                        B: 45,477 [43,839-47,789]
>                        B: 45,789 [44,453-48,199]
> 
>   hackbench -g 8 -l 10000, s, median [range]
>     process            A: 11.81 [11.59-12.03]   11.76 [11.43-11.86]
>                        B: 11.61 [11.30-11.73]   11.53
>     thread (-T)        A: 11.76 [11.57-11.87]   11.68 [11.61-11.80]
>                        B: 11.44 [11.40-11.60]   11.53
> 
>   llama-bench, 8 threads, t/s
>     pp512              A: 135.6   135.9     B: 121.6   122.4
>     tg128              A: 33.95   33.86     B: 28.91   28.93
> 
> My first A run has no epoll numbers, so epoll has only one run with
> the patch against two without it. Take the epoll part with that in mind.
> 
> With that caveat, I don't see the epoll loss here. With the patch the
> default mode is about 7.5% faster and -n is about 2% slower, but the
> patched range overlaps at least one reverted range in both modes.
> 
> Hackbench does pay for the deeper scan: with the patch it is about 2%
> slower in both modes (1.3-2.4% in process mode, 1.3-2.8% with threads,
> depending on which runs are paired). That's the same direction as Li
> kunyu's report, just smaller on this 12-CPU LLC.
> 
> llama.cpp gains clearly with the patch: about 11% on pp512 and 17% on
> tg128, and both reverted runs agree. Every run used schedutil, all
> clusters stayed at their maximum frequency during llama-bench, and the
> CPU sat at about 60-65 C, so this isn't throttling.
> 
> One perf stat run during epoll wait showed 887 migrations and 40,479
> context switches with the patch against 1,290 and 61,589 without it.
> 
> So on this board the patch costs about 2% in hackbench, doesn't hurt
> epoll, and helps llama.cpp a lot. Yiwei's -13% may come from
> PREEMPT_RT or from the 4-CPU LLC; I can't tell which from my numbers.
> 
> Thanks,
> James
>

Thanks for the confirm.

> Hi Chen Yu,
>

Hi Yiwei,
 
> A data point from a small PREEMPT_RT system: on a Raspberry Pi 4
> (4x Cortex-A72, one LLC, no SMT), this patch reduces "perf bench epoll
> wait" throughput by about 13%.
> 
>   ops/sec, higher is better   runs  median  range
>   v7.4-rc7                      22   37093  36566-40874
>   v7.4-rc7 + revert             12   42789  41471-45187
> 
> On v7.4-rc3, which does not have this patch, NO_SIS_UTIL gives a similar
> drop (43222 -> 37586), with about 19% more CPU migrations.
> 
> My guess is that the benchmark pins its waiters but not the writer.
> On RT, ep->lock is a sleeping lock, so the writer can
> block on it and go through wakeup CPU selection often. With the deeper
> scan it is then migrated more, which costs more than it gains because it
> only runs briefly between wakeups.
> 
> Li kunyu reported a hackbench regression with this patch as well [1].
> Should this one be considered part of the same trade-off?
>

It seems to be so. According to your description, does it mean that, in your
test scenario, the writer and wakee will get the best performance if they are
alternatively running on the same CPU, which has the highest L1 or L2 cache locality?

This reminds me of Madadi's proposal to detect whether the waker and wakee
are alternatively running, and if yes, try to put them as close as possible.
In Madadi's case, it tries to wake wakee on the same SMT core as the waker.
If we can detect this relationship and use it during the wakeup, then we don't
need to hack SIS_UTIL back-and-forth and just put the wakee on top of waker
if waker is sure to block(enhanced for WF_SYNC).

thanks,
Chenyu


https://lore.kernel.org/lkml/aykAcFWyP+8Ofj13@chenyu-dev/
 
> [1] https://lore.kernel.org/lkml/9f423d1d-e55a-a516-754a-ce3d57766eb0@open-hieco.net/
> 
> Thanks,
> Yiwei Lin
