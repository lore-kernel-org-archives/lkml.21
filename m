Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796249072;
	b=tF5iW8TZxwfUY7nxtx5qiAoo0Nd2f7E2e2uWhWLOrkP9326MxeVUqQdhgNeEzAVaZfsa
	 NdY3K0cn00ybn61z24QxMot7YUl5vT5gkhtZuyMWCDomMOblkkheG9ODrW89p5Ve+yYu9
	 nuhFKHbivpHjlxtCfHYqOz/U/7BSrx1/8LJX7RqcFL5sKzdnEO8Z2Chjebd/BXZR9dhcQ
	 dxkw5C7p/yZ04ya1xwEn57IyLZVYrffhFgQgwd+iLTrjlxm/ckQPfG+KTUcuIuglox/Bn
	 7PSOTZW+4LL85/hgv42ygJepLOkWO+w8MZQKHoFBH4vXbBT68CB+OmvdDxJgA04AdSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249072;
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
	bh=+QQFIfQeiBuCOK5q+0xTT0NEIFvuU5zHFgBL0EHOdQ8=;
	b=ZwNZT42qV366ttJjd4a2g3KFprrEeX721hx5ZMSxAVV67PnVBGhIg0u5BHM7MMLk5Tw2
	 eo9plBVnoaCRu39uCbJcPsSibxLnu62tnOTm9q3brndCUbgqvaeCeVY7lOrl/BnmU8K0Z
	 5Jxp6UPGOxRPfGhVkUV6yjezX3xcSq+9C9of6WcHaVLsrRRBx8mjy3o0eqXyrzjoxvVBd
	 st5sAZMzoE70+WB+dhqbz8WvKye5FeeZf8e1GStR1qNjZ6vasZE8a+uktBantHF3wPZYP
	 bVXDRUlXRKhmbKlBlOSz5smTF1tOle0kTE23O0fAI94EQQzZO01juMEDtTcflraI/4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fHAchlNI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78627606A32C;
	Wed,  2 Dec 2026 22:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78627606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fHAchlNI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796249071; x=1827785071;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=+QQFIfQeiBuCOK5q+0xTT0NEIFvuU5zHFgBL0EHOdQ8=;
  b=fHAchlNIKsuMaIcD4zPofhlNtwhrSmQ5gI9KnyOYizCvDyRNg4lU0Bw3
   tJQ5LnHp17qwsZNBUx5pdgppCikuyuAF9aeuaGe1muYbHDvNjTVG3CLA8
   tpFum17i0hyil1vYRlDdzQmSad5A7l/TyXn5fYpo7Ke2S24fb/OxqI3Sg
   fMOgbau9nEniYRcoY2xbfG/lNj+rm8b2ZIGqO5xyJ2i8CrRtOfwsXB0pP
   3eIRll0idThVSR/WRPKDr1vWSnUlNDzUO+qgro/e3r/5fkdaylzYZpXc8
   G7DjNT+4HBxXeQIOyS/7gWc3wlv8Ho9p7UoZTB+Hg46aCENTsKvrpXxPK
   Q==;
X-CSE-ConnectionGUID: f6rEYXTmS0KXSaHdf2zgQQ==
X-CSE-MsgGUID: 8AE1NXl7SwSewQvynThmxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5193890"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5193890"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 14:04:30 -0800
X-CSE-ConnectionGUID: IVZGMerHRkmTxNsbx2nOQA==
X-CSE-MsgGUID: SbG+CCyCRUeah2Y0cmbSLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15285648"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 14:04:31 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:04:30 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 14:04:30 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.55) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:04:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QYliVtr7IzPrNzBQHSKq//xGaJe0XdNPBUGwHNomU/hyTM3lxYXvi9WxhBSIwREbv3JVgjXkKVFqc1rfaToUzRaMi6dq6QqDFJfK8JhDAF+Z5vCeBjfwNfXDw1sf3Ckvxs3IQzNhlAl7rogsXQS9yD6f8RalDlnPZLe3u+8d4YBYQJqz56uXwalQLpkCbkoYhpyKFnQvu32XW8rHW8Wk22dfubCD/WXR/PeSpd9oTLxqkbIRFqjXAUdGoCJWEflJUNU57I54/e7/QSybpV0uuheX9aBvFhOcq1P8ZC1xpL/vuAYiRAovJm3EzmEXXmU/SIm8j4Jaws4mLuvRSzoNhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+QQFIfQeiBuCOK5q+0xTT0NEIFvuU5zHFgBL0EHOdQ8=;
 b=YIltKV1eVb1M8R0Bd7gX9u4s7bTkCasjWv3HlzmsYnIH4r37UeDnHUpN4CWe59yuN22OvnhCU5raeEUvwdplBU7sJIqDq31VXkh1asTD0KhqyV8cihpbQI3MLSjNI790ldSSNnWG0RYiQSzi/uzHaI1xNDUaGJTsvrEs7zahSI3Pq6lclSZPM0BV8Ho7g20nRUg0DiM4+MBrdvW65w4yOwKRj8FgJJ4bOhyiYcQ2FxgyjjP95wzL1e6YW4ESIYPQnCQ2t5AgG18SEUsFNISMXKhLeq/SacZXME+gTlWY4QqlIw7eLIgSpfYZWaDQVV4xugfuQlDHe9FroJeiy5py5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by LV3PR11MB8579.namprd11.prod.outlook.com (2603:10b6:408:1b6::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:04:27 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:04:27 +0000
Message-ID: <fd377830-d5e5-4f2d-b555-946877426b3b@intel.com>
Date: Thu, 3 Dec 2026 00:04:20 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 2/2] igc: Flush pending Tx descriptors before
 returning NETDEV_TX_BUSY
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, Benoit DE RANCOURT
	<b2rancourt@gmail.com>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, "Gomes, Vinicius" <vinicius.gomes@intel.com>, "Sasha
 Neftin" <sasha.neftin@intel.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
References: <20261004152840.61222-1-b2rancourt@gmail.com>
 <20261004152840.61222-3-b2rancourt@gmail.com>
 <IA3PR11MB89869C7A76B0187265292A44E5962@IA3PR11MB8986.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <IA3PR11MB89869C7A76B0187265292A44E5962@IA3PR11MB8986.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0016.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::18) To MN2PR11MB4645.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MN2PR11MB4645:EE_|LV3PR11MB8579:EE_
X-MS-Office365-Filtering-Correlation-Id: edb0a73f-9d28-43f1-4c45-08df50c03bb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|261021135927099003|261022105027099003|10067099003|56012099006|11063799006|261009223027099003|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: hG6X5VBsnSUOjC0UKu1zrj27fnAyAQUXbEzFL18NhrYcteVCdodA9N2NyvoRs6wrUIZiKy/xiA31tUIuxLb5sNqMRHPqNTDDstbUIp4JRKXItBTqLXn/RfFtDJo0zrJZ0z+Ly1pIx8MqS/L86hPyt9UFPpIK7qOlnv49dqUCZxa83qMSp67AAqers7jVZyZ9oJTfY6hzk0Zb1ibNSDXDaMShFxnVy5qWhJSHLNZ9g2pamGAHRbuSAEitAi8YCRxzYpfHmeUlNs4rgKwUpINd955WiyEQnyZAxiWBblPZRJf2SSLyHl5u/uTPcGbmCCNwY5ygKJwMRvtWjuGNUSNJRLOMEL2tIevzgfR1SoeENPE8Fm2Y0Hw7/vuskiht6txZXugC0AHUJdbHlxN5/H+3UA0M1MBGPDylQ3Vm5gFinRS2fP6W8WCHLVFlD3c9zD2kyQjSFwkPObpBsuqYOSyyXxP2IoWD2ohpIZ4067582IBmlASut/DJSryb3UQBvGberA1UEFxxuoCONrOq9kae6ia4K0q6PltbYSlBHvPoFI4e2SX3hxCKEU05/h1sSVXSdPmGhVZMKZBQIpacoeMylyTBezaQ98n5SyW7d7LQKwMQ7u3vEjtD0+VufD/gXL2/aosxPbrC7NK0xtdWCUKXYFtXM6T1wJi6TONxIAvrmDE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR11MB4645.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(261021135927099003)(261022105027099003)(10067099003)(56012099006)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dkVGT1RHQXJhODU3Z0NtNjNKOWtBbmFtSkNzVHpDV21UaHkwcmlvQnZNcnhz?=
 =?utf-8?B?Y2M5N0VablIzZkVkVklrVXpoN043OFZYU2xITDUveDJYTlZuZHUzM0NPZm80?=
 =?utf-8?B?eEs0YjgxcE50by9TcFpvRFZxK1I0QVZWd2lhTHZEQ0pkZk5OeGVZRC9OZkVh?=
 =?utf-8?B?TzlXUkFGZXJhS3Z3WmMvdHFOMVJGeXlKR21vSGJJUWtuVkViczBLQjE1ZFp0?=
 =?utf-8?B?N0xDeU42M1B6NjRkajlJWm9FeGR5M2h3ZXlCN2hSemNnWU5Xci81RlV4UzRS?=
 =?utf-8?B?YjhKRE82V3VlZW4wOVhEMkdBUWtDNmRWTTJLSFJjTTFITFdpMHZCWDJBUXQz?=
 =?utf-8?B?ZW1hTjNUSUNmN0hCYnFvcEhXVlhBNDhhTHhoMjF0WVVyQjlwWTNWS2k1ajNx?=
 =?utf-8?B?eHdWR0xUbGRPbEc0ZXJYRzZVelgyUjBubE03NnlJREg2TTNPcXBqS1UvRnd2?=
 =?utf-8?B?MjlJZ2hFNjJMNkdPK2VCVmhIdTlRQXBrNkZVenFRQU9OZ29XTTdDOWxHZEpt?=
 =?utf-8?B?M3ZwaVlEZ1FRaklhZGczMld3UDFYNnFKTVBlUUlRaWUya1NtWHZvWXA5aHdn?=
 =?utf-8?B?b0ZSSnRrdjVyaWxuekMzNHU5c2QyODBMUTUvdXIyOHpMbXdBVjRXY1VKdk1K?=
 =?utf-8?B?YWNMdE5oRS8wby95bmJRRDJ0ZmVENm5nTHVvV2c4NnIxQklLSy95bkpmRnVH?=
 =?utf-8?B?bk5XZVY3ZUcxMlJ4NWp1MWFMY01wZGlZR1FHb1V0VDM4SWhZSVpWbXp5V1J5?=
 =?utf-8?B?SmxvNnFJUis1WGFnWDI3NlFPNVR3d215SUJlYVJyVHFHc1BpVjc2RFBSMS9i?=
 =?utf-8?B?TGVmNTRVUEFRNVpxRjV3UFZSdHQ3MUxRQnBFbzFjSHAvMUpIM3FXOFBvc0Mz?=
 =?utf-8?B?amZrNURScktQb09zS2Vpc0hQWnVqUnhkYlhWLzEreFUxSFo2Y3pSZUpTS0xh?=
 =?utf-8?B?Tyt3OHhNbEJoUmZrem04UXRnRWMwOHF2WHo4aEI5N1ZEdmhxcHUwRmV4NmdR?=
 =?utf-8?B?NTlLYlJuSnB6azQveSthT3o2bnpERUVENStqbjRiNVViVHlpa1FFVUJNMUpE?=
 =?utf-8?B?bTF1ZmF3K1JGVEpreVh4djQrRm5EZlFKdVVVT1ZBL1VrWVdscDFab2srQkR6?=
 =?utf-8?B?eU1paldwSWtMUzBVVVp0MHVlTTZZNkczbDNCYmlVQWhOcVlUT21lQjR1bWc0?=
 =?utf-8?B?TUxOSE9tWG0yeHd2cCt3OVJ2SVBheUZEazh0SjQrRUxtRVRaZ0JuODhRckhT?=
 =?utf-8?B?RzdIdUhxWlJlYXMrb0g1WnFMbDZwQkhRU3FncmgzVGNFNG01blRLNVlQeHVk?=
 =?utf-8?B?Q0ttbUttZzZQSGxCaHE4WENiVnlQWWZGelFOV3BEVjR1SUlYeUhSc1VpRVZr?=
 =?utf-8?B?OHROdEpzTDNmNWdsVDJlbW9FT2dCekxFVG5nUlI3aUhCU3ROTlQ1aENsL3Fr?=
 =?utf-8?B?b3lTRmhOTUNjck5aSE1tUVpYQit4cXBBa0svUW01dDAxcXlOVGt3ZjZ4MitN?=
 =?utf-8?B?MmdRWXZSUXdiWjY4eFpzNjFaZjJ4UEk3R0Zla0Q1SXEzTFBucEJIaSthVXRX?=
 =?utf-8?B?TUtaZEFGY21oUk5ORUVaWlRPRzMxcVYwRTlQQ1dMWktYVmpBRGp1M1I3ZXk3?=
 =?utf-8?B?Z2RlQzU5MVB1UkpEdnhQdERGOUdTWG9HSEx6SFoxYXE5Q2lpTkZmS1Y4K3lJ?=
 =?utf-8?B?bXZTQTJod2lRMG0vemY4RDlxdkFXMERzK0ZlKzNLdmFBbkJnTVRreVpQZ3FD?=
 =?utf-8?B?akRuc2NYMkR4dlhZbXNGcmZFQTltd2ZYaHRFQWNJdDIzZXUvYlFKZkFvK3Rx?=
 =?utf-8?B?bFdtUzR3YkR2ZERlbXJIVnRsM3VtN2FMSnA4V3lsM2R6RzkwRmNpamVhTjFa?=
 =?utf-8?B?TU0xR2FpdFp4cEROT3d0MG5aQldZM0Q4QldlM3NuUWczWElLQlhXaitFNS9i?=
 =?utf-8?B?UFBMTG9JKzN0MkI1NzlqRVFIVFBvMEVyVEdjRVhHVUZXZll0TEZWYStxR0RF?=
 =?utf-8?B?OGtGMnJ3WmdMQzhpcGJWdzNsVll1TjhyMU9jaWk2U1AxMHR2M3lUNWtuZHlM?=
 =?utf-8?B?Tm13UTBiRDJBWGFDWkF4MFd3T3I3MGpsZmxMMTVGb3YxV3JyTVFuOWtQdzls?=
 =?utf-8?B?OTVuVVhEL0U2c05yRzBFbS9SclpkRnhQUFU3WXI5MnRoaThYZ0cxVlhaT21I?=
 =?utf-8?B?QWRIT1k3YXVSYXZkZ2RaOGhLQU5mTkRyTkpWUGJ1bnJIRGxlOGJWNXM3MnBT?=
 =?utf-8?B?S3VoT09lc1JqRUs4MmJSS2t5bjJKYzVxOGpUUEUxYmFvL0VFRmtkYU5qSUVz?=
 =?utf-8?B?UXhBSkE4bXc1L1o2NWRiZDM2ODh5dDgweDhQazMwUTRqVHJVYTlEZz09?=
X-Exchange-RoutingPolicyChecked: KTLlk28TB4QkOk5yM/H4paZBVjXr7vudyixKS/wzENaGeHpNCP//CfzLCUS+XTR71w1caqC9/vAtVRQgO5zb8rAF4HI8HWoTZvAFE/Brr2xg8B8jWINXQak9Gz5r75bzpG5zM12s020SdI4u+Y736SZOLQdXzcK4BZHxJd8e2NG+0oGxae4+5yjcsnnP1NiKoMl06MoQuAFjpUArUZYb4uSIJtrpAvd+kElchwzzkHWQq0n9JNz132pC997Ibq7GsHUDVhtAy4jdnmNZMHA+Z1li63WUqLL6YoNFeRwffpcZt8UO12tQUZeml3vTcT4ho6MGqCJ3RqNzGKqDcmFvKw==
X-MS-Exchange-CrossTenant-Network-Message-Id: edb0a73f-9d28-43f1-4c45-08df50c03bb1
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:04:27.7130
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LWIrWjBBGd9muLkMcTvadyP1fAbTmgyK5DIqk6Orqb1jA99EeJ4o5DtyNRKVLuYz43i/z1Xdea0plVVGY/3nhLK8M4lu1VDdxtQuTowBP7Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8579
X-OriginatorOrg: intel.com



On 05/10/2026 13:22, Loktionov, Aleksandr wrote:
> 
> 
>> -----Original Message-----
>> From: Benoit DE RANCOURT <b2rancourt@gmail.com>
>> Sent: Sunday, October 4, 2026 5:29 PM
>> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel,
>> Przemyslaw <przemyslaw.kitszel@intel.com>; intel-wired-
>> lan@lists.osuosl.org
>> Cc: netdev@vger.kernel.org; Andrew Lunn <andrew+netdev@lunn.ch>; David
>> S. Miller <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>;
>> Jakub Kicinski <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>;
>> Gomes, Vinicius <vinicius.gomes@intel.com>; Sasha Neftin
>> <sasha.neftin@intel.com>; linux-kernel@vger.kernel.org; Benoit DE
>> RANCOURT <b2rancourt@gmail.com>
>> Subject: [PATCH iwl-net 2/2] igc: Flush pending Tx descriptors before
>> returning NETDEV_TX_BUSY
>>
>> When the stack sends a burst with xmit_more set, igc_tx_map() defers
>> the tail register write until the last skb of the burst or until the
>> queue is stopped. If igc_xmit_frame_ring() then refuses an skb with
>> NETDEV_TX_BUSY, it returns without flushing any pending tail write.
>> Descriptors of packets already accepted in the burst can therefore
>> remain unexposed to the hardware.
>>
>> The queue is stopped at that point and igc_clean_tx_irq() only wakes
>> it once TX_WAKE_THRESHOLD descriptors are free. The hardware can only
>> complete what the tail exposes, so if the unsignalled descriptors keep
>> the free count below the threshold, the queue is never woken and the
>> Tx watchdog resets the adapter.
>>
>> On an I226-V running 7.2.8, in all 25 Tx timeout episodes of the test
>> described in the previous patch, the stalled queue had pending
>> descriptors after a NETDEV_TX_BUSY return: the probes inferred at
>> least 214 of the 256 ring descriptors beyond the last tail write. For
>> that queue, the register dump showed TDH = TDT = the next_to_clean
>> value recorded by the probe: the hardware had completed everything it
>> had been given. For example, with queue 2 stopped, next_to_clean = 190
>> and next_to_use = 167:
>>
>>    igc 0000:08:00.0 terra: NETDEV WATCHDOG: CPU: 1: transmit queue 2
>> timed out 5353 ms
>>    igc 0000:08:00.0 terra: TDH[0-3]        00000099 00000091 000000be
>> 000000f5
>>    igc 0000:08:00.0 terra: TDT[0-3]        00000099 00000091 000000be
>> 000000f5
>>
>> Write the tail before returning NETDEV_TX_BUSY. The refused skb is
>> left untouched; only descriptors of already accepted packets are
>> exposed to the hardware. Those packets have already been accounted to
>> BQL, so flushing their descriptors lets completion processing
>> progress; the refused skb is neither mapped nor accounted here.
>>
>> The previous patch makes this path rare again for common skbs, but it
>> remains reachable, for instance when the linear part or a fragment of
>> an skb exceeds IGC_MAX_DATA_PER_TXD.
>>
>> With this change alone (without the previous patch), three runs of the
>> same test on 7.2.8 still produced 10751 NETDEV_TX_BUSY returns, but no
>> Tx timeout, against 25 on the unpatched kernel.
>>
>> Fixes: 0507ef8a0372 ("igc: Add transmit and receive fastpath and
>> interrupt handlers")
>> Cc: stable@vger.kernel.org
>> Assisted-by: LLM bpftrace
>> Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
>> ---
>>   drivers/net/ethernet/intel/igc/igc_main.c | 6 +++++-
>>   1 file changed, 5 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c
>> b/drivers/net/ethernet/intel/igc/igc_main.c
>> index b94a08791102..16f2ca32f5f1 100644
>> --- a/drivers/net/ethernet/intel/igc/igc_main.c
>> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
>> @@ -1621,7 +1621,11 @@ static netdev_tx_t igc_xmit_frame_ring(struct
>> sk_buff *skb,
>>   						&skb_shinfo(skb)->frags[f]));
>>
>>   	if (igc_maybe_stop_tx(tx_ring, count + 5)) {
>> -		/* this is a hard error */
>> +		/* This is a hard error. Write the tail for packets
>> deferred
>> +		 * by xmit_more before returning busy, otherwise the
>> stopped
>> +		 * queue may never get enough completions to be woken.
>> +		 */
>> +		igc_flush_tx_descriptors(tx_ring);
>>   		return NETDEV_TX_BUSY;
>>   	}
>>
>> --
>> 2.55.0
> 
> 
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
