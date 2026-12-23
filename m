Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798023192;
	b=Ic9Pl/TPXaiQAuRpKWijwb5y2nyGLptkaWzEsCpfyi+SPA5iN+TeRVv9ann6IEzC5kmM
	 IHuIPep/521Iqks92U70p6RzV6GTubzbKUqe9Gx05pTPsIgKpX9fr1ESONLU7O6/P2CZD
	 bwA4ynSu5OrxMUp8hPWxJfqziJx45TXvwa4NaozPRVfGCRK6FsHlYk6CGmy+wVZaOeIHN
	 yt9ag1C+jgxN85+xDr4tD+qI1TGNioe8uL1TZfPp5lIoVluIrYJU/SeIqptlnyLyuzvug
	 8vyxWJM0z4Y1EcFSwV9rIjOTVHNIzUdd0B1b1xeqZbGV3SWGZ3KgyoTCLYnODyGRrsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023192;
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
	bh=EyvgCYKAl5A6aKBCCGboSdEDME8HPHwuOS72KrqTT34=;
	b=umw89hq9FjQsK7hFc5le+Yu6iIVpa4wcP36Ht2DyEDysMsvoQLDRIU5x8diI59nK56VU
	 XrNgdLWsAa4eeANuIbl+MuS9lW588/5uV8ofIJ5m0MjMk/SVao2VnbC+hi1pInQHC9Wrc
	 6aR1bRbcfUEZuz1yg/nB0W4BGqJb3pDiwfFnNQzIsHDyM0XkOcLLL8E/sDNMg6oFoUzOf
	 kyw4EaI6BwwwehbuFdPx4iO/7WBWg0kLpE9SMM7p6JXNrsMF1bWZE1nZ9VsFDu7bTiv4n
	 sYVn4PO+LmF7rC+BHUIRippb7dtXXSmbMZYP9uuQSdzzl2Rwhpm8UFBNTM5cucN3/0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EhIz96WJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2E2606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE2E2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EhIz96WJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798023192; x=1829559192;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=EyvgCYKAl5A6aKBCCGboSdEDME8HPHwuOS72KrqTT34=;
  b=EhIz96WJxM8Rk+f3vEbsHWw2fNqEYY1cTpHl8/TYKWP+v5N4P6ODbz0c
   ukgGNyVLobkywOoXXVD+X4+PhgTz/tQlZlCjiuy1Jniqg/Ci3xpL5Z/m2
   Kv58rhDp3A7iMFgavJ65MwOBF7t084uDnOJ4s3fU2kguGyNqmWq8wepdB
   EGgnOkhuzmRqMMpC/0rFbsBn93FdqYh79SQ5kd968IW9nSy0y7oTy2bux
   lu7i8g8hUyP0cfOruwWIQTIagOvIBzP/jM05KPdtw1fm839YA1qID/FS0
   /koMUE5VxpOz8wkFDbNeON1C6DPVbsKm+tEjUpEvOIZqOOn58oW93HLzU
   Q==;
X-CSE-ConnectionGUID: 70fjpoIqQaOzUED7rabfyg==
X-CSE-MsgGUID: ea8HuSaKSF6VmiwyGJR/Rg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7158724"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7158724"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 02:53:11 -0800
X-CSE-ConnectionGUID: xDa2SUKyQlm8IW5f6dhTrg==
X-CSE-MsgGUID: fTM1mjz7Tt69znqkz/t5Nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19355957"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 02:53:11 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 02:53:10 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 02:53:10 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.37) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 02:53:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ALPnd7leN8FQ7wk6munEwOrcS61BBhaTegAKIs88V96g+S0CnROddeGHawPfG/7x1sxQEyOysm2krKOyss65ameLnNnEnKVJ/z4CjYH/xtK5Qk0cR8WrIXniHuNoz7VRZjlhvG5wvc5CCgS4f52e1Z9ybZWjinVKvFjmnvgTdmB5FmvADhnw4Pj00Yoa0vOi7yo4yUgZ8gyW6ULRi33eH9IoCuJSkmgb+VEi96TDqCLqHPMHvZ5/Dm1XHw1yVmZouTw9/FTODlkVgahptd7qnzG8kotYcsyO7Dh/KnS1vOi6GDbgwQyiLhLck+y6lvHQ7P9Tdm2hSGmQLXp3hyy0kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EyvgCYKAl5A6aKBCCGboSdEDME8HPHwuOS72KrqTT34=;
 b=SXWr3HaJoJx5Isz0KcXRAGRYXtfTJWT5z3nhsy1djwbP9fvV5/9lVV4yEwNRCnFrDaLy5ABXlfZk1mpZfXC8Odp07Da6Fgjkyx0nfbU861VhITpFIv8lUdWI3m1S2erH1BeFaBCxrmFbsKF9+Ihu42PHOvRaVKNVqHpsJZraBD8201KCzc3jHV0v0/RqDKxD+JQcOpGTGYbg57HO4S0rGaWj75A6Ls64wI6WyRkKgdWELxnpqXnVZEpz4MfLvdc6fkTzlwPaUwN9DPMkoYEbvVAj/LUr8bAZw71NgSStN4E8SKSf3QYjWuCO9YST4442q+VOpr+arjx55u8Z7P58yA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 DM4PR11MB8204.namprd11.prod.outlook.com (2603:10b6:8:17d::22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12; Wed, 23 Dec 2026 10:53:03 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 10:53:03 +0000
Date: Wed, 23 Dec 2026 18:42:09 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
CC: Tim Chen <tim.c.chen@linux.intel.com>, Peter Zijlstra
	<peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Juri Lelli
	<juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
	<rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
	<mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak
	<kprateek.nayak@amd.com>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/cache: Fix incorrect accounting of throttled tasks
 in llc_counts
Message-ID: <ayulgSTJV67dmtoG@chenyu-dev>
References: <20261221162510.429809-1-keisuke.nishimura@inria.fr>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221162510.429809-1-keisuke.nishimura@inria.fr>
X-ClientProxiedBy: SI1PR02CA0020.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::9) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|DM4PR11MB8204:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f4828bb-152c-4e7c-4263-08df60e2ead1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|22082099003|18002099003|10067099003|261022075727099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: AAwsmgTOzppM5f57WmUpUNCCpOLn7GICkm8PWamsYp+KShBzifW3B2+OvZ6dq7Y3GJUaRR6oLlRGBM30XJTOPm7Ge3m2rjSVIb+OSFR4/ErNchOFani/79JKaSdL7YeJt9Fiv57XrMZzqIEAZsAY/8Xtm1JTtmEG7FwqcloqMdx0iKyWjUdO+3JJ5bHiWQgNqE2YplPEB4M6cuw2hRstZu3yAUIP5HIVV+AW3cr2pgTDvGx3l6gCVeqxAnNsMWqsLDbmAgWXMJQNF4Qava0tACSj6UYgEFcIGG317oGJtZPc3tMJE4g24MLE8WNIE+TewvHiWh0dwxOPpV1eGXUajxQb/ol+wYQ3K805FspgbTtM7DaaCC0P9v+YHcCRJHvAEQ68gUfNt9TcCiDUc6iXD1Zgv5YGcMo6ak6GX1z7agTZxL5FwCLSfMvjqEUI35ciJEW/SvffjESxbTfefeaGQtlIZ7opdkS7gIdGVjvzsuA5oUkbebexvY1peUiEO/0GRstaEMDF/ARvtbycVdkmH5S8tjw6ede+5lX0GrTyoLW1ttHCd3rgTZ+1WGs6LJGheViAf7W+otVCDBS3RNXIqwZXW8xFsZ28H6KZtlQMjU/3z0MY/qNnsmj7E298QCU8CGIJgVJKk0ZwK4Yn5VOlaHc/caM1UYtzPaJ1Q5M6dlw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?l+cqv8jghvYRaeYZWYlWeIEf0MEJpI2ECRkLXzPDJrV8XHR1d2tQeAzxh/g8?=
 =?us-ascii?Q?XIIEYI3U50GcpYESmSP2uFqQThBQbwAjwWlPyHs3lbfTluE+gVDhVp8byBHE?=
 =?us-ascii?Q?RPLYc4WNa5eb14FvJPgQVTjIgPAJr7RN8YTRbQMm3DwqUy5bWJCJIGHMH75s?=
 =?us-ascii?Q?gRsCgGC+2vmgE6ghi25DznTI+QbnV67eJbizZ156bLl7lYe1bA6Gyy3OV3bu?=
 =?us-ascii?Q?5Z7OhgXlismrPu9oCZUB/TfIBVe9pFvscFpjesGIs+XFMefwijKNNSJyVl+k?=
 =?us-ascii?Q?VVv13j45frrZG+mcvjltnK80EUgspKeaG0pw7dwzn3QDnk/Q9m6ozT+zWPn3?=
 =?us-ascii?Q?iqhMJKZMIry67VHlajG4blWuXxBbeQ4Pkr4qxHWI7TK/UqamKcmA49iOP8F7?=
 =?us-ascii?Q?kuIk7dVM8yoTuAUv0jrONbIUdryubxoWGOMY6NgwAM3ra8VJGPz8nM2uYKZq?=
 =?us-ascii?Q?5HNPYZ4x16+9Z4U9pgKT7Y5QDXqnBRP3leEnWvLsDGYupH8Xb8MG9KlAHF6O?=
 =?us-ascii?Q?EQOi9PY0aMfqDkQQVLihYOcN4PoWKiSlJlsl9aiRf2NeKjCdrIAXAg1LyULI?=
 =?us-ascii?Q?M3T911euBXaZQhglnE/xalYfudDa/roLZW3r5vcswjI6vaS4O8lO/WCaQWgg?=
 =?us-ascii?Q?xVWgXRCvUDsCXL7+ZSoRzQfoH/aQT4lUlUkqVz1TPfPIQgzURCIRrO/EKYIT?=
 =?us-ascii?Q?fST/HRaN4nuWbks/SQoJ0YoidJ4ttq8hIWUQ8nwvyh43PyBVFVBxBsaxw5kK?=
 =?us-ascii?Q?2ijT8bt7+AS7DR9uyzrP5lGSO0BYSRYs0lppHCzEqQCecZrCQIxmTgaiDMul?=
 =?us-ascii?Q?GRgZcGUiwHBjtFb76PoIijYqymjOCwcimLFB0BmlnVnL8sQAORl9cCXqj8l/?=
 =?us-ascii?Q?+L9hizEVOh9qJAPTiSlPIUEnavew8Qb4U/QAoVLsE/agwwD8nA5G6S+ypxkj?=
 =?us-ascii?Q?cCHvcKWrbvqQJFoJqhI1NtTg+rVoRdh8yWym0W6unfFaA+Kcd5qL7NuAglW+?=
 =?us-ascii?Q?ymEVXTEwBLTnuO7KmKK+dTeTNroIrBYatfMzfCHnxCNVHczkBK03entuetnf?=
 =?us-ascii?Q?CLu0VxtF+Th+65gIaE4CR26fQjunl5oQQog3/5Zxb6ZLS/tXBxD8PLaLZsiu?=
 =?us-ascii?Q?Rsm8v+S6etAGMyAAfGHG1o3O//5Gx1bTMUHN1Kntm9GTdObtgruhu9vLml4V?=
 =?us-ascii?Q?1ygiJeIbhQ7a/G35mkhyQVtRd6hP7j6SEKabk9I/PpnDvQtQAi4Uq53gEGq7?=
 =?us-ascii?Q?uHZc8fUSfPVeRcqMKM8thF8v2a0qjC0Misb1a2dLcj/P1TT6AfEU7lyEDU8h?=
 =?us-ascii?Q?fQtpcgD7HEI0o58DYOzkYYA2vvPX9yNMaaCIOWnplb5ICQ6BGLrr7n8CIdil?=
 =?us-ascii?Q?qsb4VZltH62k6XsMjroqPpGHsrRYSC3uoQSso5lEzY3GpaEjNiv1MCfaQjZr?=
 =?us-ascii?Q?PDin5PXERjAzTEYe2XPkCLCWHbzmFjeIl7X+rRBQftewng99uQSgirck7prQ?=
 =?us-ascii?Q?eD6A+xJ1b70E5HwXnnziy/nLq9Lyv0gh+76U8tkMZCy3ylIO8q0/Vdza2KmI?=
 =?us-ascii?Q?q2g/aWLTEkast+j6lfxMRDwe8WZ4FaS5Me/sGXiKx7hVaXo+ylFcDS3QeXs+?=
 =?us-ascii?Q?f0jT04I/FPcFWbROiyeODmNXYWa4fzHZopXXHt93QcMZN56LLDszOiqmggip?=
 =?us-ascii?Q?FuJqtLKMzmDMr9IrLUwSq97w5s2+p3yGU4ed8iapeOTGv1aXLAO99LfZwr7R?=
 =?us-ascii?Q?BSXTlx84uQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: QcXAu22PJ0ezNX75ixN3VBVp9hSuoQ4BfxBwjuWVFhaa1OAAxJImCIlN6ppCuPnGZcSgEoiXvfvDM8Kxei5MjoZo5IBg4pdUNOTyTCdanZO3/5/XOs0jLnapULS9zbQvgjsJJGwi3vhckU3arT9qm5OJiDJ/qlfjOW1k5odwO297M8+xGL+sfcXtULz9lqjC+4MoIsZkZnenCBCkRVOjCyxOFOav7wQotCoF8+PWGTEZELvdj9ZXvRdSfTd74NvI9UqrEoB83ZrxOMcBmy/7W+t7OWiCBs6urmp4z/KQvwAgJCEZsj0nfL7houwpZDLQUGt7jVvnac2Otzk5xAQKQw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f4828bb-152c-4e7c-4263-08df60e2ead1
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 10:53:03.0460
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vy1NycGYPsbTYR7RO9PYU0LHmbfTnSePkUjJ7fKqv5nT1SNs4Wamoa8xbmLfYnY7jGvIpbV5s5sGKWpsM88BKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB8204
X-OriginatorOrg: intel.com

On Mon, Dec 21, 2026 at 05:25:11PM +0100, Keisuke Nishimura wrote:
> When throttling is activated, a fair task in a runqueue may be
> !p->se.on_rq.  In the cache-aware scheduling, llc_counts tracks the
> number of tasks preferable on the LLC. When updating llc_counts,
> account_mm_sched() does not check p->se.on_rq, so llc_counts is updated
> wrongly when all of the following happen:
> 1. On CPU0, current (p) runs out of its bandwidth and is dequeued by
>    throttle_cfs_rq_work(), but is not switched out yet.
> 2. Before p is switched out, the period timer on CPU1 calls
>    update_curr() for p.
> 3. At that point, p's preferred LLC has changed.
> 
> Consider the following situation where LLC A has two LLC-preferable
> tasks (p and the other):
> 
>   CPU0 (current = p)          CPU1                         llc_counts
>                                                            [A]  [B]
>                                                             2    0
>   throttle_cfs_rq_work()
>     dequeue_task_fair()
>       ...
>       account_llc_dequeue()                                 1    0
>     resched_curr()
> 
>   /* p->on_rq == TASK_ON_RQ_QUEUED, !p->se.on_rq */
> 
>                               distribute_cfs_runtime()
>                                 update_curr()
>                                   ...
>                                   account_mm_sched()
>                                     account_llc_dequeue()   0    0*
>                                     p->preferred_llc = B
>                                     account_llc_enqueue()   0    1*
> 
>   unthrottle_cfs_rq()
>     ...
>     enqueue_task_fair()
>       ...
>       account_llc_enqueue()                                 0    2
> 
> The updates with * should not occur. The resulting counts are (0, 2)
> instead of (1, 1).
> 
> Check p->se.on_rq before updating llc_counts in account_mm_sched().
> 
> This issue was found through random testing. I used coding agents to
> help write this patch.
> 
> Fixes: 46afe3af7ead ("sched/cache: Track LLC-preferred tasks per runqueue")
> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>

Ah, this is a window that we missed,

Reviewed-by: Chen Yu <yu.c.chen@intel.com>

As we have received several cache-aware-scheduling fix patches recently, would
you mind if we folded your patch into a larger fix series so that it is easier
for the maintainer to review?

thanks,
Chenyu

> ---
>  kernel/sched/fair.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index ea90e0c3d0ce..38b84437b350 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -1929,8 +1929,12 @@ void account_mm_sched(struct rq *rq, struct task_struct *p, s64 delta_exec)
>  
>  	mm_sched_llc = get_pref_llc(p, grp);
>  
> -	/* task not on rq accounted later in account_entity_enqueue() */
> -	if (task_running_on_cpu(rq->cpu, p) &&
> +	/*
> +	 * Task not on rq accounted later in account_entity_enqueue().
> +	 * Check p->se.on_rq too, since throttling can clear it while
> +	 * p->on_rq remains set.
> +	 */
> +	if (task_running_on_cpu(rq->cpu, p) && p->se.on_rq &&
>  	    READ_ONCE(p->preferred_llc) != mm_sched_llc) {
>  		account_llc_dequeue(rq, p);
>  		WRITE_ONCE(p->preferred_llc, mm_sched_llc);
> -- 
> 2.34.1
> 
