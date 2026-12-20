Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=18.158.153.154
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797800645;
	b=s5/ss8bt9ANh++dWj1SaT3AOIkGp6UJUohHEbX9I5+0UMhcCY50KC8VXi6Fq5IFi39Wv
	 P3rYu9neH3GZvoB5pRjOkuFwOkTWAtNOdY+eVaprv8nFeG7DjCjv4e8Z49t7ObvFgCoy0
	 BTp5/+MZKc/N+Q+nai0EjzLq7OdWXIYNhTZNAC7pdkxuYBG3o5wc6wh9oZYnwPtgGMUcy
	 cazNdGx//7TQ9cSqecbgJYWjQmsKgCvutHaybEbTB3nDF12xOxRipV7gu/qSbtE+ICl6S
	 4xTC1ILhUFPq1N4qnEEVo6FsVI8WA9olX+8cdkepm8xC4L7rjnKC03jyEY6OwHZuBYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797800645;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=W5hVYkK0fHEv0Kmiyi79JdeqTyJzQGNzXSq0DSzMcVU=;
	b=AYwVsFqToTHc3B0VdiT8pPht/ueEFWUceHgl5F/pINdf4q1+THDDdIip2o5wYER+VV0+
	 lsPnjjS/euQc1Cxpde95VIrmqvDDz5uo8inLGJiu0WExIFXsn76NGSKXyYSZgDOd7NKSa
	 D6sFjyxMZ/oY8qXTKiROwKieaP3RcxQcv89IUKJl76HlDibUAtTPJ9k49q4PdRptKiFQz
	 XIve0JlaUkASiZawnr/Y64bnOKQt0iH+EA/wBV3gCBfC0OBT6yV47fNLc4odaOC4TpeEV
	 C5c9zj6pkm8d7JP0ygz2HhCRbtZjlwPgmPNC+QSxNElNgQvxP72uRD5ApdILCKjLT2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=qNyr5+uw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=18.158.153.154
Received: from fra-out-015.esa.eu-central-1.outbound.mail-perimeter.amazon.com (fra-out-015.esa.eu-central-1.outbound.mail-perimeter.amazon.com [18.158.153.154])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7616606A333;
	Sun, 20 Dec 2026 21:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7616606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=qNyr5+uw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797800644; x=1829336644;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=W5hVYkK0fHEv0Kmiyi79JdeqTyJzQGNzXSq0DSzMcVU=;
  b=qNyr5+uwbaxfsxyrttIti+isbBjKN5q67i09rJU1E/Tc49UbEStSAprY
   668/95aXyW0i/MZuMbKzg/9Z3Suu5+h28HqV35NcfppJPsMrHjtr/Lv8R
   z5r8El1297Mws+20k/5BVh3xfeiEAKa9h48WzZcxpscDA8DN5v3gAXfvh
   V05IHLb7/bYh1WNMloZIzW7tfaUtHx4yp7q/jTxn5iN8LGSyWX3dajYo3
   uzlFaFNXMDkexoTEsAU0pTyDZKtAF4A3tdus2b2ouvPSEcAijNlLz3xZT
   dEe5S10riFk3TjNmjqjvdysBfmRszKqLG4AlvxXQjiHTc5rpp5bEhsH9V
   w==;
X-CSE-ConnectionGUID: dtw9X9zdQkqhZQdj0wWoSg==
X-CSE-MsgGUID: PQ2JtrvRQI2m8feEBnyH4Q==
X-IronPort-AV: E=Sophos;i="6.29,117,1794873600"; 
   d="scan'208";a="24911444"
Received: from ip-10-6-3-216.eu-central-1.compute.internal (HELO smtpout.naws.eu-central-1.prod.farcaster.email.amazon.dev) ([10.6.3.216])
  by internal-fra-out-015.esa.eu-central-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:03:58 +0000
Received: from EX19MTAEUC001.ant.amazon.com [54.240.197.233:28086]
 by smtpin.naws.eu-central-1.prod.farcaster.email.amazon.dev [10.0.22.64:2525] with esmtp (Farcaster)
 id a5d8cf22-7cf0-41b4-b8cc-4194364d6c56; Sun, 20 Dec 2026 21:03:58 +0000 (UTC)
X-Farcaster-Flow-ID: a5d8cf22-7cf0-41b4-b8cc-4194364d6c56
Received: from EX19EXOEUC002.ant.amazon.com (10.252.51.145) by
 EX19MTAEUC001.ant.amazon.com (10.252.51.155) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 20 Dec 2026 21:03:58 +0000
Received: from BEUP281CU002.outbound.protection.outlook.com (10.252.50.44) by
 EX19EXOEUC002.ant.amazon.com (10.252.51.145) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Sun, 20 Dec 2026 21:03:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MAdyE7wspt3vb4dTdcXe/IZX6MBec5s6JYXNgUdcCyzVxf84DmHJ6oXk+Qs8NmH/WFe8aTglpIpnkYz/3VvX4K757yOJmgRRtXkVasiuEPG82R7JfFrr8Ky2RPWm47c8cpfcZUGXG/7zGSc8yv29KIbd2fSS8rMsPTmGaG3FfENF2hJM6v0/ZIrs7TiOt3czu9hXc3ARNbEQd5DwLygMbZ10UZ33AltLnfQ1SYkdOReVjcE5vj0i5qfjJEl+tDPPXLF9xdT1GAVLhxVpFMa379WvdVoyexYyRRD2nhVcud7cYomMR7dRNlyP2b6PPj332u7Lxx8bQaHknAFAC6YiWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W5hVYkK0fHEv0Kmiyi79JdeqTyJzQGNzXSq0DSzMcVU=;
 b=ypGMLIN6nq6HWqlz6QI83uIdJg68IhhHRslREuAFuTw2kQsLf6H9P3upeywYUX8G+eGwzIVSOlB1dgVRpSSIjR2DIY3RGJkb07ynWbC3lPMuuEzsaartDoKvtS7wO3cXjyfMCvem643UAtl+G9HYYjGinKQ2gbhcvZSVYGcJNuclNtu45Wy+VtDBufiEVMDh2g6XkYTuGXFuOUtE6dV6MGlbVwbLdWDYXH0hA/1egaMupTMchfPAuuQHkhRIhFHNwHnjddrQ3k07PXk9we64VcpD3/E90JBYKofNrCwGvXxWdqX2Q5Lgzpq6M/bDqyJAY4CQwZPIiDQtzht5AhiswA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.de; dmarc=pass action=none header.from=amazon.de;
 dkim=pass header.d=amazon.de; arc=none
Received: from FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:20d::13) by FR6P281MB3869.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:10d::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 21:03:56 +0000
Received: from FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::7b1c:7a5d:c405:6c4d]) by FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::7b1c:7a5d:c405:6c4d%6]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 21:03:56 +0000
From: "Graf (AWS), Alexander" <graf@amazon.de>
To: Sasha Levin <sashal@kernel.org>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>, "David
 Hildenbrand" <david@kernel.org>, Shivank Garg <shivankg@amd.com>, Mark Brown
	<broonie@kernel.org>, "linux-next@vger.kernel.org"
	<linux-next@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] nitro_enclaves: don't use PROCESS_PAGES_NON_PREEMPT_BATCH
Thread-Topic: [PATCH] nitro_enclaves: don't use
 PROCESS_PAGES_NON_PREEMPT_BATCH
Thread-Index: AQHdkMWg+w3FnWlHOk6gvli7BjiVsQ==
Date: Sun, 20 Dec 2026 21:03:56 +0000
Message-ID: <9a8b2b2d-261d-42a4-a845-cdee7d5497ec@amazon.com>
References: <20261220144333.2625612-1-sashal@kernel.org>
In-Reply-To: <20261220144333.2625612-1-sashal@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FRVP281MB744463:EE_|FR6P281MB3869:EE_
x-ms-office365-filtering-correlation-id: 6a718bd3-6b11-4278-75b5-08df5edcc29d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|38070700021|56012099006|11063799006|5023799004|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261102123227099003|261102124227099003|261026121527099003;
x-microsoft-antispam-message-info: kP+MV75sZarykzyg5Mkqzkh6kySoPUKozatfRWM7jlg80gyZQATfs570xZQqjTqiRC0ffji64pyYQagtN+P8eLgm4LvF0G+NO5YM8rOMXR+FPlBjFEGibFFgiKGma8+5bXOXu8IhiMGcYrlqZpbZRUjOrA0vELH1LbUH7pFObtkR14Ge2pFNJaht41BuIQM+Tm5vFmodOqf/oLmH/g6NO7QJd2GVLUOXDP5hvhgJTcOS0ARlh7/ucLDL2nGpAwjONLmswvLxePAON0/Hf/tU5kR6zDP0wGmzPb5eWqyB/m589BJOpR12ggkPgnnTVQZ6NRnPP89sLGoh30B+O3XPZSC4iSUn14UDTL7/knr9TFsIq7sfzf2V0dChPgtoYflXjxdX8okWEGXvgU65cbRbCuylhreISQMZMwSI6J4RCABqGdgw7NaIirCQH6u3EddbUFsYD8jsoi83j9qZSEpEgUwIsL8yby3QvgyF+4BrDPnRK0p1UL4LLP14rKjesduoMakKf7NtrFWNzw/Xh8H7vCfjngsbn9wxOqXdM0eHwrL2Cbyom7h0BHmPV/cdOlW9KucYmPtHWQL+ueZBxhQznJktYz3gEvcrafbn7jBOjTVrgoZP6OshaxH7F/NVRQmNHnN5/qshAyUmmfmsVA34Qjtfscnr0LWLLUAeDmmwKLwK8Ryy/XQmfYjB1hAV1Bmadl2YSPD9HaD85Ip6hMErppyIgEWhNE0GGjEUJnKX9HU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(38070700021)(56012099006)(11063799006)(5023799004)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261102124227099003)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Yy90d1pxdStsODVJSFl5VVM0Nnp4Sk03ZEdUNkJPbWhUcWhjbjFTTmJVemo1?=
 =?utf-8?B?ZHVaaE1PNjd2VklmWVNGdjlGODVRUFFLL01lK0pYd01pKy92Q2RSNnc4UmZY?=
 =?utf-8?B?WDR6TEFtNXFJZExHVVdLRHRmSDZNdGZBdzQxM1ZWci9XRTFyWlhBZEppaWpy?=
 =?utf-8?B?QkxBQUJramdZS0xwMEtoVURuUW00RHNJbjA5cG1XUCtocGZabVRScmpnSU5I?=
 =?utf-8?B?UVpDYlQvSDU1Q2pUT2tBcEJkVE1DWmludkpDU3Nzc0pkRHRjMUVIZ0lvbnRV?=
 =?utf-8?B?azN5QlR3elpVTkh6NHBUaWNHZ1l3eGdYQWVJL0JBNXlYb2dlRElLeFBIMWtJ?=
 =?utf-8?B?UkE5RkhsNmFScVNEQTQ5RmtnbHNCSlVLL01WdDYyVTg4bGxIV3hVWHR0QURK?=
 =?utf-8?B?czhsVTRkVXBmSXRsQ3NnMzQ4aCtIMHhvM1VQTGh2L0lDdWl1enVWOFlPMnQr?=
 =?utf-8?B?cEhUL1JFcHhneWF6cmxrNzNyVmNyeWpuTlBpY1A5dktTNDFWOWpLbUFaaTAw?=
 =?utf-8?B?ZnNEUDVDbkJ0NG9oUmZkUjVMaFpQYmFaNlpWQnJDM284V3JyRDNQV1lNSElO?=
 =?utf-8?B?NXNiYk94S1hUa2REWGN0eWdWc0h5OTFyaFhUalM3UnlOVTl2VjRhNy96dUU3?=
 =?utf-8?B?aGJqc0ZOczlHSFkzbXM0R3huQU9XSGVkUU9EYjRJVU1nRlpQYzlCY0hpNlM2?=
 =?utf-8?B?ci9IM1VIaWZoZlZDYkxNdVZqK0hTSk50ZVBzS2l3c1FKb1RMb2E5MENnZ3Vw?=
 =?utf-8?B?K2lEdTA3YTJRS3dzOWpicFZHaWhTODc0eGRkaVpWT2o4NlZaZ21kMW5HbGRw?=
 =?utf-8?B?RVdzRVYzb0J0eVNGb1NsUmJHTXF6U0hDcEFIcmpqN0M5ZXF4SzkwMFo3REI4?=
 =?utf-8?B?YnloWW5QOXM0T0FkK1FnQjA1VzNTa1NqWEVmdzNEVXc1eEI5NXJ4MjM3ODYz?=
 =?utf-8?B?U2VjUURRTFQ0TTFyZDFWbEhIT2FRYkwrMmwvUllVMzI1V0tZMWdUNUlUMGRn?=
 =?utf-8?B?dGpBMi9udk0ycGVMQWcwbTkzaVZRT0dtcGNlSXdhaElmcTJIcUpCQlNWbkIw?=
 =?utf-8?B?RElodDRvL20rQVdES3I1SkQyQ1BvS2h3NnhBTVl6bzVTcWZmSnRFSDd5NzNI?=
 =?utf-8?B?SUk0SFl4QXp6dnArY0lsVm5aQ1Awc0FyM2xlZ1UrZjVaWXBOQkNVMXVxS2JF?=
 =?utf-8?B?OUJManJhUlpCdERJejRQOGd4OHVLVm5MUFNOZHpMWDNFNkdOTjZoNzB3L3FX?=
 =?utf-8?B?Qll0UWQwUTgvU2hCQU5SR0pPVW1RQklIMWdUWmduSlJRa2xPazlkZnlXV2JI?=
 =?utf-8?B?TStGKzg3cUZodU45Z21FSHJ1aHF5VTQvRFdOV2ZWc0xTV0tQM01OL3puc01W?=
 =?utf-8?B?dGtBbENnd2ZFUkhoc0pkdDE5R0pFbFlYaWtxN0hYY1NGK3BubGQxbEJTaElo?=
 =?utf-8?B?dEJyYXlLSWdSWDZzY3J4czM0OUZrVTBZajFGd1gzdkUrZGdmbVM4aTlnOFEw?=
 =?utf-8?B?TEk2dHdGa1pNR0JaM29rdHl3ZWZ6eFBacHJxWmlXUGE4a3RHNTJGOGE2UFRz?=
 =?utf-8?B?VmdxazJYS1ZJOWY1Ukxob3dsMmFUcGNsWmwxK3MvWGtIcVIvVXBBcEQzUHZR?=
 =?utf-8?B?VjBuaUF0Z2oyTzhORFJNYkI4U3MvZHoxZnJFaWo3VW9TUVZ2RDQrbm1Ddkt2?=
 =?utf-8?B?U0ZVUnN2L3Y5UVJoNmZIWXVGYkF1aWFMQnhTZk5xNlNnWlowYWJiUnpzVXZr?=
 =?utf-8?B?MytKUms1NG5MNldXQmlEa21MaUxNUEZCUkJsanpYaFd4R0R4WTZSL2kxMmZZ?=
 =?utf-8?B?L2JkdEVpWjcrV0UxUDFGWkd2aWw1Q0FWYTBZaThBVkhwTEppeW9qUHlsSjZj?=
 =?utf-8?B?RmNWZU42UnZhOEVPYyt4ZSs1b1lZanZuZFBpdXU3TFI3N0tVNnprRm5IQUNm?=
 =?utf-8?B?VWdBWXlhODBLdElKUmRIS1dQZVdXbDlIL3ZhVDRZN01nUE5WR3lZbUttRVRh?=
 =?utf-8?B?NW5FbHhCV0c3MDd1Sm15NE1Pb1FaaDFlOG1tZGZzdFcyM0w4NTNrWjUwNjhP?=
 =?utf-8?B?UXlUem5kSE0wSGFMYUhTZ3dJL1RiZ0s2K0lZZ1h4eDExYmVPL2xkRThYSGMx?=
 =?utf-8?B?ZTR2enlqMktEc3haUmJyT3o4eWVUVjk1TmlJdm9ScTlRdWVTN2dyemlrRWpQ?=
 =?utf-8?B?MHJuMmZjeWNFRHRRdUk5akhFK2tMeGtUTTNKbDVuV212UFNUWEhzb05OeExw?=
 =?utf-8?B?dlAyVU9OSjBMQ0QwMlY4STRoaWlsbEwxMFpBcDJQNW9hQkt2WGQ2WHZsVFA1?=
 =?utf-8?Q?1z/iBW56XtNdXDp3oj?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <47FD2C31F84EBE408B080B8ECCAE5D13@DEUP281.PROD.OUTLOOK.COM>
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
X-Exchange-RoutingPolicyChecked: ADM6aK2laullNEtozWkxdA6kgtuTFJCBh4rIm2si9aLc9Mf4oAocxUImX5cbXNTZIYxa1EbWOqj+Oui8JhmtZ5kX+w/G09F0qsGwLy/ikwggWZKqluAfiOQnP31g/F8VAcqU5Qo1lvRwee7aPQmx90iQqlNrFxmwcEp9E/qusu2vUNoJrRtJkhaZx+rR/ss8qX9ASxNnchO90r+M9SrzvZnRvDFCYFpC8O1B5DwKWxI2tPzDMiN1StxIXNtfQuxWjdIoNrUdAmedLj1No0Zenq5v1FNsGIOL8PBawemDMSQTZUPBS8YCrL61vLJsiQjc4TwQiV3mSNOHUOZHG7BpUQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a718bd3-6b11-4278-75b5-08df5edcc29d
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 21:03:56.0126
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DePAWoJ2zlY1tKX0/lClQ+z+DlMqRnZZLRISfNdGWP/7+PuGOMrweD7EOoH4o4JB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FR6P281MB3869
X-OriginatorOrg: amazon.de

DQpPbiAyMC4xMi4yNiAxNTo0MywgU2FzaGEgTGV2aW4gd3JvdGU6DQo+IG5lX3plcm9fc3Bhbl9w
YWdlcygpIGNhcHMgdGhlIHplcm9pbmcgc3BhbiBhdA0KPiBQUk9DRVNTX1BBR0VTX05PTl9QUkVF
TVBUX0JBVENIIHdoZW4gdGhlIHByZWVtcHRpb24gbW9kZWwgaXMgbm90DQo+IHByZWVtcHRpYmxl
LiBDb21taXQgYmE5ZWMyMTJmNTgzICgibW0vbWVtb3J5OiBkcm9wDQo+IFBST0NFU1NfUEFHRVNf
Tk9OX1BSRUVNUFRfQkFUQ0giKSBpbiB0aGUgbW0gdHJlZSByZW1vdmVzIHRoYXQgY29uc3RhbnQs
DQo+IHNvIHRoZSBkcml2ZXIgbm8gbG9uZ2VyIGJ1aWxkcyBvbmNlIHRoZSB0d28gdHJlZXMgYXJl
IG1lcmdlZDoNCj4NCj4gICAgZHJpdmVycy92aXJ0L25pdHJvX2VuY2xhdmVzL25lX21pc2NfZGV2
LmM6NDUwMDoyMjogZXJyb3I6ICdQUk9DRVNTX1BBR0VTX05PTl9QUkVFTVBUX0JBVENIJyB1bmRl
Y2xhcmVkIChmaXJzdCB1c2UgaW4gdGhpcyBmdW5jdGlvbikNCj4NCj4gQ2xlYXIgYSBzaW5nbGUg
cGFnZSBwZXIgc3BhbiBpbiB0aGF0IGNhc2UsIGFzIHRoZSBtbSBjb21taXQgZG9lcyBpbg0KPiBj
bGVhcl9jb250aWdfaGlnaHBhZ2VzKCkuIFNpbmNlIGNvbW1pdCA3ZGFkZWFhNmU4NTEgKCJzY2hl
ZDogRnVydGhlcg0KPiByZXN0cmljdCB0aGUgcHJlZW1wdGlvbiBtb2RlcyIpLCB4ODYgYW5kIGFy
bTY0LCB0aGUgb25seSBhcmNoaXRlY3R1cmVzDQo+IHRoaXMgZHJpdmVyIGJ1aWxkcyBvbiwgb25s
eSBvZmZlciBwcmVlbXB0aWJsZSBtb2RlbHMsIHNvIHRoaXMgY2hhbmdlcw0KPiBub3RoaW5nIGlu
IHByYWN0aWNlLg0KPg0KPiBGaXhlczogMmRiYTk3MzU5Y2Q3ICgibml0cm9fZW5jbGF2ZXM6IEFk
ZCBORV9BTExPQ19NRU1PUlkgaW9jdGwiKQ0KPiBTaWduZWQtb2ZmLWJ5OiBTYXNoYSBMZXZpbiA8
c2FzaGFsQGtlcm5lbC5vcmc+DQoNCg0KVGhhbmtzIFNhc2hhIQ0KDQpSZXZpZXdlZC1ieTogQWxl
eGFuZGVyIEdyYWYgPGdyYWZAYW1hem9uLmNvbT4NCg0KDQpBbGV4DQoNCg0KPiAtLS0NCj4gQnVp
bGQgdGVzdGVkIG9uIGNoYXItbWlzYy1uZXh0LCB3aXRoIGFuZCB3aXRob3V0IGJhOWVjMjEyZjU4
MyBvbiB0b3ANCj4gKHg4Nl82NCB3aXRoIGdjYywgYXJtNjQgd2l0aCBjbGFuZykuIEkgaGF2ZSBu
byBOaXRybyBoYXJkd2FyZSB0byBydW4gaXQNCj4gb24uIGJhOWVjMjEyZjU4MyBpcyBpbiBEYXZp
ZCdzIDcuNSBNTSBwdWxsIHRvIExpbnVzLCBzbyB0aGUgbWVyZ2UNCj4gd2luZG93IGJ1aWxkIGJy
ZWFrcyB0aGUgc2FtZSB3YXkgaWYgY2hhci1taXNjIGdvZXMgaW4gd2l0aG91dCB0aGlzLg0KPg0K
PiAgIGRyaXZlcnMvdmlydC9uaXRyb19lbmNsYXZlcy9uZV9taXNjX2Rldi5jIHwgOCArKystLS0t
LQ0KPiAgIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pDQo+
DQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3ZpcnQvbml0cm9fZW5jbGF2ZXMvbmVfbWlzY19kZXYu
YyBiL2RyaXZlcnMvdmlydC9uaXRyb19lbmNsYXZlcy9uZV9taXNjX2Rldi5jDQo+IGluZGV4IGUx
MzE1MDI1NjA2ODMuLmYxOWJkNDZjZWFmZmUgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvdmlydC9u
aXRyb19lbmNsYXZlcy9uZV9taXNjX2Rldi5jDQo+ICsrKyBiL2RyaXZlcnMvdmlydC9uaXRyb19l
bmNsYXZlcy9uZV9taXNjX2Rldi5jDQo+IEBAIC00NDgzLDkgKzQ0ODMsOCBAQCBzdGF0aWMgaW50
IG5lX3plcm9fc3Bhbih2b2lkICphcmcsIHN0cnVjdCBwYWdlICpwYWdlLCB1NjQgb2ZmLCB1NjQg
bGVuKQ0KPg0KPiAgIC8qDQo+ICAgICogSG93IG11Y2ggb2YgYSBydW4gb25lIHNwYW4gb2YgdGhl
IHplcm9pbmcgd2FsayBjb3ZlcnMuIGNsZWFyX3VzZXJfaGlnaHBhZ2VzKCkNCj4gLSAqIGRvZXMg
bm90IHJlc2NoZWR1bGUsIHNvIHVuZGVyIGEgY29vcGVyYXRpdmVseSBzY2hlZHVsZWQgbW9kZWwg
YSBjYWxsZXIgaGFzIHRvDQo+IC0gKiBrZWVwIGEgYmF0Y2ggd2l0aGluIFBST0NFU1NfUEFHRVNf
Tk9OX1BSRUVNUFRfQkFUQ0gsIHdoaWNoIGlzIGEgc2luZ2xlIHBhZ2Ugb24NCj4gLSAqIGV2ZXJ5
IGFyY2hpdGVjdHVyZSB0aGF0IGRvZXMgbm90IHN1cHBseSBpdHMgb3duIGNsZWFyX3BhZ2VzKCku
IFVuZGVyDQo+ICsgKiBkb2VzIG5vdCByZXNjaGVkdWxlLCBzbyB1bmRlciBhIGNvb3BlcmF0aXZl
bHkgc2NoZWR1bGVkIG1vZGVsIGNsZWFyIGEgc2luZ2xlDQo+ICsgKiBwYWdlIHBlciBzcGFuIGFu
ZCBsZXQgdGhlIHdhbGsgcmVzY2hlZHVsZSBiZXR3ZWVuIHNwYW5zLiBVbmRlcg0KPiAgICAqIFBS
RUVNUFRfRFlOQU1JQyB0aGUgbW9kZWwgY29tZXMgZnJvbSB0aGUgY29tbWFuZCBsaW5lLCBzbyB0
aGlzIGFza3MgYXQgcnVuDQo+ICAgICogdGltZSByYXRoZXIgdGhhbiB0ZXN0aW5nIGEgY29uZmln
IHN5bWJvbC4gRWl0aGVyIHdheSBORV9aRVJPX1NQQU5fUEFHRVMgc3RheXMNCj4gICAgKiB0aGUg
dXBwZXIgYm91bmQsIHNvIGEgZmF0YWwgc2lnbmFsIGlzIHN0aWxsIG5vdGljZWQgd2l0aGluIGEg
ZmV3IG1lZ2FieXRlcyBvZg0KPiBAQCAtNDQ5Niw4ICs0NDk1LDcgQEAgc3RhdGljIHVuc2lnbmVk
IGxvbmcgbmVfemVyb19zcGFuX3BhZ2VzKHZvaWQpDQo+ICAgICAgICAgIGlmIChwcmVlbXB0X21v
ZGVsX3ByZWVtcHRpYmxlKCkpDQo+ICAgICAgICAgICAgICAgICAgcmV0dXJuIE5FX1pFUk9fU1BB
Tl9QQUdFUzsNCj4NCj4gLSAgICAgICByZXR1cm4gbWluX3QodW5zaWduZWQgbG9uZywgTkVfWkVS
T19TUEFOX1BBR0VTLA0KPiAtICAgICAgICAgICAgICAgICAgICBQUk9DRVNTX1BBR0VTX05PTl9Q
UkVFTVBUX0JBVENIKTsNCj4gKyAgICAgICByZXR1cm4gMTsNCj4gICB9DQo+DQo+ICAgLyoqDQo+
DQo+IGJhc2UtY29tbWl0OiA1NmViMGVlYzZmY2ZhZTMwOTA5NmYxNDQ5MDNiODVhNzkyMzM1MmJk
DQo+IC0tDQo+IDIuNTMuMA==
