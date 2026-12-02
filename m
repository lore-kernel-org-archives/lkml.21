Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796174899;
	b=mMB82zipH261SLZ+pPyGNwOWy8LN2/MjSIMqNT0m2VWop7NIcouJFuBmxUFfe62Bh/U4
	 8C9y3SnwkjuiKBS8YPESEJkQzs1rl/kYUO9da40GGP4zGpxlGTFvwq/tXL6/EM6EB6SuR
	 7dh5q9P9COWy9qXorr4lS2bW0LGBD2yq706nYQXsYK597FiMV+SCb4Nnluin0tZCHIL3M
	 Uey9LIJJ4KjUtrAtFa6dNhTh0QWH4tHWgja7yAVUSi5AO0G4BuR33Pve6jX5wnNngbnVf
	 Wipw9Y2pXZ2w1dGuyrdkjFj2Q5+roducnKdl9lWqLC4rrwxW2zm67UJt/YW4KyKlBEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174899;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CG0jLNQRvBoO7jECHDi6f5+8ytaEVdBISJvbCcwtfo0=;
	b=UZ3Y/ba6qpZTIcRHQ4Wyr21/g3WJTJ0nPdl9kmhM5CqcLQTCe8lbpsGUXfgTjJyuJPqC
	 s8FR8Y3Z34zMg3J7BVdwHcAOBgSFon5czhB8We7aX9n/pwpUBsGT1NGm14gMO9wUtNRe+
	 Kf5uroVM1A7ZWC3vB8yiZ87dOMb8STCUVP43x00S59Ul2mB2qe2aTfWr4c4vPgkNNAd8N
	 9irnGJiGkp66YogCEeht3HjvD4eflEflhgGf4O3GzrvpUOhUOYaJdUAJjwOazruzrpVZ/
	 vdUrftFbzO+QPWW3tIL6ZPqeJkYfp+CcHqrxKQNkIbY8t39JwhWxO/yWYpCLIlVs77A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=s4l1Q4ll;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.10
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010010.outbound.protection.outlook.com [52.101.56.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E182E606A31A;
	Wed,  2 Dec 2026 01:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E182E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=s4l1Q4ll
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VOiWJX+pLRrn9YnityLzzZUnqUxa5vHyR4P/lZ57VYEFhyV2loG9LyFGYW9IJzjWEEWhS4g+oqLR7UqtcaWuyJNpernIWud/J0cmiODD+cg05D3k1TE4Vvx/Ashro9FYtBf10kcN/sgZdeT/XaKreIENJnLXanE8NWfBtWTegfIK/UOHMzJrQuZZ9dZpif1M5GXIf/aOQzgamZdG8LB2FMQJOgut3SxTmoBV7Edm8GSGg0Kc+sPas40cqcHKfRGSc4Ltwg7Na5WptSf/b/1tjMI3QUt4PZV/lD1SZotnbYKovEaWrdDG1Ih1kjGu6GK51jNI+dxWsNE9lFAf0pA/jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CG0jLNQRvBoO7jECHDi6f5+8ytaEVdBISJvbCcwtfo0=;
 b=FPJLYII4mwqbW8Up6ygSGTHeFLAGj+aTcHN5HRAG7H4E4JmWa+VbaXgbtq1X/S0uwJhpzH7RYkVzVuKargLWcNu3HWshtMOlqirCA3Ck8yprLKuo6gXg8udNXEFV81x8SPFe06cTp4eRv3mqoZwdcCvIuVfvRcF/1XRkFv2DR0+qkykRXqrEP5DiLg2SD6i+8dFDAbcF7hgHfPJQPdvVrO/vzLLyp0Sgah+DONOQA4VqhZf1un12+bGKma2kw+WbnvVMZanr6ecKxyKBOyauprX9F3uvyJ4YoiRXwrHheuPKO7N6/ZdYCVygsNnufopqtHagADo4NaDOnyKPTyOChQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CG0jLNQRvBoO7jECHDi6f5+8ytaEVdBISJvbCcwtfo0=;
 b=s4l1Q4llypWF18nD7Jqtan2r+E2sDFiJLHePnPBTdTfDqqEZ8M8FQKEHTyB4tVjgAeP7C8Rd/iUfXUdEd0IfywF7reIhqO8Ta8sASAVO3JWsBmy0PiSrjzfoIV+V1g6RDUsC63ALtUrX91xE+Vu7eANkxuAb2nLa+a/ieFgmMB7AqysxedAg+TrWMhBJo3QMsmEqHbQe4CRJmfHCUS21cc3+kuLRzcG7Ow+1Xzsbc6c6u03gZ6dkWECZHd0Y60ijNfp+tfMgyjvIyD/l6gQhe0CIKC9wWg50N5Zz9jL5mnwAwlpnR8hdOPv8KkScxb8M6yYSiZ5fRp+6xTtoc05kBw==
Received: from SJ0PR03MB6964.namprd03.prod.outlook.com (2603:10b6:a03:432::18)
 by SN7PR03MB7132.namprd03.prod.outlook.com (2603:10b6:806:352::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 01:28:16 +0000
Received: from SJ0PR03MB6964.namprd03.prod.outlook.com
 ([fe80::b965:bfa8:58fb:e775]) by SJ0PR03MB6964.namprd03.prod.outlook.com
 ([fe80::b965:bfa8:58fb:e775%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 01:28:15 +0000
From: Muhammad Nazim Amirul Nazle Asmade
	<muhammad.nazim.amirul.nazle.asmade@altera.com>
To: Jakub Kicinski <kuba@kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"maxime.chevallier@bootlin.com" <maxime.chevallier@bootlin.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@google.com" <edumazet@google.com>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "dinguyen@kernel.org" <dinguyen@kernel.org>,
	"mcoquelin.stm32@gmail.com" <mcoquelin.stm32@gmail.com>,
	"alexandre.torgue@foss.st.com" <alexandre.torgue@foss.st.com>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-stm32@st-md-mailman.stormreply.com"
	<linux-stm32@st-md-mailman.stormreply.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v2 2/2] net: stmmac: dwmac-socfpga: Add support
 for Agilex5 TSN GMAC with FPGA converter
Thread-Topic: [PATCH net-next v2 2/2] net: stmmac: dwmac-socfpga: Add support
 for Agilex5 TSN GMAC with FPGA converter
Thread-Index: AQHdbBGIKYgASbBsKEa0QGr8mNcR7bcnxm8AgCFaOgA=
Date: Wed, 2 Dec 2026 01:28:14 +0000
Message-ID: <1dd8730b-edb6-4c54-87e6-f39bfdbcb4e2@altera.com>
References:
 <20261104040320.18077-3-muhammad.nazim.amirul.nazle.asmade@altera.com>
 <20261110200844.2190972-1-kuba@kernel.org>
In-Reply-To: <20261110200844.2190972-1-kuba@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR03MB6964:EE_|SN7PR03MB7132:EE_
x-ms-office365-filtering-correlation-id: 052ce57c-8da4-4600-bbb9-08df50138978
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|11063799006|5023799004|4143699003|22082099003|261009223027099003|55112099003|18002099003|3023799007|261021121427099003|56012099006|10067099003|261026140227099003|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info:
 /Ox+E7tVis7Ox8cOUs39TOfbcdOJIOqY0jp1N1lxwUpvcExDJRGg6NP6Lv3umgEFtCJq0Da1EjB9OPWOfXnVpu7MPHl+s7wJHURtV8AcQzltt4sFLh1LJ0mlQVEoP48VZDytIbYk5eg6liIzptbC9Qz/WBktKqSpB+BoTv3qzONyJCfjhTes5wBO1/XHzdZ6z0p2pVLfPS7tNl2GwE8mwJr8Bz4C0wQrAR/LPh3mLa6RchtBS1FjGx4j69PGwWTZYwJYI5XIOfPIhCkkatxq/SWZddncPERUCuFZdHZ9izbNcThAzMjPbz06SE2bOBC8ARd3BH8EuDkbZyUFHA+YV1R3MyuaY2Gu7WMWf4cmeGm9wo11co2IwmdOub7uYPISF/kI7XDeYxKU+dJNjIpalo7efbAZVfAQ2vTkHjBZ9WMVTYkFIM/zu8dBQpx5ZfRK6ORTCKZlj0fxRmXQ9pQZafNSoCFKbUIxDROTNKLYkmxv10hoKDxKoRwXRRRwPIjiW1l56k9ePyEcPJjlZOOJ2g2BN8uOTASFrAzfjYcdLldSum4J4+Upzom0izq4dW/IsqQZJqZ0GI3Z90oqwuASItgavKxd+vRgqqVEUYMkMLkJQnk2lDsYXWOaBWGdlLUM+c2dcIYcHRUVmRl1u+nE4Baa1CoIn8r5HTQux3byXb9hSfx5MAlo3RSp2j4PLqkmybMyYiS+AvFhLYzXK/yOmGVsz+kbzC8AMAEtJxcmzSo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB6964.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(5023799004)(4143699003)(22082099003)(261009223027099003)(55112099003)(18002099003)(3023799007)(261021121427099003)(56012099006)(10067099003)(261026140227099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VnYxRUVoYmFqamNqcm03enJsaHpoKy9COU90d1J0OVBrWmV5VXhQeTFmSWRM?=
 =?utf-8?B?LzFpd3JFR1ZPeVVIdXQzSmc0M1dld0JhUUdZVlpDaEtodUE4WjlqenVWSlcx?=
 =?utf-8?B?WE91bXQ5WVZqeTJvcHpDWkVaTkIzR1lsSXNaZW1KRVJPU2czWEd0dUEwa3Qv?=
 =?utf-8?B?aFhOSlFNMU1McWZNcC82b0tmMXFLYlE5RFdnUjZIajJVVTlVRWpTQzYrZHlh?=
 =?utf-8?B?UTcwalhLWDV3ZkFxMFhpMEk0R01IV3BoenZKQzExUUtVRVhjUS9hc3VSSTIx?=
 =?utf-8?B?bEI1NnJaQ2J6NWk4b04wNWZmT1EvckJHREdraE9ncG5qTlJ4NXdnT3J2TDRH?=
 =?utf-8?B?VHVkODVuSi9tWWJlN2k2eWhSd2p6SUFONTVQaFJZTzNZWjFyVGMxYWJ0Sy9j?=
 =?utf-8?B?MTJHL3MxYzJrWjNqeEFKSTJ4OHYrUkZUVjFPeUxJMjlzejJ0U2RsMDRMd0RI?=
 =?utf-8?B?TXZtNEZXWkFCNXA2MVJ4R2tQUVVGRlE3czkrWXEzTU95OTZibnRtN2FTcCti?=
 =?utf-8?B?Rmc4MWZ3NHNBNnJXanp4cVZhamR6a0M0UWkwSTdFSGVGOUUrWEV5d0c0RUlr?=
 =?utf-8?B?NXBHTkVncDFLcHpFNmNqdStRQTJLcTJ5NWtOTWRwTkxTaXZqU3NYNVBUUUhN?=
 =?utf-8?B?WTE3elN2d1R3VWJUcjZUZkF6TCtUODlheEduM1pEOTQzblEyZG9Ic3J4MjZy?=
 =?utf-8?B?L2JCZFlEYUI1cEQ1eUVBUHFJc3UvM2VUZUYxcG0zNnlVWmVNWUdxYXl3Y1Ev?=
 =?utf-8?B?YUlnTTc1OG1TdWwyelJsa2lvZ0N0Zk14RE5lRFFzSHkrQTIwb0JiTnJKRnlB?=
 =?utf-8?B?eWRmZXZPaXc5WEpSWGlqN2QrL2hHT3FUaHBySDQrUVdPNW8vT2xSNXBsWUdG?=
 =?utf-8?B?TXFRRllSZ0Q5aGZLUXVhSnBYZXYrTHN6bjdlRjRPSzVuREprQWZ1ekovQWZY?=
 =?utf-8?B?ZDRFcGI4cXl5a3ZJNkpvSWE4eDNzN1FSdzVCTm9URzZDK1Q0NkZROEZjV01o?=
 =?utf-8?B?cHI1aVhoQWxzOUlFUG85cHZobEU4eldqMWRXQzI5UTBJd1VVKy9qeGRQMjdG?=
 =?utf-8?B?WkV3aXlZRnNLcW1nMWFiUWI3eDVOS0FCU3RGNUV1L0FQMVZVM3k4dUR5Z1A4?=
 =?utf-8?B?Znh1QmhnQzdCQVdCOXNOVGZGOG9ON21DdSsyV1J0M2ZuOHVoeUdTV09JRTZt?=
 =?utf-8?B?SHJBRHh4Q01Rb3lJczhvTjZSSVFPS3RrelJ4aytsY3hiWmtoL1hKcXF2OFc3?=
 =?utf-8?B?M2krbzhLSUlyb3dHa3dRMW42TkhWand0bk8zbGo2eG1GVlhQclFLVVIveEJY?=
 =?utf-8?B?MWVGUi9xMDMzcWdNbmhPYTF3TFczamhYLys5YWJBa2ZZSjlUZXRxbjZ1U0N5?=
 =?utf-8?B?UE55SWllQUhTeHVweTRxWGYrTk5ibEx6OTBBMllac05OY3crVUdVaWk3Zzlk?=
 =?utf-8?B?VTI4OEpYVnI1MmJraS82eHc2NFZBODVUemJUYTdCQlgrUUJwVDdOSjlETGZn?=
 =?utf-8?B?aWJHTkhBWko1KzVNM1ZiTElienhPVWxNYlA4Ynl1bnBnSHhMdHZUbGpacFZQ?=
 =?utf-8?B?UG5FL1RvSFlqTWFlR1FiaU12K3kyZTZjbktVN2ZmNHlFbDJqejU3aUplbnox?=
 =?utf-8?B?dTNIQllrMGxyZ3BOMzFTSFBneDUveTRaaCtDY1VHUENWTWFEQmNpZG1rWC9u?=
 =?utf-8?B?eGhSL3lCSlJJVm9XOTIrTUNaVG9DdUg1a2FGMGI5Rm9GOFlQTlA4K3QwWjJ5?=
 =?utf-8?B?TkQxQXo5bU1UamsxWW5uL2xiUS9QdkpDTXZqY1J2MGZXM2EzQ3cwc3ZYY3VP?=
 =?utf-8?B?WExaZFZac1paZmdvMFc0WG4rK2NkVjRsZjlmeEJpc1Y3VEhqZzZKbk5uYzNo?=
 =?utf-8?B?UjRHNjNYTGFJbGFocGFmU0llZ0RKUGUvWnFsQUhnT0JDRnNBamc2Um1xRllr?=
 =?utf-8?B?cXV1bzVYZ1VsL2VOd3VJVDRkbUZUOXhEQUpKeDdROU1CU1NJVTdDUGhJNmU0?=
 =?utf-8?B?QXNxMks1UHJuajJhWXlQbGRVNDVhb1RpcllINGd2a1JYdCtKYjFRSGZyM1I2?=
 =?utf-8?B?eUxEcUNFdnJKUXErNDQ4MFNMTVNvcHg5UVpld2p3L2JVK21GTTZHNGZ6SHkr?=
 =?utf-8?B?bzRtVlNWTkFIbEVIVUNMOWNFRGdDV2Fwa0ZIK0pXU3ArN1poMUdWekxtd3Zj?=
 =?utf-8?B?ODd0QVlQaXNJSjVLL052cmtSVmRqc3Jsa1NLR01XWTQraGtqWnh5NG5jNUdx?=
 =?utf-8?B?UnJUSjJpR1Zwc2VUZlZldG1ldmtpbmdieE56WnBhMno0NUdod0s2T1BFVCs2?=
 =?utf-8?B?R2h3N3NkSGZhMDc1TUxiRGMxODRpMDU4NmFNZVliZkRUeTliTEo2Z0hiYjFr?=
 =?utf-8?Q?6eBBTbySwMuBBv5t8fFoVP19iV/Uci+Ox3I2XWNOhSUwv?=
x-ms-exchange-antispam-messagedata-1: KW4e9evNzHhjdA==
Content-Type: text/plain; charset="utf-8"
Content-ID: <77CFBC4D3080C341B501AD15BF3B2FBC@namprd03.prod.outlook.com>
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
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB6964.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 052ce57c-8da4-4600-bbb9-08df50138978
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 01:28:15.0502
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: R/IK9ztjm/LTxRcLzr4J0TZM2k48RXQ5w/kZ8rnIV9LGa5O4rt3LuBd42baEKo2BlMWhGqQc3hfUYCqVg271C2lgqWV7mcFOidlT8VPB0PiBkKUxcT852zb4/8tS3Eg3+T6uJaNprB/l4q5RwZJH2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR03MB7132

T24gMTEvMTEvMjAyNiA0OjA4IGFtLCBKYWt1YiBLaWNpbnNraSB3cm90ZToNCj4gVGhpcyBpcyBh
biBBSS1nZW5lcmF0ZWQgcmV2aWV3IG9mIHlvdXIgcGF0Y2guIFRoZSBodW1hbiBzZW5kaW5nIHRo
aXMNCj4gZW1haWwgaGFzIGNvbnNpZGVyZWQgdGhlIEFJIHJldmlldyB2YWxpZCwgb3IgYXQgbGVh
c3QgcGxhdXNpYmxlLg0KPiAtLS0NCj4gbmV0OiBzdG1tYWM6IGR3bWFjLXNvY2ZwZ2E6IEFkZCBz
dXBwb3J0IGZvciBBZ2lsZXg1IFRTTiBHTUFDIHdpdGggRlBHQSBjb252ZXJ0ZXINCj4gDQo+IFRo
aXMgYWRkcyB0aGUgImFsdHIsc29jZnBnYS1zdG1tYWMtYWdpbGV4NS10c24iIGNvbXBhdGlibGUg
Zm9yIEFnaWxleDUNCj4gYm9hcmRzIHdoZXJlIGFuIEZQR0EgR01JSS10by1SR01JSSBjb252ZXJ0
ZXIgYmV0d2VlbiB0aGUgTUFDIGFuZCB0aGUgUEhZDQo+IHN1cHBsaWVzIHRoZSBSR01JSSBkZWxh
eXMuIHNvY2ZwZ2FfZ2V0X3BsYXRfcGh5bW9kZSgpIG5vdyByZXR1cm5zIGEgbmV3DQo+IG1hY19p
bnRlcmZhY2UgZmllbGQuIFRoZSBuZXcgc2V0dXBfcGxhdF9kYXQgY2FsbGJhY2sgZm9yY2VzIHRo
YXQgZmllbGQNCj4gdG8gR01JSSBhbmQgcmV3cml0ZXMgYW55IFJHTUlJIHBoeV9pbnRlcmZhY2Ug
dG8gcGxhaW4gUkdNSUkuDQo+IA0KPj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0
L3N0bWljcm8vc3RtbWFjL2R3bWFjLXNvY2ZwZ2EuYyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L3N0
bWljcm8vc3RtbWFjL2R3bWFjLXNvY2ZwZ2EuYw0KPj4gaW5kZXggNmQ0YmMxZmU4Zjc1MS4uMTMx
ZDJhOThjODYzZiAxMDA2NDQNCj4+IC0tLSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L3N0bWljcm8v
c3RtbWFjL2R3bWFjLXNvY2ZwZ2EuYw0KPj4gKysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvc3Rt
aWNyby9zdG1tYWMvZHdtYWMtc29jZnBnYS5jDQo+IA0KPiBbIC4uLiBdDQo+IA0KPj4gICBzdGF0
aWMgcGh5X2ludGVyZmFjZV90IHNvY2ZwZ2FfZ2V0X3BsYXRfcGh5bW9kZShzdHJ1Y3Qgc29jZnBn
YV9kd21hYyAqZHdtYWMpDQo+PiAgIHsNCj4+IC0JcmV0dXJuIGR3bWFjLT5wbGF0X2RhdC0+cGh5
X2ludGVyZmFjZTsNCj4+ICsJcmV0dXJuIGR3bWFjLT5tYWNfaW50ZXJmYWNlOw0KPj4gICB9DQo+
IA0KPiBbU2V2ZXJpdHk6IExvd10NCj4gVGhpcyBpc24ndCBhIGJ1ZywgYnV0IHNvY2ZwZ2FfZ2Vu
NV9zZXRfcGh5X21vZGUoKSBhbmQNCj4gc29jZnBnYV9nZW4xMF9zZXRfcGh5X21vZGUoKSBib3Ro
IHN0aWxsIGhhdmUgdGhpcyBjb21tZW50Og0KPiANCj4gCS8qIE92ZXJ3cml0ZSB2YWwgdG8gR01J
SSBpZiBzcGxpdHRlciBjb3JlIGlzIGVuYWJsZWQuIFRoZSBwaHltb2RlIGhlcmUNCj4gCSAqIGlz
IHRoZSBhY3R1YWwgcGh5IG1vZGUgb24gcGh5IGhhcmR3YXJlLCBidXQgcGh5IGludGVyZmFjZSBm
cm9tDQo+IAkgKiBFTUFDIGNvcmUgaXMgR01JSS4NCj4gCSAqLw0KPiANCj4gQWZ0ZXIgdGhpcyBj
aGFuZ2UsIHBoeW1vZGUgY29tZXMgZnJvbSBkd21hYy0+bWFjX2ludGVyZmFjZSwgd2hpY2ggaXMg
dGhlDQo+IE1BQy1zaWRlIG1vZGUuIEZvciB0aGUgYWdpbGV4NS10c24gY29tcGF0aWJsZSBpdCBp
cyBHTUlJIHdoaWxlIHRoZSBQSFkNCj4gcnVucyBSR01JSSwgc28gdGhlIGNvbW1lbnQgbm93IHNh
eXMgdGhlIG9wcG9zaXRlIG9mIHdoYXQgcGh5bW9kZSBob2xkcy4NCj4gDQo+IFNob3VsZCB0aGUg
Y29tbWVudCBiZSB1cGRhdGVkIHRvIG1hdGNoIHRoZSBuZXcgbWVhbmluZz8gVGhlIHNhbWUgYXBw
bGllcw0KPiB0byB0aGUgbmFtZSBzb2NmcGdhX2dldF9wbGF0X3BoeW1vZGUoKS4NCkFncmVlZC4g
Rm9yIHRoZSBzcGxpdHRlciBjYXNlIG1hY19pbnRlcmZhY2UgaXMgc3RpbGwgdGhlIERUIHBoeS1t
b2RlLCBzbw0KdGhlIGNvZGUgaXMgZmluZSwgYnV0IHRoZSBuYW1lIGFuZCBjb21tZW50IGFyZSBt
aXNsZWFkaW5nIG5vdy4gSW4gdjMgSQ0Kd2lsbCByZW5hbWUgaXQgdG8gc29jZnBnYV9nZXRfbWFj
X2ludGVyZmFjZSgpIGFuZCB1cGRhdGUgYm90aCBjb21tZW50cy4NCj4gDQo+IFsgLi4uIF0NCj4g
DQo+PiBAQCAtNjczLDEwICs2NzYsMjggQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBzb2NmcGdhX2R3
bWFjX29wcyBzb2NmcGdhX2FnaWxleDVfb3BzID0gew0KPj4gICAJLnNldHVwX3BsYXRfZGF0ID0g
c29jZnBnYV9hZ2lsZXg1X3NldHVwX3BsYXRfZGF0LA0KPj4gICB9Ow0KPj4gICANCj4+ICtzdGF0
aWMgdm9pZCBzb2NmcGdhX2FnaWxleDVfdHNuX2dtYWNfc2V0dXBfcGxhdF9kYXQoc3RydWN0IHNv
Y2ZwZ2FfZHdtYWMgKmR3bWFjKQ0KPj4gK3sNCj4+ICsJc3RydWN0IHBsYXRfc3RtbWFjZW5ldF9k
YXRhICpwbGF0X2RhdCA9IGR3bWFjLT5wbGF0X2RhdDsNCj4+ICsNCj4+ICsJc29jZnBnYV9hZ2ls
ZXg1X3NldHVwX3BsYXRfZGF0KGR3bWFjKTsNCj4+ICsNCj4+ICsJLyogRlBHQSBjb252ZXJ0ZXIg
c3VwcGxpZXMgUkdNSUkgZGVsYXlzOyBNQUMgdXNlcyBHTUlJLCBQSFkgZ2V0cyBwbGFpbiBSR01J
SSAqLw0KPj4gKwlkd21hYy0+bWFjX2ludGVyZmFjZSA9IFBIWV9JTlRFUkZBQ0VfTU9ERV9HTUlJ
Ow0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IG1hY19pbnRlcmZhY2UgaXMgZm9yY2VkIHRv
IEdNSUkgZm9yIGV2ZXJ5IHBoeS1tb2RlLiBwaHlfaW50ZXJmYWNlIGlzIG9ubHkNCj4gcmV3cml0
dGVuIGZvciBSR01JSSB2YXJpYW50cy4gV2hhdCBoYXBwZW5zIHdpdGggcGh5LW1vZGUgInNnbWlp
IiBvcg0KPiAiMTAwMGJhc2UteCI/IFRoZSBhbHRyLHNvY2ZwZ2Etc3RtbWFjLnlhbWwgcGh5LW1v
ZGUgZW51bSBhbGxvd3MgYm90aCBmb3INCj4gdGhpcyBjb21wYXRpYmxlLg0KPiANCj4gSW4gdGhh
dCBjYXNlIHNvY2ZwZ2FfZ2V0X3BsYXRfcGh5bW9kZSgpIHJldHVybnMgR01JSS4NCj4gc29jZnBn
YV9kd21hY19maXhfbWFjX3NwZWVkKCkgdGhlbiBkaXNhYmxlcyB0aGUgU0dNSUkgYWRhcHRlciBv
biBldmVyeQ0KPiBsaW5rLXVwIGFuZCBuZXZlciB0dXJucyBpdCBiYWNrIG9uOg0KPiANCj4gCWlm
IChzZ21paV9hZGFwdGVyX2Jhc2UpDQo+IAkJc29jZnBnYV9zZ21paV9jb25maWcoZHdtYWMsIGZh
bHNlKTsNCj4gCS4uLg0KPiAJaWYgKChwaHltb2RlID09IFBIWV9JTlRFUkZBQ0VfTU9ERV9TR01J
SSB8fA0KPiAJICAgICBwaHltb2RlID09IFBIWV9JTlRFUkZBQ0VfTU9ERV8xMDAwQkFTRVgpICYm
IHNnbWlpX2FkYXB0ZXJfYmFzZSkNCj4gCQlzb2NmcGdhX3NnbWlpX2NvbmZpZyhkd21hYywgdHJ1
ZSk7DQo+IA0KPiBzb2NmcGdhX2dlbjEwX3NldF9waHlfbW9kZSgpIGFsc28gc2tpcHMgaXRzIGZp
bmFsIGVuYWJsZToNCj4gDQo+IAlpZiAocGh5bW9kZSA9PSBQSFlfSU5URVJGQUNFX01PREVfU0dN
SUkpDQo+IAkJc29jZnBnYV9zZ21paV9jb25maWcoZHdtYWMsIHRydWUpOw0KPiANCj4gTWVhbndo
aWxlIHBoeWxpbmsgYW5kIHRoZSBMeW54IFBDUyBrZWVwIHVzaW5nIHRoZSBEVCBtb2RlLiBUaGUN
Cj4gR01JSS10by1TR01JSSBhZGFwdGVyIHdvdWxkIHN0YXkgZGlzYWJsZWQgd2hpbGUgYW4gU0dN
SUkgb3IgMTAwMGJhc2UteA0KPiBsaW5rIGNvbWVzIHVwLCBhbmQgbm90aGluZyByZXBvcnRzIHRo
ZSBwcm9ibGVtLg0KPiANCj4gU2hvdWxkIHRoZSBHTUlJIG92ZXJyaWRlIGFsc28gYmUgZ3VhcmRl
ZCBieSBwaHlfaW50ZXJmYWNlX21vZGVfaXNfcmdtaWkoKT8NCkhtIHllcyB0aGlzIHNob3VsZCBi
ZSBhIHZhbGlkIHBvaW50IGFzIHdlbGwsIHdpbGwgdXBkYXRlIGluIHYzIHNvIHRoZSANClRTTiBz
ZXR1cCB3aWxsIG9ubHkgYXBwbHkgdG8gUkdNSUkgcGh5LW1vZGVzLiBTR01JSSBhbmQgMTAwMGJh
c2UteCB3aWxsIA0Ka2VlcCB0aGUgc3RhbmRhcmQgQWdpbGV4NSBiZWhhdmlvdXIuDQo+IFRoZSBv
dGhlciBvcHRpb24gd291bGQgYmUgdG8gcmVqZWN0IG5vbi1SR01JSSBtb2RlcyBmb3IgdGhpcyBj
b21wYXRpYmxlLg0KPiANCj4+ICsJaWYgKHBoeV9pbnRlcmZhY2VfbW9kZV9pc19yZ21paShwbGF0
X2RhdC0+cGh5X2ludGVyZmFjZSkpDQo+PiArCQlwbGF0X2RhdC0+cGh5X2ludGVyZmFjZSA9IFBI
WV9JTlRFUkZBQ0VfTU9ERV9SR01JSTsNCj4gDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBJZiB0
aGUgY29udmVydGVyIGFsd2F5cyBhZGRzIGJvdGggdGhlIFRYIGFuZCBSWCBkZWxheXMsIHJnbWlp
LWlkIHNlZW1zIHRvDQo+IGJlIHRoZSBvbmx5IHBoeS1tb2RlIHRoYXQgZGVzY3JpYmVzIHRoZSBi
b2FyZCBjb25zaXN0ZW50bHkuIElzIHRoYXQNCj4gcmlnaHQ/DQo+IA0KPiAicmdtaWkiLCAicmdt
aWktdHhpZCIgYW5kICJyZ21paS1yeGlkIiBlYWNoIGRlc2NyaWJlIHRoZSBQQ0IgYXMgcHJvdmlk
aW5nDQo+IHRoZSBkZWxheSBpbiBhdCBsZWFzdCBvbmUgZGlyZWN0aW9uLiBUaGUgY29udmVydGVy
IHdvdWxkIHRoZW4gYWRkIGl0cw0KPiBkZWxheSBvbiB0b3Agb2YgdGhhdC4gVGhpcyBjb2RlIHJl
d3JpdGVzIGFsbCBvZiB0aGVtIHRvIHBsYWluIFJHTUlJDQo+IHdpdGhvdXQgYSB3YXJuaW5nLCBz
byB0aGUgbGluayBjb3VsZCBmYWlsIHdpdGggbm8gZGlhZ25vc3RpYy4NCj4gDQo+IFRoZSBzdG1t
YWMgY29yZSBhbHJlYWR5IGhhbmRsZXMgTUFDcyB3aXRoIGZpeGVkIGludGVybmFsIGRlbGF5cy4g
V2l0aA0KPiBwbGF0X2RhdC0+aGFzX2ludGVybmFsX3R4X2RlbGF5IGFuZCBoYXNfaW50ZXJuYWxf
cnhfZGVsYXkgc2V0IChhcw0KPiBkd21hYy11bHRyYXJpc2MuYyBkb2VzKSwgc3RtbWFjX3BsdGZy
X3Byb2JlKCkgcnVuczoNCj4gDQo+IAlpZiAocGxhdC0+aGFzX2ludGVybmFsX3R4X2RlbGF5IHx8
IHBsYXQtPmhhc19pbnRlcm5hbF9yeF9kZWxheSkgew0KPiAJCXBsYXQtPnBoeV9pbnRlcmZhY2Ug
PQ0KPiAJCQlwaHlfZml4X3BoeV9tb2RlX2Zvcl9tYWNfZGVsYXlzKHBsYXQtPnBoeV9pbnRlcmZh
Y2UsDQo+IAkJCQkJCQlwbGF0LT5oYXNfaW50ZXJuYWxfdHhfZGVsYXksDQo+IAkJCQkJCQlwbGF0
LT5oYXNfaW50ZXJuYWxfcnhfZGVsYXkpOw0KPiAJCWlmIChwbGF0LT5waHlfaW50ZXJmYWNlID09
IFBIWV9JTlRFUkZBQ0VfTU9ERV9OQSkNCj4gCQkJcmV0dXJuIGRldl9lcnJfcHJvYmUoJnBkZXYt
PmRldiwgLUVJTlZBTCwNCj4gCQkJCQkgICAgICJ1bnN1cHBvcnRlZCBwaHkgaW50ZXJmYWNlIG1v
ZGVcbiIpOw0KPiAJfQ0KPiANCj4gV2hlbiBib3RoIGRlbGF5cyBhcmUgc2V0LCBwaHlfZml4X3Bo
eV9tb2RlX2Zvcl9tYWNfZGVsYXlzKCkgbWFwcyByZ21paS1pZA0KPiB0byByZ21paSBhbmQgcmV0
dXJucyBQSFlfSU5URVJGQUNFX01PREVfTkEgZm9yIHRoZSBvdGhlciB0aHJlZSBtb2RlczoNCj4g
DQo+IAlpZiAobWFjX3R4aWQgJiYgbWFjX3J4aWQpIHsNCj4gCQlpZiAoaW50ZXJmYWNlID09IFBI
WV9JTlRFUkZBQ0VfTU9ERV9SR01JSV9JRCkNCj4gCQkJcmV0dXJuIFBIWV9JTlRFUkZBQ0VfTU9E
RV9SR01JSTsNCj4gCQlyZXR1cm4gUEhZX0lOVEVSRkFDRV9NT0RFX05BOw0KPiAJfQ0KPiANCj4g
RG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL25ldC9ldGhlcm5ldC1jb250cm9sbGVy
LnlhbWwgc2F5cyB0aGlzDQo+IGFib3V0IE1BQ3Mgd2l0aCBoYXJkIGNvZGVkIGRlbGF5czoNCj4g
DQo+ICAgIEl0IGRvZXMgaG93ZXZlciBtZWFuIHRoYXQgYSAncGh5LW1vZGUnIG9mICdyZ21paScg
aXMgbm93IGludmFsaWQsIGl0DQo+ICAgIGNhbm5vdCBiZSBzdXBwb3J0ZWQsIFsuLi5dIFRodXMg
dGhlIE1BQyBzaG91bGQgcmVwb3J0IGEgZmF0YWwgZXJyb3IgZm9yDQo+ICAgIGFueSBtb2RlcyB3
aGljaCBjYW5ub3QgYmUgc3VwcG9ydGVkLg0KPiANCj4gQ291bGQgaGFzX2ludGVybmFsX3R4X2Rl
bGF5IGFuZCBoYXNfaW50ZXJuYWxfcnhfZGVsYXkgcmVwbGFjZSB0aGUNCj4gb3Blbi1jb2RlZCBy
ZXdyaXRlIGhlcmU/IFRoZW4gaW5jb25zaXN0ZW50IHBoeS1tb2RlcyB3b3VsZCBiZSByZWplY3Rl
ZCBhdA0KPiBwcm9iZSB0aW1lLg0KICBJbiB2MyBJIHdpbGwgc2V0IGhhc19pbnRlcm5hbF90eF9k
ZWxheSBhbmQgaGFzX2ludGVybmFsX3J4X2RlbGF5IA0KaW5zdGVhZCBvZiByZXdyaXRpbmcgcGh5
X2ludGVyZmFjZSwgc28gdGhlIHN0bW1hYyBjb3JlIG1hcHMgInJnbWlpLWlkIiANCnRvICJyZ21p
aSIgZm9yIHRoZSBQSFkgYW5kIHJlamVjdHMgInJnbWlpIiwNCiJyZ21paS10eGlkIiBhbmQgInJn
bWlpLXJ4aWQiIGF0IHByb2JlIHRpbWUuDQo+IA0KPj4gK30NCj4+ICsNCj4+ICtzdGF0aWMgY29u
c3Qgc3RydWN0IHNvY2ZwZ2FfZHdtYWNfb3BzIHNvY2ZwZ2FfYWdpbGV4NV90c25fZ21hY19vcHMg
PSB7DQo+PiArCS5zZXRfcGh5X21vZGUgPSBzb2NmcGdhX2dlbjEwX3NldF9waHlfbW9kZSwNCj4+
ICsJLnNldHVwX3BsYXRfZGF0ID0gc29jZnBnYV9hZ2lsZXg1X3Rzbl9nbWFjX3NldHVwX3BsYXRf
ZGF0LA0KPj4gK307DQo+IA0KPiBbIC4uLiBdDQoNCkhpIEpha3ViLA0KDQpSZWFsbHkgc29ycnkg
Zm9yIHRoZSBsYXRlIHJlcGx5LCB3aWxsIHJlLWJhc2UgYW5kIGFkZHJlc3MgYWxsIGFib3ZlIGlu
IHYzLg0KDQpUaGFua3MsDQpOYXppbQ0KDQo=
