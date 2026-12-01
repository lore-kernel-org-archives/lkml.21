Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169129;
	b=zJ+27NZ87R3ijVal3QKcD9cJcn8O8okHiW8EiRnPkd4+7BFSq97Ccgjj/CfS74P6wnff
	 GH0nTFqBVZiZv3cTvYEYnTX2yumi3Ie4/X9tiySmlI3b+xFuFIoMGr1HQ7/zAkDkeUzRh
	 L1NbKdGDe2q1HrehFRPYcq/HJsXQ8tYMOOiYrNItFZcYrLRTlS3ntvZV1StTMtMEXG8Te
	 yY+mTkKAbqpT0GooC4SqIuzkOA2/XPzAcj3kdhP5Q300xm9o0Og90ySnCxU+Oc7lXwgRi
	 bqXeojLYp5R3xksM7z1w9hhGa2U5u0ti+2EapCzUOhL3oEaWjgC7wnos9lA0BR53/LQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169129;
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
	bh=bqODL3gk0B2sJeUqy3BEbajjeHo8nUnVfYz/LuuZAuI=;
	b=Lgzqeaxi3gEXcS4Q5q4/w5p2Qm0UmQ7m5IiGRcRv7eu0FmAA60ElCpDHeA/Ju2TCpzS6
	 1GoikGD9jZhIUUDAem/PcwkMLRMyXbxs73VDru0Kwm+nhen3FDEG06f2KiBeHRFcQQFNR
	 fsEuLmuY1qUa5uWQnrZhgPWp+vn359KhjMz7x7IxdCuygvY41bhOdyWVePZ/RgOq7ZdQd
	 MxA+x9iwpiNVLUs6DvVakWA+9GDD09Z9xkWPgBPmxQhfm0KI2yU9QkbKZkAtY9odnT0wQ
	 oXVHf+M5StbJ17/H54QVlSwOo/geeTD4LQeb244qAgUlVRsQ4AjADW6JmP7rep4iUHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=Su7ec7v5;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=bOs7zwKr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6810A606B482;
	Tue,  1 Dec 2026 23:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6810A606B482
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=Su7ec7v5;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=bOs7zwKr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=bqODL3gk0B2sJeUqy3BEbajjeHo8nUnVfYz/LuuZAuI=;
 b=Su7ec7v5RJPEbR4pKymWO6U0H7HHbUu8IlpKpT+tN+kHh9jOvUQc7u8ZTBHV6TBYJOQpqQSu2iUvY0cj/KVMGBbDy5uHQpxoMg/Ib227OohvESyabl7LS8WVab0cLRf3fqOZekCaB2i661S55QHe2nemC0WVgfssUQp/NppyOW1vld/N2LmIalbV5PNq7IcdfrC5xVNAawewZ++JliMh/InVo/6+A3V8kurjaH98Yrly6qx0eB3M8+pCLov5NfdD9qeezLm+vlYwSY7HWMaqN+Jw+UTQiqxoj03YS2ec+rLOi2/uUxb9egpwRjkQRI76X+ZSG04My3ZQOu82laM/Lg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11020102.outbound.protection.outlook.com [52.101.56.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 77DA41C007A;
	Tue,  1 Dec 2026 23:52:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tnBH4Dxbo3gZcMdMguhFUS9UE7mqw2cBf5sw3U8BYEIrykJqYqOmvyWII63BOBp1UhnC5XyLFrfJoWoVEdiRtif/HFl04ko4SMH3Y4EhCRhmtvAc3buKIlN8USMlVLt+M2OuVo5p2eKfJL/RRVhwF1EPAUL+OxVYbcKH63Mbq4uvVR951JgRymOZfF7MYAT2PjZUpaXoJHnD6V650LAOsbZQB5pdzgT8+83GbwXkfXLdmA5VTLKn0jD/birNMlly+zLv97v9LgJhC6SmxOPJcShl9/g7WGez5Q3sXRHxUSUXBZjhMzA0GeusejLzJjUlXn/O3q4+YrqT/Cu6lrFUww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bqODL3gk0B2sJeUqy3BEbajjeHo8nUnVfYz/LuuZAuI=;
 b=ihJuslhzmF07u9eKyGyOMs3umNSlsYiHiodvNDRA5PWajmJabS2oUsQXTJLGgokr5hoxcYMVctI9iJv3WQ1YQreI0GTWzo6tbYDznPeoyvfcKO/A9leZTCajEB/+CJRS737C74uTyzzyp+wYIxJXjAFT77EuWRMuJEXbgcsJgstOtcChqfHGmkNorLpM5lqueKnKtFjYvg/kkuQWMP9L6Sfty63vF4e7p9V6qUgH0nHqtSHiIlnKX6czNLelCWTqzFQ/iA6DxixKArrHzjNLNFJfYOkugrbcbGLRdTHAEeI04r7a/UK8EH2bCjhuTR8W50Utl8gHUagUfqGsDTjo/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bqODL3gk0B2sJeUqy3BEbajjeHo8nUnVfYz/LuuZAuI=;
 b=bOs7zwKrFyfYbMtifq5kr9Ji7Mz8Z9NtvdaDvsQaZtu1+T97xi8ZSGeOWXY5hgTp6dwUE1PwtgPjzlz6sv9ez1iLqBM1qnBvGO/IBFyCQ6IRINDHZWApF4j8PDDWBRSIxLkMYTHoMduXjSCaBc1nzdiCusxgFSFD21Fgybkae4d95ne1CuxxIy1p6kDjtsLp1MxZO9YmGVV7FlTUXBNpqL83pUPzdcT+PMzjl0zGfO3O5ki6dK96JPeOVJBUQS6lwKTTq5fghdL+k6pnO1x2VseNtcGtdI5T6gBCfv/q9Ha8Dzl8+YDsmxLBz2lyA8vk7VpRMpW5Ykyt9kYjWXhgTw==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by SJ2PR20MB6330.namprd20.prod.outlook.com
 (2603:10b6:a03:502::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:52:04 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:52:04 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "jiri@resnulli.us" <jiri@resnulli.us>
CC: "ivecera@redhat.com" <ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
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
Subject: [PATCH net-next v17 03/13] dt-bindings: dpll: add SiTime SiT95316
 clock generator
Thread-Topic: [PATCH net-next v17 03/13] dt-bindings: dpll: add SiTime
 SiT95316 clock generator
Thread-Index: AQHdge73BzDzt2MV7EW+DHBwPcMnBA==
Date: Tue, 1 Dec 2026 23:52:04 +0000
Message-ID: <20261201235202.97645-4-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
In-Reply-To: <20261201235202.97645-1-arouhi@sitime.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|SJ2PR20MB6330:EE_
x-ms-office365-filtering-correlation-id: b94769d8-c827-4094-d336-08df500619d6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|5023799004|261022075727099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|261009220027099003|261009223327099003|261009221727099003|261009221227099003|22082099003|18002099003|6133799003|3023799007;
x-microsoft-antispam-message-info:
 59UOHSgdIXyU7xzhSbmjR8o5iwgOiXSHOXVosi5UO0Ai95sYh7ioso3wMZZ71rxDg1FHVJthPNpXDiPlH+nDrv9iev+Wkqrk+w5px/tmyWBRBX1JHqBdCafNhB+IdLpOxE/dHr4S5LsDP0rDmNN9PNRxG1m1LxRfMB8MlBxsudoq9Lu9s7qNd9M9P/zIvPH33g59OM/NiWOl4lcBH3q1xZutUQRnN7dBk+I4jWLEBw5AKUdqdSSwzd8FcZxex5V5E9MuCZ0tW2qX+1D0Be9yZM58VJFIiWdmBANL0poi9Bo6RWbmzb19arnBgxr+mC8bkNwSSzj0rJ9M2JuwepGJUWNj2dBSeFv/Ah9D9UTO4/cEddMdztAhF7om4xUEunF4mR4V2e/BJ56l+LF+0JDKHHzt0ppypAz+RtfE4diiinokb239hwrDhe6JyG9eBHXMRLWR33ItzSGasOe+j0/JSz1NXYFHUHViDSw7pxOS5O3TQwLOC7lOwzTZYqg2t1bNmUyz7P4TNhuMoIDmoAgWVw5y+yXeWsCzBO8/9NkLC45yS7d4koD9t+miq0+cL3O+X6iGpqnDcKFF3ML7e2mywLxdc57WEx42grnr3L9hmvI49hE398qVKQ5quEZvzF3Hf8JhQd6hPcgKBmVmbfUbh8YhtLuanvL+Ng68tkEmNd0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(5023799004)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261009220027099003)(261009223327099003)(261009221727099003)(261009221227099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?svai06snRPlvSQ6F21nGOAzdNlSAyjo41TOpdHygSbFw+9vlPWmh3Jqmk8?=
 =?iso-8859-1?Q?CvDcXzV7HE46QnIviQYmrD0Pie2b+H5rK6m9RMNoj7IigfazuXnOmSMVHV?=
 =?iso-8859-1?Q?gPE/pVlKoEo3QgGmQ+r422kyiFh8htxDUXXf8WwICfDG7Vv5kb6xUiKvt5?=
 =?iso-8859-1?Q?wjs19cyojnntNwaNrIqOFuZFMnAe2SshqOBViHuceIYiSkXQv+ZIFrMia5?=
 =?iso-8859-1?Q?pX71MurZAcpmHsW9pLPnNdVzPNy/zfm92faR2mHPYdxT0F+tvNaHNM+Ysp?=
 =?iso-8859-1?Q?l3TEDE3pL7PFkJeaRXV18NKyueVIqQzJx6Kbrs2bltdbSU0U/mQ07mhAEB?=
 =?iso-8859-1?Q?6ZNCe4C/AoH9fTxO1z1u/FRBOPEmD/P71Ls466Q7Lz43bt58kCI5ZMZOx7?=
 =?iso-8859-1?Q?C1HHHjDCLJEP0cQ/TGNLeOKfNH/6f9U+hFIOeS7y5fc79ZlkNMIx+Q3PqA?=
 =?iso-8859-1?Q?KmzyD9Y2JOFuzzC+LncKwBdqVQkgG4H1NnIggVXts2XScBjN5oZ8m8W8UJ?=
 =?iso-8859-1?Q?1xF+J/lkkCYJC0NfCazgTbAGe6jAsAB6vOwsk581w+YWRFRiQgkOhwAuyR?=
 =?iso-8859-1?Q?ENeo55Vi5Udi3/LQU5xgVmcstjCvic6e+1cAQzQyzyX019NDVEqPRU+bGn?=
 =?iso-8859-1?Q?q9hg+dFuvfRvHPIwqaG/LwpvTeRukz0t+xMLCfn3Q4Nr8JFXT/I5JvhmAi?=
 =?iso-8859-1?Q?SG1bGE5j0QVtNpiBXkkXmoNFgKUdBqQ4jfLp+B38Q2lz8cODbysif2irnX?=
 =?iso-8859-1?Q?9/+FD5OCi1AF6tLWgg8F24m54VYWfSMViVosOnhEGs1V2qst5lrYIgiONy?=
 =?iso-8859-1?Q?ibAPz8ACH1KKnITVBhniFsxvBhPgC8X76La8FQi+2i+v71DviY3+bjaWvL?=
 =?iso-8859-1?Q?eU0e8pToFafvKRfS2BSr7UrVLlu6wTlyxuuMWOyVe80G6p8fYaM82Hh98F?=
 =?iso-8859-1?Q?IJzzhGTDXx6Fitl9HhimcWIQ9TC5bu7wC1mCpS1DC/dfYZuTTr+DzH6ytp?=
 =?iso-8859-1?Q?q4gZkK1TMC6tV1xKvI6u7gwREC1a3l78GCK/9MExRwCexiK1TA/LpI+zeA?=
 =?iso-8859-1?Q?mAGOrVeU5Z9Ox4smcRRr68vResYFudporU/ezWCSmQQaaR3a2IE6VJxjOT?=
 =?iso-8859-1?Q?Eh3lqcLHJeKWXrdNIonKItFEdWlI0zJMGEDAiGdYz7iK24Z+0HUJPivl8M?=
 =?iso-8859-1?Q?aJn83UJOvwKIcmxvlcKJ4wwCwHwkN/9gGHXdcKmSB2FKd78YsLaR6OcZpQ?=
 =?iso-8859-1?Q?2Nxh5bZvwqe8pGqnuuefKKhYxqfCar2Bls3mAqNfdv8P//cIstN19FKtID?=
 =?iso-8859-1?Q?OCP2Am6RgpQqwfQDlvQxZ2PjDfU8cB+U5NADXCUv+yr2p+VcCYwCfbGl+P?=
 =?iso-8859-1?Q?rco7tf7fs3cluBs7+o4p39bEkVzqo5APiqy2SIV1jwmfWDD4MYlZocG4BM?=
 =?iso-8859-1?Q?CcZkqEzC77MbzCCQVGw2YQW2VGOm7thQOWOn2w9VR/A1xgteg78dkOvlJc?=
 =?iso-8859-1?Q?9AINtjVBjKYQjoawtyjuaLnxFlFdunEoKc8N1E/w6BU0v4MQeU0M8T94je?=
 =?iso-8859-1?Q?w6IWpCIe8flGNUma1l8SoPYl1Tw93D4+EERY79CPwXve57SbHDHqorVUyL?=
 =?iso-8859-1?Q?yefBo7R656fc3QPvL+jIf1gomLwdbCmNjvfQ2ZnS/fwdZoSpZmfuOqoabN?=
 =?iso-8859-1?Q?4uNOJbzCHIXi2PEGx8Z6vm7siEn6J8Q9tPyd1HyNQEmPYQ6ZH6NYQ/Ian2?=
 =?iso-8859-1?Q?AZTroriRJQ1yEObHvpDdeHfMB8Q37kBR2ce6Qs+FtlKNYi?=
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
X-Exchange-RoutingPolicyChecked:
	MfuAJ6gia2j32ZVBOH40XaIy39yRFmfQ9g8J0SOvOm8sMJGByr8Cpzv9nNSga6vMxePXGIll1q12ab+/xvFK3IFpTVeX/lCF5+dwJ0UjjpdzmxwMOFmZqxV6L+SuhmVu1MLeo03NiJW+2KkUeKDlkS9TMvxo0ZvsKaYRSASd+rCPdM5V9toyTxLBcAasYcW378orJ3XCTHx8N3OKwZMc6eTH4wOfeY2niO5QyYT4q0ldkqs4qmXJVStq+4z0nsfNHx9R5NFnqIdrvBJa/i5zlAqEnO5ReY6bQJzHq8gmImYmgtIC4JUQG1Z7S+bTGkRYq+RTr607Ym73wTSvuNscoQ==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b94769d8-c827-4094-d336-08df500619d6
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:52:04.3293
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LHMlMmfGqhV+NeL9CaL2PrIJcO8UFheNfA5dhtYFyhW+T0gHJz7wSd1y/PbUSIy5K4KFo3pNdtaxMg2tn7WMSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR20MB6330
X-MDID: 1796169128-JNk2Qhusg99w
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1796169128;JNk2Qhusg99w;<arouhi@sitime.com>;ba04557de9d2da8490f5f1e6de07b967
X-PPE-TRUSTED: V=1;DIR=OUT;

Add a binding for the SiTime SiT9531x family of clock generators: an=0A=
I2C-controlled device with four independent PLLs, up to eight input=0A=
clocks and up to twelve outputs, described as a DPLL provider.=0A=
=0A=
The XO is given either as a clock or, for firmware that describes the=0A=
oscillator as a property rather than as a clock provider, such as ACPI,=0A=
as clock-frequency.=0A=
=0A=
The supplies are described by their pin names: the core and input rails,=0A=
the GPIO rail the SiT95317 has, and one per output-driver pin: VDDO0 to=0A=
VDDO7 on the SiT95317, VDDO0_1, VDDO2 to VDDO9 and VDDO10_11 on the=0A=
SiT95316.  The driver enables the supplies a board describes and waits=0A=
the start-up time of the datasheet before its first access.=0A=
=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>=0A=
---=0A=
 .../bindings/dpll/sitime,sit95316.yaml        | 215 ++++++++++++++++++=0A=
 MAINTAINERS                                   |   6 +=0A=
 2 files changed, 221 insertions(+)=0A=
 create mode 100644 Documentation/devicetree/bindings/dpll/sitime,sit95316.=
yaml=0A=
=0A=
diff --git a/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml b/=
Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml=0A=
new file mode 100644=0A=
index 000000000000..0ec98dd59eda=0A=
--- /dev/null=0A=
+++ b/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml=0A=
@@ -0,0 +1,215 @@=0A=
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)=0A=
+%YAML 1.2=0A=
+---=0A=
+$id: http://devicetree.org/schemas/dpll/sitime,sit95316.yaml#=0A=
+$schema: http://devicetree.org/meta-schemas/core.yaml#=0A=
+=0A=
+title: SiTime SiT95316/SiT95317 DPLL Clock Generator=0A=
+=0A=
+maintainers:=0A=
+  - Ali Rouhi <arouhi@sitime.com>=0A=
+=0A=
+description: |=0A=
+  SiTime SiT95316 and SiT95317 are I2C-controlled programmable clock=0A=
+  generators with integrated DPLL for synchronization applications.  Both=
=0A=
+  variants contain four PLLs with automatic/manual reference selection,=0A=
+  DCO frequency adjustment, and phase offset measurement via an on-chip=0A=
+  TDC (Time-to-Digital Converter).=0A=
+=0A=
+  Both parts have 4 differential input pairs whose lanes can also be=0A=
+  driven independently as single-ended references, so 8 inputs are=0A=
+  individually selectable.  SiT95317 drives 8 outputs, SiT95316=0A=
+  drives 12.=0A=
+=0A=
+  Pin numbering.  An input pin's reg is its lane: 2k is INkP and 2k + 1=0A=
+  is INkN, 0 to 7.  A pair the loaded configuration runs differential is=
=0A=
+  one input, described at 2k.  An output pin's reg is its physical output=
=0A=
+  OUTn, 0 to 11; the SiT95317 bonds out the die's outputs 0, 3, 4, 5, 7, 8=
,=0A=
+  9 and 11, which its datasheet names OUT0 to OUT7 in that order.=0A=
+=0A=
+properties:=0A=
+  compatible:=0A=
+    enum:=0A=
+      - sitime,sit95316=0A=
+      - sitime,sit95317=0A=
+=0A=
+  reg:=0A=
+    maxItems: 1=0A=
+=0A=
+  clocks:=0A=
+    maxItems: 1=0A=
+=0A=
+  clock-names:=0A=
+    items:=0A=
+      - const: xtal=0A=
+=0A=
+  clock-frequency:=0A=
+    description:=0A=
+      XO rate in Hz feeding XIN/XO_CLK, for firmware that describes the=0A=
+      oscillator as a property rather than as a clock provider, such as=0A=
+      ACPI.  Use either this or "clocks", not both.=0A=
+=0A=
+  reset-gpios:=0A=
+    maxItems: 1=0A=
+    description:=0A=
+      GPIO connected to the chip's active-low reset pin (RESETB).=0A=
+=0A=
+  interrupts:=0A=
+    maxItems: 1=0A=
+    description:=0A=
+      Interrupt from the chip's active-low INTRB output.  Asserted when=0A=
+      the device detects a status change such as lock acquisition or loss.=
=0A=
+=0A=
+  dpll-types:=0A=
+    maxItems: 4=0A=
+=0A=
+  vdd-supply:=0A=
+    description: Core supply of the PLLs, 1.8 V (the VDD pins).=0A=
+=0A=
+  vddin-supply:=0A=
+    description:=0A=
+      Supply of the input receivers and dividers, 3.3 V (VDDIN).=0A=
+=0A=
+  vdds-supply:=0A=
+    description:=0A=
+      Supply of the two GPIO pins that have their own rail (VDDS).  The=0A=
+      SiT95316 has no such pin.=0A=
+=0A=
+  input-pins:=0A=
+    type: object=0A=
+    patternProperties:=0A=
+      "^pin@[0-9a-f]+$":=0A=
+        type: object=0A=
+        properties:=0A=
+          reg:=0A=
+            maximum: 7=0A=
+=0A=
+          supported-frequencies-hz:=0A=
+            maxItems: 1=0A=
+            description:=0A=
+              The rate wired to the input, in Hz, as a single entry.  An=
=0A=
+              input runs at the rate the board feeds it and has no=0A=
+              frequency to select, so that entry is what the pin reports=
=0A=
+              as its frequency.  The rate is one 32-bit cell, as is each=
=0A=
+              rate an output pin lists.=0A=
+=0A=
+patternProperties:=0A=
+  "^vddo([0-9]|1[01]|0_1|10_11)-supply$":=0A=
+    description: |=0A=
+      Supply of an output driver, named after its VDDO pin.  The SiT95317=
=0A=
+      has one per output, VDDO0 to VDDO7, numbered as that part's=0A=
+      datasheet numbers its outputs; in the pin numbering of this binding=
=0A=
+      those are outputs 0, 3, 4, 5, 7, 8, 9 and 11, in that order.  The=0A=
+      SiT95316 has VDDO0_1, VDDO2 to VDDO9 and VDDO10_11, the two shared=
=0A=
+      pins each powering the pair of outputs they are named after.=0A=
+=0A=
+required:=0A=
+  - compatible=0A=
+  - reg=0A=
+=0A=
+dependencies:=0A=
+  clocks: [ clock-names ]=0A=
+=0A=
+oneOf:=0A=
+  - required:=0A=
+      - clocks=0A=
+  - required:=0A=
+      - clock-frequency=0A=
+=0A=
+allOf:=0A=
+  - $ref: /schemas/dpll/dpll-device.yaml#=0A=
+  - if:=0A=
+      properties:=0A=
+        compatible:=0A=
+          const: sitime,sit95317=0A=
+    then:=0A=
+      properties:=0A=
+        output-pins:=0A=
+          patternProperties:=0A=
+            "^pin@[0-9a-f]+$":=0A=
+              properties:=0A=
+                reg:=0A=
+                  enum: [0, 3, 4, 5, 7, 8, 9, 11]=0A=
+      patternProperties:=0A=
+        "^vddo(8|9|1[01]|0_1|10_11)-supply$": false=0A=
+    else:=0A=
+      properties:=0A=
+        vdds-supply: false=0A=
+        output-pins:=0A=
+          patternProperties:=0A=
+            "^pin@[0-9a-f]+$":=0A=
+              properties:=0A=
+                reg:=0A=
+                  maximum: 11=0A=
+      patternProperties:=0A=
+        "^vddo(1[01]|[01])-supply$": false=0A=
+=0A=
+unevaluatedProperties: false=0A=
+=0A=
+examples:=0A=
+  - |=0A=
+    #include <dt-bindings/gpio/gpio.h>=0A=
+    #include <dt-bindings/interrupt-controller/irq.h>=0A=
+=0A=
+    i2c {=0A=
+        #address-cells =3D <1>;=0A=
+        #size-cells =3D <0>;=0A=
+=0A=
+        dpll@68 {=0A=
+            compatible =3D "sitime,sit95316";=0A=
+            reg =3D <0x68>;=0A=
+            clocks =3D <&xo2>;=0A=
+            clock-names =3D "xtal";=0A=
+            reset-gpios =3D <&gpio 78 GPIO_ACTIVE_LOW>;=0A=
+            interrupts =3D <12 IRQ_TYPE_LEVEL_LOW>;=0A=
+            vdd-supply =3D <&reg_1v8>;=0A=
+            vddin-supply =3D <&reg_3v3>;=0A=
+            vddo0_1-supply =3D <&reg_3v3>;=0A=
+            vddo10_11-supply =3D <&reg_1v8>;=0A=
+            dpll-types =3D "eec", "eec", "eec", "eec";=0A=
+=0A=
+            input-pins {=0A=
+                #address-cells =3D <1>;=0A=
+                #size-cells =3D <0>;=0A=
+=0A=
+                /* IN0P and IN0N: pair 0 runs single-ended */=0A=
+                pin@0 {=0A=
+                    reg =3D <0>;=0A=
+                    label =3D "clkin0";=0A=
+                    connection-type =3D "ext";=0A=
+                    supported-frequencies-hz =3D <10000000>;=0A=
+                };=0A=
+=0A=
+                pin@1 {=0A=
+                    reg =3D <1>;=0A=
+                    label =3D "clkin1";=0A=
+                    connection-type =3D "synce";=0A=
+                    supported-frequencies-hz =3D <156250000>;=0A=
+                };=0A=
+            };=0A=
+=0A=
+            output-pins {=0A=
+                #address-cells =3D <1>;=0A=
+                #size-cells =3D <0>;=0A=
+=0A=
+                pin@0 {=0A=
+                    reg =3D <0>;=0A=
+                    label =3D "clkout0";=0A=
+                    supported-frequencies-hz =3D <156250000>;=0A=
+                };=0A=
+=0A=
+                pin@1 {=0A=
+                    reg =3D <1>;=0A=
+                    label =3D "clkout1";=0A=
+                    supported-frequencies-hz =3D <25000000>;=0A=
+                };=0A=
+=0A=
+                pin@a {=0A=
+                    reg =3D <10>;=0A=
+                    label =3D "clkout10";=0A=
+                    supported-frequencies-hz =3D <10000000>;=0A=
+                };=0A=
+            };=0A=
+        };=0A=
+    };=0A=
+...=0A=
diff --git a/MAINTAINERS b/MAINTAINERS=0A=
index fe23913b1e43..6c831bf9e812 100644=0A=
--- a/MAINTAINERS=0A=
+++ b/MAINTAINERS=0A=
@@ -25870,6 +25870,12 @@ S:	Maintained=0A=
 W:	http://www.winischhofer.at/linuxsisusbvga.shtml=0A=
 F:	drivers/usb/misc/sisusbvga/=0A=
 =0A=
+SITIME SIT9531X DPLL DRIVER=0A=
+M:	Ali Rouhi <arouhi@sitime.com>=0A=
+L:	netdev@vger.kernel.org=0A=
+S:	Maintained=0A=
+F:	Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml=0A=
+=0A=
 SL28 CPLD MFD DRIVER=0A=
 M:	Michael Walle <mwalle@kernel.org>=0A=
 S:	Maintained=0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
