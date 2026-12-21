Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841665;
	b=n/qNLLkuSqj/YdLKpiKn8JK2CHhlsqEc0iILL6QlUiuZQaTTbcWO4Qfzro6eydIVk4NG
	 yc7I9FhA09YvJQ59RcjDcbbFnQOTaDmvaFEL3O2V3dUGdSHs9G5FUBbZ3jEoyu4JQkBFS
	 kJVZSw0lKOU0AkmmiiZUD+w6eIVUtrq0qu/79Wt2YZ7+c+woWozWAa8YlqmItgmHdChYU
	 um9glBYzqq7b8MW264NCURXLYJWU5iluwJxGL4naZIP4gCs6Qhwzv9qCuSOM18UumQRum
	 vstfWhXTy6AUQnzkS0XdJ+DEzcWI2E1GCXlNCJKxU+DIApFCpGfOLmBossH8YohdEzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841665;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=98cKl6a5XZHG1MWUxGDrMVlWGUrDMrPjicUAOX7xWIc=;
	b=4Qrl3CAuHBDbpUPPM33Q22A/ZRmesffCxlvbaGE8qrA5PE7CAp3EVaMbBd6508bQgqP/
	 p8OuRz2qEE0V0h6KXCBkn5BYxVbqv/4B+3nCwvHKrN2NMRfFRnYxMO7YzZEUQR3rvDmVj
	 j9Tb57Mhr0/wuIe4f3SUAhxeWWLnSmT5Co3VZ9iuhaFPVBHMvrfIMETFK3+1awcdEYmsJ
	 IoCdwEB9CHWhKwmU+oJr65a2r/mMElar6j3vZ0OetI+6pUPzq7adJtvbGuYQKfOE0uAB+
	 u5u2nYid/SKGM6eQgkmI9ET479aNM3AqPHRtJa9RHgWh1uDvuLqDzZPTUJa1IIWxTUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	dkim=pass header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=I+qdgVLA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.124
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022124.outbound.protection.outlook.com [52.101.126.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE416606A338;
	Mon, 21 Dec 2026 08:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE416606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=I+qdgVLA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sytb8zAQyBELch8DiJcdCZfNeSIZpxodMs+3/XsWeTVcV9WQqVFwcbod6DMpRentaH4xyUt5exv7mktSQqrTEK7N9QLMJnvZfhDY6oT9Q+3MuIKoTugxIy3YpBO9rZ960qQWv0x5Fwsz1WIa+OrvblqRoo+ILg9/LY6qtECtDI4goDf+p71lh8hXsDHEXOp2Q7ODiJaJkFqe3drLyq+Gc1ZZ+ebf4AhWGMegk3rNE3NTrG1RJxyoi5bxw4Fk39865vwsC/i7IhNi7uHN6BZ43duBBmztft66wj3IJzgCPQCxqANa3DbZ/uzuMtdaS5iWTq91H/e9/Ix9XmxGg/F06w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=98cKl6a5XZHG1MWUxGDrMVlWGUrDMrPjicUAOX7xWIc=;
 b=MxZED3ivTk0n84UYLaBwDt7iDyfUZ+a80WvmH7XEt7Qixd6ACJm7Y/QZzj4zbqj9rk61Oin7VulFi8hyleRYXJ6jwVjM/qZ0QcbqxSRCqCxDk4rc7hRnbE7yYIC9we5VLbbtipDufGC1RyoFoPrVAKPyfXUmpddC7tjX28SOyJ1PvP+Hv+LpjXm/nqCRRAnLaOvl9jXEfdcit5n6aYN/ijhVYFuBjsDNzFAfhpchzDvBpDosU2qRTbokpMOEGZpVbfN1nr8kAReU47GUlW4iESKa9CXc7+u5Rtjti2N4Fq96gnPJ39wB8gAOcjUcg3YlbgqFcO74MncJI748V2FRig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=98cKl6a5XZHG1MWUxGDrMVlWGUrDMrPjicUAOX7xWIc=;
 b=I+qdgVLA6f0XHiWKHCu/xwE1mxfXZ4weZRkeVJCnLnqEQ2B1KuCeOgRNpyl76lApI0NdzX50ReUsq1Cu9gd7JZOKC7Kvsb4nNzGKjbkKO5wTxnBrtAMxGuNTENLWo3DCv1EPKcGsc62Fe0FvHnsaoiKbqTTcAGAbNmGox/0Jhsqf8iZOGUtTm+SMGEJpOKYDS726jb3qlohgEVJv8ydUx8EZLORNIN2Q4tpxLama09ku5XpDe0HgFJniiSdB7l4um7BxEAZcVwid11/rABbYa+5zmynXUnWG2a7LWTTJ3F/RmQcPXNd6wMc5I9KEIZcMih6WzTo346Ojvfnt616CDQ==
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com (2603:1096:101:5a::12)
 by KU4PR06MB8434.apcprd06.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 08:27:40 +0000
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c]) by SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 08:27:40 +0000
From: Jacky Chou <jacky_chou@aspeedtech.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "ratbert@faraday-tech.com" <ratbert@faraday-tech.com>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "hkallweit1@gmail.com"
	<hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"conor.dooley@microchip.com" <conor.dooley@microchip.com>
Subject:
 =?utf-8?B?5Zue6KaGOiBbUEFUQ0ggUkVTRU5EIG5ldC1uZXh0IHY3IDUvN10gbmV0OiBm?=
 =?utf-8?Q?tgmac100:_Require_phy-mode_for_AST2700?=
Thread-Topic: [PATCH RESEND net-next v7 5/7] net: ftgmac100: Require phy-mode
 for AST2700
Thread-Index: AQHdhreK2Y2CKWRG60qTc7dR1OAobrdY1w+AgA5leAA=
Date: Mon, 21 Dec 2026 08:27:40 +0000
Message-ID:
 <SEYPR06MB513428FD39917D07740C8BB79D592@SEYPR06MB5134.apcprd06.prod.outlook.com>
References: <20261208-support_ast2700-v7-5-02c08cf464e5@aspeedtech.com>
 <179705014385.3148.8407308033193706076@kernel.org>
In-Reply-To: <179705014385.3148.8407308033193706076@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEYPR06MB5134:EE_|KU4PR06MB8434:EE_
x-ms-publictraffictype: Email
client-request-id: 7b5c649d-145d-44b5-bdb1-aa9580d4e5e3
request-id: 0a4e1f33-ea85-426f-1c30-08df5f3c46e4
x-ms-office365-filtering-correlation-id: 0a4e1f33-ea85-426f-1c30-08df5f3c46e4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|4143699003|5023799004|261009223027099003|261021121427099003|38070700021|22082099003|18002099003|56012099006|261022105027099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 iD2YUuoLpiXxyI/UuWwgBEI8PVDqAqRV1YWxFsTFNsgIED8DUFtA8mvKe988wpWPHYafZt4xfPp2zHbdtK4x/knUGO8s0uAZxS+VNL/NPOlQeFCFTwRYcTKjDFAbfgVwioPWebcTqi+F90+XEpsYnNn6Ubq+85ROj4oV3dMNOJtc/broEicv4V/D6kdvIFe5f4s5PBrtuO6e3F6r4uhd4XQOwq6rQeVYAOGP1IDVXpSEnErWLDRKy0RplseTAwHhX6d84QpfA98vpavOUKj+e1v61l7tq1AHGhGnDZ+GUwYhz9XhykTYx+TjZ7+ay7CUsp8uJl0UcAjVZ4F4QFN5gtRiBiy3mHHsKpEgqEoRek2SzFnA1eo60aD0cjKkye6AtgPp4h1HVIji1bIiAEiwMLtOQclPjn6Q539QMvvFxO/uI5vsIFgbHHoWKTbgALUtRBiFCkh7BNbuq8AoStQ+/2RQSYY2TtUPTm2LO80fyD015vDZC1CwofYBeuPCZ0z2BqROou+04OKsq/iaT0hiNedSp9vieXalrbS6a0FjVcdVnYr9yLln0GrAPkLt+Kn7CA7Tzs8ZSzLqHFpCj+YrkDLHgjlWfEzHfHeAnWqd3YWXISFOsX9bPA/VBfsL5PZonjZlEpQREYlj16qhGAKYbBJlcfyEmP//XEFBVKpzf6CUT5hrzpH4VIxtEhb/L0E1oIuXC8g11adfVDlrN8fKIZA5ckYqwYU9DRihn8qOnk8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(5023799004)(261009223027099003)(261021121427099003)(38070700021)(22082099003)(18002099003)(56012099006)(261022105027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bW1yeTBxVTNEaWRlYUxUSXN3RHpYelJmOHRhc0tFMjVDZWNPN3NjYlBSV29p?=
 =?utf-8?B?eDZyN21TbVBmR3ErNUhvcVprcTdpMlBYZVh3SGNYRlE2OVI2WVR1VFM0Qlhw?=
 =?utf-8?B?VmszTTA3TmhWOVc0V3dlcm1MRWtJSUo5NnRBRHVabHEzc3ZkUENXS1FocHBH?=
 =?utf-8?B?WURoV1pUNnRxQlZjd092eDBRM015V2ZTN0pZRExhdGN3WTFSYUFwcjYyMUZI?=
 =?utf-8?B?UzBjNzd5eFRoaXZIWGxtNGRkNFBGMHltb3drS01LbFQyV3hDMzh2dk0vdnBE?=
 =?utf-8?B?bXpGWHZ0WXpqMFFqdlNJbUZnMkR4Ny94MUYxeUNXOGlHWTlpL3B5OW1qUzB5?=
 =?utf-8?B?Q2txeEIycUMrUHlOYUN6eG1xQ1pPVXFnbVpuTkJjWmxnZFJSV3kwVXNXdE1V?=
 =?utf-8?B?Qmhuby9Pd3dGdEtiYXY5Tkxwb3RHZGZ2MjlwNE00MzNBUVVua3FuODdhelhC?=
 =?utf-8?B?YisxQ2hYSG45Mk1wbGdFSy9XTHNHeXRFb0RRcFFBY1h6WGRJdDVrZER3aXFK?=
 =?utf-8?B?MHN3ZGxSMDdnYnZVR0wyYzJkMXh1U3JnVjVSdGxZV21kQXhOWStzd1lxV2lQ?=
 =?utf-8?B?RkJWR1JYUkR1RXRSR203T1lDelBsa3dWNDJwZythUGZCZzd2SzNrelB6Zk5C?=
 =?utf-8?B?VFE1bmVEdGZ6d1ZqREpVSUxXRXdiSko0TUhQRGs1cVFIYnJsQ09XcUlyeHJU?=
 =?utf-8?B?RW9jV2VKZ1U3MDVkUllhWlBMYU9sWjBUbkNzTEZYSmxYMkR1SUMxNld1VGF1?=
 =?utf-8?B?OGNXN09uV294YnRFSGl2YWxCUUUvU0R1SnkwcXZjRWx6L3J3OVRuZG1BaFBq?=
 =?utf-8?B?QnZ0VFdHQ1ordE94NFU4SE0ybG5KM2p2TFNlaWJ1SmZkT2hYcldjUlE1MXNQ?=
 =?utf-8?B?SHRvZ1RkNVl1OThTaHE5d2MyUVRJdnE2dmwzaE04eUNFOXN1NDA2d1YrYlZX?=
 =?utf-8?B?NzdLanpmSXhkTGZzTGpYT2FDSFAwWHdkOTlNUXpTcVRqU0l0OXRQVDlZaVlX?=
 =?utf-8?B?M05qd0w0YmJnam5lMXpFTmRUME9uWkNjYkJjc2RMSnRZOTNOMi84bjVZaHpu?=
 =?utf-8?B?WVg4WFpiY05QSUpTWXlseGljUVh1c0xXWnI4cVFxbkpPRmEvdFdyYUlCd2M0?=
 =?utf-8?B?KzE5U1lZRDJRRkc3K3JiZkFrVUY4OU1DSkNPWndKc1dFc2M0M09oVkl0Mks4?=
 =?utf-8?B?aGRpVFJvSHVVWFFLL0dianRJNmZIYzNQTGdnWnNOL21rOGl1NzBReVhybnZl?=
 =?utf-8?B?VENYaVY3VkRocEJuU0VCWXg5WHFtaXEvNG5rQmc3aDFMNGpRd0xlZnUzSWtF?=
 =?utf-8?B?ZCs3aWFZTlJQcis1YXM1ekZiMEc0NDhNVnB1NENVMHkrNEFTTG4xNkJZckVK?=
 =?utf-8?B?Y0tmNkJFS1QxdGZPUkVJWS9hL3dHcUh1QW9TRzdYSVhCdkpXUm1WL2k0OWFZ?=
 =?utf-8?B?R2ZsZjNYd3hSbkVxTWxaaG9HVFc3cUpWQmNBamlCSTgxSzNXUFBOeTFHdWE3?=
 =?utf-8?B?OGpKZXFkak1oaStkVzJkdWFVaEJuTUlSMkV5T2tVN3I5L1RxME00U1dOV2pD?=
 =?utf-8?B?by93TE10d0t0bW9rT1B3Q2pqS2g5NWdINXI2d1JXbUVCN1lpY3UyaGlGOUpi?=
 =?utf-8?B?WjAzWGFzd0VJbE91aWNNVGo3aEcrVFpzalFqc1J6L1RjU2JLVGR5eXdHeE96?=
 =?utf-8?B?NEJjU0pVRXhYK0tDb0JHZXpTM2hKdHJtTVpWY1QwV015Qjl6eklCa2Q2NlVv?=
 =?utf-8?B?QjlrVkdFWVFadlhFc092NHZvSUtML2xGSVZIeEdyRlRvL0hzUENpajNyMGE3?=
 =?utf-8?B?Z05rYy9aL1RScGthMDYzTzlKNVpHTU5ud3ZpT2ZJWnJtNkdrZlkyR2g2Tk0z?=
 =?utf-8?B?SE44cWNLRXVvTlB6Y1BjTVpRd3pxSmhvKytYU0F1NmgydEtXWjBqMUF1KzJX?=
 =?utf-8?B?YUVXcUJ5T1MwSHo1cDkvOHlxbitNV2JIUi9nTG1zUnB4bDRhV2ZYSzZtMExM?=
 =?utf-8?B?cnVmK0lxb0RTQVJFa082YXJLNks4Z3VlcklHSWQwSjFseXkva3gveVY4TUNu?=
 =?utf-8?B?d3dwLzRXZXZnUzliL1lIUnFYMVkva1o1Slh6WGN4WmVoWENFaG5DWjRCTE43?=
 =?utf-8?B?Rk01dm56aml1SlhaWE9WUXgxNHdaY1RVckpKUnlxUGtSWkNaeG92T1dCT2N3?=
 =?utf-8?B?TTdPQVFpVUZWT3E3ZWhuSHJCQnFBQkJNWU1yS1ZlV0tZbDRwQ20yNTRyVktp?=
 =?utf-8?B?ekVZSUZHOFNuaVdhZGJ2STd5TXM0N1pKemxIM0ZSYXFXd1BGS0NoRTZyRDB6?=
 =?utf-8?B?WjFjZWZrbHNCZ0svVWFEd0xvZnpnMm5PVHlMMXRVSkVzaGdLSVdNZz09?=
Content-Type: text/plain; charset="utf-8"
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
X-Exchange-RoutingPolicyChecked:
	aCrF32ZUMEJ8US2Lc1HRpozp9/bh6nflO/aZGYdCnEY/w/hNDaS7FfY++3QfnX6zgt47nkleGEdgImEHMKa/WdZVIY9EqDCclo20VnabgSLRhpG/e7a2yeoRvECK8VvVeFTuC7922g/ambBUhdGoHUZvFcqr3ZcP0edGinGtzTl0ZinMMxqVjNUWT2V3+FEjGGGsmIcUJcvStp4bE3wMowP15xNdryjfUxpMXMbw4Djqzlkp084qPP3nknCUIhFt3WlO11Zo0+xYTTOOqnMLhB6A02PhDiFDWrsP7I47Ka1IIrZCuhfFAetVHH1kGf+zLYfOGuYIumRsmFWQ3HAqgQ==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEYPR06MB5134.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a4e1f33-ea85-426f-1c30-08df5f3c46e4
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 08:27:40.1771
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: meqhq2ChYRe/sIi178VifMZNrJyJjegs/aSEghvG+DgZb6vq/sQTXIKH9SSufbISg4a5LgK7sMzQ1YvDk2layzw0CAgYNPWT8ry9atl9xwQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU4PR06MB8434

PiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gQ2FuIHRoaXMgY2hlY2sgZXZlciBiZSByZWFjaGVkIG9u
IEFTVDI3MDA/DQo+IA0KPiBFYXJsaWVyIGluIGZ0Z21hYzEwMF9taWlfcHJvYmUoKSB0aGVyZSBp
czoNCj4gDQo+IAlpZiAoIXByaXYtPm1paV9idXMpIHsNCj4gCQlkZXZfZXJyKHByaXYtPmRldiwg
Ik5vIE1ESU8gYnVzIGF2YWlsYWJsZVxuIik7DQo+IAkJcmV0dXJuIC1FTk9ERVY7DQo+IAl9DQo+
IA0KPiBwcml2LT5taWlfYnVzIGlzIG9ubHkgc2V0IGluIGZ0Z21hYzEwMF9zZXR1cF9tZGlvKCku
IGZ0Z21hYzEwMF9wcm9iZSgpDQo+IG9ubHkgY2FsbHMgdGhhdCBmdW5jdGlvbiBmb3IgdGhlIG9s
ZGVyIHBhcnRzOg0KPiANCj4gCWlmIChwcml2LT5tYWNfaWQgPT0gRlRHTUFDMTAwX0ZBUkFEQVkg
fHwNCj4gCSAgICBwcml2LT5tYWNfaWQgPT0gRlRHTUFDMTAwX0FTVDI0MDAgfHwNCj4gCSAgICBw
cml2LT5tYWNfaWQgPT0gRlRHTUFDMTAwX0FTVDI1MDApIHsNCj4gCQllcnIgPSBmdGdtYWMxMDBf
c2V0dXBfbWRpbyhuZXRkZXYpOw0KPiANCj4gT24gQVNUMjcwMCwgcHJpdi0+bWlpX2J1cyB0aGVy
ZWZvcmUgc3RheXMgTlVMTC4gZnRnbWFjMTAwX21paV9wcm9iZSgpDQo+IHJldHVybnMgLUVOT0RF
ViBiZWZvcmUgaXQgY2FsbHMgb2ZfZ2V0X3BoeV9tb2RlKCksIHNvIHRoZSAicGh5LW1vZGUgaXMN
Cj4gcmVxdWlyZWQgZm9yIHRoaXMgU29DIiBtZXNzYWdlIGlzIG5ldmVyIHByaW50ZWQuDQo+IA0K
PiBUaGUgY29tbWl0IG1lc3NhZ2UgYWxzbyBzYXlzOg0KPiANCj4gICAiVGhlIGRyaXZlciBjdXJy
ZW50bHkgZGVmYXVsdHMgdG8gUkdNSUkgd2hlbiB0aGUgInBoeS1tb2RlIiBwcm9wZXJ0eQ0KPiAg
IGlzIG1pc3NpbmcgZnJvbSB0aGUgZGV2aWNlIHRyZWUuIg0KPiANCj4gSXMgdGhhdCBhY2N1cmF0
ZSBmb3IgQVNUMjcwMD8gVGhlc2UgYXJlIHRoZSBwYXRocyBpbiBmdGdtYWMxMDBfcHJvYmVfZHQo
KToNCj4gDQo+ICAgLSB3aXRoIHVzZS1uY3NpLCBpdCBnb2VzIHRvIGZ0Z21hYzEwMF9wcm9iZV9u
Y3NpKCkgYW5kIHVzZXMgUk1JSQ0KPiAgIC0gd2l0aCBmaXhlZC1saW5rIG9yIHBoeS1oYW5kbGUs
IG9mX3BoeV9nZXRfYW5kX2Nvbm5lY3QoKSBhbHJlYWR5DQo+ICAgICByZXR1cm5zIE5VTEwgd2hl
biBvZl9nZXRfcGh5X21vZGUoKSBmYWlscywgc28gcHJvYmUgZmFpbHMgd2l0aA0KPiAgICAgIkZh
aWxlZCB0byBjb25uZWN0IHRvIHBoeSINCj4gICAtIHdpdGggbmVpdGhlciwgdGhlIG1paV9idXMg
Y2hlY2sgYWJvdmUgZmFpbHMgZmlyc3QNCj4gDQo+IFRoZSBkdC1iaW5kaW5nIGNvbW1pdCBpbiB0
aGlzIHNlcmllcyAoImR0LWJpbmRpbmdzOiBuZXQ6IGZ0Z21hYzEwMDogQWRkDQo+IEFTVDI3MDAg
Y29tcGF0aWJsZSIpIGNhbGxzIGZ0Z21hYzEwMF9taWlfcHJvYmUoKSB0aGUgcGxhY2Ugd2hlcmUg
dGhlDQo+IEFTVDI3MDAgcGh5LW1vZGUgY2hlY2sgbGl2ZXMuIERvZXMgdGhhdCBjaGVjayBhY3R1
YWxseSBkbyBhbnl0aGluZz8NCj4gDQo+IFdvdWxkIGl0IHdvcmsgYmV0dGVyIHRvIHB1dCB0aGUg
Y2hlY2sgaW4gZnRnbWFjMTAwX3Byb2JlX2R0KCksIGFmdGVyIHRoZQ0KPiB1c2UtbmNzaSBjYXNl
IGFuZCBiZWZvcmUgdGhlIFBIWSBhdHRhY2htZW50IGJyYW5jaGVzPw0KPiANCg0KQ29uZmlybWVk
LCB0aGlzIGNoZWNrIGlzIGRlYWQgY29kZS4gV2lsbCBkcm9wIHRoaXMgcGF0Y2ggaW4gdGhlIG5l
eHQNCnJldmlzaW9uIHJhdGhlciB0aGFuIHJlbG9jYXRlIGl0OiB0aGUgZHQtYmluZGluZyBhbHJl
YWR5IHJlcXVpcmVzDQpwaHktbW9kZSBvciB1c2UtbmNzaSwgYW5kIGV2ZXJ5IHJlYWNoYWJsZSBw
YXRoIGluDQpmdGdtYWMxMDBfcHJvYmVfZHQoKSBhbHJlYWR5IGVuZm9yY2VzIHBoeS1tb2RlIHdo
ZXJlIGl0IG1hdHRlcnMNCihvZl9waHlfZ2V0X2FuZF9jb25uZWN0KCkgZm9yIGZpeGVkLWxpbmsv
cGh5LWhhbmRsZSkgb3IgZmFpbHMgZm9yIGFuDQp1bnJlbGF0ZWQgcmVhc29uIChubyBNRElPIGJ1
cyBvbiBBU1QyNzAwKS4gVGhlcmUncyBubyBhY3R1YWwgZ2FwDQpsZWZ0IGZvciB0aGlzIHBhdGNo
IHRvIGZpeC4NCg0KPiBbU2V2ZXJpdHk6IEhpZ2hdDQo+IEEgcmVsYXRlZCBxdWVzdGlvbjogd2hh
dCBoYXBwZW5zIG9uIEFTVDI3MDAgd2hlbiB0aGUgbm9kZSBoYXMgYW4gIm1kaW8iDQo+IGNoaWxk
IGJ1dCBubyB1c2UtbmNzaSwgZml4ZWQtbGluayBvciBwaHktaGFuZGxlPw0KPiANCj4gSW4gZnRn
bWFjMTAwX3Byb2JlX2R0KCk6DQo+IA0KPiAJaWYgKCFmdGdtYWMxMDBfaGFzX2NoaWxkX25vZGUo
bnAsICJtZGlvIikpIHsNCj4gCQkuLi4NCj4gCQllcnIgPSBmdGdtYWMxMDBfbWlpX3Byb2JlKG5l
dGRldik7DQo+IAkJLi4uDQo+IAl9DQo+IA0KPiAJcmV0dXJuIDA7DQo+IA0KPiBXaGVuIGFuICJt
ZGlvIiBjaGlsZCBpcyBwcmVzZW50LCBib3RoIG9mX3BoeV9nZXRfYW5kX2Nvbm5lY3QoKSBhbmQN
Cj4gZnRnbWFjMTAwX21paV9wcm9iZSgpIGFyZSBza2lwcGVkLiBmdGdtYWMxMDBfcHJvYmVfZHQo
KSB0aGVuIHJldHVybnMgMA0KPiB3aXRob3V0IHJlYWRpbmcgcGh5LW1vZGUgYW5kIHdpdGhvdXQg
YXR0YWNoaW5nIGEgUEhZLiBCZWNhdXNlDQo+IGZ0Z21hYzEwMF9zZXR1cF9tZGlvKCkgaXMgbm90
IGNhbGxlZCBvbiBBU1QyNzAwLCB0aGlzIGRyaXZlciBuZXZlciByZWdpc3RlcnMNCj4gdGhhdCBj
aGlsZCBhcyBhbiBNRElPIGJ1cyBlaXRoZXIuDQo+IA0KPiBmdGdtYWMxMDBfcHJvYmUoKSB0aGVu
IHJlZ2lzdGVycyB0aGUgbmV0ZGV2IHdpdGggbmV0ZGV2LT5waHlkZXYgPT0gTlVMTC4NCj4gV2hl
biB0aGUgaW50ZXJmYWNlIGlzIGJyb3VnaHQgdXA6DQo+IA0KPiBmdGdtYWMxMDBfb3BlbigpDQo+
ICAgZnRnbWFjMTAwX3Jlc2V0X2FuZF9jb25maWdfbWFjKCkNCj4gICAgIGlmIChwcml2LT5pc19h
c3BlZWQgJiYgcHJpdi0+bmV0ZGV2LT5waHlkZXYtPmludGVyZmFjZSA9PQ0KPiBQSFlfSU5URVJG
QUNFX01PREVfUk1JSSkgew0KPiANCj4gaXNfYXNwZWVkIGlzIHRydWUgZm9yIEFTVDI3MDAsIHNv
IHdvbid0IHRoaXMgZGVyZWZlcmVuY2UgYSBOVUxMIHBoeWRldj8NCj4gDQo+IFRoZSBSTUlJIGNo
ZWNrIGFkZGVkIHRvIGZ0Z21hYzEwMF9zdGFydF9odygpIGVhcmxpZXIgaW4gdGhpcyBzZXJpZXMg
bWFrZXMNCj4gdGhlIHNhbWUgYXNzdW1wdGlvbjoNCj4gDQo+IAlpZiAoKHByaXYtPnF1aXJrcyAm
IEZUR01BQzEwMF9RVUlSS19STUlJX0VOQUJMRSkgJiYNCj4gCSAgICBwaHlkZXYtPmludGVyZmFj
ZSA9PSBQSFlfSU5URVJGQUNFX01PREVfUk1JSSkgew0KPiANCj4gVGhlIHNlcmllcyBjb21taXQg
Im5ldDogZnRnbWFjMTAwOiBFbmFibGUgQVNUMjcwMCBSTUlJIHN1cHBvcnQiIHNheXMNCj4gZnRn
bWFjMTAwX3Byb2JlX2R0KCkgYWx3YXlzIGF0dGFjaGVzIGEgcGh5X2RldmljZSBiZWZvcmUgcmVn
aXN0ZXJfbmV0ZGV2KCkuDQo+IFRoYXQgZG9lc24ndCBzZWVtIHRvIGhvbGQgb24gdGhpcyBwYXRo
Lg0KPiANCj4gU28gb24gdGhpcyBwYXRoIHRoZSBtaXNzaW5nIHBoeS1tb2RlIGlzIG5vdCByZWpl
Y3RlZC4gUHJvYmUgc3VjY2VlZHMsIGFuZCB0aGUNCj4gbmV0ZGV2IG9vcHNlcyB0aGUgZmlyc3Qg
dGltZSBpdCBpcyBvcGVuZWQuIFRoZSBiaW5kaW5nIGFsc28gYWxsb3dzIHRoaXMgRFQgbGF5b3V0
DQo+IHdoZW4gcGh5LW1vZGUgaXMgcHJlc2VudCwgYW5kIHRoZW4gcHJvYmUgc3RpbGwgc3VjY2Vl
ZHMgd2l0aG91dCBhIFBIWS4NCj4gDQo+IFRoZSBzYW1lIE5VTEwgZGVyZWZlcmVuY2UgaGFzIGV4
aXN0ZWQgZm9yIEFTVDI2MDAgc2luY2UgY29tbWl0DQo+IGFmMzUwZWU3MmU5ZGRhLiBUaGlzIHNl
cmllcyBpcyB3aGF0IG1ha2VzIGl0IHJlYWNoYWJsZSBvbiBBU1QyNzAwLg0KPiBOb3RoaW5nIGxh
dGVyIGluIHRoZSBzZXJpZXMgc2VlbXMgdG8gYWRkcmVzcyBpdC4NCj4gDQo+IENvdWxkIGZ0Z21h
YzEwMF9wcm9iZV9kdCgpIGluc3RlYWQgZmFpbCBwcm9iZSB3aGVuIG5vIFBIWSB3YXMgYXR0YWNo
ZWQsDQo+IG91dHNpZGUgdGhlIE5DLVNJIGNhc2U/IFRoYXQgd291bGQgY292ZXIgdGhpcyBsYXlv
dXQgYXMgd2VsbCBhcyB0aGUgbWlzc2luZw0KPiBwaHktbW9kZSBjYXNlLg0KPiANCg0KV2lsbCBi
ZSBmaXhlZCBpbiB0aGUgbmV4dCByZXZpc2lvbidzIHBhdGNoIDMvNzogZnRnbWFjMTAwX3Byb2Jl
X2R0KCkNCndpbGwgcmVqZWN0IHRoZSBtZGlvLWNoaWxkLXdpdGhvdXQtcGh5LXNvdXJjZSBjYXNl
ICgtRUlOVkFMKSBpbnN0ZWFkDQpvZiBsZWF2aW5nIHBoeWRldiB1bnNldC4gU2FtZSBpc3N1ZSBh
cyBmbGFnZ2VkIG9uIHBhdGNoIDQvNydzIHJldmlldy4NCg0K
