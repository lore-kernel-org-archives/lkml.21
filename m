Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.127
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798640218;
	b=ay3hhnxKgkxMmM7thjQ0UMX9wIy6UuDSvdZCeYYJRH9mpZlBfNAtY0l+qRcuUiI+S38f
	 +3+N03fGVI96VQJFZMttmEPXEj9H+R7rsubFs6/9/kMXaetYnaVsAjAQWTV4vebbBCVlw
	 rgo2bPdWFHVo/snEjUpWHhW0S2OJQJzlYfbeJSfPGgtF5kEJwjWHNC2/vnmGLVnJ4FNkj
	 yJlCBmIkWR/puGbEtBnmriLARd5V0AzLvQUGuyPmyTyvKRuM8Hp6s1ge29RbxmZACLYTq
	 hiBwS3tuDPG/bwZTaLs3lPRWrobvQvTIEkSAKKo4aCYQvuqWuOVUwj9hgldHFctSXlQ==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640218;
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
	bh=7ug34XQjRys1teTWY03nP8dNQ6MoRabsT8zdnPOuLao=;
	b=AoF2SdZDBgF7yustIUO/1pC8cKX9as9jk1NQ6xzGTLOtLnTwT+h5upH7zHp6K4c7Yjen
	 EedeDr0THKvn7HuLNO4iX9uRw4YChWMD/isX5Gk0Ik6Oq/biy4xvtlxocBKe3w2p+bHei
	 uYHPaQR5RY6Dy4aaxm4mLlSRuGMzeqWBfAWalKjFuXaZiLbvBrmOK5XQEUT+sk8YMKAUL
	 EBExtgNv1yqlOo0QGU6sQCdglNUmFiLx/z+c6U1nUcno2f9obPMTmgnV5xYmyG3Lob9j2
	 eIBWNVeK+hGBjilxjRFjrXfG3gRvXQIjqaK+mjbnr3zw6X3Dcrb49ZUe5Z27Yg3U7qA==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=OjqB9L8+;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=OjqB9L8+;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.127
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021127.outbound.protection.outlook.com [52.101.65.127])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDB660A2611;
	Wed, 30 Dec 2026 14:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DDB660A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=OjqB9L8+;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=OjqB9L8+
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=VdxlQlaJJ/R1hztt9oyelE4buQYlSCHqNyY2V9ooVaoLfoIHv5k4Q+A+TsIsc1sLK5ujBl+InbefHV4akWxPeSMewNysiC2XVFBrhDbBC2LUl6VZsp0RQIyGOiDLsLkwARppda3pKSH65z747rnj1a3DYsr3okCJk5TowYt/kbbs2uDHZacIYZsxqLs1GVvnIejvrvzw1/sMew/QkYzyGV9uyJaFlQ4/Oo7xjyib0pVrH+TExTi9lcwrqKQ97+erxJoAuIIXB4Vz3KKL0l7BpiVbMqdf6X4rmEeHCpBI3k/jcWPcQUJLka5xAlD+50oDgs6wkyD53t6gsTUr0AMM9Q==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7ug34XQjRys1teTWY03nP8dNQ6MoRabsT8zdnPOuLao=;
 b=o+UVBUevfuk85OFiHx+ayKSnP0T7kMtnL/nQZ8GuXychMeHoyZNXXJXKvqwhrrK0T0x9m9/EmXmsT0SiTwrTOXlpGK+KT2wo62CEhqHpXOx9B0GuGedvOY1IM+BKa1NEv5Zoot3bKNYCBHh9RIcVDFDkSexQPWNCqAHwYH91xvKk2FjaiywUTcjDl2WZB4dnHpY4J9IlzL+C7OitBUNIHBlzb17kJvfI+FDRRgWYsCEJmnfTD/FuNHFX1rFWPBbIFeXJY0GAUwquuuJ6h756r2PZUp1wLa2SK3RQhbUApAFErO7bM79XXZMNeywsytIjW8+dgnTgVhjZPD9AitJ4Sg==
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
 bh=7ug34XQjRys1teTWY03nP8dNQ6MoRabsT8zdnPOuLao=;
 b=OjqB9L8+P9Dldvm6d4h4HFE983kPgVPjtaswDNV1r4QXl+3Hd9LspEV8hzWWjOEkIpnPgYuA5dPBFpt2tG0jlflc4YiVgBqjROxlkYyu7dS2uzHpqVrDJT0cCdPvD+PJ0xD4se35FHaqSKcFZ7+R6w0crfNsgYzDVN9LHl8rJgsTH7OqekqkiYbSiyZ2XX+XT/FJQvMhPbtcvbjYFqpohswlET7D0DJk4MRILJe06wqCIc2jIH51JpeP9EnUP19Zq4x+EeZarevKNWWb2WQk+xrFV+o4IgNm3kkhiEe0BiIxPdzRQutQyNW4AeCrwi1CUwquRdzoVH/mtdHExP9CjA==
Received: from PR3P251CA0006.EURP251.PROD.OUTLOOK.COM (2603:10a6:102:b5::24)
 by AS8PR04MB8277.eurprd04.prod.outlook.com (2603:10a6:20b:3fc::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 14:16:52 +0000
Received: from MI3PEPF00008555.eurprd05.prod.outlook.com
 (2603:10a6:102:b5:cafe::10) by PR3P251CA0006.outlook.office365.com
 (2603:10a6:102:b5::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 14:16:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MI3PEPF00008555.mail.protection.outlook.com (10.167.240.9) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8
 via Frontend Transport; Wed, 30 Dec 2026 14:16:50 +0000
Received: from emails-982996-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-228.eu-west-1.compute.internal [10.20.5.228])
	by mta-outgoing-dlp-662-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id D7CBC804D9;
	Wed, 30 Dec 2026 14:16:49 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798640209;
 b=OvYAdSr/fc47Olvp2MbhIppJ2R3VrMf5RCBmausTIlXF1BsYZnROzqmZRtqLtG5DGACsv
 V6dX0pNlb8i1fANi+9jbdyhU1q4d/sA9mmzeHvFl0jhByiOHrfXeDEd3kcSAJnTpPPtLROY
 XuFRM1IiRF+wEy1Yml+lL3NesPzwbM8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798640209; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=7ug34XQjRys1teTWY03nP8dNQ6MoRabsT8zdnPOuLao=;
 b=AWdQ1jaGpiIUxdpH74s4/1P2pTSpleHW8g9BooSAlRqS5y818rHfKzlrpcNbQmhDHF42s
 ZBbEor7cT0hRHLuBn+DPfe1qNoLVU4clAlBRALf/ukhj5c1Bo6oErKrBoqbq2kvjr7PBTxw
 /p3NBxkB/yKZb5gWW/4xrXULxiMG3Xw=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7ug34XQjRys1teTWY03nP8dNQ6MoRabsT8zdnPOuLao=;
 b=OjqB9L8+P9Dldvm6d4h4HFE983kPgVPjtaswDNV1r4QXl+3Hd9LspEV8hzWWjOEkIpnPgYuA5dPBFpt2tG0jlflc4YiVgBqjROxlkYyu7dS2uzHpqVrDJT0cCdPvD+PJ0xD4se35FHaqSKcFZ7+R6w0crfNsgYzDVN9LHl8rJgsTH7OqekqkiYbSiyZ2XX+XT/FJQvMhPbtcvbjYFqpohswlET7D0DJk4MRILJe06wqCIc2jIH51JpeP9EnUP19Zq4x+EeZarevKNWWb2WQk+xrFV+o4IgNm3kkhiEe0BiIxPdzRQutQyNW4AeCrwi1CUwquRdzoVH/mtdHExP9CjA==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by PAXPR04MB8205.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 14:16:36 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 14:16:36 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 30 Dec 2026 15:16:31 +0100
Subject: [PATCH net v3 07/11] dpaa2-eth: Connect to the current endpoint on
 an endpoint change
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-dpaa2-crashes-v3-7-fca80faac3cb@solid-run.com>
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
	MMZPR04MB400504:EE_|PAXPR04MB8205:EE_|MI3PEPF00008555:EE_|AS8PR04MB8277:EE_
client-request-id: 5b522cd4-6b18-43cb-8fae-f0f594ef162f
request-id: 90e7d741-1e27-4493-7a76-08df667f833c
X-MS-Office365-Filtering-Correlation-Id: c19e3aa9-ab71-440b-6d94-08df667f8bde
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|261223233116899003|10070799003|376014|7416014|52116014|23010399003|366016|1800799024|5023799004|56012099006|921020|18002099003|22082099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 i0KoD9o10aJf8R6Ahs64J4eIXZjVobB47x9PofXq678BwwtebQz2ppGlDyxCo5Hejsr18xbnPPzUqVhWUmO2PxEqGL7vrkc1XyxYnQAMsZaYDgSTfdWLR+xrVHTXGeVVwvnJTbDuXlM36PXYKx80ZBqUpfK19DqjSnNLZCz5bRiaBM5ZO2uaI6Ob9wTOm6VzF3H4Ih+AdJxwEdfqmSPggNuB+ciTeCD547cH1vFrprFHE5ga1UhSuJpVACBlfxj7xrAWelh+rW8SqpTBlIQkaBHWvIO9vcKg82po7fupg05wEyKA3tczKIfQRYsKTwKkp2H4dVw2fZT6rlDwa3Nd8kj2v8cX0NnVlrOvMvndr7CMboFzQXwIXnbinyGWH5PQiIJAVSRZQq5DTv+FRfHeUGExvpW+qQEmfxXFBo+iNw7BqN6AtiZ7a+uUTEbUuSTNhm4/tthDlrBnYsqIUcW+J0ETu+uxSeDWK5QKyFpMv2ouWBimBJ+oS61O2K9k60VMVCrnYm3BpvxIDWDPVm+lAAXdW6MqwMzaApE3lCgATJFC2wjvNRbCGIvJeE7aflA3489BbKctBD7RTsmVUd1hPT3pnq4YmO7P16Yf+dQRYstbWIYltw3QrPZUKbDHX12znCERgw25KBLEDGrHGZAVmg0w2T5zQ9Kp9Zc1RrL8Ce9WGxIgWqjChGGp79NY0FGtcEg1ks+hE3AiUtCQMJmuog==
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(10070799003)(376014)(7416014)(52116014)(23010399003)(366016)(1800799024)(5023799004)(56012099006)(921020)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 k/OY9kdUF2eI3hh2pzVvv1ZiG+SB9trFyN+x2n9qL8O6KBW+cEpFu5lohAh1bt6leXrkttQd/e8g8Zq6GoWzHaPnRxOUt4jp8izmC8vscdkzWfzwnUFmR5XfqbyQFAav+/hSydSG6AOtlehaYmvY6UCUzifemG87h+Eo1SEWPEJX1YCiE7/nMS46q1r025cWZSknkqkAu4DtNG4exipPmw03xvVGQaSYdwRDywgH1SW4/dUWzBBoeoUxq9ePIDk5NFd9UggziQxPHgg1w+fYG9GZpmY/ulEhKg8nsMbfbcKKDL6asQH4VPFu9xuWeuIpOre63hie8kDXy5NiUmJhMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8205
X-CLOUD-SEC-AV-UUID: ea3d0acbdc204b1b8f4b5dff0c2e1031:solidrun,office365_emails,sent,inline:68ce1f119901bf6805c4595a8e2a14cb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xBOE0ZCDa8ldqLSzjof7LRV2vdHWXsWtfbbqm++zF3H+10xB2jjpHdYqIS5mhoDDvB6pONH2fORHjAMF1R4mrDOeSVmMJNyw58hBr1AwWzXN4x9hEJfdO89XYCW9BA/XR/ispUUsvb+tCMmNhgKiTXJmdQVbEa8Kpv2kDVdjD2Ia1gt37rwXFnMJdQwz+w0lhss6iddaciQAwNFZ53v25OgjIPaNb1cW/my3qQ6S1G+IjA4DBVREqeRHTRvsK6vT7d5sZMSh1+zeMiTGGrRWotserjTccN+2ylKuo76xGD3GUsYt4rvPj7QJToFbfnDQaIFKmBMbYeb506EORNB7Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7ug34XQjRys1teTWY03nP8dNQ6MoRabsT8zdnPOuLao=;
 b=MSanuZ7iD/oh8PtJ9lbI/EQ5ukf0BrIXrTmDYFHQlmRJMDobxX66BEn00dlO5pW5r9LvEV/L6+cbn6gnJSxG2MC3y606LSFiX2Z2iqJ16txc+qRazoOl6zh1GXAKFNKD5B/633yFutsVeO+YetEO31p1B+2dCVU60L3UrIybuGXQUzYon+cA7ndtfDoi/cAQa6LCphpWQsxAPtOO4lwW71tbPMX0A9fQWvQ0VlzLCOAXnm1yfrY8VNCc/t0DdSiXg51202XFjwgN9Io7IjIWmjk8GN/osf/ocAKMvaPElSfYsAKv/vjO8QWCX4OjUTWjUEY+LWghDpvdCjPs3NBVBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008555.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	90e7d741-1e27-4493-7a76-08df667f833c
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|35042699022|261223233116899003|7416014|376014|36860700016|23010399003|14060799003|1800799024|5023799004|56012099006|921020|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	c4IQOr1DQHa6GKh1/ZXouh557sbbbXzzzcCfnkRUfnBcXZ3Pu0gkfBj+A7w//IH9msbHoZlK6/uKZoWOG5OpZBtpqrwM9P0H0vMS48C9Q1wqJp5/HKHhsxyjmUw93X2s9Wiv/7h/O81iPUXV8taFTG5MeLzhNRYls1s2D0Nhq1J+58Cl8FDqvdeTx6rfaktIK506Ox/HAWiY0drhU3ji6Ay4zR/UvqMnqQHA7h9E2ttE//ZWieiOTxFbQssLDbSjIxoZoHGfYtSmUpI2mZr+YS+RTL5S6uBg6b/sROPp+C1o6xNHPghHK/cAIjilwEGSw21kyGs4VmJe5iud+vjdU6p/Ybz9VHympgaYEnf4y2MD1iPO7aJxOWhMoZ8A6KfmeI/xLgRmMLP5t3lPh5r7p4V7UyzHVkRcEVMtnU/mMlt+/MstlcWiQFZIKzK7NfxwnQ6r7GuA/izMMQtQWo1nAcDgA6l8u1VCEBwAdTmTQI7sRKjjh5xstBFTrRFdOs9RTN/JqexXwJuwsRng2dN8oMn0/T0LkTsasl2awjQaFLcTrLPWZl9Acvv+fKaqBOmGhaIJSuSO3mg2IUlRcTyi2dLru3E5gEMYQxfYNzTLhonqp3C8OfRAaBSSIqfp1kDT8+Ni1S53HVwO56ad9m8ZtOykvNcCcwUYogcfnhV/IP41+0dO+7RkxqeJHgjlfIB8ETI1hy25u2KqEELdzRzOe0h8EN7kHSnsLBlw8IMrZ/yu5NPC5HSNIM58YEey+t17
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(82310400026)(35042699022)(261223233116899003)(7416014)(376014)(36860700016)(23010399003)(14060799003)(1800799024)(5023799004)(56012099006)(921020)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tLYtBdd/eI1KHYwZTN3DA7AZKZ8pB9mjLmmOa7pBDfmdt/qEif1r+t4Sw7qDKxVW96XkjGtHBCA2v2Sp/aiM2vVpaea2ICFd3L1IjrGlPBYLLDTHCCOLc2VO8bK+kJl1EyhvU9f7IZ0mX96ywJznwAGzUJrd5BV7FCIRCQN/+yLaUZmp4FdHH1ZBGettphz63AC0En0Joji9v28E+lgNvJ0JIhTkA7HF8Gh4g3zRiMDtxH43FvwoQbu+nP2fEuDJvSdXtgPuPJZYst8Z6igLI9W38vHwH3sDoPUCbU2nazfuXeOXO7E8DypZKpkudmuYqhZpn2sMBh0NSxvQsUqe2bGWmHKCrcMPHRKtmlQz2U5dD/ojcnkv7cc5YQ4HOTRwV7KcGDEAGlH5LGkZfoQRZysK/BT6iTabZvmt8wTeEyrmTdQEnteU7lTr7XGm+kxy
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 14:16:50.2105
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c19e3aa9-ab71-440b-6d94-08df667f8bde
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008555.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8277

The "endpoint changed" IRQ handler toggles between connecting and
disconnecting the MAC: with a MAC it disconnects, without one it
connects. This assumes that the handler runs once per change and sees
the endpoint as it was after that change.

When two changes follow each other closely, such as disconnecting a
DPNI peer and connecting a DPMAC, both can be done before the handler
runs for the first one. dpaa2_eth_connect_mac() then already finds the
DPMAC and connects to it. The handler for the second change finds a MAC
and disconnects it: the DPNI is left without a MAC while firmware has it
connected to the DPMAC.

Disconnect the MAC if there is one, then connect to the current
endpoint. dpaa2_eth_connect_mac() does nothing when the endpoint is not
a DPMAC.

Fixes: 719479230893 ("dpaa2-eth: add MAC/PHY support through phylink")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index e2ecf3d227749..73047df4395c6 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -4766,7 +4766,6 @@ static irqreturn_t dpni_irq0_handler_thread(int irq_num, void *arg)
 	struct fsl_mc_device *dpni_dev = to_fsl_mc_device(dev);
 	struct net_device *net_dev = dev_get_drvdata(dev);
 	struct dpaa2_eth_priv *priv = netdev_priv(net_dev);
-	bool had_mac;
 	int err;
 
 	err = dpni_get_irq_status(dpni_dev->mc_io, 0, dpni_dev->mc_handle,
@@ -4786,14 +4785,14 @@ static irqreturn_t dpni_irq0_handler_thread(int irq_num, void *arg)
 		/* We can avoid locking because the "endpoint changed" IRQ
 		 * handler is the only one who changes priv->mac at runtime,
 		 * so we are not racing with anyone.
+		 *
+		 * Disconnect previous MAC, then connect to current endpoint.
 		 */
-		had_mac = !!priv->mac;
-		if (had_mac) {
+		if (priv->mac) {
 			dpaa2_eth_disconnect_mac(priv);
 			dpaa2_eth_link_state_update(priv);
-		} else {
-			dpaa2_eth_connect_mac(priv);
 		}
+		dpaa2_eth_connect_mac(priv);
 
 		dpaa2_eth_dl_port_check(priv);
 	}

-- 
2.53.1

