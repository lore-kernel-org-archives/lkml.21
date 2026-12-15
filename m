Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378098;
	b=n7W9lnATJbuDSj4KdCPfsl5oJ0fJnQztVU8WuLxdjjjjeQaUlENzErJD2YaLaDNHAY3b
	 YKPmqUVoMX+hY4xqt9y/tYjOgjPkgAwyxn02hJcsvxDyewHB1f5BUPnWzCGnh2KZ9f4LZ
	 6mheSetfs5GqWV8hHr6//XZjnRHVuHOGj5em5OyuiuCYu8Jv7MThPBywcU8Z/LmNrzOP9
	 M+LEEUFtRAxEHDRO5/G4ddg3B0DjFAYcN6+qRfQErOe/J+FINKgbJu1rXx/O08EZZxKZz
	 JRsG8ealmS2APLPllVeaWAIhe7uEb+c1HvnQaCM2BfR8GxVFvvEYniUXqMCFRox0u3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378098;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=p+QYLymi47Zuva3N5Ovwz96bb7oxAaluMZeh0ocRoAc=;
	b=IBhe4Kznbj9pmG6yet+Ck1gzdBxgczOQRs1nE/nQU61QKDtZeTwmFTF69I0L67gmlHE6
	 cSW7TkwzOCLkzpprSdz8C7ufGcTR0SpsE+qSlDfCev5POUk2M7HOQXVxyie5AZ1K37z1i
	 YGmVC4DRVzDCXjZBvcwdjRgFqxyHadEawwdsxIaBQNfuHfAi3/2FFzrwZnDHJ7lQdd7pY
	 ezpbcHoLb82tH2e23xPtADEgOFGAgaqE2nXtphs3kaQrAq0SS0jx3h8aaefh5woq0Hv/w
	 Tk8RVgTJEP75PsobZoDEMaqxV/WZhr0qs2FyUlckP0Xf88kX1e7oCoAxjnh9E3WknJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=YejHd3QN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.12
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010012.outbound.protection.outlook.com [52.101.201.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42BE606A31D;
	Tue, 15 Dec 2026 23:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B42BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=YejHd3QN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IUmPDmDxIji2/NXwouNRPtmF08JP+UOA/ASEsmi1gq6EAx64IMlwLenq4ZLb4rFk/yVSJ/31gaFxT/kC2Daq4UxNsaE7BLEybpSow8pyIhNw5UUqAySdFfZdlpwzLUp55uxoFKVf9M4UCrvKyoUVyE5Q8NxzsV+9/fuY1C4SZnoLOLVwVViRnfPaDfBmj+Sjm7pmg7FhkW5KP8PHE+gwWaIDXa83ncGFMGvflLjMhLxGKBTJgnL0COXTY+fKOuQeiviOb4boPR4pZcF0xiNHqTuTK1UA+Bdaup7whK0rgmuWYlpTIwQI1x9nvIB2QkEMYPoePlpqKzW5lf0XMUyUaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p+QYLymi47Zuva3N5Ovwz96bb7oxAaluMZeh0ocRoAc=;
 b=tvd9s2QODMRAvcdwz3e1/Y/L4QvgegkzAsLANRJE7541xlA6m7ipuciNPGy1fhjdG/1O5DpFKe7AK7HMSv8U8og17DGFk6n2GDEn7e6Lb7pXqeNhyW2SirNsLLUoPOrj6bLKM9XzbUFROEs7FCbM4NK+mUrkBkJflNRZHrNYGYPp1D2eUoOMeCk6jv32fQS8IHCvpSPcTgoWF773DlLVBC19fuZs5LYAbrLY2Rs9zQjf5REaVWkDx4q0qpsnQ1rts5Yoc2dII5RxQ9fSVn8uOiNbN8dXpezVGOrm/rKsVzfOKCFSVSrGkF1YIXQI2GFJmXRT1qDV7K0NNkHSBDKNLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p+QYLymi47Zuva3N5Ovwz96bb7oxAaluMZeh0ocRoAc=;
 b=YejHd3QNfyJOD5m99yX5A/cVoT2A9HJQ/6TIomWh3O0G5DfY6vMKRYMGO+kdG/XNUJtAepPvZvBaJRpNUawtpc6wwXXiCyvxhC9O+e17oUsVX8nGQ+KFjJRxv/jePr2ZOA1BeKariu0Ze5sLNqM24QFhuCkubTdRvF0+ZkGxzaLDxHJaKmpTSCvNWaEyTw3NlMFHGebOZ3JbfoejnpEdqGOdPk/hWXjC5NnsSuqb7KtzvVnrItQa3YF9ONc9k5Cn0qdfaR/ZeypDd4AcVbeSbG5/CzQ4s7sJCZ2HOX4MevtdvhH8P3oyAfVUinhRBHvkmLAMBCZ1SvftMlzuwmmAJg==
Received: from DM3PR11MB8736.namprd11.prod.outlook.com (2603:10b6:0:47::9) by
 LV1PR11MB8790.namprd11.prod.outlook.com (2603:10b6:408:2b1::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 23:41:34 +0000
Received: from DM3PR11MB8736.namprd11.prod.outlook.com
 ([fe80::caa6:2f2c:cd5f:90d9]) by DM3PR11MB8736.namprd11.prod.outlook.com
 ([fe80::caa6:2f2c:cd5f:90d9%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 23:41:34 +0000
From: <Tristram.Ha@microchip.com>
To: <nb@tipi-net.de>
CC: <theo.lebrun@bootlin.com>, <Conor.Dooley@microchip.com>,
	<andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <UNGLinuxDriver@microchip.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net] net: macb: Fix MAC phylink capabilities so that it
 can activate rx flow control
Thread-Topic: [PATCH net] net: macb: Fix MAC phylink capabilities so that it
 can activate rx flow control
Thread-Index: AQHdiRo+INLA8p3KJUaCR/pn1i5qgrdXfSIAgAdJAsA=
Date: Tue, 15 Dec 2026 23:41:34 +0000
Message-ID:
 <DM3PR11MB8736BFA85DFEF3A985317775EC5F2@DM3PR11MB8736.namprd11.prod.outlook.com>
References: <20261211025047.12777-1-Tristram.Ha@microchip.com>
 <89c5557aa4c073cb7d2c9d641c3bbba1@tipi-net.de>
In-Reply-To: <89c5557aa4c073cb7d2c9d641c3bbba1@tipi-net.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PR11MB8736:EE_|LV1PR11MB8790:EE_
x-ms-office365-filtering-correlation-id: 23c69072-8a76-40ca-6a32-08df5b04f402
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|38070700021|10067099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261021121427099003|261028144727099003|6133799003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info:
 zqtjsyY15KahyJ/5akdlfbr4f2Vi+sJy4UYGi+Jh2IixvoaULW90dUezyM+/L3O2Ps8A42M3D3LsD98+XNQYE1CC3ch6lNC0ZIBBC9G0fmodtDFGw7SQSyWbJIRmnUGRFREd9ZGlnIGTdC0/F+t3MNdOA7GnrkPLhh4lwJuHJCLYOnkDgGlSQARWOiHJHp+Y59dsI6n6zMFUJzGO2NX1DuxKUwVYDpRgdaT8uJEfmpNMxfeMyShzXDQqXsKG/Wj1FztkxTpgwvB6cdMvXcKEUdXjXDlUwWY5T1adwVHzqMgrrcUuFBas6qoT0z0B7Os/TkmqE+lUcsOhUO0IXKj67ypvhEusRoFqyRjcw5eTy5RUezXjC7KS+/yLwGmNa39wxyVl8Bi0s12VcoiP37mS+bZl7Kvf4aZIh96C80zdXT/886bqB/8vxM17cr0nNmsQylNc73TmyPg2r9kvJgkruT/eDO6oGJX6Hw2kxuD6jwPEwXVZSca79CZPfq8DKfou0YOVniE+OSvqkkQI4I6cFFH5ycLqA/nG3VqZWtQu8glK1o7xPkDb0Uk8sRHkA7Gv2uGmBb14iSWfOJmr8Mr6IVl5+i5+6B0zAmTxlRRIhUwwInifQk9pVfMCT6NhZyW5/uhhwg1Udepc1EEdwGkTfnTTSu4Wxu8Gkq63/Ai1/XptkNnbgHix8tu6i1yfehSc9j5nZKX2qL60rvQ84njKJPeF4e4Wdtm0w8jtlsoFA3M=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PR11MB8736.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261028144727099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?IDSnwEXrn643eCDX6dHae2gGJ/peUYEyzTLDw3/kqb5MAffQ72H86Q1HiX?=
 =?iso-8859-1?Q?bZJZ/H3WkdlGCwYAHUk0/5c9hwfoWAkBD0usECQULqpfRDJr6DiFVsWpDH?=
 =?iso-8859-1?Q?eV/i7oP6XJ5ltQmtdvzxA93+51Xgmno1IGfuHlltc6kO0mGvWpKFFAk7cM?=
 =?iso-8859-1?Q?NFWBze8L+iNfRDDVJPro6D8RRFiP0FaX2ljuLnEFPNmmb34BUi0ISBVukB?=
 =?iso-8859-1?Q?EO6evSaiTd+jVkn9UpGgvARQq5RJfiHzW9fdBSgJRkMUjjWahPMJhHxyRw?=
 =?iso-8859-1?Q?5tAixpFJPUsRGjB3Za+Lyrz+9kE3lTRhSZhtO8VwHfJcOYDFKgFjH+KKLj?=
 =?iso-8859-1?Q?jeBDJnU/yDfcQwhBGTkf/cqGVQOBEHbLhJcZSqMlXDzDXRexsBunxzYOFa?=
 =?iso-8859-1?Q?DUsHXapX/g/Ww3f0WCAIx6+xbzRDiZpA2+LcG9OCxrHtPlLBB1rqpmIiCs?=
 =?iso-8859-1?Q?pjiaNrPD+z8WuwgIaGv+qRm/4qESMp+zkJhBkog593kDdEWwllXudfmBf5?=
 =?iso-8859-1?Q?l4clwUbOJGE6jUbnKZgWv1AEcjQvzJoV95ajyY71RwWaMjefNHJnr5GLqM?=
 =?iso-8859-1?Q?XxPckH3V0JD1IUIkYdV7YLB+U+AAKQLx9Ug7z8UWN4X55EApMY4DV9RfQA?=
 =?iso-8859-1?Q?H+ig41V9BcquxCWJhWssSX/z5YBJwEBgBnuFyVXsTarawWVZf6ipVfXp50?=
 =?iso-8859-1?Q?AQevAl8hfgLysO2G33FPucFAqPiyKDJwAYraOPGD8kPrWDGxfjXTy9Vc+z?=
 =?iso-8859-1?Q?O4JNlWQ6HpU3uxdd+I2us09KNeoXoJkO2r7F9Rt8ngwUcw4KJ+mrM3Dn1s?=
 =?iso-8859-1?Q?Fh+wMYHxNnKoOETkrD+H8hHGVz6DAu8hlD53+JkmPSUqO2MCtYkxKPjClK?=
 =?iso-8859-1?Q?vmlN4FuxOrFQBPPP1B2JARX0IObksxVR542hMxirF0bvWyk80CDbHvkJvP?=
 =?iso-8859-1?Q?Opgv+CkgcHjfm/nYYaKHsfwkNpF7QZjuQBD3X+o/TT7vjIHeWuReMJMBp4?=
 =?iso-8859-1?Q?5mrJA56Lq1f9+Zv2qZePb4N7Bal5rmBZ8V/Ss+ZKfpAS6TQMzHwzta2HQA?=
 =?iso-8859-1?Q?QAt8xkl4IYS30qbyX2XVmNWvt0M/Dv1Dap+MOXfVrRXVJ/JL+TH/KM6n/2?=
 =?iso-8859-1?Q?RnCG0bCqywuG49jx4LwPl92fuhKSsxhi8jhgsnpOaV+l6V8aE85mRy6I7v?=
 =?iso-8859-1?Q?2aqyh3Zv4hdEqjxUlnBOKvNi02EaVemLJ2GJJ8DesK/l3ZeOLSzE6jmsUW?=
 =?iso-8859-1?Q?GVtDmkuct33SsGBB2a4t/xZOQbN4LZK+pbdJdVLvOEYT6yRtGbcXMP5PT/?=
 =?iso-8859-1?Q?XqN33HD4tDvKGHxIYxjNs95j5jhPDEmqFzyy9Jgz0KEtT4Qiyh5xWBkScX?=
 =?iso-8859-1?Q?UOKz0IRyMGSDtl5QnPEByPsnzKCfbd1xctiEoS4RRU5D+zH8lSVDtR1wcI?=
 =?iso-8859-1?Q?aajSrcSMTwr1MxqeOigDxXQ97Imx5WgMb9RM+DhtDNSj0SbLUTrZ3tzMfn?=
 =?iso-8859-1?Q?OMqNJA4+aUSmNB1fuICojf2l5d/UA8Bs2oTxJOS5LnHUqTXuS+YtXRK1Sr?=
 =?iso-8859-1?Q?8GZjhajqyNZ1jC+lYUoiCyR7othElduvoWU+wf6DIfAg9HZlp1PWpM9Dkx?=
 =?iso-8859-1?Q?LhycRMrzLQs0ug08vATq0N9nm53V/7SEE6e2Eid4XP3FopxCTJfMKEL/V9?=
 =?iso-8859-1?Q?9+vfoskth2uxBORRLVtfgst2ly/n22QF1B8A/U2tfMfVH9LXkwrUaom0Tn?=
 =?iso-8859-1?Q?y5v62XkYifqfNJDhR7vMrHV7t8itggJY/0xMeZeUPPNCsMU57zegZCfsxm?=
 =?iso-8859-1?Q?krpXCOUmTw=3D=3D?=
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
X-OriginatorOrg: microchip.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PR11MB8736.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23c69072-8a76-40ca-6a32-08df5b04f402
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 23:41:34.1485
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: riME6yKkF0Qfji1K79DNfzPR1jew9DLIdx0zKyXzSj9k0Oo9DiO7CN+sEtIZt1iGapPYgGucyl3TDttrdyK0K9kf0afGXGUa+EKx9UOMuuQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR11MB8790

> Subject: Re: [PATCH net] net: macb: Fix MAC phylink capabilities so that =
it can
> activate rx flow control
>=20
> EXTERNAL EMAIL: Do not click links or open attachments unless you know th=
e
> content is safe
>=20
> Hi Tristram
>=20
> On 11.12.2026 03:50, Tristram.Ha@microchip.com wrote:
>=20
> > [...]
>=20
> > Fixes: cc0a75eb0375 ("net: macb: convert to
> > phylink_generic_validate()")
>=20
> Shouldn't this be d7739b0b6d15 ("net: macb: fix for pause frame receive
> enable bit")? That one moved PAE to rx_pause.

The mentioned commit is the one that mac_capabilities was set when the
phylink model was used.  The macb_mac_link_up() where rx_pause is used has
no problem.  The issue here is rx_pause is not set because of the wrong
mac_capabilities.  I have not verified that commit d7739b0b6d15 worked
correctly, but previous versions before phylink change did not have this
issue.

> > [...]
>=20
> > @@ -1122,7 +1122,10 @@ static int macb_mii_probe(struct net_device
> > *netdev)
> >               bp->phylink_config.default_an_inband =3D true;
> >       }
> >
> > -     bp->phylink_config.mac_capabilities =3D MAC_ASYM_PAUSE |
> > +     /* MAC cannot send PAUSE frames so the correct advertisement is
>=20
> It can, via NCR TPF. The driver just doesn't use it?
>=20

I am not sure what you meant about able to send PAUSE frames as rx_pause
is only used and tx_pause is ignored in macb_mac_link_up() because the
hardware cannot send PAUSE frames.

In my hardware version that never works, and the datasheet does not
mention that capability.  If you can make it work maybe you can submit the
new code?  Then maybe this change needs to be conditionally set depending
on macb_config.

> > +      * MAC_SYM_PAUSE | MAC_ASYM_PAUSE.
> > +      */
> > +     bp->phylink_config.mac_capabilities =3D MAC_ASYM_PAUSE |
> MAC_SYM_PAUSE
> > |
>=20
> EMAC never sets PAE. So I'd make this conditional
>=20
> > [...]


