Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797427051;
	b=aVML64IJaTbL940ehSHgEvkvotvUiT4sTW1869kqjf7+IAoLMORzlXn5MPIoKMNW9rpS
	 UDzhrQHqOYo/hz+75PqwjVHKwMzGEwANE0OuzR+sUb+5FohuTWsL3qirg4hj3SLkLZG1n
	 Ry6zJJtzNZRwukJ0nH2gaYH74oiKM3y+kGrM6iOhMx44F0Dxd1smEPqgI3QkOKufsmNJ0
	 vzbt2G4hPsnF1KqxFnwiCunFEf1lhQRIHn6uBceTNy7ZsaN2Uu0FO/yahvDkiCMvq6WCz
	 DBxASSU6AXmQZDW6Klw/Nsk/qS5XrLF0pQmAAQAgC6ZDOSW98PYFGk2qKYJRq472DJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427051;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Pd9xOorTFjLMs1JxHoGB35lINsacVFADWtV+cUGqgjY=;
	b=ufd2PhP49cBD0pdMg1txMRgDdPdz+oIRnUwld92DnoN4Lro9KEJltaP9tRsSB+vdTGoE
	 8Ncc3S0h6NgHqXqUT9sAddHSHdqidwTcQAdITek496fnqODevw9q//b49jsDHf8tucYph
	 Jx8aOA6/vFMdcAeIVKAyHk3ETF6WbwBGGv9vqeHJbShxA0Jl1rr74uzLsC4nX7x0M6D9e
	 P17IRD/CetfKb68decfN/klyMTo7P6hOo7BwKJvautWqWbEquc23FriCJoNdxA0gFbGEG
	 faE/IQsIrhuxI+iVbZEHBk6bt9m3lmRyx37ENX9cagU+LVhtuXN1EagcKQpxkwpfzAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=aeLAKA1u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.8
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19012008.outbound.protection.outlook.com [52.103.14.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8207E606A321;
	Wed, 16 Dec 2026 13:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8207E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=aeLAKA1u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wYjEWR3/Ob6to/mAnHnEMx13Bn9NPVr680IP3fvAdqrtf04IoSm1/4aKli48FAaQRwOc9jZobGoocydKVYcLZ+j1a5edkga/3YZnm/Q+5bSYCkm0D/Lttvk2Iilo8bw0LJepB16DjhDXYWco3qJZC7nq45OlGl4/oFK8Kww4mU07ZvCKfE/NnAY+IgsmPKqh5JJCuOu23+YNJZXGJ/eaXkbZ5EX3uuL0gcgbGEeHIAKSxtooPiqYn34EuxC+PgmRwFxXmn1LNldoVNhmleRIKvTqNCB9PP8HKCsU0mIAyqQZkj0oqnFkzekcPD6qLJmsDa/RDGbePDpumybTAeIHsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Pd9xOorTFjLMs1JxHoGB35lINsacVFADWtV+cUGqgjY=;
 b=UYJLrXuG9UdF8PI8e/Uq1x2uGhcb+yrRlUwCHQ/LTdnXej9G3Rn/5IpH3MPKM2a2lEJ+yj0z+Afj9GKrCPgnGqjB2+nnaXE8K2bpx2JFXvaotk4FriGnN/H9Vlm1bmYtEn8t1fHtJheANIjXdga+Q/AE50I5SGtk1HygCgzf0twj22GYjiwAqUVXvLCmnnx9CGdVbrKpchS4hozKgvwoDy+SAsS7UQHWuMCtGG+gTu9zxjUmY/u8mFD2tbKCp3PVd/EWPkWHG1tyKj+psTLws7vgUEdou89Mr/LifMTIs2OQwM6eJlO7WFgm3B8vDZqifCVyeu8p03eYrakQQJY01A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Pd9xOorTFjLMs1JxHoGB35lINsacVFADWtV+cUGqgjY=;
 b=aeLAKA1ugoJHmPRmq5WoPY/3LtoC7Amd/LjdI296ZOVM8YQz+ftlNNjilfLIFxn/+VJkzxpCoORxzPvgkJwRqxXX4Kk+vI96r0PrB4/Xgd2bB4ftBR3Yq7YuuHUZbd10kCtzJDPIZqO4/M0XT7SelDcK1amzKQinW2yumW56AfceDKpGlDG4f7gndfxnrQ4EdQUEyQeqQlPemO2NRTEbLiK85o9/yIWmD1dPRWgUgGiAEBOkoQcEuoAbGU+OvPGlY9S9HrsieNaa3vPeG5L2JazUnV9CtDSSDP+rsK2rQNovYjUeAq4BwT/fEO99jvZHfIvSPnG4F1c3s0qDorsz2g==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 DS0PR20MB5757.namprd20.prod.outlook.com (2603:10b6:8:136::19) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Wed, 16 Dec 2026 13:17:24 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 13:17:24 +0000
From: chan luna <NicoleBarnes6102@outlook.com>
To: "theo.lebrun@bootlin.com" <theo.lebrun@bootlin.com>,
	"conor.dooley@microchip.com" <conor.dooley@microchip.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
CC: "radhey.shyam.pandey@amd.com" <radhey.shyam.pandey@amd.com>,
	"nb@tipi-net.de" <nb@tipi-net.de>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net v3] net: macb: check pdev->dev for wakeup around PHY PM
Thread-Topic: [PATCH net v3] net: macb: check pdev->dev for wakeup around PHY
 PM
Thread-Index: AQHdjV+e10OYq6poHkqxoELr9x5aXA==
Date: Wed, 16 Dec 2026 13:17:24 +0000
Message-ID:
 <DM5PR20MB2134C50276AD43E743322607D25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|DS0PR20MB5757:EE_
x-ms-office365-filtering-correlation-id: 42e4921f-7d55-4fda-8f37-08df5b76ec75
x-microsoft-antispam:
 BCL:0;ARA:14566002|24071999003|15030799006|19101099003|4140399003|25010399006|39105399006|15080799012|20031999006|19110799012|8060799015|31061999003|8062599012|24121999003|22091999003|12121999013|41105399003|40105399003|260806224601699006|261005200801699003|11120399003|261007181701699018|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?gb2312?B?MGh6elVjeldqanVIUy9nMFBGMDBrTE9ob1Q1V1Z4NnRueWtqcjBXc0xFd05I?=
 =?gb2312?B?cnA4U2J4bFFQMlEwZkNhWHk5NWZ1NmRoZlhpakJwaEEwL25jbzE0QlpBcGQ0?=
 =?gb2312?B?Y0NUaEtBZXZjUWtoZHhBeDhBaUQzdEhjL1p5VkJwS1NHYnZ3bUQ2ZWd0OTcr?=
 =?gb2312?B?R25iSHdodnRwcFVOK1hsTnM5OU01WFk1eWlrVzZXNVBvOHJ1amlMbDNaWmhz?=
 =?gb2312?B?VW1sYlFBeWFBaEpxTWdqcTZHSXlHdXNRNFBFNVpUczdZc0pQN1NGRENPUFZq?=
 =?gb2312?B?ajJpNGFYTlh0U0wzT1FtUFRLSUFBWWlQN2FjL2h0YjFqbjBqamdHRHM1Um4r?=
 =?gb2312?B?NVdNNmVCUUhpdXRpU1RpZlJveUVtTDZVMDdoakVrRTB3c0tVcDUwOExBcXVK?=
 =?gb2312?B?ekZzcXUyZi9aTWJzbWdPWWFkalcxQ09WZVdvUWQ4eHE0VmgyMmlFRVB5Nmdj?=
 =?gb2312?B?cUVqMjBiVDBzSnJlajBmY3JlRU1DeHJFVHEvNjRpcFNidERJem9aQUxtNW1I?=
 =?gb2312?B?OHVvcHlFT0t6WGZIWWFsMk55NHpwcDJUTlJ2RUdqbk1GalpRZmphMm5RRVgx?=
 =?gb2312?B?QmVIQTN6Uk5JRFVjVktsNngzOE5sSUZab1dCc2IzOU9mL2h6NVR5R2ZsaVdq?=
 =?gb2312?B?bWNmNVpJdVV2NE9sYXlhY1ZkNmJEaEltc0ZmVjdRT0hiOWFURktKc1J3ZGF6?=
 =?gb2312?B?VDBzRE9GVFFsZ3VySmdaTnRwZHJ3ZzZJK2tqMm5nZEtOcitjbGlCUGk5ejhm?=
 =?gb2312?B?RHVPNXRBbDBKUVAvVml2Nk1OL1pCY0tkVUFvSkdXa2RjYmdPZ1g4b0tkdVln?=
 =?gb2312?B?bmVoaktCdDh0eHZFc2hEb1RKTndBd2t3RHNIVTVqakVXTERyT2swZU1nWHdH?=
 =?gb2312?B?ZjBubG5iUUNiODZhYXlQSnlYOUo2UFdueXBTMmszVHV6WEVWcEZKWkoxalV6?=
 =?gb2312?B?Q2N0TTA1aVJKaVhJeTRLeEJvRDRtamIydW5wN2dQM1lIcSs2UFRjNkFQbjkw?=
 =?gb2312?B?Vzc4S29JZnU0MVpPTC9zdDhMZVM3TFdMVmV4N0NRRUpJbWJrWi9VVE1VZ0s4?=
 =?gb2312?B?cFpEdVZCVGQ1MDFOdFE2ZVhKM2lPaldMUlRVWEQwd3NlbnZodE50dEJmTmNW?=
 =?gb2312?B?QWFKWUtNMDdkUllvWktwc0V6YmxNVXZNN1VuZ01zdWFOOFZNcXFNTlJJaTkw?=
 =?gb2312?B?KzZUWEtPYytPMXp0U2s0R0pxZTNNdGt0VzAvK29icE15cnk3eHRqNVQ3SUtM?=
 =?gb2312?B?Z3B3K0JqRG1aTW1oaXhXWWg2K2d4OEhsQ1RzaGl4RkpBRXp5OFdKL0k1SUd4?=
 =?gb2312?B?Si83RHk4Ykh0azQyczhudS9UMHdlOWV6MitKKzVrR2VpZnBqRW4wZE0wd0s4?=
 =?gb2312?B?dXpKNjVFc1pGby82c0x2bzVSc2pDVWtNOXB2Qmt2SmVrR09zclRDektpNE4x?=
 =?gb2312?B?MUtPNlJzRE5VcWFzSzhSUUNxRTM4K2ljNUYydDJaNWV6aUJPTFVBZzQxeGpV?=
 =?gb2312?B?b2VabjJLd1RRaDFleUw5b1dXTXJLaU83SzE4dHFoTk5Hd0p3ek4ybHBUS211?=
 =?gb2312?B?b2xhS2JuY0RHeEpnOGhOVmhBRVJWeGVWekFaRjNYek81UWhsYzBDZlpiU1Nq?=
 =?gb2312?B?dVdFRG0rdStKOTNhRnhsajlROVI0YmlYT2VoUUJaczA2dG8vcGxLRmg1YTBF?=
 =?gb2312?B?Z3dGdWZBV1JmQVBGMTZaYlhETWViZXUyWHozcFRMaVBUVldtTXR5c2tVb2FM?=
 =?gb2312?Q?3sbwMVsQRqNrxoFLvE=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?OHFQRmZFRWZ0Zm15RUsyVG5vSm93ZWdiV2RwS3BRNzQyY3pRSHkvL1JXM1kr?=
 =?gb2312?B?dWlyRkNlTk5lMkZxYTdyZlcwLzNlR21DdDZZeGNpLzh1Zml4RmdRMjZTQ002?=
 =?gb2312?B?Q3h2emJxZ3FnclozWkNueEhvdEpGUGxzaWFDemtUc2pxNU1Pdm9rdkw0OEUz?=
 =?gb2312?B?UHpndDM3RjR5L05PZVNSOHdVSUVUT1BvQk1WZmRUVjNUMEpTTExma1h0ZUhq?=
 =?gb2312?B?UTlDMzNTOGJqZ1pTYTVod1pWekRlMjNZY2UyaVhXMm9JVzF3ZWpiWWtKa2ZR?=
 =?gb2312?B?Tm1CMFc0NUNGcWV0N1lZVWlQTU5BOTRXRnRtanZwa3FKamJKbUVZUnFpVjd0?=
 =?gb2312?B?TTlDQ2FMTW9zNDFWSExlbUlockMrYTBzR25RekxOQld2VGsxQWJLVGprMldP?=
 =?gb2312?B?QUZZV0xSdk1tWDRGYUdaMWtOSnFSb2k0QVNSaHhCSzJmcmdicHFoOC81Wjhq?=
 =?gb2312?B?c05UYzVQc3NyZTF2QktWWG1ybjdqK20zWjNmU3Y4VEN4OXBBcU5BcTlhSGFF?=
 =?gb2312?B?amRoK0hpZXd5all5cSsrSVlESTZsM0hXR01kSnFranFydG13OVFxVFk0ZFV5?=
 =?gb2312?B?UHV1RytGNllYTVpJbWx4aWNCZzBESDlhNE1WWGVvZi90WW1SZkZGTTlHS3Y5?=
 =?gb2312?B?STNDeEJRRDB6ZERhVnhTYzArUXYwVy9VSitRSUdZQnFDVElha3B3amlHek5y?=
 =?gb2312?B?NGo2K2RkMk9EeStjb2hCano2WmJEQjFMZ2VLUXRtUmloK2VsOTZzYy9MSTh3?=
 =?gb2312?B?MVl2RjJjTitGTlM4RERWSVM2bndQUzdEa3NVUi9NQnFrWWlRN0tEaDJEbXBZ?=
 =?gb2312?B?am1WWlFrUWFtc2Q1alFZK2xnVXViQzk0N2xKM3lZT0lOVHZkek5ab3l4NnZQ?=
 =?gb2312?B?aDg0OWl6L3NkRkVRU0I2MnNPRVB0bmFURHJ1Q1gxWGJMdy8wQ29ZcGRFWlF1?=
 =?gb2312?B?amFHTmtrWFpoV1pHekg1SGI1bk5lTjYzTW05THNrS1Jnczd2WnhmWFFPKzRn?=
 =?gb2312?B?dHFuYXlrSStnVjAyUnhLVWRMLzlPMThyeU1oK1lzQ3p3NTRia3F0KzhGV0cw?=
 =?gb2312?B?VUtmT01XUzEvQUJkZytrTUtNWlh4SWdyTEtSTWVtdk9vMTF5Q3hWYU51UW1a?=
 =?gb2312?B?WTVjVU9QYjRmMU5uajdiMG9aU1NsNGZ0TCt3bzlieHI1bnU0bGZWVytVTm41?=
 =?gb2312?B?S0xvb0FqWlRTQmNUbU1ERUZHVDlkL2NQemZPMmo3b2FNNzBOaXkzN2V4eDY2?=
 =?gb2312?B?MVc3MUszTTlwSThCbzhrcDlKelVuZXNxdDRIRmgwZ3k2UG5XOHZCbjIyRm1S?=
 =?gb2312?B?SHlWZGIrU1FxbzMzeTZOYStaNUwyaU9rcGgyZ2ZuUGpsWTBiWGxaUnc0elpX?=
 =?gb2312?B?K0c4MzFOT2Y1OEE1cDYxUWpKc1FINUVEK1F3YkE1UXN0cm1ybHNaRFZzRWl0?=
 =?gb2312?B?ek96TnQrMXY3Znp4aFRkSjZTdXlObU1jUkZpdkZYaFcycHJJaHNjTENxU044?=
 =?gb2312?B?dmYwWklVZlIzVWs3c2ExdnBibC85NUw0dnp2dnVJckd5WjR3ckdFeVBjVm43?=
 =?gb2312?B?dm1qQmZBTHlGckhxbG9lOFUzRjhOVjQ1REd5TXVZUk8rUGQzdXU5bmlFM1lG?=
 =?gb2312?B?MFhhZUcyL01pQTB6Tm9rUVE4T3lJQnh2eHFuMU5qRURxRG95MWozTU01a0N2?=
 =?gb2312?B?Wko2YTkxSW1CTTNUQ2l1U3dXd2xteGVNdnN5cEdCY09LMHlNaUl2U29hUjUr?=
 =?gb2312?B?UFdsK1gyTmMxODdFdHdkV0RmcFNyTllseWJTbEN2VEdFNUxvRGtORzRUN254?=
 =?gb2312?B?QldHMFlSMFliSmhuNnZHa3R0anB0bGx4L1R4SHpDcVpQaEtuMUREZk9XdGli?=
 =?gb2312?Q?mQqUSVzceaaJR?=
Content-Type: text/plain; charset="gb2312"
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 42e4921f-7d55-4fda-8f37-08df5b76ec75
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 13:17:24.0778
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR20MB5757

RnJvbTogbHVuYSBjaGFuIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgoKbWFjYl9wcm9i
ZSgpIGFuZCBtYWNiX3NldF93b2woKSBrZWVwIFdha2Utb24tTEFOIHN0YXRlIG9uICZicC0+cGRl
di0+ZGV2LApidXQgdGhlIHBoeV9leGl0KCkgYW5kIHBoeV9pbml0KCkgZ3VhcmRzIGluIG1hY2Jf
c3VzcGVuZCgpIGFuZAptYWNiX3Jlc3VtZSgpIGNoZWNrICZicC0+bmV0ZGV2LT5kZXYsIHdoaWNo
IGlzIG5ldmVyIHdha2V1cC1jYXBhYmxlLgoKQmVjYXVzZSBkZXZpY2VfbWF5X3dha2V1cCgmYnAt
Pm5ldGRldi0+ZGV2KSBhbHdheXMgcmV0dXJucyBmYWxzZSwgYm90aApndWFyZHMgYWx3YXlzIGV2
YWx1YXRlIHRvIHRydWUgYW5kIGEgV29MIHN1c3BlbmQgY2FsbHMgcGh5X2V4aXQoKSB3aGlsZQp0
aGUgTUFDIGlzIGFybWVkIGZvciB3YWtldXAuIE9uIFp5bnFNUCBTR01JSSB0aGlzIGRyb3BzIHRo
ZSBQUy1HVFIgbGFuZQpyZWZjbGssIGFuZCBvbiByZXN1bWUgcGh5X2luaXQoKSBsb2dzICJwaHlf
cG93ZXJfb24gd2FzIGNhbGxlZCBiZWZvcmUKcGh5X2luaXQiIGFuZCByZXByb2dyYW1zIHRoZSBs
YW5lIFBMTC4KCkNoZWNrIGRldmljZV9tYXlfd2FrZXVwKGRldiksIGxpa2UgdGhlIG90aGVyIFBN
IGNoZWNrcyBpbiB0aGVzZQpmdW5jdGlvbnMuIEtlZXAgcnVubmluZyBwaHlfZXhpdCgpIGFuZCBw
aHlfaW5pdCgpIHdoZW4gIW5ldGlmX3J1bm5pbmcoKQpzaW5jZSBtYWNiX3N1c3BlbmQoKSByZXR1
cm5zIGVhcmx5IHdpdGhvdXQgYXJtaW5nIFdvTCB3aGVuIHRoZSBpbnRlcmZhY2UKaXMgZG93bi4K
CkZvdW5kIGJ5IGNvZGUgaW5zcGVjdGlvbjsgY29tcGlsZS10ZXN0ZWQgZm9yIDY0LWJpdCBSSVND
LVYgd2l0aCBXPTEsCm5vdCB0ZXN0ZWQgb24gWnlucU1QIGhhcmR3YXJlLgoKRml4ZXM6IDZjNDYx
ZTM5NGQxMSAoIm5ldDogbWFjYjogSW4gWnlucU1QIHJlc3VtZSBhbHdheXMgY29uZmlndXJlIFBT
IEdUUiBmb3Igbm9uLXdha2V1cCBzb3VyY2UiKQpGaXhlczogZjIyYmQyOWJhMTlhICgibmV0OiBt
YWNiOiBGaXggWnlucU1QIFNHTUlJIG5vbi13YWtldXAgc291cmNlIHJlc3VtZSBmYWlsdXJlIikK
U2lnbmVkLW9mZi1ieTogbHVuYSBjaGFuIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgot
LS0KQ2hhbmdlcyBpbiB2MzoKLSBLZWVwIGNhbGxpbmcgcGh5X2V4aXQoKSBhbmQgcGh5X2luaXQo
KSB3aGVuICFuZXRpZl9ydW5uaW5nKG5ldGRldiksIGFzCiAgbWFjYl9zdXNwZW5kKCkgZG9lcyBu
b3QgYXJtIFdvTCBmb3IgYSBkb3duIGludGVyZmFjZS4KLSBVcGRhdGUgYXV0aG9yIGFuZCBTaWdu
ZWQtb2ZmLWJ5IG5hbWUgYW5kIG5vdGUgZGlzY292ZXJ5IG1ldGhvZC4KCkNoYW5nZXMgaW4gdjI6
Ci0gRml4IGludmVydGVkIGNvbmRpdGlvbiB3b3JkaW5nIGluIHRoZSBjb21taXQgZGVzY3JpcHRp
b24uCi0gUmVxdWVzdCBoYXJkd2FyZSBXb0wgdGVzdGluZyBvbiBaeW5xTVAgLyBNaWNyb2NoaXAg
cGxhdGZvcm1zLgoKUmFkaGV5LCBDb25vciwgVGhlbzogaWYgeW91IGhhdmUgYWNjZXNzIHRvIFp5
bnFNUCBvciBNaWNyb2NoaXAgaGFyZHdhcmUKd2l0aCBXb0wsIGEgVGVzdGVkLWJ5IG9uIFdvTCBz
dXNwZW5kL3Jlc3VtZSB3b3VsZCBiZSBhcHByZWNpYXRlZC4KCiBkcml2ZXJzL25ldC9ldGhlcm5l
dC9jYWRlbmNlL21hY2JfbWFpbi5jIHwgNCArKy0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRp
b25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0
L2NhZGVuY2UvbWFjYl9tYWluLmMgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9jYWRlbmNlL21hY2Jf
bWFpbi5jCmluZGV4IDVhZDBlMzJlMi4uODE5NDliMzc1IDEwMDY0NAotLS0gYS9kcml2ZXJzL25l
dC9ldGhlcm5ldC9jYWRlbmNlL21hY2JfbWFpbi5jCisrKyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0
L2NhZGVuY2UvbWFjYl9tYWluLmMKQEAgLTY1MTgsNyArNjUxOCw3IEBAIHN0YXRpYyBpbnQgX19t
YXliZV91bnVzZWQgbWFjYl9zdXNwZW5kKHN0cnVjdCBkZXZpY2UgKmRldikKIAl1MzIgdG1wLCBp
ZmFfbG9jYWw7CiAJdW5zaWduZWQgaW50IHE7CiAKLQlpZiAoIWRldmljZV9tYXlfd2FrZXVwKCZi
cC0+bmV0ZGV2LT5kZXYpKQorCWlmICghbmV0aWZfcnVubmluZyhuZXRkZXYpIHx8ICFkZXZpY2Vf
bWF5X3dha2V1cChkZXYpKQogCQlwaHlfZXhpdChicC0+cGh5KTsKIAogCWlmICghbmV0aWZfcnVu
bmluZyhuZXRkZXYpKQpAQCAtNjYzMSw3ICs2NjMxLDcgQEAgc3RhdGljIGludCBfX21heWJlX3Vu
dXNlZCBtYWNiX3Jlc3VtZShzdHJ1Y3QgZGV2aWNlICpkZXYpCiAJdW5zaWduZWQgbG9uZyBmbGFn
czsKIAl1bnNpZ25lZCBpbnQgcTsKIAotCWlmICghZGV2aWNlX21heV93YWtldXAoJmJwLT5uZXRk
ZXYtPmRldikpCisJaWYgKCFuZXRpZl9ydW5uaW5nKG5ldGRldikgfHwgIWRldmljZV9tYXlfd2Fr
ZXVwKGRldikpCiAJCXBoeV9pbml0KGJwLT5waHkpOwogCiAJaWYgKCFuZXRpZl9ydW5uaW5nKG5l
dGRldikpCgpiYXNlLWNvbW1pdDogZjE5MDgyMDg0ZDYwY2FjNTMyYTFiZTg0YTlhMWQ5NWZhZGM1
NDE2Zgo=
