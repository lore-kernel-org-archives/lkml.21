Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.159.89
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798640217;
	b=gkj5f7seOb63UQiyXUadXU/VyDv9IO9BxeAPOXvhDebcp0l/d8BBJkcLopkhsz26plx3
	 jvLjSW+cH1weGVhmLo/SEIFFStVnv07+ZavI82hUb5nlky1It/ozk/Qn99LV3ngc1HGOv
	 9gSpiroIkQ9YnAmqU+343UA6O3Meussmarm9VEiefArg1vvwG6BkzaDCz9WfPZp5/NQPK
	 ytov+p+GZBniY8/Vk0KttxzCKjPOLCYcBKDzFwNjP2ThGPG9Jv+xbng6RW99Sp09vefAA
	 zkEgDWDdWxbsrfBe+xmhLIncdE0vCDOMq0DiDkNR4TPTiXWMNc7+VBYsRreY/KDox9Q==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640217;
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
	bh=0Ao/qXbLlEl9yayZ/b7wsM3kfe3hkYR2emG7YRgGtU8=;
	b=cnLWaxuFAy7Zg0kpcV0YDlTnvy8WqElWkURobn628cxIfWJVMgbWgrwuKUx0cZvjVS4E
	 SxkLf90Zqf31GhovXiZ67y/kqNS69qb/yEDr4GSOaQG2I6FkJGf1aUsk7xoszNiPFatX/
	 LSh+EtyNoh9DK1vYNH3O5j5auzqkSJqRaH9y//pDU9+hMDn9qhs8hPeHMht1VZ3as/jKS
	 GZdus43ZcUNRVZM2z0MPIhQxTi3H3QKNVxmzgHj/gMcYw5Wet5jjDPVClSf8yYimVDOZ1
	 yxte+rBtL61eJFV862zMFnJ/ONmXs3YxWFhZlZr3+KJi0QasavapDc2p5fEt3oWcCRw==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=Z4PtJ1lq;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=Z4PtJ1lq;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.159.89
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023089.outbound.protection.outlook.com [40.107.159.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E9D606A691;
	Wed, 30 Dec 2026 14:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E9D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=Z4PtJ1lq;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=Z4PtJ1lq
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=lPtQcMsxgbdKNOmvRmEmt0i6WuGTNq9mPXodXozrDxNVG93xW4VsFxePFRNGUtAEXS3UqY71rOR+alvWtw0qx77fytRc4kHrAO+6TRjLFAev5YHSqhvTWYO02PAgJTHXh37A2pRcV7r1n3fb9CneBtWjrx8XXJYF+JOj0Rs35IgkUOi11NaZd+MqQIihgxYZ0+MdOUwM4pz7cdK2eqjdq6v7ba5XN6NA1upm21ziZc+VbyxDgTJzKFMayA+5hxLlaUaBVXmDIsye0QiGwHxH9D5wB26kLGuIGGeTMvQQMtPdKiaioJ5D6fj66i1zhvLEtmn87+f7+VrshLr6UlmEwg==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0Ao/qXbLlEl9yayZ/b7wsM3kfe3hkYR2emG7YRgGtU8=;
 b=c2GedPZ9j8Oe1iw49T7kJz317esQ5VhVKQuQGY4ONm8GaKpO6DJK/3zlzhEqGE0olwnALW/HRsRjT0NMgZOvVNFy3GTyBRJ2da9CJMAmzRDPUAuSU4qyhL5Ddys9SaGYIGsBgpaMYNRM1JcH+LATuqJLrbvyPzPDTjz4nVvbGnddLFPy1seNgxK2S8WhvcozcGHECRMgNIaufAq1LbItfDQlfRq/W3xpP+3yb2lTy8wN+1G4ZWGsu1f5dspwOWolK6WYL/8k0WYKUIWnOOm7T8feF5CSBDCUUAMcgpOoFydkc448QhrvpFmN411K0aMqr63h5jdatT+SrUxR2R7vFw==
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
 bh=0Ao/qXbLlEl9yayZ/b7wsM3kfe3hkYR2emG7YRgGtU8=;
 b=Z4PtJ1lqLN88vNNGs7+uS31Uwy9nINjXYf5GUtZHA/grtNCY/lbVscHAODoL5OZHN87gqJeEiVOL9IDgddKn56Y7juJMdJ0gj5Bhuo+XWawXCuAAH2YdxeZoy2SVq29eKap8O57EegBtxXthBB0cBTiuXn8Azlw1/nHyA8qF8LA6Ll3PJqmPnAG7JQCujImNaO+zk3XeyklE8ORUx92Obif8vuP0mihI9DXXv5MwOlj0N2S3laPwAdzTo67hVIH0bp5mBoSuQOh2A+nZOx5LjGW7HF4DwpnWnYT/j9bdKahsDeR6eGJK9wftzMXGNsipbDjk3UGbllkrpWg1APngQQ==
Received: from AM4PR03CA0020.eurprd03.prod.outlook.com (2603:10a6:205:2::43)
 by PA4PR04MB7870.eurprd04.prod.outlook.com (2603:10a6:102:b8::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 14:16:51 +0000
Received: from DB3PEPF0000885E.eurprd02.prod.outlook.com
 (2603:10a6:205:2:cafe::9a) by AM4PR03CA0020.outlook.office365.com
 (2603:10a6:205:2::43) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 14:16:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 DB3PEPF0000885E.mail.protection.outlook.com (10.167.242.9) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8
 via Frontend Transport; Wed, 30 Dec 2026 14:16:50 +0000
Received: from emails-4395065-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-228.eu-west-1.compute.internal [10.20.5.228])
	by mta-outgoing-dlp-594-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 7A2DD804E8;
	Wed, 30 Dec 2026 14:16:50 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798640210;
 b=k3axq8t4DJLBjVS/rgxo1n5pBApblUpAe4C0gVyRWvQJ+4r8UxtFwEWDFyaEGtHaxhyh2
 f+y5C4Jeg8iRoMtKrOLcvLA/ixp8A6xWjxxIdPD8i4mhbbD4rDQPg2WJz9bEYqD6KeA3t4q
 1mjv9BAkFbf+olZhhic+/+91/VhF618=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798640210; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=0Ao/qXbLlEl9yayZ/b7wsM3kfe3hkYR2emG7YRgGtU8=;
 b=Yt+hh7LpWtUIgfTOijtcyf2/iBAbRsnWuhnlh7UguN9HfKIuTa+xDFyXJW+ozX/tCshWk
 wR7NEbrohRPalIWv4WgiYhgHrROYuTxGTWs0mTnIk1cV4d2nalZrg2H6kKFZQkAWZQQwrr5
 fpCDN0HxmuE9EVDgOZ1m1a5PvwFPuCk=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0Ao/qXbLlEl9yayZ/b7wsM3kfe3hkYR2emG7YRgGtU8=;
 b=Z4PtJ1lqLN88vNNGs7+uS31Uwy9nINjXYf5GUtZHA/grtNCY/lbVscHAODoL5OZHN87gqJeEiVOL9IDgddKn56Y7juJMdJ0gj5Bhuo+XWawXCuAAH2YdxeZoy2SVq29eKap8O57EegBtxXthBB0cBTiuXn8Azlw1/nHyA8qF8LA6Ll3PJqmPnAG7JQCujImNaO+zk3XeyklE8ORUx92Obif8vuP0mihI9DXXv5MwOlj0N2S3laPwAdzTo67hVIH0bp5mBoSuQOh2A+nZOx5LjGW7HF4DwpnWnYT/j9bdKahsDeR6eGJK9wftzMXGNsipbDjk3UGbllkrpWg1APngQQ==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by GV2PR04MB12631.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 14:16:35 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 14:16:35 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 30 Dec 2026 15:16:30 +0100
Subject: [PATCH net v3 06/11] dpaa2-switch: Clear the cached link state
 when a port is stopped
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-dpaa2-crashes-v3-6-fca80faac3cb@solid-run.com>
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
 Josua Mayer <josua@solid-run.com>, Sashiko <sashiko-bot@kernel.org>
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
	MMZPR04MB400504:EE_|GV2PR04MB12631:EE_|DB3PEPF0000885E:EE_|PA4PR04MB7870:EE_
client-request-id: 016a9298-d5ee-4e69-9e4c-e2c65d064265
request-id: 2e56b56d-929b-4c61-e642-08df667f82f8
X-MS-Office365-Filtering-Correlation-Id: 0cc389da-63f5-4e23-c4bd-08df667f8c13
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|10070799003|261223233116899003|7416014|52116014|366016|23010399003|1800799024|56012099006|921020|18002099003|22082099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 S20RenE9SpXcDgB9cktmuYFDc1a3QNunhBUdUL+4uIE1+ZhpwAk+smSp2rh5nu4vyjaBNeCsuMA12xbrbxCT2hyP3RIiD9vHQ0oY+yEVPAdL1IMYvtoOtENzRU9k2rCHnb7F8OqZCImFGQQOO2W6a+9Sf3wqLd49dgsxLCbzcEHaPlklvS2Wy1z6A92GlRJ5ZYoHH9l++z3UQkjxUfboynvdwOHZtUHYWzp7C8SkRI3QCavenHSnihwY9+odrqDrSYDun3vtBTtYt0VooqTLutluYMqYt57svV0yLryoFCIQMp95dfe/VCwsY8WwiogVp5yumMBD/LpsImbXlSIzyNCskcBSoIyPzUSZ3viU3GGOs7AvOK9ShZK3J9HTcig+LaK5CL/aHefMlHYuWNkNtnywy6DxarxMbmVBe8E+6nveq8xCMCt9faxcXzadMQiQxlwuuesi2++XwA4AdQK48RywXAz/+xuq5xuBcvcG7dsF4XDgvBpUPSD03afxyz+SEsc+trHK70xkguoV3PGx6IHmdzkCniQT5SVQaqe83mPb4mU6zwlzxGB20eF6ngvirYc6yF9RowEpMYBJc/JGDemxMh2SmmNt2iGUncs7jD1ahlhUyrfst1FdHysrQfrTbK49FBEcc+EkSjBw+ZklHA==
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(261223233116899003)(7416014)(52116014)(366016)(23010399003)(1800799024)(56012099006)(921020)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 ERr9DkL1QxppiEVyYUywgcXUiTHSk7WyF9KArmZxbA4KgDPPWh7Asu3qgQKIQAXtRa1rgTLfnnBAZvkXuZv4okFewwo8p9BFA152hfXHcOS41zdHX5sJkokQzvXzp+o3KYL8zAu58liMGdgjJI+OZPBid6Ea/XQHt34Mu8P5ELqEelDy5AuznGdD15tvq8iXdWjcjhd89EfZIygx5G73TkS7JbDAQpcFiVxZ25MNt1AQYiZapk/7w5sLmYYHnwvXVXfyXBdYILwZmTcK88luZtxsZa1ULVkrixHiTWToidHwiDwPNpKDOCU5PqflOZgPD4f4bxFA06fpqMSgQZ0jvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12631
X-CLOUD-SEC-AV-UUID: 2d2108473c7d42a0a10229fcec4ccb34:solidrun,office365_emails,sent,inline:e1a4e6eec62e0dc35d96d125465ae071
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G4hPKsBsDC1JFYqybUHOlnJINxfsMG+g+Snz9+k2wLwXsD+AgjZKIdXsfZMv8lwckHT5Z88pedMUSPS5j8jHGViUqChOHrAKHRSXfPk2jNpZ1KCsjWOd3JCwn2NKwJWa3qaEbyZFqxE6n1cPPMvhuyBPrWSrNuTQjp86O3VTMG1xni9rMeV8NVa3OUOMkugA/OdLXP897zo4XTnm9+1koaT46fBz31clZBt18pHfwesA0iYJYFUeC2YwHQZ78eqfpoL5LogkH04MHFCkdxdhlhpDKC8pypcWsw1JuRxPk4R9TPhQAzYisRe9fjYoRm8RHRCQzYAfOm41MtPqL0IPLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0Ao/qXbLlEl9yayZ/b7wsM3kfe3hkYR2emG7YRgGtU8=;
 b=hel2ptL66GagEQJ7uKwHOKO2wtXhdEaWWNkgHDqzF0Xxv423lF8kF7/Z6d6Uij/8VV6QKL91h3Rt0gaAwlQQLemnnIkwtToUeHHRcW66iCq/e3QUjCUttOS0vd11funAzhIkJ8GO5Cpl+9fslFQaMLwB78xzLb8/ZT10+yIoPUgjdYG0yMrnqBZz7fmT2rufCztTg1S6VhB1YyI0+jcsrtjpmpeFoLqL0DS4zFbBhaZRllMUKh6MW+xQszI8f1nQ+jiEmQHUBcTspcDIT3wWtTQp3udYgAPpFXfVvUf2mghBtnwoLvuTr9sIuuHyuNig46LtYbt8FWZqGn2bW3CfAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB3PEPF0000885E.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	2e56b56d-929b-4c61-e642-08df667f82f8
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|14060799003|82310400026|7416014|376014|261223233116899003|35042699022|18002099003|22082099003|921020|10067099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|261102123227099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	014I2PXLACvskeeRe9PmqoX2iE5vTBY66Xeh2pKm/JpmMtoaMkljpKQiVK1z/4xksL05CQ1/HVc/dXLFi8i0gYrAaT1JqSQy3pNGQvk5GM/PW5Kl+X+7a7/2PgoeSY2RYE3BmS0E8vnm3zQ29b1kZfYj0S9x2ruGE301ee6bHjiW1Lnmuz9eQMWBNT/2QmYeuV2au/7Y9n6H+2IeeSZFj95DnKwaGQ8Lg1BupHGkDB9VycaWC4QgqbofnV5VLdWux1jUJGloP41X0FizsclnL/Pkjubb+Nm3FQO/etm2yBBUCLg+r1k2WFUi5T8xcT+j6SjN04PYKsSrxcdrGiXmuZ2U2ay7dv/KLXVJhYmCch/EbdQGVPNME0bYF+Rhj1XywllmXAzTuaO9sC42USoa3gK+59aMeOka1LrOOIrC2RLUfxpv72JIRRKpGcnEG9jEqUR1zLvp2hl4MrGr1Ff5GqurrTo9uy6kjR8/amXdyDWwkyLStKK4f8D7Vi9ylS2MRi2iG8naBZv+oyVfg7QyUw0uHE2f4RODzU90PJHg/LQDXWCWLlWRdm9KgbA/mogRrEyo7Myf9YpYYxnrpXHDUlHcpRTlm0g8cUmsw7gTbQw/NvSeHpUVGA2EOSS184+yL62090A6/9gkM4lCvIxoEb4yVbgY520gcZbLIL8DYguLJ+9zvx1opHYJpvgQLKrv
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(14060799003)(82310400026)(7416014)(376014)(261223233116899003)(35042699022)(18002099003)(22082099003)(921020)(10067099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(261102123227099003)(261028144727099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bgRXhCcxhxBHh8ZpjEoj9IKgpnm5+26BSdNfjdDuSI7UgCcup+Nojx88ovdehvlpRQiz3g5HOtTlagtULAH1DreunrgXrFh7kA7D4rIrnBPaOcpctsbbben77dkpUFYYQbiFFt5WY5iHBHmXNDqDkYN+NAfUz31ix+ImaLuhQWiD3twbAXsRzwDYqLxJeD9pCoPf40suimYMDL2nqDIZ7qxxj6xnVyZvMy9P17GiW9YUhGa+bgAcU8Oh+6cNLNC3iwDHQJYFZqh1OaiS+PdGQcfo8gYWrv0WLraC+a8QLRR9YDofh14QPN6acwIT1YBR+FarnCtzqWrH5+iHfzXPjBf1iZBdmey8OtO3/Vs3bYAyjwDGkB7HAEMxmgmjun1QZx2Eid3csKyZUAeksB2N0o0WLftSKDilETVLJHfGxJsXdcv2an83V+Kf7qcpCXV3
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 14:16:50.5863
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cc389da-63f5-4e23-c4bd-08df667f8c13
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885E.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7870

Without a MAC managed by phylink, the carrier and TX queues of a port
are only changed when the link state reported by firmware differs from
the cached port_priv->link_state.

The stop callback turns the carrier off but keeps the cached state, and
link events are ignored while the port is down. When a port with link up
is set down and up again, the link up event matches the stale cached
state and is dropped. The port is left without carrier.

Clear the cached link state in the stop callback. Do this also for a
port with a MAC managed by phylink, as the MAC can be disconnected while
the port is down.

Fixes: 2cde6410c13d ("staging: dpaa2-ethsw: ignore state interrupts when the interface is not running")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/179750657232.3147.9479258148387695895@kernel.org
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
index e9ea1dea6f89e..f43422ab4f7e0 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -906,6 +906,7 @@ static int dpaa2_switch_port_stop(struct net_device *netdev)
 		netif_tx_stop_all_queues(netdev);
 		netif_carrier_off(netdev);
 	}
+	port_priv->link_state = 0;
 
 	mutex_unlock(&port_priv->mac_lock);
 

-- 
2.53.1

