Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796900957;
	b=RjFtE5OnvZA6S52cV7fyGAaeLuqfhIAL/hB2SVNd+6f3MYAUV42DWT4boW+MJaVpulrG
	 W19sab/etxsPMIKml+R5b6nKoID7URbBiz3cqMCtyibnhBQLwBnRG654rsxVTIZisroco
	 /664QnwcWFb3INLetzu5D1CB70yyZ0EknL6jN1ZZ8GzdUodFa7Br4RgNTaJqc+V/DnXDa
	 yZyAztJXvZwZrV9LkDFVh+eLgqHwlxFr/zBt0P3LfOPnGN2SpB8G6lcut5yvNY5nIP+qU
	 NU81VUdpMtDFi/xcC6iJrj8ecLWJ/Oby3fB9gn9KbFlygCccV5za5xikXhHeN4JFDPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900957;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-exchange-messagesentrepresentingtype:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=xQre9bbYUpbWcA+whamPXbxnrCU6DvxaldXrTNjLWUY=;
	b=dQCmPc+eT5+KPm9jF7o1ZHTbl5SiEBZhYnFmMtfXjaJQCK1/YFoWPRuMZdeivxnw81Iy
	 hY+umWdZETymR6w17PDH7D79TkpijApW9ainPJWQJmJZkjo5cCqubPL6T2JT+Syq/lBsE
	 OiL9p38ds38GE7F113yqw6OqougniQNrFmKtV9ev3GOQzOL1HS3AFaxgGERvPwMlxuXhT
	 Inu/9U4MBDWdIu/6H/b7KTV9ofr0DzPMqs+UmLX0chue9hRQlM9lm6IAjBJOd25SxKakI
	 YrQVSHyHWTZcyIOXVvZ+Wv3KtPt+f5OwlmkwEHEsncz33bAWiSiglccQ3VFUqRTJK6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=VKuIO67D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.23.37
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azolkn19012037.outbound.protection.outlook.com [52.103.23.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E50606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=VKuIO67D
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gvmwsXeKCTSWNT73pj4Jkek7RkNI3KhZjPhaHPTgx3m1lKCdEI/AbZlOMiLG12HHusAaRgmCOoOrcqVZXNkFKUEYuxkbOL+KJiNUitLjYFKDTO+oRRmBgx2J1bXS96Qjoel3ppc9WWE2u2eLlIGOcGyglX6+zgW3Tc117Uz6F+IssZXr2lywcymayTVpYPRWxsOh50ah2F8BBfLNMuuNCYNrhA3W4V9nkJq1bsEXogT38+A1B1uiUgwUN4Jbp3d30J5/2WccNN8fiGoEOYthe39ChbMrAzK8IDm47dESCiMBb5saenuGbPynEvnx9fJWYqwS+178f7yuwdBcgTyoZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xQre9bbYUpbWcA+whamPXbxnrCU6DvxaldXrTNjLWUY=;
 b=LXefTWPUre5BKQ0iIkQH9APpBGOSNcqUKF4cZfBj/LYkXk3YsjB+bNg0FbN3vzaqDrRyiZ81wN5cjVa1yWsKbNOJkmIxpSNZkzy8mXMN2hYOd8iaYW5XBH46iLTROw1lud3jfs96sQk/rvNbfFtSbf61aDs5uqPzqFyPE0OmVhQ9/dTvuB/MswQWq587YumvIp/lTZmzruMZ8IJb0ONqAsNtPiB3+JNFioFLdNDzWTm6m5m7oBLQmUleIaqeFkTQucqvEUOn/f934R5OIIOKO+uKWEl+wEWXF8JDxrr9zxQwjLLiPY717WYVvrgO9twt5aC5VxNG+H4adS1YPxITqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xQre9bbYUpbWcA+whamPXbxnrCU6DvxaldXrTNjLWUY=;
 b=VKuIO67DomFuLJfCyUIpYhtzmYC1QDENAYvXo1LTWsEkOca6o6FtP0wmpn2SS3ZxyXGf04+PhCLtd0AwgoJ+5FOQXzkYpDw0SobRf/RlUeXeqKrHN9a7rW317OwFwlp6CC0ACt7MH8r51W5tmutiHWOx+TPX3MYLtICXx4RnM6G/0kDbsgg/OX3vGceY5G8KCShAbc+imO9ArfKLIcEGZyLGIW7b94lFmiAdBa3fP8uWw4HaAdD1ULrvxee/IarlJbWH7/SGDIdVB7vvkqsuU8OenTXFpwaw/D33IIVJ5lmL1hcPSmLx9WpE6/MfEhJS4fs25PsQ9/xeg/FjobMNDw==
Received: from CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM (2603:10b6:930:29::14)
 by IA2P221MB1327.NAMP221.PROD.OUTLOOK.COM (2603:10b6:208:4b6::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 11:09:14 +0000
Received: from CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM
 ([fe80::bde4:f456:ea01:16a2]) by CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM
 ([fe80::bde4:f456:ea01:16a2%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 11:09:14 +0000
From: James Buck <jbuck2005.linux@outlook.com>
To: Usama Arif <usama.arif@linux.dev>, Chen Yu <yu.c.chen@intel.com>
CC: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	"aghav@meta.com" <aghav@meta.com>, K Prateek Nayak <kprateek.nayak@amd.com>,
	Vincent Guittot <vincent.guittot@linaro.org>, Andrea Righi
	<arighi@nvidia.com>, Christian Loehle <christian.loehle@arm.com>, Tim Chen
	<tim.c.chen@intel.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC
 system
Thread-Topic: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC
 system
Thread-Index: AQHdgKScGqb5hZsMBkmXRI1+ZcdjtLdJ290AgAxOlIc=
Date: Thu, 10 Dec 2026 11:09:14 +0000
Message-ID:
 <CY5P221MB09263ACC71FC8514EDCD0243BD542@CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM>
References: <20261130081607.3814336-1-yu.c.chen@intel.com>
 <20261202150534.4049760-1-usama.arif@linux.dev>
In-Reply-To: <20261202150534.4049760-1-usama.arif@linux.dev>
Accept-Language: en-CA, en-US
Content-Language: en-CA
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY5P221MB0926:EE_|IA2P221MB1327:EE_
x-ms-office365-filtering-correlation-id: 72829974-e9c9-4e78-7dc4-08df56ae069b
x-ms-exchange-slblob-mailprops:
 ZILSnhm0P3mCYd7/icPJlj+s+m08RC6k6fkGQdetvA/JOTP8tBke5tJjvpvdsQgk8ep2u/rAuqpEtoIxWc6IlHIuMy8c1MZM7U8KPg2v/4JbhnoEqxnGk2HvLscgPWF6rhP/GeJZJPQLxYV3Hr9ee/xqMg6L8dm/OJb1h7emSokiGuYIzcwLvjyGAD8AdgDRQwFcv9Y32ZZ/KexJs6hJH5grCvwsVSrg7fHEvENqe794k1VAsjCMsvGBJxwiRLNIfP4EZWgJsoBe8hYt/2OH0kipdJQUxF7GXOmT5xnBGc2kKa/sudfoTuKbYNHE1niR385IH2hdWTID1cfEFZyOnH5OMHVqlfQBynBJSsQDSJsCh/zKlH8yEHw9BaDGvsynf+kTuzgc512uE1RlFOtdcsW4IGMNRdF9YmJKl8xXnFca/StWrbYol6k0rig4aMu1NM2u9DLCmwnM1K9TQT71wm/7hmnX50NHcE9K3aNMJx3Qlzrgm81J5Rke4ap9Fg7M38TRNmjVqp4L0qM7O+YGmEL7UW28xd/dawO3ke1548OCu9cP2zAaIp7+ZLAmg7dZ2wwMUye8ry9vR4MethXonSWA2E/VNeqhUZQ4Ir+wAYZmkUtpXZ7nArI84i1NFD4WugfQj+QN494GBfoMbr7Zulbn0pD52abZs3Efb7lil78nCh6w5lSLe3WzdX3XJzT139EeHCIO4Q783Nux3m3q8qa6x/ZVXwrZ9mXY2jMp6Rqeb2Kuj+cMsMgNpsiFLP7TIX2McNtEPh8G05Irw8zVzC5DJ/yPjblo
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|24021099003|15030799006|8062599012|25010399006|19110799012|31061999003|37011999003|4140399003|8060799015|13031999006|51005399006|18061999006|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?994aVxNvoWeEHQrtJkPqvynFC4KFNSFXYlNcH0v6YcMUHk4QU4hp0hoqSq?=
 =?iso-8859-1?Q?myGZw4gFI/trHEcXrbaJeNZbADauZIkHOkh9246EP6g/eh6wVB13J6SAu2?=
 =?iso-8859-1?Q?TOt9TuLxoddUqXLuo1JwFvQl1Gcg3KudIry1E1bR9b+Ge308Qi08JEjWek?=
 =?iso-8859-1?Q?l6QqbgjP3s/F2v+cQ6rmpwo0S9PMozpaMh7/V1guaThIFM1nOCSLqVAagK?=
 =?iso-8859-1?Q?FydIJXPV1Ypj0o1gvQ1sFA1x/Gm7u+x0U2xda6oDYabBZPrR2ihd1MVNmu?=
 =?iso-8859-1?Q?lxvD41RsFVaLUJxwJYwyCXlLKo3ElK9/ef3Bplv4LY0Lo0pYSCbTmZPJBO?=
 =?iso-8859-1?Q?uQfElJWvkMZBMR5c4TU/TBYs4njBWrQ8Gclu+WQEmDbMoE7iw5iSyEo7Rn?=
 =?iso-8859-1?Q?vGKzaW3+nhbtAIZiEAFVoLdFRodyubdLw9kH+rDWN4IQYNnnr8MLOS9dtA?=
 =?iso-8859-1?Q?XNsGE08VXICsK7BCsddnDtKtDP9JKUaH6+jbl0SiVDMZPMM87MYW3iLj4i?=
 =?iso-8859-1?Q?MsrSFv+yIdi+KPxsJ8h6Vkruu7sQHrnRbg4ddvkysIYsgE93nqpapILdlM?=
 =?iso-8859-1?Q?cFGhw9EJbkY/CGu/g0VAuUO/k0R6jD8Hwc9S8Xa0S+GdDRU9rJMDmgZ4rb?=
 =?iso-8859-1?Q?brkSLLCQ8RZ1CYM2JEwb+rF8hPUtZbQvNoVVZkpGx7ms4ZZ7m6av8KU4sE?=
 =?iso-8859-1?Q?lSind1Sxjqxy7ZU+Y0NpfMEHMoUAABUSYP6Qi8cOLVsN5uWhADQr5JWlVn?=
 =?iso-8859-1?Q?Vms1JW65eMLqpYK0koSISXiWtSl08JXGrWf3pVKTEAvrusom0IIDyt1S04?=
 =?iso-8859-1?Q?wopmdpyjbh4FResIOkFbABemFkoU5A0mXa7JOHM6IDmwdUCHZCeOL0iu7O?=
 =?iso-8859-1?Q?x6QBarvOiKRDhZ+njDzvyTCKGch08lWHLKTx96ykfRx59B4XYCl8QNeLky?=
 =?iso-8859-1?Q?urjaoB9I/tKMtvdGKDRWf4rFa8coHV5jZf6CGGCkzFmNqUy8J5wdsYDcLX?=
 =?iso-8859-1?Q?x044t9LbQCzvVY2MUks9bReZ+V2Znue3nmSVkN1fXRs9dCYN3OZMH4HtiB?=
 =?iso-8859-1?Q?8iDO6sT+LO6iC9iMSDm6K2BudeUpfdAvpB3uOvkVAafD?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?kN/Zw28RlwZ09E9q3VOHxU71QU0do/Kc9B0ZWan82y8aI1rI2AregxxC1H?=
 =?iso-8859-1?Q?4vx3ggQWtcNbDGrGuGGQppU76uZcYUTE5is/dzsXFrCIFu7RCxHu5kDlig?=
 =?iso-8859-1?Q?IkCqwZcYu8ZoWkGIkGo73uQAOXxchsMcmOd5LyEgPqF0QNakkYoRURMacP?=
 =?iso-8859-1?Q?+cBUgWk4anW3N+ZjjVA3yjtzRFM6y6ehihfUCNww8ezLZjlhgEMMnFxrHh?=
 =?iso-8859-1?Q?Act4KpNItAJ4m1kGVYhBsbenBDgjkJJxjA84RkGxiAvf7bAi01Zumeo+UU?=
 =?iso-8859-1?Q?Pw5GKDjm3VkjpY/uKQnyRGy5UNiHIuGLxmugJ2eS+umIdjg13g9T14PMjt?=
 =?iso-8859-1?Q?cGsgkh4MFEVWI3FPJ83QZrBwNy27shT1os4ypt6v8QnSzMonnXE2kvhQ6/?=
 =?iso-8859-1?Q?yZJhXfWhuveJDZPpnUBGi356uDVypuVY37La+Js8VCRnZjhk7doiR4YuWf?=
 =?iso-8859-1?Q?VIU/WHcnuftufLkCPdhaGmkAb5lIFEdbkH+pPlgwz2GhJROFx8uI4eg+XL?=
 =?iso-8859-1?Q?9q17Vr23CxMjT9spoZuEk1USpJnD42SclBXvgnJdZ/4XeSSSwMyYd8iMYM?=
 =?iso-8859-1?Q?XtQVCGa/u8rI9Jze1bCYxyxn7dyyAKJbQwzZacF9/+KMp5qFobZ61plJOu?=
 =?iso-8859-1?Q?QKT1TP73WrVv741TxQmaVD6WJUumur6LHMRmgZ+4dkQ1mw+ALAqZ676kWQ?=
 =?iso-8859-1?Q?kcIwoqprfuSWfQUaZPVb0oIAHYB1VRiW+f7w24X3BO3KXy99/gjIE8FDGD?=
 =?iso-8859-1?Q?y8T/4tL+pgEBLTq8cAPaK70/nunMGFpwEJw9h8uVEt21NIAMppG4YGSTte?=
 =?iso-8859-1?Q?1TFvaOHS8I4ydQm9amwwyR7oQqwUBRVK8CDIihTL02KtZD3BOSNv8UNZy9?=
 =?iso-8859-1?Q?nBLPYFVWTQLzr0TRE8303MnRcCKFLvDRRrVL6zUrZffGOEmDKR9c1abGYJ?=
 =?iso-8859-1?Q?3Puga4k1IYyEmSs7QBpgOxaqRpTHr2pVY8ptiIfjgDcwCZ8NrhtB4a2pjZ?=
 =?iso-8859-1?Q?mtctxs4aIVhcPNB0uRVTK2w0yMBgcPm/NauA8efjqJs1YK2Pe0hl0n5mAG?=
 =?iso-8859-1?Q?Pgf7h24mJ8LLn6NMdBn2E+FOBKsiG2Mdyn8eGAq0ne5DXUcvVsTG6Fm5xj?=
 =?iso-8859-1?Q?KMx95DxlSNVcx7b8YfXdLv+JswdF7oXiX+N2P7HLMzC4UEiNx0FSFZW9ZM?=
 =?iso-8859-1?Q?NaC/GxDcGo48s9fksUeSnB2jOkvk8D5YmJE7wxuV8heCCqDMH7RX5XZaRC?=
 =?iso-8859-1?Q?uKC1Gw2UBf30U8yTfqamrKyrBUseZlrrn+oZbnxGFG7tm03R/4AKa9/XYK?=
 =?iso-8859-1?Q?pGkDmh0h9IJdPMgkcpqlfdFwLFTViDjqyzCPK+gvpKqOSMTfyuagD6HrOF?=
 =?iso-8859-1?Q?WPUhePnFPN2VEmpPYDZd9ggCXf7wa0bNNvD08eEXEIggx3flDXMKs=3D?=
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 72829974-e9c9-4e78-7dc4-08df56ae069b
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 11:09:14.4655
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA2P221MB1327

On Wed, Dec 09, 2026, Chen Yu wrote:=0A=
> The patch looks OK to me, as the impact of this change is minor and=0A=
> is restricted to !SMT && ASYM CPUs. One minor question is that, on an=0A=
> SMT system, an idle core is a precious resource because adjacent SMT=0A=
> siblings are all idle, and SIS tries its best to find it. While on a=0A=
> !SMT system, an idle CPU might not look so attractive(on large=0A=
> servers), so launching the full scan once an idle CPU is found might=0A=
> cause the full scan to always happen on a 72-CPU system - the more=0A=
> CPUs there are, the higher the chance that has_idle_cores is true.=0A=
> The strategy to skip SIS_UTIL is OK for work-conservative workloads.=0A=
>=0A=
> Previously I thought maybe considering the number of idle CPUs to=0A=
> give it a lower scan limit might be more flexible[1]. But if other=0A=
> workloads work fine with your patch on Grace, I would endorse your=0A=
> proposal=0A=
=0A=
Hi Usama, Chen Yu,=0A=
=0A=
Here is an "other workloads" data point from the small end. I tested=0A=
Usama's RFC on my Orange Pi 6 (CIX P1: 12 CPUs in one LLC, no SMT,=0A=
A720 + A520 with asymmetric capacity), so it takes the new path. The=0A=
base is 7.3.8 with Chen Yu's small-LLC patch applied, and the RFC is=0A=
the only difference between the two kernels. I ran them in A-B-A order=0A=
on the same board, with the same firmware, cooling and config, and=0A=
SIS_UTIL left on.=0A=
=0A=
I found no regression, and also no measurable gain.=0A=
Parallel kernel module relink (make -j6 on all 12 CPUs, schedutil):=0A=
  =0A=
base   20 runs  mean 341.1 s  sd 3.1=0A=
+RFC   20 runs  mean 340.4 s  sd 3.9   (-0.2%, noise)=0A=
base   5 runs   mean 338.2 s  sd 3.3   (repeat, no drift)=0A=
=0A=
Mixed load (module relink + Vulkan + stress-ng vm + NPU, performance=0A=
governor):=0A=
  =0A=
base   12 runs  mean 399.8 s  sd 1.0=0A=
+RFC   12 runs  mean 399.0 s  sd 1.1   (-0.2%)=0A=
=0A=
llama.cpp llama-bench on the CPU (Qwen2.5 1.5B Q4_K_M, 8 threads),=0A=
the workload where I first saw the SIS_UTIL regression, range of=0A=
3 runs in t/s:=0A=
                       =0A=
               pp512         tg128=0A=
base                           121.5-121.6   35.4-35.7=0A=
base  NO_SIS_UTIL    121.0-121.5   35.5-35.6=0A=
+RFC                          121.4-122.1   35.2-35.6=0A=
+RFC  NO_SIS_UTIL    120.7-121.6   35.4-35.7=0A=
=0A=
All runs passed on both kernels. The +RFC kernel showed no warnings,=0A=
RCU stalls or lockups in 3.5 hours under load.=0A=
=0A=
On Chen Yu's question about the full scan: the mixed load keeps all=0A=
12 CPUs busy, with CPUs going idle and waking all the time, which is=0A=
where the hint would most often send a full scan past the SIS_UTIL=0A=
limit. I saw no cost there. But a full scan of 12 CPUs is cheap, so=0A=
this says nothing about how often the full scan would fire on a=0A=
72-CPU Grace, or what it would cost there. That still needs Usama's=0A=
production numbers.=0A=
=0A=
So this doesn't confirm the Grace result, but on a small !SMT asym=0A=
system the patch does no harm.=0A=
=0A=
Tested-by: James Buck jbuck2005.linux@outlook.com=0A=
=0A=
Thanks,=0A=
James=0A=
