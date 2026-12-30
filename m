Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.119
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798640215;
	b=sNbc6/eVqtKsZlYRgtXn6fttlXqw13eBi5UT1ENMTW8/pfIGsqB4w8doHMJmPNhskSMP
	 fkHER4e36m8k83vmk/Pj46rXEK5fWTq8tGSGjVmDzI9fV+n517LaPjvtVtaj7DPGCy8Tt
	 YG6m+8NFPMvm5c0ZqD51x0g7hsCkf1xnfmoXfPfiYzZYNSbBzD2RZWJaXvEecUHjww8wJ
	 pm1qm2ysyg/jO0XG/JIedgeevM8iMHufnGuZQRw1xnKBH1fzcRP0Vh56M2I2YnbBFzcQO
	 uqtr7JB0SczOTOCwd+TGfqfcraXywwrqrc287GpdorWx4Rei5nPHnn6Bl7bskLBTa/w==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640215;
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
	bh=alM2jaqFT8ss14e1yx08XGG37PNpoAHDcbkA4UIsFWU=;
	b=AjEHZzs5V1lC1tuzzJXbQvXg0QCCS0xaOhfilud3oG1BmlXLi5+EnHO0HF/rLKv8xmHT
	 62Klhx4JXcTLBQmX/pIZZnY/gjYnbEpzhdNVJVe6WpdinLeuEoBTZMv5SGJxXRy/SArCX
	 vIESDiwNoBxVhNNXzUW1UIVm+r7OCBWGMMRutEO3BEE2NPyInGrR6vKEMnvMhwPZ3FYVu
	 ZzdFxVU2lvE96gF5pVW3Swg4uyrqhz2qL1i+2c3/2Om+3yvrGlYA0uIJaKV44o5gVbgqb
	 eczwvInWWr7tizc19WgjMrEUgI8rf9RtE9HR6gDqIbYDMveZsvq6G1SCK4XCz/ngt+w==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=lAAdsx9N;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=lAAdsx9N;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.119
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11021119.outbound.protection.outlook.com [40.107.130.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083BA606A68C;
	Wed, 30 Dec 2026 14:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 083BA606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=lAAdsx9N;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=lAAdsx9N
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=YC+lkP52GouSuh2pB09AvNXj1N35G63/oz1MbDPcDrLTht8R4VMT7kBGWXCpEyoySQYWQZqJJXH5ekSWyDiW3p1WGihdaTEQc2AZeWQ/RL170fL8tiT8B9PGitzNrreX9YxFMeMiXhEYF/M5CMo2KotuBLV5f1Yiq+19ceXzo3REjf6o237PbsJXSWUeKSkE8MzxmYbbPI1sJR1RSrBwCIUjxefD5+dZHT9QTPyXjwC65ra1HC0mO/Umtg8dNMA8BYlAuFY5Pph/H5/ju1UPaqFIaQlUlK3iSnosIol3E/opt3Sc7r7N0rj+baL6lPpKHlBn0S0/YU1f1rL0nMfCJQ==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=alM2jaqFT8ss14e1yx08XGG37PNpoAHDcbkA4UIsFWU=;
 b=a3VqX0nj6UGCckuJe430GoNy4EcZnDHEiWeMkHpSetprGZpO3UP0BPDf9hvZx9L/Pwc4O/XQwdq5W/hEltJ4jZl5TwdnQQ3bdWAodQ/Zf7nKAh2+7qUm9XpY+0VKOuMjtRdwoksxPkh2qFD4heWuOJeT4vbHlK4xlmsIi7rcEof0Q/7jtujZ56Ce+Mo4xgJx2jeiPDpoP9ALzSF+wX7IMA+bODznk3pUrloUtZN9Hv3QWalGbe5pAF9Znbkto+eP7MZyDXe6y+hZkwO8BxzEHMv0c1jOv2OIgCoormIhg/tC+x0YFVa2x5B2FJacKY16nqtainyKM/9PEUItDfB7og==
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
 bh=alM2jaqFT8ss14e1yx08XGG37PNpoAHDcbkA4UIsFWU=;
 b=lAAdsx9N7JOaXtxpKMkc9up2hkUoO3/mozjWXP64+YTv/kjPAOJuZRiQcpKwcUnW6eOPBhJZCQlfnutMzPJYkKzbKf9m2a1sd0lm0QJL0r10yO/E5LqHVUvbpj+9SZapkMczjLoEOtKbye47aMU5d81PvTSk8hx9xyo6FyXwvCpq/EoyUFmDy2W6Am0aDgDr7THToPIgaizyBj3m0zqmp7/GXCCjgKcptQor4G+PN/yi+oVIqWD6yjiGd+45nXdR6HMjq5cJj9ldXP9nVzkpOd5fdqkruHRTpj/gcixARrZMkH/YzuoFLtAUiV003Ejm3qPqNyS0Nbvue5PaFE2e1w==
Received: from DU7PR01CA0037.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50e::27) by BR2PR04MB325065.eurprd04.prod.outlook.com
 (2603:10a6:2c8:7::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 14:16:49 +0000
Received: from DB3PEPF0000885B.eurprd02.prod.outlook.com
 (2603:10a6:10:50e:cafe::45) by DU7PR01CA0037.outlook.office365.com
 (2603:10a6:10:50e::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 14:16:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 DB3PEPF0000885B.mail.protection.outlook.com (10.167.242.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8
 via Frontend Transport; Wed, 30 Dec 2026 14:16:48 +0000
Received: from emails-6459426-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-239.eu-west-1.compute.internal [10.20.6.239])
	by mta-outgoing-dlp-20-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 22C39804E6;
	Wed, 30 Dec 2026 14:16:48 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798640208;
 b=Gzyy5ceycKOXavE3JOA2cYqXKr2/32N84avR9ElngZ+cw6BNrcYJzP0HN31BJv2wlFm70
 gdioZqWHZkGS/WGedH98daO+dkzjcqarqhbaANrXrbonmcmgZ4W3J19Xj0awt5nEeoVhUmu
 f/bPSanBe/ISOUAvmYgE9x+m2Gh+S/k=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798640208; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=alM2jaqFT8ss14e1yx08XGG37PNpoAHDcbkA4UIsFWU=;
 b=I4Nb2CVApC/+LLsVFXbFhjkr8Lzn7eHaG6qGQ3NOQGnfaaL/ctZ1z2dgg9wwKCFiGGNIP
 0pCSLAiycEuu7765irXA8+Sj1rDnT8SKBacWkhOxgVCR7OW3Fa+fn+SQFSwBSYnJZOYpJyL
 4BTLxMY5BcdTXAnZmzZ17TP26CZiprg=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=alM2jaqFT8ss14e1yx08XGG37PNpoAHDcbkA4UIsFWU=;
 b=lAAdsx9N7JOaXtxpKMkc9up2hkUoO3/mozjWXP64+YTv/kjPAOJuZRiQcpKwcUnW6eOPBhJZCQlfnutMzPJYkKzbKf9m2a1sd0lm0QJL0r10yO/E5LqHVUvbpj+9SZapkMczjLoEOtKbye47aMU5d81PvTSk8hx9xyo6FyXwvCpq/EoyUFmDy2W6Am0aDgDr7THToPIgaizyBj3m0zqmp7/GXCCjgKcptQor4G+PN/yi+oVIqWD6yjiGd+45nXdR6HMjq5cJj9ldXP9nVzkpOd5fdqkruHRTpj/gcixARrZMkH/YzuoFLtAUiV003Ejm3qPqNyS0Nbvue5PaFE2e1w==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by AM9PR04MB8810.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 14:16:37 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 14:16:37 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 30 Dec 2026 15:16:34 +0100
Subject: [PATCH net v3 10/11] dpaa2-eth: Disconnect the MAC before
 unregistering the netdev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-dpaa2-crashes-v3-10-fca80faac3cb@solid-run.com>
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
	MMZPR04MB400504:EE_|AM9PR04MB8810:EE_|DB3PEPF0000885B:EE_|BR2PR04MB325065:EE_
client-request-id: d07b9681-cab1-4aad-986a-b1ab81a0493e
request-id: 2b5b7b0f-0c35-45db-71b9-08df667f840d
X-MS-Office365-Filtering-Correlation-Id: 18f6dd9e-1bf1-415f-4e44-08df667f8aa1
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|10070799003|261223233116899003|376014|7416014|52116014|366016|23010399003|1800799024|56012099006|6133799003|921020|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 zBc/ORT++X+tgJ3ssuRxDH+pFdCeiy2hiGXM8SbA4B0vIsfuGsWz5JWOltyODUMhExxK+gQ7CU1z1m68xl8o5sGzyvPGYSLUTqOvKkePbdDbHjA5wPEOfJHBEEXMFXjDPkSurI4YBoFOSPgQJfC5VNNVHV1VnHwuUOPPC6ksLwqXF3/PYrj1ANo702fQe8YsBrE27EQvEFLbbSZiqdxe/jdK+ErLnKUDYk8fC0WugCeOgCpbjsBxSiFvuiZBNEKDT7fMmdNdHcfRpA9eZpFmpwOiiJSGwdWwGcR/jobWY3Ucfj5Xm2nSb1P8FBMrHOLjqrK15FtjuaEqqxayG77DPxzwu1uaIeGCEmWCvcroDn7MSPGe5/489afsWKG35Us57ovbxFKZwrWwxiXZ6EUeg8lVS6C2AxXPiAx1Sb8AbnfTmrgnmXbwNY45I9WoDs/VHVk2Rx5vNgcNofXmrllmN1U0IkKGyivdIRkxmwN2h8vG6Z/KkFaqHeXZhtnfa9DIY8FJSeM7Q0UfWidA7tw4MJ/6BrbOS9F++Y+VxnqBPPiiHlf+8b70PxbtUghpFOKrOK+EVOEcIEW0z/YAgRBYA90dCZtNvviuwzg3S6nH1lyFRU5EOsOFEsngLpdRj5WwXv3FqjKl6o5wCsahB8GTE8WGJWidBo80GaXGjZFJDVUC3m+wNKepgFcQtYQlOGd9sH1K6RETz9Dvnk2/8NAvSw==
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(261223233116899003)(376014)(7416014)(52116014)(366016)(23010399003)(1800799024)(56012099006)(6133799003)(921020)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 Q4ft6I7efka7C3ago91XZrL47sy9QDef/LD+HmdVNGh337ZDzLM6j+SrjBIsqD2eCkQi8G7foo5+Dt9web0k2lg7y9Ud9q3UO98okrXEwnA7/tvapK/woZav15w2LKjmD9LfuluOtiBVk98DAl9cEf0ghH2EmkLXONCuORrkhRkOI4KpJAqpox3e1pcRFNsCOPyT4dlQykIOKL/0kN1FlYFfUv9Loj/wDkoXJyLG4KlcwbYGj3i4PI+94hf2ztgQ7HWPWkS0HxtbaHegRFeqpx34YpuQ6uhs5+7w6AOkX/vEFG/I+MW3osxeJf+GeerGN0nUAuzTwC553TkFo4v44A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8810
X-CLOUD-SEC-AV-UUID: 545be1fa28814a89a0c40aeb0a0e185a:solidrun,office365_emails,sent,inline:68ce1f119901bf6805c4595a8e2a14cb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hiCO3gLFuS5lAlKxXA+5v7/qyS4oN8GMqBnOmXV+aAQLdRjz0npP7j/QrQ54s2D4LkH3evsX4IK0v69Ih/59bhpUBLkSDLDNk0AJlKz4xaFMmj4STW3YbmDEvARnpf0lJLzXW82SsC/+i7/7jU67Q/ICMHILjBnwYQweS7lmzhPGxgNRvEPQS1PZinj7fTn1xeLpHna0GWZljLVum7/n+Dk4U4sI+NeAEsviODFS+ysrgXLd3pEsLpZLinbwbdbmrfw8dDQFQywaeK1s5lzp4rwz8gn0fUqgATvPsa83UPfkcv8btjkDuL4P0ss3tHlPb2RRhwzylXQvg3UZa/lymQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=alM2jaqFT8ss14e1yx08XGG37PNpoAHDcbkA4UIsFWU=;
 b=Umov0FMzK34N8t78M4LFRO0fNUZZB5JNl+EeXikzUlAosYdKUaeuP2EoxcYJCz9C0KwEvZqYIcTd9tFh3Oe7GAgF2Ei+POPVp2jZ/Uo+tCgZUBQb0tJHh7efJOZt2UOEVKBzE2mDqai2uhC1f5ZuWloV58l0FS1g8JnbjApWMMj9mI6reLo2xUv/bR0xOntqaLvyNz3HJ31M1B5NCQDiD6DtCrgqR47NMstB35+SxQxU01vxYCxSwoEYHxMVgYS+yO//e1ks35FD8qQDyYH5ifecvSvFuvM6Ug6HFw1mGr7DqX1Wbbak+u0rReAJS8M7ECPRlJ+OIwcAeO3oPj7GHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB3PEPF0000885B.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	2b5b7b0f-0c35-45db-71b9-08df667f840d
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|14060799003|82310400026|36860700016|261223233116899003|7416014|376014|23010399003|1800799024|35042699022|56012099006|6133799003|921020|18002099003|22082099003|261026121527099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	re75R5knaZuGl4PU6/C9zE/dBhcrrhk7eZSofOya9TrNeJy31JMBA+L4j5T0kffx32rmUARMpK+/MsueSK06TNlfJvTaZ8Kx65P1J3ELNic5aIrSHnEQJ2Rz4pWSuqkLquVMn+YiQX6dEoAeZ8BzmMEksUhsBOiaqhGhkqmSkuDk6GJIzxmEw0RgbxCMz9LyRGxFoUbdOjnUnUcj45lxwJudLStZbotcsTqbi4VxOtCeA4zuTWO34bYd5ilrHURJG0/crzgf1x4f0koUlXmSnirn/zJ+U6FKReA8Yr2IfCYj0iMOpQ0SCrfBa+q8Byk9cGhDoqclnSpLM20doMlwOUmnTOqCahAdBwV2Upj+nLw2bk2oi17QQUuKXVBXsHp7jUZoI4AKpnvS08zJtJ5Cswcb4lkOpNKAEZ5tiPKupipyEEP0er15g1nqEfC/3LqUcJw17oosr7xJFlBTlFTAPxAINXnoMLTslIZj+sefkyrYtK9M9l7kmq9VTjGMvHLBY1zWC50kQNH4lBPPuPPGqWT7llNDVWnNZKvgE8k+GugMKESYFIfn3J6Xgkgmhbb/XwyCNRtA48tSqqEfzHEOzEUocxythfNUlOr74byRbEi3bolOI9cJExlASbe3TNdF6GUE4Tk4wnX1E784NNZAJ9L5x9XrxXQDmVr59PPw/7mGyz7/B+8k3xnXkmn5YxmYW9cOC29lBsv98H9b8dl5j7dOWcJ+fI+cz/yRb/uC9p45v9G+FoUGcRWR9HNNY/W8
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(14060799003)(82310400026)(36860700016)(261223233116899003)(7416014)(376014)(23010399003)(1800799024)(35042699022)(56012099006)(6133799003)(921020)(18002099003)(22082099003)(261026121527099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	z0cM1bBwiN8YM4+d0sqj/h72kJz/cu9PaDB/nGp3QJs7wsURlSeUDYfGiZdQ8Dbqh6OrtxVhmUVGUtPNFnZPZuJmmCsepEnqiSvxv/BqOgT3cqECbDGF70//37GSXkcCdimRBwdd029O6rJQh/BSIaE+/kWrQ2aTSXoZ/9JUFhmKaKrgQlPzooeavE7abAmOs9UChIaBgV/MZYbvXJc9PujDgTyLgnTAlFUf7a/kYjlYoXvs7hY48BHdsoLtVK64yFifafrnX3pYZ5rEyarqaghaDui9jlO5hsv8A7wl+YGlAlddjyO2XiSwu3VCwO7cJmqvdOD1PbB/xQtNuZ8N0yOZ3bgxbs2lNB2FKBQaxGpnuDucKTABO+6oxjl+sTwRcfo8uNsja60FVQiisrK0xD7Itvj3dAtiLbehkfgLp5kSiChHED584kCW6m5kZoWz
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 14:16:48.2185
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 18f6dd9e-1bf1-415f-4e44-08df667f8aa1
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885B.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR04MB325065

Commit 9ccc6e0c8959 ("dpaa2-eth: unregister the netdev before
disconnecting from the PHY") made the remove path unregister the netdev
first, so that the stop callback stops phylink before it is destroyed.

This is no longer needed, as dpaa2_eth_disconnect_mac() now stops a
running MAC itself.

This order also causes a warning on remove. phylib creates the "phydev"
and "attached_dev" sysfs links when a PHY is attached to a registered
netdev, and removes them on detach. A MAC connected by the "endpoint
changed" IRQ handler has these links. On remove the PHY is detached
after unregister_netdev() removed the sysfs directory of the netdev,
which triggers a warning:

  kernfs: can not remove 'phydev', no directory

Return to the original order: disconnect the MAC, then unregister the
netdev.

Fixes: 9ccc6e0c8959 ("dpaa2-eth: unregister the netdev before disconnecting from the PHY")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index 7a5671c9ce755..e80dc2bfcc08f 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -5131,18 +5131,18 @@ static void dpaa2_eth_remove(struct fsl_mc_device *ls_dev)
 	dpaa2_dbg_remove(priv);
 #endif
 
-	unregister_netdev(net_dev);
-
-	dpaa2_eth_dl_port_del(priv);
-	dpaa2_eth_dl_traps_unregister(priv);
-	dpaa2_eth_dl_free(priv);
-
 	if (priv->do_link_poll)
 		kthread_stop(priv->poll_thread);
 	else
 		dpaa2_eth_teardown_irqs(ls_dev);
 
 	dpaa2_eth_disconnect_mac(priv);
+	unregister_netdev(net_dev);
+
+	dpaa2_eth_dl_port_del(priv);
+	dpaa2_eth_dl_traps_unregister(priv);
+	dpaa2_eth_dl_free(priv);
+
 	dpaa2_eth_free_rings(priv);
 	free_percpu(priv->fd);
 	free_percpu(priv->sgt_cache);

-- 
2.53.1

