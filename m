Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797022735;
	b=IE0o5Yfi3I8GPPAGI48pDj/RuL5g0SlejTf4mbQgdBeucrbxU9hRCnIl3RnDeXI9Xdu8
	 QfBO2VfR2IatnUq6WpRwk7UFq2p7kD7VrpARyzbshbweVhcWE4GdY6Ozr6/j3qMMtS0W1
	 t2x/hLJOtusGUx5+YGOCPhDTnQfXXY8GVmaw6T3JF3TnCGwwctm2HKpLU8OlON5Va6CGS
	 T/VKoDGivvpfEFJOQ0ft2vUdeJ1mNFFT858kLaS/cRtw9McFNykCp3VZL5gBleyV9jCwr
	 h8KQP62+sFMRwpPTDSvl3NN2gGCnGS0RQ8HUv3lJ0pwQetrfW2gS5pIdjexrS17zHqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022735;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=J0hMaj+IyJNhkw14Jh16JKt2CAdzy3u3pddoiwPi9/M=;
	b=f0eeawDK7cJDoKHSybZrxddFKVudctFgDJtXwBKTuTAwRLuNxYQqg/gKDga04MMcSKCK
	 p2+16qhkdZkkS5ybzVcvWC0zgfSNpyoCJb8ZfcE+jFycNNc0u8nRRTPrXJCqCxKQj3IuZ
	 TzyQRUBbtrcX70O81om/BRlK2Jl59mCKSUTDKoXXPDClSb9BUoONkePw0By8/VuLXjMYG
	 qDuPjIZ7az8lyxqM/DeX6Xr8RlUpHySsgmi4hU0Qd9UhcXQO4A250JCIUhYfcYroqNnck
	 0GTOLKkgHOW+MrKCPrvczaXEZk5yKhQfUo8XnBAg5WuT7LItNq7GsgoFVioAMey2N8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=in-advantage.com;
	spf=pass smtp.mailfrom=in-advantage.com;
	dkim=pass header.d=in-advantage.com header.i=@in-advantage.com header.a=rsa-sha256 header.s=selector2 header.b=RGQrAqIH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.84
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11021084.outbound.protection.outlook.com [40.107.208.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DD0606A31A;
	Fri, 11 Dec 2026 20:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2DD0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=in-advantage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=in-advantage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=in-advantage.com header.i=@in-advantage.com header.a=rsa-sha256 header.s=selector2 header.b=RGQrAqIH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dPWQ7xDMnZjhjNwbQEJcv72yY8hD24/Utn/T2Pqd8HglnRL9lafrqWKhbzG1kHrAXhYuHAUcLnsPeISabG3fv7m27Nm6sJGRdCUGvD5VG6Meorzwk0CSC69c8VD5iyx2/MOjhyeS9/w8AAICgApoj/Ka1rJxJjxVfzY7deRTYm0uy+Fz4nh+5EndeuHmjoOW5Jo4Pv9BdJ/ENigXqmHVxe7ZmFB40MuPJIl7Jxvf9X1VCAhixtmDJh6IVJVXwr0JVfxAIHmRcFcu53PR3Pr+vWEh6vd/mmpNCCyG4lwVqIfJbHIVy1hVLXNu81s1Lp7kfrJFgRYlzhSH3ib/DFRgBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J0hMaj+IyJNhkw14Jh16JKt2CAdzy3u3pddoiwPi9/M=;
 b=WmXRsKDR+pWwAvQ+Un2NBv+LLKEHitbhMas+b+DPFb0XiChxgCuG/l0xx9wLT9jFAqaMnjJXck+fBHFz3R2ZRx4TUzEe7vGxdwoBnyIKl5IwNl/97ck7trAhk76mEJNmf7DkMo7mYOufs2y4+43mcxwlHARpnq9m5D9Lr10aQs6WxBKCAwMRJ+mhLDAsIRxtHU9kuHnr0R/xurSrKT3XelzGBtTag153GJXtjlVMFcdhqTXGkpzBbO+h2KH6tmzZNvV5uz9fza/H/vT6F9V3LdT0mu9pM4CC3VWVX4JTzsf3WDgySHgAXv3Iw7sJOd5mfvDC2qaEN3jcUXJnS1hcPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=in-advantage.com; dmarc=pass action=none
 header.from=in-advantage.com; dkim=pass header.d=in-advantage.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=in-advantage.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J0hMaj+IyJNhkw14Jh16JKt2CAdzy3u3pddoiwPi9/M=;
 b=RGQrAqIHSJ+ldRhcRMBApKuLWlmX8jU4a7ZM5u/AP+0Mn0ONb9KSEdb6DHcxcEBW0Y5rzi+svoj0Gkuyjw7HLjYPhY+VlmEHR6em78fcuZ+bD8G7XESmLOhwqbOk2T71lAbhg5tPJrAsuc8fkfHhtya62nsCc2Z4ZKVwXsaFEhgNTjw5PS7xHpMdlmCYaZD+GPeT833hwxgvgzQQXbUtkfDH83TxDmd5aL8VIxu7PN7J5Erhel4DzJsM+4h5CVDxEKTjMus6iFFI3VZwglQL4F/G/q7RhKNYICvZ5kjftff+unaxjkmTcBl6XfBQtTYDXn3SmKgRraT1GzCJo+Zr4Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=in-advantage.com;
Received: from CH0PR10MB5290.namprd10.prod.outlook.com (2603:10b6:610:dc::14)
 by SA2PR10MB4585.namprd10.prod.outlook.com (2603:10b6:806:11c::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 20:58:53 +0000
Received: from CH0PR10MB5290.namprd10.prod.outlook.com
 ([fe80::fd87:b9a4:818d:5ef5]) by CH0PR10MB5290.namprd10.prod.outlook.com
 ([fe80::fd87:b9a4:818d:5ef5%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 20:58:53 +0000
Date: Fri, 11 Dec 2026 14:58:49 -0600
From: Colin Foster <colin.foster@in-advantage.com>
To: Jens Emil Schulz =?utf-8?Q?=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>
Cc: Lee Jones <lee@kernel.org>, UNGLinuxDriver@microchip.com,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 5/5] mfd: ocelot: Read LAN9645x registers in a single
 SPI transfer
Message-ID: <axxkCUlkoIFC23AN@colin-ia-desktop>
References: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
 <20261204-mfd-ocelot-add-lan9645x-support-v2-5-d0b811aebfbf@microchip.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-mfd-ocelot-add-lan9645x-support-v2-5-d0b811aebfbf@microchip.com>
X-ClientProxiedBy: MN2PR08CA0007.namprd08.prod.outlook.com
 (2603:10b6:208:239::12) To CH0PR10MB5290.namprd10.prod.outlook.com
 (2603:10b6:610:dc::14)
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
X-MS-TrafficTypeDiagnostic: CH0PR10MB5290:EE_|SA2PR10MB4585:EE_
X-MS-Office365-Filtering-Correlation-Id: d839287a-9b21-4957-daf4-08df57c99028
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|366016|23010399003|376014|10067099003|56012099006|261022075727099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	yEq79cMOnAdM3hCdEYxRvB2eplsHo4I717l8kFwHRDTOHIkqmtXuwDZ315laZ9Uf8sTCFkyQutWypaqXzBNzyiZXnlvC7UyKbGoc2ZsuY58wQCuhl7mjL3CDre3XwiD24P9EbDsng6dARRoydmdMT90Y2FPIrM3xNydWskpKKsQKbBchQ/fubJ/h2mRXVyFn7mpb1J/aHsLdHoqozMSJX0/Gx7++cUejWxSXeTG+1JoVUrsJesSwJtL3W0PEg86zywUPgK12vQx7LFsQGz+G9LihFRgK3xceoD1khpSUup49cRiWZv6QcqgM6IKIFuGH7E1KMYdXD2CBZ4Wefn6IvirQxR8E1INEGuwItzu+wqs/SBfxQt8vvCakW8ZRcXz6vAx3P/hZKsPnp4g5us2Z3SiDaoycZz2hRRkbqbgZWUNxncAHrrLmYR0bzrJiEl3P3i0IXmrlIwYtAEzBLNoDqEXYfk5+hw8Xui5maMUynnQRFPGtD757ES2Hq2PgieBJ03QfDhV2IrND4cBa+PPyHTuKdPFoQDbpTvnnWk6bUup5dtNfclQqWVJkP8qk1TJkGV22zxRb4o07HhSN/1DH5QhIyX2r/O2UwRkEzIzO/X9hsu7cQecJcEAVlPJEaE8CnZjXAh0RJogeGaNJ9v2yWOrEwtX1UUh7RnNG4+u4uDU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR10MB5290.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(366016)(23010399003)(376014)(10067099003)(56012099006)(261022075727099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dTd3R2kxdUlFRTdia0QwanlNdUNSUit1VWJXUWI0VmdMUGtZQ3dGRzExaDhn?=
 =?utf-8?B?Sk5BRzMxczhOZEwxUFlDTDZrWjIwVHpZS0pkS2MxdUtQSS90WkluL1NiOEYw?=
 =?utf-8?B?dWpGbGQ3NnlSZm5MZmJXdENTd1dtR3RqYWlkSmw5SDlYMjZFTE1tVGhWbDAx?=
 =?utf-8?B?b01EdkJSQmhiMkt4Y2VXeGNMUTJqRXJjbmhxNEh0NU5mMGUrRjFvaTJoYjJ3?=
 =?utf-8?B?MlpkODIzRGs0Z2F0UEJqb0FPWVlSbW1ZZXhqdzRwTHJybjZNZkRoT016RmdB?=
 =?utf-8?B?S0dIdm14VHkxUUN4cVRBckI3ZS84U1BnTHVQRlR1OE1oZ2RieXpyZkt5dllT?=
 =?utf-8?B?V21CZ3FGa05YRjl1OTZCYStoM2UwSEVyV2p1clorQnNWZnl5eEMxYVgySEJY?=
 =?utf-8?B?eE95VzloQXRKb0ZhLzJZTUZwTTZacVM3QzJnMlNnang3QVpSaTFTQnMxUGFi?=
 =?utf-8?B?cVY4WXZzKzZmYk1pV25tREFpNGVBTWpzYys3VVBRNXAxUFBabGd5OU02TW93?=
 =?utf-8?B?Y2I4bGljWDRHajVzV1hXN29xdjdDRUtydmVlLzA5ajhQbE00M3BENWRZZnpO?=
 =?utf-8?B?S1V3SXAvanUzNHVyMHhxWkE1OTIzcVFDVDJ4V1NTR0FYamltbndqM3dnSzUy?=
 =?utf-8?B?a3BYdmY3eWQwdStCQnR3ZjNDam9FdXpYK3hKdzlVa1hWbzYwWVpwdlVrYTYx?=
 =?utf-8?B?NlBzRWV1N2lENEpTTklMdlkyVVljaHNZSUE1T1BNbDVtaUE2eG9pa1dzMGdq?=
 =?utf-8?B?Z1ZaaUlHMUpLajJmaEREc3RWVVpoT0t5dlBzT2V6b2hmay8vTUFaWjB1ZTJh?=
 =?utf-8?B?dzJGcTNFRGh2SDVpOVUvb2VLOHlFelhWRHIwRmdpNmlQb0lCQ1YwM2NzSW9X?=
 =?utf-8?B?L0p2SlFBZDFvbkthVEhxdHg5cTV2VVVTM0lBcmVEdUozVG5iQVM2dmtiL3dz?=
 =?utf-8?B?TVFKSGFldklYa0NDNVlJeDVFTVhSZzl5OGgwTUZIU21jdmxySGE1VGlFM2JM?=
 =?utf-8?B?MVY0NkgwTGZNY2dOekR5Z05QZndaakNlMjZCNDl2RThPV2I0dm82blQ2Yzdk?=
 =?utf-8?B?R1hGVmVCamcyTStvVUgwQXU2TkdkODErNUxrbUZ5UmYyUVpwTEdsRWsvQ0tk?=
 =?utf-8?B?Q3ZTQnBxRHdiM0g0TEhiWkI1NW5LdXRYK3lZZ2dvOVdkb1JuSEw5WFhwTU9L?=
 =?utf-8?B?eFB5VWNidURONzhWUGJiVDAvSzdnNG9BZTh1RTIxcU11aGpUS0tROVpGeXF2?=
 =?utf-8?B?MVdzK09UQ0QvWldoaWpJeHh0MDR2ZjhPWFhsVVU0MUJhZ05lVlU1bFNNMWFZ?=
 =?utf-8?B?bnJoYUwvNjYyZXFBb2tLbGE2c1NqZUJiZXAvK3hnS1NGNDNuNDc1L3cxSDZh?=
 =?utf-8?B?WGxFWU83WG1oVit3RUdiRW5pSFhvWkhvSHNuZFQ4enU2UUE4MGNzNnErR1R0?=
 =?utf-8?B?bHV1QzdxK0hmV1VpeXJ3Z01ITDF4OE1TcGViUmVuVzl3NVZEaXYzcmpvd2p4?=
 =?utf-8?B?ODJkVkpYOU5QY1p3OUR4VS9UY0NwQlZHTTRQMkVzWjhPaUp3cXBwM1d6NEtT?=
 =?utf-8?B?WkxRQ2pnbURRbHFYZi8zZkJFend4eFRqZTBjWnpJYXdwdWxuVGdiM1pOc0to?=
 =?utf-8?B?Y3hNbitwQjg1SlRpYnQxRC9kTmFTUHArTWtmNkhKYW8yNHNFZVFlYXI2VlR6?=
 =?utf-8?B?MTI1Q0FnQlJuYkhGS2JCK0JQNGQyb1VmMERkYXlmREFETWlGZUZQSXIwVG9M?=
 =?utf-8?B?ZFBONDJwS3FwMldJeG5WelpLK3dvWE1ROFdEdzhHRGVtbnBaM2FmbmdBRUs3?=
 =?utf-8?B?ZHhSRmxESG8vZzgyU0txYVEwSjFxRlk2cDA0ejFKQ1V1c1VQczJSTk5ZaW1R?=
 =?utf-8?B?Z1hLUWozZlc2Y2JNdTNyM2RoekZtUGhScDl5UXN0NnhrU0E2eUNLbzBxNE9H?=
 =?utf-8?B?RkE1ZmNTOUE4Nm93TG5Rb3kvMXhMOXFoWmhGcVZmQWxsRGhCdjVzWmoyMU4z?=
 =?utf-8?B?aXA1ak53RXpMSFY4SXlpNGNoWGNzZjlyRFZORk11L0VVdzMwaExLYUU3blpt?=
 =?utf-8?B?SnNpYkdjbjdEK252djVCeUpBaHVZRk1DdmF1dk1vM2thR2pmcHprNWpveFAy?=
 =?utf-8?B?L09CTzF0UzhGZWJtUE1aMjlRSzZiT0Q5SU93bzNIcUZkT3Z4OHFsVEFSMlVW?=
 =?utf-8?B?TkJHUmJCa0RXZXh6Z292VkdSZ1I4ZytzcHRNUzltR1QrMGdvK0pHdzM2OTlP?=
 =?utf-8?B?cTg4UDRTY25Qa2ZSMXZPRGRGa3lSQ1JsQzlXczVaZkwxZlYva2FTelVaMWgy?=
 =?utf-8?B?YlVmRktrN3FLRHFGWXQ0d3lTZXFjWkdBYXZGdVRzcHlrckdXcGlPTlZraDZQ?=
 =?utf-8?Q?Wsgvd6rKyQQggsSU=3D?=
X-OriginatorOrg: in-advantage.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d839287a-9b21-4957-daf4-08df57c99028
X-MS-Exchange-CrossTenant-AuthSource: CH0PR10MB5290.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:58:53.0250
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 48e842ca-fbd8-4633-a79d-0c955a7d3aae
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KrBvGoW1kcMvikHsbyI6PcNL6TTc44Y7BSAg8/w9NhM0wiq2FBFnq+TjOtJOvUBE/yozkEm3GLvNN7Slyo3HS5zFmfd2C6glW3IlhQnFKVg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4585

On Fri, Dec 04, 2026 at 01:02:40PM +0100, Jens Emil Schulz Østergaard wrote:
> A register read is three SPI transfers: the address, the padding bytes
> and the value. The SPI controller handles each transfer separately, with
> its own setup and interrupt.
> 
> Read the address, the padding bytes and the value of a LAN9645x register
> in one full duplex transfer instead, which removes the handling of two
> transfers from every read. The three transfer read works on the
> LAN9645x as well, this only reduces the cost of a read. The transmit
> and receive buffers are allocated per regmap, so the regmap lock
> serializes their use. The transmit buffer stays zero after the
> address, so a read only copies the address into it.
> 
> With the interrupt driven Atmel SPI controller of a LAN966x host at
> 25 MHz and a GPIO chip select, a register read takes 35.8 us instead of
> 62.2 us, with a standard deviation below 0.1 us over seven runs of
> 13800 reads.
> 
> Half duplex controllers and devices in 3-wire mode cannot transmit and
> receive in one transfer, so fall back to the three transfer read for
> them.
> 
> Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>

For the 7512

Tested-by: Colin Foster <colin.foster@in-advantage.com>

