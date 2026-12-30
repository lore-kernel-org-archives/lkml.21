Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798615169;
	b=bmcngp1G4obB6Y2zoJygiqCygQhAt9MoAK2OMS7IrryIEL+7w1XnPeQFIBVK4cZPxYrP
	 fDN5a6s+zN7MCo9bYLeKMAcYXVpY4MdPuX5jf/mC8M8yoWhocwmTxigzEkfQr35BVoX53
	 ZAP2mW515ckrQVjyTfMBBKrJ8qFnhcF9V/xuhDdS6aOXrPoXw6hzsOS9xTUcSKyMUXsw+
	 hSUcyg19wMWhhPzpkzAVouI9u/A7a/qqw2gu0gQGvkjAJxTg6gS/L+FDon2nSDetmGz/i
	 HFH12XQt3LNA5Vdnd3DZVsjmc/aWp19zyiov/6Vw0e+rJTZRsk5aAiyTzqKlcriyBEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615169;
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
	bh=3sTzrsXmJV+gJvYECOQDvGHGn9pnKOqf2R6O9vpbSyE=;
	b=QvUIDede3ximjmmsWiYF10Amv8TSmYu3erHOs3wmkHViVpvB56MW1AcJWz66oxxzORHb
	 b50Q0yWQWwegvhH1F9LyBJI85pni85/429+r2yyEbSSyAxaP8U0yFXo01L+pVJKzPRECl
	 tygCEXmWFB8tKVaYKZwxJYyTOgS0SjTxfSAASSlZdfJqd4fbz/yxd+r1LhV1q7RCPVtVI
	 Mx2WDYfvomhZpa2Vlyb7j+ln1byWSRNyMwydLDpzx0JJtMh0lNocvHz/hF6P/xarO5VVX
	 Z590ztrKU0FA2l0keSU29z18aMumvC+KW6JY3hx9YA+L+yhEGzGrt38TkRs7BhH6Dkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b="YZu/nbri";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.64
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013064.outbound.protection.outlook.com [40.107.162.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF710606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF710606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=YZu/nbri
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I6Gh9XgzqDcAnNXswBuFReTjUqzlonJEniaU4oSSoUTXbKmauxfYZm+DbM86B7c7M3cqZUx0J8NQ/Zg8KCkM8rhyQbPTHbejI8Nibk0TKMiTIU7luEVnFWSPoYOKEpO4gQ0qDafhNRD8vuWZa1i8KLenXZyuVLl2LjXCm1Zt7YoWyyg99fTIrTDV3+FX2Bn8FnvX6bk5OUR9pUrb9hImazRl7jeZM8e8mX4TzUiBiDy3irR6ucLRTCsVjWucMjcigdI756Yx3I0qtJ5NTJ+HAHi7CEMZJvuunNEXM9HI38It5flSTbaWb1KL071N9zPnt8oLhXd1fQowsI9SkSr6bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3sTzrsXmJV+gJvYECOQDvGHGn9pnKOqf2R6O9vpbSyE=;
 b=lpyouCNhoZnC7uuCseZ1gZGr8ArdAI0DdcMQ/VAKfmZWkejxdHaCfjp7VpwuLZWXW31SoGkJwU1PU90XTqZH0wimLi4K5pB432Lidl1mz6S45vcjqgFS5r85gnaphZRPfq1I2hWm/wuEAb/UM/wRlDSNYyF0kfQ3H9L1pwwec/LZkFAsH+o8/fbgipSTm0W63sgQp5eFJesAtMSfQf5X94T/Trhuiy+X9O0fFgJ8Qw8x7zOTAWAwutqdaM0AXLDfCRi8QM18zrqHRcf6CL5cG6ecgHyRpXHQ+BVQtF9pVFgDt3NkeTwHZG66G7ddEEOLV3AqNKfHoZhb8G50Edizsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3sTzrsXmJV+gJvYECOQDvGHGn9pnKOqf2R6O9vpbSyE=;
 b=YZu/nbri8DuDyf65v9oe1POKDpUuWWLxx+T1SlhctXEXSQLeSbNdpc2qNg0l834+8egS0udJNfsmzlsFpjsNvZXh+M7qfct7aoO9KvKP7yUGbwjLDkGw/PWZz/FM0JKb+vC7VaHSUE9jXbMBQoC85JIqU2V1w8Zioxez9THysRuGGudoTAg+ogMRtY6cJK3wXvhwGz96N6yiUmZXKMKPK6i1/WFcE50FWWCMJNLnFEpeLrjhewz5OFmr8sXqRqkMWh+dbpZqjdvuvTlVyiM9q21eE5Dlz2jPhlr53aDLWq4OoL7oxgpO/w9fH77WFEn6WaCaawRzX/8fJIRFpjI6yA==
Received: from PAXPR04MB9350.eurprd04.prod.outlook.com (2603:10a6:102:2b7::10)
 by PAXPR04MB9470.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 07:19:23 +0000
Received: from PAXPR04MB9350.eurprd04.prod.outlook.com
 ([fe80::32e5:5c18:c725:c52]) by PAXPR04MB9350.eurprd04.prod.outlook.com
 ([fe80::32e5:5c18:c725:c52%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 07:19:23 +0000
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: Sam Agazaryan <samagazaryan@google.com>
CC: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<frank.li@nxp.com>, Bart Van Assche <bvanassche@acm.org>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [EXT] Re: [PATCH 2/2] i3c: master: Guard against NULL cur_master
 in sysfs
Thread-Topic: [EXT] Re: [PATCH 2/2] i3c: master: Guard against NULL cur_master
 in sysfs
Thread-Index: AQHdk2huUg/wOxpcFUWU9DchlIL6Ebd0kDqAgACkN5A=
Date: Wed, 30 Dec 2026 07:19:23 +0000
Message-ID:
 <PAXPR04MB9350427B1AE80273B1DC253CFB20A@PAXPR04MB9350.eurprd04.prod.outlook.com>
References: <20261221204400.3701054-1-samagazaryan@google.com>
 <20261221204400.3701054-3-samagazaryan@google.com>
 <AS4PR04MB93628A4762726CC1C8E7E664FB26A@AS4PR04MB9362.eurprd04.prod.outlook.com>
 <20261229212819.1448882-1-samagazaryan@google.com>
In-Reply-To: <20261229212819.1448882-1-samagazaryan@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Enabled=True;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SetDate=2026-12-30T07:18:04.0000000Z;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Name=NXP
 Public;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_ContentBits=3;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: PAXPR04MB9350:EE_|PAXPR04MB9470:EE_
x-ms-publictraffictype: Email
client-request-id: 28bc2187-92ee-4b08-9c37-746e2ddccdf3
request-id: 9e2acf6c-5bb4-4e8b-bfb4-08df66453afc
x-ms-office365-filtering-correlation-id: 9e2acf6c-5bb4-4e8b-bfb4-08df66453afc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|19092799006|261223233116899003|22082099003|18002099003|38070700021|10067099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|6133799003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info:
 dJe5nOXGTOgMqQbpjA4e8ayI5Og92Q3SBahkrKsl56ODW2YHFv52Q7JshjS/pFcUKtLQDkgO66O2Lr3is99w+PgefaAt9F4/0Z+Sg/JfSuw2qCF5GsP9K+LWhYqnFRUc9uXu5YAn0HitKvtb0gwFcNNAKV94QENvBzpkBvHF36iTlGhX2KRPsLRAX1sOcp6jUJRWs36vpUOvQO/r51WdcmUYuBxkDjrdxOb6+xqGCWmyUwPSZWVt/nc5vc6WmFfFPNXZg9uDPof/sxJZlCwlPNi8ZyGLMz7nNMK8UDxKDbI8ff0TX+Us8SmynyUcfNHy0HqCyumfAWOC7KBTCI3+cuxifnR6+GeT4jEe3rHgzLzVxDPLC74BSFPyc19EmJ+FQnAkDUgE+p84MLXSh6+vd8H93YzDsSnB7R0eRcG6/GsKeE/E59Q6V6AZ3xrUYigbHZBQFM+NVPe0xkOiZSH7yahawI93x3Ar+0xiXcYdK502RIByqQhy9O2HWKYJMH0v1a8YU/egijcxdPnWaR2WMrkgINHpFO4Se6J7PcvcuJg2cRJjxOXARFj4GYQDVeS6a7B8KjawsJNu3p0a/5DfqZt1bzUqBJN6uO4aplgDU5iDBPWb65SQ3WkMSUQK2bOHOBY/MNhguItSqH9q0pPwGoyuiq/d+zd9Et7UtxpNYF/2xUsNYo5SCM7pH9+8KLkTD/Vtkwg+apcHhdFSs/96SA==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(19092799006)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?WDW1J+/ork8WDu2LUmOKyl1hRB+g4kpsBSmQfu+vaEpRp71tmD5F0/zNI+aS?=
 =?us-ascii?Q?CQb+hPcEA/I4EC65AbZWevfs+d6DP/MXJ8dvh9GumtpdCHY7PmlzvPItKt2f?=
 =?us-ascii?Q?pSA2Wom4I/aCyK8oElvuRNGIx2MxHUFEjCItuRGC/WwjJGZcLJNwobhhq38s?=
 =?us-ascii?Q?qtWlw47QdA0RO49+FXExlBCqsR26k8HCRiEx4k2QwWmCHy8P1Lz+uAN/2wj6?=
 =?us-ascii?Q?pj88295cYeuLJD6A1TDSUtmvl3obkQql9KbI+hm1+GH6Lh8XbnGW1I2qDM+l?=
 =?us-ascii?Q?FUoNH63SDKI4o99gmgN3O8cvYnurmr2PpizfIMnynH63fZWa0ec4HGkJtP91?=
 =?us-ascii?Q?6ROL5isinP08m2axSAaFENNjA9L6BeqwEUFVrLBA5/SSxskmJMPTFuxAYxPG?=
 =?us-ascii?Q?3p25Yw4HJrfJlv2GZ18c9K/HDsOw41kOg7WFIrcgKQyxu7oPCHBA/3pvMKxN?=
 =?us-ascii?Q?P0NNPk6xLVALoZYqiBMGtDEGSKSmELHfDmEMJTdtYJsLPxc8td5rHFBRKYCg?=
 =?us-ascii?Q?aCI8Q2U9BHoiJsSSJQtADyzXqJEJiS/GS35l0NJzzPHuiGPPzuktBx9zmXA3?=
 =?us-ascii?Q?LUThYMIfW6FroGaIl01vipNnSEKONWsOR0AX4KK1Cz7ZEOACzsQkFOZkP8I6?=
 =?us-ascii?Q?JiXcSV+RMBWIOyPLSad4y13wj/vtY1oJSpTaOTC2Tn6Cf3y3Hvm5+RFXo0FQ?=
 =?us-ascii?Q?6/DpmItbTRhTVUaUMpQMI0SZjM69rFeHw9Rb8/zcr6cfZOrDcbz46vmdXuq0?=
 =?us-ascii?Q?9kvzZZILg85JMs9XgA0ZIB3C9Ao2ncxH6DaogGeu1FRjL3GQCqXaXJpp/KAT?=
 =?us-ascii?Q?cVre8bxvnF0BjEejw8rlhqP2A+/QJESx73ulImZQU2YDDRtxvZZZJg/JO9D0?=
 =?us-ascii?Q?4cWkSW9U1U+tPktlXYYBbKSZC8NMG1wdtDwkTgRWx3iH96VPkUI+CnwpLJkj?=
 =?us-ascii?Q?4eIAUb7g33WcskBDTCRRr17kIkWTWsk06CxmfrtQJXpoOQ6eeRuRcM+4ETh8?=
 =?us-ascii?Q?t6+7N8kaTTYz1z/ATKXLVcp/uFcmNf+DPELs6mBVGSoF8k7RPQ+4xtiHm5dw?=
 =?us-ascii?Q?RHHHHE5Z5Hxf+c3W2+tt2g9CUA9ca3Emk8UFwDgv3pr9IzfcBNBB6UnUFEDn?=
 =?us-ascii?Q?ZY4OqeYlsMjXffNaAiDsT6v9Pm8u5d4pxP9uNgsqtwzX62coyKH278qtCbMo?=
 =?us-ascii?Q?MnykG5HG2sAR6nmBul6sO7BN+y9QErVEwVt5cSytCQ8X58ygmsgmZYzZrn5B?=
 =?us-ascii?Q?vjpdVTGQaO6Gdvm4d/JEj0vRrTfb7+WDQhpSqcMXI+5uliiigJfxQIeqqEN9?=
 =?us-ascii?Q?sPBHw8Hn/ZWQj05Wob5gw9h8UNloUhSjGoMfSwmMDMXA2srnVuXZFmIjff3q?=
 =?us-ascii?Q?ImbvrO1eI3X4NBU94OQF3iL7jnEFgugWXj4JXcCSf+DqQezIsOFoNDemNV1g?=
 =?us-ascii?Q?luJWOYbwFd3IzitXj3IGCuGazZIwH11rQ8+q3ieFS1Z5YrZ3DoT7lsQkYuM8?=
 =?us-ascii?Q?Zb1KZwVkE6/O0FG7PlP8uY3FlVQ8kRg4BFhPO9mRmMFXJkA1lK0sc88aKlS7?=
 =?us-ascii?Q?8siGWQmdDNzpW7b17p6jXHXszedJgbj1j/3rylS/AWbRWGd77DTTMbSVCkgI?=
 =?us-ascii?Q?ATHVtYUhUecDMGo4PE88Zw5eK332zQJiwcj0UYR96ZLrWoFf+3bITqY3ZwoP?=
 =?us-ascii?Q?t02xg/LQHDwNolpmMTJTnvzQvw924xZ+/4u8mioZepXHxIQD288CqTj1Bfq1?=
 =?us-ascii?Q?/u6iNJjDQQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9350.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e2acf6c-5bb4-4e8b-bfb4-08df66453afc
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 07:19:23.7955
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rSG1+ixosOF3QZDRBMuYGyEfoIDv1JTKst0akPRsGETIsKMhksXWU8DO6WKVCyF+8bZoZo2ebj2IBOYq1833dg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9470

> Sorry I missed patch 1 of your v24 series. Yes, happy to drop the
> current_master_show() and hotjoin_show() hunks and build the
> hotjoin_store() locking and i3c_master_bus_init() check on top of your pa=
tch
> once it lands, or keep patch 1 for drivers/i3c/hub.c independent and send=
 the
> remaining master.c hardening as a follow-up.

Hi Sam,

Keeping patch 1/2 independent and sending the remaining
hotjoin_store() locking and i3c_master_bus_init() check as a
follow-up on top of my patch sounds good to me.

> Have you had a chance to look at or test patch 1 on your NXP hub hardware=
?
> That one fixes the underlying hub.c cur_master initialization and parent-=
bus
> DAA use-after-free on controller->this.

Yes, I've tested it on the NXP hub hardware and shared
the results in my reply to patch 1/2.

Thanks,
Lakshay

NXP Public
