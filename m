Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796226611;
	b=fjZ6j3Fp9BWiCV4reBpRUswyekBcuZLXX0FEvmOsetbb1Lf91s2aFe7sDVzp7iQWj4kB
	 ZROWIDy9aCe9QKMLEtw3bKjDafkoUEKFItHLMhiKs/Oq/nAwlTO9wL7orqN+dQzpzBdvM
	 ts4SRWiJPWfgv/6/mPLgKi+jZ5m60bpWIUS9SCI9FpSLCx5t5H3BAvAXuOok/SlCt8LWf
	 l9V6RzmDY+6T1FGh5xGGvBHMn4X0cTIi3/nKFMfPpj+NbWAPk9z0H9kO+oh1LomTmu1dG
	 zTe3iG94vLgWTSqYY+UZqN55ibvCZZWls9HJTPBLoFEk+7a41ngVv515UxxB6IsQlVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226611;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=eeaREfGHRNhQXuYv6l/gFtlLFGfGBV2giX2aAh1Dk58=;
	b=zmGkwFbyUvVFwPT+QEzBNourcZthM6rV+0VhJYt+S1RepoAY59sJMbh+W5DI975D0Z+l
	 85RbuX9YHU/g/oUGbiYZKkLEA2ZvIwXGpMR/bdFDiDTYlYIs16HeiWVnInamIjCjUQNUA
	 ISLRRNpUmMAn8HV8NA5+4Eif/8Nz9HDjEaz4vA0p925vLHe+G0BlSmgeChaG8WojV7SI7
	 v3iuq/IeNRAQehaVIx3s/Or/c/gc56a4whHmogD4gOiHj898rLoKmUjCtAVnKddBfaH1P
	 no2PANWGAq4N24+Ljw0Oc5x8R2pfa2SFiAQjfvYuQuRouUyRLf4rYEfJaJlEmpLH+tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atlr-engineering.com;
	spf=pass smtp.mailfrom=atlr-engineering.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.138
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023138.outbound.protection.outlook.com [40.107.162.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E962606A322;
	Wed,  2 Dec 2026 15:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E962606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=atlr-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atlr-engineering.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YhB/1+/HtfBzOqS07JTznBgyjPlnqA6Mz8kZ2IDDlK2aKx1z76EsS6nouez+ydlbB8ltSQ1g8j5KzGRynHyFM4ez8cDPKIMAXe0nEVYLZQcHOiIzAFRs2BEJNXr0ZPl/DtWIbw1rtS74ACHf7/ulSv/MpXw0Zm9jDTd7J2nVVxJEQUgiJZEst1He5eI7h00XADt7UzbNiGvdgn2Xw47F9Bmn+FdTI252LallziLty0axnC8zPZhBcC1mwmm7t2IjIjznEwMSg1VVj5brNyDyQCPkormzDuvmmwWuHqaOE/4JHor2i5+v1hK/2pOTI+lmpEX6KpAwuBc5l2jnhihbag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eeaREfGHRNhQXuYv6l/gFtlLFGfGBV2giX2aAh1Dk58=;
 b=SYwBOBPi6IZaAQyLPJyrgEmBPmkyUhvaxSA6RMGkD/tua6OfVTQWAsJKw8GyrfJOe/Hjzw0KcGcf5XEmffW8n82/i4IWzHil8H/vaRyeaHHuNvmUJFsmmQLfj/4UPYBNGlHs+5l5rkh1/SJExT8wEnslEJ+VRSU/N/CVRRFl/UEo1XlLL3jBkgpOQO6LRbYSVtjc0QiEEzYkD9M3lojOzPf48E5e25G3PYayP73uhomKV3e8tGHxEue2Fh3SO9ugFqV0ihNO+ximD2HfRPi1XDqiqojbBmNMRThU0FNngo+KdUv+6vRdbvYlnT36sF8wrsJLFr9uT22nFaqA/go0bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=atlr-engineering.com; dmarc=pass action=none
 header.from=atlr-engineering.com; dkim=pass header.d=atlr-engineering.com;
 arc=none
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com (2603:10a6:800:1b1::24)
 by VI2PR06MB9134.eurprd06.prod.outlook.com (2603:10a6:800:21d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 15:50:07 +0000
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704]) by VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:50:07 +0000
From: Alexandre Rapaille <arapaille@atlr-engineering.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Bjorn Andersson
	<andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa
	<abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
CC: "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] soc: qcom: smsm: Don't log an error for hosts without a
 mailbox
Thread-Topic: [PATCH] soc: qcom: smsm: Don't log an error for hosts without a
 mailbox
Thread-Index: AQHdfayBDrDdZMhIOEmkTn8gPfhkiLdIG6GAgABWw3SAAXV4gIAABQ23
Date: Wed, 2 Dec 2026 15:50:06 +0000
Message-ID:
 <VE1PR06MB7086C7E2B9CBD8B6E5812AFC854C2@VE1PR06MB7086.eurprd06.prod.outlook.com>
References: <20261126-smsm-null-mbox-v1-1-f6c6dcc2a3bf@atlr-engineering.com>
 <b10691b7-d191-4067-ab8d-bbab2885a7d1@oss.qualcomm.com>
 <VE1PR06MB7086AF2704E5A68CBC5FBE55854D2@VE1PR06MB7086.eurprd06.prod.outlook.com>
 <ea2b85e2-5fb5-4fc8-8395-34be9ef2c9fd@oss.qualcomm.com>
In-Reply-To: <ea2b85e2-5fb5-4fc8-8395-34be9ef2c9fd@oss.qualcomm.com>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=atlr-engineering.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: VE1PR06MB7086:EE_|VI2PR06MB9134:EE_
x-ms-office365-filtering-correlation-id: 84f3ab9e-de9d-43e2-0b81-08df508bf02c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|10070799003|1800799024|366016|23010399003|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 ULUYEzelCPyfnJqO0FUA/sIKhK3xWP2OJ/V8Ip/l1p1pvpXQ5ZYRQEK3IG19vpQR32z72YZXQR0LH0ZHoX88ElmsnZc1UJlCZNtefMNPP3Ve3OsjT9B/Mt3A7RBVlV4+cPaZ3COFwNQef5ooRn/EMF6CZiITV4OdpIVl8MKtvgmprNhFEzzIdrbN1+yiDYihVqVvC6W7fnOgetukXwxjSy1/9JjEMyhR6emSxhvtWsvGlEwwdxlZDcWNCgl9n5n7Nk7KyIhutD/RHxGNFr3v6kNgyelrApebkuSwXvBbuFcEeFSuzAecOI1ZghswWqPmshdaNP4L4Jf5VqrDtQYRnix2X/trLuxJ6FD/xPvVDVSByD/nBM3HJDfqMxZN36lxUMVo8zlSWK/TjlsJb/44Cuf7eUmYIvNQYiE+hlF1suTyeyuGw+dA64qdMXNEfYvUlQ6ub8IWAKQZ5Hp2P8kRoiWPIv8DbJEehE10o3bpt5HjxdAZk25y9WyUmxyLuCm24d4OjQU6W6qU+ph2Uay7kKqECHpmg5258zEeJUpkiwsnMf2jlAVnxx4MAojxOfeWM/QptqO01juqgK+xW9sgd4zorf/+OZ7j+yqIu3hyx/o9U3dxva+pmDWqLqpkouHVAl6C3FoCJ9fC2Z+6KCE+/8csz9pWOjnzBTyOgSvFAdVdSGYYFVkGAl96T7aB6beYuZsXcjgdYT9J9YT3pbuBe19SBCMPa3rgcQSROUnG0Ew=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VE1PR06MB7086.eurprd06.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?rtNCRIBLxh6APw/Z1ArAo4gxh1Y/FhWe3FFOPHxtCEaTeXuctQS+cN0Ws9?=
 =?iso-8859-1?Q?5VAQPcDQHD5ZnoAFnhoUJ5Bpuf8sAhebAKB/gjzkxJTXOUxd+YPF3lgMv7?=
 =?iso-8859-1?Q?QSPH4DLM3o2eqkb8lWL38rXCKZnHw6XlqjKQAPrGm8iXbY9fPyswI4mSf3?=
 =?iso-8859-1?Q?CuxZ35NXfAc6GzHsLadiYcMRliUpDVG+7qvtfD5I674YidLqOpnQ1ZW+JX?=
 =?iso-8859-1?Q?EZsBtkqA2Ou+dZ99kX0l10jmQX+E5mSxsWXOvuMEmL9CInF0YARuTD87AB?=
 =?iso-8859-1?Q?xQfvOUnR8GJBMwk1x7d2QgDUB++dxTN0/PoGLPTZHBnCcQkjjsvdkijgk2?=
 =?iso-8859-1?Q?tQMXfKddS6Ps1L5nYJ518RkXrQQf2GLQh98lK/hwcVIszcSJYtWReuuFmX?=
 =?iso-8859-1?Q?6ysWX30ow6TVIWfCiMdkzicYIB17mXmuUa3+Paz3wB/saVUY2GwqeVaxPs?=
 =?iso-8859-1?Q?odyuWc9w8LDzMtf51y85Z9W00xAv8A9sH0CzRgly/CMkJVNWqt0b7RStGT?=
 =?iso-8859-1?Q?zowdy3+YTT2Qnvb7v7DhdV11EJtzYP4rR/+4D4SkuMIjV+UahebP0R2i/w?=
 =?iso-8859-1?Q?TWT7RGW5xb6wKf7AhPYxBNqxGFufVCQvE3vUJ24TLkqyNnGIS3s2gMsyaR?=
 =?iso-8859-1?Q?EsAvsGOQJ8maPE951BkDqplNjHS/LAfYA2u3N5Ji44w1V0uut8+W+4pxCa?=
 =?iso-8859-1?Q?kqRMRma6nuITErYWtDc2VSRmXHO4Tz+8Vd7LJNcfoHjYiOLbbVKTiVbSBk?=
 =?iso-8859-1?Q?xajDEgHnx5/POrGlKmvy4eJboWa0j8bm5CwWTnbwSLG1VqHRw/wiyzZcZs?=
 =?iso-8859-1?Q?iXQwI5XV56Urcp0wwawlQkcBbAJF76a5wApTBT09BiEAG42wKa2Ys+HljN?=
 =?iso-8859-1?Q?7wRbNEYFRfNuzd0bMVchZ+DIzJMqqWZVJQA7FodW8QFaUZrd03GvA6Lfls?=
 =?iso-8859-1?Q?LoROEy26mimlFv5Nr32YySWVUkSWCwzOt84n+CP+mSWlUBkXPZjQRTsfgV?=
 =?iso-8859-1?Q?Gp/Y+LrNKQoJtYC6OcyP3VxXO/V2iQ4OI6RvxNu6lxq734IBR7dY3mr7Sd?=
 =?iso-8859-1?Q?ZRZElYvdH9dZ/EwtmsdEz7L77LLsdY5LXtk0oFWRxdB1hEAPt8eyDv1s/L?=
 =?iso-8859-1?Q?ZZkv00ho8Qb+JZ4wSbVnS8kjJ4CtHFNXEpTeTifKDDp5wCjyaJHlzxN23G?=
 =?iso-8859-1?Q?T2nwnphwLJKeTb7VgGn9Jlrf1VEF4ofRRci2OrQ8kSjsmmfzJC0dOjqkVj?=
 =?iso-8859-1?Q?buGXwx+qbV+Wg2tK6oWsb9BcKBMLiSjI7WRDoMpAAWN3LoX7nAXs4tc3mB?=
 =?iso-8859-1?Q?IDuXXr1ohbdGDtlilmzO5ykfSJnhMfgEToFL0SvvRJ+jP6lJdkQS3n3nUZ?=
 =?iso-8859-1?Q?EJ1/rTdq0AV/hvbjaqWdIfWKCqr+1XBRQPryGx+LRkGZzNtbYnhlVpg25W?=
 =?iso-8859-1?Q?M0yE/TIXIGw9QM+pb7j4wpovsarkl7TFNDDuuWVk95EgHkyuYNsK4UhQr7?=
 =?iso-8859-1?Q?EbgBOK9FIQfbPF9KLRdk/Y8FtqtB9Uk4vqWv7dMUM/pmAiej4Mz/XQ+UM6?=
 =?iso-8859-1?Q?iQQWNWo5P2RDKRT37UenPG2L+89Nf6qYOI1SewQnxoOY47lyt1naeEA0E6?=
 =?iso-8859-1?Q?BbSS4IDMIATqVzsWkxH0AO5qk5R7XbZpmOXeRN/JasBLFJVLkpuKIn9Hz7?=
 =?iso-8859-1?Q?PvG8JbU2N4bdIQQDIVBf6Acgi2k9bqNoHtjLWAUr7pc7b+FuYl+VIqZc8B?=
 =?iso-8859-1?Q?fqCd0SKZju1kR13vHfse24ULuC58ofPY+/cmvLZHAwDRYLrNEBbDrgcP7W?=
 =?iso-8859-1?Q?Joq7OPktCoOyirsv6BwkHwZeUu8MCFKEAB1fRylbXjvAOgCre/I/OHQUc1?=
 =?iso-8859-1?Q?tf?=
x-ms-exchange-antispam-messagedata-1: aB67IFkj7aHLl7Z9JzSAGdqqxTCXjgzPVOk=
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: atlr-engineering.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VE1PR06MB7086.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 84f3ab9e-de9d-43e2-0b81-08df508bf02c
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 15:50:06.9386
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ba695f87-644d-4185-a9a0-94d2dfd2f6c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Up5yjqzdQft8V6jYj0PltkrTIFplxSh2/QaXJVVK4O1TWlG3gNMEkkPyCw+4CvjfmzWlx5QwbCKTbCZa1Z6tDpc0SfcYpsJa680kdmgCLdM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR06MB9134

>> The other option is to make that dev_err() quiet for -ENOENT in the=0A=
>> mailbox core. That changes it for every client, so I kept the check in=
=0A=
>> smsm. I can do it in the core instead if you prefer.=0A=
>=0A=
> I think something like an _optional variant in the mbox core=0A=
> would make sense here=0A=
=0A=
Agreed, v2 will add mbox_request_channel_optional(), returning NULL for=0A=
a missing or empty entry like the other *_optional() helpers, and smsm=0A=
will use it.=0A=
=0A=
Thanks, Alexandre=
