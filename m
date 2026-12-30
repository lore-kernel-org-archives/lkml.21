Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.162.112
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798640216;
	b=vlWyYgFFS7d/Es+yNHvpc7/nUCxymfGEBzjO4Jfg8CULJ/D+720EmQXHFH81FMppnBc2
	 ySwS8aBNLzVpKlBJwnz1F0+9XnzkORn0p7HbOkUNhcVff+h7bMJ9tpnpadPmxZg0GuaLO
	 RIxhtd8xQzTInQnEFULvTgUuHvDOplgTiU/y05vTzBTDbh/Ol8g2lUY6BVaxv0cfymYqx
	 by2GiGeO2KTXbc/bIsZGhXA0/ELLUb4NSh2hWo7omqS0D4CfIPh/9ERdTq903wr9oMq1L
	 vwRAkw+QBI7zfhrdgB2DdXh5rQ+NX3tLIbSB6IMBC1jL78UEBI50XdvbL/lsDsge4Ag==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640216;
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
	bh=fxXRfi7S0wrPRZJWmi7ETAFmwCt67mVuAtQSPryFqks=;
	b=NOkLGqr1r8SgV2ucETrir0KlFV4z4Mk1u4HS4vj5KcaZ3tpi4YC272k5fUUpuD4XZ8CT
	 WNTAh+y+KvrW8h83ptAdgfKR5TvVEjRWWcD01lbfX+LgVRAx4FCS2s8tjR2KNOiojdf9L
	 KgkOg8d687HKcFK0DjRjb/00dXfrBe7dtcTFqOuTdf3QeYVgJypDYa4+zS3Cfazm0xr+n
	 jU1eDPkbrv0ckWXhpKOlNYvo4bI4XLXbLAxuEHAsMHn77PT6Ky+j/TL+ZTflTOg2ZUL41
	 KDwypPY0V2Ik1SzPa7S0KmMaiGOecZq39AOke66fmOQ9goOr1dCT1ls56uE0wrvp0sg==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=t+yOq9JZ;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=t+yOq9JZ;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.162.112
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023112.outbound.protection.outlook.com [40.107.162.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94978606A69A;
	Wed, 30 Dec 2026 14:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94978606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=t+yOq9JZ;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=t+yOq9JZ
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=ZGeEaSqojeamlI/vyIJ+ezF9zZgyxubiE+8fZPHvD8N0+oeJTh4L/9c/TL8pxciY5UxqgJU1D9kJgRRKGvwcrDHobj1Mf9mMSrZMyl+bH+VrjoozmWti6qBZ1MLd2wmvWjKgVUgArNS2ojuZxup5B4P346e0aSVriAGenqLfTg10grGKXelAFcvIlvXzHvvZQl8qREFxiswm05VCxZPXuLtL4peomJWraHk5KBEPb6x0fQgKpqRK54cmRwM+1FCYeiv8C6jfvQlNTe/CgVXZTrmT+eCx6OrFZ+MUIoyvAtjseBzz9EHypOJNGJRa1/BHRqT9UM4TIlACD1o7d53a+A==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fxXRfi7S0wrPRZJWmi7ETAFmwCt67mVuAtQSPryFqks=;
 b=OCR2VS4v1YeGRAVZRfiVa8YtJcgbQiogf90RLyu0DFcaLH+tB1kI5M8VrYZ6u42yKG1YlzviouhQbWXR3bzgdTjeuEQiwjxQI63euk/TntbHlAznwKKcN7/Gf8mvTxZ19PGouMrzBaxgNGVG2VU2k1+DmQyZoLpTVfEwMinMPGA5vVaHqlS74L432iEWW47zNJmAZh6FHIxrdMxkVjhhjKUMHTzlRtllvRfWuCrc4nY6z3ALxoD4Tm6UeWdqk4Ht/6XOBHCNRgBWTfHZP+ELyNwffIZtea4ApttKF3Bx1v/iHd+J820IBGZnPU6y+gqnDvfgKcTwVBP4Q2q5QmeTzQ==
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
 bh=fxXRfi7S0wrPRZJWmi7ETAFmwCt67mVuAtQSPryFqks=;
 b=t+yOq9JZGU+vSLz0HYD7suY0fESH3qAT6QLGZKyhvND492c4uK4SPD5C/67pTvTKY3O3iolhaSptLtLLt/DRz1jDqIE8g3CR6fpMZRUsqugQ5fBjdlxYyQl9qs/Qck6KUI3sRVwrE2SQotie+43EP2FgO2oACn7yfe0CsHqeOo50CH54Iv80PElLdhdRnR6YLSNjx4yqnl2lDPVRlX7rzyQqGhVxqSqD5G6H10JjXSOq52Wu4Tzl+WbTQFDJbw6Z8B+snZ2k2W4flC5CdNTBlSiW50WzzuIg5bCaEhUq3w4LDlRSj8F9P5kMX8h2DA9JFTqst1+px857KKkln9ZZew==
Received: from PA7P264CA0120.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:34c::18)
 by GVXPR04MB10203.eurprd04.prod.outlook.com (2603:10a6:150:1c1::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 14:16:47 +0000
Received: from MI3PEPF00008498.eurprd03.prod.outlook.com
 (2603:10a6:102:34c:cafe::10) by PA7P264CA0120.outlook.office365.com
 (2603:10a6:102:34c::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 14:16:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MI3PEPF00008498.mail.protection.outlook.com (10.167.240.183) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8
 via Frontend Transport; Wed, 30 Dec 2026 14:16:46 +0000
Received: from emails-1334165-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-239.eu-west-1.compute.internal [10.20.6.239])
	by mta-outgoing-dlp-571-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 2ECF67F020;
	Wed, 30 Dec 2026 14:16:46 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798640206;
 b=XaF7KQMUsUEe5zXCNBD1AU0AoN7XdUKvA3kV7npvPWBrXKTLl0EM4Pfywcm5WeZociuwE
 zlySzIfjVP8fHnLJRQ9wxxE4p66D7iiodqhJ97DCMP2VECGXVqQKp+rBpL6qMSNBn4cEsYE
 B1zIekly+XuVhTiPwpxaM/+x3+KDumA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798640206; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=fxXRfi7S0wrPRZJWmi7ETAFmwCt67mVuAtQSPryFqks=;
 b=B7HeuLsYJCDANLhvHg3DXsD5vYJ1AvhVgCZeneGxdruf92smkljzcQpe0gr989Otm5n38
 boa1WrO8Q5DjTUS2NzXV2SOAzUpczkSn3fW/VtCnTjMqGM+Sdab1yVOCozJFoxYnkWGyl5u
 8BCD2t8/xO7HkvHrBcsdnPMXelO2tGQ=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fxXRfi7S0wrPRZJWmi7ETAFmwCt67mVuAtQSPryFqks=;
 b=t+yOq9JZGU+vSLz0HYD7suY0fESH3qAT6QLGZKyhvND492c4uK4SPD5C/67pTvTKY3O3iolhaSptLtLLt/DRz1jDqIE8g3CR6fpMZRUsqugQ5fBjdlxYyQl9qs/Qck6KUI3sRVwrE2SQotie+43EP2FgO2oACn7yfe0CsHqeOo50CH54Iv80PElLdhdRnR6YLSNjx4yqnl2lDPVRlX7rzyQqGhVxqSqD5G6H10JjXSOq52Wu4Tzl+WbTQFDJbw6Z8B+snZ2k2W4flC5CdNTBlSiW50WzzuIg5bCaEhUq3w4LDlRSj8F9P5kMX8h2DA9JFTqst1+px857KKkln9ZZew==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by AM7PR04MB6791.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 14:16:33 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 14:16:33 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 30 Dec 2026 15:16:25 +0100
Subject: [PATCH net v3 01/11] net: dpaa2-mac: fix serdes phy leak on
 connect failure and disconnect
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-dpaa2-crashes-v3-1-fca80faac3cb@solid-run.com>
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
	MMZPR04MB400504:EE_|AM7PR04MB6791:EE_|MI3PEPF00008498:EE_|GVXPR04MB10203:EE_
client-request-id: 7224b99d-a6f4-4afe-becc-25cd59a0e57a
request-id: 6f284759-50c5-4f76-2108-08df667f819c
X-MS-Office365-Filtering-Correlation-Id: 131255ed-9508-45d2-64d4-08df667f89b4
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|10070799003|376014|7416014|52116014|261223233116899003|366016|23010399003|1800799024|56012099006|261009223027099003|3023799007|921020|18002099003|22082099003|261022105027099003|261028144727099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 lmbHz04QsAE+rOjX5GjbhgWTt4FF7xJdLSsSsxUTUpQBxa4GtPyarZtr5KgUZRAt25hiU/6eh6AVlmwCu05H5AF7LDdFkgrfKZET3GWyR6tpBH7gIdIVQuiB72SNBrN+6DD6Sr3h0rZgExDclqKhVo6hQX3s/BnFoIiOVrkdNjK+SSohZ7egkcBsPSxfa63E0M4KZ6GiEEMt0ZXTCpigh9b2LxayqnFqGKJRJa5AQbPX1KqFDLy2eYYrdCH/Pcrsoe25zxZqtYaKBkjx2FdYAx+Ai0Qlzb2RFowE180OFxmz+GHOIilR3RKbQkTjVUmnETn+CPD5pB3n9FPV2fwIztDiW1w1pwaexD5crnRhLKFpsAg2AhHhuJxgjbIPe7fXh9tPrZycbENvS0eZF8Yj89YQSSFvv4NEPJrcW4A/RrjxsLREBL+FM9KVBQb1J34Q3Mn7nq5VGLIDwDmqERP7CkriJ01PaTVKgmKFjdXkhe/VT9tp5ajsKocRnX5HVvteQ3Y+1vtpb5wJNBnG4/cChwQq36T2RTyHTCU64calMk/1FGCkX2yISm/rIlbLYchMsQuLuCCRBd2GkUurffetund0g926YDgmSHe8qTgBB+QmHKUeF2g5or9I8lHMsriis5+89zOtdjagrEK66WWuYXZqpe4Sk62GISUSUNPc25PrNM/wO+3qwz40qQE45TJwnF7Yp3ActHgnj4C0zxfgSg==
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(7416014)(52116014)(261223233116899003)(366016)(23010399003)(1800799024)(56012099006)(261009223027099003)(3023799007)(921020)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 F5VLIoj3BnGn1U+/rFLfJDZYT427y2zvnWTC6TOqh7VP1GOw5X1mrBj20v7w4SXtFMDaJRSnyd+8jx7zo8Ar9caJO0sSJNopzsztby8YqfLfI8PvyGU8VJdjnENOkwzVymQ2uPX6bM7G7l8S/DVpdgwdIcMekndnYLkIQeXRxxFi/8Rth6DQFxRfmzGj73j7orhnAwNPAz8f6INhP5vFTh2d5KArGInmwPha1TNSieKtdk6QP++icZqjpGySmwup4lHusKzDDcfuEk17J96DhDiqVPiGoEkLE5/XQ+uo3utkXY+93XSR0NH0pRaf1gpm99N9otYDNjArZ8lrVtcDyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB6791
X-CLOUD-SEC-AV-UUID: a2fdb743d5c641d798928335a18e2b0b:solidrun,office365_emails,sent,inline:68ce1f119901bf6805c4595a8e2a14cb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L2rLzqiowtDTD1JBTIkkpOivKy7FDMcy++vxBCl5N6YZ/XzMqlDH8Dv/PqZGr6HLmxWGGyvmJkdCbs2W5aqJZt7VtsST+YYu6kViOddam51RfQ5OIAtlVsyntXCE6frIpU+fy7QHy3XTjRt+etpDJbUU/V2V6JTqcb2de4NmZ0LRJlcwL5gsqrKELoFlPXVYcBfjDa/4lPXiGyR9jgPgCQyivtmjxM3vqAr0Ln6c8v0p+StfX1a0PI/QIT//R6EqYETk/SGMNCZjSzK6SDebje5D63nKBFC2Rj8malOEx7wDd1AA5EvV6EEOIPKjn7DkzqLxTK7J+86/ryDcP17xnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fxXRfi7S0wrPRZJWmi7ETAFmwCt67mVuAtQSPryFqks=;
 b=RWjL7C/dQarE5NIoUJgM5TF8BOVJgFWWK07Oe8CHcuRFRSX5vDW1DiTwdQknrMxSszBiMQdEerT4i56Hkfeg+PAkfalgFuLTkQ9/f2ej+ZhBEZM/P/WF1Dh5y6yjtHICh3g8+TdSee3FUJizRaAFjUhHAtmlQXEIX9Alu7xdKdNI0xa1JigUdxSoSR1BgwD3d9jvHtcQYgOevx/2MQC0oHXG02n3o0dwRccMgF86Bjhw8evc8qIYqlC934TL7WWLopExliGdiM/t0xcsAXiPC8HI3pXZVB2htIN2VJUIGLrhI+G9Uvlax4MzDKbMcx+u7bV1YW9WGB4eUtg8h8qr+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008498.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	6f284759-50c5-4f76-2108-08df667f819c
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|35042699022|7416014|376014|14060799003|82310400026|261223233116899003|18002099003|22082099003|921020|10067099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	PgzncnfP5w+aqYcuZFT+fEEV2tWxdyjOBk44RiJgjeR8zFDmq1jJnrvKhG93wLgR6eiHwYCW3qFeqblq3zRGa6R45joUT738mBro178vkSnrozgDBes35dq4QnVNjNpQC3TR7I1naCsg5iOQ9lx1KSZwjtFrFR8KfbL4TXQbjGjdH5T65mphkVqqrasGIzkmWtL7LgikLsa6epjJTlUX1DFFJuxKAuuWfvqv2Pd2Af33jdpY7DmJh37UVsmPbm8m7rGOGw36i57HLqkRqJU/k2zJcTikn0z/r85ory6i6HY8xQ13fwQSDicXLPrIx2wHopEJwoymG1GHtbEorcjnu4sdLlh6muzJWbKgDTMvuTf9n5JyV96N05aJIL5DTNnm8PlZuP6eNTtmHzW8DPgtmTJHy5onle63iUhUw6drkwqadDZ5CC8txZ/NLYAkQUkQrPcRikeAyRVUz6H5BOmIkGoOv/Y5uJN852YqT8PhHHt9m8s+biHyW68vPaGq/tWg0AkMv3OfJYH79OgR05N7Bg9Wek6P+UPvriJzloq5pT1ewGDbXDge0M2oyNJ7WpRbwTkiD+Zgj5WpTZmrfJZoNKUOsJ+PDhhWxP9WvQC3ddGBSwNaKGzx25CZJcNMypV8u3TxIVCYY06Q2pWo8pEnn1YJLuvitfvAL3ENyFU9KBboiYY3dCukV7ZbEBqpZYq76k94o9R38bguBD52adYwzGPQbKU84lLjWeEy1HsPehVQLQ6s1yb1Z2IMCc9ISuiU
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(35042699022)(7416014)(376014)(14060799003)(82310400026)(261223233116899003)(18002099003)(22082099003)(921020)(10067099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	DkxoaraAPdwialvUNfDz+rV2WiUrwY0baUqJiHMcwaeJaXhFhbeH/HswUB7Stu2GpUgE5vPNjFxjn5g9PxvajXw8fGMzGR893yeuKng+pnkTz1wQ2hlP0GjZiuIPOF6ybkNdXEb6Ide6MZz2zi7PRmRQ3HL4LbSXW72gk9k+CzEd4xmjui4uIjtvrsvI2D8VYPhM3e7f0rPvb86esaqG8uvo/cv9mtS68KfsCyiLUeOzHzj2UXcU7oltpJMJpJQkeL1SmzmdL9I6LApcSShRehP3ijE2hQs9l4sS82SlIAHf2u1GWqOhvo79lfAb95dvgsgNt6pfWoidGsOH3HUAbOcz06VbwyMPtjVJ+yxFv2ma6hOlUq1e86KGCIwCKPmMEnB26LAp3Mmhn+UzEfkBN3BJjSUOb4nj1E2/KczRZvUp6uH5lo5Yhc7wR6fDgoxn
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 14:16:46.5542
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 131255ed-9508-45d2-64d4-08df667f89b4
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008498.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10203

dpaa2_mac_connect() gets and initializes the SerDes phy. It does not
release the phy when a later step fails. dpaa2_mac_disconnect() puts
the phy without calling phy_exit().

Exit and put the phy when dpaa2_mac_connect() fails after having
acquired it, and exit the phy in dpaa2_mac_disconnect().

Also check the return value of phy_init() and fail the connect on error,
instead of ignoring it.

Fixes: f978fe85b8d1 ("dpaa2-mac: configure the SerDes phy on a protocol change")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c
index 1f80a527264a4..c04f1fe53b2b9 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-mac.c
@@ -587,8 +587,12 @@ int dpaa2_mac_connect(struct dpaa2_mac *mac)
 			serdes_phy = NULL;
 		else if (IS_ERR(serdes_phy))
 			return PTR_ERR(serdes_phy);
-		else
-			phy_init(serdes_phy);
+
+		err = phy_init(serdes_phy);
+		if (err) {
+			of_phy_put(serdes_phy);
+			return err;
+		}
 	}
 	mac->serdes_phy = serdes_phy;
 
@@ -601,7 +605,8 @@ int dpaa2_mac_connect(struct dpaa2_mac *mac)
 	     mac->if_mode == PHY_INTERFACE_MODE_RGMII_RXID ||
 	     mac->if_mode == PHY_INTERFACE_MODE_RGMII_TXID)) {
 		netdev_err(net_dev, "RGMII delay not supported\n");
-		return -EINVAL;
+		err = -EINVAL;
+		goto err_exit_serdes_phy;
 	}
 
 	if ((mac->attr.link_type == DPMAC_LINK_TYPE_PHY &&
@@ -609,7 +614,7 @@ int dpaa2_mac_connect(struct dpaa2_mac *mac)
 	    mac->attr.link_type == DPMAC_LINK_TYPE_BACKPLANE) {
 		err = dpaa2_pcs_create(mac, dpmac_node, mac->attr.id);
 		if (err)
-			return err;
+			goto err_exit_serdes_phy;
 	}
 
 	memset(&mac->phylink_config, 0, sizeof(mac->phylink_config));
@@ -645,6 +650,10 @@ int dpaa2_mac_connect(struct dpaa2_mac *mac)
 	phylink_destroy(mac->phylink);
 err_pcs_destroy:
 	dpaa2_pcs_destroy(mac);
+err_exit_serdes_phy:
+	phy_exit(mac->serdes_phy);
+	of_phy_put(mac->serdes_phy);
+	mac->serdes_phy = NULL;
 
 	return err;
 }
@@ -658,6 +667,7 @@ void dpaa2_mac_disconnect(struct dpaa2_mac *mac)
 
 	phylink_destroy(mac->phylink);
 	dpaa2_pcs_destroy(mac);
+	phy_exit(mac->serdes_phy);
 	of_phy_put(mac->serdes_phy);
 	mac->serdes_phy = NULL;
 }

-- 
2.53.1

