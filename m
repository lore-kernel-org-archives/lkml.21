Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796605797;
	b=u0EZsxdBU3DbPBAkA0j+6RdKckqadJ9S2WMOZV4ungD/SFDmVgM3p2AG1W77arUj3XOH
	 Vvh/VfH+nzHEC/c2awZ9o5CO7FDHgWDnHXNz9arQeaGoOGrIy06z/kPz2W0M7YN2/LwLu
	 SS1XjPtu1lZbwBet1hn6q6wutz7ykEUOzKKLCzvhQDHvF8fXlRLOCrOYI275JVtgxe5ZN
	 Wv53SC7sq/O090oX5yKoLx6GRz0E2+9gxYtoyZC9okHS1LN7eGTyq39f3CN5yY/rn/l3m
	 I11/Et6vSIbS9F+jROJ+Cibj/lM2MMIpzrrN3PR4S5LM6/o41l6ro/v+cykJtCiwHZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605797;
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
	bh=9NVZ1BobqGd9DvMCMyizanhQ7D9hn79RNc62qNV1/o0=;
	b=m6EqKEPp6KITpm/LkaNJN5aqHnGpndxS6cQlWaH733chtsrSTm5vPx9sJJPseG1wyTqt
	 DFYWorJBckcKwH8Uf1aoPPxKNJzYQ15J8s8G2/Z/xQqukMeRsT3HGedMhkQQOo3xj6bBN
	 WQg/tGqxjeghBNyv6jsqTWfTMRZ48BMwigWjPGD55UbmtvyDHSOF9lnS3G4b1izUheaoc
	 h19C6lowmGYEKJxdQYGNDtiQTMkOyW6z1VJTO/sn8d4MC4KMtZmCZ6dfsW6/nD/qgBclJ
	 I26VSRlbcrrUAeUmr/EQ71dXoeMVdQd/aotyJQ+5mOBrCP9Z1aaA3jq0p6xm1xpwQpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b0tyq8Mt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AA0606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AA0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b0tyq8Mt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796605797; x=1828141797;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=9NVZ1BobqGd9DvMCMyizanhQ7D9hn79RNc62qNV1/o0=;
  b=b0tyq8MtjI5anq3hg9W7utICtQ+SxZCVeDQ1fii4+FYPhbH+ZU2MWPYC
   /An+oqs43p/20cMc1Xift/FPOmSpoTYMBkUwPKOtb1TuVfN3Gk5jCnibH
   aD34Egn3RqWBFGcLHX7/6TKfbyUJEsaXQ/ChMjXGAY1qw9YPid69s/cZj
   HTy7AULWfkRPazy0sJAdSrPP5oJRKiFdtDoaxVhTEtZlc9M+wrzSf90y6
   iqEEhaa6r/IsjFcoafmFqAIzaGxUSfciuBiflEPXl9NLTVVmnt0NAdIDP
   W92+dXTiiqNVWmv4eC0yi7iRreKen5fv7Jfuwz0kI8Ub1/CHOjAxFd3uP
   A==;
X-CSE-ConnectionGUID: QEVWoPKlTe+z2qKWXrHJiA==
X-CSE-MsgGUID: lWjj/oqFTVSXNYulPBNChw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5362005"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5362005"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:09:55 -0800
X-CSE-ConnectionGUID: Om7uDjjiSguhQoHnE9/lSQ==
X-CSE-MsgGUID: JK72uit+SDiB6kSYK0FGGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14897092"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:09:48 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 17:09:47 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 17:09:47 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.66) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 17:09:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bUijBUkWzYsz8MzQpBd1hh1ZRStzbyvJrgpDYhAYcty5l3VFRwDDSZAvrX+kMDyX9mbkNS8KGt8tyiFa09+yLdkaJ+S6bzPhP6Byq5+pY/aD+VTOBkTBsw018UJ3FxlVl7krbUlfJxZaiZM+awCjGj4Sk4AMvEme41SrY2clvphETCDJkFOQlAVyoPNYAojLJ0hlZYoghf10s4tr/dheoFzcL/epHLE7ZFrW+owgtZpETArBMkcCVqDYH6+blkzY6ONmPKU6ReLF12OWq0w3dtEJJMWBX4/kFJMaVvVIbK42xP9yqOQrcfy+acwE2+xqVbO616i44EQzvzGP0nxhTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9NVZ1BobqGd9DvMCMyizanhQ7D9hn79RNc62qNV1/o0=;
 b=ZKP8nqfS1tefs0o7plIVcM85B83PkckmpWwBEq5Rd3KCVxRSoQVGd2dHsB3oKJO1vUfQDZFdr265iCtIxJI6izxjb76WYhyAvNGbroQJbtdzEmTQ8mb+UVwNPTmxcC5jvp+2fZ8xPkHKpGfTAZiOUet+L0O0B/nd3sMcX+7JPw6GoGKtkPFCwJTErkwfa6TDsyEtow02kV8BNFMpm53XEgVRDskQVDP7ptVIKvMYAXR5WXnpGb4TrW+sBu0jFK93TooGLFyAaKZUyj4TCIL1sVmLZsCkvEKIdFQFKU8TjU97DQbl9bhnnOa2DV6kKTchEstqNViBamjnTNHH54V6Kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB362586.namprd11.prod.outlook.com (2603:10b6:8:4c4::14)
 by SA2PR11MB4826.namprd11.prod.outlook.com (2603:10b6:806:11c::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 01:09:44 +0000
Received: from DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a]) by DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 01:09:44 +0000
Date: Mon, 7 Dec 2026 09:09:34 +0800
From: Philip Li <philip.li@intel.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: kernel test robot <lkp@intel.com>, Radu Sabau <radu.sabau@analog.com>,
	<oe-kbuild-all@lists.linux.dev>, <linux-kernel@vger.kernel.org>, "David
 Lechner" <dlechner@baylibre.com>
Subject: Re: drivers/iio/adc/ad4691.c:757:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <axYHTndmqODltEOy@rli9-mobl>
References: <20261203111302.ktkJAvh1-lkp@intel.com>
 <20261207005135.7a51654e@jic23-hlaptop>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207005135.7a51654e@jic23-hlaptop>
X-ClientProxiedBy: SG2P153CA0008.APCP153.PROD.OUTLOOK.COM (2603:1096::18) To
 DS6PR11MB362586.namprd11.prod.outlook.com (2603:10b6:8:4c4::14)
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
X-MS-TrafficTypeDiagnostic: DS6PR11MB362586:EE_|SA2PR11MB4826:EE_
X-MS-Office365-Filtering-Correlation-Id: 8bd0d3ec-678f-4d89-6e78-08df53fec714
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: vkVoBrChaTgxq1UbKLuAuoqMzAuKxBnrLfPil9z+gxdwu+C4TNf0tcHBJhZQa4NXNRGJ/XE5II8wIDaocCrjbdoiNKSwg2mzCXRg+2Q645KfV4lz7bu2fIe0OVWcwNPjsohjZ5B8E+/rZp44lK7JAH5jIj4JrSUvG0k35ylkmPPawp0EGTAZZXwgpjeFRSDJ773m+O79Y6Pcu02ZqXu06nPRmua3YLNYHMsYIs1uCTPmJ779XUe6l/TljT8GNlKk7NHgzAfAUNNlz442F+6NptBbG7z00yL4RIwOXky8Nzntvb6Ua+QvqgSjBLCB2Nl0vJ6Ry3ov1chzu9SvuLhg6ceMcwvG3KZJYT6q4mhVPgjPi7Xt5DMwhYPW+3DXCuGZHsH6bnA+THQd0GYLiVRb5VGtEu/oIRau4yy8K01h9UY4S1VaqX+kt4aFhuL40VNODrZpMwV5L5NzUOMLUedBlibJGOp4/35Lg5+4BemIMzL5V9TM/UHBDR+1wGh3N9uuf1lLxkprKh/onMg7WmEKYd0zu/GDbkbOx1dNemwcwaJVJQTP3gqlIid+ozbNYC1lPPXwb8gF5XFx9qWLro2ulHMp5fMfkTw9PLwpwOS40pywfthn/vuxreWFo4ORxFVr
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB362586.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WbzVJ2HjnfJmtHtZDu3EG4jkoLas8Oywm+ZlHR/rTqd5usSek/Tehu0fnzw6?=
 =?us-ascii?Q?1r/p0Q9Bd8HkGqmGYw3bKwzWtXxG2m/WvDx7jAtdhvWBYMMTa8HLvj2i4FhI?=
 =?us-ascii?Q?LZeUh0xNfT8y0MQ0RWh62XymAKald17TCCnL1kg3wBndDJeaSFcfVIdxWRUZ?=
 =?us-ascii?Q?FmkkNYD99VJTIdDRN2ISXFFPRswfnDk+RHebOL9sEOzJRNipq7o+ici2G7by?=
 =?us-ascii?Q?gbMGfoeeOZDJP9ZntibuwjBj55IKtbmHeBpDNkttGL9MKjBGZCCrNkOE+QA9?=
 =?us-ascii?Q?qj26J75ZPzkHoOUIWO038JePk1nAs809a/WiXgU9wKkl7ctg0qcqYN8jY7Y0?=
 =?us-ascii?Q?Za5mBYB3Hqot7R5QwWVRW1VxK9QJSIksakwkLin7L9KdPQBTBuG/VC1dZ08u?=
 =?us-ascii?Q?iVNb3C5f9VRFTO4kQ8ht8yjG23Ixau4eFwYMPTuGgaAgKEzIzaNIf847y4mH?=
 =?us-ascii?Q?RpQvSOTrOYNekBtDw1zrES0IZsVwNZ15dzuj/mOYgStAF8K70WfRaVitc2lk?=
 =?us-ascii?Q?lugOsegErxXqN8LDCIVxNZbpa89g0bxyo+qLdTV4Hp2+cN7u1pj7NhQkkxms?=
 =?us-ascii?Q?v/JEwqqWT6V8igbhoJjMIrRZbK3Dtfwy+9lboQl6PHn/EfmCL+H2er2z7lUK?=
 =?us-ascii?Q?orInh4dPgV8k+gFe8aB67m+FzVoa5ppEkzufvQkVBXXGyC6fSKj9S8/0YRF3?=
 =?us-ascii?Q?zzGzBebg87oDNKyFirVhT7/FVMBxoIrgSzI3BtaANddSrdV1vOn8yujSNhAv?=
 =?us-ascii?Q?yT2sI+++WTM1u2RCbV01qRbtWhkDi3iiv5ewz03Pz2z66Lo53hXj7YnBVU3G?=
 =?us-ascii?Q?kK6X++0/IEFtO9ajviehSE5U852itXWJBuWiO9tnlO+neq3yWDL/rMl8NueC?=
 =?us-ascii?Q?3qYLeNL1/xJNNZTLsno8YzpGOJgJtrn5VoKcu2KYnzGu/LAa+9TZZVkjRuE/?=
 =?us-ascii?Q?fjOMrivuIvvnyinRorhkfNuJvYRviLDnlBjViFc/8usjVYv6X0dJqV3uvKRz?=
 =?us-ascii?Q?2LflFAJviL77yXmi7V1kcYEvJbkFj2n+iOiZLiASntpvSeHnrx7/I7wlCyOM?=
 =?us-ascii?Q?miKMWBcQ+8POmPYOxcSulz23HOdB0GCS4fhtR2ZRqEOBPolYUig0eZIsjFt6?=
 =?us-ascii?Q?z1r0cYHiZoyr28wjwnBpVrkzfn+n3Qa7s/zxtnGszJeImaLk9NAdNd+p1oGe?=
 =?us-ascii?Q?stsrF+Qt9HDj4zfk4e+PiAITUffpUJWV60KtCra+14LjVTWKmDedp1IuEYsf?=
 =?us-ascii?Q?3iG+iZEpilJf1mprXCRDv15AiyDLZ5vsqftJqP/sqPN58I+rOGkoypqiph1U?=
 =?us-ascii?Q?ylGmdZ21KgtamQal39lBo08mz9wTZcrZsEQip8TFVnQhqB2NPkLQWVIJPFho?=
 =?us-ascii?Q?dV1MEgfqoQdeCQZcgXQygu5f6aOuKcu5PRjSy+yFL+fE/WWZPpSPQ8eI10ET?=
 =?us-ascii?Q?ZltV2U8lh0HxOhsZe9fdhgaOO049Ejf6iZkaV9SGBgoZKPTphIkvNcrcK1FL?=
 =?us-ascii?Q?WjqpmDWFkJyAx0G9ANb0X0t5f7RYbjhByyFI6HVvD8bjIWtrGUaohNY3axVu?=
 =?us-ascii?Q?070H+NlpQc3/aoFVfvbDhJM6hcpMQE7cYp4Sob/eyS/qeabUbCNGgIqJAQ1G?=
 =?us-ascii?Q?Oac7JY9LqhnkxSAlg3YMKbsW+GqF5q8VBjnorNlgx3gQ+n173LJ/U6kY6Cp0?=
 =?us-ascii?Q?XoYD+Wiy0f6pb/CcB1tLi9yaqb6qOwoAaSAVWoCakY7ZmWEnKBJ2oyh4+hT1?=
 =?us-ascii?Q?oR8mqpvQhA=3D=3D?=
X-Exchange-RoutingPolicyChecked: Fv+4X81PbMvFt25eibM9TH17zvjIS2BBFz6Ls/ftdIhHNapP4ZqEKmaQWMplYh0m5iAZmANj90sdH9wf2UBYNOXdmdR5G8M39vSIhtMewTmNHlB4O9QtsqjhhrupEaLzBakseig5oYsWoR9+Gfdx5JhKK1MbSuQZlkirp9cdZoM9XUQs7sC0qhPhlWsOu+cM8N9swoUuicgxYpCHo9iWki2/XiJ4y9OekSQAdUEfi0nxnJul38cmISmTo9HIHneTVNtKuakUzJ8DzVcNL1ReLw9CJITegWHcbs/AAseQKxzRnPU/eCat/qrEvtLh3Unq7RH94Up3E66hVEVXRfqpnA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8bd0d3ec-678f-4d89-6e78-08df53fec714
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB362586.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 01:09:43.9592
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /lWIGj28qn8aMoGdzfEoXtWxQagMy0X/Znb+T+mZKOmbs8IF1TjjvjRRUQE8nNQPO8LkmYHb+Gg4HA3Uv/25fw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4826
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 12:51:35AM +0000, Jonathan Cameron wrote:
> On Thu, 03 Dec 2026 11:21:17 +0100
> kernel test robot <lkp@intel.com> wrote:
> 
> > tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> > head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> > commit: 40850443aa1239f71fc65b870a0f0ecd54e42c9d iio: adc: ad4691: add initial driver for AD4691 family
> > date:   6 months ago
> > config: x86_64-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203111302.ktkJAvh1-lkp@intel.com/config)
> > compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
> > sparse: v0.6.5-rc1-94-g0d159c10
> > reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203111302.ktkJAvh1-lkp@intel.com/reproduce)
> > 
> > If you fix the issue in a separate patch/commit (i.e. not just a new version of
> > the same patch/commit), kindly add following tags
> > | Fixes: 40850443aa12 ("iio: adc: ad4691: add initial driver for AD4691 family")
> > | Reported-by: kernel test robot <lkp@intel.com>
> > | Closes: https://lore.kernel.org/oe-kbuild-all/20261203111302.ktkJAvh1-lkp@intel.com/
> > 
> > sparse warnings: (new ones prefixed by >>)
> > >> drivers/iio/adc/ad4691.c:757:9: sparse: sparse: Initializer entry defined twice  
> >    drivers/iio/adc/ad4691.c:758:9: sparse:   also defined here
> > 
> > vim +757 drivers/iio/adc/ad4691.c
> > 
> >    752	
> >    753	static const struct of_device_id ad4691_of_match[] = {
> >    754		{ .compatible = "adi,ad4691", .data = &ad4691_chip_info },
> >    755		{ .compatible = "adi,ad4692", .data = &ad4692_chip_info },
> >    756		{ .compatible = "adi,ad4693", .data = &ad4693_chip_info },
> >  > 757		{ .compatible = "adi,ad4694", .data = &ad4694_chip_info },  
> >    758		{ }
> 
> I've stared at this for a while and have no idea what sparse is on about...

Sorry for the false positive and waste your time, this looks like a sparse issue
and under fix [1]. And I had updated the bot to avoid sending out such reports.

[1] https://lore.kernel.org/oe-kbuild-all/f9fbbbb9-feed-4932-a725-7e63a5c0a53a@acm.org/

> 
> >    759	};
> >    760	MODULE_DEVICE_TABLE(of, ad4691_of_match);
> >    761	
> > 
> 
> 
