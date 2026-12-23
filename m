Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.87
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798026920;
	b=AJJU1EKG6DQGB796DH0t7r1NWhdyxoYpOcuhxnZhUIGvn5BUQXt0Z2kV+nWdCpbyuOF0
	 QKGwatOXUmiy1+ImR4eomuMVlkBn0r6Jmqrt5ho8Ijv1exrNT06NDjDqWloIoX6HB5tGA
	 1uaqs7BwrAGaZtNryPTpbxfrmnAbNImLOficAGY/TivwBNqYCsB/GV2VZ3Il+p0IMUu3/
	 MYecN3SySZoBLfVygOGda7D3RwAL6xLCHrvoLKPwG/1BvOu2qDJvJLF5nOdZLxFQl3Qi0
	 aV/zXO8D8fDlL3l9YPlI5G6xL3uhm2qFcML9vWWJxcqYU3h+BwtKTf6BauUZsnW8p3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026920;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8opi1K0MeiQJyv0QZ20BufCtDQobycr3wvfcBTvk830=;
	b=b6DBryXJbnrEsq8hf97GA2zWQL9T1HviHAkljUFfNcKl/EWAjKciKlyw1ofh2mggg8a1
	 EFXBmBjKe5V6t9SkV5ILfBX3ouBYM8yM27hSnhBqZCrJTa/zmWf7qbuAO12ADpStP9S3h
	 hzXZkh/uv1qpKrhqykHl2FvTKxBBH4E5CJYCF1C9+XqNZTWMrc9sTDljlrtERxdp1opFz
	 VCVpZGE1HCjUOvgYXcQ/c6lW367KttSm/9WXsz7p/burrsACCO7x+QnVnqrqEmdNLiMr9
	 t4q0Upp5nRWNl21iKMtBlsVgNN41zLlsqmyK2twcgwary6m++z0vDkIYbQb9jNUKhgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=transsion.com;
	spf=pass smtp.mailfrom=transsion.com;
	dkim=pass header.d=transsion.com header.i=@transsion.com header.a=rsa-sha256 header.s=selector1 header.b=w8IrB34c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.87
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022087.outbound.protection.outlook.com [40.107.75.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB0F606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=transsion.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=transsion.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=transsion.com header.i=@transsion.com header.a=rsa-sha256 header.s=selector1 header.b=w8IrB34c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jI5ixnOJjdWbo5G9NupfscolrZ/JSa6m/NzdzrnloShLVm+7QVA7V+deRObfgbBs6GpH3tbg4WvyMZvj7y+X2RPlV+osEQOlXpBgrY+TApyWRSOw3xsyQzbbMk9TrCd0duubBiwULB2++u8FbgLdRxIvYFHaUwRD0yHqQPr799Del2ckTWoCFdfAn8InB8Oixj5oH/cwfaw/o9zV6wycod3TDJ8TpeUgnoCenF9W6SiOrLGkdjJgef6AArrwD4fbQBGTfR+AGTnUANv86nYC3fImWF98OGi0JrsqZJe2G33GCvXf9B+0Rqb192GlTKtnCXPJB0uRJx5xNCr7CBaORw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8opi1K0MeiQJyv0QZ20BufCtDQobycr3wvfcBTvk830=;
 b=V6iT59mB5XjVUII1fQxQzOHbR9lgf7upYDarDChuEfgcHWyj3gEW8k1MjcRvazSf1gIMH3EsEY7nmI11XoCtd1z5WoRW7hu5YcoKJoOkVdKxD3IZRuTnHjZozdOXHbuGUeFuSWTjQg2VXvFwej1eWj7x+LCj/jWJZsp214ZCE0ZEbtGtly8uXDPAjEoq9//4aGoBfjNlm0P4IUsWVNeQCKB+Y8h/zke6UUk3ZX4kpgUTzB8Z8GnBQlIi3Lcu1cwiMnHFbKXZU3JSnfbWKFGXDaGiLUGqNjNXkMMBD/KC//JJjp4aXfwggyBc3fP+JwiihzcIZ6aMY3P72I9QPZ/YKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=transsion.com; dmarc=pass action=none
 header.from=transsion.com; dkim=pass header.d=transsion.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=transsion.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8opi1K0MeiQJyv0QZ20BufCtDQobycr3wvfcBTvk830=;
 b=w8IrB34c/6KDqQIUVlcvQom0N9UdQPJn1iZA1OCFRUDo+1MyhafoWTuZa6k4BoyCyRj4b6zZj1T4KH0Qhxhh/XwKJScodY08b9wcKRm15o/pHLMU6TlYz/kbvPDXFVzAHuS9Qp3COhPDPgCtQAFpveV2QG1+9TXKn9sBwNHJHqM=
Received: from KL1PR0401MB6196.apcprd04.prod.outlook.com
 (2603:1096:820:c7::13) by TYUPR04MB6721.apcprd04.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 11:55:16 +0000
Received: from KL1PR0401MB6196.apcprd04.prod.outlook.com
 ([fe80::f2ee:1e28:9022:99f3]) by KL1PR0401MB6196.apcprd04.prod.outlook.com
 ([fe80::f2ee:1e28:9022:99f3%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 11:55:16 +0000
From: Hongyan Xia <hongyan.xia@transsion.com>
To: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel
 Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek
 Nayak <kprateek.nayak@amd.com>
CC: Jiazi Li <jiazi.li@transsion.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v3] sched: Convert the last bits of deprecated static key
 usage
Thread-Topic: [PATCH v3] sched: Convert the last bits of deprecated static key
 usage
Thread-Index: AQHdktR5QLWxlNkEtkWfUbkkkvZ0Ug==
Date: Wed, 23 Dec 2026 11:55:15 +0000
Message-ID: <20261223115513.18876-1-hongyan.xia@transsion.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=transsion.com;
x-ms-traffictypediagnostic: KL1PR0401MB6196:EE_|TYUPR04MB6721:EE_
x-ms-publictraffictype: Email
client-request-id: b7effd3b-7eaf-44d3-b131-614da6e641ad
request-id: 9c1cbc67-5a92-4d7a-5ae3-08df60eb9bf5
x-ms-office365-filtering-correlation-id: 9c1cbc67-5a92-4d7a-5ae3-08df60eb9bf5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|10067099003|261028144727099003|261022105027099003|6133799003|261022075727099003|261021135927099003|261021123027099003|261022115727099003|261009223027099003|261022113327099003|261021130227099003|261021121427099003|261009221227099003|261026140227099003|261026130827099003|261102123227099003|261026121527099003|921020|56012099006|11063799006|38070700021|260925021911599003|260925022911599003|260925021311599003|18002099003;
x-microsoft-antispam-message-info:
 kL9Y+ey3lPEPYBzKS0ERx3uqApG+qxW/xLFaOJhRn9t1jtLMPEMw8sEPff6et9KTADQeiSkCaAasu2s2HwZaMoqVYpJIWj7FR1vwLQKrhipp7Yw5Ra1xelsL9dSVuWW3aNq1T6MFZTnUn0GG9XQhJVuIBTLDlN+QZTBr66SJ7F6gwMcFkl03sua1qNPoQSZCJW/FUa2UeNb/Lfs/BBoPTf8zzCksY7WI39+ckE1cPGU+5y4S10j3yOI7b9qn6IM2kF8RhV0qwZi8e6Xa2JJThK4eN97Jd6OxaVf8dbpO1uyPgWuaAVYTqYihHi6LTO4sEH0vjUExnlymPNCt6HH+xN57lSQSoa6/XXfNrqAqC1srFieLOoM+CA4ddpDAV241NSoSv8AB0gXKpsO1zc4shZayZmU71QcyDO4aoEFpPybrvj+pEID0MF4GZDJ9wQBc8FMxDHx8O700XV9RIITbgHv//i4p+IyGBnD8zRuzwJ5oGcgB7/xBUEzmDqUnROAq+/AYJEqL1kGZnSZg7S+8a8KMEPn+t/Hv1E8QJ0g3cIN4xgLVPABprzg1s71BCU3fq1U4RZWwr1qFAlXGP1ppJ6G05MBZtDp+z7RnT+QYXwLSfmBpeoCojApXGQTeNEu77hE0woqoVoHPWLBp9JRhXnObB9oNvVkHfuz7tqZWY3FMGKs5bKhGh3eJN1RQ55ET/TQhyayXJ04U5i+cV/oE20hvsitgxz6n1tX7fEaiR836Of8mvHHGoE/5t5imPPZq
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(10067099003)(261028144727099003)(261022105027099003)(6133799003)(261022075727099003)(261021135927099003)(261021123027099003)(261022115727099003)(261009223027099003)(261022113327099003)(261021130227099003)(261021121427099003)(261009221227099003)(261026140227099003)(261026130827099003)(261102123227099003)(261026121527099003)(921020)(56012099006)(11063799006)(38070700021)(260925021911599003)(260925022911599003)(260925021311599003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?T3ZIeDV4TE1iY3l5QWRuNkZ1WURYVzdGNTlST0FGU1UxODNJemc0Z0hXdFh2?=
 =?utf-8?B?QkJYUG1jNVFNYlN1dGRTa3JUazhFU1ZhMHI4dENneVM1Q3FOVngza3JxdDcr?=
 =?utf-8?B?czE5T3dISzlrWmEyZ1pHZVdLcEsrck12a0MrMEtvTWdBNHh6SEpESFhLRjda?=
 =?utf-8?B?NTNiRm9BRlUwQWlSeWUvS2tqMHRWelJFSnJ4emVsZkZJRkYzWnN3c21MNSsv?=
 =?utf-8?B?eWxwUnlaenJiZm5vajR2UWlkNWt4dTJFOXptVms2OGczWnc2OHg0elVhV3BS?=
 =?utf-8?B?cDJleHltOCtjMFNXZ0doL1JxOTl0Q3VJcGx2cWFvOG92bW5xb0NPZVZKSjV0?=
 =?utf-8?B?ekNMcEdUODdJbU5xT2ZmQ0w0blNHZUx3WVlKL1VtbDkrcDU1bUFGeGNBU0ho?=
 =?utf-8?B?RWxsamVaVlZDdTJqVUVhUk1JMHlhWlV2TFRBY1JpaUVyQVFrVHRpQUF2OVF2?=
 =?utf-8?B?UWFWY2NnTy9GVi9GL0hyejFqTTAwQlVBQlM0VkFteWpHTmM2OVIrU2dUOEZP?=
 =?utf-8?B?N01vNllDL2NvTGovREh5U1NteS9pejZrRjRWeHl2NXM0VHV2Z3E4V281Qm5F?=
 =?utf-8?B?T0dmOGg2bG8wQTZJUGdZRnQ4aSsxMUh6cUFDOUZRZS9OZnhwZXdPZGNZa3R6?=
 =?utf-8?B?WTZtTU1STGV5cUhNNGtnRTBZanJmZjhyV0JLbllvd3U1OUl6czVuSzdLb0NO?=
 =?utf-8?B?VzJIU3l6OENTOXJheDd5WEY5TDIzZlg0RmpQSldvRUJWYm10MzBycU9EY0Z4?=
 =?utf-8?B?SkNMQ3F1ZXlkVGhnQkNOU2pnSjFvcXNXcW5TOXowRjUyUG43Sk1ZcW95L0JH?=
 =?utf-8?B?UGFzRUJ2RTNMdmUyWWcyWWZodXBsOEozcGNoTDRSQ0NqY1VMWUQza3VwdWZN?=
 =?utf-8?B?UnhteWtjN3RramJEd3RjVHZ6bGhqdktQSE0xNzlVOUg3Nm9DbnBXR1g1eWRJ?=
 =?utf-8?B?Q3FTQ3JsM0ZYaFFsb0FrT2lhZXJsNDhDaU9tZXBwTytOY0pGalhNU0R1TWFC?=
 =?utf-8?B?TzAwdHc3UmxDWnlaOHhKVkRsVnNXenJRSk5yWmEwaWNhMWVBcXpzcEpRYUxn?=
 =?utf-8?B?VFVnZzU5NGZ6aGsza2xNUVRaVTRWNHFZcDY4eWpKenViMGUzUUtJMnVNazZt?=
 =?utf-8?B?WVVKUmIvblJ2dG84OFpDZ1FPaFFSdzVFRmpLTWNkTDBKdThKcko5MGlYMU01?=
 =?utf-8?B?R0NjMWx4bC9QcjZSbHhKajB6Q2ZvN2JVRjRQQ2tVRkdnanR0S1RwN2wvdis5?=
 =?utf-8?B?V3BnVjBvSzBURU96djBudU42N2tjZTBESHh0dElUTXlKSXpxR1BPZnl1di8r?=
 =?utf-8?B?UjR1QUxiU3E5V0tiRWZCTmE0Tjc4RU8vYk53WlRKZDU4K1RDOEdleExQVitQ?=
 =?utf-8?B?OG9uYzdNZTg4R3poSXZFSGJWd2Q1dEJjMFF1QWdxRW1jUXVtTWlyeWxVUHhD?=
 =?utf-8?B?VU9Td1FxdEs0U2FrYmtKOS8yNVRpNHhPWEVoVTBUT0t6RlZqRTRFZEJla21u?=
 =?utf-8?B?U3NjeXlPS3g1b2RqSGxQOVByeitXRlMvL2dmNWpONEcxMXBnRmdCMHhXakwx?=
 =?utf-8?B?dCtubkdpSmkxai9PUno3d2piNmd4UWFTNHlYSmQrNGRPQ1F5WUhta2kzbnd6?=
 =?utf-8?B?OEc2dUpkS1pCWkljTXJMb0p2a3pkVEtHcml3b0J2cVlGRTdGOHB5NHpRbmlv?=
 =?utf-8?B?bHdUMitSaHlPRVQ0YW9UUWM2dm9tYTdHV2NrdXZlNGVZdmd1WnlUR252UXNs?=
 =?utf-8?B?UEZOaWNqSDhaVHpISG5IeGFKQndxK0Q0dlVURHVXRlgxc1M5L0NNczZTNngy?=
 =?utf-8?B?UTVHSmt6VWdFcmttOXE5UXNZdmZQKzBtZ2RhNFN2Zy9jc2tYRi9hMFNwNHpy?=
 =?utf-8?B?R2hCb3ByRHQ2Y3ZyVThNRi9Ic0VVVFJSek9BZHphVUpETy9xaTJacTdXSkc5?=
 =?utf-8?B?c215eEFZcTFoZ2NpUzg3RFVoSWVOVTQ0dDdlQzk4UGpxVTJXOGRTL0ZzZ0c3?=
 =?utf-8?B?aXpDSUlBSVRtZ2RwTThhSGpnL3FSSmZxY1JLZTBCYVNiamtqQVRtL0xTeVJX?=
 =?utf-8?B?bzZmOWFoSjVrY1BxQk5nU0FBVFVaT3dvMElYeW4ybUl5Ujg0TVhHMGJNY054?=
 =?utf-8?B?RCs3MzFNVy9HTGxHTzBURG5hMjA5eHUxZlA4MmhRc21IVzkrdWIrQlNpUkVU?=
 =?utf-8?B?eGNnZGh1QmVMeGhFWlliVmozMVNGNE8wc1BpL0xISVU3b3NwdUZQRFhDdHgz?=
 =?utf-8?B?WG1ZQkJpN28zN3ZYTnZOb1AzN3BXQzFTS2ptMHVNeHo1NEZXb29TSXQ4ZGNz?=
 =?utf-8?B?ellJaWlPeHlveFhyUkpCdkxYbngxYkFlSWFCUHlhdHVsOEx1anVjZz09?=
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
X-OriginatorOrg: transsion.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KL1PR0401MB6196.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c1cbc67-5a92-4d7a-5ae3-08df60eb9bf5
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 11:55:15.9430
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 2e8503a6-2d01-4333-8e36-6ab7c8cd7ae2
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oqioD9i7GXWoNrrRFJn2VeyYdHxKh8qm7b34hO9gDPESTU8kBnlfbzMXGO0f5p+W0zOfObWimVJ9Fspl/DX622j9vgudADqWgbm/qjsf1KU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYUPR04MB6721

RnJvbTogSG9uZ3lhbiBYaWEgPGhvbmd5YW4ueGlhQHRyYW5zc2lvbi5jb20+CgpSYXcgc3RhdGlj
IGtleXMgaGF2ZSBubyB0eXBlIGluZm9ybWF0aW9uIGFuZCBkbyBub3QgcHJldmVudCBtaXMtbWF0
Y2hlcwoobGlrZSBzdGF0aWNfa2V5X2ZhbHNlKCkgb24gYSBkZWZhdWx0IFRSVUUga2V5KS4gVGhl
IGhlbHBlciBuYW1lcwpzdGF0aWNfa2V5X3t0cnVlL2ZhbHNlfSgpIGFyZSBhbHNvIGNvbmZ1c2lu
ZywgaGVuY2UgdGhlIGRlcHJlY2F0aW9uLgoKQ29udmVydCB0aGUgbGFzdCBzaXRlcyBvZiBkZXBy
ZWNhdGVkIHN0YXRpYyBrZXkgQVBJcyBpbiBzY2hlZHVsZXIuIEFmdGVyCnRoaXMgZml4LCB0aGVy
ZSBpcyB6ZXJvIGRlcHJlY2F0ZWQgQVBJcyBpbiBzY2hlZHVsZXIgY29kZS4KCnNrX2R5bmFtaWNf
KiB1c2VzIHN0YXRpY19rZXlfe2VuYWJsZS9kaXNhYmxlfSgpLCB3aGljaCBhcmVuJ3QgcmVhbGx5
CmRlcHJlY2F0ZWQsIGJ1dCB0YWtlIHRoZSBvcHBvcnR1bml0eSB0byBtb3ZlIHRvIHRoZSBuZXcg
c3RhdGljX2JyYW5jaF8qCkFQSXMgdG8gYmUgY29uc2lzdGVudC4KCk5vIGZ1bmN0aW9uYWwgY2hh
bmdlLiBDb21waWxlIHRlc3RlZCBhbmQgbm8gZ2VuZXJhdGVkIG1hY2hpbmUgY29kZSBkZWx0YQpv
biB4ODYgYW5kIGFhcmNoNjQuCgpTaWduZWQtb2ZmLWJ5OiBIb25neWFuIFhpYSA8aG9uZ3lhbi54
aWFAdHJhbnNzaW9uLmNvbT4KUmV2aWV3ZWQtYnk6IFZhbGVudGluIFNjaG5laWRlciA8dnNjaG5l
aWRAcmVkaGF0LmNvbT4KLS0tCkNoYW5nZWQgaW4gdjM6Ci0gVHdlYWtzIGluIGNvbW1pdCBtZXNz
YWdlIGFzIHN1Z2dlc3RlZAotIFNpbXBsaWZ5IHRoZSBjb2RlIGFzIGEgbG90IG9mIHByZWVtcHRf
ZHluYW1pYyBjb2RlIHdhcyByZW1vdmVkIGJ5CiAgb3RoZXIgcGF0Y2hlcwoKIGtlcm5lbC9zY2hl
ZC9jb3JlLmMgfCA4ICsrKystLS0tCiBrZXJuZWwvc2NoZWQvZmFpci5jIHwgOCArKysrLS0tLQog
MiBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDggZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEva2VybmVsL3NjaGVkL2NvcmUuYyBiL2tlcm5lbC9zY2hlZC9jb3JlLmMKaW5kZXggNGQ2
MzUzMDgyMzM5Li45ZDBiNTM2NjJlMzUgMTAwNjQ0Ci0tLSBhL2tlcm5lbC9zY2hlZC9jb3JlLmMK
KysrIGIva2VybmVsL3NjaGVkL2NvcmUuYwpAQCAtODA4MCw4ICs4MDgwLDggQEAgaW50IHNjaGVk
X2R5bmFtaWNfbW9kZShjb25zdCBjaGFyICpzdHIpCiAJcmV0dXJuIC1FSU5WQUw7CiB9CiAKLSMg
ZGVmaW5lIHByZWVtcHRfZHluYW1pY19rZXlfZW5hYmxlKGYpCXN0YXRpY19rZXlfZW5hYmxlKCZz
a19keW5hbWljXyMjZi5rZXkpCi0jIGRlZmluZSBwcmVlbXB0X2R5bmFtaWNfa2V5X2Rpc2FibGUo
ZikJc3RhdGljX2tleV9kaXNhYmxlKCZza19keW5hbWljXyMjZi5rZXkpCisjIGRlZmluZSBwcmVl
bXB0X2R5bmFtaWNfYnJhbmNoX2VuYWJsZShmKQlzdGF0aWNfYnJhbmNoX2VuYWJsZSgmc2tfZHlu
YW1pY18jI2YpCisjIGRlZmluZSBwcmVlbXB0X2R5bmFtaWNfYnJhbmNoX2Rpc2FibGUoZikJc3Rh
dGljX2JyYW5jaF9kaXNhYmxlKCZza19keW5hbWljXyMjZikKIAogc3RhdGljIERFRklORV9NVVRF
WChzY2hlZF9keW5hbWljX211dGV4KTsKIApAQCAtODA4OSwxMyArODA4OSwxMyBAQCBzdGF0aWMg
dm9pZCBfX3NjaGVkX2R5bmFtaWNfdXBkYXRlKGludCBtb2RlKQogewogCXN3aXRjaCAobW9kZSkg
ewogCWNhc2UgcHJlZW1wdF9keW5hbWljX2Z1bGw6Ci0JCXByZWVtcHRfZHluYW1pY19rZXlfZGlz
YWJsZShwcmVlbXB0X2xhenkpOworCQlwcmVlbXB0X2R5bmFtaWNfYnJhbmNoX2Rpc2FibGUocHJl
ZW1wdF9sYXp5KTsKIAkJaWYgKG1vZGUgIT0gcHJlZW1wdF9keW5hbWljX21vZGUpCiAJCQlwcl9p
bmZvKCJEeW5hbWljIFByZWVtcHQ6IGZ1bGxcbiIpOwogCQlicmVhazsKIAogCWNhc2UgcHJlZW1w
dF9keW5hbWljX2xhenk6Ci0JCXByZWVtcHRfZHluYW1pY19rZXlfZW5hYmxlKHByZWVtcHRfbGF6
eSk7CisJCXByZWVtcHRfZHluYW1pY19icmFuY2hfZW5hYmxlKHByZWVtcHRfbGF6eSk7CiAJCWlm
IChtb2RlICE9IHByZWVtcHRfZHluYW1pY19tb2RlKQogCQkJcHJfaW5mbygiRHluYW1pYyBQcmVl
bXB0OiBsYXp5XG4iKTsKIAkJYnJlYWs7CmRpZmYgLS1naXQgYS9rZXJuZWwvc2NoZWQvZmFpci5j
IGIva2VybmVsL3NjaGVkL2ZhaXIuYwppbmRleCBlYTkwZTBjM2QwY2UuLmI2MDhjMzgzNWM0NCAx
MDA2NDQKLS0tIGEva2VybmVsL3NjaGVkL2ZhaXIuYworKysgYi9rZXJuZWwvc2NoZWQvZmFpci5j
CkBAIC02ODI4LDIxICs2ODI4LDIxIEBAIGVudGl0eV90aWNrKHN0cnVjdCBjZnNfcnEgKmNmc19y
cSwgc3RydWN0IHNjaGVkX2VudGl0eSAqY3VyciwgaW50IGhydGljaykKICNpZmRlZiBDT05GSUdf
Q0ZTX0JBTkRXSURUSAogCiAjaWZkZWYgQ09ORklHX0pVTVBfTEFCRUwKLXN0YXRpYyBzdHJ1Y3Qg
c3RhdGljX2tleSBfX2Nmc19iYW5kd2lkdGhfdXNlZDsKK3N0YXRpYyBERUZJTkVfU1RBVElDX0tF
WV9GQUxTRShfX2Nmc19iYW5kd2lkdGhfdXNlZCk7CiAKIHN0YXRpYyBpbmxpbmUgYm9vbCBjZnNf
YmFuZHdpZHRoX3VzZWQodm9pZCkKIHsKLQlyZXR1cm4gc3RhdGljX2tleV9mYWxzZSgmX19jZnNf
YmFuZHdpZHRoX3VzZWQpOworCXJldHVybiBzdGF0aWNfYnJhbmNoX3VubGlrZWx5KCZfX2Nmc19i
YW5kd2lkdGhfdXNlZCk7CiB9CiAKIHZvaWQgY2ZzX2JhbmR3aWR0aF91c2FnZV9pbmModm9pZCkK
IHsKLQlzdGF0aWNfa2V5X3Nsb3dfaW5jX2NwdXNsb2NrZWQoJl9fY2ZzX2JhbmR3aWR0aF91c2Vk
KTsKKwlzdGF0aWNfYnJhbmNoX2luY19jcHVzbG9ja2VkKCZfX2Nmc19iYW5kd2lkdGhfdXNlZCk7
CiB9CiAKIHZvaWQgY2ZzX2JhbmR3aWR0aF91c2FnZV9kZWModm9pZCkKIHsKLQlzdGF0aWNfa2V5
X3Nsb3dfZGVjX2NwdXNsb2NrZWQoJl9fY2ZzX2JhbmR3aWR0aF91c2VkKTsKKwlzdGF0aWNfYnJh
bmNoX2RlY19jcHVzbG9ja2VkKCZfX2Nmc19iYW5kd2lkdGhfdXNlZCk7CiB9CiAjZWxzZSAvKiAh
Q09ORklHX0pVTVBfTEFCRUw6ICovCiBzdGF0aWMgYm9vbCBjZnNfYmFuZHdpZHRoX3VzZWQodm9p
ZCkKLS0gCjIuNDcuMwoK
