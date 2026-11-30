Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796077256;
	b=mFQHtbDZcGnehmJcmkhLF5q7vkU7CwDiYPSBjXhpX26uSG8EvPp4EPoK8tp1byiIZ6OB
	 aYPgkm/uZfJhnfuO1W++OEz5AQx6Tv+HxF7/y+e404HcLELVovZe2a1+4HLdrZi7t/FGF
	 NnuuxhSr2Xefb+ifiWJYnEeqLk71UAhC60Cwy958RjX8XF67C69JMTuvvfPuVtaoi0jC6
	 K2B8q1JDfuOaT5x85mBTjzsBwNUhIyPoBornFfLlAzKGrTF+Y5FJ0+Pto+WM21bgoaurk
	 Vak/Z68jICL/u4facYL9w1R9JHyVHS0Ngy90QJij/eYd1sb9O9aC0qzPSQhi6mfJdrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077256;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:Subject:Thread-Topic:Thread-Index:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=Rbx78DiwLd3MjAPb7H00DA+tP4g5VulqyLcIjQst8qw=;
	b=gzpJpjBnOQyu+c4aUEoh1cYL9hjpGlaNTLDPnth/mzYRG0QDo0cEChNW4yGsMisbqMNC
	 hnUKCiHyhgtOwPATtarqm7BuI0G8chNasQ4fY70h75f5iOuMMFS68WSHZmSsgUQQw9Kck
	 Zv5ywY1NJjrT2z1EydrQqMc0COrMozhlsF/MqRy6kSpJWlsUQOOf47lx8I3IUo4mBIxxM
	 CL4HURvgUpei/3xtHsrlIK1wjCQKqt7iQSzwsAzAL2VpVrj6pjSQQsIyundK3LNcvcAJD
	 fLsdVNCUzVw+H47h5JcCFJauk0ywlV7SAQh6Z9k46sjHEc726nRm+7MBYHZS7Dgt/eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="P2JU/bBg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66CA606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66CA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P2JU/bBg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796077256; x=1827613256;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-id:content-transfer-encoding:mime-version;
  bh=Rbx78DiwLd3MjAPb7H00DA+tP4g5VulqyLcIjQst8qw=;
  b=P2JU/bBgesRqu/saZgsM/H/5VAKUQHWL4Zw+RrItIgpBduO2Y99/x/7y
   4N0LvmfM87mN4UxrcdaD9jx6xWmJeVs2DRxzfaVl1vI5JKr+LCghKyIBo
   xrFYFLxZfyD9qxbsz+kQuHZXQgyIZlrA52ZeDzpk9krBdx9CI36Kz8RL/
   0PXVJWWMC0rLNwBc0gtWoan1+J1FoMcIYryGkBlVNO8H9p19bvbxdPrnN
   gS39/kWOt6LCx0ulMf2B2FXJTXSADwmDHQMrQ8Qj1oIRTaE05Ku7AhoE+
   DkZgSpUlYUBE5zfiN7psMUc7MCyyqmJvs/Xtbjsoc25u1A6HPR2X+t2DS
   A==;
X-CSE-ConnectionGUID: xVdy65/5TsW0fK7R2/5zvA==
X-CSE-MsgGUID: AMGIov9oRJaY4FB6XhYpQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4976136"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4976136"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:20:56 -0800
X-CSE-ConnectionGUID: jWpykwSSSfioUknaKDbSZw==
X-CSE-MsgGUID: KY2LdGA+RmG1moXydcyrcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4538175"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:20:55 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:20:54 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:20:54 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.52) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:20:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gdKW2f6FMdPnd8IRuwEL7nWjktoIumI57Vp0ZhXMQD0gIy3wRua+0YFPvbxS82kgWkYCxgYbTmAjxJb/CZuR1Wsy0DqoP4uIhCKM3uxiez+cp+tx6htd1DKHUkmGrMG7tYm/FKrXy18c+NpNLzFpksDVxCDFd9LFDCDATnHS66GzKEZygh5pjITmJq9ApjOri/e4VD5F3E8TPEIC+VZqYJxffdWiJ7zdhqTuKMF09JFjlWLjxUqYWQGwRda+9wz3ygePLeXnq5nvbh/zt0r7OZK74ZhfrZaPQO/Fn9/1WERnwYJrPTSy+EEDxTRn8YS1cjZag+ipFiWXKJC+q7nH5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rbx78DiwLd3MjAPb7H00DA+tP4g5VulqyLcIjQst8qw=;
 b=ZFeuk9CwY46WkOqBqAnna6XIJxO6X2mT8NX//DGyT3cKQ356RfvEVwYmcZ4Wor488ftnBXBH+l1ZFiklEduwbvBHa5YvoK6osaJu56d3UlrauHsTKefNCaXkaChISePf6PrQs918PSvTyNxYfgXSHKJehOqyOeiGt92lj0JX1v2BeIeu6SB2A36HcvGzwCmIotjD0yR5kAThI6BYbqUuRJHatq0wux6TrZ20KQ/qdu/IzMJweEAWcy/BE9D+82U01A0lQg6PwwEqyeAsvduVErxU1ELmorln80yOfpaSdFrfrVO8RdFTlvuKqzO+YI2fuJXvhjKvpO2Yt6/Ami8vGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by PH9PR11MB666862.namprd11.prod.outlook.com
 (2603:10b6:510:3e3::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 22:20:51 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:20:51 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "Gao, Chao" <chao.gao@intel.com>, "Hansen, Dave" <dave.hansen@intel.com>,
	"Xu, Yilun" <yilun.xu@intel.com>, "bp@alien8.de" <bp@alien8.de>,
	"kas@kernel.org" <kas@kernel.org>, "hpa@zytor.com" <hpa@zytor.com>,
	"mingo@redhat.com" <mingo@redhat.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "x86@kernel.org" <x86@kernel.org>,
	"tglx@kernel.org" <tglx@kernel.org>, "Zhao, Yan Y" <yan.y.zhao@intel.com>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>
Subject: Re: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Thread-Topic: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Thread-Index: AQHdfUC1liYyVVDmvkqcHEdWEarycbdALN2AgAbvYwCAABpdAIAAAP0A
Date: Mon, 30 Nov 2026 22:20:51 +0000
Message-ID: <f370c72ca6b6d70d7cc8d6ca2ee02bc45e282757.camel@intel.com>
References: <20261126005417.976523-1-rick.p.edgecombe@intel.com>
	 <5e0136bc-43c9-4f7d-8689-b58515a55992@suse.com>
	 <4f12ddd9-3a63-4028-af36-002a5c80d757@intel.com>
	 <b7206c40-f81c-4c2d-9f61-4eaedb1cb375@suse.com>
In-Reply-To: <b7206c40-f81c-4c2d-9f61-4eaedb1cb375@suse.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|PH9PR11MB666862:EE_
x-ms-office365-filtering-correlation-id: e7b7fa19-bfa4-498c-20a1-08df4f30316a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|921020|38070700021|56012099006|10067099003|18002099003|22082099003|11063799006|4143699003;
x-microsoft-antispam-message-info: z9H5aKdrmayHR4tso3OCFfURLDr7FY1Fs1GTHbEYy3XU08dKIptBJ69lJ4/ra2vJDSYDyw5MnpTgZrl1HeHdzCpbXLER6Y78vUIP8ATK57kuPHtvWg1Fah5llYdsN+tvhhr7BVaGISl6sufajtyFIRFbMscgS8AOUF+dukdBmYkYE6IJUevfoL5bSesPmyRUuhvHXW3hr092t4K+gKo0xTEJPAcCvWALqIxp4lgOv6t8Kror1LmIyFAvm061xnVAvPsjYNQAE6lyg4JPxHowf+4vbnEE7lhxV5444/DhsgIqOI9HQ3Ck/6vjK6eDVnft6kV5zXwKFdygk+8Z3nRFZp/0yBfirJ2I5fXLF8cp50+SSoZGl+zDHRyLcXF9LKYprbI7ibig7m9iv0r8/pkwSz2r9KfDtLXxTuXvgous+HKdHNR95HNlP69k+/lBpf9c05LwNutyJL1wzzgW90wddfcxZx64rVZfkKiKtyLfW7J/OUTDPCBK9BE8+wNipdk6hzI8MaV9xFlj8mjulX2kWrBB4tgGwgfCAtXqyDzvi3gyB0LniUO3gCPoxhhBSB9EKfiLAqm48ld4iXoGOM27VujiArTZ9xHxNy1ydo25xjag9Ww/mvGyDGsyBN4zhjOU1vKl17uqAVzDxWqdd8SiR5d7N3B+5Ie7/QLoAcYSvrG9xrAK1iZphvt1ZJ0eHp9QzH9LLlGBoOOOW8g/VGZUkQ3oPgxGWiVRwACQ4UKIQGU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(921020)(38070700021)(56012099006)(10067099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TUwvWC9VM0FWRXlkS1Y1YzVicU5zQ1JUL3VsZlJDNnBrVjlCSEJNYTc2ZlZS?=
 =?utf-8?B?ZFZBOUI1OFZra3I3a25lR0ZjNzhXTTI5eTNXTDFyNjNPckxhMFVRQzMvM1pJ?=
 =?utf-8?B?UTNXQTAvbWhnQkVtRmRIK3pzRnFDYW02VjNYNk9OTmJSaU5VaXFOSThSUlJ0?=
 =?utf-8?B?L0l4OEt5ZjRLMnovc2cwUmtGVVErU2VuYWVOVmNtUUNIb1pHU1FBeWh4RFli?=
 =?utf-8?B?b25DOUdmUml5cVFXV01HU1BOT2tMMUx4ci9wbldDZ0VSTU5ITC9iU2dhTHZS?=
 =?utf-8?B?cmMxMWEzK1BQVEJ5Z216aktwYmlzeXhGVXd0QkEzb1RvNGJ1Nk5zMEY5WjlD?=
 =?utf-8?B?SFd3YTJ5aU9xbUtPdFZOS2pWYTBCNzc0UXlSVXNPZUVhKzZXbE5FUkVNR0RQ?=
 =?utf-8?B?Ny9pbk85SlA5NUJwZlZyRXJhRlZUOURaMnR1QTNUYnhrZFJBRzhDa0FPM2h4?=
 =?utf-8?B?K0Jlc0RWMmpaYi9tK0Z3Z1hjYWs5MlJHekczWitWRTBqa0UrZ3piZU1vdTNR?=
 =?utf-8?B?cFlOejR4T0FXeGlTRExxaW1WQkRIM2hBRVRlSWJrazBFeGgzLzY0eVFZMHdq?=
 =?utf-8?B?SUc4a2tTOW5XZVg0ZmxjWi9COVRTR2F4MFZqMVQzM0tFLzdOUUNZVGEzSWlX?=
 =?utf-8?B?UHN3RFJ1MmY1ZmVUZWt2ZzdFZmtsVU51cWtBKzdTUFFnSmdVVk9KUlNXaExL?=
 =?utf-8?B?cG5uOXY4TW5ZbHdrZVVtWkxtN2gwSU10VysydlJFVFRyNjJLaFdRbUFqRXZn?=
 =?utf-8?B?R1grUGgwc0wzQVBYQWZJYkRqNXJRa2xuUkU5ZGRiSG1kZGVEVjZRUmNjaU96?=
 =?utf-8?B?T1BaeXE4QjZGUGh2N3d0MjYzMzg3dU9vU0haZzhFenh0VlJoaGN2bkM4cmNY?=
 =?utf-8?B?Y0NlWFU4U2hhZDhCR0JMNXl6VTFPeWpxbld1REpaU1V1a1Z4RHhQUDhob0FN?=
 =?utf-8?B?U1Qvb1IxTmdFRm05QVY1MWNxd2F4UWRIVGxSZXJqSkVlZEVQbjJlTUNWZzFU?=
 =?utf-8?B?bWh4dFlwMTh1K0FTalh1UDdORE5ROTBZRkJ0VEc4STM0M0J5eStGbTNRenJD?=
 =?utf-8?B?Ymk5LzF4TTlUczN5MWt0ZUR4QmNuYlFjQlhpd1BDRUpRam1pN2sreGNPZWZ2?=
 =?utf-8?B?cDVlOTQ4OXk2T3F0WlJFQWhMVmxyQmprN0xsenVRalBHazhFRkZyU2l1RzhV?=
 =?utf-8?B?N1haYTFCU3F1MEVGLzRnUE1NYk5TTlhUQ1BHYzhpbkdBTWoraHNZZnBKcEUw?=
 =?utf-8?B?RVhSd0VBTVZISWJrS2VZbGVRblNDZWhMcFY4cVkrTHRXTUxrVUVqN2dMdnZT?=
 =?utf-8?B?NDVjQXFGVG1iTGRVOE1BaDlIYSswKzhQdlptcWVuYzZsWFMzT2JUU0RQRURR?=
 =?utf-8?B?aEduL3NiR2loMmRBM2JtSCtVZmoxV2REUmgxb3pWZkJjS0I1S0VOeDNsRjhR?=
 =?utf-8?B?dDU5TXBzclpZM0NXSWR4TnI3b0t3Mll3eWhBWFdEMlE1QnZBTWJzMUh6bitB?=
 =?utf-8?B?TmhkRE5FZDB1MldYOGFqVDVYc2w0azQrbTRkcGRCWm55NWd6RmhNNlNHNUZa?=
 =?utf-8?B?a2k2TFNLSW0wWEEwSnQwK0hYSDZnR2xkMlJ4cTZ6c21TUkpZVWxiL2JmQmdz?=
 =?utf-8?B?Y0RtMTZXeFFDVEU2aUg1WXZ0bEVqMVRIa0c3aDUraEZyVWgvVjZDSjJydzJH?=
 =?utf-8?B?SGRnVHdZbGk5N3lVRmRhQjRaS0grZXFvR3ZRRjhlYm85VjcwRy9VTDRMRVRH?=
 =?utf-8?B?a09jS1hocStqVE5WcEJIaFdQWlVvUEFpcmZyd0RIWXhwK3lVekVnTm1rbjhm?=
 =?utf-8?B?N2R2aTE1VGVCL0w0cDRnNitnUFBqRVkwaDhTY3JGMVNRZ0VNNkFaV2xHOHpK?=
 =?utf-8?B?V08ySXZDVkcxTWxCNzdjYjdBK1E5elcveUt2NDZXOXNTRTIyOTZaVEJ5eGFV?=
 =?utf-8?B?NlcwTklieHNySnVPQzlTMytEdEcrZ0c3Snp2eFFDNm1lRVRCRFRsSXlzdy9w?=
 =?utf-8?B?U1pPNE4vK0lkSCtJeVpSQ1VRL0RsdHRiQWFjZGgzYWc4N0daWmQwaDJTMVJ5?=
 =?utf-8?B?NHBpcFdaV3hnUk80RlR4cjRFZzEwTmhUMDRpRUhPS0M2anh1VHU2SGY5QW5o?=
 =?utf-8?B?MGZKZnF0ekkvcUcyT3F3eVdCWWlSRkZCVFgvUXRZQisyWUo0VFo3cVF2NEpx?=
 =?utf-8?B?NmxjYzRDUFdTWmZUWVZzVm1DTnlUTVM2QlhGUUd5bTJIbzh5eWNSZ3VvR2RF?=
 =?utf-8?B?UXFNZGhVRkliUkNJWXV6UHNISGN4STM4bE5pNjZvcEkyZlJwYlJIenA2bDhr?=
 =?utf-8?B?SGhqQmJwUlpoVDlXVndVNm5CYjduV1crS3hDWjhOQzlvTklRNHhDbFlnbTZn?=
 =?utf-8?Q?ZiGd39DADyeDijR0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <05FE47926B0C694998C254F9CF128AC8@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: nXjhvgcLj6jkKgIvHUUUMLBJ8WIQNq7LzZlLOsd3s6W+HP5eken8kWGaB8oON3tEYpgAtQjt8nQeeM7r+elMzpCe0WPmbbggPxHE2FMUX2vZA/tmHZU8pO8VjY3tvvKw+bQCOETjM3ZziMBceMcyl3HIC0roDjbSaYAfvpIhPDUC/g7zi6Kib8m7VAh0FlEerSzmL77I5WBFSnh8hX+UYQg/9aaQOIPigXtJFgDRc7vPvZHJxJndQp9/Vbj6PQfwUHHpgpSZkA16/6ZlsMjE85JzIcduKS+gXugMoZfxn70xQ6eLQXpg7ao4UffsgRKvjJ75/DeAh43ThOrTHHUQOA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7b7fa19-bfa4-498c-20a1-08df4f30316a
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 22:20:51.5535
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4YbQ8A1r3glD1kZtDg56aSvhvdI+F6DHYzE+7E+AjwwdaQhrKUlPL46zS4SSVVT2EF+D7etuNAMow1EtvoLm+O2W+B655EOj/yP7O5qG5DY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR11MB666862
X-OriginatorOrg: intel.com

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDAwOjE3ICswMjAwLCBOaWtvbGF5IEJvcmlzb3Ygd3JvdGU6
DQo+IA0KPiBPbiAzMC4xMS4yNiDQsy4gMjI6NDIg0YcuLCBEYXZlIEhhbnNlbiB3cm90ZToNCj4g
PiANCj4gPiBBcHByb3hpbWF0ZWx5IGFsbCBvZiB0aGVzZSBURFggcGF0Y2ggc2VyaWVzIGFyZSB0
b28gYmlnLiBUaGV5J3JlIHRvbyBiaWcNCj4gPiB0byByZXZpZXcgZWZmZWN0aXZlbHkgYW5kIHRv
byBiaWcgdG8gbWVyZ2UgcXVpY2tseS4gRFBBTVQgc3VwcG9ydCBtYWtlcw0KPiA+IHRoZW0gZXZl
biBiaWdnZXIuIFNvLCBpZiB3ZSBoYXZlIHRoZSBvcHBvcnR1bml0eSB0byBzcGxpdCBhIHNlcmll
cyBpbnRvDQo+ID4gdHdvIHBpZWNlczogb25lIGlnbm9yaW5nIERQQU1ULCBhbmQgYSBsYXRlciBv
bmUgbm90IGlnbm9yaW5nIGl0LCBJJ20gYWxsDQo+ID4gZm9yIGl0Lg0KPiANCj4gDQo+IFN1cmUs
IGhvd2V2ZXIsIHJpZ2h0IG5vdyB0aGVyZSBpcyBEUEFNVCBjb2RlIHdoaWNoIHNlZW1zIHRvIGFk
ZCBub2lzZSB0byANCj4gdGhlIGV4aXN0aW5nIHNlcmllcy4gSSdtIG5vdyBpbiB0aGUgcHJvY2Vz
cyBvZiBsb29raW5nIGF0IHRoZSBURFggDQo+IGNvbm5lY3Qgc3R1ZmYgYW5kIGluIGl0IHRoZXJl
IGFyZSBwYXRjaGVzIHdoaWNoIHNwZWNpZmljYWxseSBkZWFsIHdpdGggDQo+IERQQU1ULiBJZiBp
dCdzIGdvaW5nIHRvIGJlIG9wdGlvbmFsIGZvciB0aGUgdGltZSBiZWluZyB0aGVuIHdoeSBib3Ro
ZXIgDQo+IGhhdmluZyB0aGUgY29kZSB0aGVyZSBhcyB3ZWxsID8gU3BlY2lmaWNhbGx5IEknbSBy
ZWZlcnJpbmcgdG8gOg0KPiANCj4gY29jby90ZHgtaG9zdDogRW5hYmxlIHRydXN0ZWQgRE1BIG9u
IElPTU1VcyBvbiBkZXZpY2UgY29ubmVjdA0KDQpUaGUgcG9pbnQgaXMgdG8gcmVtb3ZlIHRoYXQg
c3R1ZmYgZm9yIHRoZSBpbml0aWFsIHNldHMuIFNvIHRoYXQgc2hvdWxkIGJlDQpyZW1vdmVkLg0K
