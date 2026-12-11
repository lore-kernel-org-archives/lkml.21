Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029314;
	b=pIMY9qYoxI8fyGTCIy3hrAICoITTDg299hBL8yC6/dOoMEIN0Av169t9w89LsRHNuUyh
	 8SE5uc/IgLkaEJ9OpE7AmzXxWIrcJCItU8kBTPGs9BaCmB2Ge19w0aVd9V4lLd7KX4fQC
	 6b3Xy3Z8uZjoFeZ6NvkzPyV17d3H1eLgaRJtYNKVFSjvb7h7awzWkqllnzUMoD8dY2LL6
	 WB1sGjOh6rdVtKCPDhzdsUWkKoI5wwlFpwyJg3Bos7VGRqHzTxZ/jKCzobNW0YkFON5Ly
	 PVG/QZ/2fr+VWoyLsD5ewig+AxsT9g29oCT/TpoQKQYXrqwMFK3+Cm1S88m/IGvKXDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029314;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MDID:X-PPE-STACK:
	 X-MDID-O:X-PPE-TRUSTED;
	bh=xjTKsJwMVuzUXt0xmuvnUNxNFvHoT/+hnZ2c3eDoUek=;
	b=i4n7ZxpN0lAZk/Hy+/vx40EPwN/FNWYOfmn5iinXKvDGmd1+CdyGqbIFHI1lhsWYgVJS
	 lDW0R6J2V/4Z0rO51dwjDpju/Iw+LilD3/YXJ1PfYp5SLb0qavXDhjurlAzVHaLEkQfEG
	 /i71xRftHHDkNFgV+/gdXFq5NYmpS3wzKvw4+frrYgECRzbY27BginMMySc/WMHwQ79tG
	 UNL9yv6QO78rI19Q0AvCrHRHFVh5V5qFBTcCux5q+UR58lLhlvzD52VPoHCzmB5GFExR2
	 /07ZIjiL1Svubd21BHY/eDFgyU8ojG+3fykMLcy3u2np5dnafmFwErXSxDQ7oGL4K8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b="f/tGKhxA";
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=0bKdCYIl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE331606A339;
	Fri, 11 Dec 2026 22:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE331606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=f/tGKhxA;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=0bKdCYIl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=xjTKsJwMVuzUXt0xmuvnUNxNFvHoT/+hnZ2c3eDoUek=;
 b=f/tGKhxAZ9quoX/b/tviP63d4KhdYuzFewjzdK67qThMa278eXNokIpFC5jD4JsJEYstJ3EM+qvUhlVF9wHwQHeZU4iKYBlTZn55avjQQUdF64MlRjLJjcGlQKg8sTyVsNRVv6BAUQGOc3Adtvnhr7dySkqB+7nd9WUmK1FxRb9yCNy8tj6Isn/dYufC6j1BAsZPTyr5Jil7n8/szySGcIyrYBUBlsscJy24qC4uPvSuDGrpuRGFN66dhInVptx0/9lKoDLMA/aN/6PXvA/ctwbIGPsqqZk+FV+Wua6LzuD4o0ghMeGnyYSO041Jpc8PAftE3mXrQoTxgB3jk//7cg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022087.outbound.protection.outlook.com [40.93.195.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 2DF90B80076;
	Fri, 11 Dec 2026 22:48:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cQCx/vFqmbdbKpEkYuCm6xjE5+s7ir0R8Z6E//x9Jub9GIwM9W50HaGkjYAsgaKdNhGq+wcRmVyv3ojNmak+lYmhGdM9ouGcXR/rTcCM9R+8R0hl3jbPtR9AzZ3zEXxx3ODOF+6TeJq+lARmsmN5RgvE2d/r+Ql1Pch5oX69Qj2SobkKpKaZnqzKLY/f6IRYxPoShkXx3epP+PJhgo1zysEyaxDXVMFbqbk2oWCcqk16/NxOK3xoQh8CtBKvIXIw3woa6DH1duUA3TQ1HrykFLOBJO0yrS7A/nwJnxBtEAxzBXuC8XN+6nBKt7W8tpMlD/VR8flKjkcqXYDTqYQMBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xjTKsJwMVuzUXt0xmuvnUNxNFvHoT/+hnZ2c3eDoUek=;
 b=Ifp/c5daAUv5D8m7pKP/pglB5Qn2vF9r6VnWgtyDfrLxUCmX8tDwVAugkWMieEO3+EW/h134TuBCgyKTXP5bVYtzF6Xm2OJrZ8/V8F5T6OjkvKicN9Ui3nc9Uk8sk12YUd5y8kPWkYtCVRvgSjQtLOUolC9r62U//F6XwSqXe7Ah6xiFvh/LMe8DypDe7WYh7gZrxvdLaf9WhrjMkhYmzOQS4aVejfjN6bzMe0D77ot2NpYTR8BW7IZfC/+tm0fUW8h7uHlWvcGYhfKcs2LNZnJnyCHd6rdOxJL5m/k8QSKRrwmsHZLZLWO4Eo1pMq7nAuCh4ggFpRGwes7XGJKWcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xjTKsJwMVuzUXt0xmuvnUNxNFvHoT/+hnZ2c3eDoUek=;
 b=0bKdCYIl+Dyu48AOhZ2yyb0Z7wRMyYCpnNwlSf0EOlgf8GU4wyeJjUt3+mIE26XN5SAHf/yeAlZdCZmp5dPws3TrzW0o/tDmS92+yj90UbxF+XSFO9fqfaWiQW3B2AoyYTf3xhRGJfmcwPrG3ua+SE79gAtzhByTmCg6l1cooHu602FSuNGQIqH5GQLddqiWVeR8tQn9+i3OeGlppZB2wE073OMzGCRj93Xo5/GZKial4ePWaqZ4e3c2sD6jb7+w/dcVk7B0zezTIcfQzqT87B6XCt5R9OkmPhO4cvwpfcDVebzND/IpSddwPxpDHnFydg8Nzz2U/MzmU6MCHXkUSg==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:28 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:28 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "jiri@resnulli.us" <jiri@resnulli.us>, "ivecera@redhat.com"
	<ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "cjubran@nvidia.com"
	<cjubran@nvidia.com>, "Oleg.Zadorozhnyi@devoxsoftware.com"
	<Oleg.Zadorozhnyi@devoxsoftware.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v17 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Topic: [PATCH net-next v17 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Index: AQHdge7471KNnmfBskShxV9vUS2mzLdKeYkAgA4GBgA=
Date: Fri, 11 Dec 2026 22:48:28 +0000
Message-ID: <20261211224825.7538-4-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-7-arouhi@sitime.com>
 <179625834679.3146.9981782206942012458@kernel.org>
In-Reply-To: <179625834679.3146.9981782206942012458@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: 21bc3df6-de6d-41ea-6735-08df57d8df7b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|4143699003|5023799004|10067099003|6133799003|261009223027099003|3023799007;
x-microsoft-antispam-message-info:
 /m8n6SXktZsklvjWKEPeY8o5qRZQLW30YkEKr/so7X5/CDDcbrAccrpsFbx9ckxI2nU2Aekqd0QeoGJzQEydxxiP6VP/Y2gnbq5eQlKbiDqPi8Je9JAXxPUajr9h+07xjrV2wVoIjIrIMofrEooEpH+zvISVnNW5Y7IUe8IbY4RMXSgrlf2YrnxtmdXL2oxyCDFThVPLFyHMGEM9n5nx3MW60V8lyD02ltX1m1Jeph0n+C3Nrvp/ZKn0qLmRE14RmYFagInGUO8nGnJasrKmRM7LOyAGNH3aD7H6uNQuNfp+wo0/FdJmvkt5CCN3BSl0vNn95Wr8+vQ5BKyEsWcfgQkcj3OBuB7FOrlUZU6mpeQlIRmudmCQqHotmo8vP1xzPUVff7MfBe+mwYIb+uqrkQuyXtY21g3FYLvh7+bAfv+gkKh9KjVMo2Ve+eJ8/505pgHGYtYw/JddPyyi06vOtPXYQTo+5dzQBfjqSuiOM1SaFi+H5kf8h9c3DHpjkl76RvTmvtAVegIR43dck1PFuUhthd+e5VzbyVMcVyFKdgVPS2E4ZT+0pEdWgdMxoy4rkiFfq8RfObQFSFBEKJ41qkB+aYpWIMev8Y45xKUkmSL5XYGenfPp5lC7qExFkdOl0YSQiGHEunaHP+nXNt88s4erhHRhwtWqwIkeHXnOZ26Grn20tv8reVG3QTfUWgBfCAC5eJAUHvJIN2NY7WHm4Kw64+YjQKPso1zKdAmDIEE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(4143699003)(5023799004)(10067099003)(6133799003)(261009223027099003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UTdqYUJBNTRlQmRGYnpqbWE5ZlZxeFBUWm4wMi83cm03L1NDZmM5SFZCTkhv?=
 =?utf-8?B?NWFFYnhjMCt3RkJ1bjI5Z2p3NUdhU013REVpb0lTd1FBcXBRaVA1QXh1SXBu?=
 =?utf-8?B?NzQrOXh5WlhrYWwralA2Qm9ieFVMNngveXFvaGZ0V0Y1VTN0MEZQTmVsMElF?=
 =?utf-8?B?b2R2cjVQUmtVZ09CWVRzanB6UHhBcUUyTnN4TnZKUXlrdzZSd0VBUFdrVWJK?=
 =?utf-8?B?U3dYejlEdzh2WDhBQUIrSXZ5c3EwU3JlSWl3U1FsWkFyZWpXVzdXSlFkOUUv?=
 =?utf-8?B?VXJjYmw5VTRPbUNsUVIvbk9JNTRaY2U2ME5NVlMwZFNWd0pwMGR6N3dqaXho?=
 =?utf-8?B?eTljN1JibnNMZEhaZzZyZUlpbENuR0JKL0hTOEdZdTJGb3h4OGdzcm5LUXJk?=
 =?utf-8?B?N1pRbVdrSkJJaU9ObDlmUnFLQUpmYnFHNG8zdUlxT3dnN2NieXowdFBydnBM?=
 =?utf-8?B?UFB1N2J2b1VJQ0grYWUwUVd2clRDZERqQ0VoQ284emJOOG90d2FoWkNYQmpq?=
 =?utf-8?B?VU5kN1ZzQnNWSDZzV211OE5aL3pGRHYzZDVxZnM5QjNWMEJOZHg4dmp5c3VR?=
 =?utf-8?B?NVVnTkJwMWF4dW13RkY4dUdvbXRnbFdBUmlXNGE4QlprR2luWlFuQVMzVUJq?=
 =?utf-8?B?UEJVREFSZjRGTkI4b0d4RnNHQ1NIYUV3M2VCQXQ0MEdvR21pWkJMUmF3alkv?=
 =?utf-8?B?Y2p4OFdqaDBxWXJOMDM0MHYwMXVra2tMaUh6U0hNbXBSQm4xWUhQVmxoVnJm?=
 =?utf-8?B?TzJPcXRLaHloZldWTGVtR0RUTUFWTlZucCthQy9RVVhQZEpzemwrd2V1RDI1?=
 =?utf-8?B?R1ZLTzFmRmZvczFwUFQxdFFiWU0ybmprZFhSb3FxWDV4a2t3RllzWHZ4Tm1a?=
 =?utf-8?B?bFZEVjFDcUlDVU5RblNvMjRoV1JuMFl5WTV6alVubmR6b0tlQ2ZnblhjaFE2?=
 =?utf-8?B?dkZUcTB6ZWZPZEFXbG1OQXlGRXJ4aHc5UlQ3bEs4YjlYdzBDemFMRHZ1dDYz?=
 =?utf-8?B?RVJzaTQvVWFBZHVtbC9ZbUxuOUNXSjM5KzhLQ0FrbThjVHZWbXhDL3NhUmVZ?=
 =?utf-8?B?NHlucSs0SGxEblVlMFpPWjl4aVlrWDRpZ0N2NmFnWGxBQ0hxT1JPSGdnK1k2?=
 =?utf-8?B?OEtIUGx5Wk9qbmxtd2pGUDdFVCtnc1Y2cnF6ZUxzRklrUmFuNTlRSW9tTzhw?=
 =?utf-8?B?OUVHaVlidzlHYWNuNGZLS2x1b2VyRUhCS1ZENCt5N0hMQ3NsUDVvVnRoTHNo?=
 =?utf-8?B?RDBSZnVuU1pYN2YyREpTdVF3NGpaQWRSZHNEekFVa3FVSGhsb1ZBcG10VDJY?=
 =?utf-8?B?dnF0Tm56QzFQNVZNQjIzRDRwekd4TnFHV2ZHUFZRVFhaTGNpVk9rS1g2c2R1?=
 =?utf-8?B?UkozU0c2UVRQTDgrVCtTYTR6NFNRbkNWRE9oaGpCdFk0Y3ZKSUZ6am81NHk1?=
 =?utf-8?B?UW5LMDJsK2UvVUhYOVBSZXhXV0RWbS9kYkdZSEYwbTFKT0Y1UlJ3ck5MMyt5?=
 =?utf-8?B?VDhyazQwdFp5UEttTnNTWTVNTGo3bW5RV3RtdWg3cEJTb083YXl6enZKWjBp?=
 =?utf-8?B?R3ZzdEFheWhtQVFIRlRXK1RjbmhLQzdRa0RZSCs3ZFN6cjU3cXlPU055S3px?=
 =?utf-8?B?WVdFcklVeCtleG9uMmZYWGRUQnVBKyszQjVLNjZicTNHTDArWC9TczZUdjFV?=
 =?utf-8?B?dThYZFowa3c2NStXWWVTN3I2Q2J5WENoYkFyU1paMnJ3WFVneUpRWUZZeTg5?=
 =?utf-8?B?cjVVcmdtbGtZMFBLcHFNSGpydFZrUlZGejYvSVBsQTVlMS9CM2RKYkYzTFNm?=
 =?utf-8?B?NUIxNDEzZXZ5VGYxRERMNnl6eHZnbWJFdVU3SjdsWno1d3NyUEpneXllRnlk?=
 =?utf-8?B?QXljWUFJTE1QN0pySWsyMXdEZXk3cnBLQlJxMkFQT1dtZFBPUHpSVzQ0RWt2?=
 =?utf-8?B?RndLTUV3VmxRaDdnT1pZcDBuUjdYMnV0b2g1a1haT2tiOUxXYjdJWlZNNVhz?=
 =?utf-8?B?QUlYQVVZeW9vM2ZyUWRrVmZQZ0EzME45WEdPVXptNG41RmliaGFOSFRvWG8r?=
 =?utf-8?B?bnJnK0Z5MThXaGFycHc3c1pxZ0gzeTUxZkZaWlZXRjlpbjlxa2hjbm1kRmhi?=
 =?utf-8?B?L21yY2xMQWV2UkZkYXIxNDdDT0RPbStCY1lsN2RnWUJIZklVRzVndnM1aUlU?=
 =?utf-8?B?TDA4RTBvMk9RUlRxZm9oeVY2R0pGNk1QQWZwbEtiU2M3d25UTkNYTkdmNVk4?=
 =?utf-8?B?RzhHSTVPSDRnNWZRd3kwMGs5engwNXZ6aWsyTTFONWpHMFRBQzhwSlVCQTRE?=
 =?utf-8?Q?0CzO6rqBYg9C7LtSeD?=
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
	OOU5ocevB4ZdOSOErjENPsrX7OXkxtVhHhf77Xc1e1yDIeLfnBC5OcLOO0hrJcwaQt0h137yPo0PqiKgkuk3zTPANxBq8J6Xx1OFp7abNhmhLqzr6N7aE9QDnV0PhqErLd11p+b6RZFeCu8RUvoH9Vg6Lu4gYfAFsc36oNEyyaD9gqHCsJ14NrMso/cCmQmGDo33VUEOWLt8+a6hFEPTuA6fUa1Hy8JbiPOyXwrcZWMtX/W2gw5bhLEAjJoz07YV/eZDs8iNOUEoNbhmQ7eQBCiuAToeuj2TzMolCe9Al+lvj7hMXRR/4TGb+7l2krjhvr/4f3vqMj9fiwOLFejb0g==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21bc3df6-de6d-41ea-6735-08df57d8df7b
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:28.3466
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SUxnF+/q38wigpxp8z46tdZLfwZd4KOFd36APd0M4FqEf6l4GUtXqJrintPTgcyoTVkYZY0fsjboYtc/mcNqKw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029311-PlhcnHjh5Fxa
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797029311;PlhcnHjh5Fxa;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gVGh1LCAwMyBEZWMgMjAyNiAwMDozOTowNiArMDAwMCwgbmV0ZGV2LWJvdCtzYXNoaWtvQGtl
cm5lbC5vcmcgd3JvdGU6Cgo+ID4gKwkJCQkJICAgICAgJnBhZF9uKTsKPiA+ICsJaWYgKHJjKQo+
ID4gKwkJcmV0dXJuIHJjOwo+ID4gKwo+ID4gKwkqbXV0ZWQgPSBwYWRfcCAmJiBwYWRfbjsKPiA+
ICsJKnBhcnQgPSBwYWRfcCAhPSBwYWRfbjsKPgo+IFtTZXZlcml0eTogTWVkaXVtXQo+IENhbiB0
aGlzIHJlcG9ydCBhIHNpbmdsZS1wYWQgQ01PUyBvdXRwdXQgYXMgZHJpdmluZyB3aGVuIGl0cyBv
bmx5IGxpdmUgcGFkCj4gaXMgdHJpLXN0YXRlZD8KPgo+IHNpdDk1MzF4X291dHB1dF9tb2RlX2Zl
dGNoKCkgbWVyZ2VzIENNT1NfRU5QIChiaXQgMikgYW5kIENNT1NfRU5OIChiaXQgMykKPiBpbnRv
IG9uZSBvdXQtPmNtb3MgZmxhZywgc28gdGhlIGRyaXZlciBsb3NlcyB0cmFjayBvZiB3aGljaCBw
YWQgaXMKPiBlbmFibGVkLiBUaGUgcmVncy5oIGNvbW1lbnQgc2F5cyBlaXRoZXIgYml0IHNldCBt
ZWFucyBzaW5nbGUtZW5kZWQsICJvbmUKPiBwYWQsIG9yIGJvdGggYXMgQ01PUyIuCj4KPiBTdXBw
b3NlIG9ubHkgb25lIENNT1MgcGFkIGlzIGVuYWJsZWQgYW5kIHRoZSBsb2FkZWQgcHJvZmlsZSBm
b3JjZXMgdGhhdAo+IHBhZCB0byBIaS1aLiBUaGUgdW51c2VkIHBhZCdzIHBhaXIga2VlcHMgaXRz
IGRlZmF1bHQgKG5vdCBmb3JjZWQpLiBUaGVuCj4gbXV0ZWQgaXMgZmFsc2UgaGVyZSwgYW5kIHNp
dDk1MzF4X291dF9zdGF0ZV9mZXRjaCgpIHJlY29yZHMgdGhlIG91dHB1dCBhcwo+IGRyaXZpbmc6
Cj4KPiAgICAgb3V0LT5lbmFibGVkID0gIW11dGVkOwo+Cj4gQXQgdGhpcyBjb21taXQgdGhlIHZh
bHVlIGlzIG9ubHkgY2FjaGVkLiBPbmNlICJkcGxsOiBzaXQ5NTMxeDogaW1wbGVtZW50Cj4gb3V0
cHV0IHBpbiBzdGF0ZSBvbiBhIERQTEwiIHJlZ2lzdGVycyBvdXRwdXQgcGlucywgd291bGQgdGhp
cyBvdXRwdXQgc2hvdwo+IHVwIGFzIENPTk5FQ1RFRCB0byB1c2Vyc3BhY2U/IEFuIHVubXV0ZSB3
b3VsZCBhbHNvIHB1dCB0aGUgcHJvZmlsZSdzIGZvcmNlCj4gYmFjayBvbiB0aGUgbGl2ZSBwYWQu
IFRoZSBvdXRwdXQgd291bGQgdGhlbiBrZWVwIHJlcG9ydGluZyBDT05ORUNURUQgd2l0aAo+IG5v
IHNpZ25hbC4gVGhlIGxvZ2ljIGlzIHRoZSBzYW1lIGF0IHRoZSBlbmQgb2YgdGhlIHNlcmllcy4K
Pgo+IFNob3VsZCB0aGUgbXV0ZSBjaGVjayB1c2Ugb25seSB0aGUgcGFpcnMgZm9yIHRoZSBwYWRz
IHRoYXQgRU5QL0VOTgo+IGFjdHVhbGx5IGVuYWJsZT8KClllcy4gSW4gdjE4IEBjbW9zIGtlZXBz
IGJvdGggcGFkIGVuYWJsZXMgKEVOUCBhbmQgRU5OKSwgYW5kIGEgc2luZ2xlLXBhZApvdXRwdXQg
aXMganVkZ2VkIG9uIGl0cyBsaXZlIHBhZCBvbmx5LiBUaGUgcGFydGx5LW11dGVkIHN0YXRlIGFw
cGxpZXMKb25seSB3aGVuIGJvdGggcGFkcyBhcmUgZW5hYmxlZC4KCj4gPiArCXsgU0lUOTUzMVhf
UkVHX0VFUFJPTV9CVVNfTk9USUYsIEdFTk1BU0soNCwgMCkgfSwKPiA+ICsJeyBTSVQ5NTMxWF9D
TEtNT05fUF9OT1RJRl8wMSwgR0VOTUFTSyg3LCAwKSB9LAo+ID4gKwl7IFNJVDk1MzFYX0NMS01P
Tl9QX05PVElGXzIzLCBHRU5NQVNLKDcsIDApIH0sCj4gPiArCXsgU0lUOTUzMVhfQ0xLTU9OX05f
Tk9USUZfMDEsIEdFTk1BU0soNywgMCkgfSwKPiA+ICsJeyBTSVQ5NTMxWF9DTEtNT05fTl9OT1RJ
Rl8yMywgR0VOTUFTSyg3LCAwKSB9LAo+ID4gK307Cj4KPiBbU2V2ZXJpdHk6IE1lZGl1bV0KPiBX
aGF0IGhhcHBlbnMgaWYgdGhlIGxvYWRlZCBwcm9maWxlIHJvdXRlcyBhIHN0aWNreSBzb3VyY2Ug
dG8gSU5UUkIgdGhhdAo+IHRoaXMgdGFibGUgZG9lcyBub3QgY292ZXI/Cj4KPiBUaGUgZHJpdmVy
IG5ldmVyIHJlYWRzIG9yIHByb2dyYW1zIHRoZSBJTlRSQiBlbmFibGUvbWFzayBjb25maWd1cmF0
aW9uLCBzbwo+IHRoZSBwcm9maWxlIGRlY2lkZXMgd2hpY2ggc291cmNlcyByZWFjaCBJTlRSQi4g
U29tZSBsYXRjaGVzIHdvdWxkIG5ldmVyIGJlCj4gYWNrbm93bGVkZ2VkOgo+Cj4gICAtIGEgTk9U
SUZZIHJlZ2lzdGVyIHRoYXQgaXMgbWlzc2luZyBmcm9tIHRoaXMgbGlzdAo+ICAgLSBiaXRzIG91
dHNpZGUgdGhlIG1hc2tzIGxpc3RlZCBoZXJlLCBmb3IgZXhhbXBsZSBvdXRzaWRlIEdFTk1BU0so
MywgMCkKPiAgICAgaW4gT1VURVJfTE9MX05PVElGLCBvciBvdXRzaWRlIEdFTk1BU0soNSwgNCkg
fCBHRU5NQVNLKDEsIDApIGluCj4gICAgIENNT05fTk9USUYKPgo+IEluIHRoYXQgY2FzZSBzaXQ5
NTMxeF9jbGVhcl9ub3RpZmljYXRpb25zKCkgZmluZHMgbm90aGluZyBsYXRjaGVkLiBXaXRoCj4g
SU5UUkIgc3RpbGwgYXNzZXJ0ZWQsIHNpdDk1MzF4X2lycV90aHJlYWRfZm4oKSB0aGVuIGRvZXM6
Cj4KPiAgICAgaWYgKCFsYXRjaGVkKQo+ICAgICAgICAgcmV0dXJuIElSUV9OT05FOwo+Cj4gVGhl
IGhhbmRsZXIncyBvd24gY29tbWVudCBzYXlzIGEgc3RpbGwtYXNzZXJ0ZWQgSU5UUkIgIndvdWxk
IGZpcmUgYWdhaW4gYXQKPiBvbmNlIiBhZnRlciBJUlFGX09ORVNIT1QgdW5tYXNrcyB0aGUgbGlu
ZS4gVGhlIGlycV9hY2tfZmFpbHMgY3V0b2ZmIG9ubHkKPiBjb3VudHMgZmFpbGVkIEkyQyByZWFk
cywgbm90IHRoaXMgY2FzZS4KPgo+IENvdWxkIHRoZSBsaW5lIHRoZW4gcmVmaXJlIGNvbnRpbnVv
dXNseSwgd2l0aCBhYm91dCB0ZW4gcGFnZWQgSTJDCj4gdHJhbnNmZXJzIHBlciBwYXNzLCB1bnRp
bCB0aGUgc3B1cmlvdXMtSVJRIGRldGVjdG9yIGRpc2FibGVzIGl0PyBUaGUgbGlzdAo+IGlzIHRo
ZSBzYW1lIGF0IHRoZSBlbmQgb2YgdGhlIHNlcmllcywgYW5kIG5vIGxhdGVyIHBhdGNoIHByb2dy
YW1zIHRoZQo+IElOVFJCIG1hc2tzLgoKVGhlIG1hc2tzIGluIHNpdDk1MzF4X25vdGlmc1tdIGNv
dmVyIGV2ZXJ5IGRlZmluZWQgYml0IG9mIHRoZQpJTlRSX01BU0tfMS4uOSBzb3VyY2VzOyB0aGUg
b3RoZXIgYml0cyBhcmUgcmVzZXJ2ZWQgaW4gdGhlIHJlZ2lzdGVyIG1hcC4KVGhlIGRyaXZlciBk
b2VzIG5vdCBwcm9ncmFtIHRoZSBJTlRSQiBtYXNrcywgc28gYSBjb25maWd1cmF0aW9uIHRoYXQK
cm91dGVkIHNvbWUgb3RoZXIgc291cmNlIHRvIElOVFJCIHdvdWxkIGJlIG91dHNpZGUgd2hhdCB0
aGUgcmVnaXN0ZXIgbWFwCmRlZmluZXMuIEluIHRoYXQgY2FzZSB0aGUgaGFuZGxlciBmaW5kcyBu
byBsYXRjaCBzZXQgYW5kIHJldHVybnMKSVJRX05PTkUsIGFuZCB0aGUgc3B1cmlvdXMtaW50ZXJy
dXB0IGRldGVjdG9yIGRpc2FibGVzIHRoZSBsaW5lOyB0aGUKcG9sbCBrZWVwcyBtb25pdG9yaW5n
IHRoZSBwYXJ0LgoKPiA+ICsJICogQ2xlYXIgdGhlIFcxQyBub3RpZmljYXRpb24gbGF0Y2hlcyBv
biBwYWdlcyAwIGFuZCA2IGFmdGVyIGFjdGluZyBvbgo+ID4gKwkgKiB0aGVtOyB3aGlsZSBzZXQg
dGhleSBrZWVwIElOVFJCIGFzc2VydGVkLgo+ID4gKwkgKi8KPiA+ICsJbXV0ZXhfbG9jaygmc2l0
ZGV2LT5tdWx0aW9wX2xvY2spOwo+ID4gKwlyYyA9IHNpdDk1MzF4X2NsZWFyX25vdGlmaWNhdGlv
bnMoc2l0ZGV2LCAmbGF0Y2hlZCk7Cj4gPiArCW11dGV4X3VubG9jaygmc2l0ZGV2LT5tdWx0aW9w
X2xvY2spOwo+Cj4gW1NldmVyaXR5OiBMb3ddCj4gQ2FuIGEgbGF0Y2ggZXZlbnQgYmUgYWNrbm93
bGVkZ2VkIGhlcmUgYmVmb3JlIGl0cyBzdGF0dXMgaGFzIGJlZW4gcmVhZD8KPgo+IFRoZSBzZXF1
ZW5jZSBpbiB0aGlzIGZ1bmN0aW9uIGlzOgo+Cj4gICAxLiByZWFkIHRoZSBzdGF0dXMgdW5kZXIg
bXVsdGlvcF9sb2NrLCB0aGVuIGRyb3AgdGhlIGxvY2sKPiAgIDIuIHNlbmQgdGhlIERQTEwgY2hh
bmdlIG5vdGlmaWNhdGlvbnMsIHdoaWNoIHRha2UgZHBsbF9sb2NrIGFuZCBidWlsZAo+ICAgICAg
bmV0bGluayBtZXNzYWdlcwo+ICAgMy4gd3JpdGUgYmFjayBldmVyeSBsYXRjaCBiaXQgdGhhdCBp
cyBzZXQgYXQgdGhhdCBtb21lbnQKPgo+IEEgbG9jayBvciBob2xkb3ZlciBldmVudCB0aGF0IGxh
dGNoZXMgYmV0d2VlbiBzdGVwcyAxIGFuZCAzIGFzc2VydHMKPiBJTlRSQi4gc2l0OTUzMXhfaXJx
X3RocmVhZF9mbigpIHRoZW4gZWl0aGVyIGJsb2NrcyBvbiBtdWx0aW9wX2xvY2sgb3IgcnVucwo+
IGFmdGVyIHRoaXMgY2xlYXIsIHNvIGl0IHNlZXMgbGF0Y2hlZCA9PSBmYWxzZSBhbmQgcmV0dXJu
cyBiZWZvcmUgcXVldWVpbmcKPiB0aGUgZWFybHkgdGljazoKPgo+ICAgICBpZiAoIWxhdGNoZWQp
Cj4gICAgICAgICByZXR1cm4gSVJRX05PTkU7Cj4KPiAgICAga3RocmVhZF9tb2RfZGVsYXllZF93
b3JrKHNpdGRldi0+a3dvcmtlciwgJnNpdGRldi0+d29yaywgMCk7Cj4KPiBUaGUgaW50ZXJydXB0
IGNvdW50cyBhcyB1bmhhbmRsZWQgYW5kIHRoZSBlYXJseSB0aWNrIG5ldmVyIHJ1bnMuIFRoZQo+
IGNoYW5nZSBpcyB0aGVuIHNlZW4gdXAgdG8gU0lUOTUzMVhfU1RBVFVTX1BPTExfTVMgbGF0ZXIs
IGFuZCBhIHRyYW5zaWVudAo+IHRoYXQgcmV2ZXJ0cyB3aXRoaW4gdGhhdCB3aW5kb3cgaXMgbmV2
ZXIgcmVwb3J0ZWQuIFRoZSBvcmRlcmluZyBpcyB0aGUKPiBzYW1lIGF0IHRoZSBlbmQgb2YgdGhl
IHNlcmllcy4KPgo+IFdvdWxkIGVpdGhlciBvZiB0aGVzZSBjbG9zZSB0aGUgd2luZG93OiBjbGVh
cmluZyB0aGUgbGF0Y2hlcyBiZWZvcmUKPiByZWFkaW5nIHRoZSBzdGF0ZSwgb3IgcmVxdWV1aW5n
IGFuIGltbWVkaWF0ZSB0aWNrIHdoZW4gdGhpcyBjbGVhciBmaW5kcwo+IGJpdHMgc2V0PwoKWWVz
LiBJbiB2MTggdGhlIHBvbGwgY2xlYXJzIHRoZSBsYXRjaGVzIGF0IHRoZSBzdGFydCBvZiBpdHMg
Zmlyc3QgbG9ja2VkCnNlY3Rpb24sIGJlZm9yZSBpdCByZWFkcyB0aGUgc3RhdGUuIEEgbGF0Y2gg
c2V0IGFmdGVyIHRoZSBjbGVhciBpcwplaXRoZXIgcmVhZCBpbiB0aGUgc2FtZSBwYXNzIG9yIGtl
ZXBzIElOVFJCIGFzc2VydGVkLgoKPiA+ICsJbXV0ZXhfbG9jaygmc2l0OTUzMXhfY2xvY2tfaWRz
X2xvY2spOwo+ID4gKwlpZiAoc2l0OTUzMXhfY2xvY2tfaWRfdXNlZChzaXRkZXYtPmNsb2NrX2lk
KSkgewo+ID4gKwkJZGV2X3dhcm4oc2l0ZGV2LT5kZXYsCj4gPiArCQkJICJjbG9jayBpZCAweCUw
MTZsbHggaXMgaW4gdXNlIGJ5IGFub3RoZXIgcGFydCwgY2xvY2sgaWQgZnJvbSB0aGUgSTJDIGJ1
cyBhbmQgYWRkcmVzc1xuIiwKPiA+ICsJCQkgc2l0ZGV2LT5jbG9ja19pZCk7Cj4gPiArCQlyYyA9
IHNpdDk1MzF4X2J1c19jbG9ja19pZChzaXRkZXYpOwo+Cj4gW1NldmVyaXR5OiBMb3ddCj4gRG9l
cyB0aGlzIG1ha2UgdGhlIGNsb2NrX2lkIG9mIGEgZ2l2ZW4gcGFydCBkZXBlbmQgb24gYmluZCBv
cmRlcj8KPgo+IFdoZW4gdHdvIHBhcnRzIHByb2R1Y2UgdGhlIHNhbWUgZGllLUlEIGNsb2NrX2lk
LCB0aGUgb25lIHRoYXQgYmluZHMgZmlyc3QKPiBrZWVwcyBpdC4gT25seSB0aGUgbGF0ZXIgb25l
IG1vdmVzIHRvIHRoZSBPVUkvYnVzL2FkZHJlc3MgaWQuCj4KPiBUd28gcGFydHMgY2FuIHNoYXJl
IGFuIGlkIGlmIHRoZSBkaWUgSUQgaXMgbm90IHVuaXF1ZS4gVGhleSBjYW4gYWxzbyBzaGFyZQo+
IG9uZSBiZWNhdXNlIHNpdDk1MzF4X2Rlcml2ZV9jbG9ja19pZCgpIGZvbGRzIG5pbmUgYnl0ZXMg
aW50byA2NCBiaXRzOgo+Cj4gICAgIGlkIF49ICh1NjQpZGllWzBdIDw8IDU2Owo+Cj4gc28gdHdv
IGRpZmZlcmVudCBkaWUgSURzIGNhbiBmb2xkIHRvIHRoZSBzYW1lIHZhbHVlLgo+Cj4gVGhlIGNs
b2NrX2lkIGlkZW50aWZpZXMgdGhlIERQTEwgZGV2aWNlcyBhbmQgcGlucyB0byB1c2Vyc3BhY2Ug
dGhyb3VnaAo+IG5ldGxpbmsuIEFzeW5jIG9yIGRlZmVycmVkIHByb2JlLCBhIGRpZmZlcmVudCBt
b2R1bGUgbG9hZCBvcmRlciwgb3IgYW4KPiB1bmJpbmQvcmViaW5kIGNhbiBjaGFuZ2Ugd2hpY2gg
cGFydCBiaW5kcyBmaXJzdC4gQ291bGQgdGhlIHR3byBpZHMgdGhlbgo+IHN3YXAgYmV0d2VlbiBw
aHlzaWNhbCBwYXJ0cyBhY3Jvc3MgcmVib290cz8KPgo+IFRoZSBjb21taXQgbWVzc2FnZSBtZW50
aW9ucyB0aGUgZmFsbGJhY2sgZm9yIGEgZHVwbGljYXRlIElELCBidXQgbm90IHRoYXQKPiB0aGUg
cmVzdWx0IGRlcGVuZHMgb24gb3JkZXIuIFRoZSBjb2RlIGlzIHRoZSBzYW1lIGF0IHRoZSBlbmQg
b2YgdGhlCj4gc2VyaWVzLgoKT25seSB3aGVuIHR3byBwYXJ0cyByZXBvcnQgdGhlIHNhbWUgZGll
IElELiBUaGUgdjE4IG1lc3NhZ2UgYW5kIHRoZQpjb21tZW50IHNheSBzbzogdGhlIHBhcnQgYm91
bmQgbGF0ZXIgdGFrZXMgdGhlIGJ1cyBpZC4KCj4gPiArCQkJCSAgICAgICBjb25zdCBzdHJ1Y3Qg
ZHBsbF9kZXZpY2UgKmRwbGwsCj4gPiArCQkJCSAgICAgICB2b2lkICpkcGxsX3ByaXYsCj4gPiAr
CQkJCSAgICAgICBlbnVtIGRwbGxfcGluX3N0YXRlICpzdGF0ZSwKPiA+ICsJCQkJICAgICAgIHN0
cnVjdCBuZXRsaW5rX2V4dF9hY2sgKmV4dGFjaykKPiA+ICt7Cj4gPiArCSpzdGF0ZSA9IERQTExf
UElOX1NUQVRFX0NPTk5FQ1RFRDsKPgo+IFtTZXZlcml0eTogTWVkaXVtXQo+IElzIENPTk5FQ1RF
RCBjb3JyZWN0IGhlcmUgbm8gbWF0dGVyIHdoYXQgdGhlIFBMTCBoYXMgc2VsZWN0ZWQ/Cj4KPiBU
aGUgZHBsbC55YW1sIHNwZWMgZGVmaW5lcyB0aGUgY29ubmVjdGVkIHN0YXRlIGFzICJwaW4gY29u
bmVjdGVkLCBhY3RpdmUKPiBpbnB1dCBvZiBwaGFzZSBsb2NrZWQgbG9vcCIuIFRoZSBYTyBpcyBh
IHNlbGVjdGFibGUgcHJpb3JpdHktdGFibGUgc291cmNlOgo+IHNpdDk1MzF4X2h3X3NyY19pbnB1
dCgpIG1hcHMgU0lUOTUzMVhfUFJJT19TUkNfT0NYTyB0byB0aGUgWE8gcGluIGlkLgo+IHNpdDk1
MzF4X2NoYW5fc3RhdGVfZmV0Y2goKSBhbHJlYWR5IGNhY2hlcyB0aGUgYWN0aXZlIHNlbGVjdGlv
bjoKPgo+ICAgICBjaGFuLT5zZWxlY3RlZF9yZWYgPQo+ICAgICAgICAgc2l0OTUzMXhfaHdfc3Jj
X2lucHV0KGlucHV0X3NlbCAmIFNJVDk1MzFYX1BSSU9fTklCQkxFX01BU0spOwo+Cj4gU28gYSBQ
TEwgbG9ja2VkIHRvIElOMCB3b3VsZCBzdGlsbCByZXBvcnQgdGhlIFhPIGFzIGl0cyBhY3RpdmUg
aW5wdXQuCj4KPiBUaGlzIGZ1bmN0aW9uIGlzIHRoZSBzYW1lIGF0IHRoZSBlbmQgb2YgdGhlIHNl
cmllcy4gQnkgdGhlbiwgaW5wdXQgcGlucyBpbgo+IGF1dG9tYXRpYyBtb2RlIHJlcG9ydCBvbmx5
IFNFTEVDVEFCTEUgb3IgRElTQ09OTkVDVEVELiBUaGF0IGxlYXZlcyB0aGUgWE8KPiBhcyB0aGUg
b25seSBDT05ORUNURUQgcGluIG9uIGFuIEFVVE9NQVRJQyBEUExMLiBJdCByZXBvcnRzIENPTk5F
Q1RFRCBldmVuCj4gdGhvdWdoIGl0IGxhY2tzIHRoZSBDT05ORUNURURfT1ZFUlJJREUgY2FwYWJp
bGl0eSB0aGF0IGRwbGwucnN0IHJlcXVpcmVzCj4gZm9yIGEgQ09OTkVDVEVEIHBpbiBpbiBhdXRv
bWF0aWMgbW9kZS4gVGhlIGxhdGVyIHBhdGNoZXMgYWxzbyBhZGQgcHJpb19nZXQKPiBmb3IgdGhl
IFhPLgo+Cj4gT24gYSBtYW51YWwtc2VsZWN0IFBMTCwgYm90aCB0aGUgWE8gYW5kIHRoZSBzZWxl
Y3RlZCBpbnB1dCB3b3VsZCByZXBvcnQKPiBDT05ORUNURUQuCj4KPiBDb3VsZCB0aGUgWE8gc3Rh
dGUgYmUgZGVyaXZlZCBmcm9tIGNoYW4tPnNlbGVjdGVkX3JlZiBpbnN0ZWFkPwoKVGhlIFhPIGZl
ZWRzIGV2ZXJ5IFBMTCwgc28gdGhlIGRyaXZlciByZXBvcnRzIGl0IGNvbm5lY3RlZCBvbiBldmVy
eQpEUExMLiBJdHMgdXNlIGFzIGEgcmVmZXJlbmNlIGluIHRoZSBwcmlvcml0eSB0YWJsZSAodGhl
IE9DWE8gc291cmNlKSBpcwpyZXBvcnRlZCB0aHJvdWdoIHByaW8sIHdoaWNoIGhhcyBubyBzZXR0
ZXIuCg==
