Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795899503;
	b=SkL2fba4Yek8HUGLgShDW+lsmvGhDKGjhiD/AD7rKCjjUEZCOMy4dnBwJc6QuF4tWiuY
	 E8qgNy5BsKFfWKs9UP7fi43G0vTNrBtEroLs1t5o7FVasdthOeNlwYuWDUMRn2+tHhv2Z
	 TOhDKtPK34mzepeH1/OyYdWlpLqnek3KWN1SsleFSyngw7sU5kOWCxJP54FkAht0nCY2v
	 gtsaBiUQ9yNzdFuElNJ85/qxvHcUh8Lkk6IqX1QXX65lgoJnbCuszVgqumpraZErt86wM
	 MweG/oIJrP1QRsIFOdoE+DKLJIJuDSSYl6DUCicsyBYVmInvAt5EeRq2UsqGbPY5AHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899503;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=gxjgwNq6mAyRCfnv6NgKiEHo+n4SMe06/QblfLSlZvE=;
	b=W2plcv6pspVylKlw9XNRcqZGwowWEUkdlCGmKwHFAY0tcgssc6TYeZgeL3DJafvB3joF
	 S6m85DP6tn3mcUoSm+g9LmFrq5wH+Ekx3Q7C0OqDrKCbU67LBwPk45yUPT2Si/3Ytnmcz
	 b2nQh6nqHrt0lhP1BddDmt9BmH3MmQA7aK627/ATkLhfPNlXepIOyCpnOndP87d20dJZk
	 Qbj23NSH8FMBZSYSQ5Dd9ZLQl6WkY3QCMIowC95s7DwKJ1pThvZ/pFXkhpidIFZ7DvNfG
	 TqRiTlLVSyZc5cev9CW/+z0KLLNovmGq0nWktRdH2yLAiiUaF2zPqCFZ9rFmi2UgblA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XezBp5ls;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7826F606A31C;
	Sat, 28 Nov 2026 20:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7826F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XezBp5ls
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795899502; x=1827435502;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Kois7+TSigXsVRtFQNqi03fHsoiKzNWHhVjufVs7MG4=;
  b=XezBp5lsLCT43VZ8NDbVzHW8TbeT3X8Ar7Ht/35FVlJy582PSHhgoOIW
   iwrK/cCIkvNaX9Vm8X446/DJA1CRsCVHnMXf23Jyl1DLXKoj+mHlaNynq
   xYVGLAP02xju53kK1RYFA/NYefUr3pn9RMGcvXkYHcgFuTjF31l7ZF11c
   eY00aPYzaoCtMcuqz6undty62qGDXXXrrBNHRwnGTjvXThiuMutZQZnpB
   ZE9vsSGd8YcCJpSmlq/+pOKdahiOsRVceklJVRjk1IlPSDu4Zx4rkYCGM
   AbOU9mOFzM0YF+v3e+1QSCUHDEOydm5ZLjFRrIU1zTg7GNRDEpwaBHG9H
   g==;
X-CSE-ConnectionGUID: bRMCjA7DTWWYj9Q3f2j67w==
X-CSE-MsgGUID: Ptt0kOGSS96O6aP1KJ1l5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4649283"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4649283"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 12:58:22 -0800
X-CSE-ConnectionGUID: ePhrbtTlQFSOJPX2uN0Lbg==
X-CSE-MsgGUID: obx2IePQR+qx0fmDLqdBCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="12402089"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 12:58:22 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 12:58:21 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sat, 28 Nov 2026 12:58:21 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.7) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 12:58:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BMvfL2Pta5tOXCDBxDiozFyLWbzgosm+exciz8PBI4TMyhzk9mnMmsl5OC4lfloZ+Y1Sw7Rej3YWQo6LXoHoDbSrWR+/umLtKcSZ0yQqStYL2T6RZSd4XZYPvs7SgRYf4AxiEvxYIwMgc269TxYJLwVQfP1xbiYqVMP/NaUsbSGVs2n4q1VuUOCRyJS8NiqhC0vfTP+/t3Oi09QqyO6MmtrTp3XLJCJnECjZncSa0g8lZWKVUJQw9PY4tAV5/mQgFDLWV9iXVIvu01Auo22qeZbi78p++FDZgq1AFIgW4t+mLKGYhf/j9BBaZalYt2GZIOVbqUrGxo+jQ3pua2yWXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gxjgwNq6mAyRCfnv6NgKiEHo+n4SMe06/QblfLSlZvE=;
 b=FAzxJ90+Dtf01jH3jAlT546yvkv4syFmt+esFzWRP2D7fWSHbYY3NAiUEeDbF8p6Cssn+2gL7QscEBTlxT5VOFG5+8yfXB5WcAQ3uQSd41+DLskGbIvyple7LFDiZHjeL+Lz+6TeJtc2xJ+7KtJwIygcOrIhBxzfEqfcgmGbR0V4iUQ3vo/cGCKsr/fzv711Xnc+Vt2wTK8vLaD6rW50MdE3NeO7GLdXLVRCj5oiyNIhATnVSEcRFsnh+/GayBba/qxA617rFa2GEq4eoSBA05m1d19WmaPkU4Q8OyI34w4XzxDhA4vUORlAIxFbIJq/fdKTlcs6A0e0kM4485L1eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by SJ0PR11MB5815.namprd11.prod.outlook.com (2603:10b6:a03:426::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 20:58:17 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%2]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 20:58:17 +0000
Message-ID: <3775ba94-72a0-482d-a8b5-d281364d9c98@intel.com>
Date: Sat, 28 Nov 2026 22:58:10 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 2/3] igc: prepare TSO and checksum offloads before TX
 timestamps
To: Eric Dumazet <edumazet@kernel.org>, Paul Moses <p@1g4.org>
CC: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
	<intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<aleksandr.loktionov@intel.com>, <chwee.lin.choong@intel.com>,
	<faizal.abdul.rahim@linux.intel.com>, <horms@kernel.org>,
	<vinicius.gomes@intel.com>, <sasha.neftin@intel.com>,
	<matthew.vick@intel.com>, <aduyck@mirantis.com>
References: <20261026091549.605810-1-p@1g4.org>
 <20261026091549.605810-2-p@1g4.org>
 <CAL4WiioPvWBTb7uq2ny=AApqoDst6fFr6pVYDjw+LfP9UB9q2Q@mail.gmail.com>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <CAL4WiioPvWBTb7uq2ny=AApqoDst6fFr6pVYDjw+LfP9UB9q2Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0015.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::11) To MN2PR11MB4645.namprd11.prod.outlook.com
 (2603:10b6:208:269::20)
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
X-MS-TrafficTypeDiagnostic: MN2PR11MB4645:EE_|SJ0PR11MB5815:EE_
X-MS-Office365-Filtering-Correlation-Id: 2fdd19aa-1853-4dbb-9d9b-08df4d9253bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|10067099003|56012099006|11063799006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: HunSfx5cezkji8V54hW9wvAX3JqUZ8qC1UhikGY+PWxqRnOdXKYcpgaU9NM+y8C9bGL1XDTs0e/ANnsmmgy5Feq9b7/huEYhDVNyiHWlzfWc5udaZEmeGxaPApptY5MyqhQWSxGexqCRB2VWR+BiwLxvAzBSDpWPuCAU/oBtAMYwQXVlUA+NjsFfNL+4EXXrRlY4Ll0pRWwD0bqSOtlSSSQhhmVop+uh+g+tyboZ1amrffutK1nx5g4cjLGh/a+MLizuSTCxntnFRHkjPWtdM/G8VyKkoXP5FW4scQRqS714jf8d/I86+PCjyV3Pa3G95lHTTs1AGKfnnFHfLtIOUKAesdDGKQL5bck+6yJw4GyRVY9b24wryeM/TziHmyJjeKIhng9m+Hyg4aMkIv80ud4vFMJYH+cVl3EDn67m7N62Ek6mbQtvaCAWsFcwnkrXnBHSCRXpGxYM2JTnzHJWEK3SPQpgoRgdBULrHfA9OsqhR4uOWcMq5hbsgGCIKhc9zO9CyM72Xmr/aXdaEJGB/+SIwrtGvQsoiAsZM6n7ohOicw5scDwl+uAOi+I6LfqFtWHrKDY6G5wIbmhfYDnmbiZ4+p18uJ3tSAgMViBYtZpBkgwHZK9y0QUEmZJKIfPdtLElMRaLtN0xahrRxA1bUnnNsAqSCLLwIfHanzBSGLc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR11MB4645.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eDRUNXYwWHVRK3pYTE9aZWtWSGlHYUNCNUpTcEJvS3dxRlNWV3MrTUprN1Y1?=
 =?utf-8?B?QnNlWDVEaWVDaVR4U1lmT25ILzQvcXBjNW9EUDB6ZUxMcHRBZ2JZV0FLQmZD?=
 =?utf-8?B?UTlMUzBXd2VUb3pYME5qT2FYdEp6ZjlFb0Fxb1ovcm13MVlaRGN3TWFXNVJM?=
 =?utf-8?B?K1hWZ0ZvMWZYMElpUEozUkV6dkdjTm90Tk9KZUdKYWNCb0YzN0M0aUJ5ZUw0?=
 =?utf-8?B?eTc4UWgrdGJZN0ZUT01FdXhMdnNNWC9YV3dtZDNBRldHeTcxSms0SjlBdGVH?=
 =?utf-8?B?Qkg1bFlUdjFuN3FKYVRIVk53WFFMUG9Kd1NJWWNZWVdpTGpxcFp0dmZpVnZx?=
 =?utf-8?B?bzNNVkJnZUlodEYybm5oc1htTE1LSUZlMUk4bDZ4c3FRd3NtelJWQXFMaUdT?=
 =?utf-8?B?WTNFVWozZlpiMkg4MVA4dTdHMVVMRmduNm1nekwxN1R3K3ZvQkZtMlNnZ2g2?=
 =?utf-8?B?N2taYUc0aW9QZDZwS1RVOWJ2c2VHdDcrMEVKc1JwY01xcklEK284YnFsT3pS?=
 =?utf-8?B?cFQ4KzJGSkVGejgzck81NTlyVlVpR01jMi9Eb0h1dy9ZYk01azdVdCtOKzc2?=
 =?utf-8?B?dk9oSTErOExENWEvdUx4anZXUVhnaEprRnVwN3RkaE0wVEJINnBJaEZUOXh6?=
 =?utf-8?B?M05tNVdBOVRWcU14VGRsOHl2TGp6Y3R3aFZIUFBGdXArZDRmTTEycmJRNmtR?=
 =?utf-8?B?YzgyR1RGZmcrRHRhOUxMemdSYmozbmEwN3pIWGh5VXR6TkVFM2ZxOXZWQlRl?=
 =?utf-8?B?aXFXM3gza1FpMWpiTEdVaVZWMWJTeUxhSE5RNVJFTENCY1ErYWoyV1hnOEZy?=
 =?utf-8?B?d0g4WHNJOEFsTXJlVllISEJGZTNUeG1SZGVIT1hhdWxjWXZVSTkyNlFPVWtS?=
 =?utf-8?B?UTNxNmZsQ3lvczQrYVNtVG82ZUpUT2lrN3laVGJGblplRmkwekFEaHhDT1Jm?=
 =?utf-8?B?Q1E0TkxPREoyNk1kMDVPVDNEdWdSbktuZkxwdDIrVmcyTkN5SlI2TXZPN3BZ?=
 =?utf-8?B?Y2ZiRVJsRE5peVVMdSttVjQ4TXhaZ21adXpodVh2NjR5cTVFTjNvYXFwaFl3?=
 =?utf-8?B?eEhJcTVSTjBoaTB0bW1tTWJOQ3NsS1FEOWxETmd3M2NYdFJkVGp3OGhqYms5?=
 =?utf-8?B?TEUrdFlZR0tiRnFWSVNoaXBhbldDejJZNEtaU201b0pLUDIxWklVM1NKU2Zu?=
 =?utf-8?B?ZWxiZjUzRDV6dmcyZWN0Wm9zQnhQZW5YcU1MS0pzSzZXY0h2ZjFwVWkxU1N2?=
 =?utf-8?B?V0E2ZjQ4dCtreGtqM3djWGpsT2FiRElubkJLb1kwbHR6WXN0UVVYTE15WXQx?=
 =?utf-8?B?WGhsOU1Ic3A0eHh3OWFjM25RbUdSR0F2VXFERGZScXdZMGZvMXpWZ3k0NkZJ?=
 =?utf-8?B?RzdYb2g2RG9mM3Yxd09oYUt5dXdOeWxiRFBzckhMSms3Y2JtNGRJVURQbzF6?=
 =?utf-8?B?QXpJYTA2QnRNRFRxeGVYUHR6YVB5NUxQMEIwWTAvT0Juc0RpQjdmU2tsU0wx?=
 =?utf-8?B?OURsSUQvRUhhL2pnOUpiMFZncURaRURUeEc4aWRFeGYrcFFDcWtIai9rUDNX?=
 =?utf-8?B?d0RLczhoTUNoMlBlUUNBaytnSnBoN0Qwc1A1K01ZeTF1RERZM0J4QWh4WmM4?=
 =?utf-8?B?cGN6NlFualFkdFNXN1ZRVEZEZTExRE15ZnQxRWhtbUhFVDhYemM3a3BEb2l4?=
 =?utf-8?B?akIwU2FmL3Vld3lnNzRaL1dsUE1xZC9UZE1Ib2w2V3F6SFZla0hJWFZCQnlH?=
 =?utf-8?B?dlB3WTk5VkE2NTdIcmtzT3BzVGxKWFppT25sVFV3OTNxL3NIQ1JENGRYUVQ1?=
 =?utf-8?B?YkR3bFlQajRDeEFtSGlYcmI0TDAyN3Ruc0k2UExiNEZSTVIzRU50eXlGOUc1?=
 =?utf-8?B?T0laMnR4YmVGVjlva3hJMmR6L3QvWndKaFp1ZW5PWFJDZWRkbkVlNUY3S2tD?=
 =?utf-8?B?WTVzd29PdU51SUJvMmVvN3lsaHl6ME1jNlhianZDWEVYQ0x6RGxxTzMvTnZZ?=
 =?utf-8?B?K2IxZHZ3VmozOURQM2xtZDBnZ3g4Nk5BMFZ4L0pRTk5PZzZtb3lLclZMR2d0?=
 =?utf-8?B?RllEVWJCMzZBa0c2dzVWL0l0Zm5nYUNUNjNBdEc5NE96NEkzZmQyZ21aVTA2?=
 =?utf-8?B?UXpNODZsdVkxaGhpbENiUXlTczgrTnZQdEtyR2MwYU42RmFPR2xicDYvV2s4?=
 =?utf-8?B?WFIxcVRsSVJLUThiYy9KWWd2WkloUW5BRGNRSUVJT2VFdHJheHdsZnBoMGs4?=
 =?utf-8?B?ZTk5dGdKSGpmUERzcjhXQXFiaXk3dTA5c2wydGtNWVZLZ0VIWG91N215VmhE?=
 =?utf-8?B?ZlJpTlBHR3RSanNQeDVWYVFRNkhMcmNIemF4MUhoYlFxTGVWZTJxUT09?=
X-Exchange-RoutingPolicyChecked: CS9vMkyaV2nhn2mOCOJKFY5mgFhRaFdzEZLZrNJhOE8HwvZ5Q+6yc6jqz8Mu/hKpV/1taQ7OnaXv886KaPQdXFHLk5am+mqtk1XrOBLhmuJSHwRuDTU587s9eo8F3YjDjD6H5LrksFezdmasm6o/OtgimPNZaSy87PqvXSr+2YAQiy0m7gei4gTEbonWz0dVHhfCHX4KWTfUDrdsro8Jvk2P203NJWeFpp2YjFQ2j/Oq5G90cj2LKYsn6HC1XBS4NTh/iXhiwKACEneAippr3yquIAe+DLrA1y5X+EEL7bCcKQ8yMPlk/kZ6FqopcYfrudQruaRepIy3kmyfgpElkg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fdd19aa-1853-4dbb-9d9b-08df4d9253bc
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 20:58:17.6847
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xqY3Wi3fctTQBl3P+pbqza1TtuiD5QDkvZxP+Yr5NHiQUqQadNT2isQakWrrosNcsoOEkO61Mh1plzfZ0AzBbToCmEfLwUgYERdYd1PGIGo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5815
X-OriginatorOrg: intel.com



On 27/10/2026 8:42, Eric Dumazet wrote:
> Le lun. 26 oct. 2026 à 10:16, Paul Moses <p@1g4.org> a écrit :
>>
>> igc_request_tx_tstamp() takes an extra skb reference before transmit
>> preparation. For GSO packets, igc_tso() calls skb_cow_head(), which can
>> reach pskb_expand_head() with a shared skb when the header is cloned.
>> Commit c7d8bc3dd511 ("net: skbuff: don't BUG() on bad arguments to
>> pskb_expand_head()") replaced the BUG_ON() with -EINVAL, causing TSO
>> preparation to fail and the packet to be dropped.
>>
>> For non-GSO packets with CHECKSUM_PARTIAL, igc_tx_csum() falls back to
>> skb_checksum_help() for unsupported checksum offsets. This can also
>> reach pskb_expand_head() through skb_ensure_writable(). igc_tx_csum()
>> ignores the error, allowing transmission to continue without completing
>> the checksum.
>>
>> Move TSO and checksum preparation before TX timestamp reservation so
>> the extra skb reference cannot interfere with either operation.
>>
>> Fixes: 2c344ae24501 ("igc: Add support for TX timestamping")
>> Fixes: f38b782dccab ("igc: Add support for TSO")
>> Signed-off-by: Paul Moses <p@1g4.org>
>> ---
> 
> Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
