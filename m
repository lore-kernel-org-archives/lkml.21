Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798008211;
	b=EXx82dEw6SsMXOxVVb6D1U1LXxRtuYCJ9ss2pgoRnJSAU/2UUVZhjPWbkZPM/AH+p3XS
	 8XYl+IK2aDDIMocLdpGPhEsgb2m3mEv2s7uUKDDPgkPfHAycVXLhHTRI5DsJ92vxB+A6f
	 RHE+j3OQgvwctdp6t8hAj8vEfy7IxjBjGAZj7NOiUctY4nZZaVYunDLLCCN3giGKse+g8
	 3DB+lorXP16jpYIZAxyzMmI1in+FLYd6wFtFLgTHFCJ0oRezfiAZXSv43GwSRa9UVhKBX
	 6/JXpa2ehDjcelWe6bQCfJr4fNd0iyFWDp8NYoQf7zo71Ht3a/TinBAIJm8Vfk577mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008211;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=GjONSCZL5TnV318QKVzWD4cGFN0wT/bqQ5j3Oo3Umkw=;
	b=nspLSHG/i57kZMgP9DOPvXszXjBQJNOixSZ9sVhM/Yv5Eu+J+ZN3siKmUyFXIlKgESb+
	 RbX4GQ5mhLmUApV50YkwU1OjiiGOMbqhUm1RD3c5IyCKW0jn08jxpLKu4vhFpZW82Keyr
	 NVYYtFmXiNznGQQXKhUq5c8wLK4h9sr9eNbJrH91Kt1m4jPrYM4HNzOWfrNMKdxh1rIvP
	 Wz4jYGQdI9dPXmfQsoBw64c//vXGArhp2D8JPAWNs6cW1S+a43K0sqM7qdrS5E3W4RImz
	 wuUWHAOGM2K0nhyXqZzgdVDeYaPB/2NQm8UMjMk13pyJWtBVrIxkPv2PLoDF3HuTvaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bRsqLn2O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9013E606A31A;
	Wed, 23 Dec 2026 06:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9013E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bRsqLn2O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798008210; x=1829544210;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=GjONSCZL5TnV318QKVzWD4cGFN0wT/bqQ5j3Oo3Umkw=;
  b=bRsqLn2OGEdarbD3GeikGYiMHSrU1N12na+H64obYg2AId4NAmMVve94
   rIswaQwpfbjhs/QMq+QPjHzgy67SZGDhQQnnalot0Ms+b6ENWIqGi5D2H
   phMZMo4r4oSAjUDeq5JeQt/ZReRBFadbQChUkG2wxT8UykEtnlZxzwCw6
   FESnG0Qp/GeM7kvMkvQazZmED0WloJWy5GesgP6ypRQnqqbs+atgSZHV3
   FgUaTmfEwSvVQvGJhZ42/FlAutxPO1SRGsGb0o+e2iPbXE3lB0Yjy0PRT
   pzh3wEP/tEa2R+0GJZJwXGX/rdBMd3DRytf608I6QwI81zl7Py83X5lQz
   g==;
X-CSE-ConnectionGUID: dAmpJCmdS/S+L11m6hOjSQ==
X-CSE-MsgGUID: Xi0YoC0sQHae7xZ3Y8EJYw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6726026"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="6726026"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 22:43:30 -0800
X-CSE-ConnectionGUID: +c0XTO6/SuSAd9qqdoKqsw==
X-CSE-MsgGUID: y2QaTPUFR766RE3inkiCwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19769548"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 22:43:30 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 22:43:29 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 22:43:29 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.13) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 22:43:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NBBVaxm+Nmwq/r2WQG/H2REMTpV5UpMRVcWhsFK059/ocNKmdG///4uhZKfjnUHH1x+1chp4KNFgex3N2VtndkPBqJvH0ycl8gEfmG0A1TDXo6bwCuJKIHL74A3RpZhqZ/W1OWiMJfglkgbdtL79Cn1v6olyuZzKjxPIFZ6N1rPD0A26Stt4v2anmjZxiMeAx9RCyr4MQUHtw7vzH7SuzmTF/iUcxphW6eY9TWMl3UuF26KgN2Q8rFH+RI9t7H3V5c1sbRKkJS+bYkkQq/2ng1fN5s/ys42EE/8yC0w2eVxd/uFOBmTB+jP7PH5J6kfPg00oGI/vGKiTKBHfSYx8Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GjONSCZL5TnV318QKVzWD4cGFN0wT/bqQ5j3Oo3Umkw=;
 b=Bw6+izRRi/t+e3/W75QC/DDxVTgZXAZ3PHkb259HJGHzbDTffYs06ZiaUeInTqw8OMIJhuyGvUU9MwrZ/MaD7HgRIGImTYyARHYiCuEOwnL9eQozX271GIaF+no73mUwLVj46X2QCWj7MwTrJ5GEq175a2hpXZAyfRt0RGcT5dDTaUlvZe9k68cc/YNgv3dzxhBmzKTwSR4xqlrDA1F0nV0RLHJ0IsOF4nmO4SdlQekuj8Jfm1rKrjtXLXOUhqQQbJcgxxB7xwD8tlLyymh0wuemx+7YvH7+XUTC9y7KuGW7VnzpIw5JD3IVe2+n3uLttgTgMe3YPlUITVv40mejNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6982.namprd11.prod.outlook.com (2603:10b6:303:228::10)
 by IA4PR11MB9369.namprd11.prod.outlook.com (2603:10b6:208:565::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 06:43:20 +0000
Received: from MW4PR11MB6982.namprd11.prod.outlook.com
 ([fe80::b676:829:5412:4afd]) by MW4PR11MB6982.namprd11.prod.outlook.com
 ([fe80::b676:829:5412:4afd%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 06:43:20 +0000
From: "Guo, Wangyang" <wangyang.guo@intel.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>
CC: Michal Hocko <mhocko@suse.com>, Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, "Liam R
 . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, Tim Chen <tim.c.chen@linux.intel.com>, "Li,
 Tianyou" <tianyou.li@intel.com>, "Deng, Pan" <pan.deng@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH 0/2] mm/compaction: reduce zone cacheline contention
Thread-Topic: [PATCH 0/2] mm/compaction: reduce zone cacheline contention
Thread-Index: AQHdkb6sC6eU9DH2Jk+ZUdyrdNRZkbdqKqaAgAADaaA=
Date: Wed, 23 Dec 2026 06:43:20 +0000
Message-ID: <MW4PR11MB6982AF916955A09B61E6AEE69227A@MW4PR11MB6982.namprd11.prod.outlook.com>
References: <20261222023932.2685672-1-wangyang.guo@intel.com>
 <178a1655-d1e5-43f8-b887-bfd6a50051ad@kernel.org>
In-Reply-To: <178a1655-d1e5-43f8-b887-bfd6a50051ad@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6982:EE_|IA4PR11MB9369:EE_
x-ms-office365-filtering-correlation-id: bda59783-e340-464d-0add-08df60c008cf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|6133799003|10067099003|18002099003|22082099003|261021121427099003|261022075727099003|261009223027099003|4143699003|11063799006|56012099006|38070700021|261102123227099003;
x-microsoft-antispam-message-info: H9u2IJusAObZvht/eTqHEzLZank01/JVTCB6aH0yIMp8FFnHzwYeRgcWTCuQ1TJZINaRPAzaBzdMWURfN0E5zUhXKLtRc7JvAUrfl/rHVNCJndl1SfoA7TDGTGH2P/UcSSte9T+F3gf/ujumJpBtfZ0wEW4WHuaf5jM0aNrEAWfKs2Rhu3qDAqErLXBxaNOireTHUtu00C2hPEaAvGvlehhEmP8rQKjdywo2EE9JOxIlL3W1T5N0VtML8WrFhSbHSKihajdT2R8/YEJT+RXB0A5af71lHpHj1XSUSYACHcRPnz3DMGoRUjcgY9Hh+XuJX68bqN/bJSecTqtHjsBgIeV9VJttQaUomjConlXdwP1eVHQqCM/r1Xcxn3yaSUt8m1jH9VXgPHfnoTntwjrBTHNrxaeRSp13+h8HjawGZAONfdp72JnYMldlJLMuRSfVmjfKT6UxenTsm3zl6dzOstEKGzYd3L1aTGnhMctRHk3WIieeldtehfG+ppF2SW7PLyYMwdSNFZK0JE8h6mKfGTlGsV56FgOxKt9cgWNomikidgKTUt5ScR4/knwGBv8KaQnbxvY3DokCnknMyS5Cyw1mT5czenLKwiI1lEv9AlTLR/V60qZ2UZVTroeFaxPkH5yGlIKuTOOtDw5OoUptXyOHNlPb+rpPnoMk6ZVgnD0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR11MB6982.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(6133799003)(10067099003)(18002099003)(22082099003)(261021121427099003)(261022075727099003)(261009223027099003)(4143699003)(11063799006)(56012099006)(38070700021)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?9sRWYXOeFb29XCb84LPnXwDX4Jab4wSJwpHvCxiJyFlnihcbpRTF1TziK+sX?=
 =?us-ascii?Q?UAYpmO9u6SHesODrf/Uz/azhGjQv1EJUbOKQ4X5NMFGShwd9rZvKgUkGEki/?=
 =?us-ascii?Q?1jTDfZvg8LokwZTdhz6OXdMuJ29TzZo6qFCIdxscMVHct/BCa95LsjsME7Hr?=
 =?us-ascii?Q?Rj4c6gLGCm6XbiF+mtXMHLZ3IGMeDBbNKl13nFn4+MLolyQufTUOMghw767b?=
 =?us-ascii?Q?iTD8YxQx9wmCNagycOxOlXk3iiFxcGGoHIskIrSqd/f23bR/H9KggxRbAz7b?=
 =?us-ascii?Q?S2i3j41vsBrND0iwOgLtiZLvduxYKWxJFgPLWiJC/js7+deapzZ8gE743/zn?=
 =?us-ascii?Q?Dfh4sqnbSC2JzfJhsbFtIJHOX4TE9ozrNd8n+jPO1qe0FPg+lxdveb+iYUC5?=
 =?us-ascii?Q?N5hE8Cf75WCvHyphB7Z/fFrkUwfcPj8aR8U2VGWvgawKxNIhiAljEmhnH7zH?=
 =?us-ascii?Q?OaaOSuYPU7Rgjc6Gfq3AtCQpK3orV0iHZakEkSwBkk3awe+qB2Ebnw7CNF1i?=
 =?us-ascii?Q?xZ374/YrO/2eve5E9TVxRrvEWlyuq+fiK32XJAseA0zLyT4azYandzmR+UZb?=
 =?us-ascii?Q?FFS1sUCu76VuDt0nEQ2dLfnT4yKl1NjsjUjhCYWTIqwJ2+kv/cjZ3hkPAMvp?=
 =?us-ascii?Q?E5aWiMhLPn9ssPEu50bj3chQimhuH51WFsz71Umpxm2KXYpW4lexAk6eAkZU?=
 =?us-ascii?Q?1dA1PBtU9z4Vx4SmspmLBQGLiSlfAGywnY0QM4J/6+EQNaPNi6uuMoWEqvOA?=
 =?us-ascii?Q?HOKKzVadmYwxayu85z6QpewqWfz7D8RuB3lbfHmm2MhIBOnDKyhCDZh+Uxih?=
 =?us-ascii?Q?ECej2UOpjy5qySEIsoabKNmT8Gpl2LHC/KW1eRFcNYDmOsNl3BvILYOzjsLd?=
 =?us-ascii?Q?Onz1OfNAgJdJvoBzn3z5+K+4IwMzDro85gE1l5CvXEB64mv5vnDL/7qyIMBv?=
 =?us-ascii?Q?TQ60r41LOLCp61QJR8ALW3ycS2aml0VGbO2Ly7bhv/Xh7dyIsb7pi+HIMJEf?=
 =?us-ascii?Q?nEsNMT/Su9CNHSej7Oc8gB8kMw2es5o+nfkSaXidsR3Q4T+26TG7AsbTm5po?=
 =?us-ascii?Q?3tliu8D2aVLIMolEmmKPrmHI0omREnBmU2dFGt3c8VVWUTvs8vljE01bqhbh?=
 =?us-ascii?Q?Oo8sF0EnMwdEJpJXPEj3OJt2Mbo92dXsdoqPNLWqhM693MjSeGbtOka6iU8a?=
 =?us-ascii?Q?umINcrjm4tR2fKPOlKedm6eK3q4Eg3ZTRDmGsHKDyGagtqbaBYKD3xjuddwp?=
 =?us-ascii?Q?x3ggCAep4mBF4sCg5Kqn9ZFVRGz53og/Jik1RN7Yqwkj8XPFUL5iHMuD+Crw?=
 =?us-ascii?Q?NC8oZvs/vFXUwm4JCMbDNHJvFcb674dqRrjIbi1FsSulQKyi8zjHdLbp/fEA?=
 =?us-ascii?Q?AtZSbfIs0U1DLHMGNKX1CgDI22OZA9z4J3mky3Ru/CraUgWtivIe/PaATbiw?=
 =?us-ascii?Q?7pcBLaRTvx/CKBfwyJGsZdZrnudTn8Nr7jnNpDPL/AcnDvmIjReiJNwbZsif?=
 =?us-ascii?Q?4M7rWrtAAFAUiYUNH0ZvBVgiIdNwCG0ZBn5k71PrYLiTeY4qoDSapQ8DmcaS?=
 =?us-ascii?Q?T6Iz8LDjR8F/QJ1of7dwxCqKblSTKn/FXP18HGOKURV5DnSzLnSySTjz7WuL?=
 =?us-ascii?Q?7hPXMLONDpJTrYF9pWSJgxQaDEmR+3PhhvlHh40lWq3+zuie6OTQdLzd1Oio?=
 =?us-ascii?Q?X5BA8umynioJk966JINShECEh/GBCovxbXqhLkGlaWFaq69SgIW38mDPQujW?=
 =?us-ascii?Q?iS0VOeFOqg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gmi9NgR5+BUYc69MzaNv11HiI7En63XWj8qFsnM7oBgZP9y9o6sQ2c8xMRbO1pCNYW3i/lxRxlubcAjOXbqPFyUOPzKWb2wb3pVZQ7W5vsBayES5ad2i1JVpTK6V4o8cWriSbViPLLSeCOHX1vGSy85lUMD3H0BEQhRTnY6bSSA6SzfIcuoNzj+nxeXEDrBZNtpfbH1oqHlqneQoLKbJ7cKIetjHuz3UOqUN274gBKx8z41LS0OMxZM3HC6QIlZ2+6vwmnp2oZ6SwySS26rTXcAYQqjeqJXhVtOwt6/JmR90fe8hOx9GQyc9g+ZsNcH1g9c2mfL5HwhIh9Vyn+ISPA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6982.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bda59783-e340-464d-0add-08df60c008cf
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 06:43:20.7215
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0awPB703jp97abHplTPsIPG1pi078kpHgAIkvGUTkX8FTmvfUuA80D56UmgYU2adQ7xt6xL8VvOjz52AmYx/xg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9369
X-OriginatorOrg: intel.com

On Wed, 23 Dec 2026 14:31:17, David Hildenbrand (Arm) <david@kernel.org> wr=
ote:
> On 12/22/26 03:39, Wangyang Guo wrote:
>> Under concurrent direct compaction, isolate_migratepages() triggers heav=
y
>> cacheline contention on struct zone's compaction cacheline.  Threads
>> scanning runs of unsuitable pageblocks repeatedly write to
>> zone->compact_cached_migrate_pfn[], bouncing that cacheline across CPUs,
>> and also read read-mostly zone->contiguous from the same cacheline on
>> every pageblock.
> Hi,
>
> note that anything non-urgent will be ignored during the holiday season:
>
> https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

Hi David,

Got it, thanks for the heads-up.

Happy holidays!

BR
Wangyang
