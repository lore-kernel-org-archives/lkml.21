Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169122;
	b=uqht6ySNXfM7vg2MhZNXSObV5W5zx98Ph3Fj3yhD5x0ZnPR2JVqRm7PgneiXATAst8iK
	 myHTCiFov0Hiji/7hHeGE/ZfRBzqfpTbmdlEGvO5QRDfCS5i5KDKUwfort8G4iVq0Apgc
	 ZpG784/qH9A0bPwvBMiMeMYrU/9ajUwcBT2o+9np/QfC0CZy3EOn0BE2ymrFE0QkWZ/kX
	 AsEcN8l/m4cWCdXoKVXfZPqYVgcHjx6XdfBZHQv9FwARpHV+upwjsycmNKv7P8ReIIDLF
	 bivmO32D75AC5EiSmUk0sl/NVLqiJkByj6STTO17WhcBhNywHz3XheaEHI/4c1pUJmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169122;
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
	bh=P8FRvmxEs/oEe+b7Ishvc/46GCFHWtE2HNHcF4+8iZA=;
	b=KwBA4B7x+sxnJWMKpbJxQonq5a6hdfcDSEsrc8G6iRimpoStMef8LVKlC/WS41guNThW
	 PtS3rHIE9D6H1Fi8GvjFgweXPHG0xRnfAycYjlpnYRiyRGKjbQdOHb3/tN+YeZV7POLQS
	 yuJyZwBGCaghAOTSXXYcLc8p8aQgusYSMvuT+Ag7EkSlPjuwCnV1or0GmfIuH3ZR9zd/u
	 toI6fScN+gEExJe6EhYLsyu1snTrt0TI3Peh/i8/GtW2yWfbNPXYTsXlC1uztYH8yCMsD
	 ciBXDpQcKoc32bNeLRUjHxNooA/mXS0ToSU/LdUP4/ttJy/9rV9Jc69ZTssDOsDjWpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b="oqM0/6uS";
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=E2xmTHzq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D80F606A335;
	Tue,  1 Dec 2026 23:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D80F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=oqM0/6uS;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=E2xmTHzq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=P8FRvmxEs/oEe+b7Ishvc/46GCFHWtE2HNHcF4+8iZA=;
 b=oqM0/6uShmjvFFLJalte8qsKHAKNb3ZL7pmdGv2x/GGERfYCaQDbHng/AkDdE1GOsKX3ZD1ITr1oc6igrQoNhRZVCS4EjrSR3pYfaTEGhlzRScXH+1zVuvWlQmShLEaB3wBR1E0DNydonrqxlmg/kyyARBqkT82mhOkZjdvg3Ii7lePUer4pgcl0mI2gqFCk64Xmpoz6GRO/FYkPPUYvniTTWZtoeTbWrLTEUs4mn7HyBNVy/Z1tJYIHeVrY1al00GiJgHMZ9CECZn/rHii0ynHe65MUYiw7mgh8mfihsYmawaXWHwh5QXwsANbgo1bGoRrjBxNV8B2lpLxdgiPD9A==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11022089.outbound.protection.outlook.com [40.107.200.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id BFF13300067;
	Tue,  1 Dec 2026 23:51:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GnWxtcSc8CAwshwGysjeW2cQl4bGlsl0hJ4Du2CL7klHnrmobZq2WP5NsrHnWJXiQv+WYTmqM426n/26nnin+NCigMjsILSGg4yCLrtfaxx83T5ozSN2U8m/GskOL5fhM+Erjjilu/peDxF5iVmehPvJWw28eVBca7w52OjH+auEgXTtRpoPq1xC7IzMUtfRqPMaArbhbZqprbBJU1+cBHAr9ZU7W7JYUCAVk5N9llxYT4SCwWD9cHNo7HsHGEx/6ZPe0ZG2caM056PHr4RT5bwvN9cJYDROQP9e2OPBPRLws+Bq7V3kwlmIYIVCBB76cfABUt9Bl2RURoTfTFJjlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P8FRvmxEs/oEe+b7Ishvc/46GCFHWtE2HNHcF4+8iZA=;
 b=vfZrLlFWpk8bYurWWFHyyRWSnSubm97V92UP+fAiq47+TPeHSNRsHdQYR1R4G+C0bIlG7LHG4WHWc4ZGZwnuv/t5Fji0fi4uHapwIltS5gcgvbiXYI7/+SOtcUdu09uyZ94TgBS7O2a5dDPbmie4fqrf8oVlsKuOtMWcrH7zHdQDAGC9BkOj6+aCcoQAOySZnVMZWsCoKNb6fNk5if872iH9Qsc8zp7jTa3OXN6fEBV0KZjncA6FCRkDB9sgM1vp/zf0PjQMb+ZNYhYDRDO0dd5H47xv5XaIOIlmeBfu99b0XMyzS9/eyHwvlqoem1TN0ERuDidtiqgLACONF1NHqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P8FRvmxEs/oEe+b7Ishvc/46GCFHWtE2HNHcF4+8iZA=;
 b=E2xmTHzqzReF/1WabAJpAjYknBAH4wwaWY7szs1NgfWlpddxVY2o8LtbHUz8P6WfSzPEO2qYvStTyDt2/jTdXEAK5CLI32TnVy+H5+g6l8pdOj6E3D/0Jc01J9v467ySBMRIHgif1OOWeLnNmvQcvf8Yc0PjbufNKZG8rbryQm3xnptU1L1y7wJweAaIdhVhW2Oe6tPjwDCqAFSzNuqAZIkog1oRDUCmRsrpqXUTh0Yp5ALqWHqKu6sqXpMP/2OkHVWLeSigbEh7beRWRjsATtesSRz+n8a/sRmqqBXMEKWKlUH9/IqPneh29DUlvQM75BeL4xli11IN6Z3SN8eGNA==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB5775.namprd20.prod.outlook.com
 (2603:10b6:510:28c::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:42 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:42 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "jiri@resnulli.us" <jiri@resnulli.us>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "ivecera@redhat.com" <ivecera@redhat.com>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"robh@kernel.org" <robh@kernel.org>, "krzk+dt@kernel.org"
	<krzk+dt@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"cjubran@nvidia.com" <cjubran@nvidia.com>,
	"Oleg.Zadorozhnyi@devoxsoftware.com" <Oleg.Zadorozhnyi@devoxsoftware.com>,
	"prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v16 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Topic: [PATCH net-next v16 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Index: AQHdeHlrFhdWdlAIf0GaWdGO6gGWHbc8Z+6AgAyE5AA=
Date: Tue, 1 Dec 2026 23:51:40 +0000
Message-ID: <20261201235136.95422-6-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-8-arouhi@sitime.com>
 <179548084590.3135.1130493643566818608@kernel.org>
In-Reply-To: <179548084590.3135.1130493643566818608@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|PH0PR20MB5775:EE_
x-ms-office365-filtering-correlation-id: de83dc57-a272-41c6-1a51-08df50060cdb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|10067099003|56012099006|5023799004|261022075727099003|261022113327099003|261021123027099003|261021135927099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|18002099003|22082099003|4143699003|6133799003|3023799007;
x-microsoft-antispam-message-info:
 0ouCuNNRqZLydNYZJdRrQuHsrZox8Q4FPyyLOrEMCBtwmVKfRbULDydk7U86r2BY6Of0NuIxUp2vVXy512iyCgZafK/wUVpR5J1pNFqApAW+kwjlMzwDPtvm+Qo8mg7VF1CCw2+HK0up5YhVCLwnRnoZ3iezj/RpowP6/3v+2jUDl1L0FRYs7ebvClRVVmDKGiE3vAh2HTUQX/GR5acQ74zCGAL82V3dn8hgUzXph9Xekq+WKQ4CCQgj4tqPfNMEK9rFFWUHgSLLZVKGRMPi1RPGvFjhcX49DyzA1RGKs6Ss5pp+selCeSTXB90nh2amx690ga5FeYxJDQA64PeLNTk1xvj9rojJXg0R7owvi36TNtdjH/L5CFMhOLVVn+XUq+gXVLMmjvcSiHkvQd78tPHbp1YELvyj3v6FtJA6IkBwtW6288VaXkoQE4f/PAdPIjVIvbCMv0fEG5+vTRZoBNlvzV2I0/uxQp2ExwoAds3J2fQ6pqNoK9kY4r1YXgXVgxtSDqQ71fzBVd/X6qz7p+bEp8FK8zZoXLhXlvAavB59vxFzheGHHNp6fUwTA0Cddq98sML1U/8btMud4p8yB9tVaPHKrOZyd40xYGJf1P8t9KPZgttvdRTKy3L4S2F/HFiEiBVNsSnZmkWzqz6dJClkI28lM8VjudmqI/FWfmBjqd2DrcKG4AZBF2tYqBQdapxQqSmK+QtLERY1Fn7q9yIG6Bc4Q3idweu9A7p1tcs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(5023799004)(261022075727099003)(261022113327099003)(261021123027099003)(261021135927099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?/qtlcOkC82TdsLe8U/Bx12MqSoy5ZgfUn94EJ67O1asseQl1Q/BMBsmnR/?=
 =?iso-8859-1?Q?W6XnTxdyWd/4Mfz8FirGfSnfyOYtHzAWLuPHwQWKX7VkFho+JrGREhjAo6?=
 =?iso-8859-1?Q?5dhikBKo7vFvmiKUXOP1C1FQ4Qd4MS7A6vAQ9A1u+EYHZxnj/PsXf9GiyM?=
 =?iso-8859-1?Q?FaQXG33WmTjocvA1LFJbW6nd2JsYbB6E0yYB+cfRUCXQqc1BWfEy+h4qUU?=
 =?iso-8859-1?Q?2bVDLHbJIkOfu3DcM/e2dHJ1gG4sJ2qAJ/53Myts8lsFS39e7wYaXEVLLS?=
 =?iso-8859-1?Q?K7STjgg1DoG3p84t+fs4LompGPgPZ+nl/tlCtbsJKZV84YG4DFPxebVCf0?=
 =?iso-8859-1?Q?d+RvYH2CEjRvRjNHMbAnYp7+Wpaf5uClBFf9g58iKg6efyrvonKyUelCtB?=
 =?iso-8859-1?Q?GI1x2wr6wmRX6o+tcmFs/Mo8LgNvMQklwM7ZPpENXFV4XyKzUBHmTjlf0V?=
 =?iso-8859-1?Q?xFDXrW5hBreDM28CrQcR62+xnhniorZxRlqpCg0XIP8FR9PBg4IQo520rp?=
 =?iso-8859-1?Q?6B3i9/yfo0QP6lpSHqQuOOT08B02q5RRHinyYo0u4H44tKPAZtkj73sp+E?=
 =?iso-8859-1?Q?wlrTBHP0IMZ5eVRe+VqTyzNlIAsPXGEXVWLtAPSnYZxc2Zr5+2G9lTbERb?=
 =?iso-8859-1?Q?rIIe5gAxI6fdS/iY107RlpvEl1zCKAslsR9QcdQHoXuC4IfOOWE/011K01?=
 =?iso-8859-1?Q?nJE86Lkr5DOUcmz/M0oIi+nq1NDo3iPVutRYMltA+bpeKwwmAne9oAwBnq?=
 =?iso-8859-1?Q?sv+EnGTaZcqTo8bc/EBIjcMmAdwvkpXMHMm6aAiLM7ghl5sjlXB6ZNQGFi?=
 =?iso-8859-1?Q?mfiNzaQ6LDPOfsxSqNjpe3zfDnjG6CWwnwJOlvtgqj8ZbvZfCp7SDWXWAC?=
 =?iso-8859-1?Q?PzzqWAn1pKupF6bavSiaDePc7RvQIEooSeoI/l6K57iO5QB+/zr5fvMUS2?=
 =?iso-8859-1?Q?konGCqD1cAIpmfbQbmW7Ok8ok73orWyq+Wn3XK/lIZgqwckdOadsm7NZPF?=
 =?iso-8859-1?Q?MIyA9wVITY7daYU7OR5z16uh/6fgI/ZxYde3xscHQEloxq6q5eDrz2r2xa?=
 =?iso-8859-1?Q?beaJ8wQ48Jrjz5y4+eN/jGYz+uSG3P2lQGi6SUk7HPTLedf+X3oRibrjh8?=
 =?iso-8859-1?Q?Uyv1MU4pLUH461Crj2u32oRlciRvV3o8exPfZ0oY0FkHEfB9u0C5rFhI/Q?=
 =?iso-8859-1?Q?h1XjMs0iyj2+nEvSLmzfEN0rne0yA/j4qiLLQpiJtJGf510lchr+6qAj0l?=
 =?iso-8859-1?Q?8KlNBtIzww2ghedxSyphX1FbOGmRe1JAIWWqNzyZJnIOsaJ2gocTgFcraG?=
 =?iso-8859-1?Q?msT4XUTGM550IiTvWg90STSbyxNn4DwEhfYemgJ8x3gBtJbZf305T4IZYV?=
 =?iso-8859-1?Q?lqgbvUwtiKhOsQYfKBZqIBPv88QD7XFkVBTB31Cgj9rhkmbEBkokQaKhq1?=
 =?iso-8859-1?Q?oYC0fhqhqZIMSlNLAyRY7i3TWKxKkBVeM6wrI08EF7l7rfStZTGEDEHbpj?=
 =?iso-8859-1?Q?kIIVKRxxU4K7CNq+OqD3V7MwKgg12wq8p+hKtDxuCV/7CKVHXxvA6Cu1by?=
 =?iso-8859-1?Q?aHP3NIrEBynF32A3rPGLC5Pq7eEo+NHw/LMf+MGF3Y6yH1htgd54QFojfr?=
 =?iso-8859-1?Q?OsltpcXmpTdU+ILu5fSKaLvqu2ucPJmcf9Sxypwkayt7xQD1OGwLL+LGd+?=
 =?iso-8859-1?Q?JEM/TynK/edLnP0QEDP0WLFQU+kg9FBG3ZLDWJA8bWR4Orn/py5ZOKTGVh?=
 =?iso-8859-1?Q?bms4V1uXdbLwzCxAQIzh/DdbNDXsqyORCEi1p6BK6ceQNe?=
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
	NtWk0nllx4IySU4A7vNWNkrY68x4aNOqG0xR41zbB9ViEq4nsVyJkxUtEcUfRmCfiWLF8+6VBN7z2VxGptoVfyPqkJ0iff0rElxOxOqy++MPetidiJcqRzc1e1lX21+IGdPl/uCJRbLkzoI9HMhWnD+9wYEFphlK/5srevHoCTzQ72HlxxtrIYUB79Nz3Wh2BWKXoJKwZGxqpGgdBoTEuYmk64Tj7EXf2ZXXRVVRwc8/CDBJIQ+D2AqwIfu0yBrmuBlzufcxGRvC/IznbEC/6ktmbMjZT67fy5+HXJhLX17+/is3WllI6sFuhTsDP0le2VhbZDb4URIxM7tSz1fQaQ==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de83dc57-a272-41c6-1a51-08df50060cdb
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:40.8439
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yO8XtOh5bsMZ/9VgPxkjmE2goN5CpnqKQ7U+2IkBNcZcZxrU5STi7Nv76QuEAVNesjktS/Bti+Fjh9gv49xDIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB5775
X-MDID: 1796169114-hQflq04KTJai
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1796169114;hQflq04KTJai;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Tue, 24 Nov 2026 00:40:45 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> > Report and set whether an input takes part in a PLL's reference=0A=
> > selection. The PLL picks its reference from a priority table: an input=
=0A=
> > in the table is SELECTABLE, one absent is DISCONNECTED, and setting the=
=0A=
> > state adds or removes it.=0A=
>=0A=
> [Severity: Medium]=0A=
> Should the commit message say that DISCONNECTED can also power down the=
=0A=
> input receiver for the whole device?=0A=
>=0A=
> In sit9531x_dpll_input_pin_state_on_dpll_set(), once ref->pll_mask drops=
=0A=
> to zero, the driver calls sit9531x_input_disable(). That sets the page=0A=
> 0x02 receiver FORCE bit and clears STATE for the whole lane pair.=0A=
>=0A=
> SELECTABLE calls sit9531x_input_enable(), which clears FORCE. That also=
=0A=
> releases any force-off the loaded profile had set. The poll worker also=
=0A=
> retries a failed power-down on its own through sit9531x_input_off_retry()=
.=0A=
>=0A=
> The receiver is shared by all four PLLs and by both lanes of a pair. A=0A=
> per-(pin, DPLL) operation therefore has a device-wide side effect.=0A=
=0A=
Yes. The v17 message says a receiver is powered down only when no PLL=0A=
may select its input, since the PLLs and both lanes of a pair share it,=0A=
and that SELECTABLE hands it back to the loaded configuration.=0A=
=0A=
> > the slots, latch with a small update, release. The pin reported active=
=0A=
> > is the one the part feeds the PLL while the PLL tracks it and the lane=
=0A=
> > has signal.=0A=
> >=0A=
> > A PLL in holdover after losing its reference is re-selected when a=0A=
> > listed source returns.=0A=
>=0A=
> [Severity: Medium]=0A=
> Does this match what sit9531x_prio_table_commit() does?=0A=
>=0A=
> On every non-empty write it does one more thing than the four steps. It=
=0A=
> reads the last priority register and replaces the CLK_ACTIVESEL nibble=0A=
> with a source chosen by sit9531x_prio_activesel_pick(). So the driver doe=
s=0A=
> decide which source the PLL latches. Yet the message justifies refusing=
=0A=
> CONNECTED with "the driver does not program manual input select".=0A=
>=0A=
> The re-select also covers more than "a PLL in holdover after losing its=
=0A=
> reference". sit9531x_reselect_arm() runs from sit9531x_dev_state_fetch()=
=0A=
> at probe and from sit9531x_resume(). On the first poll, sit9531x_reselect=
()=0A=
> then commits for any PLL with ho_freeze set while a listed source has no=
=0A=
> LOS:=0A=
>=0A=
>     if (chan->reselect_armed) {=0A=
>         if (top =3D=3D SIT9531X_PRIO_SRC_NONE || !chan->ho_freeze) {=0A=
>         ...=0A=
>=0A=
> Nothing checks why the PLL is in holdover; it could be a profile-forced=
=0A=
> holdover. If FORCE was already set, ho_foreign leaves the HO_CTRL force i=
n=0A=
> place. The table, the selection nibble and the global small update are=0A=
> still written, and each commit forces holdover for at least 10 ms.=0A=
>=0A=
> Could the message describe the active selection write and the re-select=
=0A=
> at probe and resume?=0A=
=0A=
The v17 message names the active selection write and each re-select:=0A=
after probe and resume, when a PLL that tracked a reference is found=0A=
frozen, and when a PLL stays frozen with the best source unchanged. A=0A=
holdover the loaded configuration forced stays forced.=0A=
=0A=
> > +	if (!rc)=0A=
> > +		rc =3D sit9531x_write_u8(sitdev, force_reg, val | BIT(pair));=0A=
> > +=0A=
> > +	ret =3D sit9531x_read_u8(sitdev, state_reg, &val);=0A=
> > +	if (!ret)=0A=
> > +		ret =3D sit9531x_write_u8(sitdev, state_reg, val & ~BIT(pair));=0A=
>=0A=
> [Severity: Low]=0A=
> Can setting FORCE first turn the receiver on for one I2C transfer?=0A=
>=0A=
> Suppose STATE still holds 1 for this pair while the profile keeps the=0A=
> receiver off. Writing FORCE first applies STATE=3D1 until the second writ=
e=0A=
> clears it. sit9531x_output_hiz_write() orders its writes the other way fo=
r=0A=
> this reason:=0A=
>=0A=
> 	/*=0A=
> 	 * STATE before MASK: enabling the override first can drive the pad for=
=0A=
> 	 * one I2C transfer.=0A=
> 	 */=0A=
>=0A=
> Would clearing STATE before setting FORCE avoid the transient?=0A=
=0A=
Yes, for one transfer. v17 clears the state bit before it sets the force=0A=
bit.=0A=
=0A=
> > +	rc =3D sit9531x_write_u8(sitdev, force_reg, val & ~BIT(pair));=0A=
> > +	if (rc)=0A=
> > +		return rc;=0A=
> > +=0A=
> > +	ref->enabled =3D true;=0A=
> > +	ref->off_pending =3D false;=0A=
>=0A=
> [Severity: Low]=0A=
> What happens here if the loaded profile itself keeps this receiver off?=
=0A=
>=0A=
> Clearing FORCE hands the lane back to the profile, but ref->enabled is se=
t=0A=
> to true either way. sit9531x_ref_state_fetch() computes:=0A=
>=0A=
> 	ref->enabled =3D !((force & BIT(pair)) && !(state & BIT(pair)));=0A=
>=0A=
> so the mismatch is never noticed.=0A=
>=0A=
> A SELECTABLE request then succeeds and adds the source to the table,=0A=
> forcing holdover and re-latching, while the receiver stays off. The pin=
=0A=
> only shows NO_SIGNAL. Is it intended that the driver can never turn on a=
=0A=
> receiver the profile disabled?=0A=
=0A=
The driver releases the force as the reference input-enable sequence=0A=
does, and a receiver the configuration keeps off stays off. v17 says so=0A=
at the site and in the message.=0A=
=0A=
> > +	for (i =3D 0; i < SIT9531X_PRIO_MAX_SLOTS; i++)=0A=
> > +		srcs[i] =3D i < n ? order[i] : SIT9531X_PRIO_SRC_NONE;=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> Does the device treat codes k and SIT9531X_PRIO_SRC_N_BASE + k as the sam=
e=0A=
> differential receiver output?=0A=
>=0A=
> A profile may list a differential pair by its N-lane code. members comes=
=0A=
> from prio_mask, which only holds canonical P-lane bits. Any table change=
=0A=
> therefore rewrites that entry as k.=0A=
>=0A=
> The memcmp() against the raw chan->prio_srcs in=0A=
> sit9531x_prio_table_apply() then sees a change and forces holdover, even=
=0A=
> when the members are the same.=0A=
>=0A=
> In the re-select path, sit9531x_reselect() passes the raw=0A=
> chan->prio_srcs. sit9531x_prio_activesel_pick() misses the N-coded entry=
=0A=
> when it compares the canonical cur, and returns top instead.=0A=
> sit9531x_prio_top_live() always returns a canonical code. The=0A=
> CLK_ACTIVESEL nibble then gets a P-lane code that the latched table does=
=0A=
> not contain.=0A=
>=0A=
> The comment in sit9531x_chan_routed_ref_read() about "a differential pair=
=0A=
> fed through its N-lane code" suggests the device does tell the two codes=
=0A=
> apart.=0A=
=0A=
v17 records the lane code each source was listed by and writes the same=0A=
code back, so a rebuild matches the table and forces no holdover.=0A=
=0A=
> > +=0A=
> > +	if (sit9531x_prio_src_usable(cur) &&=0A=
> > +	    sit9531x_prio_src_live(sitdev, cur))=0A=
> > +		for (i =3D 0; i < SIT9531X_PRIO_MAX_SLOTS; i++)=0A=
> > +			if (srcs[i] =3D=3D cur)=0A=
> > +				return cur;=0A=
>=0A=
> [Severity: Medium]=0A=
> Is cur the right source to keep here? It comes from the CLK_ACTIVESEL=0A=
> nibble. The driver's own comments say this nibble does not change when=0A=
> the device falls back to another listed source.=0A=
>=0A=
> Take table [A, B], with the nibble naming B and the device fallen back to=
=0A=
> A. A user write that adds C re-latches B. That moves the PLL off the=0A=
> higher-priority A it is tracking.=0A=
>=0A=
> The next patch, "dpll: sit9531x: add support to get and set priority on=
=0A=
> input pins", checks the routed source first, which fixes this tracking=0A=
> case. Two problems remain at the end of the series.=0A=
>=0A=
> First, when called from sit9531x_reselect(), the PLL is in holdover or=0A=
> unlocked, so routed_ref is invalid. sit9531x_reselect() also passes the=
=0A=
> same array as both old and srcs:=0A=
>=0A=
> 	rc =3D sit9531x_prio_table_commit(sitdev, pll_idx, chan->prio_srcs);=0A=
>=0A=
> so the "top changed" branch above can never fire. If A and B both come=0A=
> back in the same poll after a full outage, the pick latches B. live_top=
=0A=
> is then set to A, and nothing corrects it afterwards.=0A=
>=0A=
> Can the PLL stay on the lower-priority source indefinitely?=0A=
>=0A=
> Second, srcs[i] =3D=3D cur compares a canonical code against raw table co=
des.=0A=
> If the table lists a differential pair by its N-lane code, the match=0A=
> fails. The function then falls through to top, a canonical P code that=0A=
> is not in the table.=0A=
=0A=
Not after a full outage. In v17 a re-select of a PLL that tracks nothing=0A=
takes the best source with signal, and codes are compared through=0A=
sit9531x_prio_table_code(). For a user write, patch 8 takes the routed=0A=
source ahead of CLK_ACTIVESEL.=0A=
=0A=
> > +	if (ho_foreign) {=0A=
> > +		dev_dbg(sitdev->dev,=0A=
> > +			"PLL%c: holdover was forced before the write, left in place\n",=0A=
> > +			'A' + pll_idx);=0A=
> > +		goto out;=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
> Does the empty-table branch lose the record that the driver owns the=0A=
> forced holdover?=0A=
>=0A=
> It keeps HO_CTRL FORCE set but clears ho_release_pending. A normal re-add=
=0A=
> is fine, because prio_mask is still 0 when ho_foreign is computed.=0A=
>=0A=
> The table can also become non-empty without a driver write, for example=
=0A=
> from an I2C tool. sit9531x_chan_state_fetch() accepts such a table and=0A=
> re-seeds it through sit9531x_prio_cfg_seed(). Then:=0A=
>=0A=
> sit9531x_dev_chan_states_update()=0A=
>   sit9531x_chan_state_fetch()     /* prio_mask now non-zero */=0A=
>   sit9531x_reselect()             /* top !=3D live_top, ho_freeze set */=
=0A=
>     sit9531x_prio_table_commit()=0A=
>       ho_foreign =3D=3D true          /* "left in place" */=0A=
>=0A=
> live_top is updated after that, so the poll never retries. Later user=0A=
> commits keep seeing ho_foreign as well.=0A=
>=0A=
> Can the PLL then stay in forced holdover permanently while its table list=
s=0A=
> live sources?=0A=
>=0A=
> Teardown does not undo this either. sit9531x_dev_stop(), and=0A=
> sit9531x_dev_pending_retry() at the end of the series, only call=0A=
> sit9531x_ho_release_retry(). That does nothing unless ho_release_pending=
=0A=
> is set, and no warning is printed for this case. Receivers forced off by=
=0A=
> sit9531x_input_disable() are also never released on unbind.=0A=
>=0A=
> The commit message also does not mention the new rule in=0A=
> sit9531x_dpll_frozen_status(). A frozen PLL with an empty table and=0A=
> invalid holdover memory is now reported as UNLOCKED.=0A=
=0A=
Yes. v17 records the forced holdover it keeps for an empty table, so the=0A=
next commit that lists sources releases it, and resume clears the record=0A=
when the table lists sources.=0A=
=0A=
> > +		chan =3D &sitdev->chan[pll_idx];=0A=
> > +		if (chan->manual_input &&=0A=
> > +		    chan->manual_ref < sitdev->info->num_inputs)=0A=
> > +			sitdev->ref[chan->manual_ref].pll_mask |=3D BIT(pll_idx);=0A=
> > +	}=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> What keeps the receiver on for a PLL that takes its manual select from th=
e=0A=
> select pins?=0A=
>=0A=
> sit9531x_chan_select_fetch() sets manual_ref to SIT9531X_REF_INVALID and=
=0A=
> leaves it there in the pin-select branch. The only later update is in=0A=
> sit9531x_chan_state_fetch(), and it happens only while the PLL is=0A=
> tracking and the debug-bus read succeeds. A PLL that is not tracking at=
=0A=
> probe or resume claims nothing here.=0A=
>=0A=
> Now take an automatic PLL that lists the same input:=0A=
>=0A=
> sit9531x_dpll_input_pin_state_on_dpll_set(DISCONNECTED)=0A=
>   sit9531x_input_prio_remove()=0A=
>   ref->pll_mask &=3D ~pll_bit;      /* now 0 */=0A=
>   sit9531x_input_disable()        /* shared receiver forced off */=0A=
>=0A=
> The manual PLL can then never track that input, so it never learns=0A=
> manual_ref. Its pins use sit9531x_dpll_input_pin_manual_ops, which has no=
=0A=
> setter.=0A=
>=0A=
> Can a request on one DPLL silently cut the reference of another, manual=
=0A=
> one?=0A=
>=0A=
> In the register-select branch, the low nibble of GPIO_INPUT_FUNC_CTRL5..8=
=0A=
> is decoded as a plain source code. regs.h notes that bit 6 (indirect=0A=
> choice) and bit 5 (active/spare) are not decoded. With bit 6 set, could=
=0A=
> manual_ref protect the wrong receiver?=0A=
>=0A=
> This code is unchanged at the end of the series.=0A=
=0A=
Nothing did. In v17 a PLL on the select pins or the indirect choice=0A=
claims every receiver, so a DISCONNECTED request on another PLL powers=0A=
none down.=0A=
=0A=
> > +			chan->live_top =3D top;=0A=
> > +			return;=0A=
> > +		}=0A=
> > +	}=0A=
> > +=0A=
> > +	rc =3D sit9531x_prio_table_commit(sitdev, pll_idx, chan->prio_srcs);=
=0A=
>=0A=
> [Severity: Medium]=0A=
> Can this early return leave a PLL in holdover while a listed source has=
=0A=
> signal?=0A=
>=0A=
> The top =3D=3D chan->live_top test runs before anything looks at=0A=
> chan->ho_freeze or chan->locked. live_top is also updated on the=0A=
> "locked and not frozen" path without a commit. Two sequences seem to=0A=
> end with no re-select.=0A=
>=0A=
> First case: take table [IN0, IN1] with the PLL on IN1 after IN0 lost=0A=
> signal. IN0 comes back while IN1 is still good. top becomes IN0, but=0A=
> the PLL is locked and not frozen, so live_top is set to IN0 and nothing=
=0A=
> is written.=0A=
>=0A=
> If IN1 then loses signal and the PLL enters holdover while IN0 is still=
=0A=
> live, the next poll computes top =3D=3D IN0 =3D=3D live_top and returns h=
ere.=0A=
> sit9531x_prio_table_commit() is never called, so the active selection=0A=
> is never re-latched to IN0.=0A=
>=0A=
> Second case: the top source drops long enough for the PLL to enter=0A=
> holdover, then recovers before the next poll samples the clock monitors=
=0A=
> in sit9531x_input_mon_fetch(). From the poll's point of view top never=0A=
> changed, so it still matches live_top and the frozen PLL is left alone.=
=0A=
>=0A=
> The comment above sit9531x_prio_activesel_pick() says the PLL uses the=0A=
> latched source until it loses signal. The commit message says a PLL in=0A=
> holdover after losing its reference is re-selected when a listed source=
=0A=
> returns.=0A=
>=0A=
> Does the device leave holdover by itself in either case? Or does the=0A=
> PLL stay frozen until something else rewrites the table?=0A=
>=0A=
> If it stays frozen, should the re-select be driven by the PLL being=0A=
> frozen with a live listed source, with live_top only limiting how often=
=0A=
> a commit is repeated while a fresh latch is still acquiring?=0A=
=0A=
Yes. In v17 a PLL seen tracking and then found frozen is re-selected. A=0A=
PLL that locks and loses its source between two polls is never seen=0A=
tracking; it is re-selected after 10 s frozen with the best source=0A=
unchanged, then at doubling intervals up to 640 s.=0A=
=0A=
> [Severity: Medium]=0A=
> Should an inactive PLL be excluded from the early return above?=0A=
>=0A=
> sit9531x_chan_state_fetch() sets:=0A=
>=0A=
> 	chan->locked =3D active && !(outer_lol & BIT(pll_idx));=0A=
>=0A=
> so an unused PLL always reads as not locked, and the locked guard never=
=0A=
> stops the commit.=0A=
>=0A=
> On an unused PLL with a non-empty table, every change of the top live=0A=
> source runs sit9531x_prio_table_commit() from the poll worker. Each run=
=0A=
> forces holdover and sleeps 10-12 ms under multiop_lock. It rewrites the=
=0A=
> table and the active selection, and issues the page 0 global small-change=
=0A=
> update. It also logs "re-selecting, a source is back".=0A=
>=0A=
> sit9531x_dpll_lock_status_get() already treats !chan->active as a=0A=
> separate state. This code is unchanged at the end of the series.=0A=
=0A=
Yes. v17 leaves an unused PLL out of the re-select.=0A=
=0A=
> > +=0A=
> >  	kthread_queue_delayed_work(sitdev->kworker, &sitdev->work,=0A=
> > -				   msecs_to_jiffies(SIT9531X_STATUS_POLL_MS));=0A=
> > +				   msecs_to_jiffies(SIT9531X_STATUS_POLL_MS <<=0A=
> > +						    sitdev->poll_fails));=0A=
> >  }=0A=
>=0A=
> [Severity: Low]=0A=
> This isn't a bug, but some changes in this patch look unrelated to input=
=0A=
> pin state, and the commit message does not mention them:=0A=
>=0A=
>   the exponential poll back-off here, up to 8x the period=0A=
>   dev_warn() turned into dev_warn_ratelimited() in the poll paths=0A=
>   the new sit9531x_pin_nodes_check() pass over input-pins and output-pins=
=0A=
>   the regmap precious_reg callback=0A=
>=0A=
> SIT9531X_POLL_STRETCH_MAX was added unused in "dpll: sit9531x: register=
=0A=
> DPLL devices and pins". That patch's message says the worker "polls the=
=0A=
> status registers twice a second", and the first user only shows up here.=
=0A=
> Could these changes be split out, or at least described?=0A=
=0A=
The back-off, the rate-limited warnings, the pin node check and the=0A=
precious register serve the poll this patch adds. The v17 message=0A=
describes them, and the back-off limit now comes with this patch.=0A=
=0A=
> > +		if (chan->routed_ref =3D=3D pin_id && !chan->stale)=0A=
> > +			*state =3D DPLL_PIN_STATE_CONNECTED;=0A=
> > +		else=0A=
> > +			*state =3D DPLL_PIN_STATE_DISCONNECTED;=0A=
> > +		return;=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
> Should the state of a pin on a manual PLL depend on routed_ref?=0A=
>=0A=
> sit9531x_chan_state_fetch() fills routed_ref only while the PLL is=0A=
> tracking: active, outer loop locked, not free-run and not frozen. In ever=
y=0A=
> other case it is SIT9531X_REF_INVALID. So every input of a manual PLL=0A=
> reads DISCONNECTED while the PLL is acquiring, in holdover after losing=
=0A=
> its reference, or stale.=0A=
>=0A=
> Documentation/driver-api/dpll.rst says the pin state "reflects the=0A=
> administrative intent set by the user". In manual mode, CONNECTED means=
=0A=
> the pin is selected to drive the dpll device. Hardware status belongs in=
=0A=
> the operstate, which already reports NO_SIGNAL.=0A=
>=0A=
> chan->manual_ref already holds the selected input. Could it be used here=
=0A=
> instead? This code is unchanged at the end of the series.=0A=
=0A=
No. In v17 the input a manual PLL selects is CONNECTED whether the PLL=0A=
is acquiring, locked or in holdover: the register choice, or the input=0A=
last tracked on the select pins or the indirect choice.=0A=
=0A=
> > + */=0A=
> > +static const struct dpll_pin_ops sit9531x_dpll_input_pin_manual_ops =
=3D {=0A=
> > +	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
> > +	.state_on_dpll_get	=3D sit9531x_dpll_input_pin_state_on_dpll_get,=0A=
> > +	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_=
get,=0A=
> >  };=0A=
>=0A=
> [Severity: Low]=0A=
> sit9531x_pin_props_get() registers every external input pin with=0A=
> DPLL_PIN_CAPABILITIES_STATE_CAN_CHANGE, and the same dpll_pin is shared b=
y=0A=
> all four PLLs. On a manual PLL this ops table has no state_on_dpll_set, s=
o=0A=
> dpll_pin_state_set() returns early:=0A=
>=0A=
> 	if (!ops->state_on_dpll_set)=0A=
> 		return -EOPNOTSUPP;=0A=
>=0A=
> Userspace gets no extack message with that. Would a setter that refuses=
=0A=
> the request and explains why through NL_SET_ERR_MSG() be clearer?=0A=
=0A=
v17 adds a state setter that refuses the request on a manual PLL with an=0A=
extack message, and an input pin advertises the state capability only=0A=
while some PLL is on automatic select.=0A=
