Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634424;
	b=b1QbNmB8B/fegnwi+6artnJYyMeaamMc+J+OXbhODKpn7a/QuZxJntDO9hvPupYhkYFI
	 gqmWyXNM/8pmHlX2Xj5fncYQozfJPai7vOgC/S6Dp5+3ltPAgF7Im7oPd7hneYKq2oBlw
	 1PIsUOoXVZDIZ3ZnXzqls34QD+2kIUdNwwCF6PO+vo+g4GiwKchYMA6LCFa3UV/Occ68c
	 iBi/j5fe1MV/eCTk0QXRkH6mHLeDZDI9efjHLyVpO0fBgiqZ00ycpo5LeU2Jm8reiDF4k
	 yac2bzEEC3cx3J1Pof/mKCaLxXCTHlE8m0f+SJ5lvNK2zqIA1YuHWlmNcdRnB1jtSmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634424;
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
	bh=J0mNuyastS0iHN3Sn4hvKTgODWimGMsFtUDSkCl3YCA=;
	b=vp1T1C2+J3jyYHT5bGdcXGX6Upo7jS5omT8ge5f0e64GMVuu3kpzsuBi4G1nFG+IhthH
	 kMvHpEtdFDEzZXtmfj7x0WanaAvLFqAE5qRJ76D+NtEYVp1MLoRDw4EQcjfZ1i+ZUyRpg
	 w6bndt6X45/rAWeonOt7ZKtHtDvH+RpTXDH92CKKlVuVkZbwwf04NAWEuPAPHqLuBxHMR
	 k5n4EZBda/E3tUxvfQ4mq8FEoziSNQ3ckwwKOBKt/Xi0C6hqx0dK3OTFNc51VaPnSlV9K
	 z5KKIN7aniSxywb7innSUO9zxMRK1MSBt3Ox2UFdl3GcUkTX2XW6zlE2iVjA10yWWpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=lvLOUbaA;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=M8+jw5CB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A971606A68D;
	Fri, 18 Dec 2026 22:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A971606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=lvLOUbaA;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=M8+jw5CB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=J0mNuyastS0iHN3Sn4hvKTgODWimGMsFtUDSkCl3YCA=;
 b=lvLOUbaAClUP2pZemaoJvev6Z7A50pDlsLEmSjssdB8XkKdtyavrGVsjHHhJ7g2p1GbSLnq/MYpyL1BMEtsGHei5tpyttyxr1jGjTZl6QEAfE+67OwzDrxSIh/UrJBG4zVIPs2t1TSXWDS54m9n+7Z372XaF2k2q/V3Kh4H0lki42NJblN/dYN3XQWONv/sdlAEFG9nKkDu+KE35vd+cWMm11Z9Ac+3pWFw7MNLFD04ZajDo3oBP9o5yY2BpKE6MiO+u/G/vXwk5GnPjNb9ekkVIMU4AXltwYpHBDjqvlkr7HYdlGjCKjUy4IWXCl6hmbb6jpLmgqhZygSIigvS59g==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022089.outbound.protection.outlook.com [52.101.43.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 3229C100064;
	Fri, 18 Dec 2026 22:53:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZHQNIIokgXkQ7nmlDmos8QHngdLe3nQ2dMorERa3pw+Jh6R2DxZcTusCJY0RU51b48N16XvvPv8jddmGbkI6rAgvCGzBHEpF+l2+kA+VVmb3eUfqCEypg81qPCwX7hDOIQxSk3YOZXsZ+Bi/xr0zxxkK5akXZxudU0Hz8QFf0qZlAa+wskfAf02K9AXpkqSaCKOKA6YFt4x6uVtoLb7VE9lMRDo7UgNeZbo516KToXTJzhdkpBmwyXgZxe8Xq/uM8KnWKm2tXHkvQYBewHDSR1ySqvoa1YIRAtYsSByCpOeGTfNEfqNCopO1LSx8hxzSmwp2mgbUnKmj85KTKZC1Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J0mNuyastS0iHN3Sn4hvKTgODWimGMsFtUDSkCl3YCA=;
 b=GkxIQfdAslIQWkxc5fXjeE9/gVs3shM/gTHlqgP6Q2Vfud3AYF8Oo5Tn9sR4fgw8US9Zsjss50aZcW8vIyk0K0urx+My0cA9zQpySFvZoVI1y1//KGNq6795g2sI9Zms6BVVe5/NumwBKaecDFIlsjm9Q9DTurUYZ5wSG+qB3U8t/7Ujss2HNewP4KoWoQwMtbZuHtlIIDakBHCsOpHW9rR+yUd/fikoWzjTUAvP0EhZo33+OGVVjWV+dER78gaPqRSU9UZvZwWFlvJkH1GcVdfTZFk6e2fW22Zo14XTVkANvEa6nNNd4SYT0+pmsaLSDI4HB7LFLiPq7c+z/+x8ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J0mNuyastS0iHN3Sn4hvKTgODWimGMsFtUDSkCl3YCA=;
 b=M8+jw5CB3hctcBjI+PSc3bX18cQYHN7KFKDSE8QMT5aFqdapR3oAR6sPcEOXd2JQ471N7szHXPnNifLlMA17iFZNi2KFYnV2wvKwRV4SPq2S9wCQjY6ydjlODSNv7jGBaXelurVambozfln6UNmbmArfd7jXf1M/MRYW/5gOnlKyFDr8MJ0ZHC8lB2DZFfba+V+dfftk3kwBtVTpKSHgIEzUwUh/6HMVjXstAo2pm/7qm01zKhitO7WNReMpEnDu3AFdETybGY5t5TKBws1TgtIbTSeuHq8m1kxZcMJLJ55ForYkFF3fdVIUIVSndJWXF5pL0c0QNyfsGlhc2dSJZg==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by DS7PR20MB4901.namprd20.prod.outlook.com
 (2603:10b6:8:97::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.9; Fri, 18 Dec
 2026 22:53:33 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:53:33 +0000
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
Subject: Re: [PATCH net-next v18 08/13] dpll: sit9531x: add support to get and
 set priority on input pins
Thread-Topic: [PATCH net-next v18 08/13] dpll: sit9531x: add support to get
 and set priority on input pins
Thread-Index: AQHdicHID0SkLEegfkScOeYfFVNVjLdaKhEAgAlHlwA=
Date: Fri, 18 Dec 2026 22:53:33 +0000
Message-ID: <20261218225328.60623-5-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-9-arouhi@sitime.com>
 <179712425013.3136.11361322313469489966@kernel.org>
In-Reply-To: <179712425013.3136.11361322313469489966@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|DS7PR20MB4901:EE_
x-ms-office365-filtering-correlation-id: 9eedca42-a1a9-4c83-9b2c-08df5d59be23
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|4143699003|261009223027099003|38070700021|18002099003|22082099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 i2Fc518HfKHd2uKnAQBK3ClGBOecK0QJAOlxvVfJ5IhaunaqdI9lT6ozBaxr+0bA7tjoy7AHLTwqm1UwZD3/B+GRpSsHbm45CnbAW8qFXKdnjj/zIKQJY20ZQCp9qJ3jq5Tm6c4c/5dKCxTsuOlfIH3IqUzZcL5+CV0jQHC7TJAQX55Bdx5Ak3iKeATfiL59+XqZ08WFeMWSKRVVUZzi1cHshrV3/cH8l1xe3z9ibv1YlmPssTlfFTxOlVPugLTjE+QvhPzSzAVkluDO1P4RBON+nnyFk27kYlPeksPwI2s1b9VeyXbOaZlweJK44EINQ5e6/Lh04oXwP2hflHON6fE6Q+cLGNwnBsGxW2mOQQuJanV1ppnaffA3l7H+Ep/U7g6aSfjfosMsp3YvCu6CSQPnoOcleFjN/PLHRtw81jMU2LT/N4OUlt4nP9CL+X3JmRiKEZab4p7bQklZ85ZapZX3ecG5clFbQPOgNeI52axRK4tCOZw11GYSdYVFhQ28cJrcBb8RZqx3IEsTYOWa3GWzTb83kcWkwJL4JdUaZ1z1qeUTU2Meh4bojqORYnAVU6qCH23vG9xaHnnhV0j8PRLmURid39BQRK/lLsEPVKQZuvENFLkudS4dwQ+xtMBxoW4ll3kFDZS+VpsNh+/ciAn70xwMyCxRr6bGSah0UxQUslFXuEfuoHEigyfJZDuBpkjMGnoAu5JYr0ns0+QLWD047EudycfYAcMLO1CiiQ4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?5PPeJeSd9zn3q96NeIi8ArO20QemRHafz97TJrpPXbplzCf2NFRIMKcLD7?=
 =?iso-8859-1?Q?NC7WzgwWGvCKhwllsEySAJIa93rhuDTC2NMc2JyCxQu24hereivrtuIFwg?=
 =?iso-8859-1?Q?AwjllKipTgcOJC0IEwUChxtD/2IH0tVYQqeih9j4bEmCk1iSyl+KafdgkL?=
 =?iso-8859-1?Q?WOdFwWo/pasHVILOSfY1so3J0XoUlnV+D8/Bf0RHSqNLdhgHS5ebKIDXpr?=
 =?iso-8859-1?Q?4HpHapgQEs9+AWzfQiASdmUzVfOS2h/cTEOKRzkolwcSGojh6B3MvDBiQL?=
 =?iso-8859-1?Q?Muh+tTmUdTG7qUh8byZtxI0WWSBxTdMtzHXSX/juQFR6SAkdR8m906+pOA?=
 =?iso-8859-1?Q?x5HCS1yqfowQBFttFUSQ9NE8vtkxGkY/oDn0I5cjFNBwMjm0UGXOfkO6Lr?=
 =?iso-8859-1?Q?zJp0EiQNoLyVfReztAgbBsm0iLiY0ew/UB+HnpqPL6DU1F9Ol153rmmyNQ?=
 =?iso-8859-1?Q?r1xx1xxs9eaygcC+Sxu5hgZ68Y+9LGmZNFSGHmJ+zOnakEK2I/yC8x0u/b?=
 =?iso-8859-1?Q?EnFvQPhoW7a+S9pSANC3EAB90avOMpCWsC5c4vLB17ONtpekk/03ES6xDm?=
 =?iso-8859-1?Q?JYCatJuRfjQrH8W/bdaftAyUPNagzkCXLORxZV4jZeQsSnk/IlHF3IXlK2?=
 =?iso-8859-1?Q?87rZvI7jNcIcWggRZ1InNrB44yMlBDl4vEwZ+6oHqgatVTe6NTO9w1l9JS?=
 =?iso-8859-1?Q?BJlu+KXN1oheqB98COLvUL7JPo3LhWmsdlqQczAbJxQipb1tO8RN1Dx6rH?=
 =?iso-8859-1?Q?ybtUOZW4FigaiI+08drFMzuwxCzZM0JHg9AGOfgpka1gmOpzulboxyVgNQ?=
 =?iso-8859-1?Q?LCOYRyi8fZcgOS5uLSAV2ioR3vgKM6XrGt/NLunAWYsiMRv/svY3VNK9Rk?=
 =?iso-8859-1?Q?mVMWRvBXjE/ikTdnQzU/ubG2UhdWjLouVQhCXpnDoUi++fn6KmVKJPe5E1?=
 =?iso-8859-1?Q?MqZFpwYPLLoSazGTdItSVIuKbWIgNKg0PUeiJuYPAUE1K+vhytGf1Zd8h+?=
 =?iso-8859-1?Q?q739Ru7dn8L5Wr32Zdz2CMeSoysJN9IH0Cv0VBA+W5mQEY7j9+47XOsCr4?=
 =?iso-8859-1?Q?053g7QZfBU4xGoJIgZLHhO1xptrM2gXDJmcM9ubpH20Rfi2pASn+POWS0O?=
 =?iso-8859-1?Q?zRmy8qOKoj4+cMGTLk9VlKc1trGati6hmuwQ9AcrEeHarkXXxzJ1bNY9Qy?=
 =?iso-8859-1?Q?oIxs6lZRQfvYOIcgtZa45VL0k7F+StThvqu+AmWZzReUleSzCjua3t6cMC?=
 =?iso-8859-1?Q?r/10uXPHwj9+xeZnq5Rmh3JSFW4xJYhixZ9iqIjGcK9EV7BONCwEINRIlv?=
 =?iso-8859-1?Q?2i5zO7cvPxH+w0Wz9TokF3ejtoc9NRb533LKIIZNQ24jhjwSdqdEYfUbEd?=
 =?iso-8859-1?Q?PCoiZOmUxAo1/x4iNNYgn1/la/rTcFzjgAOP/ObRzrV1M1CJDbW250EGKY?=
 =?iso-8859-1?Q?hheliOjB1ks2WzPDsZZ+40wuDCsPGEGaT24ycMdojqQwwHKscyPwOy6twB?=
 =?iso-8859-1?Q?AI+8c3osbejvRY4XGk5MS/GTsNRGHL6oIGdzxwX3MZ2AyQ/qzohwGsJlyA?=
 =?iso-8859-1?Q?YkZiwj3rzM3tkNQ2ALy+5EfSOrQRneAijF41ftHTKUTYSxzlFr5K/v89Pg?=
 =?iso-8859-1?Q?zdftgHv/SlX+/rj6gKfFsmWtqKFN7JpCyX4/w3dzGZreSIL9PA+ibKa6g8?=
 =?iso-8859-1?Q?5pXRliU9IUWdz5p9pPVrDgwofcYWEarFwNfOi5/Sf/ii1TZwV9S0H3cvS0?=
 =?iso-8859-1?Q?esa0MG5wNwo6VNy/FvQT3NH2pY2EGqOT4KGdFV9cygmcn6?=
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
	HfTnrRDc928GyNu3KyGeqvJ/qoXCmpW7ddMHGbuJ6JXNe69lp4xUSHUbINZpsZrYsIjP5UpDhKqeYPL2yfGtZjs5wG5htJGQxkZzyNz4cIX0rFK5OPF302XcdIGDLLyD85UG0n6ai6a8sji50CfoUnbYhYS9MOzn1lY0eEhZHbPUO0LTmFl+BlmZwJpukMpK/3xisMgoou5e4R5a9RMqdmhiJvxzJPTbc9IHT08muEWsVKeCJoAr6tUcwkxveWslf27PW5irSjwmAXQD2UkQvj01mPP95RQplBpSjglzcwqVIPwdNpykk4eNf7GspINEijLlB1fMWQ0W3WPkxmoOTA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9eedca42-a1a9-4c83-9b2c-08df5d59be23
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:53:33.2649
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PQfSU0FL86gk5N4a9hprUrQauNJyScu2CQO0LapA8/I7pGuyN0PVuB38Q5bhOCBvtJtD4v9vq0ydNMU7abOesQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR20MB4901
X-MDID: 1797634416-HsPDpibbDRLw
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634416;HsPDpibbDRLw;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sun, 13 Dec 2026 01:10:50 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> > +			return rc;=0A=
> > +	}=0A=
> > +=0A=
> >  	/*=0A=
> >  	 * Treat a forced holdover as set by this driver only when the table =
is=0A=
> >  	 * empty, when the driver kept it for an empty table, or when a relea=
se=0A=
>=0A=
> [Severity: Medium]=0A=
> sit9531x_chan_lock_fetch() stores its sample straight into the channel:=
=0A=
> chan->active, chan->locked, chan->mode, chan->routed_ref,=0A=
> chan->inner_lol and chan->ho_freeze, and chan->manual_ref on a manual=0A=
> PLL. It does not touch chan->ho_valid or chan->stale. Only=0A=
> sit9531x_chan_state_fetch() fills in ho_valid and clears stale, after=0A=
> its own further reads succeed.=0A=
>=0A=
> In sit9531x_prio_table_commit() this sample is taken and then=0A=
> SIT9531X_PLL_REG_HO_CTRL is read. If that read fails, the function=0A=
> returns rc directly rather than going through the out: label, which=0A=
> re-reads the state and sets chan->stale if that fails. The channel is=0A=
> left with a new lock, freeze and routed-source sample next to the=0A=
> ho_valid of the previous one. chan->stale is still false from the=0A=
> last good fetch. The callers do not mark the channel stale on error=0A=
> either: sit9531x_prio_table_apply() (used by=0A=
> sit9531x_input_prio_set(), _add() and _remove()) and=0A=
> sit9531x_reselect().=0A=
>=0A=
> Until the next poll succeeds, sit9531x_dpll_lock_status_get() can then=0A=
> report a status mixed from the two samples, for example LOCKED versus=0A=
> LOCKED_HO_ACQ, or HOLDOVER versus UNLOCKED. ho_valid no longer=0A=
> belongs to the same moment as locked and ho_freeze. The new @stale=0A=
> kernel-doc in core.h says such a partial sample is not reported.=0A=
>=0A=
> Could this error path set chan->stale? Alternatively, the lock sample=0A=
> could be taken after the HO_CTRL read, which does not force holdover=0A=
> yet. Sampling into locals and storing them together with ho_valid=0A=
> would also keep the fields consistent. Which would you prefer?=0A=
=0A=
Fixed in v19: the channel is marked stale.=0A=
