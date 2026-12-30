Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.83.133
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798640214;
	b=45p7Y1K9IXuUXuElq7uAbUaXAt1SoVzCiGkKKW5gYtZsKw8ZS/8lt/vIQ5tS7s27e9Nf
	 D9w+wtCap08fvtde/SbSiTk/ed26JjSZHd3gPpL+hHnnkJZOd2rTgBLZ8Po12/9Iwt09d
	 hi426wPMJW8rMDc4fha+Z55NDYO9hz4K8n7Bzic1ofhG0hnhZs6oQWeR274l5lwUryj7h
	 /LU/lo4fCXlKpK8X7UwdgcbQ6HhI5DrL5HsktQ8c2puhJKsvmzBRURTcFckLU7P10l4jp
	 kec44XGaIszVr9t5EiIWKIK8OlDbzc5psdYX3M7it7Ll1Gt2HAIorxGGPZCnfz8+4Fg==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640214;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:From:
	 Date:Subject:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-CLOUD-SEC-AV-Info:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-CLOUD-SEC-AV-UUID:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4BwCF8tOb+I/8TD247KHODi1XYeBRaZI3Dkfxstfe+c=;
	b=jFKyMs3PE8D8KvGsKaS8XuEFpy4rEWLVeeCFrVNXJqjJueCDQZKMBNP1+bHnWAZLeeGD
	 xO31CeRj8JOkxfPA4Nhq7Ye+7JfEizEPiXj5K3bPgdd+puhytGDEgCdB7EYJVGY9mSJ1T
	 2hZwh+PyG9Out6lP0K0E3VVF1DPXLgy+RgCc7O/v7ixZt6LNdDAM9TkL/FZDBroSLc0nT
	 xQodOP8t17Tmz2kJ73SCspEFVEJSRlq39EzKxg+QVVpQeWHCd31A3PJ/y2TqJ+TKSLkSZ
	 if4GbKbtFgNCTrke12JISoGd4DsMwIdz+5y7GFI+IRyoEb1JSImgreH+Jttud5klW1A==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=P6s9zoy7;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=P6s9zoy7;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.83.133
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023133.outbound.protection.outlook.com [52.101.83.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD253606A335;
	Wed, 30 Dec 2026 14:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD253606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=P6s9zoy7;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=P6s9zoy7
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=mc2B+bCbx60DsqqMovnfcMoFObirwCRl2z0rQMUhZnHCM7se1/tjCvbp0KVZxaQ9OqegbPwHXpbwDxYlIdhOM1H+dtQWwvCCGYk2di8nzsFAVI5o9fSe1Lsn4nCisyVZZck/8GgbqXFgNBZjo4MumVfVFKbX/rDpioFbm38fhcl7njS4K8no6gBg0gM1nlGw/PTBZVkbgqO9QHO5K1+Nw75KjzX4YN6aD/YrRBgtth722YgFv7dAg0Or+Wrj4jVDRxQ9agXT/i3sAaL9B0GgKuRZbaOgNAy8y2+tWsPcu42hfY7H1pTXOiqzR8WHdsZ+R89CTxDJrxDu3bbaoylOog==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4BwCF8tOb+I/8TD247KHODi1XYeBRaZI3Dkfxstfe+c=;
 b=ncB1RJNmxLFHW5vzhtJSsnprDEEYk8mOAyO1fKOUEOsoqJaSI/seenHMTAMuzRVNvuI9OIXpiy7yx1BZ9tZqZ159T3oKHYubH8zxlgrAPX0iKTqrFlak1OwtQ6NmqgZjSpm0H9+FhQEPSrhilXCnNePirfjhGNGAiw6bkZKkXEpWu1Z9ZyuKHBc5tWUe/3lx07sbR+JNZgFopdQ8YRMBeXyg+yRU2OD4ck2IfYdWV5EOkLoS1Ijow+liKxkV2FDu7Asf+wkOfDxS8t/GgrJJuv342P/+g5y7uCzXzkKqIA28WSXqyEgldyPeYMkPaAtCUmtlSI3Dbe7k7zE9NIBkdw==
ARC-Authentication-Results: i=3; mx.microsoft.com 1; spf=fail (sender ip is
 52.17.62.50) smtp.rcpttodomain=armlinux.org.uk smtp.mailfrom=solid-run.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=solid-run.com; dkim=pass (signature was verified)
 header.d=solid-run.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=solid-run.com] dkim=[1,1,header.d=solid-run.com]
 dmarc=[1,1,header.from=solid-run.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4BwCF8tOb+I/8TD247KHODi1XYeBRaZI3Dkfxstfe+c=;
 b=P6s9zoy7B5/BR5Fxd2ZviI4WW8TPIteCwg03FT9RAGv2vCCPeSSo/ELvW2JRSmlSMyBjRZO2cDE0Ug1e+22PyjoLg7K1A3rEPzj0zyoCy5VA+Wa3Dvs/JWxScg2445huF4xjbMqgJURypOsjEVLsCIbRvRWeRzt21whtU/Mc5rgECg916L1kPnsGIc3zo0exLpC9lp6uz8mk9BCZ4tjJDnscI87MEk476tli5UET2X0fXJwiUWvvLsVtr3z+e4jHE7VvHdGgUWYaV7+G+0g0M7273pkPVp9zy2NRg5r1sykRENecG98HZRkRjuttHrgzjJXWCBaE3GzK/AINvvdoZQ==
Received: from DU2PR04CA0290.eurprd04.prod.outlook.com (2603:10a6:10:28c::25)
 by BESPR04MB12588.eurprd04.prod.outlook.com (2603:10a6:b10:100::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 14:16:48 +0000
Received: from DB3PEPF0000885D.eurprd02.prod.outlook.com
 (2603:10a6:10:28c:cafe::91) by DU2PR04CA0290.outlook.office365.com
 (2603:10a6:10:28c::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 14:16:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 DB3PEPF0000885D.mail.protection.outlook.com (10.167.242.8) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8
 via Frontend Transport; Wed, 30 Dec 2026 14:16:48 +0000
Received: from emails-5102185-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-228.eu-west-1.compute.internal [10.20.5.228])
	by mta-outgoing-dlp-20-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 2F888804F2;
	Wed, 30 Dec 2026 14:16:48 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798640208;
 b=a6BSAeYxAkTIfiMjqgsdaweoeKEs1qEKzX+vkC3pszMgy4xBLROPULOKQFoqDvZX4QB4U
 YKF8HqHPAWvdiUI13+WVgFY/2QJarbp0LEAcFW3vOgN2Dd+MIh8Kx/FTvNVkyqB7XCczyX5
 YemGEjG7HsZf9QPN37vsv1Pj5lvTPXQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798640208; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=4BwCF8tOb+I/8TD247KHODi1XYeBRaZI3Dkfxstfe+c=;
 b=U8OBga+eIh1j74zdXRkNXyiaYDzXwu+0av61OdIzy3/jsESP2hAb7Hxr55ahxgzn9yN5C
 jFdiR8IvEDZj66mZrXYnPkC7iGACJ9bcp1VQBIgejagcI+vmBxC1iG6OElwkpLxp/9j5Xne
 x1/uFJJWrPCA3Vqx+185qxtpfu9lcnM=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4BwCF8tOb+I/8TD247KHODi1XYeBRaZI3Dkfxstfe+c=;
 b=P6s9zoy7B5/BR5Fxd2ZviI4WW8TPIteCwg03FT9RAGv2vCCPeSSo/ELvW2JRSmlSMyBjRZO2cDE0Ug1e+22PyjoLg7K1A3rEPzj0zyoCy5VA+Wa3Dvs/JWxScg2445huF4xjbMqgJURypOsjEVLsCIbRvRWeRzt21whtU/Mc5rgECg916L1kPnsGIc3zo0exLpC9lp6uz8mk9BCZ4tjJDnscI87MEk476tli5UET2X0fXJwiUWvvLsVtr3z+e4jHE7VvHdGgUWYaV7+G+0g0M7273pkPVp9zy2NRg5r1sykRENecG98HZRkRjuttHrgzjJXWCBaE3GzK/AINvvdoZQ==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by VI2PR04MB11243.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 14:16:36 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 14:16:36 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 30 Dec 2026 15:16:33 +0100
Subject: [PATCH net v3 09/11] dpaa2-eth: Remove the debugfs root after
 unregistering the driver
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-dpaa2-crashes-v3-9-fca80faac3cb@solid-run.com>
References: <20261230-dpaa2-crashes-v3-0-fca80faac3cb@solid-run.com>
In-Reply-To: <20261230-dpaa2-crashes-v3-0-fca80faac3cb@solid-run.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Ioana Radulescu <ruxandra.radulescu@nxp.com>, 
 Robert-Ionut Alexa <robert-ionut.alexa@nxp.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
 Razvan Stefanescu <razvan.stefanescu@nxp.com>, 
 Bogdan Hamciuc <bogdan.hamciuc@nxp.com>, 
 Vladimir Oltean <vladimir.oltean@nxp.com>, linux-kernel@vger.kernel.org, 
 Josua Mayer <josua@solid-run.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: FR2P281CA0026.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::13) To MMZPR04MB400504.eurprd04.prod.outlook.com
 (2603:10a6:190:28::8)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	MMZPR04MB400504:EE_|VI2PR04MB11243:EE_|DB3PEPF0000885D:EE_|BESPR04MB12588:EE_
client-request-id: 7c4f0fac-a41b-4b99-9e62-fda58b2288e9
request-id: 5465952e-7fd8-4ebb-1f0c-08df667f83c9
X-MS-Office365-Filtering-Correlation-Id: 9d7f67e0-2ceb-479f-0643-08df667f8aa5
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|7416014|52116014|261223233116899003|366016|23010399003|376014|1800799024|10070799003|56012099006|921020|22082099003|18002099003|261009221227099003|261009220027099003|261102123227099003|261022075727099003|261009223327099003|261009223027099003|261021121427099003|261026121527099003|261021123027099003|261009221727099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 +IP9KnTLgntiEhEZAaYEDkSly/pzYpxwFOsmZms8WV2ZqOpkYKD2B4hSPT7cgR5cCmbvu1pQjWLtaVZFxyinTOQtxdW7n3qofv48WslcqsTd8YpHPKe+Q9glwNhKdUUuArGXtTuCDhaOWkHhqRDGjIaI/of/C6AhlRGO1+YBmx4dT1M3yzcL9uLmmdxCI/ctraGE62n5BlpwlRtCkoidrUeN9wuPWVMO44/U2qtZ5/aczHlCGIet8qH5OYfoG35SL/2cK8A2K3UDqE4EQoyxwUFe4V2NmmPGEns8fYSVaLcEw3D/+ktjkUaMl6LbuJr00lFBxGts4lJrC/hRbMWRDSuHyvCZHbrIPSlaHNFeBXm+Ny4Um9w0UWZ8iPE+7DTEJIEHKK+5j+3Fz0Y9S89Gtcmx3OQLI6OY2kCGUSZraPIWQvnOKWTMvuQBF3f6aTaBkWwSulyT+fyj+I3qyvZfMU/usi2i/gbdMUNmxWHpyhv+IDcAce28dKIaSy3MoNfcJgje2MW/Fu+NYRrzfBiYt1Fbn1brkcJnhoBKWWrpr0L/4VV0PEyvMp1P5L1/UQWo/b5h9VeKF3UU0Q32kC0V9wHyrjwj0tOUf/MN+TsXbxnOBARLEfrhhGO7Zsyc8KlHSE0Y6GISaulHc7hJoMsPEmY6RkpUVr9ExAfPIAFx8g74Xq704CMYKBWRR9oTWqKVd3H1eVCxvNKPuAw5j3Sr8Q==
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(52116014)(261223233116899003)(366016)(23010399003)(376014)(1800799024)(10070799003)(56012099006)(921020)(22082099003)(18002099003)(261009221227099003)(261009220027099003)(261102123227099003)(261022075727099003)(261009223327099003)(261009223027099003)(261021121427099003)(261026121527099003)(261021123027099003)(261009221727099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 Tby6yz6RNqu8BxYxOVh3Sge/V76NhE7M+lLVEZm8MR4s2xGrWoW4DwY0inu3LxFCGeLFj79KqUWhi1+CoVSVNQujAvPx7Vj/k1Fg1CdAzPZ65cYQUQxYKwuKXHEsg7Mh76KkgIITxB/rNh+v0ZPvhjO2rA2LN3gBVyZyztlikz/1jJiOaENrAjrexl5eHyz77DtaWT6NitcNyXviXywgTaT/vTRbh+ATHi6HD5vj+rbLEnti5JPXJe01+qVYUDzXHDt0eLa6J2nzIMuxpOJc6Arc6QVd1R5GL46R9nvarcu79faABwxfEiNBRu+90AoML6UgP/bS1IfDVaqF51pvnw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB11243
X-CLOUD-SEC-AV-UUID: c147fae92f7e46a4a3a0aee6689ce8e3:solidrun,office365_emails,sent,inline:68ce1f119901bf6805c4595a8e2a14cb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W3A9nD/6BdsoPNp/nKweE7BXJ+e2PQphCWz1TsO3M7+JFY91narrwkb0t2W9q1p6KRBLgqRS0zGqZxTkh0kUmnXv4b6S91v+0qA8g8wll3pqgYX9W2FvibMhhhufsX+U/wW4DyzywQ6lLRrO6kArDwVAwtgQL2OJZuDr3vI8xi/P5MoERL8mlIfvR5d/jyZ0AAeonwb/y2GRUxFJbiPfvePgfaST4WCAgmXb+5uEWbJK7985avGGJr7xETIsYyE+7P9/dXhr/9M38uTRMgN9tvevtLiSqgbKkuskgv5w97dQ+tVBgamDI/e8Au8phs+MYGE1SjqZ95MNYlGb6xZIxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4BwCF8tOb+I/8TD247KHODi1XYeBRaZI3Dkfxstfe+c=;
 b=Qji5s0px5YxJaZRKYCd3MjLjHnZgPqdgrczd+1Ysux4UlIe2+dkPSFD6QbXT4CbOb5EyEyuPh1XqWgYGQpD0EJnkhILIKazQCx1FPz9cO75Adk6wXg/H3nW7uRC40oNdYHzUALbzyAgYj7bgDmP5xbULIuJKZZujbLIqdTtnXOpfD7yWWqHdw7/Hog3GHu/SG3VQWwxds4ZvFHBEaABqlisXN32DcIx/IfEBz8ciYBj43WlZlm3qM0hlgxUqB3Mzfn4nNxfeUTk/7UxtMpYGCX+f5Hlp0jwd2FZ5+ZMtqDyfQhTcq+Z7AErE4+ZFhd4yHtJAXU8HYyOFbOUggK+jyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB3PEPF0000885D.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	5465952e-7fd8-4ebb-1f0c-08df667f83c9
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|35042699022|36860700016|376014|7416014|14060799003|82310400026|261223233116899003|22082099003|18002099003|921020|10067099003|261021121427099003|261021123027099003|261022075727099003|261009221727099003|261009223327099003|261026121527099003|261009221227099003|261009223027099003|261102123227099003|261009220027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	SUBTG9TC3lQpwI7cOGexvGJfO0uDI2Bp11U15BIbOHSbQ/FGJk628pizbJUjJTmvrAssFpEne/PuNxFy4Y0eFZPqmj5p2mhQed0DraXoNtgU1a8V8t3zuGuY8pFDqHDog+vhbP8vx1nDHh0GQELeUFr+fAtowB3l1fnPDjjXYBemoumBTfGoopi6d07BHAGiyZ3bVugNAbSn+iktHsq+4gFpQbJIQKZaKPG7GlLaOYd/PdSzS2aWe+WdmMwq2/2rzWsHkOY+DBEtTpOAQeabPonftrSDnvLVNf0xo4J5IELrCCt1+ck5qXutIcVoyZvmF6PNMIylgnPpg/Fvk9k6SBd0KaoxnZceM1Tl52gRqFVKBK/rPBwxexwbIflaiw0DQzQulUKnWIvZHhfHXqHVIM1mH2wghP7zYf0JZ8NjBKwczXI7wT+ylSUglYiMMpHSkZ+pZETjqd3yjJ8SujDcAhXpAmY5lAS17WcQhLATYOP/rsaCANKMKPzMIbqIlLqWJ6caQMNHIj1WO7VpJUx7TQg9NHXYnPjqsPEV+PL5TqkUtaozVn1JKuoZEmQVP4C6Q74DbRPIfaX+MxYNipecfS1US+yiS6X3+etAjPZF6BAwrFp5eeQ0bq0/td793xjOgS3EolRS+cPrGKeo1s7sy3RjoXxOrmoOwI+N9O749Yf4qQyfyTPGhKFSShfsMYaI9ZmRr/+34ugy59baEaQrPb7IxrtdW0aU893fJ6w6akWlCku1tSlTwP0mdh02xb5A
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(35042699022)(36860700016)(376014)(7416014)(14060799003)(82310400026)(261223233116899003)(22082099003)(18002099003)(921020)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009221727099003)(261009223327099003)(261026121527099003)(261009221227099003)(261009223027099003)(261102123227099003)(261009220027099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TAJRKkexsayfz347Mp54oKLw3lX5BwA8Hcf8wSiMD1KuFlYGCFs7FzF6i5LwMrznCHUURuBoX/YcPcBJRFMa9C1yI8lKm9vE4IvlUgph5HIAhbeHGtjEuCm6fxKqyDd650QUHl5zUz4wbbn7Np1rH56tb7DueKmO8ZCzusZPF2qZ7uneelH6tvy5tbQEsQk2Q7tYFQD0z6UWrYDkyH/cLk+l+7cav5ZRgcE3pM2smcSwAsshXWGRiQKnkiQwCc4+DhJhEoIgFat3WO8B7cAw/UTnlgzaHSBcgqi1fTZjLVhDksrFFxviF33DUuFi/JMivBLdBhdn5WLs1r6aMB/nOE369vizTAVHX+B5cjPRuoVd5xCxGc6Str1PS8Q6mSHjOYqo1yQOoALz1+e5L7txKiuL4lxVRxkTCsaPpQ8areFwCf8D8nOPoO/w8O37RU5s
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 14:16:48.2392
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d7f67e0-2ceb-479f-0643-08df667f8aa5
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885D.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR04MB12588

dpaa2_eth_driver_exit() removes the debugfs root directory before it
unregisters the driver. This also removes the directory of each DPNI
below the root, while priv->dbg.dir of each DPNI still points to its
removed directory. When the driver is unregistered, dpaa2_eth_remove()
calls dpaa2_dbg_remove(), which passes this stale pointer to
debugfs_remove_recursive():

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000098
  Call trace:
   down_write+0x70/0xc0
   __simple_recursive_removal+0x64/0x208
   simple_recursive_removal+0x1c/0x38
   debugfs_remove+0x60/0x90
   dpaa2_dbg_remove+0x20/0x40 [fsl_dpaa2_eth]
   dpaa2_eth_remove+0x3c/0x1e0 [fsl_dpaa2_eth]
   fsl_mc_remove+0x24/0x40
   device_remove+0x54/0x90
   device_release_driver_internal+0x1e0/0x240
   driver_detach+0x54/0xc0
   bus_remove_driver+0x74/0xd0
   driver_unregister+0x38/0x78
   fsl_mc_driver_unregister+0x18/0x30
   dpaa2_eth_driver_exit+0x1c/0x1088 [fsl_dpaa2_eth]
   __arm64_sys_delete_module+0x1bc/0x2a0

This happens on every rmmod of fsl_dpaa2_eth with a DPNI bound to the
driver.

Unregister the driver before removing the debugfs root.

Fixes: 091a19ea6e34 ("dpaa2-eth: add debugfs statistics")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index 73047df4395c6..7a5671c9ce755 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -5200,8 +5200,8 @@ static int __init dpaa2_eth_driver_init(void)
 
 static void __exit dpaa2_eth_driver_exit(void)
 {
-	dpaa2_eth_dbg_exit();
 	fsl_mc_driver_unregister(&dpaa2_eth_driver);
+	dpaa2_eth_dbg_exit();
 }
 
 module_init(dpaa2_eth_driver_init);

-- 
2.53.1

