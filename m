Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413820;
	b=YNyKYYej2tC1e9dYTtXCDoMlO3zKku7cIlbgEXDjLMkYzrEAVX4amFtMjnnZnN9akW4i
	 16jtoMQ0t2VhZshQATOyQN92X706q+59F41hSDjPCn39nWhcgDEsl7BBXCcAv8PGCrRP5
	 QokySQ+Ju3iI20KhAof7sxZGqYw7cJyuHaiWPCMAVxDQPDdVZKT1r68fEDqOE6Gj3B5q7
	 WWBOPjNK67UHDoGOUjU/zBkPkp5/iGc8jYTkr1TOftbbnCDlpOPiYDDxu1JH02d++fTTl
	 y1mO2spM2xB8IuN02mGKgkUx2ANKhHRjPIPtW5LTlPvPRthasnduRAdjHvo6cZmhAVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413820;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=P9gtT/W2inesrQ5iOH9yPC1Xep5anQE8ffWFkgCznEw=;
	b=AJrc7rqPYHzA6GlzvBXT+QMmsnZ5d6mOGaeGcMzSyOGH3rXaXY6pQF08vsdg2FzO43bK
	 9BjXJsDPRDCGJrZen5siuzzdbEBCxu7cmtpBg+ykyfMAANR8QfdHRAi64XS8TaS5tIGaR
	 KR5nGTXz+AbVg9pEPlBN89NfbewHRzteX5c2qm9Y6JfqdBbWb2r0Ac9TSZRNU2BLyH9dV
	 jixPxeuQKZaAgbcajOc62Hs8DuTze9XLCTib0COHyYaue5S3REeelUxqMuevwmwGmYh3y
	 l4k69zpVP7+k2ZArn0Fesa4YEJLU/e17P97WSHtMkh+KcIlgRi1XMFe+JhEJo3ZH3EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airoha.com;
	spf=pass smtp.mailfrom=airoha.com;
	dkim=pass header.d=airoha.com header.i=@airoha.com header.a=rsa-sha256 header.s=dk header.b=jGr9exRs;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=AVhJj7g2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03E4606A32D;
	Wed, 16 Dec 2026 09:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E03E4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=airoha.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airoha.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=airoha.com header.i=@airoha.com header.a=rsa-sha256 header.s=dk header.b=jGr9exRs;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=AVhJj7g2
X-UUID: 38bf85b6f93411f1b9cf3d4034dccee2-20261216
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=airoha.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=P9gtT/W2inesrQ5iOH9yPC1Xep5anQE8ffWFkgCznEw=;
	b=jGr9exRsFIT/tSiSd6Iu9aHOBwpdIgPl5Mcgpv3WkfclukjdqFQi//PK91gZLCPhJLQP19WP90JJQ1o/ANTyXhLCrh1hMtAXAmDXl7oNNzGWWNWkczW39zxcpWb3qN+TlIlhPc2Y0HbfDIjjZpZnrOOAycJh1r8pjfR5iWktsxw=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:403c162f-5cb9-4cb3-85e1-47327e01af84,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:82d365d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 38bf85b6f93411f1b9cf3d4034dccee2-20261216
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw01.mediatek.com
	(envelope-from <weiting.lee@airoha.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 414630542; Wed, 16 Dec 2026 17:36:51 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 17:36:49 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 16 Dec 2026 17:36:49 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vf9loQsCwVJXY2Yp66MrrCNXZWec1hc0FI7jQunk/8XFJtXRMVTh5YWOaWngYKXbZ+ILu9avdCcRP73EloEsns69aKFssWgVx1TTkKdKL0rO3TmxkAhbaBHNnQz6JCJdYSXToQR1ytlyUbGauP/AEXgy7Y0eHmdo3NhipCQ27qfaEshHObY9oT9+VQPplERVv5dSiqu2IeaRvnbd4CJdz09r/cOHrOb1fBdHjFbauNhYDQcxJckdMIvYLBbnHP7X8C38QgRnDVRl658u/v95i672m0pfoBlTHQU1gX/rWXagSHizaA/wlAEpmIWqFAP2rywOC/nS+i1tSES+dPC2lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P9gtT/W2inesrQ5iOH9yPC1Xep5anQE8ffWFkgCznEw=;
 b=lVj1cyclqhSsH0HXj3AD5Vzy+O+5Q4cYp1yXFMkl9y/rsl/ap0jQn0G0nAkr0UNJSsFM2MdlMK6ARktJwXpiY/6yCQ/XRmCujtKto3gwqX4ijtoaMk7ih1KYjsoaN4cQYKZvIaTajDdUehOO1oEuCXA8FiNUdX6FrMdsAtUY55US8qs8sTHUYudFpsBNFNtVM198LbTy7/IOkptGrKHoYPoip14qIgovk0RCNJt/9xuoRYUvIVrR9UCCUUBquJhLadnaQS/8kwaOTdo9I3tdniK5CKhqzr6SYaP5VaINMW2v1vXWmYgCTwDECk7gtMlrxkhgftoQ483AnoEwNPdrrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=airoha.com; dmarc=pass action=none header.from=airoha.com;
 dkim=pass header.d=airoha.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P9gtT/W2inesrQ5iOH9yPC1Xep5anQE8ffWFkgCznEw=;
 b=AVhJj7g2J0JmAfHLRm0kSDaCx/gzdyTdFqbq9LMv3Ucz543KUH3LivdHNJaEVel8Z10m+zc/iFEx9lL/LWX+MhA+1tvCiEUW/XknfGhn7Xc/HmL5L50gG62J432eQH5yyTzDceZHG4OorcS9AQ+SjhrnXmqjeAXhTX6UnbItcRg=
Received: from SEZPR03MB7899.apcprd03.prod.outlook.com (2603:1096:101:185::14)
 by SI2PR03MB6710.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 09:36:46 +0000
Received: from SEZPR03MB7899.apcprd03.prod.outlook.com
 ([fe80::504:b6df:9e2:87e]) by SEZPR03MB7899.apcprd03.prod.outlook.com
 ([fe80::504:b6df:9e2:87e%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 09:36:46 +0000
From: =?big5?B?V2VpVGluZyBMZWUgKKf1q8K+Xik=?= <weiting.lee@airoha.com>
To: Andrew Lunn <andrew@lunn.ch>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "hkallweit1@gmail.com" <hkallweit1@gmail.com>,
	"linux@armlinux.org.uk" <linux@armlinux.org.uk>, "davem@davemloft.net"
	<davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "bjorn@mork.no" <bjorn@mork.no>,
	"ericwouds@gmail.com" <ericwouds@gmail.com>, "frank-w@public-files.de"
	<frank-w@public-files.de>, =?big5?B?Sm9zZXBoIExpbiAoqky9q7fXKQ==?=
	<Joseph.Lin@airoha.com>, =?big5?B?V2Vuc2hpbiBDaHVuZyAowemw3axQKQ==?=
	<wenshin.chung@airoha.com>, =?big5?B?THVjaWVuIEpoZW5nICi+R7K7tnYp?=
	<lucien.jheng@airoha.com>, =?big5?B?QWxiZXJ0LUFMIExlZSAop/WuYae7KQ==?=
	<albert-al.lee@airoha.com>
Subject: Re: [PATCH net-next 2/2] net: phy: air_en8811h: add surge protection
 5R option for AN8811HB
Thread-Topic: [PATCH net-next 2/2] net: phy: air_en8811h: add surge protection
 5R option for AN8811HB
Thread-Index: AQHdi268Qth6cFbbMkyfpjtEgxWUPbddG8uAgAJJUfA=
Date: Wed, 16 Dec 2026 09:36:46 +0000
Message-ID: <SEZPR03MB789931CB174209F0A7CAF429845E2@SEZPR03MB7899.apcprd03.prod.outlook.com>
References: <20261214015912.4000720-1-weiting.lee@airoha.com>
 <20261214015912.4000720-3-weiting.lee@airoha.com>
 <c8091de7-5e90-47f2-b5d5-a073d878ac08@lunn.ch>
In-Reply-To: <c8091de7-5e90-47f2-b5d5-a073d878ac08@lunn.ch>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-traffictypediagnostic: SEZPR03MB7899:EE_|SI2PR03MB6710:EE_
x-ms-publictraffictype: Email
client-request-id: e5937b1a-7753-4432-b9bc-90fcaa6d4218
request-id: 206e222c-9d43-498c-d9e6-08df5b581a11
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|261028144727099003|261022115727099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: Vm9AqYGtoeSz6R1pms+J3GXRXpNlhJaf0pVHn2pIxmdWuYieHE5062AB04tsIJC4FxiYlGnwGNIysd+QqOufEjx8rdkj1NvVSiwSmQ+tgQdpns9AoMRUZb/PCZezYN6LrGDsEol6XXYgn9D0I6qgExTLxEhINlcVFLkk1sBYi86nOsCmb43RmcwdgVKieHbK81msiFsQpYx3acpj06/yW5QPVYzq832dS7ErG0Ijj9PazHTjIawdpbpTTm138xcZ1/RpG4zmYbPQSg/CkHjI3Tz4NaOccP/5Rcz1lN+wtTDwmr6ZIoIkCnvkiuOpLZFhligQ7jkPHB14h6k2cTD69xvTo62G4lCkHHAc7ik/zywGJ1R11QKAm4Mswr5Hyu0Q0ZoYFpizY0M0Ev6EBARK3wzZcoq57FbwaAqSMhPwRUfyHPFFNVodceo6R+CYLlOZ0U2Jrp5yituqFaB6yMmLnA/eJy2vMXt4Bskj1OeIyE5u77DRqGFvkoVr5qRv06GnX6Asa8OQhUfl0RFtV5QhowPGv1X2cMIhc4c4Gc61hBV5bV9WQsIq7pXY+9ykRa9sua9Ic9jYwhpQOfQHSG7SgAFS1yncPDLNmQt2SGdQKC90nrWGsIWFSNK7h1fosN8gLdppcWaKIZxify0F6tZIEyvgMMh1OQEY4rBLhXWVcSQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022115727099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?big5?B?TzJCTnlxV21Rbk1UZ0tLcHhPbmNKSFB2aFBtcjJCRFBqM3pRaGNrNVFicVBnaHdt?=
 =?big5?B?SDcycGNMT2hERFpYUUtHbzQwSG9KOU1jTlZ3eCs5TWJIcnJJYm1uY0cvNDJmbGI0?=
 =?big5?B?ZzB6WEJLNk1HbEg3bXV1UW1nQlBqSlZjRGxrWmhMTm1TdUF4VGZaMVdqK0lNaysz?=
 =?big5?B?ZUl4NFZsQkYyWFo0RUpBVktlQmZmNmxyMjVCaFFHdmg2ZDBJQzZPSStTK1BvQis3?=
 =?big5?B?TndPWlBkeCt5VjZFekNoKzVhcDRsTVUwbTlzS2hvbTJRQkorK0ZjN20wN1l3dGRD?=
 =?big5?B?TmJQQ0V2a1Y0RnFqMWhOYkVUTEYzTzV3L2xVeFJqbXE1eTdNVWdZd3FCL1QzWWRx?=
 =?big5?B?OWZCRmdpL1BzQ09VbkV5RzJtV2F5RjFXd2tQdFZtbkJLRU1lYjJ3TFQ4Zkw0eExI?=
 =?big5?B?dGJ4dk1HbzBPZjY4ZDdYeXZiSXN0RG1DVHNIWHVwYkxmUjF1SGhOcS96bU5hQWZS?=
 =?big5?B?bmd0NHB1SEdvS3FyenpZWUNpTVBCUTVHeHdZeFVGRmRFTXZDL2dqSkpEMDNNK2hm?=
 =?big5?B?YWR3eCtKanY1TEVMbmJYaEFJYTFvT210MDZPNmlNTlVtNjFvTFAxUzRoVW9uVDVQ?=
 =?big5?B?M1NhUmM1M3VEdEtQQkJIbHZDTDkzRXY3dllGd2FWeUcxbW84T1FTdldHOW5UWFJk?=
 =?big5?B?TnVWb0E0UkNNbDBtcWFnODlzSVIrOS82UHcybmtMTUlSWnBJYTc1VXNJamFKd3Q0?=
 =?big5?B?WEdneDFMeitMNkpjb1FDeTRqQUxmSERqdG9XOXVZbHM3OXFaZDl1ZUpOczYyNzRL?=
 =?big5?B?eENMZS9MU2drLzJFakZpTDJqTzFneGpaWGZnL05CTHhEMVdiWHNNSjByQkpaTEd3?=
 =?big5?B?TGxubWorOEd0eEhvbHBtVmZvL2VuSTFqd1dZVU1RaEdVd0FsYS90ZlZxajgvRFJK?=
 =?big5?B?RUZURlpoWkJOSXVsSjdISTlJUzB1LzN1dWdkUFFzTm5Id20vQmU3SURHeDlsTlR1?=
 =?big5?B?ZW9QTmV4OTFYK0JIQS9mRy93U3MxNUwvTE00NG51R3hnQ3F4NEN0b1lvWUpaM0ZV?=
 =?big5?B?ZjFCWkE4b2RRWmVxdm1lRDN2bEE2Z2xOQ3AwTjFjL3gxaDFZRkZ1SXBmeGlLK1ly?=
 =?big5?B?Yy8yOVhOTk1HZ1VTME9WNXRra0pZcnd1aU5JN0NWLzJ4Q25rdnZKa0JCMlhwSmdS?=
 =?big5?B?SUdITlBKRU1rQnQ0VTBFVS9LbElRU2wzRGhBL0RIaWJXYlg5bjMvZ0JrWjVneDlK?=
 =?big5?B?MnVrS0hNTWdac3JNdFNZRUlhVnRZOWFJZTQ4N1NRZ3ZMdm9tWEIrU3BRY3RhOUZ0?=
 =?big5?B?NjhwNmszSEZPV2JmVFEvb1RYcS8vUCtLcGhFdVBOUytBR1AwK0E3a1QwUEZNZ1My?=
 =?big5?B?ZlZjZzRpSWhoaE1jckJCVVRobHBENnZWSFVLbE1JeGZSSTVudndSWW1tT1RRa0hD?=
 =?big5?B?UDFRcjdXaXVsc2xMWlJ6VzhLZGYwWCt0MFU1YzBaRzVXUE9xcGlzVlNPeGMzSmRG?=
 =?big5?B?dkp6Y3JqcFIwdVlIMVJEWEdtRUpLN0RHVGlLTlVqYTFRU1NHSUJibWdaMnI3ZDRi?=
 =?big5?B?L1lnbGMvTEhZN1NNYnJBbFJmZS9KVXhnTTZKWEdEaURzMHlDRW51N0UrUXZiYXdk?=
 =?big5?B?VGFxM2xDTWZuZWQxZFgrd2l0bmw3ZUNaR05EbGgrSXkvSmc4TFltS3R1djl3cUdP?=
 =?big5?B?UTlFdzJZOGcvbjRMNUE0dkNBSkV1d3d4OE9jUHBHSzQyK3B3cytVaEQ3Tm5iVFRq?=
 =?big5?B?SlB3cnNCbkhodEdCcGFVL0VoR1VKdnNVVFQ5bXF0OFFjd0tkVjY2alVkaUdtVzBM?=
 =?big5?B?em9PbWpaYkxOelEzK0hiWWFCSThvZFNQSTJqWnA4alV6WkpDSk14WVVRS3ROZkdB?=
 =?big5?B?dXBCK2JpOTFxRzczc0VNVVVTanQ4YXFZZExkdHY1Mnk4SC9YN0RyL2tGT01ZQWF0?=
 =?big5?B?UVpaWS9TWlBQSkluQWw0Q1B2SHMvSlUvbFdxcDAvT1R1Nk9mSDhtMUd2TUpvK1B2?=
 =?big5?B?bVpkZmJUeGJzQldyMHJIRGR6dnRiTEx0WGtrcjRPVXBiOTJpam1WQTRNck9PMW5L?=
 =?big5?B?dktMWk1tT1luNjd2NVdnd1lQNkRKMjBNSzJwcCtxSDl1Q3hTdUJBak9FTnRpZEhN?=
 =?big5?B?ZWV5WEFmYmVTcitOajkwRVpWbExFSm1YWWt3UTM3ZmRMemNIZHl4aE9RZkJ1UE1X?=
 =?big5?B?RkZrbVh2V010QUdPYyt2T1RhNG9WTWpaMEh5LzFYZ1o2MzdERFhraWpBYnAwekxY?=
 =?big5?B?YWJRMDBBRDNTQ3VKTGdOcjhoVithZz09?=
Content-Type: text/plain; charset="big5"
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
X-Exchange-RoutingPolicyChecked: Bh7U/3778rHeRiqKoHkIoVybJeDBxxHwGCmgcz7GPIKBRkRSKYo7DcXKBAuPWLGyCNuCGcF1eEuSEkA97pZ61kFIKwAAbiEUg/8aPUOYrT/wWDeTBCgtWrskeo6ZPDx3RhDMcAve5lDSfCEQtxSBcdQ0JvoKQyDMs0NlaQpXhcsLkGrS9Ky1Nv8SbJBStr4wq9BPmzSLpHjzczftcoz7OpaJ7ztMhg5WA2sFKR6+UnZELVxIWzUURhWQFwE6YOWN6y/glHb6zSwBtTBChf4+4d8FbZBb5yZb/94ZzttTLLUzTIOFz02p4zK1eeEUst6P7+rbgn59Va7ggfNUX8vWsg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR03MB7899.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 206e222c-9d43-498c-d9e6-08df5b581a11
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 09:36:46.2379
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YE+L04wPjRY/6oYG8Ipt7e1N8apMKenr9OPhxwkPQ6VLN4qTh6hK/Z7k0IT04xKZSUZP9cMDQOkh6R6FyRaijQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PR03MB6710

T24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgMDY6MjAgKzA4MDAsIEFuZHJldyBMdW5uIHdyb3RlOgo+
ID4gQWRkIGFuIG9wdGlvbmFsICJhaXJvaGEsc3VyZ2UtNXIiIHByb3BlcnR5IHRvIGVuYWJsZSB0
aGUgNVIgc3VyZ2UKPiA+IHByb3RlY3Rpb24gbW9kZSBvZiB0aGUgQU44ODExSEIsIHdoaWNoIGhl
bHBzIHByb3RlY3QgdGhlIFBIWSBhZ2FpbnN0Cj4gPiB2b2x0YWdlIHN1cmdlcy4gVGhlIGRlZmF1
bHQgYmVoYXZpb3VyIGlzIHVuY2hhbmdlZC4KPgo+IFNvIHRoZSBkZWZhdWx0IGJlaGF2aW91ciBp
cyB0byBsZXQgdGhlIG1hZ2ljIHNtb2tlIGVzY2FwZT8gV2h5IG5vdAo+IGp1c3QgYWx3YXlzIGVu
YWJsZSBpdCB0byBwcm90ZWN0IHRoZSBtYWdpYyBzbW9rZT8KPgo+ICAgICAgQW5kcmV3CgpJdCBo
YXMgYSB0cmFkZS1vZmYgaW4gbGluayBwZXJmb3JtYW5jZSwgc28gaXQgaXMgZGlzYWJsZWQgYnkg
ZGVmYXVsdAphbmQgb25seSBtZWFudCBmb3IgYm9hcmRzIHRoYXQgbmVlZCB0aGUgZXh0cmEgcHJv
dGVjdGlvbi4KClRoYW5rcywKV2VpdGluZw==
