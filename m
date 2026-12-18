Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634420;
	b=owFkmhIYR5ZIFpPMGzREUfojmD1msyunM3xitivoaC7db8/Q8rrleMuJqc+WRcNXeMpD
	 /O5Y325M5+Fas2lC7eqDj5TK0dmDWYX4InyFlZjIRDSYpSfoXgflObruqKCgtI9L/ExrN
	 6HJJLSyNJ9roCg67q2LHY6zHZxNXBojyCIm8zGFRlTSVRMN6/59KaZ0t56nBk7cIFdhsr
	 2mvtN3y36g7C/OVrFiJjEl6YL3PJmGMX7b15qZvFtVgAA8e01ZT5En7dArDQuJuSqd+AY
	 otz7VfH4jC7lOcBh7wxwhMNrfPW6IQFmTjnkwrFfDF+WggH7wTuGzkoQI7fNUqNKL9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634420;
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
	bh=EmTBMhznIZ/LyYXpGCni3fcYirdUWI2qMBEqPOLRBPc=;
	b=JykHK+hcHDIHf1p1tLppK8JwbDEJbsnxZH6pRav8dRSGehTohSsk9JViPCqYF8LFzExm
	 mie83yLkWcXh29XNSpvOxgT7OUyFLQlNHm5CSwym+rwPKJBMj9UrA2OrFqAv8Y9ogMUyQ
	 RBzS6tL0TjpevmEyIEolJMSMMxn5t7TTzQsX3qoF+VNPjYEutp6sIteOyqbx1/ndjg4RA
	 eA4Cors7OXSMt7YIJv57vwStjoxQhzpY9a24A4rXFOrWzltDHhDIPXd47sqv41czpNcvB
	 wi5+BIVypDTEjimzS6LId67ORZ9a2yRqzfiehA2FWEA10JtNNceLflWJDa/Ly5h57Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=LRdijD2Q;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=dg7mDf70;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A729606A690;
	Fri, 18 Dec 2026 22:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A729606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=LRdijD2Q;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=dg7mDf70
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=EmTBMhznIZ/LyYXpGCni3fcYirdUWI2qMBEqPOLRBPc=;
 b=LRdijD2Qn1/6jWJZinpR4EUd1YFC0gsuBwhiLNIpe+kMM1bgvfZEZWXLISbdhrWzSdleLXQeBkeMn1DjQfkeOQbZnE18vVboxNCdRifleCj1J5DZDUCjeSkwscRPyvfrqIdTcCgYRtgTC/enFP5HbBdacDi0xt2gVF91veNawR4W/+GcbQREcG6YeXaeQmqZWX1lJYYQHwtAhd78LuOvM2kHeCK19+cOYcv68CfwLgRkWdxMyiK343MmyZnGLPgXhO7HOeZ5xqm3m85KKo4IAOQB2wKxTKcex2+qt1uEHV4uN8/mSrQ7FE/65fbyaBkiCTgRrhuvwwZGZ6f+7JBu0A==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022120.outbound.protection.outlook.com [52.101.43.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 92195700066;
	Fri, 18 Dec 2026 22:53:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EpjrdM07EGTPNdaEyniIT/3z6NMZDPw0DVxEq8HZ9UT1/FDFJeb9mNynz6V0gdxiJq9L75ZfzzxxJzl6Fqi5kBJMchHiYpEjnWydpslOZgNZw18C+QLcDYME58DIxF1aJ2ylYjOJ5bhZOxjVuBZJ1JgmPX3yXeKr4YmqIkFKZkAWXVEXYRzgoajrl/YNXUZdEq3HKw1+YeA37zhFi0GHpe5kxyP5xoRLCCRp19qKmxW2X7h9Ixd9ANZw2RThC5vMT3FPnY/MUp/bIqkpDWC9EmmzXwFM1TJZteFeafe9u8rmpytDhlcffuBbEZnJ70kCthXKORI7yBFRHUS1gkcS+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EmTBMhznIZ/LyYXpGCni3fcYirdUWI2qMBEqPOLRBPc=;
 b=qhtCb/dGH1mQ7/avN9FgrNKyYj6KY/Y6unsnTCvuXGEAmqDaej9Qyl7foVsJ5jl/eGkPYAiEdhHAKGqUvaK80M1xU+Xfj5HyhTSTZEMGSYBNEkQw4oyd2yev+689b0ZwocFZE7ox9cSRx2tC6QyprJoTLjgFPzNoe7P79WimQy2mkvopZEjTXPomtLuc2Bb5QH9NHPpDJSklcyvW3C8mWhyf021OfDeqUh+3RPTOJp8kLZ6u1muws/NTZPmX9JGE5Oo/d7xb2OyZLTHdJXmXmiQTwkHxiE/vesSiseij8hMcgCcw+UCIZrl+gUq+OWNHMdWk6gGX2w25roEdZTdvhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EmTBMhznIZ/LyYXpGCni3fcYirdUWI2qMBEqPOLRBPc=;
 b=dg7mDf70i1UE4XUO+J6nJCMfAmeh/cfzBEkpW5GbyxQo00DdNz3wTFGJdzXAhdEJhvWnGcBWPbbZNguxSBlnceKdOLiPPzwE1meAKQTwAY9O41ws77ll+4dnMJNc4eqwmsVHS/E/K04OVXj+IMHZtqWLu6FrI4BTAKonDYCcV657CMzv8QaSzEtnBS+2jXBOqzJKMcZ8m4dQlxtJQXKSPktTA0wrlvAZThuUVm9+hy6c8uUzDfoWLtemk7WgCRku4180xV+BTuE7YNwi2+cWCi5s87K00+DSJZMFXSZq4cRcLrMXBU4OHDRHeJTemo2xCV34wxKB3fNwpgMokP/pAQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by DS7PR20MB4901.namprd20.prod.outlook.com
 (2603:10b6:8:97::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.9; Fri, 18 Dec
 2026 22:53:34 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:53:34 +0000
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
Subject: Re: [PATCH net-next v18 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Thread-Topic: [PATCH net-next v18 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Thread-Index: AQHdicHIlfcpyLLHmUezEP0t/ALle7daKhWAgAlHlgA=
Date: Fri, 18 Dec 2026 22:53:34 +0000
Message-ID: <20261218225328.60623-7-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-11-arouhi@sitime.com>
 <179712425330.3136.1769778048941599796@kernel.org>
In-Reply-To: <179712425330.3136.1769778048941599796@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|DS7PR20MB4901:EE_
x-ms-office365-filtering-correlation-id: 7d3cc204-0507-4eb5-d8a2-08df5d59bee3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|5023799004|4143699003|6133799003|261013131602099003|261009223027099003|3023799007|38070700021|18002099003|22082099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 s1i5EcogTLNMM7nQllbtF8CNfnb/HdnM2ydzzCRdHeGIYGdFTS+ke7k116DhpVmk84eT+1a3zHGY2L8rOEq0U/2YgLAu3rtOUAlgLHceOlPD4pYHyWRZ+qwO2mLy3Lwc5smolHsfvT8fFrzF4WbeOlZXla2AgVUqQpXTiGKpiiOfp/lLbmOcb7RmySCHoYBvrWpGJcGEg9G4JIUYY7i3BPK1R4idCq9ohh+IbNXwNG9UI5/Y0CiEha2HuitSdy86ZnNR/Egss37gpjb7o60nUwFc5I1WXhPbEzFstgNYDVDhTqzUXOdDHvGtFRYQ+Z7paMXquEQMBh+/UOyFWRcVKiaipY8MEwRrCc0nNtaHc2um5WWcNapFTa5W1AwNNw8iz2kXyvBD6l4YVHdlyYRCqirST8thdWMgEPEpTlQc+Lqasqi6LBTqaH3IRM2+ZMr3AwEwSXH/qELqtkiD4q2PqSa/qnoYfN90C19esco9ToH0vaAm2DFvv17Qnnd22tO8Ycoj7ISSgDgoTpdBV631QM7hN9NJ2CmgbBaKTkMb8WLS2oHVVswtYXkVnuqvsyRQf6v6iPchlY5KrvL9EPc7WHS2d0529Z6Dtyq5gHtTsRLbgXtHhJZkPPZLCp/SC+upZSkDsG9Y7ySB3kIVHts+yJVc1JF/NRjeg6609N4aKGIaU/O4fPTzWgb/rpQEAijxPSnJR6yBxKM/orKHUf3PUhmGYZqFfF3fKk8JwZxcT00=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(5023799004)(4143699003)(6133799003)(261013131602099003)(261009223027099003)(3023799007)(38070700021)(18002099003)(22082099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?LAVGA1k13EAhuEVVhoa0eH8+TxrjdB6/rGZ6gM6YDoDgTWahnHBNhcMQQD?=
 =?iso-8859-1?Q?eSnY0vvDxPnSVPH+4YkMZMSemZ8UT0PiHpcR3ZxxCa+5byqg3JiH25OVFc?=
 =?iso-8859-1?Q?oTa1pXcPPIlT4UC2lgFwv6S7DZCtqf03cyBhp51+3/7zmBloDuxCZSDl5+?=
 =?iso-8859-1?Q?scnL2oACSLfm1SruBqTxgl3lq1CSZt3V4XmixEjJ7sQeDuEEuIvhoSNH3x?=
 =?iso-8859-1?Q?8xiMNP2V/boqnzJ8TlGNfRsvdkvoTFCMTHr2P7DGXMZUnQJkgwy+58jEDa?=
 =?iso-8859-1?Q?UbvCtG2A7AQFRBGThqaUSxI7J7o0NKSaryy29It7Dyb5ySwtdj3/IwpBpU?=
 =?iso-8859-1?Q?2rL065rABHP6YHz66a65/T9sALmZYK3kVMLqGkKmqIRNKMTci/5XLzZVma?=
 =?iso-8859-1?Q?5tHzKQTjzy60ISC+qZOqSiWZXWMTc525G1Ra96npZnEIem35O0EP692sfx?=
 =?iso-8859-1?Q?vYp3dkZhuRY5o3Yawf+7lBp9NDXJUqThrg8KIntivVQ+xU6WfUAivq5GTj?=
 =?iso-8859-1?Q?AY9tGoQXRbfXzEoWZwbBb5v1GbvY0183HFu6MuB8COE4HHYk7SM6avJ0Ba?=
 =?iso-8859-1?Q?zZRjrtZRTgVJRODniO0ZgcZSy2hzE3eFIE7X7n86Qs1YV/DB0oc6+3LAAl?=
 =?iso-8859-1?Q?vvlDpieAp46VZsAXgfTQjQCVjw7PHD0jksD54rFeDuMHNN2E6BP0CkGwr3?=
 =?iso-8859-1?Q?4Zbc6Sp0sMsv3MVDl6zjz8ZPnVBfo2qRrBfIGXHWSwvHqVlwhF5JtmCaw5?=
 =?iso-8859-1?Q?u53VcTWPcIWct2RHqOX2yanZ8IeXzG603Wz7NXmqdz67tHmZT6nEuor2//?=
 =?iso-8859-1?Q?q5TRfaxnAgOg4+HRGt76oWkgns/Q6b/oq17gTDwUsMuQ0e3p1Y1x8SXzw7?=
 =?iso-8859-1?Q?KPj8g5hFuPLCLKppFVm79SJW1jGXTCpfzzGHtS89k3Ypoq3zmGW08LovxF?=
 =?iso-8859-1?Q?HcIcyeWqLlkUtN/gUxfyDHqunuQZDpfFX6l2aZPAXxAqOYDgJLvW2ycyr2?=
 =?iso-8859-1?Q?Ht1ay7ds2EDFMizP3Jp7u+L4RyxGNVXXDQ+zGX/DsdGueZq4Fh334TRWVY?=
 =?iso-8859-1?Q?x9MSB1VCKHdH8kWxfhyjSQJWHvqjX3/4X6nAzISPySmuhsdpAjUukNntaW?=
 =?iso-8859-1?Q?2x3EdnOJjav/rqKgXxRIpQ6eg1cGehuH4Gsv1/dVGHNy0quJzNvMscNzhW?=
 =?iso-8859-1?Q?lcAagbGxCz4OSJ7lWuihHAzBOHHCOr7cs3ASx4pKlzr9vAqT7xizen50Pd?=
 =?iso-8859-1?Q?WKQfeztSCa+rt2Q5sg3aXEXKpv/Z3S6adBwUDu36+vQOI+N63HUmMUJS2u?=
 =?iso-8859-1?Q?1wxNcjM+zJYRa1PZdX3b+G/0xaNTSMbR5OS/Kf6ydqy9blQSExd5mHQq7m?=
 =?iso-8859-1?Q?1SwSSQaSnCqC/Ldbgw2CO5YfPzr+rlKHAic8s3/i2dAAnGXFyiWRDcV9ok?=
 =?iso-8859-1?Q?pKhkQKZVX76A/PcnO7kXUZMk67mkcujdEpalwio+GkMaD/7rAXMyXy+F9j?=
 =?iso-8859-1?Q?zYfcSg4FiZGjJFJev+UcfdWr3E0vn0ItQOvr0fsNnKIlarsjANyerwxUzL?=
 =?iso-8859-1?Q?gk6iMBnNx59WQhNTQ7H1yfXMsPSi7zdMK9k+7PymJ+/k8FmVZqqNIjjxHz?=
 =?iso-8859-1?Q?Gv01K2kzEKYBkX30I2cxLMMOLf/qo025noxLJUib54SflFxWhcIklPSKvt?=
 =?iso-8859-1?Q?VeGAfsWMseiLqxbeLokGbRKvHYtQNxvFGsE4HQkzRyntjyZCLGXzEOqTFb?=
 =?iso-8859-1?Q?8C9cdHYTj5sfKtnYgr6y+Rv+B0EIQMwG9zHh33J1+cjSHG?=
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
	oKTR5I1MUzLo/wCdWCszljoj2NTw/gyyLWbhCt9DI4JGtrUVkMuwIG/32Ofz1XB9p16650jvvXYg9hRFqI1pD59qrlsu5Id4vhpNmSY/RQABT4yyBy18PmQxx2HV2pGUDG6datSwx1KlzU/06URGvmvQwd8eWSXLJddoeHOz0/nwvJc8zSTzpZLzCpCB3896Tzs+wLIwgbw+wOTkxwEnf//2iOKp1V0VF32dKr1/FjQJxm4vEu/2lMXY8ZSLB+j2kZjXE6TEJm6WKwiWEIi9Q+X+NZ0oxV+wwGSRNHTVa4Ki9YQtT/TJ3Ezo0/jqRsqDPazRJN2R+ZluVZy+Mb9F0Q==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d3cc204-0507-4eb5-d8a2-08df5d59bee3
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:53:34.5361
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HN0ZBuXU9Is5ZrBk7/XbM/JHf/sdaj/HDCUComrQzYzghzYlhX3sR3dDQO2ClAccfLcTvMMa9Uz7fbQ2up4Yfw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR20MB4901
X-MDID: 1797634419-PZ1u31UkpNE5
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634419;PZ1u31UkpNE5;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sun, 13 Dec 2026 01:10:53 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> > +		if (moved && dpll_pin && __dpll_pin_change_ntf(dpll_pin)) {=0A=
> > +			mutex_lock(&sitdev->multiop_lock);=0A=
> > +			sitdev->out[dpin->id].ntf_pending =3D true;=0A=
> > +			mutex_unlock(&sitdev->multiop_lock);=0A=
> > +		}=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
> Does this notify a change for a rejected request that wrote nothing?=0A=
>=0A=
> sit9531x_output_freq_get() returns -ENODATA in three cases: the output=0A=
> is unrouted, its PLL VCO cannot be resolved, or DIVO reads zero.=0A=
> sit9531x_dpll_output_pin_frequency_get() reports that as 0 Hz, and=0A=
> sit9531x_pin_props_get() still registers such pins at probe.=0A=
>=0A=
> When userspace asks for a rate on one of these pins,=0A=
> sit9531x_output_divo_calc() rejects it before any register is written.=0A=
> The read-back in this error path then gets -ENODATA again and sets=0A=
> moved =3D true. __dpll_pin_change_ntf() then sends=0A=
> DPLL_CMD_PIN_CHANGE_NTF, although the rate userspace sees is still=0A=
> 0 Hz.=0A=
>=0A=
> Should -ENODATA be taken as 0 Hz here, as frequency_get does, and=0A=
> compared against was? Then only a real read failure would count as a=0A=
> move.=0A=
=0A=
Fixed in v19: an unreadable rate counts as 0 Hz, as the getter reports=0A=
it.=0A=
=0A=
> > +	if (!sit9531x_output_state_refresh(sitdev, dpin->id) &&=0A=
> > +	    sitdev->out[dpin->id].enabled =3D=3D enable &&=0A=
> > +	    !sitdev->out[dpin->id].part_muted) {=0A=
> > +		mutex_unlock(&sitdev->multiop_lock);=0A=
> > +		return 0;=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
>=0A=
> Can this skip path report an unrouted output as CONNECTED?=0A=
>=0A=
> In sit9531x_out_state_fetch(), enabled depends on routing:=0A=
>=0A=
> drivers/dpll/sit9531x/core.c:sit9531x_out_state_fetch() {=0A=
>     ...=0A=
> 	if (!claimed) {=0A=
> 		out->pll_idx =3D 0;=0A=
> 		out->routed =3D false;=0A=
> 		out->enabled =3D false;=0A=
> 		return 0;=0A=
> 	}=0A=
>     ...=0A=
> }=0A=
>=0A=
> sit9531x_output_state_refresh() sets it from the Hi-Z bits only and never=
=0A=
> checks out->routed. The read-back in sit9531x_output_enable() and=0A=
> sit9531x_output_disable() does the same:=0A=
>=0A=
> 	sitdev->out[out_idx].enabled =3D !muted;=0A=
>=0A=
> This patch also keeps the pin registered when routing changes over=0A=
> suspend:=0A=
>=0A=
>     "out%u: routing changed over suspend; its pin stays on the DPLL it wa=
s registered on\n"=0A=
>=0A=
> So suppose an output loses its routing over suspend:=0A=
>=0A=
> sit9531x_resume()=0A=
>   sit9531x_out_state_fetch()=0A=
>     enabled =3D false, state_stale =3D false=0A=
>     -> sit9531x_dpll_output_pin_state_on_dpll_get() reports DISCONNECTED=
=0A=
>=0A=
> Then a CONNECTED request arrives:=0A=
>=0A=
> sit9531x_dpll_output_pin_state_on_dpll_set()=0A=
>   sit9531x_output_state_refresh()=0A=
>     enabled =3D !muted =3D true    (pads not forced to Hi-Z)=0A=
>   enabled =3D=3D enable -> return 0=0A=
>=0A=
> The request succeeds without touching hardware. Every later GET then=0A=
> reports CONNECTED for an output that no PLL drives.=0A=
>=0A=
> The same flip can also happen whenever sit9531x_output_state_refresh()=0A=
> runs after state_stale is set. frequency_set rejects this same output wit=
h=0A=
> -ENODEV because it is unrouted.=0A=
>=0A=
> Should sit9531x_output_state_refresh() and the enable/disable read-back=
=0A=
> take out->routed into account, so both paths agree on what enabled means?=
=0A=
=0A=
Fixed in v19: an output routed to no PLL reads DISCONNECTED in every=0A=
path, a connect on it is refused, and one helper mutes and unmutes.=0A=
=0A=
> > -	return sit9531x_input_pin_is_registrable(sitdev, index);=0A=
> > +	return sitdev->out[index].pll_idx =3D=3D sitdpll->id &&=0A=
> > +	       sitdev->out[index].routed;=0A=
> >  }=0A=
> >  =0A=
> >  static int sit9531x_dpll_pins_register(struct sit9531x_dpll *sitdpll)=
=0A=
>=0A=
> [Severity: Medium]=0A=
> This patch is the first to register output pins. From here on,=0A=
> sit9531x_dpll_output_pin_frequency_get() runs for every routed output=0A=
> pin in a DPLL_CMD_PIN_GET dump and in every pin change notification.=0A=
>=0A=
> dpll_nl_pin_get_dumpit() holds the global dpll_lock across the whole=0A=
> dump. For each pin, sit9531x_output_freq_get() reads:=0A=
>=0A=
> - the DIVN bytes from the PLL page=0A=
> - the XO doubler bit from page 0=0A=
> - the DIVO bytes from page 3 or 4=0A=
>=0A=
> The regmap has no cache, and every pin walks those pages again. That=0A=
> makes about 18 I2C transfers per output pin, including the page=0A=
> selects.=0A=
>=0A=
> A SiT95316 has up to 12 routed outputs, so one dump costs a couple of=0A=
> hundred transfers per chip. All of them run under dpll_lock and=0A=
> multiop_lock. That stalls netlink requests and notifications for every=0A=
> other DPLL device in the system, not only this one. It also holds=0A=
> multiop_lock against this driver's own poll work.=0A=
>=0A=
> zl3073x had the same problem with dpll_lock and moved its getters to=0A=
> cached state.=0A=
>=0A=
> struct sit9531x_out already caches freq, and sit9531x_output_freq_set()=
=0A=
> updates it. Could frequency_get return out->freq and only read the=0A=
> hardware when a stale flag is set? state_on_dpll_get already does this=0A=
> with state_stale. The flag would be set on resume and after a failed=0A=
> rate change.=0A=
=0A=
Fixed in v19: the rate is served from a cache, read again after resume=0A=
or a failed read.=0A=
