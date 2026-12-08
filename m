Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711214;
	b=qdBQRp8CY/rI9NiOo1iIWxkLtinFIVkyP4u+rRPD91CXtE1GjHJYvkkaELy7/dFUeWMJ
	 CMoq7uLJJVNMK2gy5WGyNI7i5TLLHRJ0y79Byh5zIBfFlSMK8cHGgjL/KfuN2sv/61Scl
	 51vGOHgNjyvzmp9MqPRwhSMjZ8EMNbDVrm7M6m+R8vIwV8GRVlEMDTXY3vju3J9f8VdRG
	 5bZg3sWU2kRy1aDdkNZBYnHv1jnHH/m6jBsWAK3O2CbHILbd2tj8qC7bDX0z0LXQAPY/p
	 Kona7Ob5ZbfjvRMMR4/iF7OMhdeCxw0IN0lcr5fZbYhqtamUNHdWp/6D5/85VfG/LRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711214;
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
	bh=tg9/+YPfW5INaPpb2/aQ4c+Fv+6qAAaN5CZC1t8vyUU=;
	b=lROAj3lcU0PQ3iI52Lpty4/mjbHtCxfmhAXouLe9S0iLM+oCLc+r4RU8Vx5ZmWtEhmDc
	 P/Ex3qDwo8KlEE9+nw0OQCPGZFT04Wc6oybjGKOebRo0U2bFOWwGOGAXnZLnMqkIYfj4M
	 jZ3oDfOTuyOkhGJVhGMZFhJmQE71crHdZh4X2Xt5m8Ahl4B013K04glMBtVboyhSHM8q8
	 6LYBV3AMF0UwWrntMxfJGXBNsKNyghqeBE+++KFrbXpFzbpkiAtXPX5XyVX5EqA4E1wUN
	 YMd+Pao9GR/asY1MMyenAeriRUYR0TpyrahhjH3gma0U0gS/av+VQ0noRmJNxlE7w6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=VWEl+0nl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.67
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010067.outbound.protection.outlook.com [52.101.84.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A470606A31D;
	Tue,  8 Dec 2026 06:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A470606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=VWEl+0nl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DNHFgOhT1ZHPN4upyYw/ZuW4xelwvyboJNGo60A+DnNwp6YsC6x54YsSFRGHHrNXK80nNbMW0iHOoCZ7GDNztWjy4S47mRKUEl4Dg9qs06imKnpdTVZ6iGhYOYU2CcKydpdXqMurcVSP0oBZyFVH/doCNcplMnft+CPEmjLWShIkmg6e0g9IF1kx5Iq4ICQ97BYVGxey76SQ6CNeWmUtLC0rrPUZYpggS7m4RXVyGjQ28qnvdaQGY40ueHu+h6PJ9lALDyrmkw8G2/KW1qLGK2ltJK3o02WAkGcn2jbPsrfu2ic8/aXo9GP/QZ25LMfEX8FrjiSgwzmZ9r4d8hxQDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tg9/+YPfW5INaPpb2/aQ4c+Fv+6qAAaN5CZC1t8vyUU=;
 b=y0v7RxoCh0kpRNbqlKFMBmdzHtoxktpjthEe28XkNooCExbe52J0Zya6VGKnsJ81kk9qsWD5lrzAm8oVdhtJEoEYi1dTlFdYMWfFl+dCBb78KxZkiIuBX3g8rMiUCXn17xjgAZmZijhHlx8PMh7ZisSfeUbC0KwiYGthTehfvPm9pljpJA6iJAqPX+oawn9Qi9oJBb0oeyQOMojjcpOWx/l39gwXbmrvYHERZc4BQYhYXAXZ2MlnDnXgaZd6PMBut+EU6rK7m6tdPqvH1eWm1gllrqDr8FmLSqO5lGJzJbn1P3Z5qNf6V1KxszifRYBLNp2aThGRLyah/8XgOgj3rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tg9/+YPfW5INaPpb2/aQ4c+Fv+6qAAaN5CZC1t8vyUU=;
 b=VWEl+0nlYQtnNfscKGmyHiWmRdc4woIYH0QYTfyKWgltm9MgDeBclqBRx3w/CUiPrBKeGrV+Z8tbg+OsRmyYjQ7atbhaenVxUunAUlKq2osBVRmMIQVy4OLHtqHe2vHfVow025OqIPXp6lGFOn4nPemnWZa1q/av3e35Who4A0vlqbT7pQXDVLEi9SKfi+QigZ8EH0QSet1siXt0IF2FxxSD9vxBhGs3LiGH4ayDBr4QAWQSiR7CsFVWBlLBk9uzOHXKnVRXkbzZ4rFlF3Dbbjsc7ZeG5tXb14Rx47CHq4vg97295ifrto1ee4yUoUqRcdKrg46FusR0AybSmAV3Gw==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by GV1PR04MB479987.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 06:26:49 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 06:26:49 +0000
From: Wei Fang <wei.fang@nxp.com>
To: "Clark Wang (OSS)" <xiaoning.wang@oss.nxp.com>, Clark Wang
	<xiaoning.wang@nxp.com>
CC: Claudiu Manoil <claudiu.manoil@nxp.com>, Vladimir Oltean
	<vladimir.oltean@nxp.com>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Richard Cochran <richardcochran@gmail.com>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "Daniel Baluta
 (OSS)" <daniel.baluta@oss.nxp.com>, "frieder.schrempf@kontron.de"
	<frieder.schrempf@kontron.de>, Rob Herring <robh@kernel.org>
Subject: RE: [PATCH net-next V3 2/7] net: enetc: netc-blk-ctrl: factor out
 common link MII protocol helpers
Thread-Topic: [PATCH net-next V3 2/7] net: enetc: netc-blk-ctrl: factor out
 common link MII protocol helpers
Thread-Index: AQHdhi1JPihEBRTvck2TqWkWXQLnLrdSqrvg
Date: Tue, 8 Dec 2026 06:26:49 +0000
Message-ID:
 <AS4PR04MB9338AB301AE678E6756E0F4988562@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
 <20261207092735.3028324-3-xiaoning.wang@oss.nxp.com>
In-Reply-To: <20261207092735.3028324-3-xiaoning.wang@oss.nxp.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|GV1PR04MB479987:EE_
x-ms-publictraffictype: Email
client-request-id: 93783c9e-97dd-4741-8690-3d798f23eb94
request-id: 27055ab9-e32b-45c8-4128-08df54f43da8
x-ms-office365-filtering-correlation-id: 27055ab9-e32b-45c8-4128-08df54f43da8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|376014|7416014|4143699003|11063799006|18002099003|22082099003|3023799007|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info:
 0RuWUwaHOjFjswQ+dnCDK3AOBw1sp+RgjFFPEkCslQ1jBFW1QvAHrzsfSuWb1xMGtmR/DomkhdJfyaIb2FAqet7lmIT0xYwAKNBSw45F50wG3rUbwlM6FvsYreeHNnjhhXjNo2dq6mYPAIsxol80LHz9LybliPUHQ3QLwsAk3IUwOxb9dlWy4yVT4d3uS7COndfPTzUf/reQu2Gt4URI+gFC1bh5wywtmaC8LiJUA1Y/67DNn1HUKeByF7dF4tcIahkUq0fF5HLS9RtDfAsd+g+ZogXW33oqLIgDHgge0rxW7vIyjgrTLU1s/hjexM4J/arSuGcfbYS0URk0fSyiuzVhS20UhuXkLjNziTnFv4V/DXsMxMMX1oGCjV+YHyp0u8mMVOjNj9ubFPAYEUxfUXu+vPPln4Jp5MkIK3qnj8BoOH71+XWO5pCT9e8ua3GeE3COwoFYjhpDHclP/P87hnLIrzviciJIVqB567alx45cVaxBrPor0fqPRVGbryWYpROVb/MckqDGVIBT+rHu/IDgnrq2qwbhLh6Ujw/2v8O/YTX4VQuN6f6TEu2wYMfF4KF4bU0hi4zRx2dj4W7CxOWSdAnOyUiWJMhyLXv4clMw7+N40mC4caD/8pGgSZuegfViTRDK/DA+1OU66wfjLUrh+2Lqg9Ej88cTz+dHfqjsuqNyHLNq0maJI2rgGgRLAcXQxGT9r2CKAWpexJZ3ehmnB4QginkcHPBd5J9vQzI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(376014)(7416014)(4143699003)(11063799006)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?bEI6A/cVGVgu28eB4zxhZRu/JH8GWBx1NqSMtelnqDICwW72Lt6toy8xGLz6?=
 =?us-ascii?Q?QFbCmBaU3va/yoL68zM1ZSSuAt/2yeiJcrAeUy26QSZx/S7nWwHi+SaHtc57?=
 =?us-ascii?Q?SpNFogcgYj/vGJC8Lemi0sq5gEMecRdceKtlxx31pQlaVqcMmirxXPkC698J?=
 =?us-ascii?Q?7vVs1v48uGpss/w+rSG3Mr/RmkEz9Id/OLonQ+mYDZVjfMUU7sE8foQ5vv30?=
 =?us-ascii?Q?VxirVF9sNlWcsWztkBj5i3/2PTOYrgh23huYJXd5dhcqDhD7cbPugt/hvU22?=
 =?us-ascii?Q?kiU9XjOLnG3ocXWbEdNPBR7mzy6iE8TAEKUvGmQxr5hbEIeJz7SsecWSWEDN?=
 =?us-ascii?Q?9ixMFcf4RIajgdRoYeXTyD1qtN8mkmL682+lmYZn5qh25WaWAfMiKBku+JFc?=
 =?us-ascii?Q?osLyIwp/cuIZCnZsb2EQ9Tu82+w6xr5eLkys497+4t8YLv3FhH/pFlEXDtBZ?=
 =?us-ascii?Q?eFcZDpCyw/WyCWQCTQaIKwCdTDBPBsQ+l3uP2FfMFk1idcgyRoiP1G1+U80i?=
 =?us-ascii?Q?0uvYX6z+5QLIORfGTgdXOjkjNdLULpCGNtljyhgoV2ibuxa5YzBQraXQqQs5?=
 =?us-ascii?Q?2Jh6R4PxHRL+lp0RUC7qaxcM51jpalwU8hN7ezBZoyf6d2OZgAZrOhoEk+Fd?=
 =?us-ascii?Q?g60oiZ/WMNOKASIzUldopEiHSeCrYEDA6zkBLtgOIqyUu0J+KY2XCCu2E/T1?=
 =?us-ascii?Q?OL7LtNOkMn92WIeknq8W+clxJOGC78uuxC0kX1jLDu1ifumkY9dK3ygap9oP?=
 =?us-ascii?Q?UAxE3XN6M5Qe/LSD/bPJ49LJWH2LN4TB+pRf2JbuTGysPbLWc1JifM3Qaes5?=
 =?us-ascii?Q?YEGm29txIvsi0zI/qRB0nWzfsHMXNn+STxup6/2V3JfbhqJycYHyFtAfZBFj?=
 =?us-ascii?Q?64JU8MgX94RtlSk5ZaY/k83mrdVMvC/yPxK8yvoeaCKb1mpR2ggZT4Q7ENs5?=
 =?us-ascii?Q?CNwvV7xa4RzA2bRLE3S3GHCtjsXjGGvaZDUUdaScqyocHboQrXlB628M3Rsr?=
 =?us-ascii?Q?pYKc4xyU+YFEW50HITflrQUw+rb+SsOH8oftgFzLRTYCf8Q8322tVz/KVRXs?=
 =?us-ascii?Q?YAnJ/pMjGrfd+kqSfDdD5KrD3NsrzkUu3CLhTBkDCstEtux+y0fFpdpjPkGt?=
 =?us-ascii?Q?Rl33IfL2hUTaRb0SmnhkWrFEAWpYdmsQzG/NX4w0LF7CRd1iHuL+tglA1BSM?=
 =?us-ascii?Q?7g3v3CEREh9ZRHzdAAJl+ZisRqKUa9whIatGD04nL4wjBH+j2LCRgNirHKaQ?=
 =?us-ascii?Q?2OKHCUTSAw3zlEG021HDfer3PEjX+47KUsn8Oy4OPjuI6ttBHCAarAu9Xe1E?=
 =?us-ascii?Q?8JRanS+zm9Kj89MfIt6B6X/Dlz9XsF3m6Q0CXUy/7N5/Gm+bDFGFkjw3trcj?=
 =?us-ascii?Q?w8JTrPTWs6sl9kx9Au14rxZcP1lZ+J2pjlX88ulp2cpFBODxHfzG/FSRbNhU?=
 =?us-ascii?Q?gNoItFKc5g3CmZnu4zrK9bHS4zJZTFDAEt9ZdwvkdVTP8WZVREONZz67x/vt?=
 =?us-ascii?Q?dYHet6Xt1K9vEjBuPRu8VKGFRvOUZCm7UNgksqW1odZp+VlBCBJg/MeZeXVu?=
 =?us-ascii?Q?gHbrONsa4EcLY4m7YmTNIUpGqouHl62Mp+fAAIWw7mysg2ozik1CCBdbwFv+?=
 =?us-ascii?Q?Tww4srYVGGQAYB8ZtOj7T+ZDGCOJrUrCx2QvLrvrkWt0RpYtxOQR2/AG1mF5?=
 =?us-ascii?Q?4LREy4Vc8/GcN45nUUyP9lggFPIKq/e1CiuEZt4ztO2WoEB6?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 27055ab9-e32b-45c8-4128-08df54f43da8
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 06:26:49.2987
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DFPFUpsLjxl70dPj6WzjHhHeGHt+7nR0CoRPYsQVPDUNIoCTjYcFObJ7YOk1xGFn2bcORdkslX9PJUadEVE/Tg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB479987

> +static int netc_of_get_link_id(struct netc_blk_ctrl *priv,
> +			       struct device_node *np)

I think naming it netc_of_get_enetc_link_id would be more appropriate.

> +{
> +	const struct netc_devinfo *devinfo =3D priv->devinfo;
> +	unsigned int i;
> +	int bus_devfn;
> +
> +	bus_devfn =3D netc_of_pci_get_bus_devfn(np);
> +	if (bus_devfn < 0)
> +		return bus_devfn;
> +
> +	for (i =3D 0; i < devinfo->num_links; i++) {
> +		if (devinfo->links[i].bus_devfn =3D=3D bus_devfn)
> +			return devinfo->links[i].link_id;
> +	}
> +
> +	return -EINVAL;
> +}
> +
> +static int imx95_netcmix_get_mii_prot(struct netc_blk_ctrl *priv, u32 *v=
al,
> +				      u32 fixed_links_mask)

Since this helper is dedicated for i.MX95, I think the fixed_link_mask is
unnecessary. You can check the link id inside this function.

> +{
> +	struct device_node *np =3D priv->pdev->dev.of_node;
> +	int link_id, mii_proto;
> +	u32 reg =3D *val;
>=20
>  	/* Update the link MII protocol through parsing phy-mode */
>  	for_each_available_child_of_node_scoped(np, child) {

