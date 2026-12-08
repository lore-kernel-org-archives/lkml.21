Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=3.216.221.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744053;
	b=Q3mK5xW0N2Ns/Yrz/t25JrjiQxsJAI2ZJNMr2ng817IcVUzqSiTmiugXpFRDf1gTk6QJ
	 /zNGZRH5Ktme6tReH1tk61xN3Q+n1z4l4oDPdVX1Sk1w/1IrVhOra96So1U66PQs4ReVf
	 tM00LsVxQL93SbcZ2re1x5OjFo93NbJ1LZFawXJ2KYSmNNs5rN+tMXu9rcN3XSq4+u/BN
	 WTe6IAnW22alVn2p0OaO/k/m/m6jhMGOklZkIfbAkFN8ZMTuXsab7V7NWLDAjQCzz8Wba
	 MCdd4aXL9diGkhvwBL0d4BvctWljcuzL77YQ8vLtLlABCWRV7X/beLFEIv9j6uADGYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744053;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 Received:Received:Received:From:To:Subject:Thread-Topic:Thread-Index:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=QgCBBdQnWXra2x50RSQkQCejqquNBOvTJJnZstarwCU=;
	b=aPBUpYDzRf/zDMNY3tX1482G8Hbke5cgf9ZzJumuobn1zpmdjODgZv9pjMRdBplrsgw1
	 IyFWV3Q6BgFZDDSUgTNwqBPyzIVyp7B5D9uwv70futUI1XNo6kQKIEazyGqhbmRWppTJI
	 2OBdO1TnfRqKI5xhrpMIwEZNU7+YMaxqIs/WSV61V5EMxHAFXHPr4Imb4baKAqo6yFgiv
	 LqJ1KSpaUv4QOGFP9/Jc7UsDZRIwxGHHBthJKBbmoOavt2t6zKtgtDXdyhVqricG/xbzg
	 VCvwURojxWz89hypbo7B/GHFHeSDZd8LAz5HBDc72DngirhRwNiWW3xESGnx5OCMrUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=aaxzort2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=3.216.221.67
Received: from iad-out-006.esa.us-east-1.outbound.mail-perimeter.amazon.com (iad-out-006.esa.us-east-1.outbound.mail-perimeter.amazon.com [3.216.221.67])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A7C606A31D;
	Tue,  8 Dec 2026 15:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A7C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=aaxzort2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796744052; x=1828280052;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=QgCBBdQnWXra2x50RSQkQCejqquNBOvTJJnZstarwCU=;
  b=aaxzort2IjKSdqtBWAvK+nhneABWz4KwizwdsC0y7kuoVMWh8yvkjRcy
   lH/7KEjV8e2JjiuhpCpHMh9SvHlCzdW1Zv6bt5D2PSCSMZWcurSSLioTk
   bpDelmNm7xSvar4D7WtG0lBbbXyYVgO0zgg50BKWSE1X1a746etVvwYL0
   2ydoLAd0g2VQ/YUZPUXOtXltHIoCYS3Uu9ULB+cPN22vkC2Cx44d60VGr
   VZQD3U5se7a4kIuOpyQt3IWXTF9iwu+b9ZELh+43CHSSTgtgcghWh/B55
   13jDGcpvWUqIeeTlt8zB0S+QzM3FzE/TfYpxO+QgQmwxhib52QVVdB9N7
   A==;
X-CSE-ConnectionGUID: 3KxariM0SyWIhIbq4Qy7cw==
X-CSE-MsgGUID: ajcZKo09TRmqsCkCcSZ1CA==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="33905822"
Received: from ip-10-4-13-79.ec2.internal (HELO smtpout.naws.us-east-1.prod.farcaster.email.amazon.dev) ([10.4.13.79])
  by internal-iad-out-006.esa.us-east-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:34:08 +0000
Received: from EX19MTAUEA001.ant.amazon.com [52.94.133.131:15329]
 by smtpin.naws.us-east-1.prod.farcaster.email.amazon.dev [10.0.43.174:2525] with esmtp (Farcaster)
 id 1321d7b5-e632-41e6-a645-355d21585401; Tue, 8 Dec 2026 15:34:08 +0000 (UTC)
X-Farcaster-Flow-ID: 1321d7b5-e632-41e6-a645-355d21585401
Received: from EX19EXOUEC002.ant.amazon.com (10.252.135.179) by
 EX19MTAUEA001.ant.amazon.com (10.252.134.203) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 15:34:08 +0000
Received: from EX19EXOUEB001.ant.amazon.com (10.252.135.46) by
 EX19EXOUEC002.ant.amazon.com (10.252.135.179) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 15:34:08 +0000
Received: from BL2PR08CU001.outbound.protection.outlook.com (10.252.135.42) by
 EX19EXOUEB001.ant.amazon.com (10.252.135.46) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Tue, 8 Dec 2026 15:34:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cuxjOmqNbC8nvP7vrH7XuWZTRObk4GseVJU+B0whL46uOj5yL8ahmS6jzgsHAz2I34TmhEzRg/bJbXgPEvZqRCQOxWb0Sgc4unM/PcNeeOjf0lL8H8uUDocujM2bKdGTeEYYPyXBEyzZmPJyF3FwfefGE9GA18mi8yjQQTTHcpb2A58m5CHxxSnOf7wWvLxxvJnjvrov0pyIn4Bjv72AmnZe8ERdHsNyNhSweIgxFlhEeFzkvpTYzPKzvZMY+yvvVxjGzFv9cFLA6R+ckG2rJf0jpoQHsoanO6YOQ0McuaV2Bhdbjzq4vFfSrlHlje9Je1M6o8Hb8Mj/JduNTEmq6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QgCBBdQnWXra2x50RSQkQCejqquNBOvTJJnZstarwCU=;
 b=S4eFBtpuhKWJg8cI/pN4eSrd6gxFBWtlKMfsV1oc42VYw/OoK4pNbP/kaJNKnrkBxWCH1lm/vitvttLVKUVKAyXP2HXgryovkWy6u9QwXhY0q/b9IZd3rtnD8eQlouwIrlYyKbUblhUArsRS4bN8ClmquGCIXQy0XzCCV4qKi9zQBS720GHnD+QkSYwVoYkRF+wUmRwvhy8GUv/pAONzQvvZrkvG2ArfE+FcPiOMg0VuZW+LTgtNn5mDwpxUdD8xlBgwpjsVoTDu2Fla3XoWyVR4D3KUukzd/dL9/FNAqAmkWW4DdcKu7K8I7EFGry0n0enVy7XZcaNDYk8i81WC8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from DS4PR18MB988372.namprd18.prod.outlook.com (2603:10b6:8:34a::21)
 by DM4PR18MB5171.namprd18.prod.outlook.com (2603:10b6:8:53::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 8 Dec
 2026 15:33:59 +0000
Received: from DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316]) by DS4PR18MB988372.namprd18.prod.outlook.com
 ([fe80::baa5:616b:7cd7:e316%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:33:59 +0000
From: "Bshara, Saeed [C]" <saeedb@amazon.com>
To: Herman Semenoff <germanaizek0@gmail.com>, Manish Chopra
	<manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>,
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2 5/6] netxen_nic: only rearm IRQ when
 napi_complete_done() returns true
Thread-Topic: [PATCH v2 5/6] netxen_nic: only rearm IRQ when
 napi_complete_done() returns true
Thread-Index: AQHdhymL5Yv2VTsma0+b6ahDW9dbhw==
Date: Tue, 8 Dec 2026 15:33:59 +0000
Message-ID: <DS4PR18MB988372DA3165E9F7C91A203A23B7562@DS4PR18MB988372.namprd18.prod.outlook.com>
References: <CAMnMt5Zu15ChOVR78Xzhump=TOsjO8bj8vTpcpxVknahzRhDTQ@mail.gmail.com>
In-Reply-To: <CAMnMt5Zu15ChOVR78Xzhump=TOsjO8bj8vTpcpxVknahzRhDTQ@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR18MB988372:EE_|DM4PR18MB5171:EE_
x-ms-office365-filtering-correlation-id: 7316ffa8-009f-4c99-d24e-08df5540ade6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|1800799024|376014|23010399003|366016|6133799003|22082099003|18002099003|921020|10067099003|11063799006|261026140227099003|56012099006|261026121527099003|261009223027099003|261102123227099003|261021123027099003|261021135927099003|38070700021|261028144727099003|261021121427099003|261022105027099003;
x-microsoft-antispam-message-info: ippiTr+0zoIoGhtCn/8bTVRVkROExPxtnNAniZuxpywNhSvfzRBYDc8FmRDEKE0+GGJBiQf7epOJlbaWVVxfqb2TjKuQkAvEFXKDrIshxhzXiCinAJelUYz/4IlGm3u5whzNVoBt8AfjhSw5XzyTxchggdeDbBq/TYagMIwGnI4yFCoyk7dMCiLJde2Iun2dMmSdbIg0Odn1nenGvfY8zQ/nVNjt/olh1nCcpyqrUxPR6iiKQ0plUW9pupX3wEa6T9DMm7rn4bb/65i+ZsFyeWCAmfozZoQ7isq1w+yVbX5lJW4fmUu40eCyqhXAPXUxBoqAP1JMJ2zBehnDROb3Fuu7oXIIbeOZw+RgZY6gIEhrgNNlJuAC8p/zRydSpUJ5Amok9mgKrdgTFr6rnczZgvxnI5CmKyGtnWe8vX1KYj0fjk7V5ku8bnVxcGHZABv0pUJLMPHNdXhVFXR8Oul82uZB4fG5d9KzBGukkGZiaCP72yohMo5+0jty58f8ZjTUYc2D2iZ+SZ/rmmx6RYVyU8yOnBVH/iQUNxTLyxO0BwIrgNOIFxjUY+wRISSIJktfAMFBmUKHLtQS5yD4Iai9IMtL4EicfpBPgNlJ2EU+d/5xt6I229nCXiLh2TGFqHO5euZdRdmgqryPgdHg8uq/K16jBASWzFGDfwgTAaUSybDA/rUHw0Ip5Tpou8ylDIw0qqG+7FBcIc0FHxTRKOWaiD9wwKxl0FzG060DED+GpPJ4qzyRvmVSbI4uFm50NquK
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR18MB988372.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(23010399003)(366016)(6133799003)(22082099003)(18002099003)(921020)(10067099003)(11063799006)(261026140227099003)(56012099006)(261026121527099003)(261009223027099003)(261102123227099003)(261021123027099003)(261021135927099003)(38070700021)(261028144727099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?c01TWUZEWldjUkNoN3RmWDJWdVpBanNqZFEwNzZnTEpFcWFvSnVmZGFPdTd4?=
 =?utf-8?B?QWwvQVBLQ3A3ZDBqS0NkVjdnUXZEOVY1bzhZMElqRUIxejlvcXpKU1RXaG0x?=
 =?utf-8?B?K3FmL2hRTDFlYUVqN1N5R0xIeWlHM0VQbUYyR2plQXhKUENPRmZ2VDd2ZTJk?=
 =?utf-8?B?Z0VReWtud1ZMVlp4SCsrNnVGYVBIRmt6WnRoWExaakNPajc3WDhPMWtxeUl1?=
 =?utf-8?B?VS9XU3pCUFpyejFjOW5qWGQ3dzNUNy82d2pPMTFMVWkxbHBreFppcjlUOC9R?=
 =?utf-8?B?M0ZHbUo3aFIwa3JWaEJmeXRmTWRua3RVYktONlc5TFRtcmk1aWp1RVRWcmFi?=
 =?utf-8?B?Z0M1a3J1c0EwalBmRlQ3eThDbFN4MkwycDJMTWc2NHVLeEdBRDlLeUtHVlVk?=
 =?utf-8?B?SHZDRnZOUG8ycUsrUzc2bU9QU2llOTlPTEpwNzNVOWY2MmdOanFlTTFRSUJi?=
 =?utf-8?B?Q2t6bFd5MjNhSlJXTng1WUh4Ulk1NVkvNmJJVnNoTkJBcC9YSW42dTl6Y3NP?=
 =?utf-8?B?emNIbzMyU2g0YTFQejd3WFppQWxGVjdiTXV1MDhRUHJ5ZktSK3hqemduRzVh?=
 =?utf-8?B?UzIrMmswTXIwcS8yVDdFUFNFZnlCczJTUlVmc3FGbnozSTgwSnlPUHJCOUgr?=
 =?utf-8?B?RmMveDA5U1h2ZE5BakZwYngxbFRGUHRlcXppVmFTUTcxNllzbllyYUlDOEU2?=
 =?utf-8?B?d3QvVW40YWY0UmxWdlpWRTFLb1pnTnF3T3RraGxLeFc1M3ZOQ1l2Tk9oa0px?=
 =?utf-8?B?QUlxaklOTEovOGl6RXNkZHJzZzFpZGNFVkNLbkY2VHJweGFBWS9iYUFvcHlE?=
 =?utf-8?B?M2Y1cXhZa0lpV1h3bmZ6UUpZV1NmbVdnTDluV2VoenFkSGcwUEMxNVpzd2oz?=
 =?utf-8?B?bTlMMWdzYjNLNk8wN0VHTVVYSzVIbnM5RGZiWHZCK0NRZ1dLbEVIdG91YkZy?=
 =?utf-8?B?eitFa05FM1ZLRVZpNzYrRE1sZUZ5Qmo5alNnbERONDJ3UjNhVUlscWN6YTZO?=
 =?utf-8?B?SUZ0dkZPaWdOSEVTTE9oK1NiWjlrdnE4TzNYSG82TGd1MjdHaG02TS9oSHNF?=
 =?utf-8?B?eDJKRldaeWgvS2hIaW1ybVorMUZCYUdmYkxSSjR5aDNqSEFQYmZOYmxEbWNR?=
 =?utf-8?B?NVp1aE9zN25qVytZai9LWjI3V1NXS055Y0JvdDhYL2NFMGphWHc0bFV3Y2RT?=
 =?utf-8?B?NzlSMVN2dTZBd0kzNVVYRGV2YlZKb0NLQjNmU3VzbnAxaVhRa0VaQVNnd0hn?=
 =?utf-8?B?TWJvZjhaYkUyK3FsUkJXZEdDcjdkazRYblIraE4xbHU1S3BjSEIwRXhWZVI1?=
 =?utf-8?B?emZtL0YxLy8xamdYNk1vSDEvSW1TOEtOZ2VMNTl6c1NMcjZ1bHFYNkJpUWc2?=
 =?utf-8?B?dHVHQ244bUJIczVOMXFtUGF2TFlabmV6b05aZUQ2Wm03anZ5TVh6TTJSVnEw?=
 =?utf-8?B?aDZIMnJib1YzUmRVbVZMbUhmRFlPT053TXRBZ1RWdWhiV0JZdWRJSEFNdlBo?=
 =?utf-8?B?SVNCVWgwa1lsT3VSSCttVitUV1U4bmErM0tkNmZNSnRZY1FKRGdXRVJBN2py?=
 =?utf-8?B?ZWZseEliTC9zYk1tVDMxYVlCRXlmbGJSRVBENm16NFg2clJyN1grbTBQeHQ3?=
 =?utf-8?B?dS9MelRReWdMS1JrSXF2SGUyR0FZS1piMHc4SStMNk1MUTFvQTFNMzliYy9v?=
 =?utf-8?B?bjg0K1hGdFBtTk9LdXFsY3YrS3k3SmJXWE5VRU9ZOXJveW95MnZtbG5ySHdU?=
 =?utf-8?B?NDdtMlVTQTYrWDRWc2tSTmpDQU5sVUZCZkNEQnB4WkFpVUNBcjFVYytTOUpn?=
 =?utf-8?B?Q1RtTjFqd0hJTlhIcUYxbHc2TkxwNU1SYnduTkkvN2J6Rlh6aHBkMHpFMUtC?=
 =?utf-8?B?WmJibUV3M2NrMUw5UTYrT25na29rOCtjVi9hUXdtbm5tRjloUVlMOERaRGhC?=
 =?utf-8?B?Y0RCNkp0UFI5RDcxVUpldGZEZGdPUWJYN2FZZnE4TDRaYlRTQlBBY28xMnFt?=
 =?utf-8?B?NXk1WG00OVBEaWVCMjgvc3A2Rk5sc05GdVhUSG91eWx2OGc3d3B3VE5yMnVv?=
 =?utf-8?B?aWROMnA1bm1FMVBDdWtOc3pyejBzaHA5OWhTVE1hV1c1L3BnZERFUjl3bHYx?=
 =?utf-8?B?VHZydTZhUTB1bTVqY3dNSnFRUDhPTk1CNHRmczFucU1kRFhIdkZ6RFF0NjFL?=
 =?utf-8?B?V0RoMDNaYmpOVEljREt4QTgrUktLb2pmZWNZSkY0RVBmdm1WM2E2N2hobUk2?=
 =?utf-8?B?a2pIWTNLNDNBRG9taUhZTEtsaFN6TGZVa25sblNScm9aSFFlY0VJZ21UQkVH?=
 =?utf-8?Q?j5s1ybHR8ttW+nHmbr?=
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
X-Exchange-RoutingPolicyChecked: BvCbbmfFRIBKg4zWo52FYKjE/z9ccEEFWBMtmpbHsr4IqSz7LLXJ6kO3DUVmmP/+CC3cbRXr7n40fRHSlol2PnivER4tALuw1bcSqByqJRK3uRa1B5Z/S+JAtAoV+HOWCoVTHVoCE/AjGYsW7+6h+sJy675yYaarzHJcTIUCwA0hg1hW9ANwfMB1xnVuyOacwlKbzO13rJfQD+88xcDA+LtYFOwy4VLYGDUGi5ajKYCUq3iDIy4PBMpvlaJhmbzAZhR511v9Jb7C/6bbXGYAy31AQ5/wk8IXIfh1TlLiNyoHP8n2Mzi2m9IjDJ0+fK6y8pug32jqYvCMYxgE0CrjqA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR18MB988372.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7316ffa8-009f-4c99-d24e-08df5540ade6
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 15:33:59.3183
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mDmJTs5WK7cyWtv6fI5m0607OnSQvpJHw3ymUs+8qypvW2gc+8y675sKseEDWnpjximrSxgLQP99W0zxVY7Alg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR18MB5171
X-OriginatorOrg: amazon.com

PiBGcm9tIDg2ZTM4MjY1ZGM2NTVmY2I0MGEzYTUyNDE5ZjM4MWJhZTlmMDBhYjIgTW9uIFNlcCAx
NyAwMDowMDowMA0KPiAyMDAxDQo+IEZyb206IEhlcm1hbiBTZW1lbm9mZiA8R2VybWFuQWl6ZWtA
eWFuZGV4LnJ1Pg0KPiBEYXRlOiBNb24sIDcgRGVjIDIwMjYgMTc6MjA6NTQgKzAzMDANCj4gU3Vi
amVjdDogW1BBVENIIHYyIDUvNl0gbmV0eGVuX25pYzogb25seSByZWFybSBJUlEgd2hlbg0KPiBu
YXBpX2NvbXBsZXRlX2RvbmUoKSAgcmV0dXJucyB0cnVlDQo+IA0KPiBDaGVjayB0aGUgcmV0dXJu
IHZhbHVlIG9mIG5hcGlfY29tcGxldGVfZG9uZSgpIGJlZm9yZSByZWFybWluZyBpbnRlcnJ1cHRz
IGluDQo+IG5ldHhlbl9uaWNfcG9sbCgpIHNvIGJ1c3ktcG9sbGluZyBkb2VzIG5vdCB0cmlnZ2Vy
IHNwdXJpb3VzIGV4dHJhIElSUXMuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBIZXJtYW4gU2VtZW5v
ZmYgPEdlcm1hbkFpemVrQHlhbmRleC5ydT4NCj4gLS0tDQo+ICAuLi4vbmV0L2V0aGVybmV0L3Fs
b2dpYy9uZXR4ZW4vbmV0eGVuX25pY19tYWluLmMgICAgfCAxMyArKysrKysrKy0tLS0tDQo+ICAx
IGZpbGUgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQ0KPiANCj4gZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L3Fsb2dpYy9uZXR4ZW4vbmV0eGVuX25pY19t
YWluLmMNCj4gYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9xbG9naWMvbmV0eGVuL25ldHhlbl9uaWNf
bWFpbi5jDQo+IGluZGV4IDAzZTIwYjBkZWZkNC4uMDIxMTk3OTQzMjliIDEwMDY0NA0KPiAtLS0g
YS9kcml2ZXJzL25ldC9ldGhlcm5ldC9xbG9naWMvbmV0eGVuL25ldHhlbl9uaWNfbWFpbi5jDQo+
ICsrKyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L3Fsb2dpYy9uZXR4ZW4vbmV0eGVuX25pY19tYWlu
LmMNCj4gQEAgLTIzNTgsMTEgKzIzNTgsMTQgQEAgc3RhdGljIGludCBuZXR4ZW5fbmljX3BvbGwo
c3RydWN0IG5hcGlfc3RydWN0DQo+ICpuYXBpLCBpbnQgYnVkZ2V0KQ0KPiAgIGlmICghdHhfY29t
cGxldGUpDQo+ICAgd29ya19kb25lID0gYnVkZ2V0Ow0KPiANCj4gLSBpZiAod29ya19kb25lIDwg
YnVkZ2V0KSB7DQo+IC0gbmFwaV9jb21wbGV0ZV9kb25lKCZzZHNfcmluZy0+bmFwaSwgd29ya19k
b25lKTsNCj4gLSBpZiAodGVzdF9iaXQoX19OWF9ERVZfVVAsICZhZGFwdGVyLT5zdGF0ZSkpDQo+
IC0gbmV0eGVuX25pY19lbmFibGVfaW50KHNkc19yaW5nKTsNCj4gLSB9DQo+ICsgLyoNCj4gKyAq
IG5hcGlfY29tcGxldGVfZG9uZSgpIHJldHVybnMgZmFsc2Ugd2hpbGUgYnVzeS1wb2xsIHN0aWxs
IG93bnMNCj4gKyAqIHRoZSBOQVBJLiBSZWFybWluZyB0aGUgY2FyZCBpbiB0aGF0IGNhc2UgcmFp
c2VzIGFuIGV4dHJhIElSUS4NCj4gKyAqLw0KPiArIGlmICh3b3JrX2RvbmUgPCBidWRnZXQgJiYN
Cj4gKyAgICBuYXBpX2NvbXBsZXRlX2RvbmUoJnNkc19yaW5nLT5uYXBpLCB3b3JrX2RvbmUpICYm
DQo+ICsgICAgdGVzdF9iaXQoX19OWF9ERVZfVVAsICZhZGFwdGVyLT5zdGF0ZSkpDQo+ICsgbmV0
eGVuX25pY19lbmFibGVfaW50KHNkc19yaW5nKTsNCj4gDQo+ICAgcmV0dXJuIHdvcmtfZG9uZTsN
Cj4gIH0NClJldmlld2VkLWJ5OiBTYWVlZCBCc2hhcmEgPHNhZWVkYkBhbWF6b24uY29tPg0K
