Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796918476;
	b=3Ml17eeVC5bZAI6+X4DeBTslVAht53omQ+MHMMwMKkvenDzF9CHrjaSu0lAQhHdjbIYc
	 QsGaqhMKTG86UHxVJWN0wAIkAb0+qebwKj2YI9ebAOekryL/BOMVUsgUert0ZnKSXfEaS
	 fjP4sGdTF3XROPrsdV+ISEAKkg4Mr36MFI000IofXe+UzxzSEpgMpOKUbfBRckdh66mys
	 cVCptPLUVIZfGHZpBsuMWasj5TGTsjTHeeqpBhzs80hobRUr40a/dPqYxbp6MqeyqxiKF
	 sa+zFiIpQ7/xt3jgwCyP5erO8ZlG+iZekzzXHnXWr8QThH9DzYATzknK7tNckKwO4qA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918476;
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
	bh=jrP+GS0Z1RZiGbD4ne3LSROLHDJDkwjS8NbHT7lVd4c=;
	b=nMqndXPSY058EGiY2XmhDJkr8qMUK9M5r+ryzdCLvmDNM5wkKhcS9JeMb0UkgB2ydNdW
	 vpfYHy6kv+yoQYcjbrPzx0z9ZK38ZODZrDTrLEtngzVFcQZXe+wx/gvo6HYzo8jZc01N9
	 S8ZWoxDmuWozbxt5+X1gdeOurKIV8Iv6EltrvnuFmQFn8T8MYb24xv9aY9esIANZlwcZA
	 PesAccjECb3uAMNCHTWxXKgRK3YQRirVLSSoKxqmT/DBS0sneeFbPO7ihomuA7/jtqlx+
	 KbS2ZgvECZp4EniwOxynEMclFMe1MqwpxnwFBsWxnbyVaSBrfDz3lEJ3tEK1f/f3UVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="LPEAe/sR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.32
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010032.outbound.protection.outlook.com [52.103.10.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F911606A325;
	Thu, 10 Dec 2026 16:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F911606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=LPEAe/sR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pBd2Yy95I7MajgY7vQFrQtVTSrA05zzxgkiyzeVS/jYRihRSu8gyJufA6U77jut1SAExTb8hdBF8tC//HItCnch5PjC7GpaD68vD+yV7t5PGqBXYwiL/Ahrh5I3EESsT59du62qOgZsaVLoSxrYDC1WI081vqioR850F0irRtGgP01h8O33JfUoYWAmmZSJZpDPpg15HG+TRWYroyT+jbwxHG/dQ4wXiRknjZ+c7AHq0vFmBpmTBcHvTbU1iZhenK0EFPAGuYzVh4E9eh4fJpyeOvZlEt0Gd/9AeX3drs0Q1tRHACyqMabMPzGl1Z4DjZWQ6ssZiukLaaoG7lB4xLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jrP+GS0Z1RZiGbD4ne3LSROLHDJDkwjS8NbHT7lVd4c=;
 b=RWbC30so5KLnX0KQxq6TUqkPMoCeygcICuNkHFFdp3NUwXKMhrMAgugSqfrxhyW7nVIaOOTIXRfN12gThua5INMOiMG+JUbagEmklcGMRQm/mqPr7ederKnPk7B9I1Dv85X2s74clC34hOIBciDpClVeULAsIsOFswWzaGk/SB3Yxl/v9gTG3Y4ZEih/q6NQNrQYamwC6hg0FZaUGe8gPAFos9Eaacq8nFdfiPgHYYSeW0JruwJbmjAKp7UuTohCjWH8rD6mkhwEazDGwKQXHVk9V9RZ7iRVhEwFwEalvOamaym0hO5rliKLeU1aqh2mFAa/QoBGaZBLjMRunUxkaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jrP+GS0Z1RZiGbD4ne3LSROLHDJDkwjS8NbHT7lVd4c=;
 b=LPEAe/sRY+Y3uyuRchkD2XMbnwO1eqzEzIMaWa5UjERulkMSTlydMY5mpP5xpc+JSVcJ2wivAaVTAvcT1vt9znJe7qJ9ale1OQzPhguvXxtFz9XWBDVjHq5rdXj5ZAO63Z60dKBXo6XNjNxcTb/zNIK2ra8Jv8xGv8sE++gCUKxvdSmwek5FM4mVURi/WGMHQCToce+IDt0yfpmQCZHN0EtBwwEcIRXYe3m1vQol0eexHawdYzYqGmFOIfOyU0NtnRaLQFpEESRmADjcqrpCRJ41KQLyXT/5rwhzbQaLdC5fzt9u9kSH7S9DQf33oG64o2AoSZa121+IuZR8uLFgPw==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 LY0PR20MB206993.namprd20.prod.outlook.com (2603:10b6:404:216::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 16:01:13 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:01:13 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: "theo.lebrun@bootlin.com" <theo.lebrun@bootlin.com>,
	"conor.dooley@microchip.com" <conor.dooley@microchip.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
CC: "radhey.shyam.pandey@amd.com" <radhey.shyam.pandey@amd.com>,
	"nb@tipi-net.de" <nb@tipi-net.de>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net] net: macb: check pdev->dev for wakeup around PHY PM
Thread-Topic: [PATCH net] net: macb: check pdev->dev for wakeup around PHY PM
Thread-Index: AQHdiL9periMF9oGME+xQI/B/+ZlZw==
Date: Thu, 10 Dec 2026 16:01:13 +0000
Message-ID:
 <DM5PR20MB21341E6339092FD707BA766BD2542@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|LY0PR20MB206993:EE_
x-ms-office365-filtering-correlation-id: 590353f0-27f5-417f-42a7-08df56d6d0c6
x-microsoft-antispam:
 BCL:0;ARA:14566002|19101099003|31061999003|4140399003|6140399003|22091999003|8060799015|12121999013|19110799012|24121999003|8062599012|15030799006|15080799012|40105399003|52005399003|260806224601699006|26121999007|11120399003|261005200801699003|3430499035|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?gb2312?B?TmNLU2FlQTRLOFJBUzgwQ1RGaExOeTlhTWZnRlhXeWtFWnBqUUtFQ2NQR2lj?=
 =?gb2312?B?WGE1YW5IQWJFN1ZpY1IvOXpETFRmdzFVUlRPeUZkcWs1SzViV2pvSEE3ZmlY?=
 =?gb2312?B?eGpaa2c2eDBBcVJZdE9IMkFmam5PdnJJU2RwYnJJanFmYWFyUnZ5MkdLbXBW?=
 =?gb2312?B?bElqby92b1hTVDMxcU1SbjBSNk5MOFcrS3dwRWU4N2RBamdNZitncUJjZk54?=
 =?gb2312?B?eWJtaU10SlNoWElEQWw3a1d0RmRTK1JUMG1EcnA1RWpPYzQ2WkRuSit6YjZH?=
 =?gb2312?B?enFTK1JXY0N6RmQ0WXZUUEdUQmNOaUVhbGNZRXF2cUxva1NGUDJMSERKOWhM?=
 =?gb2312?B?OVdhcHBNK1BCTXozOVM1Z3crTERxRG4vRHJmNEJ6dnZJVlk2U01ETmlIZHVI?=
 =?gb2312?B?RXZUWHNZYlZ4QUtlTy9mM1cyaWNYdDBrQnp1bjRoS1pwTkRkRmlQZzY2TDBh?=
 =?gb2312?B?TFB3c2t2dVp6QVdKblBOeWtZcDdLY2ZmMHVraUJXcFRYUisvRlgzbTBDbWx2?=
 =?gb2312?B?aVpicCs1RXBHQ0N6V1ZZdnhnUFBLNGJ3dm1EWHpMcWJhZ1ZZWUtPdFM2Z1hr?=
 =?gb2312?B?VndrL1hOUndQbEc3Q2FkMnhpNFpoZjhxd2NVbG9mVmQ3RWNSR0FKd3Uvcmth?=
 =?gb2312?B?NmVwekM2RkhBMVlIbWcyU3RmLys0ZVcrbDl6MzMvanNjdlFrbkNKSFF4Ti9H?=
 =?gb2312?B?eWVmMUwrbGZhV1MzN0xTZmoxKysrK0VYOC8ycXBsem53NGVJc0NVRUduMmp0?=
 =?gb2312?B?ZDF0dUZVRjJRNmJJYXUrR2dNbkQwSllQbDQ1djlnd1g2cjc1NUVHNXJsdkl2?=
 =?gb2312?B?V0FtRVNLVklNYUtUZWk5R1RhV2FhanhKdE9Wc0RDN0tYeTNBV0VXUklBZm04?=
 =?gb2312?B?ZkZIQXViL0V0K1B0RlNFdDUrU0M4UnM3bDMxZHJvZTQ1UnUvODVHZWI3TEdH?=
 =?gb2312?B?cnhoUWRMSEhqcEQ5RnkvQU50NmV2NUNVUVNYY3BTZGlUbkczSzRIV2ZuTnBP?=
 =?gb2312?B?VlJGeWNadUZiUC80R3dxUWNnL2J2ZXlqRFJDS3lJZm11V3VocElOeSs5b0tl?=
 =?gb2312?B?aFlPd2c2cFEydFFlbTB0U2szSnlDMUtsM1JIOEFCKzA0UVFLaEtsNEEzT2tq?=
 =?gb2312?B?TzZyNHQ5MS9NMy9ndjFyNm1GKzlhRDlqeDBpeFpzcVRBTTdRdk41UG5kb0tY?=
 =?gb2312?B?Y2tub01iMk9tOGVOMEhSV3ZBYzJUcStUY24yR0pOMjBOeHhJZkNHSHplQXMw?=
 =?gb2312?B?NjZZQ25MYVJXSUxscCtlSXBYOHdpWEo1anNPZWdIb1FER0Q0Tlh1aWdCZFJl?=
 =?gb2312?B?TVBSR3I0SnVodmxpNjhmcVBQQkkzVUNkZjZLTzRIa2M2aGxhVksrOW96Y1U5?=
 =?gb2312?B?SEpjdFJOT05wSVFMbkZuTTlwc0VsQ2o1elpGTDhPZE95S29wUnlxaDRhbWg0?=
 =?gb2312?B?cnB1ZWVGQmVQQ2ZxM25GemhWejF2U1lLejdKekxacjd3OWVHUWRRV2ZZaDN1?=
 =?gb2312?B?QklWWXVaVEdKYUtWcE5Pci9SazJuQVpZNUV2K3VvejArOExvZVBCNXRTRG56?=
 =?gb2312?Q?5jCS0fkTJxnA17FslfNeD9s7+LlPnuPBM8LzlWjcyUeXEA?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?V3NqNkxHTm9kbUp6TDc4SndTU0xrRHVFZ2pMZlFhaUlCZm83bmxSMkRibUta?=
 =?gb2312?B?ZCtSTXhvTG5nUjdpZDFqWVNVN1YvamFKcERCUkdMRGVwRGxwdGJhWmh6RDhI?=
 =?gb2312?B?WjZ1SXBQVmF1bTVteFcyalZVYStLWlZnVTNsSmFsZUUxODhITUVSQ2xOS0sw?=
 =?gb2312?B?aWFCcU94ay9GZ0F5V2NtUnhDVXdYdzhZMlkyRDBTR0s3V3ZXMDBtTEgveVpX?=
 =?gb2312?B?LzFGdjVQaTJnTWlrQ2RURUZKUlp1SlA0dERZbGd3eDNzWUQ3T1FoZVMxUWpj?=
 =?gb2312?B?R0RBa1RVdElMc2xYNmhtZHFyeE84MGtRcVcwKzVlTjh4SHRrVTQ2eEZnUHJH?=
 =?gb2312?B?SUVjblB2a2Z1bWltSjRPZE0ybk1hRjN0a3RPSExyNjFFMXlTcXJ4dmsvYm5v?=
 =?gb2312?B?c2x3QmZrRk41OE16dXI1YXBBMmZtZDl5Z2NUNms3ZXF0U2UxaFg2ZVkrWHBM?=
 =?gb2312?B?OEVOZG4rVjFrM2FsYTIwejZZYnRzN0ZJV2kwWVZTemE1MXZVVGV3MDd6RlVZ?=
 =?gb2312?B?RDI5V3dLQVJtRHVEQWdvVDBhb0FrZTk5eDRqTDNFVW9tVjJ4ZGJ3cloveWpN?=
 =?gb2312?B?VzJJOUVGRmxNS3QwM05tMjNoMjJCZWRGcnpVZ3kzRjBJdCs0M0FFQTBYczl3?=
 =?gb2312?B?bGlCMHZHMkxVVkFlaUxtYS9jaG9SNjdkbTJCM3dpN0lmam1aREtkdCt3Z3JL?=
 =?gb2312?B?eWNWTXkwdlJVT1VQOTRpT3dtcVZGREVKb29UV3pISUc0YU5wZFhzeHh2QWNF?=
 =?gb2312?B?ZUtDckdCRWVrVkxFNU44MllEazB6QUlyNE03ZDMxamFLb1dCdGNYTC9WR1Fo?=
 =?gb2312?B?SEdEbTJWRGd0cEJSUElYbmpBU2hwcTEvRGlIeTI1UkFBcm1IWmk2c3NFS3Js?=
 =?gb2312?B?eTFjUzRRc1FpRERuMlp3K3R5UkxtK1p1OC9EdlpXTWMwTldWR3RzQVpGcmlI?=
 =?gb2312?B?Tk05cnRQQnh6ZW1CQytZYS9rbnJza3lHb2ZXZTlsK21SRUdLY200SUtyMlZY?=
 =?gb2312?B?WHNCWW1EZ2tXUWo3bGlCWTRLVjhTQ1liVDB6Z2ZFeXRJVU1WTzA3MmhadWFS?=
 =?gb2312?B?Q0kyUndLQXJoMXZNZ1BnaW1Fb2JpeHFKclI2UHJZQy9JczN5anMwWlFxRTZ3?=
 =?gb2312?B?Q2NjeXJuelQwNytFUVNxcXlUQVBXT3BoTHg0YWo1UEtBemlBeXExV0ZpODJo?=
 =?gb2312?B?MldiN0kvWEQ0UU5kZkhndGkvNy84THAwZ3FvUVlLVGZ0bUFmVEp1VFE4SW12?=
 =?gb2312?B?NkhtSzlMN2JOSlhuMXhYYnovWGlNUHNhdnJUdmYzeitoR0NSNEtVVWN5aU1r?=
 =?gb2312?B?SDJabHNtNTRFcW9kenJ3SmJVL2tETU9pdlpvQUpTcXdRcE5DK2FzTU4xL1Nr?=
 =?gb2312?B?cHFaVkF0OVlxcURzMGhRWUNWb1lOZE00cUh3aTI3ajZjUXNhcG9aV1ozdkxu?=
 =?gb2312?B?MTJVSjVvaVZDMER1RUQrdXpVbjVwcEF5VUJmZkFVMGF0WjF2K2tkMXNBZGph?=
 =?gb2312?B?WEdJdkdhRkg1eERlb2l1OWRsOWMwZ2FObGRlWFdleVlzdVZtNjIxT3h5R0Ir?=
 =?gb2312?B?Y0dlVTlvVDBPQ1VKTDM1dG90QlllVWtOV2VWZnFmd0dXeDBkNmVJdFozU21D?=
 =?gb2312?B?WlZSUlBhUmRCTlVjRWlkcjJzK0xqTG9vUTIwTTN1ci9DT1l5TU0vZVQ1N281?=
 =?gb2312?B?VXA5ZnNaeFMyUG10RDBmb1gwemtqT1YrT3I0cnlWZ3hJdXhPek9uam5qMGdH?=
 =?gb2312?B?elFtNXdSV2VYR1hoL0JtZmgxS0lKdWk2SFNBZXpnK2N1K0lodXMybzRUQytp?=
 =?gb2312?B?SFFGZEV0U3l3MTJPbituUnVWc2hMaisxZlhTdGJaY3JpTVBhU1pVa2tCSDFW?=
 =?gb2312?Q?+RQZVhQBinPjb?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 590353f0-27f5-417f-42a7-08df56d6d0c6
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 16:01:13.5495
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR20MB206993

bWFjYl9wcm9iZSgpIGFuZCBtYWNiX3NldF93b2woKSBrZWVwIFdha2Utb24tTEFOIHN0YXRlIG9u
ICZicC0+cGRldi0+ZGV2LApidXQgdGhlIHBoeV9leGl0KCkgYW5kIHBoeV9pbml0KCkgZ3VhcmRz
IGluIG1hY2Jfc3VzcGVuZCgpIGFuZAptYWNiX3Jlc3VtZSgpIGNoZWNrICZicC0+bmV0ZGV2LT5k
ZXYsIHdoaWNoIGlzIG5ldmVyIHdha2V1cC1jYXBhYmxlLgoKQm90aCBndWFyZHMgYXJlIGFsd2F5
cyBmYWxzZSwgc28gYSBXb0wgc3VzcGVuZCBjYWxscyBwaHlfZXhpdCgpIHdoaWxlCnRoZSBNQUMg
aXMgYXJtZWQgZm9yIHdha2V1cC4gIE9uIFp5bnFNUCBTR01JSSB0aGlzIGRyb3BzIHRoZSBQUy1H
VFIgbGFuZQpyZWZjbGssIGFuZCBvbiByZXN1bWUgcGh5X2luaXQoKSBsb2dzICJwaHlfcG93ZXJf
b24gd2FzIGNhbGxlZCBiZWZvcmUKcGh5X2luaXQiIGFuZCByZXByb2dyYW1zIHRoZSBsYW5lIFBM
TC4KCkNoZWNrIGRldmljZV9tYXlfd2FrZXVwKGRldiksIGxpa2UgdGhlIG90aGVyIFBNIGNoZWNr
cyBpbiB0aGVzZQpmdW5jdGlvbnMuCgpDb21waWxlLXRlc3RlZCBmb3IgNjQtYml0IHRhcmdldHM7
IG5vdCB0ZXN0ZWQgb24gWnlucU1QIGhhcmR3YXJlLgoKQXNzaXN0ZWQgYnkgQW50aWdyYXZpdHkg
YW5kIEdlbWluaSBmb3IgY29kZSBpbnNwZWN0aW9uLCBwYXRjaCBkcmFmdGluZywKYW5kIGJ1aWxk
IHZlcmlmaWNhdGlvbi4KCkZpeGVzOiA2YzQ2MWUzOTRkMTEgKCJuZXQ6IG1hY2I6IEluIFp5bnFN
UCByZXN1bWUgYWx3YXlzIGNvbmZpZ3VyZSBQUyBHVFIgZm9yIG5vbi13YWtldXAgc291cmNlIikK
Rml4ZXM6IGYyMmJkMjliYTE5YSAoIm5ldDogbWFjYjogRml4IFp5bnFNUCBTR01JSSBub24td2Fr
ZXVwIHNvdXJjZSByZXN1bWUgZmFpbHVyZSIpClNpZ25lZC1vZmYtYnk6IGx1bmEgbGl0ZSA8bmlj
b2xlYmFybmVzNjEwMkBvdXRsb29rLmNvbT4KLS0tCk5vdGU6IHRoaXMgcGF0Y2ggc2hhcmVzIGh1
bmsgY29udGV4dCB3aXRoIE5pY29sYWkgQnVjaHdpdHoncyBwZW5kaW5nCm1hY2IgcGF0Y2ggIm5l
dDogbWFjYjogZG9uJ3QgZGlzYWJsZSBhbiBJUlEgd2FrZSB0aGF0IHdhcyBuZXZlciBlbmFibGVk
Ii4KQmVjYXVzZSB0aGlzIHdhcyBub3QgcmVwcm9kdWNlZCBvbiBaeW5xTVAgaGFyZHdhcmUsIHBs
ZWFzZSByb3V0ZSB0bwpuZXQtbmV4dCBpZiBwcmVmZXJyZWQuCgogZHJpdmVycy9uZXQvZXRoZXJu
ZXQvY2FkZW5jZS9tYWNiX21haW4uYyB8IDQgKystLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0
aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5l
dC9jYWRlbmNlL21hY2JfbWFpbi5jIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvY2FkZW5jZS9tYWNi
X21haW4uYwppbmRleCA1YWQwZTMyZTIuLjgyZTBjZWY1OCAxMDA2NDQKLS0tIGEvZHJpdmVycy9u
ZXQvZXRoZXJuZXQvY2FkZW5jZS9tYWNiX21haW4uYworKysgYi9kcml2ZXJzL25ldC9ldGhlcm5l
dC9jYWRlbmNlL21hY2JfbWFpbi5jCkBAIC02NTE4LDcgKzY1MTgsNyBAQCBzdGF0aWMgaW50IF9f
bWF5YmVfdW51c2VkIG1hY2Jfc3VzcGVuZChzdHJ1Y3QgZGV2aWNlICpkZXYpCiAJdTMyIHRtcCwg
aWZhX2xvY2FsOwogCXVuc2lnbmVkIGludCBxOwogCi0JaWYgKCFkZXZpY2VfbWF5X3dha2V1cCgm
YnAtPm5ldGRldi0+ZGV2KSkKKwlpZiAoIWRldmljZV9tYXlfd2FrZXVwKGRldikpCiAJCXBoeV9l
eGl0KGJwLT5waHkpOwogCiAJaWYgKCFuZXRpZl9ydW5uaW5nKG5ldGRldikpCkBAIC02NjMxLDcg
KzY2MzEsNyBAQCBzdGF0aWMgaW50IF9fbWF5YmVfdW51c2VkIG1hY2JfcmVzdW1lKHN0cnVjdCBk
ZXZpY2UgKmRldikKIAl1bnNpZ25lZCBsb25nIGZsYWdzOwogCXVuc2lnbmVkIGludCBxOwogCi0J
aWYgKCFkZXZpY2VfbWF5X3dha2V1cCgmYnAtPm5ldGRldi0+ZGV2KSkKKwlpZiAoIWRldmljZV9t
YXlfd2FrZXVwKGRldikpCiAJCXBoeV9pbml0KGJwLT5waHkpOwogCiAJaWYgKCFuZXRpZl9ydW5u
aW5nKG5ldGRldikpCgpiYXNlLWNvbW1pdDogZjE5MDgyMDg0ZDYwY2FjNTMyYTFiZTg0YTlhMWQ5
NWZhZGM1NDE2Zgo=
