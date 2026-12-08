Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698156;
	b=A3FxrCh5R5ShG6y6DJKHPnPdWQbYSxeVRIEPMZotRy5E01xF0owL3Y3LbS7skJbgnucP
	 hFG4MxyCax6AQ8tIBezXhxAAzTmuksIQZQItHfFIjUtkDlcF8kvcSVnLVmTtjeknAPEFd
	 FtMzhnq2BvZHHLewLxA8bUb51/nXiZlYe0clu3sLwYrva+IqLlDWXnxK7BAKy08PGhq78
	 37r4ZtE7+j3A3isWZZaa1Ym4upilVAMpUWY/Z27F6aVTlTm+H7fWZvNHj3TjYvipz5uyT
	 xg5tAjlu50pX3H5g7ZORgUd5ry5ox3b6bUakTO0vEglbV0aX1Ty03A3t/dAvVKMPrhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698156;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=ydT9C3FBEMNjVOpIaCunKTC4klw53rkU/LyHZhkNNV4=;
	b=fy4G9tkRHM5ldsT2RBqenr1ofn0e+xWpdl/H30PUFIYR6lquaY3aYBhPnAxg9acx1DJF
	 /z5cjBgMTZ50+XCJWHi/oTFZV8ZIgyr5mDsQjO7nzZg/fZ94PO+B2eBBCYlQvW5tbKmGq
	 w5Rm+GFZeELXu6Z/O8vsSzZmSgqGzaRO5jqSKyGXnNTrZmjOLhfpE5WS7gkBOuqvMs8+F
	 ry0rd4isJsShELELkPTONGCauCdvqoPWIo52ZUbWTHtkYRsmdzmirPQ7sQeBmjqi3N6Qs
	 t+OV3mOwF3pFMVzB578IRrmODoIXtpIJ+Bnag8n7T+Z4iWL61wq5C5qmWV+FZEQCLJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=kuU4UQDj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.55
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012055.outbound.protection.outlook.com [52.101.66.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA253606A31D;
	Tue,  8 Dec 2026 02:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA253606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=kuU4UQDj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aPSeALK2BZepU668B/QgYY0kh4/PDaH/lqbtoiEIrFnT7qDgYgulXCGxYBPpi48FOf3u2YZTsbQsIrDN4pN/upjAm8Y7kpv/E9M2YHXNDDQCo5/J3cZ7m8KNkfyEufpyE3f6VyFbpD4RhL4aLtl3WxfTkwxW4uCUbqcS05st9m7kCPWC+LIcPkm91rKqVaoXBwh3aTLyw8JLReK2fgOy8IzHbe+vBPpDiK939HRiPch5NPE+YQp3kaWovpOiAQVrSCrjWV5EW34e7PPcvY27V+SudKNM+lWASL6IXIBPHdIMHM9Mtap7MzClTPenPov+MUcy/Q89D2y6c8lpRcr/IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ydT9C3FBEMNjVOpIaCunKTC4klw53rkU/LyHZhkNNV4=;
 b=DSnjTZ8FypH9O2gqu9xcMpSqBX6fcsfDRT4MvVcFdJmGrwcHeniqKlu1uo7MS6gdZZzJhnB5MzYntwKJZCbAMRJYOh5CZ1qGZ+diQedpO6GCLc3StvneQA6CsF7dRHtIRxxmE1jp0v8AfKEWdcJVn8AkmQiVXQgePXj15uo05/LWmV8jhlPt3YZHWzhyZMDKejCAtG300q2ZM07G1bLyzNKjYsMTRTxL65Xr/5nv67HlPcg3f2CucBEUZVcQjUMQ3t/zO+iw85P81yWrtizmSROikNghNgb8Xqj/ge5Iq5TqtECn5hOgqsVTRdgTrXYQCSDsU8a56Lz4WSC2fBt0cQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ydT9C3FBEMNjVOpIaCunKTC4klw53rkU/LyHZhkNNV4=;
 b=kuU4UQDjRE/Y3SWgesRf/MY2K3ymDkH1HRZyqP87oKGsqodIMBRP11jfxh3rXu9GcRVGkfUCExrdQVP0dx7b2ZWdiZco3LbgtH5EP5ZYLtNlmjt44duUwB5VXoF/hIjLi5pwDjXDx/XA6ydbYVzUbM8jEwLHxHTKFuvMOgpswoRfn+OnkPgjuoswZXSFnqXdGaRryq3x762gtIgALNiAEmUFWd6N3nXwJHb9yQ4GhqajVeu/Dk8zUEaNyR3LYucl29kKpr/szOBCeRhkdLvToqrxWFLq38yFgX7L9rjoMMRjpjq/J47c21icfssOdID88pba7P4/omDgjDq8zQpx5g==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by GV1PR04MB10080.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 02:49:09 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 02:49:08 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Yaohan Li <shunsheng1218@gmail.com>
CC: Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard
 Cochran <richardcochran@gmail.com>, "imx@lists.linux.dev"
	<imx@lists.linux.dev>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
Subject: RE: [PATCH net v2 1/3] net: fec: ptp: replace ptp_clk_mutex with
 tmreg_lock
Thread-Topic: [PATCH net v2 1/3] net: fec: ptp: replace ptp_clk_mutex with
 tmreg_lock
Thread-Index: AQHdhkECJKtW0ORVUkGJrrubiSCa57dSbo0A
Date: Tue, 8 Dec 2026 02:49:08 +0000
Message-ID:
 <AS4PR04MB93380BABD7B9BAB37278A1CF88562@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261207114906.2893788-1-shunsheng1218@gmail.com>
 <20261207114906.2893788-2-shunsheng1218@gmail.com>
In-Reply-To: <20261207114906.2893788-2-shunsheng1218@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|GV1PR04MB10080:EE_
x-ms-publictraffictype: Email
client-request-id: 615bc79f-684e-4471-b41c-dbf14b0264d2
request-id: b167dd84-c05b-4b10-9ffc-08df54d5d501
x-ms-office365-filtering-correlation-id: b167dd84-c05b-4b10-9ffc-08df54d5d501
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|19092799006|7416014|23010399003|376014|1800799024|11063799006|4143699003|22082099003|18002099003|56012099006|10067099003|38070700021;
x-microsoft-antispam-message-info:
 CK9edmLrpBD9O6xCNW3HJj6j0aHKJmpbCteZVVC9lJ6HozAfsUHEzd/c3HmAU7d9IKdYo0TmoSMqSFzOGrAFWLXiTwg3N/CK71m8nB3qA9Nu6Yf9O9ryPg9fsAq4aC+XSeN9VxE6SJiZ9yUOvRLa+ONkNpPqwcxZad5demt6PBKatJtfuAYXpfDbdABbylsWfeB34Ep02CqEGpQJPMi06ePoSSt/N9tCijuC78Fyez3cTFsm8E3Gg+mfSB46UaMnlL/6pvKvKrt1co0XyF8qPxpUF85FNn2zJAU/apNZdeqNLpZRzhBY6tZjm6uKkucTEKelpjIW+bFFGmN/JjAU5tmvxXqTq5AO1ssxd3D58QFvNxvubOTvfvhw8QN9EctkkehvXUJ5/DXvIIC7rIZVJni4y2X/Y9RuENAgC18+pGZ9NYeepdJNm3MGrRWX+K+aqUREwDXiEDZO3K1G3bN6gRS3Uow4GjKlFCdF6NUbk2dZobOOQcdg18YxeC/TvMZAe2bSScp5hRV5ZCZF/9xiAABSAzL4bUgC5veBzcduuZbe0vyT6L8ql6cOZCwLsX0vuVhMUgHuNFxgadQaxnqe56haI5LtcWeeBdfHC07uXHRxvDL+rmggP87e48xrKYM+FsPunIuVI18YxelqJUnFuXOSD+wSu3IO5HBgaOV94c1955m0RlamAoXnRLTrkQdhfnAMIShEqn75vr8o2WpOtkGsGQWIvMaBI/uBNyb/r4M=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(7416014)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?dUKbW6yrUY042ob2TpwAM32CSX4Fuf1vrDgn2xgzhQ08ygDw7xyr6S/17GAq?=
 =?us-ascii?Q?dlRM5Hs1lauEz2gHiPDLZzn8XjRb44gcX89oYnmVPv0tYo7UlTcNROVnwd8A?=
 =?us-ascii?Q?cv2kuVZ6+9uoc7OOCfvEAnWdlgUVTZw4H4skVhDQGK7FlgzAOJSyFPq0QPB6?=
 =?us-ascii?Q?B9RLzOMOpFcMj0hnk88mSEkGawBzxziGNZ9+Bx0wIa3u9k4D1e5JXnVk2LU0?=
 =?us-ascii?Q?2InX7/3PwLFSOEO1AIG/Updjlzdw4UF4p2nvSEpDC5HHtarU9ODhko0k0V5P?=
 =?us-ascii?Q?/UXQ8tJVK+/fh+SEWc8jDmfHJ3AMvEr3POkWYRWzAliivryyg/2Dybca31vX?=
 =?us-ascii?Q?nuSDygqFYW1yJtAe8gzSNAqz+4LfsDxYnDh9oG5TCS1cYQaxvceD5xvw+5Rh?=
 =?us-ascii?Q?LPJkIW3+uSGfz0rEXMMiW38DmTNN9qM9gHba97CJhUukk7zLuko5hU5fSOzq?=
 =?us-ascii?Q?7qzqJxn1A6FhIfCo+1iAlBQXT9SZiqXyYJnx3obeWfugLZykmtO0yIbi9D8J?=
 =?us-ascii?Q?4F1m1tTXSVZSFJAt8ziahLJ6zNhsonPBb3Onu0G7aIxurGe6E+VtG/jJbCN3?=
 =?us-ascii?Q?I481s2fezqkKqlWjtzP/xSiRBpgN/e9N/eDha3hc3ZPIi6/Vm7RPZqjZeILY?=
 =?us-ascii?Q?fpyGyom0Y5hryt55hwnJtpEGCn7qbnG7tPdM8oW84Aa+jyWAdYxqSdfK1+JA?=
 =?us-ascii?Q?1HsQAo7s+pp8utAue7p7cZrnv9tIWBCOQnZgZND9ysAiRQ0kCfbjUO/2GH5v?=
 =?us-ascii?Q?gr9r7X2FSKRyWkKWv00WSDyCTiNIx/iufEdSQiDR5XGdFmBUVC/rt2zaLwS1?=
 =?us-ascii?Q?OlWLkKIhhiy8EncAXpoG8/mfBvEI07Xcj9wY7TKrjbxSdlEhbZlsAPg1Kv9S?=
 =?us-ascii?Q?B3cf/P3cTjdqMVpMS9AbZpxs/2r+92T2CcuDll8UWPgGoH2wFIQ3+jh1s5nq?=
 =?us-ascii?Q?XegFLRSy3tJjOdOwuMd4P5fGdVjpFYFyksGd/i6RQI470S/tc+hOsIeIX3WS?=
 =?us-ascii?Q?UCQFLTvI0d/S6IXjF23VYoyOxFNrvOu2MKtHRR05LKSk4muYyLr19ofnUPaD?=
 =?us-ascii?Q?V/mXIrdFqb8eJj150NRDR+kFzsuvV6DGib8El0Yf1kUjzkguZERkUcGC35Tr?=
 =?us-ascii?Q?cK//yXreLEz6FklIxMWg3SB0bEIyRle42FVrpx5SGZbqe124rNYFn4cK3ovT?=
 =?us-ascii?Q?lhmAtAwmtN6aQ17RXzvk6gBEo1Ls0Yt8AR/LAzbHJwxCr37SiXz/x7O0D9QM?=
 =?us-ascii?Q?8y9wuDKgyJtrOF/LU0RM08ZUMXo3qGviI8xcwS0KnjCH1RVOrq5cltFG+m9c?=
 =?us-ascii?Q?6cf3qjaGTGRI+/Txk65bM1zW8orbB4QVlidCXiC8/aP69wjjE0f6hXWjvGfl?=
 =?us-ascii?Q?OGIvszDYAqwpQEup125C6a7MuKIU1+rekJZs9SwvvOJf8QvVoAGkEZFS8Hfl?=
 =?us-ascii?Q?BvSSaqVHWy7mxwHVgGTwkq0x1G5XDW4NI0QoOq3ocyg1IdOYYLzEdy6CLTrd?=
 =?us-ascii?Q?hCQQ0jbY8HTqQxwGaqNfqDN5JVJZZqZb0IVYT0JTtfC3Bqkw6XlFr1tFcxFz?=
 =?us-ascii?Q?PHKjBnqyG+gI1VMJVDCvANGonbJjBfqa190Pi6umIXqoN/SpT5X65pamq0nj?=
 =?us-ascii?Q?6O5AskU5Ml1aXNyBNfQpQFhseMvG14Ikd3jOmIVts0mXzIok1fk17mgZzMHN?=
 =?us-ascii?Q?nPNyKcv5DW8wLnXMC2dVNtacydrWwM/CvtUJUHLTcQBpwvPX?=
Content-Type: text/plain; charset="us-ascii"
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9338.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b167dd84-c05b-4b10-9ffc-08df54d5d501
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 02:49:08.8204
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: We8QXA9auQ5WQWOC5PCfWq/+c3juNUgWdvT6xXje//cShRbnKZGVXHU91cNmZW5+RqsciLIdggWoOmTMS4WbFA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10080

> @@ -566,13 +561,12 @@ static int fec_ptp_enable(struct ptp_clock_info *pt=
p,
>  			start_time.tv_nsec =3D rq->perout.start.nsec;
>  			perout_stime =3D timespec64_to_ns(&start_time);
>=20
> -			mutex_lock(&fep->ptp_clk_mutex);
> +			spin_lock_irqsave(&fep->tmreg_lock, flags);
>  			if (!fep->ptp_clk_on) {
> +				spin_unlock_irqrestore(&fep->tmreg_lock,
> flags);

We have a 'unlock' label in this function, you can use 'goto unlock' here

>  				dev_err(&fep->pdev->dev, "Error: PTP clock is
> closed!\n");
> -				mutex_unlock(&fep->ptp_clk_mutex);
>  				return -EOPNOTSUPP;
>  			}
> -			spin_lock_irqsave(&fep->tmreg_lock, flags);
>=20
>  			if (fep->pps_enable) {
>  				dev_err(&fep->pdev->dev, "PPS is running");
> @@ -604,7 +598,6 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
>=20
>  unlock:
>  			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
> -			mutex_unlock(&fep->ptp_clk_mutex);
>=20
>  			if (ret)
>  				return ret;

