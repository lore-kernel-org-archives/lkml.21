Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634787;
	b=R4PlHzv28TeQG3K6K5nP3CYBkvfr5yQIAMDtIM6Mtnatu42knQqLzr+iouMKXRoQB95s
	 fJ16lvvrPItQZb0TgvXIEkp9JGaiu114nJO5esm8A8hDx8M9J3oRA/gOMWksJln7GNPyk
	 A5jN2ebS88dN24UtG9OKHMfB8It8HKBiA4u76o1PMuBPYRyzvf1IrrsW4IlL5mLK4Fr1W
	 v2ZEEX02OKhwUbJ5sjqkxLlZGb4MCnOplBhjG6Q2Y7YWNGbjnhhp4fsjD3DkXVIUTAC5E
	 PcSypUFHq3yDlg8s02VpeT81zsJNnvQELyImj27ZGr3uIo94GyzBqWByj9zj577Keig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634787;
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
	bh=kNtI/lR0Vj7qzhsX7nHv50pNkYzTV2IQWmHRYeVQtGo=;
	b=PJAQGSccQuu+pOMocoJENc/bVgobrsaVkZnFsbEktwADojPGzM0i5AH9Dwywr+5j7Rp2
	 iXN1ThrGpgtizqzFNGVUY+HP4tWc3fXr6s1uMVjhQjFdQ/pPC/Xh4cKDX6nr1RvWZmL0n
	 Fd/+gPdqXd5HrZGnZgsMj0TcpX6DXg07BzT3dSR71wlsKxf6ryKVmSS4x1igBwJ/Yhfc8
	 vNL64yYB6EUnI59MdP6fMKe0eGdqqJSgZngxUczPN+974Qn13dpb8u6hlQSVdlxaWP84x
	 gIL7dwNbd4/8FmxsN178xZCX7wWhSm1GW190tjVebeFd8Iy59osCTBaDSBqTNr5KtGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b="aVz/96P4";
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=CkPfizBT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D91F606A691;
	Fri, 18 Dec 2026 22:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D91F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=aVz/96P4;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=CkPfizBT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=kNtI/lR0Vj7qzhsX7nHv50pNkYzTV2IQWmHRYeVQtGo=;
 b=aVz/96P4ghKrjqjOnTgwnigLz5XqKEj3qeDiFPDsUVN/QrLVmbccMaflU4rsXdomuZc/cItAB5Ykymds4EKAEeZrBzx1vTEfomZEvqH7M0jCgdJiLS3C5FanJGzajdGKGby9Y2Lk2PxqwfdznHU+1yCUkQZG7JpqZ162l9P1XsRxoCNAhjLtHp/mMUg6oDRahLt8sPXCKisEQnSNjaETiUHVIXBNif4I4IX3ZZFn0KVfP50i4SF2uf23gfi/iGLVFi1u4CsIByOx7uXXMdi2QtgzIAHcumVwQ0ssElRQKXUxwYOqE6PLgVvehxojDx8cDwdhkfXdGkToHC+MTdWMXg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11021077.outbound.protection.outlook.com [52.101.52.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 7411C80080;
	Fri, 18 Dec 2026 22:59:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CoX+j0iJ5GTA+31taLaEFPSbH6RJILWICWzzYU+V1shbictdsYOGO9FkDr6HpT9VXTXn67y+m2loCn9nYfIK+ZXca15OpX2lZplrOxN6Y7HdkK5ExWzZV22fG8Vcuey19QRbFJ1J8J1ACiCXEz5Rd772bT4/fGkSVAromusJ48jp7jCem0n1F7iI96NvHotouoNpUJO/MfpMyfYfyCkZ3M0X4pRqqwe3nSD3B8/wUmVO+hUpe7v9dik14yNddCwYLtWJQV7nv4+neW2s48dVlY7neDyTX695Lzc0mPNKtf5g+YO91yxRSnI9nh/uA7VZAR8Z+arqPTQM0w3iZO729Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kNtI/lR0Vj7qzhsX7nHv50pNkYzTV2IQWmHRYeVQtGo=;
 b=bBJZ9p6rK8JHMvi0UZtWzA5QHAl8dpmY2UXAHnv0y3d5Sov7jnuoplGLXmM0egrDNd9ARQBceNmmr/K327LY78Z1PuNfqUdLx2xLnWQX1aGhIktT51OzDxYrFNyb4ytlViCUuqIqUo8Y9Bim/bUv1/xMY+i23q5/drm1BzNKmtAk9khbaxO4ec6iHBirnnjv6Anm/cRc1AJstZPT/4ttNVxy1Pl2MMQJrcS73WeqO9csHAT1v+OzpEQReeSUdF5tUgzzvt2iUsdk9akG6DkRZxox+alfSAFWd+r7M8WmBDHIxvI7qR+aG44fvf8sA9g9/amVNb6iv8fhn7Z8aXXXDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kNtI/lR0Vj7qzhsX7nHv50pNkYzTV2IQWmHRYeVQtGo=;
 b=CkPfizBTRb9/KQjukhmEkCIqzi2tGC5v6Kd0pRgH7i5bCxZNI+buzhpa1Puv3/ytSd5SihhDNVEApR7caRfEoz0+ZLB331xYiiUrRyK6vDllCnxJ85RlpgV6ARyC+o/PdBzfeIzAi9YRxP/qdVjnKPIKqD+1NmSttQ7X8/+HqRkc92NjX809ksEv8YslVa9sRcDGps5fSuBaSEQxSrs7nO7I7jHuUVzISMmHnuw0GRcnUb0DOnk5HKN5svq+gDsNI0dLbQd3mcBj9Vhe7h1N1Gfd3J9PMgASzaulDvKp/3RV8zi4dW0RFevHDTwMRp6kjY97VtkAIl5J0SQMyrATxg==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB6205.namprd20.prod.outlook.com
 (2603:10b6:510:295::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:59:42 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:59:42 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "jiri@resnulli.us" <jiri@resnulli.us>
CC: "ivecera@redhat.com" <ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"horms@kernel.org" <horms@kernel.org>, "willemb@google.com"
	<willemb@google.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "corbet@lwn.net" <corbet@lwn.net>,
	"skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
	"rdunlap@infradead.org" <rdunlap@infradead.org>, "donald.hunter@gmail.com"
	<donald.hunter@gmail.com>, "lgirdwood@gmail.com" <lgirdwood@gmail.com>,
	"broonie@kernel.org" <broonie@kernel.org>,
	"prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "cjubran@nvidia.com"
	<cjubran@nvidia.com>, "Oleg.Zadorozhnyi@devoxsoftware.com"
	<Oleg.Zadorozhnyi@devoxsoftware.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net-next v19 12/13] dpll: sit9531x: add support to get phase
 offset on the connected input
Thread-Topic: [PATCH net-next v19 12/13] dpll: sit9531x: add support to get
 phase offset on the connected input
Thread-Index: AQHdj0NyhVrGi51+nEKD7msWlrKUtw==
Date: Fri, 18 Dec 2026 22:59:33 +0000
Message-ID: <20261218225925.63198-13-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
In-Reply-To: <20261218225925.63198-1-arouhi@sitime.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|PH0PR20MB6205:EE_
x-ms-office365-filtering-correlation-id: 87c5f62d-d2a3-4d20-e8c3-08df5d5a9a43
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|10070799003|23010399003|366016|1800799024|376014|22082099003|38070700021|18002099003|261028144727099003|261026140227099003|10067099003|261021121427099003|261026121527099003|261021123027099003|261022075727099003|261021135927099003|261022115727099003|261102123227099003|261022105027099003|261022113327099003|261009223027099003|6133799003|56012099006|5023799004|3023799007;
x-microsoft-antispam-message-info:
 V/KmoRBjgmAzBvTHKPp9tjwS68yLfxHqhVe/mxYeT/kJknb320ZojVL3gXOZLJNe6gkSyo/tTibUBgkkMXbASUg6bwJQV2bL/v53i7NCzt0+wCkyD4LG27Mq6XM0c6SlsuBbAgQqjZoVXM3ENr/hov6gZspXV4QtfkpqwMD8H1+0JzXXVScIvfeq23KVTrSbHYlAK0cqPaCWsOpr3e4z9yr15BTlmhZzqtE9SunoIqgmvnPr8TiZOzN86WzyZsM2i19CX8PNcFilyaZecJfYhm+925bJzX+C1jy4hpD8nDYt4OYdOF+SJbDlzKp7BFVIIFY17zPPF9ziVv0SINsT8RuDavIet/3yl0olIMDiQhEcHJX1g61CfDg0hjPRmeV752OVVsf+HxnM4dJKGN2WJnXGSxZWQv/VI2tUVPjyRRmCFGWdtg1KEZh2rR79CZPaarVdEMmICHo62BITHyeK/xXz013D/drSONwqpcqqsnhKEIoZY/e6K3BbOpQpQm1j8w2HgQOKnS3pmZhTvIoUFU4m2a6QC/7rro1A2KQrMYsoDEO97e3nDAWzFd+V9GUaXHbXfy4Cn6nQ/KYYp21lB+FERgPBpOV1+6gAG2IXNVNByK+z9+V+J7ex6CPgdaxkQNALwO4Q1aXdNnQ9dOzPZmxvXQ99qfbPZmxwp1uz+4zScIcRE8w/uBttupJjgJd0cLLSIKua9+69iMmN+6pdBdxcua6lPWyLuOeYaJiPxtE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(10070799003)(23010399003)(366016)(1800799024)(376014)(22082099003)(38070700021)(18002099003)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261026121527099003)(261021123027099003)(261022075727099003)(261021135927099003)(261022115727099003)(261102123227099003)(261022105027099003)(261022113327099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?2DDi4peLCTA1ptOSFpRbwOMHI4m5XkV2NyO0zAUEwdbjsb1wYehRIW8EHe?=
 =?iso-8859-1?Q?kOMbP1HqWYxKDe6Y+OS6PCMRXG0rjfAh9dnV7UVbdb2odw+J0R4AJau55y?=
 =?iso-8859-1?Q?HNK+A/kdAIiqPp3PqZm+XKnIdIsCJJp3NW9lnxdtnXqsEXn0+6hCZdPGPj?=
 =?iso-8859-1?Q?lcm5FDPfHgi/bOPFLpTNOX0QfGrY4XRL2gmaQ/5HNB+VY+pfSFJb7ezz4q?=
 =?iso-8859-1?Q?LfzruiENgEItZWnOyK2jjyqSxKpvtXzfiXuY+C75SGxjYiuPp2A0WOptxF?=
 =?iso-8859-1?Q?cSDLEGHKjRcp/AwY3wU/Lvg2qsLuZzSa1dgMYdYtOkM62aliXYsDl+8cE3?=
 =?iso-8859-1?Q?Oaw4WCGCVJKh/19b4/za2H0WZFFQTRiFoY5X7NmZDGBoA7zvEew6qv8CAG?=
 =?iso-8859-1?Q?B8WOpuFiKpX+qCiBCGRShpWbPLaoTv1wsH6IO8QgpBNAnHlRPnSsbb2kLf?=
 =?iso-8859-1?Q?N+nlVOTLvIpQs/plHn5kYS7JhtMakBPk/trh1wH8PRC2ndgkmSQaP7kxp0?=
 =?iso-8859-1?Q?l4bYYaa0g+hhqep0kB5jsl1G+Rs5PQQGioNB2VptQEFZroWytNFnHfCwqy?=
 =?iso-8859-1?Q?4BuSzkqLyNmu8dE/1rJWvmOPKSUiMCNf1xhAaQPp3oWLn+q0uQ3MYRn5Wl?=
 =?iso-8859-1?Q?NRKAJG2XXZBLRYC1mEOloNG98f1CypU2PpFEPnVDiRvHHeSXezUIxvncJq?=
 =?iso-8859-1?Q?LVz380LAlLK5gJOOdJaabL+u3ZX+GkkVvfaSzZiJMsSv2XDQ/OLEieCv/E?=
 =?iso-8859-1?Q?NEWt2AruyFPhgKuJHZbNretpSaRP3CSU3N6G2wN1TmGbDnmqW246a9GKoe?=
 =?iso-8859-1?Q?YPCSREKwjW/ybiia8faCnsJc2G5xoJwJGcX2l4cJFyQzH6eoEPAuW8eDWP?=
 =?iso-8859-1?Q?p/cloKQIa4Lt3kqHNQbelFu/3mrSxkFR1obYLMxUwsPTTdiv2ztGelets1?=
 =?iso-8859-1?Q?hap8QZZjMZfBVn5JtjYfXoPwhZZ4jdv6lDM8y/UzWSBet8aEUpotuOen9r?=
 =?iso-8859-1?Q?kWoN5KQ86ArJHQqfO+iUuZs5lFChrCR3k/nRJ8T7ZE+9aMXf10ckjMRrSF?=
 =?iso-8859-1?Q?oS1XYLW+2TCBoc2pJCiOEPes0bgJjL9R8QGcA6s2jK3Qpls/EwRQE807oA?=
 =?iso-8859-1?Q?yXDwVEyDxeynKOLfIVXHBK2ez0NVg2pQlaMx8yzA7cUqezOjsUtVqaJNEe?=
 =?iso-8859-1?Q?V47fgppBqNY1FwehMq0qRTsCm2kqT0+KNtZDXVM9C6X58DbtkhTkDXW7rm?=
 =?iso-8859-1?Q?eRG/iU7PJfB0jf/hqrwzTCU/2e1+vUtJN43yDPueLqcsqNquk7OfnCOKzW?=
 =?iso-8859-1?Q?leAUG1yHCByl7BXJ2siez/TVos+Y2Dph0cnB1uOSbf34UpDnJ8YtWiEjph?=
 =?iso-8859-1?Q?v2t+EKJIJttDkzE717qj1ZcFrLLyQl+hbniFHoLXdti0KhQWiK4gbwggyh?=
 =?iso-8859-1?Q?6ml7JsjaMWNZ96FZ7rTzphLHrX4a+Z0o8sNQqfkD9SWQvciwuW7FymtSog?=
 =?iso-8859-1?Q?N7tkKYvgZCU5KL+QBWDzW45saC64Z59XL17uk9JYuxmaA7dS051P0Bru0f?=
 =?iso-8859-1?Q?9ccugseXs5/hG0/xM/OBbHkPajWYYAJVtNWG9KsT59XGAU5CdrRXGXW0QA?=
 =?iso-8859-1?Q?jLAUYfQOuGB0w4SNicNqmb7cEwE48pPpZGisYsQ2IiRHg5UzQ3X8eGvjum?=
 =?iso-8859-1?Q?vRT5H5zwu624xJjnozYdZtQI6+1t69fpi0I+DbpFD9n6S58AWZAX/MKYuK?=
 =?iso-8859-1?Q?9nH/3CRB7dhfcXO3hZsH+6Rx11KPEUi9b4IHPmj6YJIBD36BT6r++QrtMS?=
 =?iso-8859-1?Q?e8mNL5rRiw=3D=3D?=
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
	Hssn0eSjFYeCXfOby2B+Omy/GjYdxVyFYjxGjB6XG6UQFyadvVDmcK9cHyREhFHnOAklNIRYUDEYZO6cEpAFtqFaxoobdBOL0SOOc/Cr2MPIVx2BWnovDfSpem9PZ9FYHbb5Mgsgn+81zTCUJpactXqYAtP13llDk11WPdXKuPjRUlyTqNZUI/+D+9M/5JATfeIym5WYacrNXW3OAHLJgDnNhhjaO8ahL4U7sW8LL0vMnf5vnBl5Ox5wlbjOnRvP/rFmMWQe9Zf6ZwftoT8HeEfpNYeNEPkb6+X6RsD4xrLIMT1sQzL/duWy1TuXxOEZk3kT3TBxMyqfyWGV3AB9Ug==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87c5f62d-d2a3-4d20-e8c3-08df5d5a9a43
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:59:33.0860
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9i6R9WDhYR6Erl3VBsrVhvumrzdEo4ymLjtLbj/vRgl/2BWOWCciBWbOKPK3KfB8wOkc9L2m00TdUyEEM1jI+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB6205
X-MDID: 1797634785-fsNM39WPYF4f
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797634785;fsNM39WPYF4f;<arouhi@sitime.com>;d2b7ade458c5b96b5086c61304240c87
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
=0A=
Report the phase difference between a PLL's reference and the PLL, read=0A=
from the on-chip time-to-digital converter through the debug window as=0A=
the documented procedure does. A read latches a sample and returns the=0A=
previous one, so each sample is read three times. The sign bit is set=0A=
when the reference edge comes first: a negative offset.=0A=
=0A=
The offset is sampled when the core builds a pin message, including the=0A=
poll's change notifications, not on every tick: a sample is several=0A=
dozen transfers per PLL. A sample that cannot be taken, on a bus error=0A=
or with the output loops open, is an absent attribute.=0A=
=0A=
Only the input the part feeds the PLL has an offset. Any other pin, a=0A=
PLL without a reference, a PLL that drives no enabled output or whose=0A=
Fref * DIVN is outside its VCO band returns -ENODATA and the core leaves=0A=
the attribute out. The XO pin has none: it is the frequency base of=0A=
every PLL.=0A=
=0A=
The debug taps moved for a sample are put back after it; a restore that=0A=
fails is retried by the poll, at removal and on the probe failure path,=0A=
which now runs the same retries as removal.=0A=
=0A=
Signed-off-by: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
Co-developed-by: Ali Rouhi <arouhi@sitime.com>=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
---=0A=
 drivers/dpll/sit9531x/core.c | 355 +++++++++++++++++++++++++++++------=0A=
 drivers/dpll/sit9531x/core.h |  14 ++=0A=
 drivers/dpll/sit9531x/dpll.c | 112 +++++++++++=0A=
 drivers/dpll/sit9531x/regs.h |  19 ++=0A=
 4 files changed, 442 insertions(+), 58 deletions(-)=0A=
=0A=
diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c=0A=
index a143ecd49f26..51b3730d625b 100644=0A=
--- a/drivers/dpll/sit9531x/core.c=0A=
+++ b/drivers/dpll/sit9531x/core.c=0A=
@@ -282,6 +282,28 @@ static int sit9531x_update_pll_close(struct sit9531x_d=
ev *sitdev, u8 pll_idx,=0A=
 	return rc;=0A=
 }=0A=
 =0A=
+/*=0A=
+ * Restore the debug taps a phase-offset read changed. The PLL page's debu=
g=0A=
+ * window must already be open.=0A=
+ */=0A=
+static int sit9531x_tap_restore(struct sit9531x_dev *sitdev, u8 pll_idx)=
=0A=
+{=0A=
+	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_write_pll_close(sitdev, pll_idx,=0A=
+				      SIT9531X_PLL_REG_DBG_READ_CODE,=0A=
+				      chan->tap_read_code);=0A=
+	if (!rc)=0A=
+		rc =3D sit9531x_write_pll_close(sitdev, pll_idx,=0A=
+					      SIT9531X_PLL_REG_DBG_WRITE_CODE,=0A=
+					      chan->tap_write_code);=0A=
+	if (!rc)=0A=
+		chan->tap_pending =3D false;=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
 static void sit9531x_input_get_regs(const struct sit9531x_dev *sitdev,=0A=
 				    u8 index,=0A=
 				    unsigned int *force_reg,=0A=
@@ -907,12 +929,16 @@ static int sit9531x_prio_prg_commit(struct sit9531x_d=
ev *sitdev)=0A=
 	return 0;=0A=
 }=0A=
 =0A=
-/*=0A=
- * Four registers carry a nibble per lane: loss of signal and the fine and=
=0A=
- * coarse frequency-drift flags. Caller must hold sitdev->multiop_lock, or=
 run=0A=
- * before registration.=0A=
+/**=0A=
+ * sit9531x_input_mon_fetch - read the clock monitor status of every lane=
=0A=
+ * @sitdev: device pointer=0A=
+ *=0A=
+ * One nibble per lane: loss of signal, fine and coarse frequency drift.=
=0A=
+ * Caller must hold sitdev->multiop_lock, or run before registration.=0A=
+ *=0A=
+ * Return: 0 on success, <0 on error=0A=
  */=0A=
-static int sit9531x_input_mon_fetch(struct sit9531x_dev *sitdev)=0A=
+int sit9531x_input_mon_fetch(struct sit9531x_dev *sitdev)=0A=
 {=0A=
 	static const unsigned int regs[] =3D {=0A=
 		SIT9531X_CLKMON_P_STATUS_01, SIT9531X_CLKMON_P_STATUS_23,=0A=
@@ -2879,6 +2905,177 @@ static int sit9531x_clear_notifications(struct sit9=
531x_dev *sitdev,=0A=
 	return 0;=0A=
 }=0A=
 =0A=
+/**=0A=
+ * sit9531x_phase_offset_read - read phase difference via TDC=0A=
+ * @sitdev: device pointer=0A=
+ * @pll_idx: PLL index (0-3)=0A=
+ * @phase_offset: phase difference in 1/DPLL_PHASE_OFFSET_DIVIDER ps=0A=
+ *=0A=
+ * The TDC code is a 35-bit magnitude with a separate sign bit;=0A=
+ * phase_diff =3D tdc_code / fvco. The result is negative when the referen=
ce=0A=
+ * edge is the earlier one. Caller must hold sitdev->multiop_lock.=0A=
+ *=0A=
+ * Return: 0 on success, -ENODATA if Fvco is unknown, <0 on other errors=
=0A=
+ */=0A=
+int sit9531x_phase_offset_read(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			       s64 *phase_offset)=0A=
+{=0A=
+	u8 v, old_write_code, old_read_code;=0A=
+	struct sit9531x_chan *chan;=0A=
+	bool have_old =3D false;=0A=
+	int rc, ret, i;=0A=
+	s64 tdc_signed;=0A=
+	u64 fvco, mag;=0A=
+	u64 tdc_raw;=0A=
+	bool sign;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (pll_idx >=3D SIT9531X_NUM_PLLS)=0A=
+		return -EINVAL;=0A=
+	chan =3D &sitdev->chan[pll_idx];=0A=
+=0A=
+	/*=0A=
+	 * Read Fvco first; without it there is no reason to open the debug=0A=
+	 * window.=0A=
+	 */=0A=
+	rc =3D sit9531x_get_fvco(sitdev, pll_idx, &fvco);=0A=
+	if (rc) {=0A=
+		if (rc =3D=3D -ENODATA)=0A=
+			dev_dbg(sitdev->dev,=0A=
+				"PLL%c: Fvco unknown, skip TDC\n",=0A=
+				'A' + pll_idx);=0A=
+		return rc;=0A=
+	}=0A=
+=0A=
+	rc =3D sit9531x_write_pll_u8(sitdev, pll_idx,=0A=
+				   SIT9531X_PLL_REG_DEBUG,=0A=
+				   SIT9531X_PLL_DEBUG_UNLOCK);=0A=
+	if (rc)=0A=
+		goto relock;=0A=
+=0A=
+	/* Restore pending taps before saving the selection */=0A=
+	if (chan->tap_pending) {=0A=
+		rc =3D sit9531x_tap_restore(sitdev, pll_idx);=0A=
+		if (rc)=0A=
+			goto relock;=0A=
+	}=0A=
+=0A=
+	/* Save the tap selection; the debug key does not cover the mux. */=0A=
+	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+				  SIT9531X_PLL_REG_DBG_WRITE_CODE,=0A=
+				  &old_write_code);=0A=
+	if (!rc)=0A=
+		rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+					  SIT9531X_PLL_REG_DBG_READ_CODE,=0A=
+					  &old_read_code);=0A=
+	if (rc)=0A=
+		goto relock;=0A=
+=0A=
+	have_old =3D true;=0A=
+=0A=
+	/*=0A=
+	 * Enable the debug clock for taps below 200 kHz, then select the TDC=0A=
+	 * tap. The modifier register also holds fields of other taps.=0A=
+	 */=0A=
+	rc =3D sit9531x_update_pll_u8(sitdev, pll_idx,=0A=
+				    SIT9531X_PLL_REG_DBG_WRITE_CODE,=0A=
+				    SIT9531X_DBG_LOW_FREQ_CLK_BIT,=0A=
+				    SIT9531X_DBG_LOW_FREQ_CLK_BIT);=0A=
+	if (rc)=0A=
+		goto relock;=0A=
+	rc =3D sit9531x_write_pll_u8(sitdev, pll_idx,=0A=
+				   SIT9531X_PLL_REG_DBG_READ_CODE,=0A=
+				   SIT9531X_DBG_READ_CODE_TDC);=0A=
+	if (rc)=0A=
+		goto relock;=0A=
+=0A=
+	/*=0A=
+	 * A status data read latches a sample and returns the previous one;=0A=
+	 * read three times as the documented procedure does. That procedure=0A=
+	 * never writes the status address, so the routed-source block a caller=
=0A=
+	 * left selected stays selected here.=0A=
+	 */=0A=
+	for (i =3D 0; i < SIT9531X_DBG_STATUS_READS; i++) {=0A=
+		rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+					  SIT9531X_PLL_REG_DBG_STATUS_DATA,=0A=
+					  &v);=0A=
+		if (rc)=0A=
+			goto relock;=0A=
+	}=0A=
+=0A=
+	tdc_raw =3D 0;=0A=
+=0A=
+	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+				  SIT9531X_PLL_REG_DBG_DATA_4, &v);=0A=
+	if (rc)=0A=
+		goto relock;=0A=
+	sign =3D !!(v & BIT(SIT9531X_TDC_SIGN_BIT));=0A=
+	tdc_raw =3D (u64)(v & SIT9531X_TDC_MAG_HI_MASK) << 32;=0A=
+=0A=
+	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+				  SIT9531X_PLL_REG_DBG_DATA_3, &v);=0A=
+	if (rc)=0A=
+		goto relock;=0A=
+	tdc_raw |=3D (u64)v << 24;=0A=
+=0A=
+	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+				  SIT9531X_PLL_REG_DBG_DATA_2, &v);=0A=
+	if (rc)=0A=
+		goto relock;=0A=
+	tdc_raw |=3D (u64)v << 16;=0A=
+=0A=
+	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+				  SIT9531X_PLL_REG_DBG_DATA_1, &v);=0A=
+	if (rc)=0A=
+		goto relock;=0A=
+	tdc_raw |=3D (u64)v << 8;=0A=
+=0A=
+	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+				  SIT9531X_PLL_REG_DBG_DATA_0, &v);=0A=
+	if (rc)=0A=
+		goto relock;=0A=
+	tdc_raw |=3D v;=0A=
+=0A=
+	/*=0A=
+	 * The sign bit is set when the reference edge comes first; the=0A=
+	 * subsystem reports a pin that is earlier than the DPLL as negative.=0A=
+	 */=0A=
+	tdc_signed =3D sign ? -(s64)tdc_raw : (s64)tdc_raw;=0A=
+=0A=
+	/*=0A=
+	 * phase_diff (ps) =3D tdc_code * 1e12 / fvco. Scale by the subsystem's=
=0A=
+	 * divider before dividing to keep the fractional digits; one code is=0A=
+	 * 203.45 ps at 4.9152 GHz.=0A=
+	 */=0A=
+	mag =3D mul_u64_u64_div_u64(tdc_signed < 0 ? -tdc_signed : tdc_signed,=0A=
+				  1000000000000ULL * DPLL_PHASE_OFFSET_DIVIDER,=0A=
+				  fvco);=0A=
+	*phase_offset =3D tdc_signed < 0 ? -(s64)mag : (s64)mag;=0A=
+=0A=
+	rc =3D 0;=0A=
+=0A=
+relock:=0A=
+	if (have_old) {=0A=
+		chan->tap_read_code =3D old_read_code;=0A=
+		chan->tap_write_code =3D old_write_code;=0A=
+		ret =3D sit9531x_tap_restore(sitdev, pll_idx);=0A=
+		if (ret)=0A=
+			chan->tap_pending =3D true;=0A=
+		if (ret && !rc)=0A=
+			rc =3D ret;=0A=
+	}=0A=
+=0A=
+	ret =3D sit9531x_write_pll_close(sitdev, pll_idx,=0A=
+				       SIT9531X_PLL_REG_DEBUG,=0A=
+				       SIT9531X_PLL_DEBUG_LOCK);=0A=
+	chan->key_pending =3D !!ret;=0A=
+	if (ret && !rc)=0A=
+		rc =3D ret;=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
 /* Read the lane's receiver state from the Page 0x02 force and state bits =
*/=0A=
 static int sit9531x_ref_state_fetch(struct sit9531x_dev *sitdev, u8 index)=
=0A=
 {=0A=
@@ -3022,13 +3219,21 @@ static int sit9531x_chan_select_fetch(struct sit953=
1x_dev *sitdev, u8 pll_idx)=0A=
 	return 0;=0A=
 }=0A=
 =0A=
-/*=0A=
- * Read the reference the device feeds a PLL from the debug status bus; th=
e=0A=
- * active selection does not change on a fallback. The caller rules out fr=
ee-run=0A=
- * first and must hold sitdev->multiop_lock.=0A=
+/**=0A=
+ * sit9531x_chan_routed_ref_read - read the reference the device feeds a P=
LL=0A=
+ * @sitdev: device pointer=0A=
+ * @pll_idx: PLL index (0-3)=0A=
+ * @ref: logical input index, SIT9531X_MAX_INPUTS for the XO,=0A=
+ *   SIT9531X_INTSYNC_PIN_ID, or SIT9531X_REF_INVALID=0A=
+ *=0A=
+ * The device falls back between listed sources without changing the activ=
e=0A=
+ * selection, so read the source from the debug status bus. The caller rul=
es=0A=
+ * out free-run first and must hold multiop_lock.=0A=
+ *=0A=
+ * Return: 0 on success, <0 on error=0A=
  */=0A=
-static int sit9531x_chan_routed_ref_read(struct sit9531x_dev *sitdev,=0A=
-					 u8 pll_idx, u8 *ref)=0A=
+int sit9531x_chan_routed_ref_read(struct sit9531x_dev *sitdev, u8 pll_idx,=
=0A=
+				  u8 *ref)=0A=
 {=0A=
 	int rc, lock_rc;=0A=
 	u8 v, i;=0A=
@@ -3636,14 +3841,22 @@ static void sit9531x_table_back_retry(struct sit953=
1x_dev *sitdev, u8 pll_idx)=0A=
 		 'A' + pll_idx);=0A=
 }=0A=
 =0A=
-/* Lock the PLL debug key again. Caller must hold sitdev->multiop_lock. */=
=0A=
+/*=0A=
+ * Restore the debug taps and lock the PLL debug key again. Caller must ho=
ld=0A=
+ * sitdev->multiop_lock.=0A=
+ */=0A=
 static void sit9531x_debug_back_retry(struct sit9531x_dev *sitdev, u8 pll_=
idx)=0A=
 {=0A=
 	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
 =0A=
-	if (!chan->key_pending)=0A=
+	if (!chan->tap_pending && !chan->key_pending)=0A=
 		return;=0A=
 =0A=
+	if (chan->tap_pending &&=0A=
+	    !sit9531x_write_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_DEBUG,=0A=
+				   SIT9531X_PLL_DEBUG_UNLOCK))=0A=
+		sit9531x_tap_restore(sitdev, pll_idx);=0A=
+=0A=
 	chan->key_pending =3D !!sit9531x_write_pll_close(sitdev, pll_idx,=0A=
 						     SIT9531X_PLL_REG_DEBUG,=0A=
 						     SIT9531X_PLL_DEBUG_LOCK);=0A=
@@ -4094,55 +4307,30 @@ static void sit9531x_pin_nodes_check(struct sit9531=
x_dev *sitdev)=0A=
 	fwnode_handle_put(pins);=0A=
 }=0A=
 =0A=
-static int sit9531x_dev_start(struct sit9531x_dev *sitdev)=0A=
+/* Retry the pending debug tap restore and debug window close */=0A=
+static void sit9531x_tap_pending_retry(struct sit9531x_dev *sitdev)=0A=
 {=0A=
-	struct sit9531x_dpll *sitdpll;=0A=
-	int rc;=0A=
-=0A=
-	rc =3D sit9531x_dev_state_fetch(sitdev);=0A=
-	if (rc)=0A=
-		return rc;=0A=
+	u8 i;=0A=
 =0A=
 	mutex_lock(&sitdev->multiop_lock);=0A=
-	sit9531x_eeprom_state_report(sitdev);=0A=
-	sit9531x_pll_states_report(sitdev);=0A=
-	mutex_unlock(&sitdev->multiop_lock);=0A=
-=0A=
-	sit9531x_pin_nodes_check(sitdev);=0A=
-=0A=
-	list_for_each_entry(sitdpll, &sitdev->dplls, list) {=0A=
-		rc =3D sit9531x_dpll_register(sitdpll);=0A=
-		if (rc) {=0A=
-			rc =3D dev_err_probe(sitdev->dev, rc,=0A=
-					   "Failed to register DPLL%u\n",=0A=
-					   sitdpll->id);=0A=
-			goto err_unregister;=0A=
-		}=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		sit9531x_debug_back_retry(sitdev, i);=0A=
+		if (sitdev->chan[i].tap_pending || sitdev->chan[i].key_pending)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c left with its debug taps moved or window open\n",=0A=
+				 'A' + i);=0A=
 	}=0A=
-=0A=
-	kthread_queue_delayed_work(sitdev->kworker, &sitdev->work, 0);=0A=
-=0A=
-	return 0;=0A=
-=0A=
-err_unregister:=0A=
-	list_for_each_entry_continue_reverse(sitdpll, &sitdev->dplls, list)=0A=
-		sit9531x_dpll_unregister(sitdpll);=0A=
-=0A=
-	return rc;=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
 }=0A=
 =0A=
-static void sit9531x_dev_stop(struct sit9531x_dev *sitdev)=0A=
+/*=0A=
+ * Retry every pending write once more and report what is still pending. C=
all=0A=
+ * with the DPLLs unregistered.=0A=
+ */=0A=
+static void sit9531x_dev_pending_retry(struct sit9531x_dev *sitdev)=0A=
 {=0A=
-	struct sit9531x_dpll *sitdpll;=0A=
 	u8 i;=0A=
 =0A=
-	kthread_cancel_delayed_work_sync(&sitdev->work);=0A=
-=0A=
-	list_for_each_entry(sitdpll, &sitdev->dplls, list) {=0A=
-		if (sitdpll->dpll_dev)=0A=
-			sit9531x_dpll_unregister(sitdpll);=0A=
-	}=0A=
-=0A=
 	/*=0A=
 	 * Write back tables first: forced holdover stays set while a table=0A=
 	 * write-back is pending.=0A=
@@ -4164,11 +4352,6 @@ static void sit9531x_dev_stop(struct sit9531x_dev *s=
itdev)=0A=
 		    !sitdev->chan[i].table_pending)=0A=
 			dev_warn(sitdev->dev,=0A=
 				 "PLL%c left in forced holdover\n", 'A' + i);=0A=
-		sit9531x_debug_back_retry(sitdev, i);=0A=
-		if (sitdev->chan[i].key_pending)=0A=
-			dev_warn(sitdev->dev,=0A=
-				 "PLL%c left with its debug window open\n",=0A=
-				 'A' + i);=0A=
 	}=0A=
 =0A=
 	/* After the table write-back: the tables give the receiver claims */=0A=
@@ -4227,6 +4410,62 @@ static void sit9531x_dev_stop(struct sit9531x_dev *s=
itdev)=0A=
 			 (sitdev->flush_armed & BIT(i)) ? "parked" : "armed");=0A=
 	}=0A=
 	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	sit9531x_tap_pending_retry(sitdev);=0A=
+}=0A=
+=0A=
+static int sit9531x_dev_start(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	struct sit9531x_dpll *sitdpll;=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_dev_state_fetch(sitdev);=0A=
+	if (rc)=0A=
+		goto err_retry;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	sit9531x_eeprom_state_report(sitdev);=0A=
+	sit9531x_pll_states_report(sitdev);=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	sit9531x_pin_nodes_check(sitdev);=0A=
+=0A=
+	list_for_each_entry(sitdpll, &sitdev->dplls, list) {=0A=
+		rc =3D sit9531x_dpll_register(sitdpll);=0A=
+		if (rc) {=0A=
+			rc =3D dev_err_probe(sitdev->dev, rc,=0A=
+					   "Failed to register DPLL%u\n",=0A=
+					   sitdpll->id);=0A=
+			goto err_unregister;=0A=
+		}=0A=
+	}=0A=
+=0A=
+	kthread_queue_delayed_work(sitdev->kworker, &sitdev->work, 0);=0A=
+=0A=
+	return 0;=0A=
+=0A=
+err_unregister:=0A=
+	list_for_each_entry_continue_reverse(sitdpll, &sitdev->dplls, list)=0A=
+		sit9531x_dpll_unregister(sitdpll);=0A=
+err_retry:=0A=
+	/* A failed read may leave a debug key open */=0A=
+	sit9531x_dev_pending_retry(sitdev);=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+static void sit9531x_dev_stop(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	struct sit9531x_dpll *sitdpll;=0A=
+=0A=
+	kthread_cancel_delayed_work_sync(&sitdev->work);=0A=
+=0A=
+	list_for_each_entry(sitdpll, &sitdev->dplls, list) {=0A=
+		if (sitdpll->dpll_dev)=0A=
+			sit9531x_dpll_unregister(sitdpll);=0A=
+	}=0A=
+=0A=
+	sit9531x_dev_pending_retry(sitdev);=0A=
 }=0A=
 =0A=
 static struct sit9531x_dpll_pin *=0A=
diff --git a/drivers/dpll/sit9531x/core.h b/drivers/dpll/sit9531x/core.h=0A=
index b12e0c5c2949..2073ad385fc9 100644=0A=
--- a/drivers/dpll/sit9531x/core.h=0A=
+++ b/drivers/dpll/sit9531x/core.h=0A=
@@ -241,6 +241,11 @@ struct sit9531x_out {=0A=
  *   stays in forced holdover=0A=
  * @table_back: table reported and to be rewritten while @table_pending=0A=
  * @key_pending: debug key of the PLL page not locked again=0A=
+ * @tap_pending: debug taps not restored after a phase-offset read=0A=
+ * @tap_write_code: tap modifiers (Dig_Sys_WriteCode) to restore while=0A=
+ *   @tap_pending=0A=
+ * @tap_read_code: tap selection (Dig_Sys_ReadCode) to restore while=0A=
+ *   @tap_pending=0A=
  * @prio_srcs: cached priority table, a source code per slot=0A=
  * @prio_last: first slot of each source plus one, 0 if absent=0A=
  * @prio_mask: bit per canonical source in the priority table, as read or =
as=0A=
@@ -281,6 +286,9 @@ struct sit9531x_chan {=0A=
 	bool		table_pending;=0A=
 	u8		table_back[SIT9531X_PRIO_MAX_SLOTS];=0A=
 	bool		key_pending;=0A=
+	bool		tap_pending;=0A=
+	u8		tap_write_code;=0A=
+	u8		tap_read_code;=0A=
 	u8		prio_srcs[SIT9531X_PRIO_MAX_SLOTS];=0A=
 	u8		prio_last[SIT9531X_PRIO_NUM_SRC];=0A=
 	u16		prio_mask;=0A=
@@ -411,6 +419,12 @@ int sit9531x_output_phase_read(struct sit9531x_dev *si=
tdev, u8 out_idx,=0A=
 int sit9531x_output_phase_adjust_set(struct sit9531x_dev *sitdev,=0A=
 				     u8 out_idx, s32 phase_ps);=0A=
 =0A=
+int sit9531x_chan_routed_ref_read(struct sit9531x_dev *sitdev, u8 pll_idx,=
=0A=
+				  u8 *ref);=0A=
+int sit9531x_input_mon_fetch(struct sit9531x_dev *sitdev);=0A=
+int sit9531x_phase_offset_read(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			       s64 *phase_offset);=0A=
+=0A=
 static inline u8 sit9531x_pll_page(u8 pll_idx)=0A=
 {=0A=
 	return SIT9531X_PAGE_PLLA + pll_idx;=0A=
diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c=0A=
index 24c1b8265383..b3dc9260b905 100644=0A=
--- a/drivers/dpll/sit9531x/dpll.c=0A=
+++ b/drivers/dpll/sit9531x/dpll.c=0A=
@@ -556,6 +556,114 @@ sit9531x_dpll_input_pin_prio_set(const struct dpll_pi=
n *pin, void *pin_priv,=0A=
 	return 0;=0A=
 }=0A=
 =0A=
+/*=0A=
+ * Report the loop's residual phase error, sampled with the loop closed. T=
he TDC=0A=
+ * compares against a signal the PLL drives, so a PLL driving no output re=
turns=0A=
+ * -ENODATA.=0A=
+ */=0A=
+static int=0A=
+sit9531x_dpll_input_pin_phase_offset_get(const struct dpll_pin *pin,=0A=
+					 void *pin_priv,=0A=
+					 const struct dpll_device *dpll,=0A=
+					 void *dpll_priv, s64 *phase_offset,=0A=
+					 struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll_pin *dpin =3D pin_priv;=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	bool drives =3D false;=0A=
+	u8 routed, i;=0A=
+	s64 offset;=0A=
+	int rc;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+=0A=
+	/*=0A=
+	 * Check the cache first: the core calls this for every pin of every=0A=
+	 * DPLL in a dump. Output loops left open by a failed programming=0A=
+	 * sequence give no closed-loop sample.=0A=
+	 */=0A=
+	rc =3D -ENODATA;=0A=
+	if (sitdev->loops_open ||=0A=
+	    !sit9531x_dpll_selection_active(sitdev, sitdpll, dpin->id))=0A=
+		goto out;=0A=
+=0A=
+	/*=0A=
+	 * The device can change the routed reference, so read it before and=0A=
+	 * after the sample. A PLL with no routed, enabled output has no=0A=
+	 * measurement.=0A=
+	 */=0A=
+	for (i =3D 0; i < sitdev->info->num_outputs; i++) {=0A=
+		if (!sitdev->out[i].routed ||=0A=
+		    sitdev->out[i].pll_idx !=3D sitdpll->id)=0A=
+			continue;=0A=
+		if (sitdev->out[i].state_stale) {=0A=
+			rc =3D sit9531x_output_state_refresh(sitdev, i);=0A=
+			if (rc)=0A=
+				goto out;=0A=
+		}=0A=
+		if (sitdev->out[i].enabled) {=0A=
+			drives =3D true;=0A=
+			break;=0A=
+		}=0A=
+	}=0A=
+	rc =3D -ENODATA;=0A=
+	if (!drives)=0A=
+		goto out;=0A=
+=0A=
+	/*=0A=
+	 * Read the monitors live: on loss of signal the device falls back=0A=
+	 * without a request.=0A=
+	 */=0A=
+	rc =3D sit9531x_input_mon_fetch(sitdev);=0A=
+	if (rc)=0A=
+		goto out;=0A=
+	if (!sit9531x_dpll_selection_active(sitdev, sitdpll, dpin->id)) {=0A=
+		rc =3D -ENODATA;=0A=
+		goto out;=0A=
+	}=0A=
+=0A=
+	rc =3D sit9531x_chan_routed_ref_read(sitdev, sitdpll->id, &routed);=0A=
+	if (!rc && routed =3D=3D dpin->id) {=0A=
+		rc =3D sit9531x_phase_offset_read(sitdev, sitdpll->id, &offset);=0A=
+		if (!rc)=0A=
+			rc =3D sit9531x_chan_routed_ref_read(sitdev, sitdpll->id,=0A=
+							   &routed);=0A=
+		if (!rc && routed !=3D dpin->id)=0A=
+			rc =3D -ENODATA;=0A=
+	} else if (!rc) {=0A=
+		rc =3D -ENODATA;=0A=
+	}=0A=
+	/*=0A=
+	 * A reference lost during the sample can leave the routed reference=0A=
+	 * unchanged while the PLL is in holdover; read the monitors again.=0A=
+	 */=0A=
+	if (!rc) {=0A=
+		rc =3D sit9531x_input_mon_fetch(sitdev);=0A=
+		if (!rc && dpin->id < sitdev->info->num_inputs &&=0A=
+		    sit9531x_ref_state_get(sitdev, dpin->id)->los)=0A=
+			rc =3D -ENODATA;=0A=
+	}=0A=
+out:=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	/*=0A=
+	 * A sample that could not be taken is an absent attribute; any other=0A=
+	 * error from here fails the whole pin dump in the core.=0A=
+	 */=0A=
+	if (rc && rc !=3D -ENODATA) {=0A=
+		dev_warn_ratelimited(sitdev->dev,=0A=
+				     "PLL%c: phase offset not sampled: %d\n",=0A=
+				     'A' + sitdpll->id, rc);=0A=
+		return -ENODATA;=0A=
+	}=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	*phase_offset =3D offset;=0A=
+	return 0;=0A=
+}=0A=
+=0A=
 static const struct dpll_pin_ops sit9531x_dpll_input_pin_ops =3D {=0A=
 	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
 	.frequency_get		=3D sit9531x_dpll_input_pin_frequency_get,=0A=
@@ -564,6 +672,7 @@ static const struct dpll_pin_ops sit9531x_dpll_input_pi=
n_ops =3D {=0A=
 	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
 	.prio_get		=3D sit9531x_dpll_input_pin_prio_get,=0A=
 	.prio_set		=3D sit9531x_dpll_input_pin_prio_set,=0A=
+	.phase_offset_get	=3D sit9531x_dpll_input_pin_phase_offset_get,=0A=
 };=0A=
 =0A=
 /*=0A=
@@ -577,6 +686,7 @@ static const struct dpll_pin_ops sit9531x_dpll_input_pi=
n_norate_ops =3D {=0A=
 	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
 	.prio_get		=3D sit9531x_dpll_input_pin_prio_get,=0A=
 	.prio_set		=3D sit9531x_dpll_input_pin_prio_set,=0A=
+	.phase_offset_get	=3D sit9531x_dpll_input_pin_phase_offset_get,=0A=
 };=0A=
 =0A=
 /*=0A=
@@ -611,6 +721,7 @@ static const struct dpll_pin_ops sit9531x_dpll_input_pi=
n_manual_ops =3D {=0A=
 	.state_on_dpll_set	=3D sit9531x_dpll_manual_pin_state_on_dpll_set,=0A=
 	.prio_set		=3D sit9531x_dpll_manual_pin_prio_set,=0A=
 	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
+	.phase_offset_get	=3D sit9531x_dpll_input_pin_phase_offset_get,=0A=
 };=0A=
 =0A=
 static const struct dpll_pin_ops sit9531x_dpll_input_pin_norate_manual_ops=
 =3D {=0A=
@@ -619,6 +730,7 @@ static const struct dpll_pin_ops sit9531x_dpll_input_pi=
n_norate_manual_ops =3D {=0A=
 	.state_on_dpll_set	=3D sit9531x_dpll_manual_pin_state_on_dpll_set,=0A=
 	.prio_set		=3D sit9531x_dpll_manual_pin_prio_set,=0A=
 	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
+	.phase_offset_get	=3D sit9531x_dpll_input_pin_phase_offset_get,=0A=
 };=0A=
 =0A=
 /*=0A=
diff --git a/drivers/dpll/sit9531x/regs.h b/drivers/dpll/sit9531x/regs.h=0A=
index 8dfe9d4bb129..87cdab132026 100644=0A=
--- a/drivers/dpll/sit9531x/regs.h=0A=
+++ b/drivers/dpll/sit9531x/regs.h=0A=
@@ -222,6 +222,25 @@=0A=
 #define SIT9531X_PLL_REG_DIVN_NUM		0x32  /* 4 bytes (0x32-0x35) */=0A=
 #define SIT9531X_PLL_REG_DIVN_DEN		0x38  /* 4 bytes (0x38-0x3B) */=0A=
 =0A=
+/*=0A=
+ * Signal pathway debug readback: Dig_Sys_ReadCode selects the tap,=0A=
+ * Dig_Sys_WriteCode its modifiers; a read of the debug status data regist=
er=0A=
+ * latches a sample into Dig_Sys_read7..read0.=0A=
+ */=0A=
+#define SIT9531X_PLL_REG_DBG_READ_CODE	0xB3=0A=
+#define SIT9531X_PLL_REG_DBG_WRITE_CODE	0xB4=0A=
+#define SIT9531X_DBG_LOW_FREQ_CLK_BIT	BIT(7)=0A=
+#define SIT9531X_PLL_REG_DBG_DATA_0		0xB5  /* [7:0] */=0A=
+#define SIT9531X_PLL_REG_DBG_DATA_1		0xB6  /* [15:8] */=0A=
+#define SIT9531X_PLL_REG_DBG_DATA_2		0xB7  /* [23:16] */=0A=
+#define SIT9531X_PLL_REG_DBG_DATA_3		0xB8  /* [31:24] */=0A=
+#define SIT9531X_PLL_REG_DBG_DATA_4		0xB9  /* [34:32] + sign */=0A=
+=0A=
+/* Read code of the TDC phase tap, and the sign bit of its sample */=0A=
+#define SIT9531X_DBG_READ_CODE_TDC		69=0A=
+#define SIT9531X_TDC_SIGN_BIT		3=0A=
+#define SIT9531X_TDC_MAG_HI_MASK	GENMASK(2, 0)=0A=
+=0A=
 /* DIVN is carried as fixed point, in steps of 1e-12 of a whole divider */=
=0A=
 #define SIT9531X_DIVN_SCALE		1000000000000ULL=0A=
 =0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
