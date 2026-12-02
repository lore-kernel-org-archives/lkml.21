Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796204451;
	b=4JwoLnK7GYfECe0lhAmbyIX2fnIUYkv9lpgeDpJFR5fF/c4ziROFSB0K37BpfRH4gyHL
	 /5gxTmTASR/aBlOYiW4H1ohZshVMZi8mf987MP1IHlOGeUVDI891vvP2fRUiepXJ5Xaw/
	 CIz8w4K0MXvsqUgzqxN4eK9o2cY6TrHoQxNQzuWAno1ixHervy0lpcHTzHsYw2wcN9gyV
	 k5+f3SaoTFtURNfR0/6EBjs2wFJUXMkwsYj6hXmjQ5c5pn1AUy/wsdUER0R6mASUU/KZB
	 hR1h+BnV/s8EdLClPcWRbuIqBIq0U+Ly7twULcc5zJQTfzTfTTIQeQ83vGHcIvXH5ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204451;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=grevAVL70Z6u3kq8P7i9ZMWchtbEO8RRpJ/IlZDmM8w=;
	b=e/aRJbZIexysegQ85zctXJbsiDcwLrAva03CiXGbnciVAc5MUJuqT9SzWoposSf2QJc1
	 3lBhS0Ana0WmdKNshtwTjzSNTFQAaIsX4DJbz8SpbD8L1/MYx5Tkbg781XSZ0zqTLI3S7
	 9eJ8oKtF8bRMJJzDZia7hrCZgBL42vxkm4HbFWK7xPg3svPF1bAEwHyHS45aTSFgev2/u
	 PLM5fyWmToWopR+NAaWp8eqZaxhJKdX2Oo2NHrjflmVsHdQ7tEOJYcCHMTTbq3/ECvFwu
	 TpEhGDOYAPo4dFsiiTsu7kNtmnwu87G/bFKE5x381JD+MBhBJ/3g3XWqMzl/IeSBXIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b="hjnkw/N/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.24
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011024.outbound.protection.outlook.com [52.101.70.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A879606A31A;
	Wed,  2 Dec 2026 09:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A879606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=hjnkw/N/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vf/kc+BpFONMCUd7htvtDypAjO8JhaOb/vjAgWvmx9/+kjIr2ZcYLMDLMi/alsMndaxGLcelcyYdEyfv/AxRp1veLfl+pB2pqFhCwIYa/uJKNgM6R8dEY+z5uBZ8/lvf2cO0vl5eNvjNCtvXebP30CSNZQacEJrCyDgNzfdgtMm2+LuDC97b4SjRTlEm/TGvTE3oXXbd3zbMMsKHhqx5Ch0pnFR2KGTxeBtzL78GFN0Rv2GET9uUTAu/uV/8PxWo6bf7t2ZGF1B5f5mnBhNAmfyxCk8EefRWt69STC66dnjsBWo+H+l29QBo59luqXQjACKjrz+PONvIKSNIz8BGyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=grevAVL70Z6u3kq8P7i9ZMWchtbEO8RRpJ/IlZDmM8w=;
 b=I3AkK+696kCC6jOVk1ZawlW5HhznAGXN8jglNx7bEMFYKHh8jLEA858E1lOc4lHiaCOsMnjGvn/wgm2raGpgaq2Kq/z4XckIMwjtqT3APPWLOjF3JN5dMlW4sIEeltLMh5Jizfd6f2CIvcQXEhkwLKWZFp1GOJIvxCizZFRcisyJiwK77GE7ofZTdp91/6H6mSRVbUrpCclKWZ8F7I2GJisWlktiWRFQMOdPj7Szwj4xyp1F3LKOFDhb6iIWwenVVHLr6QPG/pguTWvYkz/6SSNPplhcMoH3z4n/IoVaKgcmaZ9VBrsxSe14ZWm+VZP8AjIUzPXbDuUlPghqWoe9UQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=grevAVL70Z6u3kq8P7i9ZMWchtbEO8RRpJ/IlZDmM8w=;
 b=hjnkw/N/fKBai5aZzJvq6jD2aTH2ZlTrOy70lg/G0dy7OJhY2W0WgCrJFoNz3T18JMSW/gJKwTSnxDXo+AFlGmsRDTP/oarWiThMZKg9B0jhCbx682JiLAYDCTquJTIiNxZiX8yvksrkWaaC43q0p+3Ye7cT0HdHz/4nqrKB/ziCrrBRhwRYgV0kFsx8movtxmO+yMtEXZdDlxNRsaqIru0lbsZ9C2e55JYPeNCmaswO/5qRBhYBuNrCgF1/+WLhModO/TLJUbSyrLA7Xp7vVIWtnE6jnmSXm8WcZ8ZR2FKZXYOa+bnlZjsEb/OqJKtEbbtyAQrWFbJOBNcFWA2WOA==
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by VI0P189MB2686.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 2 Dec 2026
 09:40:44 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 09:40:43 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Andrew Stellman <bugs@stellman-greene.com>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Jon Maloy <jmaloy@redhat.com>
Subject: RE: [PATCH net] tipc: don't set SYN on multicast from
 connection-oriented sockets
Thread-Topic: [PATCH net] tipc: don't set SYN on multicast from
 connection-oriented sockets
Thread-Index: AQHdgBDKDG+cdC+980K1PX22aG0Rq7dGxoIhgAAYEICAAlPPEA==
Date: Wed, 2 Dec 2026 09:40:43 +0000
Message-ID:
 <AM7P189MB113758F3A5B66BBB194BC815C64C2@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
References: <20261129144901.90934-1-bugs@stellman-greene.com>
 <AM7P189MB11375DA66F9F1585FC19B774C64E2@AM7P189MB1137.EURP189.PROD.OUTLOOK.COM>
 <20261130172219.69694-1-bugs@stellman-greene.com>
In-Reply-To: <20261130172219.69694-1-bugs@stellman-greene.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: AM7P189MB1137:EE_|VI0P189MB2686:EE_
x-ms-publictraffictype: Email
client-request-id: 7de92f9e-13c2-406c-bea3-c5e24b67f6ac
request-id: 13d809af-622e-49f0-0771-08df505855eb
x-ms-office365-filtering-correlation-id: 13d809af-622e-49f0-0771-08df505855eb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|376014|7416014|4143699003|18002099003|6133799003|22082099003|56012099006|10067099003|11063799006|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 TvCUyKQ42eLA2IGzigA0jtHy3csYOIg79gb3gLCIT775I7zpUdbVU7fVX25nT+0KQ3TFnfofXhTApodg9az1idAbYBDa6iikPmJ5h9pZPoXGs1NDEh+E79+foNHmeRwIHLSj3ZV+rnge8dYgT/E5Ke5lkdzOCFIrD1Zq/xfJYtWlKCNk1NoZytFkQRayNQ8lWz1SotOIHeTvWowW37nbZFz1L1m1Mx9yac613w8pZ/sG15meW+h38lN3lXhW1ZhehcfgeaNs2Nxt3M+E7Z2oDwjyZ8JVhFh8nkl8rn9VBnFge9zjTA6swvGi9/H/TSIBfXUyifK1v4vbjv1Zb0/t/VFkcAdCcA8v8UYJZHfsWO+Gn/pFqxZOUL2jbgN4jKBiN25qdLE6MxqzjCua2WMABnArlzyNHzyHhZp9KU0jTLgoiuIIUUzFpG4ELr/LYlnCsp5AOXpZ9+OqRJmrqaXfQMrVoIfx93+l6nAKsHS19dNKXPq952hdi2f28o9PzSk1t0ALnm/CpW5ZG8N4qjZirE5fd5MxufflsCgH91jmhrX8ShH3Yls7inFfUIPjbr1+kRhR/0DHQU0JtjvBTQwCLaXjvm4GPllAxcLM0u1qXyq4CzOEtNJL8/BP++P1gf4ernM6xLSep0O38r9EzbcpZuIEqG3BoNr/yQvX/USyUPA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(7416014)(4143699003)(18002099003)(6133799003)(22082099003)(56012099006)(10067099003)(11063799006)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?hrtjLn+k/KmOWvlQENeA+Q/Xz0FQt2S6EFVKldNNbgbJSAiUKnDmScIndd?=
 =?iso-8859-1?Q?EBJ7aqMAFDHSWV2W079cMEqMcTP5X7pVoZFMNIoxFYIX512ShvwaVTfiRr?=
 =?iso-8859-1?Q?0H4Xz5abKdiXddqSOYPtCcC15U0pIUqIqugo1epaHpqoO4YUsUkaphtore?=
 =?iso-8859-1?Q?k5G1XopJpD1SiUvvePBV+8v0Bx3TlZYL3c0A9J5XH+oWNLwTDUtZGywzNa?=
 =?iso-8859-1?Q?vAZf6GKToQghdiQbtFQj/wivxfcjc0OKqZ5me7AFHgVUnF3x6ceP2Emi9A?=
 =?iso-8859-1?Q?MBQic7UXRFm5djwgZ9K1QZQf7Aif690Ns5eZTaztQdws0CM7OdbU/pDJTI?=
 =?iso-8859-1?Q?YRas3jikCTHTJETFfCh0pKDOexw6aKC7WouT0qeP3YDdUIelUw0jiMSWif?=
 =?iso-8859-1?Q?pai+e8NF+CCQ6c60npwHwCqTRYTZe52SO5O8mpgoZ2HVJcqEXdlnz1c+wc?=
 =?iso-8859-1?Q?6dUJj07S23AYM1H8Cmhq7zeA4UysloUsiln7deCMLsraeiXOh/yR3KHs6z?=
 =?iso-8859-1?Q?6HYjAo1/5Dg1m8ozy3UkIsVEQ0g7LHHsMk2754svKKgARiS+t5TZDdHay4?=
 =?iso-8859-1?Q?qG5/qIzUki158QpbKKR5OmsZMn/o3ZaHRtH+SpQlpqqFd1zd5iv+jpyLHD?=
 =?iso-8859-1?Q?tHtBUW0qwEQdPuNHC4xCqHNEpyqDricwDn/WgRDA56UUjW0uZgsczeLvnM?=
 =?iso-8859-1?Q?7l6W5NgUw5JLnm9OTPetCnwQiG1N+O3kyDa5mBFYroVZ3V7UX6gp8Toepr?=
 =?iso-8859-1?Q?x0vOmuXTbt2DD3oawVgHn1gyP0GqBc7YLuSqC5B9E8AVl/JicHWrcQoc3I?=
 =?iso-8859-1?Q?vLT4J76WHKc6snMHVSLnanTGYrWfm2kVaE884u9BhMm7wU3OXE/ITLY+Uw?=
 =?iso-8859-1?Q?TmAIqwCoUtN2fEcWuytt9TdU5zbetiqNvK2av3P8ZB0cawkx4vwF2BR9Aw?=
 =?iso-8859-1?Q?L9LeuiL7WgXysd0x01RX0RX+6KfM9i308ScbKHctI6X4vuZ+M3qoU1heCW?=
 =?iso-8859-1?Q?My2YoYJ9nIWVWxlq/snfgi9dQYH4H+jOWFKeicJni8rtignQW24N6WdzU6?=
 =?iso-8859-1?Q?czTtUUJSp5poO66qIIiz2mpqQm+N0YJGw1dh7Mjep5+DXY+bFGxGa1G1Rw?=
 =?iso-8859-1?Q?3l1nxlEf2iboDfimJVu3/oxZvBQmDfPPLdrMBbwMcdvTyrs6MAqDCOFv9l?=
 =?iso-8859-1?Q?CYOEi4ADAsITGLIu4E888srNX0ZfbMKCQAoRD3EF9z8howMmFsggDTmPVn?=
 =?iso-8859-1?Q?m2arkideRCrVw/fALksYPl7QYtCLdwXI1XJfzhadFFeWA3ifXZXZTa+83k?=
 =?iso-8859-1?Q?f725TFeUOsA2Vpbp5OGmvknspZHaFtHTBeGmsOdorrKEPprUyjsYIvqK7V?=
 =?iso-8859-1?Q?DQRT0K7EM3m+OEEPIfQ76uOfQ4EB2UCCpbmxDjsGNJzkrLC9szzdrBdh0w?=
 =?iso-8859-1?Q?7l5zjtZg/jUCzVctpXeYkCx4d0/81P1YyvFzQSQfBPvymavgZZbWFlH5MT?=
 =?iso-8859-1?Q?KxbcAlNHzAYHUzGSgbyrJeabgM10oxxfEkl4elC+AweAEhn2iEnm/nPVFd?=
 =?iso-8859-1?Q?7M3MlYzy2A3X6S3gjGTbrMDyq9GOQGCIEgvj9Q1tUR/J5CRJgMDrQbH5GB?=
 =?iso-8859-1?Q?255R+Xjbe4yjtoiEhMzHIC/PWbMzmwNakLBQtqew/BVE7T1h6Vj7Hz9JJJ?=
 =?iso-8859-1?Q?XDspyZFIUD9UVcyy3hgOiADxph2WPxn411uv8xPBDWhm4h3UdI6j5oDXtd?=
 =?iso-8859-1?Q?+MEx4Cjg4GHhYO6TcW27zRKz0vk843f5eOA7ZTK7/Fp0DFrzBNsKaA1N1L?=
 =?iso-8859-1?Q?IDaUu2POyHmSnzYdzv8iAJIfejPIu4xeTVpCCbhVOldLjtkfPz70EsPdW+?=
 =?iso-8859-1?Q?Lh?=
x-ms-exchange-antispam-messagedata-1: vQ2g15IZEqYlpw==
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
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 13d809af-622e-49f0-0771-08df505855eb
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 09:40:43.8223
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sa77om6rapds9suP3uDrvUuBhaUTJQ1BRlPQficOXfHUwJFKhErj1iO+pQeG1K5dEGR2FF8tY9BgAlsXbKLZUG7HPL6Z0eRTe9URP7o8DLc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB2686

>Subject: Re: [PATCH net] tipc: don't set SYN on multicast from connection-=
=0A=
>oriented sockets=0A=
>=0A=
>On Mon, Nov 30, 2026 at 04:01:57PM +0000, Tung Quang Nguyen wrote:=0A=
>> I do not understand above writing.=0A=
>> Can you demonstrate by using current code (what functions, what lines) ?=
=0A=
>=0A=
>Sure, this is on net-next f89726ffabef. A SEQPACKET or STREAM socket that =
isn't=0A=
>connected sends through __tipc_sendmsg() (for STREAM, via=0A=
>tipc_sendstream()). For a connection-oriented socket, __tipc_sendmsg() set=
s=0A=
>SYN in the socket's header at net/tipc/socket.c:1463, msg_set_syn(hdr, 1),=
=0A=
>before it looks at the address type. For a TIPC_SERVICE_RANGE destination =
it=0A=
>then calls tipc_sendmcast(), so the multicast goes out with SYN set. A ran=
ge=0A=
>send doesn't connect the socket, so every later range send from it sets SY=
N=0A=
>again.=0A=
=0A=
This is an invalid usecase and TIPC should have rejected it.=0A=
Please take a look at  : https://tipc.sourceforge.net/programming.html=0A=
In "1.3.2. Connection Oriented Messaging", I quote:=0A=
"=0A=
The address types used can be any of service address or socket address (cli=
ent side), or service address or service range (server side).=0A=
"=0A=
So, a client cannot use service range. =0A=
This is a missing handling of current TIPC code. I will post the fix for it=
:=0A=
=0A=
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>=0A=
---=0A=
 net/tipc/socket.c | 3 +++=0A=
 1 file changed, 3 insertions(+)=0A=
=0A=
diff --git a/net/tipc/socket.c b/net/tipc/socket.c=0A=
index c607563bb35a..1366c6a49d79 100644=0A=
--- a/net/tipc/socket.c=0A=
+++ b/net/tipc/socket.c=0A=
@@ -1458,6 +1458,8 @@ static int __tipc_sendmsg(struct socket *sock, struct=
 msghdr *m, size_t dlen)=0A=
                        return -EISCONN;=0A=
                if (tsk->published)=0A=
                        return -EOPNOTSUPP;=0A=
+               if (atype =3D=3D TIPC_SERVICE_RANGE)=0A=
+                       return -EINVAL;=0A=
                if (atype =3D=3D TIPC_SERVICE_ADDR)=0A=
                        tsk->conn_addrtype =3D atype;=0A=
                msg_set_syn(hdr, 1);=0A=
@@ -2377,6 +2379,7 @@ static void tipc_sk_filter_rcv(struct sock *sk, struc=
t sk_buff *skb,=0A=
                hdr =3D buf_msg(skb);=0A=
                limit =3D rcvbuf_limit(sk, skb);=0A=
                if ((sk_conn && !tipc_sk_filter_connect(tsk, skb, xmitq)) |=
|=0A=
+                   (!sk_conn && msg_is_syn(hdr) && mtyp !=3D TIPC_MCAST_MS=
G) ||=0A=
                    (!sk_conn && msg_connected(hdr)) ||=0A=
                    (!grp && msg_in_group(hdr)))=0A=
                        err =3D TIPC_ERR_NO_PORT;=0A=
=0A=
Thanks for your report and  reproducer.=0A=
=0A=
---=0A=
pw-bot: rejected=
