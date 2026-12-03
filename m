Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313804;
	b=W3RM4TaM9qL6yfvvzn+thZ4+LSthXw2L+Zr4OBL7e+HkuHYklejnlSw3jE9V/izhydYw
	 z4spftXvEWwhSTPuZGhUHF5uS2emQiy+m7d0DSRCYQfVUPI5297FeD9N/hfAjl8YhDvxw
	 W+43hAG+UkCe7+hTA7Rab7IIIaiWYezss2Eas/Z6ftIAORUOx5dnzhIxQ4ppoFmowfwUg
	 TSKZgJVvEgwz9Qb5he/KEQQp+qaqG2sS3KeioD9HivTA9cp2buQyU0kqCcwjO2AdFv3Yz
	 cco1GUaXkTncEX4OjlltGuLtfM2gcbLjFRg4ty3zSpGHdH8VuLfqr47eduSn/gHSk5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313804;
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
	bh=hHYcemItfgvF+i7FrrL6p3E1IxgB1Rom9QamNshzt/w=;
	b=Adi3uX61C5aN3qATCWA6TYz1bj0Y1eRezUm6RjrGP0L0DK3roZkYo9iPhEObVfKg8KkG
	 RIt8zMttWPfhSNZvVl/6zN/kxKtcJOtLuKQ44SwzNtln8ZKMCZ61iZ6K575FZ8k2PRRrV
	 2AXAvyKIFKIV78ziMZLQiLDnauY4Ho54O66FEeeSSdNT47uUfiFeEIjLydbzwtTNHj+3d
	 u71C8c8ZeFg3gzsQiKitN2A3a2VZNGQ+AXxHKGCms3anl5H5nTqWju6I4xljPXwi939/J
	 sLnDpivLCKFDRlBjQMoVvNq610taVHCkqIUT3pSYDQWpgRNcl8MeJUvxAyBbvuUIcfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="A0FD75/h";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB81606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB81606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A0FD75/h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796313804; x=1827849804;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=2W1KXKUdaquOl33UGRp0Ft5cO4xgLMS2eA9A9kO/RMM=;
  b=A0FD75/hXkiquRQ8qvrXeDrgd/bsn1HHU8KweIo4VWR+/b4M4fYYcdsS
   aHRUte1SQxgXRPmwleeicFhx1IbmU9Wqz8pIfyOxv9ZXOG1mQ8ASqmNcO
   QT03XaQZ4UUbhr407KkGXfHAph2N3Wg/E6GvWmYn290z/bK+n2G0IAoHS
   MhAi/wHrYNvxEQvDaKPdNsgBQiEL/8dCDjolocVHIm3Td/lcJhzTilr/E
   +EquKrlhW6Eej9FRuiiERt1PJTCKVQ9EnuyJaz1iMW+sw4By/vXxvpFlH
   Hq3qd2oLDpQmRVPsGSBH/6qs7Vr6WebYOiqD2jCjkwuGxh68UsNTuXrHz
   A==;
X-CSE-ConnectionGUID: AVosTFAURzS46EvLE2/W5g==
X-CSE-MsgGUID: dwS3zBuCRHmKQGzismGiVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="20208"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="20208"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:03:14 -0800
X-CSE-ConnectionGUID: zyk988+1TWmtsCXnyIRR5A==
X-CSE-MsgGUID: 7/PabNsMQc+ufhKwKvc7Lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13644530"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:03:14 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 08:03:12 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 08:03:12 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.56) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 08:03:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UiRDzN6uu+ZZ+Zj0R0fy3UTfgrwA5qGimdnDxTVYUnxbdnvTdTg1yhhMDRmclFfCLjTzMzE9rtoUdCZvvu4P4oMyECbCjCb9Ra8F1o2ADufSJjt/zdCyjESn9t/jm/ljUHJ2pUmA6TnUTKoMaMqWEHXPeFmivfCnCTAHoAu7Xa/B1dnmpRSLIC2dtpbavAQPEFhYF5s5e/7ETWMgC7xeIeChcxfSCAYwO75vCw0UHcL2XhaXJIWqHu8TC/R7tPcbzkkCwtC78acI7f1dsVDwsOq4DRHTrs04WSBPT9FdgQQslnPZkU/9bVyrkNHapaJh5a176B+fsmZH7xsqQpkztw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hHYcemItfgvF+i7FrrL6p3E1IxgB1Rom9QamNshzt/w=;
 b=p4C+C5NIDcFatcbb8JLMe6CYhWT0EZFrFRjr88V0gygjy1O6vbyG6YQGoQBRAsplsHqT3k4c4zQGexhfgqMJ+cMGqsP2H8jkznSXRv4R1+PaGaqd4qhXyFXcPKIkiewl5U+t5NTa8g6xznsrVVlmK5IWLffdn74WDRGNFOZvlmFFrwQEiwXtG3+MJbnPt1o9OAQ3mqCH0DjsbqfmPf9ZovCAW5groTPZ5d2+ILf4XL6GCfTnbAQ91T2b3g5VEtNnaAKOwdWGX7AZ9Yb30hk9ndeLFhWpgTuklBtphddrLC7yJfhnKepFri0WPBskiJtalxd8pbHPOF2KH3y8iTi46Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 SA1PR11MB9825.namprd11.prod.outlook.com (2603:10b6:806:4d7::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Thu, 3 Dec
 2026 16:03:02 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%3]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 16:03:02 +0000
Date: Thu, 3 Dec 2026 23:52:02 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Reinette Chatre <reinette.chatre@intel.com>
CC: <tony.luck@intel.com>, <tglx@kernel.org>, <bp@alien8.de>,
	<mingo@redhat.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <babu.moger@amd.com>, <hongyu.ning@intel.com>,
	<chen.yu@linux.dev>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v10 06/12] x86/resctrl: Attach ACPI ERDT information to
 L3 mon domain on CPU online
Message-ID: <axGQIjNGbr4/K+Py@chenyu-dev>
References: <cover.1793864720.git.yu.c.chen@intel.com>
 <ea099619212cbc4e58dc81b14476cc1af5bda880.1793864720.git.yu.c.chen@intel.com>
 <f821c042-1d52-44e9-8476-80671fc601b3@intel.com>
 <awhNDAzCfctFsUMg@chenyu-dev>
 <ac8a7514-1fe2-45a9-8617-31f2037541d6@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ac8a7514-1fe2-45a9-8617-31f2037541d6@intel.com>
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|SA1PR11MB9825:EE_
X-MS-Office365-Filtering-Correlation-Id: f48761dc-8459-4716-3a34-08df5156e83a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|18002099003|22082099003|261022105027099003|56012099006|261026140227099003|10067099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: Jp2a44aWTJCyKqBulJLKlDos3lAPoargEslnR9dLhqFNIpZCrFGloHe6HC5Mve35jUAOr2PQLr5LPWZmkvMIoTAsYuwXk0Bk/ZandKiR6e0OgtKD9pu3M74+yqOydpYAgUUtiryZsEEQNkUGYnylnL3RGTn/h3Zj7ZRorqcZFmo/wD+NXzEhcob9cf329zD2lYKLG/rsHTY8F6CblVwbYzNTazG8pBtzraA9ybvR3gnkuovWNuY5jPORpgL5uJNYt1GDwsOb2yB8g0XkCUnYAFX3SSTG5JMyzMGCbMbFi4hwfA8u3Pf+3nQUr6IRCA8PgzMAkDzYToTQN/K2dONW9Zs6CQXrVUONXp54cxgZdCV/CyAzc+fCEnGJKBfJYU+EefzdAqSpL8Dxs/1x8XJPKXOVp5MVionJSJmKMeY1NVVbLvOH4mlFzWGG/JpD0ImzrUMwjfM1GAbGVSw7AMuv7OlGxpUBOGmSOD4TRB0ZbFnd4YCf3yBmmRbBoFxK29IJ+89GDslLcepRh7aJOjkj8FjK1w89x/RupApVGjOSU1u6ogL4aO13EpLyMR8rkcm/uYFbrALquMHGFhezzXXh8/rVsdR8UwRxOWWpc5fkFAhcga3SZ31vmW4jFl1iH+RilpeEcPW4Xo/+O5fc6Y2vT+4sFgoAXc2V4XBMOgPJauk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(56012099006)(261026140227099003)(10067099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PAw3VWJcAWYEH+HmrBUmNxwNs5YqQAtt2cpSKQMp8YqpGjt/L3IXetfT92RM?=
 =?us-ascii?Q?zIRMBf/Y42Bfc5dUokqx/Kz/qgJrcecYNL1L3GfTs6QUNqplCTpOIndI/pgy?=
 =?us-ascii?Q?nWjRCJzdrLpRzNNDzWn+gc2pVT3iOKUXoAyL31QT02Txl+xyPKqa8qk5rlYV?=
 =?us-ascii?Q?mO+z3dW+mXYJhlRd4UAnGuD7b2zQIEKtN6mQCfRVYBJR2dw6FfIzjGJfnulY?=
 =?us-ascii?Q?UShbyMtG3ZzAbJfbRKToF5gcqAITyrKvi3vgP0+2Hq+zPmdRFtS3q1Y0k707?=
 =?us-ascii?Q?AM6ZCJQN4gY7C0Ks663owQisakXd6XnLGYm5myOTk1YRAflNE9RvieAutOqR?=
 =?us-ascii?Q?7SBCPrzlTnet38zGr65oiUEzIoLX0u+QsfLgzVblefJP1+PYAMkOwuRHuOYL?=
 =?us-ascii?Q?lbxj1iS2AwNv3TgzQ2e0EAnDGP1mBT06TWbIGymTHv/csyfPK6BYarlW40ql?=
 =?us-ascii?Q?pDvV+nuD/8NV0P1C3odpXL6N6uAQ4kvtXcg3Rl+Sz1C1jFazd/wYDUrQUVku?=
 =?us-ascii?Q?8gi9Kzl8cDRPTh1ib/lLfZVjyVAy98NbAlTa7Ya4oN7aBx3IhpNLr8ZbTGOe?=
 =?us-ascii?Q?8mxm2gaFUF7+53F7qRhhCkb6Mw0ZTFdJ77IMx5NlDmlTOlt2OazeZ4vbo4UY?=
 =?us-ascii?Q?b1mSUKDBJfKFrbD3RiVBT/k9V9oyzrGdcHSt7SmLAXWkm6bIn98ONXvEVLR7?=
 =?us-ascii?Q?YxPC24xLGWjoTtOoF+fg0dsmjiBKedpB/MQ+U3+4f1uiWiLGke+Sz2PtjCTg?=
 =?us-ascii?Q?dntVKcfwp243iz93+hJilH9SjoyPJ1onBPn/XTx2A+rcQaxAuy7jX/ZKp/O0?=
 =?us-ascii?Q?QhoM1Q84L7Ns/Aip1iZq2MKbKjWjmvKBc+9UxY1reJSXMTLTgNLhfSOg1JEm?=
 =?us-ascii?Q?TkyyyDMHvx6yVVxJR19UFelpwsOVmpc4Hq88MA5IBYsQy1BaOHNNmhL79y3i?=
 =?us-ascii?Q?aQZK2aM89S9/J4MM6NZxRbGw2RHTrNcHdpp1B0aiED5dktD4KyxnTiKBUqwA?=
 =?us-ascii?Q?L9ZYVM+6ajLGYsrWAyeRRra/GxdVzyz7DDvX6ifOycFHlmpGQ5Sw6rlCEnMZ?=
 =?us-ascii?Q?u9CVNSCnVME7LAhoH+WesKF4fMk9xCiMAVVQ7JBH0eW4xPg3e8jlxN3BDbcw?=
 =?us-ascii?Q?Jd33HXR6fQYbDyc8EMFTUB8DVXdfEFOmxepqhO4N7E5nY1vvngFQ8K+lUNor?=
 =?us-ascii?Q?50Cvhv4uoNZzb4BQZlJWsR9eZNmL8E0Xve+BTgpn8zO08+w3BEuockW2YubG?=
 =?us-ascii?Q?/ug6YgDVO/zRN6e/APJnKq/a4+bTdA76xVT7WQ4ZNsbVOq1vMsJNCUQuaYDj?=
 =?us-ascii?Q?qzkOodOGw2TAAysrCCNo2pqIhcfqoRWOXzAFptA2pQTkwjl720VKi7LYYx6R?=
 =?us-ascii?Q?YzswjQRY1Lw4uPyTn6HSPz4DbTheQgdxiPiy5ImtakYf9EL9STmCNxc4a/It?=
 =?us-ascii?Q?KrgBVVMF4lLbCVSY6UAngh1XeoNTuK4pqlcWxqlOpOkJYokty5THPJY5ZWkI?=
 =?us-ascii?Q?zcOJA87jiBeHUJBWLuBJQVxrESF32ULfsUnAiw0gL2BKvj6Lubm1XGcYbChE?=
 =?us-ascii?Q?uNBYvwmgkWtm9HC1ha9mCYqfzGtCoP0/J/9CVLPfr6Wwy9nzleH8dtBJ1Hni?=
 =?us-ascii?Q?FVe+2urtSQ+i6FQrOH8RrglaQq0FJj2vTybcNg6i+m0BafxiLQQrDcE6RZcs?=
 =?us-ascii?Q?aecDqDVxQAlXRGGL5ALm14dFWAqvWhR4hn3BGGIaqwsQ9g0ouTCVJytAInij?=
 =?us-ascii?Q?p87RI2iF1Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: LMYvozZFWKik4jh7fhzzPt0/227ciUQnePSIDk1HUv1M78ofYmXXQiSA2ctfnBmrt5mLF9+ieDbDymv895/qVq16lPSDVeHHAl4NMGzisMnKosJNZirY8o7kLvPgB3N2LDvJ5JVUX1tc+PGV362tW5wpUeVVDnL3i/D8FCHo4cVa/dN25ihjGTbg3JAyCgAwXhuKg1RAtogDOkLb6LPgfHhxU8fHcMWxyKsAK5XvUFnxHeb0twppLj55R78/7+biCbUrd5yasuFtwsYhp7Zzhh/MZH1rxpWeL9f/05jnm2Ps1PM3H6fSqO6y3fT6f4Z59kcdSNm95SrWtFpTeX47zg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f48761dc-8459-4716-3a34-08df5156e83a
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:03:01.9024
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PASVr1eICJLv0v3CvI51PdzFMl8mrFapc1gLkHACOqT8FYrt1bgDxmNY45C2piPxlEWzSV/khFOsWzTPPodElg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9825
X-OriginatorOrg: intel.com

Hi Reinette,

On Wed, Dec 02, 2026 at 11:12:53AM -0800, Reinette Chatre wrote:
> Hi Chenyu,
> 
> On 11/26/26 7:15 AM, Chen Yu wrote:
> > On Wed, Nov 25, 2026 at 11:05:24AM -0800, Reinette Chatre wrote:
> >> On 11/5/26 2:08 AM, Chen Yu wrote:
> 
> ..
> 
> >>> +/**
> >>> + * erdt_l3_mon_domain_setup() - Associate ERDT table information with an L3
> >>> + * monitoring domain.
> >>> + * @hdr: Header of the L3 monitoring domain being created
> >>> + *
> >>> + * The CPU creating this domain has passed erdt_try_bind_domain(), which bound
> >>> + * an ERDT domain to this CPU's L3 cache ID. Without SNC the L3 monitoring
> >>> + * domain ID is also the L3 cache ID, so a match is always found and
> >>> + * hw_dom->d_info always points to a valid ERDT domain while ERDT is enabled.
> >>> + */
> >>> +void erdt_l3_mon_domain_setup(struct rdt_domain_hdr *hdr)
> >>> +{
> >>> +	struct rdt_hw_l3_mon_domain *hw_dom;
> >>> +	struct erdt_domain_info *d;
> >>> +
> >>> +	lockdep_assert_held(&domain_list_lock);
> >>> +
> >>> +	if (!erdt_enabled)
> >>> +		return;
> >>> +
> >>
> >> Could you please add a struct rdt_resource * as parameter and add a warning here
> >> that will complain loudly if r->mon_scope is not RESCTRL_L3_CACHE? This function
> >> currently has an assumption that is enforced elsewhere that makes this flow
> >> difficult to follow, considering it is called when SNC is enabled but subtly
> >> relying on being gated by the !erdt_enabled check. 
> >>
> > 
> > OK, this is to protect against SNC I suppose? Will change it in next version.
> Partly, yes. Primarily it adds documentation and enforcement for developers that try
> to understand and modify this code at a later time. This is similar to how a
> lockdep_assert_held() is more useful than a function comment that a lock must be held. 
>

Thanks for this explanation, will do.

thanks,
Chenyu 
