Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.83.127
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798640211;
	b=nr7zjvN/Gzisg2yMIbsq6mOC/rYjsrU/2THhlq4ZgVKo11+8/BJCiMs+sHCxLB0Oh6m/
	 koozE0bLjpSn2vNho3rQFSQCNUB2Iun1mhz4EVtFBsLSnIMf7dtq8ixUJg8JqBgUy4RBL
	 UDAc5djGbJ9GgEv2WMfYUmPx5YUjAmSDvHNjAWOHUY7Mk3RADI/OQ/GJC330di+OjbN/A
	 mq1TjchZhLhM8PpQKmANScYE5TgteTBSoar+Kxzy7Va8n57bjVo8O7s97liufaYy6aZ2R
	 udOfq1livm886VrvuipWR2osBzB0srFBFmsEea7yuhDeqyYRT/Re1qMkdDtaQ69483A==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640211;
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
	bh=BQhEiqBPkAHh5An8AVz3XC9QVjwY7ESKN1S5M+F7c+4=;
	b=z+QCOASlue+lW/hCaLCr18o74lqK7zDeXVU3gPOwQH3QZwEf881tOKKlKMe/HWlW/FV+
	 86+7q04o7mPqLPYSTqKhII4EfJ/Tx24ZdasyT8meCpkzkwVxZ5qNllou2jz2E7Yj98LsG
	 IOi/2GdRNFcG+I0vJ46lxyYH3eoUxCT47HTy6kbceYCpae8LYsw+1M4PCgVmXJ/IupcIt
	 yjaHtRjcZMjpeGDGnaiHjyQpWaB2YqI5E1rC3hkHzwmI3WKHODc1CV39LAK1jqYxHoO3s
	 GpatG9U0MAjPMFZWX7C+6KO0NCY69eelSnHea12YMxsP5QMwd5u1aMwQzRsRzCrvZcg==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=bPMvNnjq;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=bPMvNnjq;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.83.127
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023127.outbound.protection.outlook.com [52.101.83.127])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4EB8606A31F;
	Wed, 30 Dec 2026 14:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4EB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=bPMvNnjq;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=bPMvNnjq
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=BEEWYaAVuPbAr19tVlHJzDHsP37WBBeLCiMVPQ1mvN3NsbgUbBE4QhvS1g1N7KcQpI3e9rKTS87ns4WyORNChKZVK2Y9pJKK5j4MhoVIFCRvSzfVsh3ttCX/HhH80UFTpE9+5sNw9BLSrj8ODabRMQHo/d1YuIR3ODLaKwckWnhBZ2gKnEcws1zEe8XrnbZNQTOm4+YPW7pEWdsZAs/PkCRrbe98/XRdQNY+jZr71bzvhVbL0Gcqi9afoEfb/VbCZ/BJ+qTOyA/J+PM8hD/OIydzD2N7czIb8iwgr7MeveG6yf4DyhPrzB/IAgfdpENuyhkEsM75wbZ5h7G41gGSLQ==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BQhEiqBPkAHh5An8AVz3XC9QVjwY7ESKN1S5M+F7c+4=;
 b=VY0voTo8B//3l3axoexWuvWC5nKYW0Ed3k4qDhQcxrd26diDJ1OFB4MuqAw/8U8C4SO4lG+MSHIIDbfPWMBFRALfVVAs6q57y0E948/GXiGJuahpZUXFOZ2J0MSMy7WS5SMDHHsupDUW41hxPvuHxJfUXgFxTEb4/CQJde64EpQ9Jkx6wHPrdAG0LrjNPnCnrqpvr4OOvQaMIf8lKMnSrG0WLheGKTp+U4hmAxKGC16gQcAedOtKIZPK+NToQwd3aW0wSNiGg1DYeZNawi1ojwkDGJGcAs6GrcVMbtDFCFzEvZwiXnqIIvbNvjyYswB54BwVP8R59yaRp6Wg8SlqUw==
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
 bh=BQhEiqBPkAHh5An8AVz3XC9QVjwY7ESKN1S5M+F7c+4=;
 b=bPMvNnjqd/UlU8npXgjhxAfHwnFSE+EA50yojB1q74m2+LUj0ANL2oiQOT1k0l/ZyODXvBlkjiSqNDe7IT3HBCUDCxC1Kvly6QfNfhZka6vAh5Zt/a9oDpDJqpIS0TFjVMlHqlFr32msClBX7/AHbWNgXdw84CW+3I40ETR1wurycPmFBG1tHNd2UF+bOlmbnHQSPBD6STlDRWq52/12KVZKADdKs8Abow4BmF2X6N1fdJkKM3LIe9TepJP/cT4n3ILDU9s0c86xkorwhYUPsjNGgi/8xaVGy4cZbs0cP1Xa+p7OwTiE6ZmCwjT4U/le81GeAZf8iZPp/r+AmevL4w==
Received: from AS4P190CA0063.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:656::14)
 by AM8PR04MB8036.eurprd04.prod.outlook.com (2603:10a6:20b:242::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 14:16:45 +0000
Received: from AM2PEPF00070CF2.eurprd02.prod.outlook.com
 (2603:10a6:20b:656:cafe::d) by AS4P190CA0063.outlook.office365.com
 (2603:10a6:20b:656::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 14:16:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 AM2PEPF00070CF2.mail.protection.outlook.com (10.167.242.4) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8
 via Frontend Transport; Wed, 30 Dec 2026 14:16:44 +0000
Received: from emails-6407470-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-228.eu-west-1.compute.internal [10.20.5.228])
	by mta-outgoing-dlp-795-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 905CD80498;
	Wed, 30 Dec 2026 14:16:44 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798640204;
 b=kcVrFYwdzZ7F9QDxDp9NeYuIldwzIubpPaIT/MHs2lzvH//6/NbHcC6v8JTra0bLH3j/4
 VwUasDcC4gTZtqPkHpZcoZBlzbaWmiaAhwwfxX4ItIsETWRipwdzkRGKW69pOGBuyWLitLR
 +EAZ7LoP/YMksUJWaqJdRV4cK2+YZcw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798640204; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=BQhEiqBPkAHh5An8AVz3XC9QVjwY7ESKN1S5M+F7c+4=;
 b=JHgteX1N3jGlQMmVw7d4pcdzhheWuSvpdn1dRY0+oc9C3MPfLFEY0zPZHvNshCTEqgOF3
 TR90XTfByM0vGvxH6j9VSFkr75nZMjQvx9Jw468nCbtTJnFWHJA3fWz5UI4eRT/HfyZ/q/F
 dVTqbES+Cgvh6JJrsWllrM2skyd8Edg=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BQhEiqBPkAHh5An8AVz3XC9QVjwY7ESKN1S5M+F7c+4=;
 b=bPMvNnjqd/UlU8npXgjhxAfHwnFSE+EA50yojB1q74m2+LUj0ANL2oiQOT1k0l/ZyODXvBlkjiSqNDe7IT3HBCUDCxC1Kvly6QfNfhZka6vAh5Zt/a9oDpDJqpIS0TFjVMlHqlFr32msClBX7/AHbWNgXdw84CW+3I40ETR1wurycPmFBG1tHNd2UF+bOlmbnHQSPBD6STlDRWq52/12KVZKADdKs8Abow4BmF2X6N1fdJkKM3LIe9TepJP/cT4n3ILDU9s0c86xkorwhYUPsjNGgi/8xaVGy4cZbs0cP1Xa+p7OwTiE6ZmCwjT4U/le81GeAZf8iZPp/r+AmevL4w==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by PA1PR04MB10961.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 14:16:34 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 14:16:34 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 30 Dec 2026 15:16:27 +0100
Subject: [PATCH net v3 03/11] dpaa2-switch: Free the IRQ before releasing
 the MC IRQ resources
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-dpaa2-crashes-v3-3-fca80faac3cb@solid-run.com>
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
	MMZPR04MB400504:EE_|PA1PR04MB10961:EE_|AM2PEPF00070CF2:EE_|AM8PR04MB8036:EE_
client-request-id: b4b9c343-e462-4602-8b0e-8c79fa9c7eef
request-id: 647d2d04-8b57-4b89-6cf0-08df667f8228
X-MS-Office365-Filtering-Correlation-Id: c41e3993-f354-40ce-7ef5-08df667f88b5
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|10070799003|376014|261223233116899003|23010399003|366016|7416014|52116014|1800799024|56012099006|921020|18002099003|22082099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 7/jhtOBKIwMdQtAzrkQDC4DsdTnNa84M9R62JM0unHtLIl+XAwWGHj6oYWPdj5Ni1Rf2O2G6/WeX6h8nSeppehtxMC0CMhhRm+sWbpPsuqOMc4JXZb27CPYgSUt4B1ex3MlmyVG4vKRXHC9S+zH4AZO6bh75KKhsP5FCtlEjUrwD0X+Rlq/48De+ptGZtOyRo5HtSHVc2suGRfbeIbAu8MHfw3Jd8q6H6AOdnutZpKyT2aBJxH3CnF/YJJ+h77Hj93assaF6YRGnh+20F8gqgYYgOyRCaX+Fv2ObZOHZSkQj4yvNNLsPqjrB+5VqedAEVnPicS73lEdFMpGxwFzDZBpgtyZjeVtw+vHTWSXrlZNXekwRFWJe3Sk2sTrFG/40JSNu/axb68Y73RZg7B6uFXOUUMKs4+hmBVHyDBEB1LAqaS9pxBnzcO0ery96A4Y9uSYEI41pXP+hhoNMiPo5dSSD49124raad/tgxTi29aUaq0z0dU9cqtD6QtoAnL0RdrH0oee9GjkH4ix8pIjcK31JYk69mgWmAsr0IYhFkqmDR35Wi0snN4x59WSZIeEaLqnWOqhV8S+SMvTttHm3TMb7nZ83W8wOFLeh6U5wG2G7LzEGYrVCagYmUhijUk1PuLOucT3bC6cddSYUB/Lo3DSZZk5NbDwq90rDJIfikph7vL/cKbIuHBNwd3Y+PT59/5l1Ve64LzAActPOTgNuBQ==
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(261223233116899003)(23010399003)(366016)(7416014)(52116014)(1800799024)(56012099006)(921020)(18002099003)(22082099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 P69Q6DHc91Qs+4uKQSvqNLsjhJU2pAWYV3ActU9RcFuD2USJZoSDLlontVdxK3AbWi5pnXwfDAxVxcUsfgwK4b42L6/efInjI0dTwdWyzmNs5KCtgQu1OqwNeXwCTORsvn0mqW8Tsaqe7Ri4Hxrvb7sqWLtSZQoxYFtMBWCbCDeHi7lja7wzDsAc9D8BQR6TQp6SCtrYUtE7f7Qiu1YTdE4qTBWNA7k+hYrgrfFx88u9K6Gml1Ew9lHsZqI1b2YSRHQ7lFhtUa85TVMvSkkfKL05FkLgRVIvLztC0ocD5ISLIIAt2g37XTE5iKI2I2lEpMWPuzGSR/ic4EWZHjplZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10961
X-CLOUD-SEC-AV-UUID: f70beab64c6d41f29e2728bce077f0e3:solidrun,office365_emails,sent,inline:68ce1f119901bf6805c4595a8e2a14cb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jA1hLL3bKPTcT4/3RvdfrAgvRt4FvBUpqfLGiDd72R1if4WnY5N8pFKZ4maIDFIwUMXRrVyqdim7Mh9mGOe5+Xi6WHwI79iHCw0NETN1goL4WQJr2j2QMHbv3WeD5ZW28xCUNxGKsQKMYc+/EDwv6dd4/dDugDOCiwix13q8x/zbQ9fG8idV9769KmiykvtTZUgi5zU5MbMpseu19rM+iJP6rvxNq/ap/mnz9c9bqZFiaw5FDwy5i05tor3eqwVgJ+1hxUSOD7t24s556gewe5+j3oDABqa73Fs7DYG0orPPMbjBSlwSI56sRCzAsyf5O9mvTFOp4mSjl8jk6QLwQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BQhEiqBPkAHh5An8AVz3XC9QVjwY7ESKN1S5M+F7c+4=;
 b=Gb8YfEfR04VV+wrS+Gym92rsNNFHoLFxudlTexTE1uYzIKRddw6iNQ8/6S1ktkuO2nDXTrcqREjKrC9+W/pfjyxxdtndjJVvrKuRXWO/bOGd2UoNUOl8peSsEhiJ/UWn7KzVTNpef6EfIM8ndL6yHV+PqPEk6mmHsgRnIUYFGBBj154DPpC1n5oMo+FNaQSuCk3xxCJ9vH5ogoPDuNvJfiVvsL2ZrdgYZR9ZuwPhEgeYUbKwdoWcgh6BBaP/Xtg5nAU0n8wK5Iafcw/2DAZcNnGnvCbc+jFmQMEHx+tr6WKfADw3IpuWJfYElRtGqGqOCFi7yizslEX6S6gVpXBVDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AM2PEPF00070CF2.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	647d2d04-8b57-4b89-6cf0-08df667f8228
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|14060799003|261223233116899003|82310400026|23010399003|7416014|36860700016|1800799024|35042699022|56012099006|921020|18002099003|22082099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DQM0P0/Qf8Gb9qqm8fCWUJ+02rdCbpc3VPUZbFJzKLtr1/1mDt+/4i2/2Ohe990f6rV7VUE3ifrZDecKKHVr2o5EAWX5OXYPfp1VXmhSrYscME7zw6tH0oPo6pVmSTaKO1jAPxTb2Ge0wIukGdqWI2AW7MNJ90iCSDpunEpGwRR2rvXk4aIKVbdzpzvuzHVnQ7fykqMQCjWyoyzBvW8cBVEelA0iH1Dkq1D+1ZBpUP0idWSniyOi+U4wLuwRYCzdx1QdkyjjdK8Zaevy6IOi+Ifge7d1io9fU+7Ic1wRx6r9VHdpGyoklJFdT0J8J6a3zKNQpar7SzB5Sf6ax9Cm8pk8OWMDZig5/rWmN2qA+oihfwddH/J9rpSSDmPVp9BvvXZ8StvNGVdnd2oMlPYrGxJZSBLrTJDVEz+a+WEH+DBUr79yP3FQETUxixpAAv9/jpqjkPOracvxeEitRMlLXrjb+JeFGXs7xGbejHXzsD1NW7biv+XczQc6yrcUzqJr4FVn8Kc7QKi6kWzDEbfRn5PN3gnLcp46TVhGukFs5kZfvtzUDbOZ3VuLxFZaPkGZiff6PK4YmGmNtSgc1C4LMLo/c25FvLq6wKLppyyd5qR1RtocDLrvfF5mE6YhtkO4JzfzxtkDMHO7WE1IRXIskrhYYt3FaqXS6FZA4glcGj1s0gpJDem9fzB8FcinwJdZerpkn7YH3kZC15Xq0LY0hE5EdoFr+8x7ZuW8l0fP4/BkOtvj/772FbxdlA8hCspn
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(376014)(14060799003)(261223233116899003)(82310400026)(23010399003)(7416014)(36860700016)(1800799024)(35042699022)(56012099006)(921020)(18002099003)(22082099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qxi/c5BhQ5UhmxyhHDhO8G5p7yla1iJEevgT6iyiiey8s/Qoy0sRP2Pl2xt3OByMzQXVCIsf/xCTR8SBsbxX/Wz8btHjGwpRTC44fpCnltgu83uIQ3/IcIls9crMa9sZ6MVeCYhXy00eAT1lzgIEz0UUQb5AngR22BtiyW4fec5sXqYlk5xAsilk51OJH+Z1Y5X7vNo2K/yO9d7yUNFSltGJ1tL46pu+yGhhPIgb1YpyvgAOV82U6IBsIqHbO3mhaTgAjsCc4d3O0LFxa0AiCXY47fejY8pPYu12cvDMQv8p1kRkyCgyIwveODOhi8Mv+ZCsyfSpkWJFMVvULWxX6d8wlnWGZl7GCWmlHtg87k2AwMGdNTFVbwEJDYvR4YEum5booKM9KrLI+VGdp8HZHnR8MqGL4Q8ZFpE7XaJ/ivJiIkTMRZ3Yp/iDD5V0OeY3
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 14:16:44.8089
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c41e3993-f354-40ce-7ef5-08df667f88b5
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM2PEPF00070CF2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB8036

The IRQ was requested with devm_request_threaded_irq().
fsl_mc_free_irqs() returns IRQ resources to the MC resource pool without
freeing the handler. An interrupt can therefore access the freed port
netdevs before devres releases the IRQ.

Explicitly free the managed IRQ before returning its resource to the
pool. This also waits for a running handler to finish.

Fixes: 44baaa43d7cc ("staging: fsl-dpaa2/ethsw: Add Freescale DPAA2 Ethernet Switch driver")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
index d853664b1061b..5a16f90cdae7b 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -1830,6 +1830,7 @@ static void dpaa2_switch_teardown_irqs(struct fsl_mc_device *sw_dev)
 {
 	struct device *dev = &sw_dev->dev;
 	struct ethsw_core *ethsw = dev_get_drvdata(dev);
+	struct fsl_mc_device_irq *irq = sw_dev->irqs[DPSW_IRQ_INDEX_IF];
 	int err;
 
 	err = dpsw_set_irq_enable(ethsw->mc_io, 0, ethsw->dpsw_handle,
@@ -1837,6 +1838,7 @@ static void dpaa2_switch_teardown_irqs(struct fsl_mc_device *sw_dev)
 	if (err)
 		dev_err(dev, "dpsw_set_irq_enable err %d\n", err);
 
+	devm_free_irq(dev, irq->virq, dev);
 	fsl_mc_free_irqs(sw_dev);
 }
 

-- 
2.53.1

