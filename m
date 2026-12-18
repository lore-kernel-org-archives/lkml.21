Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634782;
	b=rCjLTlBZtrmQZsqxBK6qyvStrunohJ2dicm7vDtwE6ja037eSX/AJ5NQ1rnpaS2E3ruF
	 UUCpQ5uVwQL857MIeXllYRiLnzTsQiBL7aBvRGslSbJI4A3XHPjapXc9XBjNuNJ6tdhiV
	 +lCCRMHtgvctzuvbst/6zr/Q570WczR9M2GZl8aVkSO1GEJQ96+uZtvwrgJojU50Qk5DY
	 WgeQPGtwB3Hz8dynnm7Y9Fp5PzP6x76g4JKMEXmYCbE48wHoishNVO0XpXzDFmQ2RGq6n
	 MrARfZIf5w51IvYJaw0G2Fxff7v4aadf2zXdoExnfWG+UIwJfIQJUNpb6QeFx9sP+zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634782;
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
	bh=vUwx/pFdnLeZH4liVcZKA881Vb6dUYAofE8YrUaKHiY=;
	b=Z/O8qAMFq6rN9MjoMLBaq4aNZliAidZSGnS4YlLb9wiEuC9tzUyRwvHQlD7Zz2JTrg1Y
	 e92f8kbST3otra7nTvlJsZ3LpJDiieKWgQaK7CpCx03s7WEbM0o6fRgqJUmv6lfR92HCw
	 HfcCj4RjsdWBDR4jlr7W7Msiu7xyhdaFLMfrqRHTJnzYY6OyhTej67uSaNoDBoz6kDo02
	 lyCA7dhee+HVFaJ8JfXga65iLlG8+dQLBo0pV1a7b4MNU5eUBkT5t+pWisilBrkCgmx6x
	 X7y6H0IJNVs+Xsa3orZvimRwpNKJXiknwD15ocKlY0qL0ig3OkZ24pOL+8zlHFjMJmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=knpyodMg;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=WbxYfVyd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE29606A698;
	Fri, 18 Dec 2026 22:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE29606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=knpyodMg;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=WbxYfVyd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=vUwx/pFdnLeZH4liVcZKA881Vb6dUYAofE8YrUaKHiY=;
 b=knpyodMg8JCxZG+Oe1+lI9X5qUGNeXr1mXF50zbBz/kg+LJvdWZ0o/G6C5sESUvgquWzEndt7zRv+mLdW6QDvsfLHoH0ri5xpoWGfXo7j6nWxvAqH+F+xbfqMpEz8VsEMBslkGu67LAW6ga8gYw28xSM7k1OFQvdIjqzZ7eRTqrJlKvHyadMXr9x+6RxaagytGhXzqmMvieaIkS/K71fzq86BQj35CDgyNNsZDTqXorvudn0FTQugmsAcCZhY0cWbkfFQC4wiG4StJ12jMcQjlZcGZCqab8KE7I83Z6uRmChqQK4TGqzlnTCFyLv+qrZqLOrn4LAxDKoicFkjAVWGw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11021113.outbound.protection.outlook.com [40.93.194.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 9C715B0006A;
	Fri, 18 Dec 2026 22:59:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ESEQhrCNCqWwYD28AhGJj9tzr6F9i0AK9pu5qEKjc2r2vCKDU6dKoRRO/nlRFZ+jammmuzpmA77h3VQ2A0iC6o22DqLB36tXfwiOHKt09GAQBA3rtig75O8VgXEt7bUKjsGA3MbGwN4WsDW8NKggJjD8jCE67zxttO420Kkl9GMGOXBk8b7lN9JDcgvGEpl/sU6Ay60Mp3DW7MXAzLpRLZNBGb5Jzd4jtveg7MX9OahuxKJ3l+zSdsqtyPkzjFOcUevIN9DQHtJNCQY0UlubNUTuQuf3Gqy0RlK2CUjnOsp/enXOMcr+ih0TTO/DwryPBEGX5hnZtXdYZd5WcwmmAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vUwx/pFdnLeZH4liVcZKA881Vb6dUYAofE8YrUaKHiY=;
 b=wsCgp196EzJpbpSuRLhXCYVCwTRrKUox56P4edU5/tBWyJvI4B0yv2XeYdCg1HRPwndGdfiUsuc37C6kj0Gux4vl86YApt44QVTVjs+i/DYhYQnsYIkr0QFCTLEo/qQbWZMSPyKR0EsJnBr5pijjSmPTlT4mU7EFifsMNN9ltOJXGnT4yZZ2DJI72MHQtbmdX+OarlwohP6eYPvdTih94jI44vkDnm+vHAi/Ju0NQFaPd8e7IeKqXXxUBwallp55wDC1ignvITpdl4YkLpVuZSGfE46c7NlKzwevUTM0Jma9eruI76llNY0xBW3Uz4cT2Gjrz2n+vIK4S2tz6HOhbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vUwx/pFdnLeZH4liVcZKA881Vb6dUYAofE8YrUaKHiY=;
 b=WbxYfVydTeP6Vdap6da6x7fYNHW/UYwmR4EYVph9CrqH7fSQLIraqvZ64RDHXiwDOoPFRNknEWYqXTeBb2z+ewn6DX149yX21OhKmGN68uaL6gYq0juCcLBeDCp2zHs66znrJsK5Zemx44JWd/hC4toemtjznNkqddh9PR/RCM8RBEfYiOmzOTYgVJERPTyZwymgnjeVHRkSY1m8KnBCwS4ELe5M+6SdKf7molJ3GzU3GINW3e+tPaPQ7gs1eQUM41AXeBg1k3rT/e0Ss7WRVIdpx1bN21V4XVwMCXIF1CtjYNeS2guVFAMQdBHhTyUpf1u6j9YAjIb/7zgET2W1xg==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB6205.namprd20.prod.outlook.com
 (2603:10b6:510:295::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:59:30 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:59:30 +0000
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
Subject: [PATCH net-next v19 07/13] dpll: sit9531x: implement input pin state
 on a DPLL
Thread-Topic: [PATCH net-next v19 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Index: AQHdj0NwriOJrQNZBkqlDS4uGa3K3Q==
Date: Fri, 18 Dec 2026 22:59:30 +0000
Message-ID: <20261218225925.63198-8-arouhi@sitime.com>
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
x-ms-office365-filtering-correlation-id: 25bbca72-49e0-4c16-7513-08df5d5a92ee
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|10070799003|23010399003|366016|1800799024|376014|22082099003|38070700021|18002099003|261028144727099003|261026140227099003|10067099003|261021121427099003|261026121527099003|261021133027099003|261021123027099003|261022075727099003|261021135927099003|261022115727099003|261102123227099003|261022105027099003|261026135527099003|261021130227099003|261022113327099003|261009223027099003|261026130827099003|6133799003|56012099006|5023799004|3023799007;
x-microsoft-antispam-message-info:
 ZFXJap305omb5Ud/m/VdRElvmkNEEDO5YpSbBI5QpA35Y2znSZLGm5V6/DVPxV3yIAt/vzK5mMk5Pdi5PBWPGDUayYPir006CAJLsSk2as5JjVr7M5hvU6AIcl+oIadUcoLlxhc9zFhZW0mVEHJXxI22Z7rVaS9g2n9QsGWvglLrkbkxFNj8qb6auQV9iD9HB1p+rFSs4DXZL6AGvJRPLUJyMdMwkHabD0ZNZNfbsXk3yZYMCKF/3RTQLfb91pBT505OKFqj85o7uvJXVGUWWeQ50SACQNb8FYCA312x1yJJtbW+FiosqaOl1qFWph0DKcnbqF0DcPRUzvPbDvDJmO1pp6eu32GQz/Y30gzhe361WEloFm/NtdL0whIEu/+vzDfrlyaSi3CdgSXb5rZKoSEj3/A6j9uR+yHDHrCQhcO2W2S69yIRjBr5DfU3FGgAmY1fn/XXkEZaqBAr1817FfRN0DIDlu8k9Af6yiaMJl6A92j5HxwBHXF801RdHn1SQl/lyb6rv5FC8gBuCRYcugbrm+2hhYr2WUDWkOKzEoGc7s+gmMgeIa2WGxhTiyBrGziEZIIA3FmTbt2zD8zrspJZzEEf+au2Vf9WBEykHiIXXRC05PNcjsHjHdZVkf5Sua3zPWZbOsUds/4/QTE31MBjDntyprK3dsl40c7CcG7cSqNaBV4VrlEZTTf1oi05297U4uX31I2Oi3FGQl6hqXMieyMvtBrROgOUqWRpfmE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(10070799003)(23010399003)(366016)(1800799024)(376014)(22082099003)(38070700021)(18002099003)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261026121527099003)(261021133027099003)(261021123027099003)(261022075727099003)(261021135927099003)(261022115727099003)(261102123227099003)(261022105027099003)(261026135527099003)(261021130227099003)(261022113327099003)(261009223027099003)(261026130827099003)(6133799003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?UrFejTS/tmg062bLssT9+C2A2ks8QnwBQwGZT5ob/kFoEXtf0t5RfF8ywB?=
 =?iso-8859-1?Q?Er3NyHTVfY4VYI4KCpxVmvXww9m/b4H6a87jodk1klyk/nrQ8rre8TTNr0?=
 =?iso-8859-1?Q?Rrfm7FmDQsazhaVj4WWItXgutV0fOyz1cAkWWGyHVcqA3zmwOjDtroEHOr?=
 =?iso-8859-1?Q?3H2+Z4HWbctV/e1MgIde3LwEmQWJupWIAqnA7kBowe0YPg/m7/ogCK3S2p?=
 =?iso-8859-1?Q?gOKTLd3po/JJu1P2YMwd57+DZyRCYGs7pVYyEfWlGRbt2usY+PgANWwq46?=
 =?iso-8859-1?Q?KFIXOMQBjZxp7oi693O4VTAw0ijfiXsr+8kEa37MWn9Il3YO55UtTXhBIP?=
 =?iso-8859-1?Q?nLen4IA6flqcQevdAxuaHOG2FhJp0+Lzjs+xLHA1lgk9OOtsibsG1X6J8R?=
 =?iso-8859-1?Q?Fea0cAsNxzAMIkIbpwQp0s+dyXeJnAh88SeIt2wksMMxAARBfrY55U7fQ0?=
 =?iso-8859-1?Q?9H7P+8J6uF0uui7TtMNBlocFgYmSjw5rFlNxGjeiNQjsDhii8NzjeZHp4w?=
 =?iso-8859-1?Q?tu6T1tHYhCfktf/jK22WCFgmDSMhH83ewG2sCg2dWFPKaeYqvSeN93umWr?=
 =?iso-8859-1?Q?POwV9cXFkv577tDAr+BNAwybWjaeaNQ86nVxUYde8kRAfnIJ9wHjYWT+f0?=
 =?iso-8859-1?Q?INH2mKNRSdkhk8FLkr4g/HBX+3LivXkB4SQjQje/4CUSTqRUaPuesPGMdk?=
 =?iso-8859-1?Q?QwBI6tKsiWJrn9yn331yFFqoLh7JXwVTonJBVAfcE8g+CPjGK9CBFUJpdA?=
 =?iso-8859-1?Q?Padx8qJeqWpS6MNbcvT949/uHics3Fj1TYWcIQk4ePisa2sVUQTGlWLvZW?=
 =?iso-8859-1?Q?618vALgjPz4dN82/wvu9pU/fbgv8jQl86OePAt8mT/iVckSVuTmURj2L2f?=
 =?iso-8859-1?Q?TJDrMJ0MBGlQYH4/yk2g7sKnN98TNtajdxn6s4NPFZq3BXiUJ//TIa+mZM?=
 =?iso-8859-1?Q?qHoFPVDiUdvaXRs7aHTycDwCmACZ495A5+/Vpzgk93jVxJLAMOFqgU2Trd?=
 =?iso-8859-1?Q?oXQ6gWkUywfbK0ziFNUNUXeugMjhJuvf1TXmXsonvc/Wk3liZt8rKwpHKW?=
 =?iso-8859-1?Q?4uSKPltGS0rs/FURPVkHlyD7UZweWS8rJsORkxd01l1ZL4PDLgnFopbSn7?=
 =?iso-8859-1?Q?KddU90YCV01R1rUMAjJBXmKGfkrXiQlVEwUlLrzyHMNRRccWjjvMQF7qNH?=
 =?iso-8859-1?Q?G1aGWzGXNYEXnlEdqraxMqsImtOyUBn8ytdjVXznMnhBstJ3XjNGxgIroa?=
 =?iso-8859-1?Q?MCg4QsQVYYzZo2i/ZGialvS74+81Nc4fdkoazGr+w6qVVjLe03QixIUTXm?=
 =?iso-8859-1?Q?Dou1E4iRUBoS3yfm4hkQka0xVYEFq+ah9sOeW3f5gC4teWm6uHN730fbQ6?=
 =?iso-8859-1?Q?bptg7nTswOxoyOfC72f7gHjWuZjCp0mvwpQR8npoTFRyMAAe9PbrwG1OfC?=
 =?iso-8859-1?Q?eWMTZGh71DzMiT/KonPG4MnH31KhotCtw1vXvECp3Y5mRI4a6bnbmPxnIh?=
 =?iso-8859-1?Q?rkPHyW2We68kMDWN8RHcXvscetu1xrW9qfCBMUBkz0iQubUQyqsgslyrk2?=
 =?iso-8859-1?Q?jz+gcgYRJ5eiVXtuuW1wAHMyWeiYxUZAU6zQs7XfkK9hsSpb6YLCIkoVOM?=
 =?iso-8859-1?Q?HgwI1Pg0qncsgsL6XRSnOejckb5M+iE4gyEde+t2IglCMMjJp4BpXVQVDn?=
 =?iso-8859-1?Q?mprD2OIMoA/3KDf7OfuPgp6MQlHGDmXd5P/u/F6ll3z3CJti4ekxnRx15w?=
 =?iso-8859-1?Q?5uFQWa2RF/l6Zp6DXcXYLz1PepnWiUrOsABgV06kes5Mmx2fdkNnQGSNOg?=
 =?iso-8859-1?Q?RLd0h/kytw=3D=3D?=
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
	I8qaABjx33ivO4sNuCCQ1pEQBgyvM5Fkj/mTKZ6/YHlf5wdrTQ79Np9dXlNmTstD11Q2iuSeWQQyaU4/ypCSRB9Bc8VlwF+YU6eU4rfvCm+rAkA1GeI75XVdArd3EU0MVxDAR9aMxUwTp9ItdsrOAU0u05Bs0xE7WrPcxU6O5Afw190mhB/3dVUtOknQ5o+qlr3ZJjngmooLBP/VLMsQ8qakK51WC2lt27BlCLAYQ6rYPgnrb/us+IH5hN+ldKv4c2+gy330mzCWBg7z5+A0ZKnbKbcEUcHfbmGAwx2O5lp7TT+Ndg+eIwMiODR3HgmeAGW9Zb6gvEZLMrTIqeCLvg==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 25bbca72-49e0-4c16-7513-08df5d5a92ee
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:59:30.2927
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: I3ENTmeipHCAgVAPIjFaIT90Ef0bBePuPiCOaMe+Xnfk0Wd21rRSLg35HXVYra9fdnW9UspvuQl72Gp20XAXNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB6205
X-MDID: 1797634773-vZzleqloNHLk
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797634773;vZzleqloNHLk;<arouhi@sitime.com>;d2b7ade458c5b96b5086c61304240c87
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
=0A=
Set whether an input takes part in a PLL's reference selection:=0A=
SELECTABLE when listed, DISCONNECTED when absent; a set adds or removes=0A=
it, CONNECTED is refused. On manual input select the tracked or last=0A=
tracked input, else the register's choice, is CONNECTED; requests are=0A=
refused.=0A=
=0A=
A table write forces holdover, writes the slots and active selection,=0A=
latches and releases; an emptied table keeps holdover, reported unlocked=0A=
without valid holdover memory.=0A=
=0A=
A receiver, shared by PLLs and both lanes, is off while no PLL may=0A=
select its input and on again once one may, with the profile's setting.=0A=
=0A=
A PLL in holdover takes a returning source only after a new latch; the=0A=
poll latches while a listed source has signal: after probe, resume or a=0A=
lost lock, then after 10 s frozen, doubling to 640 s and repeating,=0A=
unless the profile forces holdover.=0A=
=0A=
Input pins report operstate from the clock monitors; the XO is the OCXO=0A=
source. The poll reads each PLL's routed reference via its debug window=0A=
and backs off up to 4 s while unanswered. Removal retries pending writes=0A=
and leaves the part as requests set it; probe flags unused pin nodes;=0A=
debugfs skips the debug status register.=0A=
=0A=
Signed-off-by: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
Co-developed-by: Ali Rouhi <arouhi@sitime.com>=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
---=0A=
 drivers/dpll/sit9531x/core.c | 1401 +++++++++++++++++++++++++++++++---=0A=
 drivers/dpll/sit9531x/core.h |  138 +++-=0A=
 drivers/dpll/sit9531x/dpll.c |  332 +++++++-=0A=
 drivers/dpll/sit9531x/dpll.h |    2 +=0A=
 drivers/dpll/sit9531x/prop.c |   21 +-=0A=
 drivers/dpll/sit9531x/regs.h |   59 +-=0A=
 6 files changed, 1839 insertions(+), 114 deletions(-)=0A=
=0A=
diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c=0A=
index 2ff5a927788a..bbe27afffd62 100644=0A=
--- a/drivers/dpll/sit9531x/core.c=0A=
+++ b/drivers/dpll/sit9531x/core.c=0A=
@@ -58,10 +58,26 @@ static const struct sit9531x_chip_info sit9531x_chip_id=
s[] =3D {=0A=
 		      clkout_map_95316),=0A=
 };=0A=
 =0A=
+/*=0A=
+ * Each read of the debug status data register advances the status bus lat=
ch;=0A=
+ * marking it precious stops a debugfs dump from reading it. The regmap wi=
ndow=0A=
+ * does not tell the page, so offset 0xD0 is skipped on every page.=0A=
+ */=0A=
+static bool sit9531x_precious_reg(struct device *dev __maybe_unused,=0A=
+				  unsigned int reg)=0A=
+{=0A=
+	return reg =3D=3D SIT9531X_PLL_REG_DBG_STATUS_DATA;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * One 256-register page is visible at a time, selected by offset 0xFF on =
every=0A=
+ * page. The map covers that window, uncached; the accessors select the pa=
ge.=0A=
+ */=0A=
 static const struct regmap_config sit9531x_regmap_config =3D {=0A=
 	.reg_bits	=3D 8,=0A=
 	.val_bits	=3D 8,=0A=
 	.max_register	=3D SIT9531X_PAGE_SEL,=0A=
+	.precious_reg	=3D sit9531x_precious_reg,=0A=
 	.cache_type	=3D REGCACHE_NONE,=0A=
 };=0A=
 =0A=
@@ -188,6 +204,66 @@ int sit9531x_read_pll_u8(struct sit9531x_dev *sitdev, =
u8 pll_idx,=0A=
 	return sit9531x_read_u8(sitdev, SIT9531X_REG(page, offset), val);=0A=
 }=0A=
 =0A=
+int sit9531x_write_pll_u8(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			  u8 offset, u8 val)=0A=
+{=0A=
+	u8 page =3D sit9531x_pll_page(pll_idx);=0A=
+=0A=
+	return sit9531x_write_u8(sitdev, SIT9531X_REG(page, offset), val);=0A=
+}=0A=
+=0A=
+int sit9531x_update_pll_u8(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			   u8 offset, u8 mask, u8 val)=0A=
+{=0A=
+	u8 page =3D sit9531x_pll_page(pll_idx);=0A=
+	unsigned int reg =3D SIT9531X_REG(page, offset);=0A=
+	unsigned int orig, tmp;=0A=
+	int rc;=0A=
+=0A=
+	mutex_lock(&sitdev->page_lock);=0A=
+	rc =3D sit9531x_read_locked(sitdev, reg, &orig);=0A=
+	if (!rc) {=0A=
+		tmp =3D (orig & ~mask) | (val & mask);=0A=
+		if (tmp !=3D orig)=0A=
+			rc =3D sit9531x_write_locked(sitdev, reg, tmp);=0A=
+	}=0A=
+	mutex_unlock(&sitdev->page_lock);=0A=
+	if (rc)=0A=
+		dev_err_ratelimited(sitdev->dev,=0A=
+				    "Failed to update page 0x%02x reg 0x%02x: %d\n",=0A=
+				    page, offset, rc);=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+#define SIT9531X_CLOSE_TRIES		3=0A=
+=0A=
+/* Write a register, retrying on failure */=0A=
+static int sit9531x_write_close(struct sit9531x_dev *sitdev, unsigned int =
reg,=0A=
+				u8 val)=0A=
+{=0A=
+	u8 attempt;=0A=
+	int rc;=0A=
+=0A=
+	for (attempt =3D 0; attempt < SIT9531X_CLOSE_TRIES; attempt++) {=0A=
+		if (attempt)=0A=
+			usleep_range(1000, 2000);=0A=
+		rc =3D sit9531x_write_u8(sitdev, reg, val);=0A=
+		if (!rc)=0A=
+			break;=0A=
+	}=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+static int sit9531x_write_pll_close(struct sit9531x_dev *sitdev, u8 pll_id=
x,=0A=
+				    u8 offset, u8 val)=0A=
+{=0A=
+	return sit9531x_write_close(sitdev,=0A=
+				    SIT9531X_REG(sit9531x_pll_page(pll_idx),=0A=
+						 offset), val);=0A=
+}=0A=
+=0A=
 static void sit9531x_input_get_regs(const struct sit9531x_dev *sitdev,=0A=
 				    u8 index,=0A=
 				    unsigned int *force_reg,=0A=
@@ -205,6 +281,99 @@ static void sit9531x_input_get_regs(const struct sit95=
31x_dev *sitdev,=0A=
 	}=0A=
 }=0A=
 =0A=
+/* Caller must hold sitdev->multiop_lock. */=0A=
+int sit9531x_input_disable(struct sit9531x_dev *sitdev, u8 index)=0A=
+{=0A=
+	unsigned int force_reg, state_reg;=0A=
+	struct sit9531x_ref *ref;=0A=
+	u8 pair, force, val;=0A=
+	int rc;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (index >=3D SIT9531X_MAX_INPUTS)=0A=
+		return -EINVAL;=0A=
+=0A=
+	ref =3D &sitdev->ref[index];=0A=
+	pair =3D sit9531x_input_pair(index);=0A=
+	sit9531x_input_get_regs(sitdev, index, &force_reg, &state_reg);=0A=
+=0A=
+	/*=0A=
+	 * STATE before FORCE: the override applies the STATE bit as it is, so=0A=
+	 * FORCE is written only once STATE is clear. A force-on set by the=0A=
+	 * loaded configuration is kept for sit9531x_input_enable().=0A=
+	 */=0A=
+	rc =3D sit9531x_read_u8(sitdev, force_reg, &force);=0A=
+	if (!rc)=0A=
+		rc =3D sit9531x_read_u8(sitdev, state_reg, &val);=0A=
+	if (rc) {=0A=
+		ref->off_pending =3D true;=0A=
+		return rc;=0A=
+	}=0A=
+	if (ref->enabled)=0A=
+		ref->forced_on =3D force & val & BIT(pair);=0A=
+	rc =3D sit9531x_write_u8(sitdev, state_reg, val & ~BIT(pair));=0A=
+	if (!rc)=0A=
+		rc =3D sit9531x_write_u8(sitdev, force_reg, force | BIT(pair));=0A=
+=0A=
+	ref->off_force_reg =3D force_reg;=0A=
+	ref->off_state_reg =3D state_reg;=0A=
+	ref->enabled =3D false;=0A=
+	ref->off_pending =3D rc !=3D 0;=0A=
+	ref->off_here =3D true;=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Turn the receiver back on: restore the loaded configuration's force-on,=
 or=0A=
+ * release the force so the lane uses the configuration; @enabled records=
=0A=
+ * only that no force-off remains, and a lane the configuration keeps off=
=0A=
+ * carries no signal. Caller must hold sitdev->multiop_lock.=0A=
+ */=0A=
+int sit9531x_input_enable(struct sit9531x_dev *sitdev, u8 index)=0A=
+{=0A=
+	unsigned int force_reg, state_reg;=0A=
+	struct sit9531x_ref *ref;=0A=
+	u8 pair, val;=0A=
+	int rc;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (index >=3D SIT9531X_MAX_INPUTS)=0A=
+		return -EINVAL;=0A=
+=0A=
+	ref =3D &sitdev->ref[index];=0A=
+	pair =3D sit9531x_input_pair(index);=0A=
+	sit9531x_input_get_regs(sitdev, index, &force_reg, &state_reg);=0A=
+	/* Undo a force-off where it was written: the pair mode can change */=0A=
+	if (ref->off_here) {=0A=
+		force_reg =3D ref->off_force_reg;=0A=
+		state_reg =3D ref->off_state_reg;=0A=
+	}=0A=
+=0A=
+	if (ref->forced_on) {=0A=
+		rc =3D sit9531x_read_u8(sitdev, state_reg, &val);=0A=
+		if (!rc)=0A=
+			rc =3D sit9531x_write_u8(sitdev, state_reg,=0A=
+					       val | BIT(pair));=0A=
+	} else {=0A=
+		rc =3D sit9531x_read_u8(sitdev, force_reg, &val);=0A=
+		if (!rc)=0A=
+			rc =3D sit9531x_write_u8(sitdev, force_reg,=0A=
+					       val & ~BIT(pair));=0A=
+	}=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	ref->enabled =3D true;=0A=
+	ref->forced_on =3D false;=0A=
+	ref->off_pending =3D false;=0A=
+	ref->off_here =3D false;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
 /*=0A=
  * Output Hi-Z control: each slot has three force/state pairs on Page 0x03=
,=0A=
  * for the differential path and the CMOS OutP and OutN pads. The tri-stat=
e=0A=
@@ -363,20 +532,534 @@ static u8 sit9531x_prio_slot_get(u8 val, u8 slot)=0A=
 	return val >> SIT9531X_PRIO_HI_SHIFT;=0A=
 }=0A=
 =0A=
+static u8 sit9531x_prio_slot_set(u8 val, u8 slot, u8 src)=0A=
+{=0A=
+	if (slot & 1)=0A=
+		return (val & (SIT9531X_PRIO_NIBBLE_MASK <<=0A=
+			       SIT9531X_PRIO_HI_SHIFT)) |=0A=
+		       (src & SIT9531X_PRIO_NIBBLE_MASK);=0A=
+=0A=
+	return (val & SIT9531X_PRIO_NIBBLE_MASK) |=0A=
+	       ((src & SIT9531X_PRIO_NIBBLE_MASK) <<=0A=
+		SIT9531X_PRIO_HI_SHIFT);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Latch a priority table with a small change update, as in the documented=
=0A=
+ * input_priority_sel() procedure.=0A=
+ */=0A=
+static int sit9531x_prio_prg_commit(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_write_close(sitdev, SIT9531X_REG_GLOBAL_UPDATE,=0A=
+				  SIT9531X_SMALL_UPDATE_CMD);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	usleep_range(1000, 2000);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Four registers carry a nibble per lane: loss of signal and the fine and=
=0A=
+ * coarse frequency-drift flags. Caller must hold sitdev->multiop_lock, or=
 run=0A=
+ * before registration.=0A=
+ */=0A=
+static int sit9531x_input_mon_fetch(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	static const unsigned int regs[] =3D {=0A=
+		SIT9531X_CLKMON_P_STATUS_01, SIT9531X_CLKMON_P_STATUS_23,=0A=
+		SIT9531X_CLKMON_N_STATUS_01, SIT9531X_CLKMON_N_STATUS_23,=0A=
+	};=0A=
+	u8 val[ARRAY_SIZE(regs)], i, pair, nib;=0A=
+	int rc;=0A=
+=0A=
+	for (i =3D 0; i < ARRAY_SIZE(regs); i++) {=0A=
+		rc =3D sit9531x_read_u8(sitdev, regs[i], &val[i]);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+	}=0A=
+=0A=
+	for (i =3D 0; i < sitdev->info->num_inputs && i < SIT9531X_MAX_INPUTS;=0A=
+	     i++) {=0A=
+		struct sit9531x_ref *ref =3D &sitdev->ref[i];=0A=
+=0A=
+		/* Lane 2k is INkP, 2k + 1 INkN; a register holds two pairs. */=0A=
+		pair =3D sit9531x_input_pair(i);=0A=
+		nib =3D val[(sit9531x_input_is_n(i) ? 2 : 0) + pair / 2];=0A=
+		nib =3D (pair & 1) ? nib >> 4 : nib & 0x0F;=0A=
+=0A=
+		ref->los =3D !!(nib & SIT9531X_CLKMON_LOSS);=0A=
+		ref->qual_fail =3D !ref->los &&=0A=
+				 !!(nib & (SIT9531X_CLKMON_FINE_DRIFT |=0A=
+					   SIT9531X_CLKMON_COARSE_DRIFT));=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Check if the device can lock to @src now; a differential pair is watche=
d=0A=
+ * through its P lane. Loss of signal only: the input selector switches on=
=0A=
+ * clock loss, and a drifting input stays selected until the PLL's correct=
ion=0A=
+ * range saturates, which then shows as loss.=0A=
+ */=0A=
+static bool sit9531x_prio_src_live(const struct sit9531x_dev *sitdev, u8 s=
rc)=0A=
+{=0A=
+	u8 index =3D sit9531x_hw_src_input(src);=0A=
+=0A=
+	if (index >=3D sitdev->info->num_inputs)=0A=
+		return true;=0A=
+=0A=
+	return !sitdev->ref[index].los;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Map an N-lane source of a differential pair to its P lane, the lane its=
 DPLL=0A=
+ * pin represents.=0A=
+ */=0A=
+static u8 sit9531x_prio_src_canon(const struct sit9531x_dev *sitdev, u8 sr=
c)=0A=
+{=0A=
+	u8 index =3D sit9531x_hw_src_input(src);=0A=
+=0A=
+	if (index >=3D sitdev->info->num_inputs)=0A=
+		return src;=0A=
+=0A=
+	if (sit9531x_input_is_n(index) &&=0A=
+	    sitdev->ref[index].sig_mode =3D=3D SIT9531X_MODE_DE)=0A=
+		return sit9531x_input_hw_src(index - 1);=0A=
+=0A=
+	return src;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * @input_idx is in hardware encoding (see sit9531x_input_hw_src()). Calle=
r must=0A=
+ * hold sitdev->multiop_lock.=0A=
+ */=0A=
+bool sit9531x_input_prio_present(struct sit9531x_dev *sitdev, u8 pll_idx,=
=0A=
+				 u8 input_idx)=0A=
+{=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (pll_idx >=3D SIT9531X_NUM_PLLS)=0A=
+		return false;=0A=
+=0A=
+	input_idx =3D sit9531x_prio_src_canon(sitdev, input_idx);=0A=
+	if (input_idx >=3D SIT9531X_PRIO_NUM_SRC)=0A=
+		return false;=0A=
+=0A=
+	return !!(sitdev->chan[pll_idx].prio_mask & BIT(input_idx));=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Take the configured priorities from the hardware table: a listed source=
 gets=0A=
+ * the first slot it occupies.=0A=
+ */=0A=
+static void sit9531x_prio_cfg_seed(struct sit9531x_dev *sitdev, u8 pll_idx=
,=0A=
+				   const u8 *srcs)=0A=
+{=0A=
+	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
+	u16 seeded =3D 0;=0A=
+	u8 slot, src;=0A=
+=0A=
+	for (slot =3D 0; slot < SIT9531X_PRIO_MAX_SLOTS; slot++) {=0A=
+		src =3D srcs[slot] & SIT9531X_PRIO_NIBBLE_MASK;=0A=
+		if (!sit9531x_prio_src_usable(src))=0A=
+			continue;=0A=
+		src =3D sit9531x_prio_src_canon(sitdev, src);=0A=
+		if (seeded & BIT(src))=0A=
+			continue;=0A=
+		seeded |=3D BIT(src);=0A=
+		chan->cfg_prio[src] =3D slot;=0A=
+		chan->cfg_known |=3D BIT(src);=0A=
+	}=0A=
+=0A=
+	for (src =3D 0; src < SIT9531X_PRIO_NUM_SRC; src++) {=0A=
+		if (chan->cfg_known & BIT(src))=0A=
+			continue;=0A=
+		chan->cfg_prio[src] =3D SIT9531X_PRIO_MAX_SLOTS - 1;=0A=
+		chan->cfg_known |=3D BIT(src);=0A=
+	}=0A=
+=0A=
+	memcpy(chan->seen_srcs, srcs, sizeof(chan->seen_srcs));=0A=
+	chan->seen_valid =3D true;=0A=
+}=0A=
+=0A=
+/* Order the members by configured priority */=0A=
+static void sit9531x_prio_table_build(struct sit9531x_dev *sitdev, u8 pll_=
idx,=0A=
+				      u16 members, u8 *srcs)=0A=
+{=0A=
+	const struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
+	u8 order[SIT9531X_PRIO_NUM_SRC], n =3D 0, i, j, src;=0A=
+=0A=
+	for (src =3D 0; src < SIT9531X_PRIO_NUM_SRC; src++)=0A=
+		if (members & BIT(src))=0A=
+			order[n++] =3D src;=0A=
+=0A=
+	for (i =3D 1; i < n; i++) {=0A=
+		u8 cur =3D order[i];=0A=
+=0A=
+		for (j =3D i; j > 0; j--) {=0A=
+			u8 prev =3D order[j - 1];=0A=
+			u16 kc, kp;=0A=
+=0A=
+			kc =3D (chan->cfg_known & BIT(cur)) ?=0A=
+			     chan->cfg_prio[cur] : U8_MAX;=0A=
+			kp =3D (chan->cfg_known & BIT(prev)) ?=0A=
+			     chan->cfg_prio[prev] : U8_MAX;=0A=
+			if (kc =3D=3D kp) {=0A=
+				/* Keep the hardware order among equals. */=0A=
+				kc =3D chan->prio_last[cur] ?: U8_MAX;=0A=
+				kp =3D chan->prio_last[prev] ?: U8_MAX;=0A=
+			}=0A=
+			if (kp <=3D kc)=0A=
+				break;=0A=
+			order[j] =3D prev;=0A=
+		}=0A=
+		order[j] =3D cur;=0A=
+	}=0A=
+=0A=
+	/* A source keeps the lane code the table last listed it by. */=0A=
+	for (i =3D 0; i < SIT9531X_PRIO_MAX_SLOTS; i++) {=0A=
+		if (i >=3D n)=0A=
+			srcs[i] =3D SIT9531X_PRIO_SRC_NONE;=0A=
+		else if (chan->lane_known & BIT(order[i]))=0A=
+			srcs[i] =3D chan->lane_code[order[i]];=0A=
+		else=0A=
+			srcs[i] =3D order[i];=0A=
+	}=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Refresh the cached membership mask, per-slot copy and first-slot array =
of a=0A=
+ * PLL's priority table.=0A=
+ */=0A=
 static void sit9531x_prio_mask_build(struct sit9531x_dev *sitdev, u8 pll_i=
dx,=0A=
 				     const u8 *srcs)=0A=
 {=0A=
+	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
+	u8 first[SIT9531X_PRIO_NUM_SRC] =3D { 0 };=0A=
+	u8 slot, src, src_canon;=0A=
 	u16 mask =3D 0;=0A=
-	u8 slot;=0A=
 =0A=
 	for (slot =3D 0; slot < SIT9531X_PRIO_MAX_SLOTS; slot++) {=0A=
-		u8 src =3D srcs[slot] & SIT9531X_PRIO_NIBBLE_MASK;=0A=
+		src =3D srcs[slot];=0A=
+		src &=3D SIT9531X_PRIO_NIBBLE_MASK;=0A=
+		chan->prio_srcs[slot] =3D src;=0A=
+		src_canon =3D sit9531x_prio_src_canon(sitdev, src);=0A=
+		if (!sit9531x_prio_src_usable(src))=0A=
+			continue;=0A=
+=0A=
+		mask |=3D BIT(src_canon);=0A=
+		if (!first[src_canon]) {=0A=
+			first[src_canon] =3D slot + 1;=0A=
+			chan->lane_code[src_canon] =3D src;=0A=
+			chan->lane_known |=3D BIT(src_canon);=0A=
+		}=0A=
+	}=0A=
+=0A=
+	for (src =3D 0; src < SIT9531X_PRIO_NUM_SRC; src++)=0A=
+		chan->prio_last[src] =3D first[src];=0A=
+=0A=
+	chan->prio_mask =3D mask;=0A=
+}=0A=
+=0A=
+#define SIT9531X_HO_CLEAR_TRIES		3=0A=
+=0A=
+static int sit9531x_prio_table_read(struct sit9531x_dev *sitdev, u8 pll_id=
x,=0A=
+				    u8 *srcs);=0A=
+static int sit9531x_chan_state_fetch(struct sit9531x_dev *sitdev, u8 pll_i=
dx);=0A=
+=0A=
+static u8 sit9531x_prio_top_live(const struct sit9531x_dev *sitdev,=0A=
+				 const u8 *srcs)=0A=
+{=0A=
+	u8 i, src;=0A=
+=0A=
+	for (i =3D 0; i < SIT9531X_PRIO_MAX_SLOTS; i++) {=0A=
+		src =3D srcs[i] & SIT9531X_PRIO_NIBBLE_MASK;=0A=
+		src =3D sit9531x_prio_src_canon(sitdev, src);=0A=
+		if (sit9531x_prio_src_usable(src) &&=0A=
+		    sit9531x_prio_src_live(sitdev, src))=0A=
+			return src;=0A=
+	}=0A=
+=0A=
+	return SIT9531X_PRIO_SRC_NONE;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Return the code by which a table lists a canonical source, or=0A=
+ * SIT9531X_PRIO_SRC_NONE. A differential pair may be listed by its N-lane=
 code.=0A=
+ */=0A=
+static u8 sit9531x_prio_table_code(const struct sit9531x_dev *sitdev,=0A=
+				   const u8 *srcs, u8 canon)=0A=
+{=0A=
+	u8 i, src;=0A=
+=0A=
+	for (i =3D 0; i < SIT9531X_PRIO_MAX_SLOTS; i++) {=0A=
+		src =3D srcs[i] & SIT9531X_PRIO_NIBBLE_MASK;=0A=
+		if (sit9531x_prio_src_usable(src) &&=0A=
+		    sit9531x_prio_src_canon(sitdev, src) =3D=3D canon)=0A=
+			return src;=0A=
+	}=0A=
+=0A=
+	return SIT9531X_PRIO_SRC_NONE;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Pick the active selection to latch. The PLL keeps the selected source=
=0A=
+ * unless the best live source changed; an @idle PLL, found without a=0A=
+ * reference by the poll, takes the best live source. The pick is the code=
=0A=
+ * the table lists the source by.=0A=
+ */=0A=
+static u8 sit9531x_prio_activesel_pick(struct sit9531x_dev *sitdev,=0A=
+				       const u8 *old, const u8 *srcs, u8 cur,=0A=
+				       bool idle)=0A=
+{=0A=
+	u8 top, code, i;=0A=
+=0A=
+	top =3D sit9531x_prio_top_live(sitdev, srcs);=0A=
+	if (top !=3D SIT9531X_PRIO_SRC_NONE &&=0A=
+	    (idle || top !=3D sit9531x_prio_top_live(sitdev, old)))=0A=
+		return sit9531x_prio_table_code(sitdev, srcs, top);=0A=
+=0A=
+	cur =3D sit9531x_prio_src_canon(sitdev, cur & SIT9531X_PRIO_NIBBLE_MASK);=
=0A=
+=0A=
+	if (sit9531x_prio_src_usable(cur) &&=0A=
+	    sit9531x_prio_src_live(sitdev, cur)) {=0A=
+		code =3D sit9531x_prio_table_code(sitdev, srcs, cur);=0A=
+		if (code !=3D SIT9531X_PRIO_SRC_NONE)=0A=
+			return code;=0A=
+	}=0A=
+=0A=
+	if (top !=3D SIT9531X_PRIO_SRC_NONE)=0A=
+		return sit9531x_prio_table_code(sitdev, srcs, top);=0A=
+=0A=
+	for (i =3D 0; i < SIT9531X_PRIO_MAX_SLOTS; i++)=0A=
+		if (sit9531x_prio_src_usable(srcs[i]))=0A=
+			return srcs[i];=0A=
+=0A=
+	return srcs[0];=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Write a PLL's priority table as input_priority_sel() does, for any chan=
ge,=0A=
+ * one that keeps the routed source too: force holdover (PLL reg 0x6F bit =
4),=0A=
+ * write the slots on Page 1, latch (Page 0 reg 0x0F bit 1), release the=
=0A=
+ * holdover unless something else forced it. Caller holds multiop_lock.=0A=
+ */=0A=
+static int sit9531x_prio_table_commit(struct sit9531x_dev *sitdev, u8 pll_=
idx,=0A=
+				      const u8 *srcs, bool reselect)=0A=
+{=0A=
+	u8 now[SIT9531X_PRIO_MAX_SLOTS], back[SIT9531X_PRIO_MAX_SLOTS];=0A=
+	u8 val, last_old, slot, attempt, top, written =3D 0, restored =3D 0;=0A=
+	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
+	bool pending_before =3D chan->table_pending;=0A=
+	bool empty, ho_foreign, ho_undo =3D false, pending =3D false;=0A=
+	int rc =3D 0, prg_rc, ho_rc =3D 0;=0A=
+	u16 reg;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	empty =3D true;=0A=
+	for (slot =3D 0; slot < SIT9531X_PRIO_MAX_SLOTS; slot++)=0A=
+		if (sit9531x_prio_src_usable(srcs[slot]))=0A=
+			empty =3D false;=0A=
+=0A=
+	memcpy(back, chan->table_pending ? chan->table_back : chan->prio_srcs,=0A=
+	       sizeof(back));=0A=
+=0A=
+	/*=0A=
+	 * Treat a forced holdover as set by this driver only when the table is=
=0A=
+	 * empty, when the driver kept it for an empty table, or when a release=
=0A=
+	 * is pending; leave any other in place.=0A=
+	 */=0A=
+	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_HO_CTRL,=0A=
+				  &val);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	if (!(val & BIT(SIT9531X_PLL_HO_FORCE_BIT)))=0A=
+		chan->ho_kept =3D false;=0A=
+	ho_foreign =3D (val & BIT(SIT9531X_PLL_HO_FORCE_BIT)) &&=0A=
+		     chan->prio_mask && !chan->ho_kept &&=0A=
+		     !chan->ho_release_pending;=0A=
+=0A=
+	rc =3D sit9531x_write_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_HO_CTRL,=
=0A=
+				   val | BIT(SIT9531X_PLL_HO_FORCE_BIT));=0A=
+	if (rc) {=0A=
+		/*=0A=
+		 * The write may have reached the part; the release decides the=0A=
+		 * bit as after a table write, from its value before this write.=0A=
+		 */=0A=
+		ho_undo =3D !(val & BIT(SIT9531X_PLL_HO_FORCE_BIT));=0A=
+		goto release;=0A=
+	}=0A=
+=0A=
+	usleep_range(10000, 12000);=0A=
+=0A=
+	for (slot =3D 0; slot + 1 < SIT9531X_PRIO_MAX_SLOTS; slot +=3D 2) {=0A=
+		reg =3D sit9531x_prio_reg(pll_idx, slot);=0A=
+=0A=
+		val =3D sit9531x_prio_slot_set(0, slot, srcs[slot]);=0A=
+		val =3D sit9531x_prio_slot_set(val, slot + 1, srcs[slot + 1]);=0A=
+=0A=
+		written =3D slot + 2;=0A=
+		rc =3D sit9531x_write_u8(sitdev, reg, val);=0A=
+		if (rc)=0A=
+			goto rollback;=0A=
+	}=0A=
+=0A=
+	/*=0A=
+	 * The last register holds slot 10 in [7:4] and the device's active=0A=
+	 * selection in [3:0], addressed as the slot past the last.=0A=
+	 */=0A=
+	reg =3D sit9531x_prio_reg(pll_idx, slot);=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, reg, &last_old);=0A=
+	if (rc)=0A=
+		goto rollback;=0A=
+=0A=
+	val =3D sit9531x_prio_slot_set(last_old, slot, srcs[slot]);=0A=
+=0A=
+	if (!empty) {=0A=
+		u8 sel =3D sit9531x_prio_slot_get(val, slot + 1);=0A=
+		bool idle;=0A=
+=0A=
+		rc =3D sit9531x_input_mon_fetch(sitdev);=0A=
+		if (rc)=0A=
+			goto rollback;=0A=
+		idle =3D reselect && (!chan->locked || chan->inner_lol ||=0A=
+				    chan->mode || chan->ho_freeze);=0A=
+		sel =3D sit9531x_prio_activesel_pick(sitdev, chan->prio_srcs,=0A=
+						   srcs, sel, idle);=0A=
+		val =3D sit9531x_prio_slot_set(val, slot + 1, sel);=0A=
+	}=0A=
+=0A=
+	written =3D SIT9531X_PRIO_MAX_SLOTS;=0A=
+	rc =3D sit9531x_write_u8(sitdev, reg, val);=0A=
+	if (rc)=0A=
+		goto rollback;=0A=
+=0A=
+rollback:=0A=
+	if (rc && written) {=0A=
+		for (slot =3D 0; slot < written; slot +=3D 2) {=0A=
+			const u8 *prev =3D &chan->prio_srcs[slot];=0A=
+			u8 old;=0A=
+=0A=
+			if (slot + 1 < SIT9531X_PRIO_MAX_SLOTS) {=0A=
+				old =3D sit9531x_prio_slot_set(0, slot, prev[0]);=0A=
+				old =3D sit9531x_prio_slot_set(old, slot + 1,=0A=
+							     prev[1]);=0A=
+			} else {=0A=
+				old =3D last_old;=0A=
+			}=0A=
+			if (sit9531x_write_u8(sitdev,=0A=
+					      sit9531x_prio_reg(pll_idx, slot),=0A=
+					      old))=0A=
+				break;=0A=
+=0A=
+			restored =3D slot + 2;=0A=
+		}=0A=
+		pending =3D restored < written;=0A=
+		written =3D restored;=0A=
+	}=0A=
+=0A=
+	/*=0A=
+	 * Latch unconditionally: the PLL uses the register contents only after=
=0A=
+	 * a latch.=0A=
+	 */=0A=
+	prg_rc =3D sit9531x_prio_prg_commit(sitdev);=0A=
+	if (prg_rc && !rc) {=0A=
+		pending =3D true;=0A=
+		rc =3D prg_rc;=0A=
+	}=0A=
+	/*=0A=
+	 * A latch starts a new acquisition; see sit9531x_reselect(). If the=0A=
+	 * page-0 update also applies another PLL's partly written table, that=0A=
+	 * PLL keeps forced holdover until the write-back of its table latches.=
=0A=
+	 */=0A=
+	if (!prg_rc) {=0A=
+		chan->tracked =3D false;=0A=
+		chan->stall_polls =3D 0;=0A=
+		chan->reselect_armed =3D false;=0A=
+	}=0A=
+=0A=
+	if (!rc) {=0A=
+		sit9531x_prio_mask_build(sitdev, pll_idx, srcs);=0A=
+		/* Re-select compares against this table's best live source */=0A=
+		top =3D sit9531x_prio_top_live(sitdev, srcs);=0A=
+		if (top !=3D chan->live_top)=0A=
+			chan->stall_shift =3D 0;=0A=
+		chan->live_top =3D top;=0A=
+		memcpy(chan->seen_srcs, srcs, sizeof(chan->seen_srcs));=0A=
+		chan->seen_valid =3D true;=0A=
+		chan->table_pending =3D false;=0A=
+	} else if (pending || pending_before) {=0A=
+		sit9531x_prio_mask_build(sitdev, pll_idx, back);=0A=
+		memcpy(chan->table_back, back, sizeof(chan->table_back));=0A=
+		chan->table_pending =3D true;=0A=
+	} else if (!sit9531x_prio_table_read(sitdev, pll_idx, now)) {=0A=
+		sit9531x_prio_mask_build(sitdev, pll_idx, now);=0A=
+		memcpy(chan->seen_srcs, now, sizeof(chan->seen_srcs));=0A=
+		chan->seen_valid =3D true;=0A=
+	}=0A=
 =0A=
-		if (sit9531x_prio_src_usable(src))=0A=
-			mask |=3D BIT(src);=0A=
+release:=0A=
+	/*=0A=
+	 * An empty table keeps the forced holdover; the PLL uses the source in=
=0A=
+	 * the selection nibble, which still names the old one.=0A=
+	 */=0A=
+	if (!chan->prio_mask && !ho_undo) {=0A=
+		dev_dbg(sitdev->dev,=0A=
+			"PLL%c: no source listed, holdover kept\n",=0A=
+			'A' + pll_idx);=0A=
+		chan->ho_release_pending =3D false;=0A=
+		chan->ho_kept =3D true;=0A=
+		goto out;=0A=
+	}=0A=
+=0A=
+	if (ho_foreign) {=0A=
+		dev_dbg(sitdev->dev,=0A=
+			"PLL%c: holdover was forced before the write, left in place\n",=0A=
+			'A' + pll_idx);=0A=
+		goto out;=0A=
+	}=0A=
+=0A=
+	if (chan->table_pending) {=0A=
+		dev_dbg(sitdev->dev,=0A=
+			"PLL%c: priority table restore pending, holdover kept\n",=0A=
+			'A' + pll_idx);=0A=
+		chan->ho_release_pending =3D true;=0A=
+		goto out;=0A=
+	}=0A=
+=0A=
+	for (attempt =3D 0; attempt < SIT9531X_HO_CLEAR_TRIES; attempt++) {=0A=
+		ho_rc =3D sit9531x_update_pll_u8(sitdev, pll_idx,=0A=
+					       SIT9531X_PLL_REG_HO_CTRL,=0A=
+					       BIT(SIT9531X_PLL_HO_FORCE_BIT),=0A=
+					       0);=0A=
+		if (!ho_rc)=0A=
+			break;=0A=
+		usleep_range(1000, 2000);=0A=
+	}=0A=
+	if (ho_rc) {=0A=
+		dev_err(sitdev->dev, "PLL%c left in forced holdover: %d\n",=0A=
+			'A' + pll_idx, ho_rc);=0A=
+		if (!rc)=0A=
+			rc =3D ho_rc;=0A=
 	}=0A=
+	chan->ho_release_pending =3D !!ho_rc;=0A=
+	if (!ho_rc)=0A=
+		chan->ho_kept =3D false;=0A=
 =0A=
-	sitdev->chan[pll_idx].prio_mask =3D mask;=0A=
+out:=0A=
+	/* The core reads the pin getters as soon as the setter returns. */=0A=
+	if (sit9531x_chan_state_fetch(sitdev, pll_idx))=0A=
+		chan->stale =3D true;=0A=
+=0A=
+	return rc;=0A=
 }=0A=
 =0A=
 /* Caller must hold sitdev->multiop_lock. */=0A=
@@ -396,10 +1079,79 @@ static int sit9531x_prio_table_read(struct sit9531x_=
dev *sitdev, u8 pll_idx,=0A=
 				return rc;=0A=
 		}=0A=
 =0A=
-		srcs[slot] =3D sit9531x_prio_slot_get(val, slot);=0A=
-	}=0A=
+		srcs[slot] =3D sit9531x_prio_slot_get(val, slot);=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Rewrite a PLL's table for a new member set; skip an unchanged table, si=
nce=0A=
+ * each write forces holdover.=0A=
+ */=0A=
+static int sit9531x_prio_table_apply(struct sit9531x_dev *sitdev, u8 pll_i=
dx,=0A=
+				     u16 members)=0A=
+{=0A=
+	u8 srcs[SIT9531X_PRIO_MAX_SLOTS];=0A=
+=0A=
+	if (hweight16(members) > SIT9531X_PRIO_MAX_SLOTS)=0A=
+		return -ENOSPC;=0A=
+=0A=
+	sit9531x_prio_table_build(sitdev, pll_idx, members, srcs);=0A=
+	if (!memcmp(srcs, sitdev->chan[pll_idx].prio_srcs, sizeof(srcs)))=0A=
+		return 0;=0A=
+=0A=
+	return sit9531x_prio_table_commit(sitdev, pll_idx, srcs, false);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Removing the last source leaves an empty table, which keeps the PLL in=
=0A=
+ * holdover. Caller must hold sitdev->multiop_lock.=0A=
+ */=0A=
+int sit9531x_input_prio_remove(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			       u8 input_idx)=0A=
+{=0A=
+	struct sit9531x_chan *chan;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (pll_idx >=3D SIT9531X_NUM_PLLS)=0A=
+		return -EINVAL;=0A=
+	input_idx =3D sit9531x_prio_src_canon(sitdev, input_idx);=0A=
+	if (input_idx >=3D SIT9531X_PRIO_NUM_SRC)=0A=
+		return -EINVAL;=0A=
+=0A=
+	chan =3D &sitdev->chan[pll_idx];=0A=
+	if (!(chan->prio_mask & BIT(input_idx)))=0A=
+		return 0;=0A=
+=0A=
+	return sit9531x_prio_table_apply(sitdev, pll_idx,=0A=
+					 chan->prio_mask & ~BIT(input_idx));=0A=
+}=0A=
+=0A=
+/*=0A=
+ * A source the PLL never listed gets the priority of the last slot. Calle=
r must=0A=
+ * hold sitdev->multiop_lock.=0A=
+ */=0A=
+int sit9531x_input_prio_add(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			    u8 input_idx)=0A=
+{=0A=
+	struct sit9531x_chan *chan;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (pll_idx >=3D SIT9531X_NUM_PLLS)=0A=
+		return -EINVAL;=0A=
+	input_idx =3D sit9531x_prio_src_canon(sitdev, input_idx);=0A=
+	if (input_idx >=3D SIT9531X_PRIO_NUM_SRC)=0A=
+		return -EINVAL;=0A=
+=0A=
+	chan =3D &sitdev->chan[pll_idx];=0A=
+	if (chan->prio_mask & BIT(input_idx))=0A=
+		return 0;=0A=
 =0A=
-	return 0;=0A=
+	return sit9531x_prio_table_apply(sitdev, pll_idx,=0A=
+					 chan->prio_mask | BIT(input_idx));=0A=
 }=0A=
 =0A=
 /*=0A=
@@ -540,7 +1292,8 @@ static int sit9531x_pll_is_active(struct sit9531x_dev =
*sitdev, u8 pll_idx,=0A=
 static int sit9531x_chan_select_fetch(struct sit9531x_dev *sitdev, u8 pll_=
idx)=0A=
 {=0A=
 	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
-	bool manual_input =3D false;=0A=
+	bool manual_input =3D false, manual_any =3D false;=0A=
+	u8 manual_ref =3D SIT9531X_REF_INVALID;=0A=
 	u8 cfg, misc, sel;=0A=
 	int rc;=0A=
 =0A=
@@ -566,34 +1319,96 @@ static int sit9531x_chan_select_fetch(struct sit9531=
x_dev *sitdev, u8 pll_idx)=0A=
 	if (rc)=0A=
 		return rc;=0A=
 	manual_input =3D true;=0A=
-	if (sel & SIT9531X_MAN_IN_SEL_FROM_REG) {=0A=
+	manual_any =3D !(sel & SIT9531X_MAN_IN_SEL_FROM_REG) ||=0A=
+		     (sel & SIT9531X_MAN_IN_SEL_INDIRECT);=0A=
+	if (!manual_any) {=0A=
 		sel =3D FIELD_GET(SIT9531X_MAN_IN_SEL_MASK, sel);=0A=
+		manual_ref =3D=0A=
+			sit9531x_hw_src_input(sit9531x_prio_src_canon(sitdev,=0A=
+								      sel));=0A=
 		dev_dbg(sitdev->dev,=0A=
 			"PLL%c: the profile selects its reference from the register, input code=
 %u; reported as manual\n",=0A=
 			'A' + pll_idx, sel);=0A=
 	} else {=0A=
 		dev_dbg(sitdev->dev,=0A=
-			"PLL%c: the profile selects its reference from the input-select pins; r=
eported as manual\n",=0A=
+			"PLL%c: the profile selects its reference from the input-select pins or=
 the indirect choice; reported as manual\n",=0A=
 			'A' + pll_idx);=0A=
 	}=0A=
+	/*=0A=
+	 * The select pins and the indirect choice are not read here: a PLL=0A=
+	 * found on them again keeps the input it last tracked.=0A=
+	 */=0A=
+	if (manual_any && chan->manual_input && chan->manual_any)=0A=
+		manual_ref =3D chan->manual_ref;=0A=
 =0A=
 record:=0A=
 	chan->manual_input =3D manual_input;=0A=
+	chan->manual_any =3D manual_any;=0A=
+	chan->manual_ref =3D manual_ref;=0A=
 =0A=
 	return 0;=0A=
 }=0A=
 =0A=
+/*=0A=
+ * Read the reference the device feeds a PLL from the debug status bus; th=
e=0A=
+ * active selection does not change on a fallback. The caller rules out fr=
ee-run=0A=
+ * first and must hold sitdev->multiop_lock.=0A=
+ */=0A=
+static int sit9531x_chan_routed_ref_read(struct sit9531x_dev *sitdev,=0A=
+					 u8 pll_idx, u8 *ref)=0A=
+{=0A=
+	int rc, lock_rc;=0A=
+	u8 v, i;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	rc =3D sit9531x_write_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_DEBUG,=0A=
+				   SIT9531X_PLL_DEBUG_UNLOCK);=0A=
+	if (rc)=0A=
+		goto relock;=0A=
+=0A=
+	rc =3D sit9531x_write_pll_u8(sitdev, pll_idx,=0A=
+				   SIT9531X_PLL_REG_DBG_STATUS_ADDR,=0A=
+				   SIT9531X_DBG_STATUS_ROUTED_SRC);=0A=
+	if (rc)=0A=
+		goto relock;=0A=
+=0A=
+	/* The first reads return earlier latches; the last is current. */=0A=
+	for (i =3D 0; i < SIT9531X_DBG_STATUS_READS; i++) {=0A=
+		rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+					  SIT9531X_PLL_REG_DBG_STATUS_DATA,=0A=
+					  &v);=0A=
+		if (rc)=0A=
+			goto relock;=0A=
+	}=0A=
+=0A=
+	/*=0A=
+	 * Canonicalize like the table entries: a differential pair fed through=
=0A=
+	 * its N-lane code is the P-lane pin.=0A=
+	 */=0A=
+	v =3D sit9531x_prio_src_canon(sitdev, v & SIT9531X_DBG_ROUTED_SRC_MASK);=
=0A=
+	*ref =3D sit9531x_hw_src_input(v);=0A=
+=0A=
+relock:=0A=
+	lock_rc =3D sit9531x_write_pll_close(sitdev, pll_idx,=0A=
+					   SIT9531X_PLL_REG_DEBUG,=0A=
+					   SIT9531X_PLL_DEBUG_LOCK);=0A=
+	sitdev->chan[pll_idx].key_pending =3D !!lock_rc;=0A=
+=0A=
+	return rc ? rc : lock_rc;=0A=
+}=0A=
+=0A=
 /*=0A=
  * Read the PLL's run, lock and holdover state, mode, selection and priori=
ty=0A=
  * table.=0A=
  */=0A=
 static int sit9531x_chan_state_fetch(struct sit9531x_dev *sitdev, u8 pll_i=
dx)=0A=
 {=0A=
-	u8 status, outer_lol, input_sel, inner_lol, ho_freeze, activesel_reg;=0A=
+	u8 status, outer_lol, inner_lol, ho_freeze, pll_status_1;=0A=
 	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
 	u8 srcs[SIT9531X_PRIO_MAX_SLOTS];=0A=
-	u8 pll_status_1;=0A=
-	bool active;=0A=
+	u8 routed =3D SIT9531X_REF_INVALID;=0A=
+	bool active, tracking;=0A=
 	int rc;=0A=
 =0A=
 	/*=0A=
@@ -614,21 +1429,6 @@ static int sit9531x_chan_state_fetch(struct sit9531x_=
dev *sitdev, u8 pll_idx)=0A=
 	if (rc)=0A=
 		return rc;=0A=
 =0A=
-	/*=0A=
-	 * The active selection is CLK_ACTIVESEL_PLL, the low nibble of the last=
=0A=
-	 * register of the PLL's Page 1 priority block. PLL-page 0x29 is a=0A=
-	 * config register.=0A=
-	 */=0A=
-	activesel_reg =3D SIT9531X_PRIO_BASE_REG +=0A=
-			SIT9531X_PRIO_REGS_PER_PLL * pll_idx +=0A=
-			SIT9531X_PRIO_ACTIVESEL_OFF;=0A=
-	rc =3D sit9531x_read_u8(sitdev,=0A=
-			      SIT9531X_REG(SIT9531X_PAGE_PRIOSYS,=0A=
-					   activesel_reg),=0A=
-			      &input_sel);=0A=
-	if (rc)=0A=
-		return rc;=0A=
-=0A=
 	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_PLL_INNER_LOL_STATUS,=0A=
 			      &inner_lol);=0A=
 	if (rc)=0A=
@@ -639,23 +1439,48 @@ static int sit9531x_chan_state_fetch(struct sit9531x=
_dev *sitdev, u8 pll_idx)=0A=
 	if (rc)=0A=
 		return rc;=0A=
 =0A=
+	/*=0A=
+	 * Read the routed reference only while the PLL tracks one; in free-run=
=0A=
+	 * it has none.=0A=
+	 */=0A=
+	tracking =3D active && !(outer_lol & BIT(pll_idx)) &&=0A=
+		   !(status & SIT9531X_PLL_STATUS_OUTER_DIS) &&=0A=
+		   !(ho_freeze & BIT(pll_idx));=0A=
+	if (tracking) {=0A=
+		rc =3D sit9531x_chan_routed_ref_read(sitdev, pll_idx, &routed);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+	}=0A=
+=0A=
 	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_STATUS_1,=
=0A=
 				  &pll_status_1);=0A=
 	if (rc)=0A=
 		return rc;=0A=
 =0A=
-	rc =3D sit9531x_prio_table_read(sitdev, pll_idx, srcs);=0A=
-	if (rc)=0A=
-		return rc;=0A=
+	/* Keep the cached table while its write-back is pending */=0A=
+	if (!chan->table_pending) {=0A=
+		rc =3D sit9531x_prio_table_read(sitdev, pll_idx, srcs);=0A=
+		if (rc)=0A=
+			return rc;=0A=
 =0A=
-	sit9531x_prio_mask_build(sitdev, pll_idx, srcs);=0A=
+		sit9531x_prio_mask_build(sitdev, pll_idx, srcs);=0A=
+=0A=
+		/*=0A=
+		 * A table that differs from the last one written was changed=0A=
+		 * outside the driver; take it as the configuration.=0A=
+		 */=0A=
+		if (!chan->seen_valid ||=0A=
+		    memcmp(srcs, chan->seen_srcs, sizeof(chan->seen_srcs)))=0A=
+			sit9531x_prio_cfg_seed(sitdev, pll_idx, srcs);=0A=
+	}=0A=
 =0A=
 	/* STATUS_1_GENERIC reports loss of lock, so invert it. */=0A=
 	chan->active =3D active;=0A=
 	chan->locked =3D active && !(outer_lol & BIT(pll_idx));=0A=
 	chan->mode =3D !!(status & SIT9531X_PLL_STATUS_OUTER_DIS);=0A=
-	chan->selected_ref =3D=0A=
-		sit9531x_hw_src_input(input_sel & SIT9531X_PRIO_NIBBLE_MASK);=0A=
+	chan->routed_ref =3D routed;=0A=
+	if (chan->manual_input && routed !=3D SIT9531X_REF_INVALID)=0A=
+		chan->manual_ref =3D routed;=0A=
 	chan->inner_lol =3D !!(inner_lol & BIT(pll_idx));=0A=
 	chan->ho_freeze =3D !!(ho_freeze & BIT(pll_idx));=0A=
 	chan->ho_valid =3D !!(pll_status_1 & SIT9531X_PLL_STATUS_1_HO_VALID);=0A=
@@ -732,45 +1557,47 @@ static int sit9531x_out_state_fetch(struct sit9531x_=
dev *sitdev, u8 index)=0A=
 }=0A=
 =0A=
 /*=0A=
- * Build ref->pll_mask from the priority tables of the PLLs that select by=
=0A=
- * priority; it decides when a receiver may be powered down. Needs the sel=
ect=0A=
- * modes. Caller must hold sitdev->multiop_lock.=0A=
+ * Mark the input each manual-select PLL uses, or every input when the dri=
ver=0A=
+ * does not read which; its table need not list it. Caller must hold=0A=
+ * sitdev->multiop_lock.=0A=
  */=0A=
-static int sit9531x_ref_pll_mask_fetch(struct sit9531x_dev *sitdev)=0A=
+static void sit9531x_manual_claims_add(struct sit9531x_dev *sitdev)=0A=
 {=0A=
-	u8 srcs[SIT9531X_PRIO_MAX_SLOTS];=0A=
-	u8 pll_idx, slot, index;=0A=
-	int rc;=0A=
+	const struct sit9531x_chan *chan;=0A=
+	u8 pll_idx, i;=0A=
 =0A=
 	for (pll_idx =3D 0; pll_idx < SIT9531X_NUM_PLLS; pll_idx++) {=0A=
-		/* A PLL on manual input select does not use its table */=0A=
-		if (sitdev->chan[pll_idx].manual_input)=0A=
+		chan =3D &sitdev->chan[pll_idx];=0A=
+		if (!chan->manual_input)=0A=
+			continue;=0A=
+		/*=0A=
+		 * The select pins can move such a PLL to any input at any=0A=
+		 * time, so no receiver is turned off under it.=0A=
+		 */=0A=
+		if (chan->manual_any) {=0A=
+			for (i =3D 0; i < sitdev->info->num_inputs; i++)=0A=
+				sitdev->ref[i].pll_mask |=3D BIT(pll_idx);=0A=
 			continue;=0A=
-=0A=
-		rc =3D sit9531x_prio_table_read(sitdev, pll_idx, srcs);=0A=
-		if (rc)=0A=
-			return rc;=0A=
-=0A=
-		for (slot =3D 0; slot < SIT9531X_PRIO_MAX_SLOTS; slot++) {=0A=
-			index =3D sit9531x_hw_src_input(srcs[slot]);=0A=
-			if (index >=3D sitdev->info->num_inputs)=0A=
-				continue;=0A=
-=0A=
-			/*=0A=
-			 * A differential pair exposes only its P lane; count an=0A=
-			 * N-lane entry as the P lane.=0A=
-			 */=0A=
-			if (sit9531x_input_is_n(index) &&=0A=
-			    sitdev->ref[index].sig_mode =3D=3D SIT9531X_MODE_DE)=0A=
-				index--;=0A=
-=0A=
-			sitdev->ref[index].pll_mask |=3D BIT(pll_idx);=0A=
 		}=0A=
+		if (chan->manual_ref < sitdev->info->num_inputs)=0A=
+			sitdev->ref[chan->manual_ref].pll_mask |=3D BIT(pll_idx);=0A=
 	}=0A=
+}=0A=
 =0A=
-	return 0;=0A=
+/* Arm the one-shot re-select of every PLL; see sit9531x_reselect(). */=0A=
+static void sit9531x_reselect_arm(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	u8 i;=0A=
+=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		sitdev->chan[i].reselect_armed =3D true;=0A=
+		sitdev->chan[i].stall_polls =3D 0;=0A=
+		sitdev->chan[i].stall_shift =3D 0;=0A=
+	}=0A=
 }=0A=
 =0A=
+static void sit9531x_ref_pll_mask_rebuild(struct sit9531x_dev *sitdev);=0A=
+=0A=
 /* An OCXO_SEL field: 0 is the XO, 1 PLLA's output, 2 PLLD's */=0A=
 static u8 sit9531x_ocxo_feed_decode(struct sit9531x_dev *sitdev, u8 pll,=
=0A=
 				    u8 sel)=0A=
@@ -823,6 +1650,8 @@ static int sit9531x_dev_state_fetch(struct sit9531x_de=
v *sitdev)=0A=
 	int rc;=0A=
 	u8 i;=0A=
 =0A=
+	sit9531x_reselect_arm(sitdev);=0A=
+=0A=
 	rc =3D sit9531x_ocxo_feed_fetch(sitdev);=0A=
 	if (rc) {=0A=
 		dev_err(sitdev->dev, "Failed to read OCXO_SEL: %d\n", rc);=0A=
@@ -848,6 +1677,13 @@ static int sit9531x_dev_state_fetch(struct sit9531x_d=
ev *sitdev)=0A=
 		}=0A=
 	}=0A=
 =0A=
+	rc =3D sit9531x_input_mon_fetch(sitdev);=0A=
+	if (rc) {=0A=
+		dev_err(sitdev->dev,=0A=
+			"Failed to read the input clock monitors: %d\n", rc);=0A=
+		return rc;=0A=
+	}=0A=
+=0A=
 	for (i =3D 0; i < sitdev->info->num_outputs; i++) {=0A=
 		mutex_lock(&sitdev->multiop_lock);=0A=
 		rc =3D sit9531x_out_state_fetch(sitdev, i);=0A=
@@ -874,43 +1710,313 @@ static int sit9531x_dev_state_fetch(struct sit9531x=
_dev *sitdev)=0A=
 		return rc;=0A=
 	}=0A=
 =0A=
+	/* From the tables, select registers and samples read above */=0A=
 	mutex_lock(&sitdev->multiop_lock);=0A=
-	rc =3D sit9531x_ref_pll_mask_fetch(sitdev);=0A=
+	sit9531x_ref_pll_mask_rebuild(sitdev);=0A=
 	mutex_unlock(&sitdev->multiop_lock);=0A=
-	if (rc) {=0A=
-		dev_err(sitdev->dev,=0A=
-			"Failed to fetch input priority tables: %d\n", rc);=0A=
-		return rc;=0A=
-	}=0A=
 =0A=
 	return 0;=0A=
 }=0A=
 =0A=
-static void sit9531x_dev_ref_states_update(struct sit9531x_dev *sitdev)=0A=
+/*=0A=
+ * Read each receiver's enable and every lane's clock monitor; return true=
 if=0A=
+ * any read succeeds.=0A=
+ */=0A=
+static bool=0A=
+sit9531x_dev_ref_states_update(struct sit9531x_dev *sitdev)=0A=
 {=0A=
+	bool answered =3D false;=0A=
 	int i, rc;=0A=
 =0A=
 	for (i =3D 0; i < sitdev->info->num_inputs; i++) {=0A=
 		rc =3D sit9531x_ref_state_fetch(sitdev, i);=0A=
 		if (rc)=0A=
-			dev_warn(sitdev->dev,=0A=
-				 "Failed to get REF%u status: %d\n", i, rc);=0A=
+			dev_warn_ratelimited(sitdev->dev,=0A=
+					     "Failed to get REF%u status: %d\n",=0A=
+					     i, rc);=0A=
+		else=0A=
+			answered =3D true;=0A=
+	}=0A=
+=0A=
+	rc =3D sit9531x_input_mon_fetch(sitdev);=0A=
+	if (rc)=0A=
+		dev_warn_ratelimited(sitdev->dev,=0A=
+				     "Failed to read the input clock monitors: %d\n",=0A=
+				     rc);=0A=
+	else=0A=
+		answered =3D true;=0A=
+=0A=
+	return answered;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Retry turning off a receiver no PLL claims, and turn one this driver tu=
rned=0A=
+ * off back on once a PLL claims its input. The claims come from the table=
s,=0A=
+ * so a stale table stops the walk. Caller must hold sitdev->multiop_lock.=
=0A=
+ */=0A=
+static void sit9531x_input_off_retry(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	u8 i;=0A=
+=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++)=0A=
+		if (sitdev->chan[i].stale)=0A=
+			return;=0A=
+=0A=
+	for (i =3D 0; i < sitdev->info->num_inputs; i++) {=0A=
+		struct sit9531x_ref *ref =3D &sitdev->ref[i];=0A=
+=0A=
+		/* A differential pair goes with its P lane */=0A=
+		if (sit9531x_input_is_n(i) &&=0A=
+		    ref->sig_mode =3D=3D SIT9531X_MODE_DE) {=0A=
+			ref->off_pending =3D false;=0A=
+			continue;=0A=
+		}=0A=
+		if (ref->pll_mask) {=0A=
+			/* Only a receiver this driver turned off */=0A=
+			if (!ref->enabled &&=0A=
+			    (ref->off_here || ref->off_pending))=0A=
+				sit9531x_input_enable(sitdev, i);=0A=
+			else=0A=
+				ref->off_pending =3D false;=0A=
+		} else if (ref->off_pending) {=0A=
+			sit9531x_input_disable(sitdev, i);=0A=
+		}=0A=
+	}=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Rebuild pll_mask from the cached priority tables of the PLLs that selec=
t by=0A=
+ * priority and from the manual-select inputs. Caller must hold=0A=
+ * sitdev->multiop_lock.=0A=
+ */=0A=
+static void sit9531x_ref_pll_mask_rebuild(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	u8 pll_idx, src, index;=0A=
+=0A=
+	for (index =3D 0; index < sitdev->info->num_inputs; index++)=0A=
+		sitdev->ref[index].pll_mask =3D 0;=0A=
+=0A=
+	for (pll_idx =3D 0; pll_idx < SIT9531X_NUM_PLLS; pll_idx++) {=0A=
+		u16 mask =3D sitdev->chan[pll_idx].prio_mask;=0A=
+=0A=
+		/* A PLL on manual input select does not use its table */=0A=
+		if (sitdev->chan[pll_idx].manual_input)=0A=
+			continue;=0A=
+=0A=
+		for (src =3D 0; src < SIT9531X_PRIO_NUM_SRC; src++) {=0A=
+			if (!(mask & BIT(src)))=0A=
+				continue;=0A=
+=0A=
+			index =3D sit9531x_hw_src_input(src);=0A=
+			if (index < sitdev->info->num_inputs)=0A=
+				sitdev->ref[index].pll_mask |=3D BIT(pll_idx);=0A=
+		}=0A=
+	}=0A=
+=0A=
+	sit9531x_manual_claims_add(sitdev);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Retry a pending forced-holdover release; a pending table write-back rel=
eases=0A=
+ * it instead. Caller must hold sitdev->multiop_lock.=0A=
+ */=0A=
+static void sit9531x_ho_release_retry(struct sit9531x_dev *sitdev, u8 pll_=
idx)=0A=
+{=0A=
+	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
+=0A=
+	if (!chan->ho_release_pending || chan->table_pending)=0A=
+		return;=0A=
+=0A=
+	if (sit9531x_update_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_HO_CTRL,=0A=
+				   BIT(SIT9531X_PLL_HO_FORCE_BIT), 0))=0A=
+		return;=0A=
+=0A=
+	chan->ho_release_pending =3D false;=0A=
+	chan->ho_kept =3D false;=0A=
+	dev_info(sitdev->dev, "PLL%c: forced holdover released\n",=0A=
+		 'A' + pll_idx);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Write back the priority table after a failed write. Caller must hold=0A=
+ * sitdev->multiop_lock.=0A=
+ */=0A=
+static void sit9531x_table_back_retry(struct sit9531x_dev *sitdev, u8 pll_=
idx)=0A=
+{=0A=
+	u8 back[SIT9531X_PRIO_MAX_SLOTS];=0A=
+=0A=
+	if (!sitdev->chan[pll_idx].table_pending)=0A=
+		return;=0A=
+=0A=
+	memcpy(back, sitdev->chan[pll_idx].table_back, sizeof(back));=0A=
+	if (sit9531x_prio_table_commit(sitdev, pll_idx, back, false))=0A=
+		return;=0A=
+=0A=
+	dev_info(sitdev->dev, "PLL%c: priority table written back\n",=0A=
+		 'A' + pll_idx);=0A=
+}=0A=
+=0A=
+/* Lock the PLL debug key again. Caller must hold sitdev->multiop_lock. */=
=0A=
+static void sit9531x_debug_back_retry(struct sit9531x_dev *sitdev, u8 pll_=
idx)=0A=
+{=0A=
+	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
+=0A=
+	if (!chan->key_pending)=0A=
+		return;=0A=
+=0A=
+	chan->key_pending =3D !!sit9531x_write_pll_close(sitdev, pll_idx,=0A=
+						     SIT9531X_PLL_REG_DEBUG,=0A=
+						     SIT9531X_PLL_DEBUG_LOCK);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Frozen polls after which a stalled PLL is re-selected: 20 (10 s at the=
=0A=
+ * 500 ms poll period), doubled after each such re-select up to 1280 (640 =
s).=0A=
+ */=0A=
+#define SIT9531X_RESELECT_STALL_POLLS		20=0A=
+#define SIT9531X_RESELECT_STALL_SHIFT_MAX	6=0A=
+=0A=
+/*=0A=
+ * Rewrite the table of a PLL without a reference while a listed source ha=
s=0A=
+ * signal; the write latches the active selection again. A latch restarts=
=0A=
+ * acquisition: write once on a loss of the reference, on a change of the =
best=0A=
+ * live source and after each stall. Caller must hold sitdev->multiop_lock=
.=0A=
+ */=0A=
+static void sit9531x_reselect(struct sit9531x_dev *sitdev, u8 pll_idx)=0A=
+{=0A=
+	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
+	bool repeat =3D false;=0A=
+	u16 stall;=0A=
+	u8 top;=0A=
+	int rc;=0A=
+=0A=
+	/*=0A=
+	 * A PLL on manual input select uses no priority table, and an unused=0A=
+	 * PLL, which never goes active, has no acquisition to restart.=0A=
+	 */=0A=
+	if (chan->manual_input || !chan->active || !chan->prio_mask ||=0A=
+	    chan->mode || chan->ho_release_pending || chan->table_pending)=0A=
+		return;=0A=
+=0A=
+	/*=0A=
+	 * A PLL that tracked a reference since its last latch and is frozen now=
=0A=
+	 * has lost it. The monitors may not show it: after a dropout shorter=0A=
+	 * than the poll period the best live source is the one it was.=0A=
+	 */=0A=
+	if (sit9531x_chan_tracking(chan)) {=0A=
+		chan->tracked =3D true;=0A=
+		chan->stall_polls =3D 0;=0A=
+		chan->stall_shift =3D 0;=0A=
+	} else if (chan->tracked && chan->ho_freeze) {=0A=
+		chan->tracked =3D false;=0A=
+		chan->reselect_armed =3D true;=0A=
+	}=0A=
+=0A=
+	top =3D sit9531x_prio_top_live(sitdev, chan->prio_srcs);=0A=
+	/*=0A=
+	 * A PLL that locks and loses its source between two polls is not seen=0A=
+	 * to track. It stalls when it stays frozen with the best live source=0A=
+	 * unchanged since the last latch; each re-select for a stall doubles=0A=
+	 * the count for the next one.=0A=
+	 */=0A=
+	stall =3D SIT9531X_RESELECT_STALL_POLLS << chan->stall_shift;=0A=
+	if (top !=3D chan->live_top) {=0A=
+		chan->stall_polls =3D 0;=0A=
+		chan->stall_shift =3D 0;=0A=
+	} else if (chan->ho_freeze && top !=3D SIT9531X_PRIO_SRC_NONE &&=0A=
+		   chan->stall_polls < stall && ++chan->stall_polls =3D=3D stall) {=0A=
+		chan->reselect_armed =3D true;=0A=
+		repeat =3D chan->stall_shift > 0;=0A=
+		if (chan->stall_shift < SIT9531X_RESELECT_STALL_SHIFT_MAX)=0A=
+			chan->stall_shift++;=0A=
+		else=0A=
+			chan->stall_polls =3D 0;=0A=
+	}=0A=
+=0A=
+	if (chan->reselect_armed) {=0A=
+		if (top =3D=3D SIT9531X_PRIO_SRC_NONE || !chan->ho_freeze) {=0A=
+			chan->reselect_armed =3D false;=0A=
+			chan->live_top =3D top;=0A=
+			return;=0A=
+		}=0A=
+	} else {=0A=
+		if (top =3D=3D chan->live_top)=0A=
+			return;=0A=
+		/*=0A=
+		 * Tracking is locked and not frozen; the two bits are read=0A=
+		 * independently.=0A=
+		 */=0A=
+		if (top =3D=3D SIT9531X_PRIO_SRC_NONE ||=0A=
+		    (chan->locked && !chan->ho_freeze)) {=0A=
+			chan->live_top =3D top;=0A=
+			return;=0A=
+		}=0A=
+	}=0A=
+=0A=
+	/*=0A=
+	 * A holdover the profile forces over a listed table is the profile's:=0A=
+	 * a latch would not leave it. Do not latch again and again.=0A=
+	 */=0A=
+	if (!chan->ho_kept) {=0A=
+		u8 ho;=0A=
+=0A=
+		if (sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+					 SIT9531X_PLL_REG_HO_CTRL, &ho))=0A=
+			return;=0A=
+		if (ho & BIT(SIT9531X_PLL_HO_FORCE_BIT)) {=0A=
+			chan->reselect_armed =3D false;=0A=
+			chan->live_top =3D top;=0A=
+			return;=0A=
+		}=0A=
+	}=0A=
+=0A=
+	rc =3D sit9531x_prio_table_commit(sitdev, pll_idx, chan->prio_srcs, true)=
;=0A=
+	if (rc) {=0A=
+		dev_warn_ratelimited(sitdev->dev,=0A=
+				     "PLL%c: failed to re-select a returned source: %d\n",=0A=
+				     'A' + pll_idx, rc);=0A=
+		return;=0A=
 	}=0A=
+=0A=
+	chan->reselect_armed =3D false;=0A=
+	if (repeat)=0A=
+		dev_dbg(sitdev->dev, "PLL%c: re-selecting, still frozen\n",=0A=
+			'A' + pll_idx);=0A=
+	else=0A=
+		dev_info(sitdev->dev, "PLL%c: re-selecting, a source is back\n",=0A=
+			 'A' + pll_idx);=0A=
 }=0A=
 =0A=
-static void sit9531x_dev_chan_states_update(struct sit9531x_dev *sitdev)=
=0A=
+/*=0A=
+ * Retry pending writes, then read each PLL's state; return true if any st=
ate=0A=
+ * read succeeds.=0A=
+ */=0A=
+static bool=0A=
+sit9531x_dev_chan_states_update(struct sit9531x_dev *sitdev)=0A=
 {=0A=
+	bool answered =3D false;=0A=
 	int i, rc;=0A=
 =0A=
 	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		sit9531x_table_back_retry(sitdev, i);=0A=
+		sit9531x_ho_release_retry(sitdev, i);=0A=
+		sit9531x_debug_back_retry(sitdev, i);=0A=
 		rc =3D sit9531x_chan_state_fetch(sitdev, i);=0A=
 		if (rc) {=0A=
 			sitdev->chan[i].stale =3D true;=0A=
-			dev_warn(sitdev->dev,=0A=
-				 "Failed to get PLL%c state: %d\n",=0A=
-				 'A' + i, rc);=0A=
+			dev_warn_ratelimited(sitdev->dev,=0A=
+					     "Failed to get PLL%c state: %d\n",=0A=
+					     'A' + i, rc);=0A=
+			continue;=0A=
 		}=0A=
+		answered =3D true;=0A=
+		sit9531x_reselect(sitdev, i);=0A=
 	}=0A=
+=0A=
+	sit9531x_ref_pll_mask_rebuild(sitdev);=0A=
+	sit9531x_input_off_retry(sitdev);=0A=
+=0A=
+	return answered;=0A=
 }=0A=
 =0A=
 static void sit9531x_dev_periodic_work(struct kthread_work *work)=0A=
@@ -919,6 +2025,7 @@ static void sit9531x_dev_periodic_work(struct kthread_=
work *work)=0A=
 						   work.work);=0A=
 	struct sit9531x_dpll *sitdpll;=0A=
 	bool latched;=0A=
+	bool answered;=0A=
 	int rc;=0A=
 =0A=
 	/*=0A=
@@ -943,15 +2050,21 @@ static void sit9531x_dev_periodic_work(struct kthrea=
d_work *work)=0A=
 		enable_irq(sitdev->irq);=0A=
 		dev_info(sitdev->dev, "IRQ %d enabled again\n", sitdev->irq);=0A=
 	}=0A=
-	sit9531x_dev_ref_states_update(sitdev);=0A=
-	sit9531x_dev_chan_states_update(sitdev);=0A=
+	answered =3D sit9531x_dev_ref_states_update(sitdev);=0A=
+	answered |=3D sit9531x_dev_chan_states_update(sitdev);=0A=
 	mutex_unlock(&sitdev->multiop_lock);=0A=
 =0A=
 	list_for_each_entry(sitdpll, &sitdev->dplls, list)=0A=
 		sit9531x_dpll_changes_check(sitdpll);=0A=
 =0A=
+	if (answered || !rc)=0A=
+		sitdev->poll_fails =3D 0;=0A=
+	else if (sitdev->poll_fails < SIT9531X_POLL_STRETCH_MAX)=0A=
+		sitdev->poll_fails++;=0A=
+=0A=
 	kthread_queue_delayed_work(sitdev->kworker, &sitdev->work,=0A=
-				   msecs_to_jiffies(SIT9531X_STATUS_POLL_MS));=0A=
+				   msecs_to_jiffies(SIT9531X_STATUS_POLL_MS <<=0A=
+						    sitdev->poll_fails));=0A=
 }=0A=
 =0A=
 /* At unbind the poll stops enabling the line it disabled */=0A=
@@ -1110,6 +2223,63 @@ static void sit9531x_pll_states_report(struct sit953=
1x_dev *sitdev)=0A=
 	}=0A=
 }=0A=
 =0A=
+static bool sit9531x_input_pin_is_registrable(struct sit9531x_dev *sitdev,=
=0A=
+					      u8 index)=0A=
+{=0A=
+	if (index >=3D sitdev->info->num_inputs)=0A=
+		return false;=0A=
+=0A=
+	/* The N lane of a differential pair is not a standalone input. */=0A=
+	if (sit9531x_input_is_n(index) &&=0A=
+	    sitdev->ref[index].sig_mode =3D=3D SIT9531X_MODE_DE)=0A=
+		return false;=0A=
+=0A=
+	return true;=0A=
+}=0A=
+=0A=
+/* Warn about a pin node whose reg names no registrable pin */=0A=
+static void sit9531x_pin_nodes_check(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	struct fwnode_handle *pins, *node;=0A=
+	bool found;=0A=
+	u32 reg;=0A=
+	u8 i;=0A=
+=0A=
+	pins =3D device_get_named_child_node(sitdev->dev, "input-pins");=0A=
+	fwnode_for_each_child_node(pins, node) {=0A=
+		if (fwnode_property_read_u32(node, "reg", &reg))=0A=
+			continue;=0A=
+		if (reg < sitdev->info->num_inputs &&=0A=
+		    sit9531x_input_pin_is_registrable(sitdev, reg))=0A=
+			continue;=0A=
+		dev_warn(sitdev->dev,=0A=
+			 "input-pins/%pfwP: reg %u is %s, node ignored\n",=0A=
+			 node, reg,=0A=
+			 reg < sitdev->info->num_inputs ?=0A=
+			 "the N lane of a differential pair" :=0A=
+			 "not an input lane");=0A=
+	}=0A=
+	fwnode_handle_put(pins);=0A=
+=0A=
+	pins =3D device_get_named_child_node(sitdev->dev, "output-pins");=0A=
+	fwnode_for_each_child_node(pins, node) {=0A=
+		if (fwnode_property_read_u32(node, "reg", &reg))=0A=
+			continue;=0A=
+		found =3D false;=0A=
+		for (i =3D 0; i < sitdev->info->num_outputs; i++) {=0A=
+			if (sitdev->info->clkout_map[i] =3D=3D reg) {=0A=
+				found =3D true;=0A=
+				break;=0A=
+			}=0A=
+		}=0A=
+		if (!found)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "output-pins/%pfwP: reg %u is not an output of %s, node ignored\n",=
=0A=
+				 node, reg, sitdev->info->name);=0A=
+	}=0A=
+	fwnode_handle_put(pins);=0A=
+}=0A=
+=0A=
 static int sit9531x_dev_start(struct sit9531x_dev *sitdev)=0A=
 {=0A=
 	struct sit9531x_dpll *sitdpll;=0A=
@@ -1124,6 +2294,8 @@ static int sit9531x_dev_start(struct sit9531x_dev *si=
tdev)=0A=
 	sit9531x_pll_states_report(sitdev);=0A=
 	mutex_unlock(&sitdev->multiop_lock);=0A=
 =0A=
+	sit9531x_pin_nodes_check(sitdev);=0A=
+=0A=
 	list_for_each_entry(sitdpll, &sitdev->dplls, list) {=0A=
 		rc =3D sit9531x_dpll_register(sitdpll);=0A=
 		if (rc) {=0A=
@@ -1148,6 +2320,7 @@ static int sit9531x_dev_start(struct sit9531x_dev *si=
tdev)=0A=
 static void sit9531x_dev_stop(struct sit9531x_dev *sitdev)=0A=
 {=0A=
 	struct sit9531x_dpll *sitdpll;=0A=
+	u8 i;=0A=
 =0A=
 	kthread_cancel_delayed_work_sync(&sitdev->work);=0A=
 =0A=
@@ -1155,6 +2328,44 @@ static void sit9531x_dev_stop(struct sit9531x_dev *s=
itdev)=0A=
 		if (sitdpll->dpll_dev)=0A=
 			sit9531x_dpll_unregister(sitdpll);=0A=
 	}=0A=
+=0A=
+	/*=0A=
+	 * Write back tables first: forced holdover stays set while a table=0A=
+	 * write-back is pending.=0A=
+	 */=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		sit9531x_table_back_retry(sitdev, i);=0A=
+		if (sitdev->chan[i].table_pending)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c priority table left as written, holdover kept\n",=0A=
+				 'A' + i);=0A=
+	}=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		sit9531x_ho_release_retry(sitdev, i);=0A=
+		if (sitdev->chan[i].ho_release_pending &&=0A=
+		    !sitdev->chan[i].table_pending)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c left in forced holdover\n", 'A' + i);=0A=
+		sit9531x_debug_back_retry(sitdev, i);=0A=
+		if (sitdev->chan[i].key_pending)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c left with its debug window open\n",=0A=
+				 'A' + i);=0A=
+	}=0A=
+=0A=
+	/* After the table write-back: the tables give the receiver claims */=0A=
+	sit9531x_ref_pll_mask_rebuild(sitdev);=0A=
+	sit9531x_input_off_retry(sitdev);=0A=
+	for (i =3D 0; i < sitdev->info->num_inputs; i++)=0A=
+		if (sitdev->ref[i].off_pending)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "input %u: receiver gate-off not applied at removal\n",=0A=
+				 i);=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
 }=0A=
 =0A=
 static struct sit9531x_dpll_pin *=0A=
@@ -1214,8 +2425,11 @@ static int sit9531x_dpll_pin_register(struct sit9531=
x_dpll_pin *pin,=0A=
 	}=0A=
 	dpll_pin_fwnode_set(pin->dpll_pin, props->fwnode);=0A=
 =0A=
-	rc =3D dpll_pin_register(sitdpll->dpll_dev, pin->dpll_pin,=0A=
-			       sit9531x_dpll_pin_ops_get(pin), pin);=0A=
+	/* Kept for the unregister: resume reads the select mode again */=0A=
+	pin->ops =3D sit9531x_dpll_pin_ops_get(pin);=0A=
+=0A=
+	rc =3D dpll_pin_register(sitdpll->dpll_dev, pin->dpll_pin, pin->ops,=0A=
+			       pin);=0A=
 	if (rc)=0A=
 		goto err_register;=0A=
 =0A=
@@ -1245,8 +2459,7 @@ static void sit9531x_dpll_pin_unregister(struct sit95=
31x_dpll_pin *pin)=0A=
 	 */=0A=
 	pin->dpll_pin =3D NULL;=0A=
 =0A=
-	dpll_pin_unregister(sitdpll->dpll_dev, dpll_pin,=0A=
-			    sit9531x_dpll_pin_ops_get(pin), pin);=0A=
+	dpll_pin_unregister(sitdpll->dpll_dev, dpll_pin, pin->ops, pin);=0A=
 	dpll_pin_put(dpll_pin, &pin->tracker);=0A=
 =0A=
 	fwnode_handle_put(pin->fwnode);=0A=
@@ -1285,11 +2498,15 @@ static bool sit9531x_dpll_pin_is_registrable(struct=
 sit9531x_dpll *sitdpll,=0A=
 					     enum dpll_pin_direction dir,=0A=
 					     u8 index)=0A=
 {=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+=0A=
 	if (dir !=3D DPLL_PIN_DIRECTION_INPUT)=0A=
 		return false;=0A=
 =0A=
-	return index =3D=3D SIT9531X_MAX_INPUTS &&=0A=
-	       sitdpll->dev->ocxo_feed[sitdpll->id] !=3D SIT9531X_OCXO_NONE;=0A=
+	if (index =3D=3D SIT9531X_MAX_INPUTS)=0A=
+		return sitdev->ocxo_feed[sitdpll->id] !=3D SIT9531X_OCXO_NONE;=0A=
+=0A=
+	return sit9531x_input_pin_is_registrable(sitdev, index);=0A=
 }=0A=
 =0A=
 static int sit9531x_dpll_pins_register(struct sit9531x_dpll *sitdpll)=0A=
@@ -1947,6 +3164,9 @@ static int sit9531x_resume(struct device *dev)=0A=
 	sit9531x_page_cache_drop(sitdev);=0A=
 =0A=
 	mutex_lock(&sitdev->multiop_lock);=0A=
+	/* One re-select for a source lost and restored between samples */=0A=
+	sit9531x_reselect_arm(sitdev);=0A=
+=0A=
 	/* A reloaded profile is reported before the poll clears its latches */=
=0A=
 	sit9531x_eeprom_state_report(sitdev);=0A=
 	sit9531x_ocxo_feed_check(sitdev);=0A=
@@ -1962,7 +3182,7 @@ static int sit9531x_resume(struct device *dev)=0A=
 				 i, rc);=0A=
 		else if (sitdev->ref[i * 2].sig_mode !=3D mode)=0A=
 			dev_warn(sitdev->dev,=0A=
-				 "CLKIN%u: signal mode changed over suspend\n",=0A=
+				 "CLKIN%u: signal mode changed over suspend; its pins stay as they wer=
e registered\n",=0A=
 				 i);=0A=
 	}=0A=
 	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
@@ -1972,7 +3192,7 @@ static int sit9531x_resume(struct device *dev)=0A=
 		rc =3D sit9531x_chan_select_fetch(sitdev, i);=0A=
 		if (!rc && chan->manual_input !=3D manual) {=0A=
 			dev_warn(sitdev->dev,=0A=
-				 "PLL%c: select mode changed over suspend\n",=0A=
+				 "PLL%c: select mode changed over suspend; its pins keep the callbacks=
 of the mode they were registered for; rebind the driver to manage its inpu=
ts\n",=0A=
 				 'A' + i);=0A=
 			modes_moved |=3D BIT(i);=0A=
 		}=0A=
@@ -1983,8 +3203,13 @@ static int sit9531x_resume(struct device *dev)=0A=
 				 "PLL%c: state not read on resume: %d\n",=0A=
 				 'A' + i, rc);=0A=
 			chan->stale =3D true;=0A=
+			continue;=0A=
 		}=0A=
+		/* A forced holdover over a listed table is the profile's */=0A=
+		if (!chan->table_pending && chan->prio_mask)=0A=
+			chan->ho_kept =3D false;=0A=
 	}=0A=
+	sit9531x_ref_pll_mask_rebuild(sitdev);=0A=
 	for (i =3D 0; i < sitdev->info->num_outputs; i++) {=0A=
 		struct sit9531x_out *out =3D &sitdev->out[i];=0A=
 		bool routed =3D out->routed;=0A=
diff --git a/drivers/dpll/sit9531x/core.h b/drivers/dpll/sit9531x/core.h=0A=
index 6fc524657044..e3e789cc1efb 100644=0A=
--- a/drivers/dpll/sit9531x/core.h=0A=
+++ b/drivers/dpll/sit9531x/core.h=0A=
@@ -47,8 +47,13 @@=0A=
 /* ocxo_feed: source 5 is the XO, or no source the register map defines */=
=0A=
 #define SIT9531X_OCXO_XO		0xFF=0A=
 #define SIT9531X_OCXO_NONE		0xFE=0A=
+/*=0A=
+ * Consecutive polls with no answer after which the poll period stops doub=
ling:=0A=
+ * eight periods, 4 s.=0A=
+ */=0A=
+#define SIT9531X_POLL_STRETCH_MAX	3=0A=
 =0A=
-/* selected_ref value when the active source is not a registered input */=
=0A=
+/* routed_ref value when the PLL is fed no registered input */=0A=
 #define SIT9531X_REF_INVALID		0xFF=0A=
 =0A=
 /* SiTime IEEE OUI for EUI-64 generation */=0A=
@@ -87,14 +92,31 @@ enum sit9531x_signal_mode {=0A=
  * @freq: configured frequency in Hz=0A=
  * @enabled: input receiver not forced off: Page 0x02 FORCE set with STATE=
=0A=
  *   clear turns it off; with FORCE clear the loaded configuration sets it=
=0A=
- * @pll_mask: PLLs this input feeds (bit 0 =3D PLLA)=0A=
+ * @off_pending: receiver gate-off to retry while no PLL claims the input=
=0A=
+ * @forced_on: the loaded configuration forced the receiver on (FORCE and =
STATE=0A=
+ *   set) before the driver turned it off; restored when it is turned back=
 on=0A=
+ * @off_here: this driver turned the receiver off; the poll turns it on=0A=
+ *   again when a PLL claims the input=0A=
+ * @off_force_reg: FORCE register of that force-off, for the pair mode the=
n=0A=
+ * @off_state_reg: its STATE register=0A=
+ * @pll_mask: PLLs that list this input and select by priority, or that ma=
y=0A=
+ *   use it on manual input select (bit 0 =3D PLLA)=0A=
+ * @los: clock monitor reports loss of signal=0A=
+ * @qual_fail: clock monitor reports frequency drift while the input has s=
ignal=0A=
  * @sig_mode: signal mode of the input pair, read from CLKINx_INPUT_MODE a=
t=0A=
  *   probe and on resume=0A=
  */=0A=
 struct sit9531x_ref {=0A=
 	u64		freq;=0A=
 	bool		enabled;=0A=
+	bool		off_pending;=0A=
+	bool		forced_on;=0A=
+	bool		off_here;=0A=
+	unsigned int	off_force_reg;=0A=
+	unsigned int	off_state_reg;=0A=
 	u8		pll_mask;=0A=
+	bool		los;=0A=
+	bool		qual_fail;=0A=
 	enum sit9531x_signal_mode	sig_mode;=0A=
 };=0A=
 =0A=
@@ -128,28 +150,90 @@ struct sit9531x_out {=0A=
  * @stale: last state read failed; the fields hold the previous sample and=
=0A=
  *   are not reported=0A=
  * @mode: 0 =3D sync (outer loop enabled), 1 =3D free-run=0A=
- * @selected_ref: logical index of the selected reference (INTSYNC:=0A=
- *   SIT9531X_INTSYNC_PIN_ID), or SIT9531X_REF_INVALID for a reserved code=
=0A=
+ * @routed_ref: input the device routes to the PLL, as a logical index=0A=
+ *   (INTSYNC: SIT9531X_INTSYNC_PIN_ID); SIT9531X_REF_INVALID if none=0A=
  * @inner_lol: inner loop loss of lock=0A=
  * @ho_freeze: holdover freeze active=0A=
  * @ho_valid: holdover memory holds a valid estimate=0A=
  * @manual_input: PLL uses its manual input select (pins or=0A=
  *   GPIO_INPUT_FUNC_CTRL5..8), which table writes do not change; reported=
=0A=
  *   as MANUAL=0A=
- * @prio_mask: bit per canonical source in the priority table read back=0A=
- *   from hardware=0A=
+ * @manual_ref: logical input of a manual PLL: the input it tracks or last=
=0A=
+ *   tracked, set to the register choice at probe and resume;=0A=
+ *   SIT9531X_REF_INVALID on the select pins or the indirect choice until =
the=0A=
+ *   PLL first tracks one; its receiver stays claimed for the PLL=0A=
+ * @manual_any: manual PLL whose input the driver cannot tell from the=0A=
+ *   registers (select pins or the indirect choice); every receiver stays=
=0A=
+ *   claimed for it=0A=
+ * @ho_release_pending: forced holdover not yet released=0A=
+ * @ho_kept: forced holdover left set by the driver for an empty table=0A=
+ * @live_top: highest-priority listed source with signal at the last poll,=
=0A=
+ *   or SIT9531X_PRIO_SRC_NONE; a change while the PLL tracks no source=0A=
+ *   rewrites the table=0A=
+ * @reselect_armed: the next poll rewrites the table of a PLL in holdover=
=0A=
+ *   while a listed source has signal; set at probe, on resume, when a PLL=
=0A=
+ *   that tracked a reference is found frozen and when @stall_polls reache=
s=0A=
+ *   SIT9531X_RESELECT_STALL_POLLS doubled @stall_shift times=0A=
+ * @tracked: a poll saw the PLL track a reference since its table was last=
=0A=
+ *   latched=0A=
+ * @stall_polls: polls that found the PLL frozen with @live_top unchanged=
=0A=
+ *   since its table was last latched; cleared at each latch, when a poll =
sees=0A=
+ *   the PLL track or finds @live_top changed, at probe and on resume=0A=
+ * @stall_shift: doublings of the stall count, one per re-select it arms, =
up=0A=
+ *   to SIT9531X_RESELECT_STALL_SHIFT_MAX; cleared when a poll sees the PL=
L=0A=
+ *   track, when @live_top changes, at probe and on resume=0A=
+ * @table_pending: priority table partly written or not latched; the PLL=
=0A=
+ *   stays in forced holdover=0A=
+ * @table_back: table reported and to be rewritten while @table_pending=0A=
+ * @key_pending: debug key of the PLL page not locked again=0A=
+ * @prio_srcs: cached priority table, a source code per slot=0A=
+ * @prio_last: first slot of each source plus one, 0 if absent=0A=
+ * @prio_mask: bit per canonical source in the priority table, as read or =
as=0A=
+ *   the last table write left it; while a write-back is pending, of=0A=
+ *   @table_back=0A=
+ * @lane_code: code the table last listed each canonical source by; a=0A=
+ *   differential pair may be listed by its N-lane code, and a table write=
=0A=
+ *   keeps it=0A=
+ * @lane_known: bit per canonical source that has a @lane_code=0A=
+ * @cfg_prio: configured priority of each canonical source, listed or not;=
=0A=
+ *   the table is built from it=0A=
+ * @cfg_known: bit per canonical source that has a @cfg_prio=0A=
+ * @seen_srcs: table last written or read into @cfg_prio; a read-back that=
=0A=
+ *   differs reloads @cfg_prio of the sources it lists, and the others kee=
p=0A=
+ *   theirs=0A=
+ * @seen_valid: @seen_srcs holds a table=0A=
  */=0A=
 struct sit9531x_chan {=0A=
 	bool		active;=0A=
 	bool		locked;=0A=
 	bool		stale;=0A=
 	u8		mode;=0A=
-	u8		selected_ref;=0A=
+	u8		routed_ref;=0A=
 	bool		inner_lol;=0A=
 	bool		ho_freeze;=0A=
 	bool		ho_valid;=0A=
 	bool		manual_input;=0A=
+	u8		manual_ref;=0A=
+	bool		manual_any;=0A=
+	bool		ho_release_pending;=0A=
+	bool		ho_kept;=0A=
+	u8		live_top;=0A=
+	bool		reselect_armed;=0A=
+	bool		tracked;=0A=
+	u16		stall_polls;=0A=
+	u8		stall_shift;=0A=
+	bool		table_pending;=0A=
+	u8		table_back[SIT9531X_PRIO_MAX_SLOTS];=0A=
+	bool		key_pending;=0A=
+	u8		prio_srcs[SIT9531X_PRIO_MAX_SLOTS];=0A=
+	u8		prio_last[SIT9531X_PRIO_NUM_SRC];=0A=
 	u16		prio_mask;=0A=
+	u8		lane_code[SIT9531X_PRIO_NUM_SRC];=0A=
+	u16		lane_known;=0A=
+	u8		cfg_prio[SIT9531X_PRIO_NUM_SRC];=0A=
+	u16		cfg_known;=0A=
+	u8		seen_srcs[SIT9531X_PRIO_MAX_SLOTS];=0A=
+	bool		seen_valid;=0A=
 };=0A=
 =0A=
 /*=0A=
@@ -172,6 +256,8 @@ struct sit9531x_chan {=0A=
  *   reserved code, which registers no source 5 pin=0A=
  * @kworker: poll worker=0A=
  * @work: poll work=0A=
+ * @poll_fails: consecutive failed polls, up to SIT9531X_POLL_STRETCH_MAX;=
=0A=
+ *   each doubles the period=0A=
  * @clock_id: clock identifier, from the die ID or the I2C bus and address=
=0A=
  * @clock_id_node: entry in the list of the clock ids of the bound parts=
=0A=
  * @reset_gpio: optional reset line, NULL if absent=0A=
@@ -203,6 +289,7 @@ struct sit9531x_dev {=0A=
 =0A=
 	struct kthread_worker		*kworker;=0A=
 	struct kthread_delayed_work	work;=0A=
+	u8				poll_fails;=0A=
 =0A=
 	u64			clock_id;=0A=
 	struct list_head	clock_id_node;=0A=
@@ -217,6 +304,20 @@ int sit9531x_write_u8(struct sit9531x_dev *sitdev, uns=
igned int reg,=0A=
 		      u8 val);=0A=
 int sit9531x_read_pll_u8(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
 			 u8 offset, u8 *val);=0A=
+int sit9531x_write_pll_u8(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			  u8 offset, u8 val);=0A=
+int sit9531x_update_pll_u8(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			   u8 offset, u8 mask, u8 val);=0A=
+=0A=
+int sit9531x_input_disable(struct sit9531x_dev *sitdev, u8 index);=0A=
+int sit9531x_input_enable(struct sit9531x_dev *sitdev, u8 index);=0A=
+=0A=
+bool sit9531x_input_prio_present(struct sit9531x_dev *sitdev,=0A=
+				 u8 pll_idx, u8 input_idx);=0A=
+int sit9531x_input_prio_remove(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			       u8 input_idx);=0A=
+int sit9531x_input_prio_add(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			    u8 input_idx);=0A=
 =0A=
 static inline u8 sit9531x_pll_page(u8 pll_idx)=0A=
 {=0A=
@@ -238,6 +339,17 @@ static inline bool sit9531x_input_is_n(u8 index)=0A=
 	return index & 1;=0A=
 }=0A=
 =0A=
+static inline u8 sit9531x_input_hw_src(u8 index)=0A=
+{=0A=
+	if (index =3D=3D SIT9531X_MAX_INPUTS)=0A=
+		return SIT9531X_PRIO_SRC_OCXO;=0A=
+	if (index =3D=3D SIT9531X_INTSYNC_PIN_ID)=0A=
+		return SIT9531X_PRIO_SRC_INTSYNC;=0A=
+	if (sit9531x_input_is_n(index))=0A=
+		return SIT9531X_PRIO_SRC_N_BASE + sit9531x_input_pair(index);=0A=
+	return sit9531x_input_pair(index);=0A=
+}=0A=
+=0A=
 static inline u8 sit9531x_hw_src_input(u8 src)=0A=
 {=0A=
 	if (src < SIT9531X_NUM_INPUT_PAIRS)=0A=
@@ -257,6 +369,12 @@ static inline bool sit9531x_prio_src_usable(u8 src)=0A=
 	return sit9531x_hw_src_input(src) !=3D SIT9531X_REF_INVALID;=0A=
 }=0A=
 =0A=
+static inline const struct sit9531x_ref *=0A=
+sit9531x_ref_state_get(const struct sit9531x_dev *sitdev, u8 index)=0A=
+{=0A=
+	return &sitdev->ref[index];=0A=
+}=0A=
+=0A=
 static inline const struct sit9531x_out *=0A=
 sit9531x_out_state_get(const struct sit9531x_dev *sitdev, u8 index)=0A=
 {=0A=
@@ -269,4 +387,10 @@ sit9531x_chan_state_get(const struct sit9531x_dev *sit=
dev, u8 pll_idx)=0A=
 	return &sitdev->chan[pll_idx];=0A=
 }=0A=
 =0A=
+static inline bool sit9531x_chan_tracking(const struct sit9531x_chan *chan=
)=0A=
+{=0A=
+	return chan->locked && !chan->inner_lol && !chan->mode &&=0A=
+	       !chan->ho_freeze && !chan->stale;=0A=
+}=0A=
+=0A=
 #endif /* _SIT9531X_CORE_H */=0A=
diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c=0A=
index 0e1d226776fa..2fa5c2ffe891 100644=0A=
--- a/drivers/dpll/sit9531x/dpll.c=0A=
+++ b/drivers/dpll/sit9531x/dpll.c=0A=
@@ -34,10 +34,23 @@ sit9531x_dpll_is_xo_pin(const struct sit9531x_dpll_pin =
*pin)=0A=
 	       pin->id =3D=3D SIT9531X_MAX_INPUTS;=0A=
 }=0A=
 =0A=
+/*=0A=
+ * A frozen PLL that selects by priority with an empty table is in forced=
=0A=
+ * holdover; report holdover only while its holdover memory is valid.=0A=
+ */=0A=
+static enum dpll_lock_status=0A=
+sit9531x_dpll_frozen_status(const struct sit9531x_chan *chan)=0A=
+{=0A=
+	if (!chan->manual_input && !chan->prio_mask && !chan->ho_valid)=0A=
+		return DPLL_LOCK_STATUS_UNLOCKED;=0A=
+=0A=
+	return DPLL_LOCK_STATUS_HOLDOVER;=0A=
+}=0A=
+=0A=
 /*=0A=
  * Report the lock status from the last poll: outer LOL (page 0 reg 0x06),=
 PLL=0A=
- * mode (PLL page reg 0x31), inner LOL (reg 0x92), holdover freeze (reg 0x=
0A)=0A=
- * and holdover-valid (PLL page reg 0x06).=0A=
+ * mode (PLL page reg 0x31), inner LOL (reg 0x92), holdover freeze (reg 0x=
0A),=0A=
+ * holdover-valid (PLL page reg 0x06) and priority table.=0A=
  */=0A=
 static int=0A=
 sit9531x_dpll_lock_status_get(const struct dpll_device *dpll, void *dpll_p=
riv,=0A=
@@ -82,15 +95,15 @@ sit9531x_dpll_lock_status_get(const struct dpll_device =
*dpll, void *dpll_priv,=0A=
 		 * The core reports the error detail only with an unlocked or=0A=
 		 * holdover status.=0A=
 		 */=0A=
-		*status =3D chan->ho_freeze ? DPLL_LOCK_STATUS_HOLDOVER :=0A=
+		*status =3D chan->ho_freeze ? sit9531x_dpll_frozen_status(chan) :=0A=
 					    DPLL_LOCK_STATUS_UNLOCKED;=0A=
 	} else if (chan->ho_freeze) {=0A=
 		/*=0A=
 		 * Test freeze before lock: a frozen PLL tracks no reference=0A=
 		 * whatever its outer loss-of-lock bit reads.=0A=
 		 */=0A=
-		*status =3D DPLL_LOCK_STATUS_HOLDOVER;=0A=
-	} else if (chan->locked) {=0A=
+		*status =3D sit9531x_dpll_frozen_status(chan);=0A=
+	} else if (sit9531x_chan_tracking(chan)) {=0A=
 		if (chan->ho_valid)=0A=
 			*status =3D DPLL_LOCK_STATUS_LOCKED_HO_ACQ;=0A=
 		else=0A=
@@ -165,6 +178,124 @@ const struct dpll_device_ops sit9531x_dpll_device_ops=
 =3D {=0A=
 	.supported_modes_get	=3D sit9531x_dpll_supported_modes_get,=0A=
 };=0A=
 =0A=
+/*=0A=
+ * Pin-state contract. An input is SELECTABLE while listed in this PLL's=
=0A=
+ * priority table and DISCONNECTED otherwise; CONNECTED is refused because=
 the=0A=
+ * device selects by priority. Operstate is ACTIVE when the device feeds t=
he PLL=0A=
+ * this input (chan->routed_ref), the PLL is tracking and the lane has sig=
nal;=0A=
+ * NO_SIGNAL on loss of signal; QUAL_FAILED on frequency drift; STANDBY=0A=
+ * otherwise. The input selector switches on loss of signal only, so a dri=
fting=0A=
+ * lane the PLL tracks stays ACTIVE. The routed reference is used because =
on=0A=
+ * loss of signal the device falls back to another listed source and leave=
s the=0A=
+ * selection naming the lost one. On manual input select, the selected inp=
ut is=0A=
+ * CONNECTED: the one the PLL tracks or last tracked, set to the one the s=
elect=0A=
+ * register names at probe and resume; on the select pins or the indirect=
=0A=
+ * choice, none until the PLL first tracks one. A state request is refused=
. The=0A=
+ * XO pin reads the PLL's OCXO source as an input pin does and takes no re=
quest.=0A=
+ */=0A=
+=0A=
+/* Caller must hold sitdev->multiop_lock. */=0A=
+static void=0A=
+sit9531x_dpll_selection_state_get(struct sit9531x_dev *sitdev,=0A=
+				  const struct sit9531x_dpll *sitdpll,=0A=
+				  u8 pin_id, enum dpll_pin_state *state)=0A=
+{=0A=
+	const struct sit9531x_chan *chan;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	chan =3D sit9531x_chan_state_get(sitdev, sitdpll->id);=0A=
+=0A=
+	if (chan->manual_input) {=0A=
+		if (chan->manual_ref =3D=3D pin_id)=0A=
+			*state =3D DPLL_PIN_STATE_CONNECTED;=0A=
+		else=0A=
+			*state =3D DPLL_PIN_STATE_DISCONNECTED;=0A=
+		return;=0A=
+	}=0A=
+=0A=
+	if (chan->prio_mask & BIT(sit9531x_input_hw_src(pin_id)))=0A=
+		*state =3D DPLL_PIN_STATE_SELECTABLE;=0A=
+	else=0A=
+		*state =3D DPLL_PIN_STATE_DISCONNECTED;=0A=
+}=0A=
+=0A=
+/* Caller must hold sitdev->multiop_lock. */=0A=
+static bool=0A=
+sit9531x_dpll_selection_active(struct sit9531x_dev *sitdev,=0A=
+			       const struct sit9531x_dpll *sitdpll, u8 pin_id)=0A=
+{=0A=
+	const struct sit9531x_chan *chan;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	chan =3D sit9531x_chan_state_get(sitdev, sitdpll->id);=0A=
+=0A=
+	if (chan->routed_ref !=3D pin_id || !sit9531x_chan_tracking(chan))=0A=
+		return false;=0A=
+=0A=
+	/*=0A=
+	 * Do not report a lane without signal as locked, whatever the lock bit=
=0A=
+	 * says; the PLL is about to switch away from it.=0A=
+	 */=0A=
+	if (pin_id < sitdev->info->num_inputs &&=0A=
+	    sit9531x_ref_state_get(sitdev, pin_id)->los)=0A=
+		return false;=0A=
+=0A=
+	return true;=0A=
+}=0A=
+=0A=
+/* Caller must hold sitdev->multiop_lock. */=0A=
+static void=0A=
+sit9531x_dpll_selection_operstate_get(struct sit9531x_dev *sitdev,=0A=
+				      const struct sit9531x_dpll *sitdpll,=0A=
+				      u8 pin_id,=0A=
+				      enum dpll_pin_operstate *operstate)=0A=
+{=0A=
+	const struct sit9531x_ref *ref;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (sit9531x_dpll_selection_active(sitdev, sitdpll, pin_id)) {=0A=
+		*operstate =3D DPLL_PIN_OPERSTATE_ACTIVE;=0A=
+		return;=0A=
+	}=0A=
+=0A=
+	if (pin_id < sitdev->info->num_inputs) {=0A=
+		ref =3D sit9531x_ref_state_get(sitdev, pin_id);=0A=
+		if (ref->los) {=0A=
+			*operstate =3D DPLL_PIN_OPERSTATE_NO_SIGNAL;=0A=
+			return;=0A=
+		}=0A=
+		if (ref->qual_fail) {=0A=
+			*operstate =3D DPLL_PIN_OPERSTATE_QUAL_FAILED;=0A=
+			return;=0A=
+		}=0A=
+	}=0A=
+=0A=
+	*operstate =3D DPLL_PIN_OPERSTATE_STANDBY;=0A=
+}=0A=
+=0A=
+static int=0A=
+sit9531x_dpll_input_pin_operstate_on_dpll_get(const struct dpll_pin *pin,=
=0A=
+					      void *pin_priv,=0A=
+					      const struct dpll_device *dpll,=0A=
+					      void *dpll_priv,=0A=
+					      enum dpll_pin_operstate *state,=0A=
+					      struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll_pin *dpin =3D pin_priv;=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	sit9531x_dpll_selection_operstate_get(sitdev, sitdpll, dpin->id,=0A=
+					      state);=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
 static int=0A=
 sit9531x_dpll_input_pin_direction_get(const struct dpll_pin *pin,=0A=
 				      void *pin_priv,=0A=
@@ -177,14 +308,165 @@ sit9531x_dpll_input_pin_direction_get(const struct d=
pll_pin *pin,=0A=
 	return 0;=0A=
 }=0A=
 =0A=
+static int=0A=
+sit9531x_dpll_input_pin_state_on_dpll_get(const struct dpll_pin *pin,=0A=
+					  void *pin_priv,=0A=
+					  const struct dpll_device *dpll,=0A=
+					  void *dpll_priv,=0A=
+					  enum dpll_pin_state *state,=0A=
+					  struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll_pin *dpin =3D pin_priv;=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	sit9531x_dpll_selection_state_get(sitdev, sitdpll, dpin->id, state);=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/* A PLL on manual input select takes no state or priority request */=0A=
+static int sit9531x_dpll_manual_select_refuse(struct netlink_ext_ack *exta=
ck)=0A=
+{=0A=
+	NL_SET_ERR_MSG(extack,=0A=
+		       "PLL on manual input select; the select pins or register choose i=
ts input");=0A=
+=0A=
+	return -EOPNOTSUPP;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * The input receiver is shared by all DPLLs and is switched off when=0A=
+ * ref->pll_mask becomes empty.=0A=
+ */=0A=
+static int=0A=
+sit9531x_dpll_input_pin_state_on_dpll_set(const struct dpll_pin *pin,=0A=
+					  void *pin_priv,=0A=
+					  const struct dpll_device *dpll,=0A=
+					  void *dpll_priv,=0A=
+					  enum dpll_pin_state state,=0A=
+					  struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll_pin *dpin =3D pin_priv;=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	struct sit9531x_ref *ref =3D &sitdev->ref[dpin->id];=0A=
+	u8 hw_src =3D sit9531x_input_hw_src(dpin->id);=0A=
+	u8 pll_bit =3D BIT(sitdpll->id);=0A=
+	bool enabled_here =3D false;=0A=
+	int rc;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+=0A=
+	/* Resume can find the PLL on manual select with these callbacks */=0A=
+	if (sit9531x_chan_state_get(sitdev, sitdpll->id)->manual_input) {=0A=
+		mutex_unlock(&sitdev->multiop_lock);=0A=
+		return sit9531x_dpll_manual_select_refuse(extack);=0A=
+	}=0A=
+	/* Or this lane's pair differential, which its P lane stands for */=0A=
+	if (sit9531x_input_is_n(dpin->id) &&=0A=
+	    ref->sig_mode =3D=3D SIT9531X_MODE_DE) {=0A=
+		mutex_unlock(&sitdev->multiop_lock);=0A=
+		NL_SET_ERR_MSG(extack,=0A=
+			       "Input pair is differential; use its P-lane pin");=0A=
+		return -EOPNOTSUPP;=0A=
+	}=0A=
+=0A=
+	switch (state) {=0A=
+	case DPLL_PIN_STATE_DISCONNECTED:=0A=
+		if (!sit9531x_input_prio_present(sitdev, sitdpll->id, hw_src) &&=0A=
+		    !ref->off_pending) {=0A=
+			rc =3D 0;=0A=
+			break;=0A=
+		}=0A=
+		rc =3D sit9531x_input_prio_remove(sitdev, sitdpll->id, hw_src);=0A=
+		if (rc && sit9531x_input_prio_present(sitdev, sitdpll->id,=0A=
+						      hw_src))=0A=
+			break;=0A=
+		/* The table took; the poll retries a failed holdover release */=0A=
+		rc =3D 0;=0A=
+		ref->pll_mask &=3D ~pll_bit;=0A=
+		if (!ref->pll_mask) {=0A=
+			int off_rc =3D sit9531x_input_disable(sitdev, dpin->id);=0A=
+=0A=
+			if (off_rc && !rc)=0A=
+				rc =3D off_rc;=0A=
+		}=0A=
+		break;=0A=
+	case DPLL_PIN_STATE_CONNECTED:=0A=
+		NL_SET_ERR_MSG(extack,=0A=
+			       "Device selects its reference by priority; use selectable");=0A=
+		rc =3D -EOPNOTSUPP;=0A=
+		break;=0A=
+	case DPLL_PIN_STATE_SELECTABLE:=0A=
+		/*=0A=
+		 * The receiver can be off even when this PLL already lists the=0A=
+		 * input. One just turned on may show no signal yet at the pick,=0A=
+		 * which takes it as any source without signal.=0A=
+		 */=0A=
+		if (!ref->enabled) {=0A=
+			rc =3D sit9531x_input_enable(sitdev, dpin->id);=0A=
+			if (rc)=0A=
+				break;=0A=
+			enabled_here =3D true;=0A=
+		}=0A=
+		rc =3D sit9531x_input_prio_add(sitdev, sitdpll->id, hw_src);=0A=
+		if (rc && !sit9531x_input_prio_present(sitdev, sitdpll->id,=0A=
+						       hw_src)) {=0A=
+			if (enabled_here && !ref->pll_mask)=0A=
+				sit9531x_input_disable(sitdev, dpin->id);=0A=
+			break;=0A=
+		}=0A=
+		rc =3D 0;=0A=
+		ref->pll_mask |=3D pll_bit;=0A=
+		break;=0A=
+	default:=0A=
+		rc =3D -EINVAL;=0A=
+		break;=0A=
+	}=0A=
+=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	if (rc =3D=3D -ENOSPC)=0A=
+		NL_SET_ERR_MSG(extack,=0A=
+			       "Priority table is full of unique sources on this PLL");=0A=
+	else if (rc && rc !=3D -EOPNOTSUPP && rc !=3D -EINVAL)=0A=
+		NL_SET_ERR_MSG(extack, "Failed to set input pin state");=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
 static const struct dpll_pin_ops sit9531x_dpll_input_pin_ops =3D {=0A=
 	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
+	.state_on_dpll_get	=3D sit9531x_dpll_input_pin_state_on_dpll_get,=0A=
+	.state_on_dpll_set	=3D sit9531x_dpll_input_pin_state_on_dpll_set,=0A=
+	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
 };=0A=
 =0A=
 /*=0A=
- * The XO feeds every PLL. With no reference selection until the next patc=
h,=0A=
- * it is the PLL's one pin and reads CONNECTED.=0A=
+ * For a PLL on manual input select: the select pins or register choose th=
e=0A=
+ * reference, so a state request is refused and the pin has no priority.=
=0A=
  */=0A=
+static int=0A=
+sit9531x_dpll_manual_pin_state_on_dpll_set(const struct dpll_pin *pin,=0A=
+					   void *pin_priv,=0A=
+					   const struct dpll_device *dpll,=0A=
+					   void *dpll_priv,=0A=
+					   enum dpll_pin_state state,=0A=
+					   struct netlink_ext_ack *extack)=0A=
+{=0A=
+	return sit9531x_dpll_manual_select_refuse(extack);=0A=
+}=0A=
+=0A=
+static const struct dpll_pin_ops sit9531x_dpll_input_pin_manual_ops =3D {=
=0A=
+	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
+	.state_on_dpll_get	=3D sit9531x_dpll_input_pin_state_on_dpll_get,=0A=
+	.state_on_dpll_set	=3D sit9531x_dpll_manual_pin_state_on_dpll_set,=0A=
+	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
+};=0A=
+=0A=
+/* The XO is the OCXO source of the PLL's table, reported as any input */=
=0A=
 =0A=
 static int=0A=
 sit9531x_dpll_xo_pin_state_on_dpll_get(const struct dpll_pin *pin,=0A=
@@ -194,13 +476,21 @@ sit9531x_dpll_xo_pin_state_on_dpll_get(const struct d=
pll_pin *pin,=0A=
 				       enum dpll_pin_state *state,=0A=
 				       struct netlink_ext_ack *extack)=0A=
 {=0A=
-	*state =3D DPLL_PIN_STATE_CONNECTED;=0A=
+	struct sit9531x_dpll_pin *dpin =3D pin_priv;=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	sit9531x_dpll_selection_state_get(sitdev, sitdpll, dpin->id, state);=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
 	return 0;=0A=
 }=0A=
 =0A=
 static const struct dpll_pin_ops sit9531x_dpll_xo_pin_ops =3D {=0A=
 	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
 	.state_on_dpll_get	=3D sit9531x_dpll_xo_pin_state_on_dpll_get,=0A=
+	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
 };=0A=
 =0A=
 static int=0A=
@@ -222,10 +512,15 @@ static const struct dpll_pin_ops sit9531x_dpll_output=
_pin_ops =3D {=0A=
 const struct dpll_pin_ops *=0A=
 sit9531x_dpll_pin_ops_get(const struct sit9531x_dpll_pin *pin)=0A=
 {=0A=
+	const struct sit9531x_dev *sitdev =3D pin->dpll->dev;=0A=
+=0A=
 	if (!sit9531x_dpll_is_input_pin(pin))=0A=
 		return &sit9531x_dpll_output_pin_ops;=0A=
 	if (sit9531x_dpll_is_xo_pin(pin))=0A=
 		return &sit9531x_dpll_xo_pin_ops;=0A=
+	/* As read at probe, before any pin is registered */=0A=
+	if (sit9531x_chan_state_get(sitdev, pin->dpll->id)->manual_input)=0A=
+		return &sit9531x_dpll_input_pin_manual_ops;=0A=
 	return &sit9531x_dpll_input_pin_ops;=0A=
 }=0A=
 =0A=
@@ -264,24 +559,35 @@ void sit9531x_dpll_changes_check(struct sit9531x_dpll=
 *sitdpll)=0A=
 		sitdpll->ntf_pending =3D false;=0A=
 =0A=
 	list_for_each_entry(pin, &sitdpll->pins, list) {=0A=
+		enum dpll_pin_operstate operstate;=0A=
 		const struct dpll_pin_ops *ops;=0A=
 		enum dpll_pin_state state;=0A=
 		bool changed;=0A=
 =0A=
-		/* Only references change state without a request */=0A=
-		if (!sit9531x_dpll_is_input_pin(pin) ||=0A=
-		    sit9531x_dpll_is_xo_pin(pin))=0A=
+		/*=0A=
+		 * Only references, the XO among them, change state or=0A=
+		 * operational state without a request.=0A=
+		 */=0A=
+		if (!sit9531x_dpll_is_input_pin(pin))=0A=
 			continue;=0A=
 =0A=
-		ops =3D sit9531x_dpll_pin_ops_get(pin);=0A=
+		/* The callbacks the pin was registered with */=0A=
+		ops =3D pin->ops;=0A=
 		rc =3D ops->state_on_dpll_get(pin->dpll_pin, pin,=0A=
 					    sitdpll->dpll_dev, sitdpll,=0A=
 					    &state, NULL);=0A=
 		if (rc)=0A=
 			continue;=0A=
+		rc =3D ops->operstate_on_dpll_get(pin->dpll_pin, pin,=0A=
+						sitdpll->dpll_dev, sitdpll,=0A=
+						&operstate, NULL);=0A=
+		if (rc)=0A=
+			continue;=0A=
 =0A=
-		changed =3D pin->seen && state !=3D pin->pin_state;=0A=
+		changed =3D pin->seen && (state !=3D pin->pin_state ||=0A=
+				       operstate !=3D pin->operstate);=0A=
 		pin->pin_state =3D state;=0A=
+		pin->operstate =3D operstate;=0A=
 		pin->seen =3D true;=0A=
 		if (changed) {=0A=
 			dev_dbg(sitdev->dev, "%s state changed\n", pin->label);=0A=
diff --git a/drivers/dpll/sit9531x/dpll.h b/drivers/dpll/sit9531x/dpll.h=0A=
index 773e70235bdb..3e00d7ef2868 100644=0A=
--- a/drivers/dpll/sit9531x/dpll.h=0A=
+++ b/drivers/dpll/sit9531x/dpll.h=0A=
@@ -23,12 +23,14 @@ struct sit9531x_dpll_pin {=0A=
 	struct list_head		list;=0A=
 	struct sit9531x_dpll		*dpll;=0A=
 	struct dpll_pin			*dpll_pin;=0A=
+	const struct dpll_pin_ops	*ops;	/* as registered */=0A=
 	dpll_tracker			tracker;=0A=
 	struct fwnode_handle		*fwnode;=0A=
 	char				label[8];	/* "IN0", "OUT3" */=0A=
 	enum dpll_pin_direction		dir;=0A=
 	u8				id;		/* hardware index */=0A=
 	enum dpll_pin_state		pin_state;=0A=
+	enum dpll_pin_operstate		operstate;=0A=
 	bool				seen;	/* baseline taken by the poll */=0A=
 };=0A=
 =0A=
diff --git a/drivers/dpll/sit9531x/prop.c b/drivers/dpll/sit9531x/prop.c=0A=
index 95919fce5b66..237be6bb2188 100644=0A=
--- a/drivers/dpll/sit9531x/prop.c=0A=
+++ b/drivers/dpll/sit9531x/prop.c=0A=
@@ -24,6 +24,23 @@=0A=
 /* Multiples of SIT9531X_OUT_FREQ_STEP_HZ an output runs above 800 MHz */=
=0A=
 static const u8 sit9531x_out_freq_mult[] =3D { 15, 20, 24, 30, 32, 40, 48 =
};=0A=
 =0A=
+/*=0A=
+ * An input pin is registered with all four PLLs and takes a state request=
=0A=
+ * on those found on automatic input selection at probe; the core keeps on=
e=0A=
+ * capability word per pin, so a PLL on manual select refuses with a messa=
ge.=0A=
+ */=0A=
+static u32 sit9531x_prop_input_caps(const struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	u8 i;=0A=
+=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		if (!sit9531x_chan_state_get(sitdev, i)->manual_input)=0A=
+			return DPLL_PIN_CAPABILITIES_STATE_CAN_CHANGE;=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
 static void sit9531x_input_pin_label(struct sit9531x_dev *sitdev,=0A=
 				     struct sit9531x_pin_props *props, u8 id)=0A=
 {=0A=
@@ -153,7 +170,7 @@ sit9531x_pin_props_get(struct sit9531x_dev *sitdev,=0A=
 		 */=0A=
 		props->dpll_props.type =3D DPLL_PIN_TYPE_INT_OSCILLATOR;=0A=
 		props->dpll_props.capabilities =3D=0A=
-			DPLL_PIN_CAPABILITIES_STATE_CAN_CHANGE;=0A=
+			sit9531x_prop_input_caps(sitdev);=0A=
 		curr_freq =3D 0;=0A=
 	} else if (sync_out) {=0A=
 		/* INTSYNC source: driving it is not a reference selection */=0A=
@@ -168,7 +185,7 @@ sit9531x_pin_props_get(struct sit9531x_dev *sitdev,=0A=
 	} else if (dir =3D=3D DPLL_PIN_DIRECTION_INPUT) {=0A=
 		props->dpll_props.type =3D DPLL_PIN_TYPE_EXT;=0A=
 		props->dpll_props.capabilities =3D=0A=
-			DPLL_PIN_CAPABILITIES_STATE_CAN_CHANGE;=0A=
+			sit9531x_prop_input_caps(sitdev);=0A=
 		curr_freq =3D sitdev->ref[index].freq;=0A=
 	} else {=0A=
 		props->dpll_props.type =3D DPLL_PIN_TYPE_EXT;=0A=
diff --git a/drivers/dpll/sit9531x/regs.h b/drivers/dpll/sit9531x/regs.h=0A=
index 8a86dbdb86ee..d07b78ef7ded 100644=0A=
--- a/drivers/dpll/sit9531x/regs.h=0A=
+++ b/drivers/dpll/sit9531x/regs.h=0A=
@@ -65,16 +65,31 @@=0A=
  * CLK_ACTIVESEL_PLL.=0A=
  */=0A=
 #define SIT9531X_PRIO_MAX_SLOTS		11=0A=
+/* Number of source encodings (0-11), unrelated to the slot count */=0A=
+#define SIT9531X_PRIO_NUM_SRC		12=0A=
 #define SIT9531X_PRIO_NIBBLE_MASK		0x0F=0A=
 #define SIT9531X_PRIO_HI_SHIFT		4=0A=
+/* Codes 4 and 11 both mean no source; the driver writes 4 to empty a slot=
. */=0A=
+#define SIT9531X_PRIO_SRC_NONE			4=0A=
 #define SIT9531X_PRIO_SRC_OCXO		5=0A=
 #define SIT9531X_PRIO_SRC_INTSYNC		6=0A=
 #define SIT9531X_PRIO_SRC_N_BASE		7=0A=
+=0A=
 /*=0A=
- * Low nibble of the last priority register: CLK_ACTIVESEL_PLL, the PLL's =
active=0A=
- * reference, in the same encoding.=0A=
+ * PRG_Directives_GENERIC_0; every page has a copy at offset 0x0F:=0A=
+ *   bit 6  proceed from the PRG_CMD state to loop lock / active state=0A=
+ *   bit 4  copy the written values into the active NVM bank=0A=
+ *   bit 3  read the efuse into the volatile registers=0A=
+ *   bit 2  program the efuse (the driver never issues it)=0A=
+ *   bit 1  small change update=0A=
+ *   bit 0  escape to the PRG_CMD state=0A=
  */=0A=
-#define SIT9531X_PRIO_ACTIVESEL_OFF		5=0A=
+#define SIT9531X_REG_GLOBAL_UPDATE		SIT9531X_REG(0x00, 0x0F)=0A=
+#define SIT9531X_SMALL_UPDATE_CMD		0x02=0A=
+=0A=
+/* PLL holdover control (PLL page offset) */=0A=
+#define SIT9531X_PLL_REG_HO_CTRL		0x6F=0A=
+#define SIT9531X_PLL_HO_FORCE_BIT		4=0A=
 =0A=
 /* One bit per input PAIR (bit 0 =3D CLKIN0, ..., bit 3 =3D CLKIN3) */=0A=
 #define SIT9531X_REG_IN_DE_FORCE		SIT9531X_REG(0x02, 0xE8)=0A=
@@ -142,6 +157,29 @@=0A=
 =0A=
 #define SIT9531X_PLL_STATUS_OUTER_DIS	BIT(5)=0A=
 =0A=
+/*=0A=
+ * Writing the key unlocks the page's debug registers; writing zero locks =
them.=0A=
+ */=0A=
+#define SIT9531X_PLL_REG_DEBUG		0xBD=0A=
+#define SIT9531X_PLL_DEBUG_UNLOCK		0xC3=0A=
+#define SIT9531X_PLL_DEBUG_LOCK			0x00=0A=
+=0A=
+/*=0A=
+ * The address register selects the block the data register reports. A dat=
a read=0A=
+ * returns what the previous read latched; the documented procedures read =
it=0A=
+ * three times.=0A=
+ */=0A=
+#define SIT9531X_PLL_REG_DBG_STATUS_ADDR	0xD1=0A=
+#define SIT9531X_PLL_REG_DBG_STATUS_DATA	0xD0=0A=
+#define SIT9531X_DBG_STATUS_READS		3=0A=
+=0A=
+/*=0A=
+ * Low nibble: the source the input subsystem routes to the PLL, in the=0A=
+ * priority-table encoding.=0A=
+ */=0A=
+#define SIT9531X_DBG_STATUS_ROUTED_SRC	0xB0=0A=
+#define SIT9531X_DBG_ROUTED_SRC_MASK		GENMASK(3, 0)=0A=
+=0A=
 /*=0A=
  * PLL_CONFIG1F_PLL bit 6: manual active select, no priority arbitration. =
The=0A=
  * register is GUI generated; the driver only reads it.=0A=
@@ -159,9 +197,11 @@=0A=
 /*=0A=
  * GPIO_INPUT_FUNC_CTRL5..8, one per PLL: with bit 4 set the manual input =
is the=0A=
  * low nibble, otherwise the input-select pins. Bit 6 enables the indirect=
=0A=
- * choice and bit 5 picks active or spare; the driver does not decode them=
.=0A=
+ * choice and bit 5 picks active or spare; the driver does not decode them=
 and=0A=
+ * takes the input of a PLL on the pins or on the indirect choice as unkno=
wn.=0A=
  */=0A=
 #define SIT9531X_REG_MAN_IN_SEL(_pll)	SIT9531X_REG(0x00, 0xE8 + (_pll))=0A=
+#define SIT9531X_MAN_IN_SEL_INDIRECT		BIT(6)=0A=
 #define SIT9531X_MAN_IN_SEL_FROM_REG		BIT(4)=0A=
 #define SIT9531X_MAN_IN_SEL_MASK		GENMASK(3, 0)=0A=
 =0A=
@@ -172,6 +212,17 @@=0A=
 #define SIT9531X_PLL_REG_STATUS_1		0x06=0A=
 #define SIT9531X_PLL_STATUS_1_HO_VALID	BIT(2)=0A=
 =0A=
+/*=0A=
+ * Clock monitor status, one nibble per input lane; the lower-numbered inp=
ut of=0A=
+ * each register is in the low nibble.=0A=
+ */=0A=
+#define SIT9531X_CLKMON_P_STATUS_01		SIT9531X_REG(0x06, 0x02)=0A=
+#define SIT9531X_CLKMON_P_STATUS_23		SIT9531X_REG(0x06, 0x06)=0A=
+#define SIT9531X_CLKMON_N_STATUS_01		SIT9531X_REG(0x06, 0x92)=0A=
+#define SIT9531X_CLKMON_N_STATUS_23		SIT9531X_REG(0x06, 0x96)=0A=
+#define SIT9531X_CLKMON_FINE_DRIFT		BIT(0)=0A=
+#define SIT9531X_CLKMON_COARSE_DRIFT		BIT(1)=0A=
+#define SIT9531X_CLKMON_LOSS			BIT(2)=0A=
 #define SIT9531X_CLKMON_P_NOTIF_01		SIT9531X_REG(0x06, 0x03)=0A=
 #define SIT9531X_CLKMON_P_NOTIF_23		SIT9531X_REG(0x06, 0x07)=0A=
 =0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
