Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.95
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798640219;
	b=ckOlwAwCepxpFmvoUdsWqgYLvM+5CjliEu13gN3vET25Ook3wTXxK9LrYWjUToG+cfbV
	 mCRDcHw0vDtrlKE8JcFb6vvz8u2V7O4EJhsOLICmr92g3BnmP9NdBzEsiwwx+FwxJnZI1
	 1PfXcFnBvFLYdKKtfLDulYEfU/4WCNzdcjWtrZnmLGtKHmOifscB7UDwVjEzf7BPa7fa8
	 vdcqIKrIc3LQBh885W+lNykm9hDoZvP+NyFTQz2nCSDCdaXRgC0XwWpoiOXZjpeS710f+
	 RRpEpOnqj4vNS/DeYLgqNi2+VwY314S1yftQ3m13cWTU3mItwDuNjkq0vW5NrI/SjCQ==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640219;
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
	bh=2yeoYu6mdGQltOJSzswqir5BlHJMSuHKIIwXPnPbcDY=;
	b=Jk1/zoRDFur/+hS16ziT6zjhpzzMdykt/+TXtmBpa+qiVh7m8K+IxPUfIhddpH74DR0r
	 AHlxePM/JikXPDp15gMx3RRDZKcdx/NOn2zTyuC8MUlXjAyQ9Ska+m/FRc/6u3g1ja/bl
	 FvageEiXaw/JpA7IYPdwzPzBpcZA1ibJeySyZw2LmxbPf/ir83cvLEfVe+yxOoKUFFl7Y
	 ux/eYt2rDUkuAbzUY+fvgHzkCTn4d8QGLaq3t4H0NdTMn78GMEQE87+uhGQU7fZk2PjWW
	 XMZHcBgNQmnYIXDk+VsUCO0K5vPYV0OdB7CNlNka6h11i/ei18rgx6WwuW4x4Z63Jcg==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=M1KqaJVz;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=M1KqaJVz;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.95
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021095.outbound.protection.outlook.com [52.101.65.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6512460A2623;
	Wed, 30 Dec 2026 14:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6512460A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=M1KqaJVz;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=M1KqaJVz
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=swNKH3vYv50rzWp+Iz5yuw9GqhqarPI3Eu89a9RrOQHSl91VUjXBuDdF7eTXhVABi2lZj9BYXiVqRjF+78lbfdlMNhfaFHi6xRQioaoR81obzzARTxCRAaOpT1aONMYw/G3z5/uJKGiLIPlYUYThJrfNajVmhZL3WGcGQ45vnQ6vYLKuClDMro+Qkt5wx9atvnjTUy/zIf2p8d8P6RwWcrbvhq8V6GXceZfNG/cgIT4al+qzp3sGSc+V1dCvX5aN4//ZKGMbVzGYuQbKGVRj1vvK/ttmxI4q/a/rj89LLrw4k20JboIi/IPxzlDq8aGHn2ibVtwbCBrhsmnvF9sLgA==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2yeoYu6mdGQltOJSzswqir5BlHJMSuHKIIwXPnPbcDY=;
 b=uv55AXhAoqM2L9xoyZPXrbSeSBoXGXRKjmcC0uY2czCaYHjAASeM3H9aY8/caO1EvAgJ4xLD46GgIrBg5sozMaQYhKfbRXZ1x70SbB44AfP2BcS11bPLdmq/eVPLWfatPki+R2eK0xd0pQ6w+EjKYDwIi02GbV/c8GLpf/qrl1Vg+f2vO7CSQ/xsuISZMY6x7hky/Xes9hULpgZCcD74QoF8smJxYVW74g3Zl8mE/8kkR5YHqg58LE1Dx1wF5LjDodaC11EwhGQ63ZtYJlK6iuhoZdd0/WuKtdLgJ7v88iBow9pWHCSPyjYfECA3LB/zpuLvYd+CvnkAklPREpyZEA==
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
 bh=2yeoYu6mdGQltOJSzswqir5BlHJMSuHKIIwXPnPbcDY=;
 b=M1KqaJVzTRbiNL1bKb+YE0YG5CRKw6bqbBQdz7JRtQztOWBEGWKJ+Afjmp0+2OjWlp6rPwcbYcDy/hE+cG4jwPdiUxyteTJQDJ+iYOyq6vO0tL9yycGmy12DGRL+9e/7ddsyTU7sggOV6lq5PNJYSk+nj5kP8ARt6ffJijzOVb3+E0TiMUH5Ctoohbflu94DAFBWgaLJyj8gzIDluPgfh3kj06oxk4IhaYw9SKrzOgDbmqavGnB22uf5hPyBi98jnFoSTP/busBEfZzQDwEDmTYqL+P6CKCj+h8zX7+2YuTPntFMKYY3EOrl6v7aRSkcRHG5crPsNxKTIaR2x9LxHg==
Received: from PR1P264CA0186.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:344::15)
 by DBBPR04MB7593.eurprd04.prod.outlook.com (2603:10a6:10:20c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 14:16:51 +0000
Received: from MI3PEPF00008556.eurprd05.prod.outlook.com
 (2603:10a6:102:344:cafe::69) by PR1P264CA0186.outlook.office365.com
 (2603:10a6:102:344::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 14:16:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 MI3PEPF00008556.mail.protection.outlook.com (10.167.240.10) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8
 via Frontend Transport; Wed, 30 Dec 2026 14:16:50 +0000
Received: from emails-9821378-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-239.eu-west-1.compute.internal [10.20.6.239])
	by mta-outgoing-dlp-596-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id DAE7C804D0;
	Wed, 30 Dec 2026 14:16:49 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798640209;
 b=q7hFDQ5Q3J0yikgLzT9wR4rqb4DSIDb0NavmZ1NWRqF8Wnuly2iB9y825uUJZTe/O48Lu
 +jfn3DRTxTDQkeWuQhRARldthFPi5riKTHPO1vXRJrAZ++xApjs4+QNFjeozZIDzKDLOPkJ
 EW1+u9B5LihgyQ05e10Lejapu8NAvuk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798640209; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=2yeoYu6mdGQltOJSzswqir5BlHJMSuHKIIwXPnPbcDY=;
 b=E0TKAK9YmIcuUbgm0JxgGWVx9WUQUpw1XF5+XB1wtdu4avG+kJ92rp+aTyVR5apCzsYft
 +aYV6JjqYJCplkbE/QT7SUQInxlBRAwLFY9qfroSo8ohFxvVW2EadLM2dqHS4OlxyaZ6jI2
 vUbqpkiApcoAsB9OwwbMpKuWY+kMKqY=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2yeoYu6mdGQltOJSzswqir5BlHJMSuHKIIwXPnPbcDY=;
 b=M1KqaJVzTRbiNL1bKb+YE0YG5CRKw6bqbBQdz7JRtQztOWBEGWKJ+Afjmp0+2OjWlp6rPwcbYcDy/hE+cG4jwPdiUxyteTJQDJ+iYOyq6vO0tL9yycGmy12DGRL+9e/7ddsyTU7sggOV6lq5PNJYSk+nj5kP8ARt6ffJijzOVb3+E0TiMUH5Ctoohbflu94DAFBWgaLJyj8gzIDluPgfh3kj06oxk4IhaYw9SKrzOgDbmqavGnB22uf5hPyBi98jnFoSTP/busBEfZzQDwEDmTYqL+P6CKCj+h8zX7+2YuTPntFMKYY3EOrl6v7aRSkcRHG5crPsNxKTIaR2x9LxHg==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by VI0PR04MB989203.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 14:16:37 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 14:16:37 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 30 Dec 2026 15:16:35 +0100
Subject: [PATCH net v3 11/11] dpaa2-switch: Disconnect the MACs before
 unregistering the netdevs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-dpaa2-crashes-v3-11-fca80faac3cb@solid-run.com>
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
	MMZPR04MB400504:EE_|VI0PR04MB989203:EE_|MI3PEPF00008556:EE_|DBBPR04MB7593:EE_
client-request-id: f9fb72c5-3e09-4fa8-bce8-bdeea5c7532b
request-id: c710a0b1-2674-4216-6a87-08df667f8452
X-MS-Office365-Filtering-Correlation-Id: bcbb6b30-b249-4c0a-f181-08df667f8be5
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|261223233116899003|23010399003|366016|1800799024|7416014|376014|52116014|10070799003|56012099006|6133799003|921020|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261026140227099003|261009223027099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 x8hLFT5/8+MtkaHvLPfHcDuX0K2yk/zO+QJh3KDVULbsK9BoUrP5EBpoE82P89KAx1CKY8NIEg08PFSatMb9t9slThhuU056UWFH/jaNtl79QJLnp+KRcj6nAQiqogId2qF97NWQzhZ3xmMck253tG+OdcJa8X1YwS8AdKLyVV/iiw4Dm0mE1HeDWQPw/BjNKCdkz9LAkpYB2HOyJ8EKeQ6wP+RhsGRCu4mgMFU6SI7VPWxy8h6vNoTPfZfy0CZmOqb9IDcdOBDfttF8tDxal8qC/aQELAG2aaAS8KcBickUp1tOkPlTsfq8cAy1+NeEfVncbOwaLM0cZ1A+S+Sto7r0I0efWJBVGfRFZGteykFDUPa3GJyZdPTIDOkx0+NWEBNogDd20dQgQlY3tNdzpEFsAYS7C7YaJLFfzlpnfNloVD9YFxGmrwi2Z75D5cMoFYlUfJsGo5dXy0owIhKwwUwclDbAzUJPzKB9NKWOyrsRieS10HTEmJe0UR4v41ElF0tyI9EhmS03J5bIXNLoB7wvEIkxSkJJGPdLvKodVFlAsYICRiHHFbPKhEezYBZGPk12zdKqwQ4EnoCf/P94jLOe0U44F+AgwSPImSk1+TnSw4NX3njfquxmhH0nzIF/LkNnT0ltkCtHZHuCX88ZNtvu2eIfXU/4xjSd5OGgDAg9EoFXYhBof/9/LlOzJMyieqGEgFWRVrINo6JfDJoVZg==
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(1800799024)(7416014)(376014)(52116014)(10070799003)(56012099006)(6133799003)(921020)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261009223027099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 iz/ynKGUlIzcvX27o6vCHOqXDjS0WV9nJI6SEBelGTgJxRBKQdyNy6K0Fexd+gmdYl6upXlqTCbjnQuDcqp9u93VawT2tCu+UfHxbHLmDQ4XzaHAe6mvArc6OKqpge263gpl3ohU0Z5+D4zB74SPn1WMmLF+Rr6jrbN7k9z7e2nBIuvJiZTqeoA1OrwE+U6BHnvCcmwm7mgepW/Xlzoqn2aTiihZLKsiKr4kVur8UR2lJYp4jhBPU6LjDJ1bKrCFYYdYF0lLHTeOfpz3oRxz5ssWdYP12MqdoY10cAcDgUr1fIxzD6IreAcoIFTX2pZXGTP8gPMsjGj+1jFFEItLcA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB989203
X-CLOUD-SEC-AV-UUID: 6365ab976fcb48cda579236c2ca255c4:solidrun,office365_emails,sent,inline:68ce1f119901bf6805c4595a8e2a14cb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZCBFVylHCT0wsdminHwb5j1ue7EiGjG4Nnpm4soM1J/3u2Nqhq2T0Iam1Mjf71i7uoNOP42uzZDMReGUlpQpWyWZ9SnQEXFWN340UQWWkhCvOIR7LnwpoEq/T4J7LZGzYIforbOUnkyEOJMVIYPUgIyIjIHL7iQWmVhbjY8Q5QoapO8xPSnkwEvcAhGbnF8tVCMfwbCtbpdj7zFBRwxDje2FXMr/JfE/qeuQkEzJrKDOcVD1Q6g0iHe3HI+jOHylJs890ZZ9uNLs6f5cctYJm8IO3Tw2PukIrvqZVfb1XezwbgXjJLl8HpbGkwAhVmxpm7ttmR7KNpiHMTs/3KSXtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2yeoYu6mdGQltOJSzswqir5BlHJMSuHKIIwXPnPbcDY=;
 b=OVTHDDx8vAkPFY2xzJ9yBnjbFjyHI7EKrYhp5SxVT90L18mhJ5AXsOilYfuwhmj1GUblk7oL8YuZUhevFff72AiXaBHaOj+l62AAy3SP+LuzFFe+sC8qiZy54wD0Sha/YEbHd+B0qyrg6c8/9BnkoHe7rczHV6nr0EGPl7xjvNCge1jhEyL5uvHFGqiTLTdMWeEltqdwvYDY1Z/zA53sLgJYLJ/R4KXBgrQdL+rPhJXz8TxVVveNQo4C/hMn3dyXWGrHh0hnqR0BH0DAzZpa1IXq7bdVQgflKHUm9m4RU/yzHpxrfU9L3469G070U73XcrVUQJYcrlnPnFEz8p7tnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008556.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	c710a0b1-2674-4216-6a87-08df667f8452
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|36860700016|1800799024|35042699022|23010399003|7416014|376014|14060799003|82310400026|18002099003|22082099003|921020|261026121527099003|10067099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261028144727099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info:
	COfo4EL3srwGYbrwo4NzviJH7zKLECVVFDlImDUEXPHZg90OzJpDpfKNU6kXJQtXYya1orK8VBWgAwOjpLXxzwyhTMtANK0M+FK2020aa54ZSHny5bYNIR28SG9HPfRhu8+bpR36b9dlgfrP10F7Kuz8FL1NKkzBVZ9u42LBvN901QiYNWsAAThCEFwr3sfMgRXt7Zn36wG//lxuy3ssr3TpLFgKkz3/CUnfLPfnFJuoCkx6zEAfkUFmOd2/RAxJzGV5ZU2bM7qAXYRZRBg2KSFSDCXUBy9RXo48CUDZ120CXO7UQDdJ3i6v2kLw3hspxPfuQpoKFDlSbHKKAicFsFXZGd1Jo1qy7NG9mP3TIxh3vGxxlHGJylEbBe6l3NANWkmyZVJDjbrdrWjBvkf+XyUDbZCM5cD7CN6s+E7DuRDtY/Qn9JHF2zBgJet+N7/zNgoF+UoaHybRZQHBF7xO7lxuA9OQc8E7Z+Zl/xr2o/Xnl0sy4q6+11CAvCAvRf00AeFrxBypEszHPfIvAQW8IvOQbsozmwO33l/wN4QfBU+95vMSqXa3BfBx+b8rerNI197xv29LaeK95QKJps+Th2xG/yEZqIVBxyF06N/xtSJP/ExRB3yFZRNikx1enjcsqgfS8Y2AcAub82jr6PHQnt3ETuu2YEThK4772QvIbF21p4v8eq+V4AtJqtOlz67luvtZgIQ2TD0zHaH8njZdESJBhWFcpaNQW+Zf4LLWhsPPmQE93eZL15gJY9/el4WM
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(261223233116899003)(36860700016)(1800799024)(35042699022)(23010399003)(7416014)(376014)(14060799003)(82310400026)(18002099003)(22082099003)(921020)(261026121527099003)(10067099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jgArqwJf3hSf+btQrv9ceoGY90LNVofhwxjIeIvvVO10xyIN77TpGsmRmE1/U4Dzg5GhK4I4j6D27YfRiDEkh1GDUv+HmWVNXRftNYn5J/sPZ/57LEtvJLQWD5eCKQZ+s22VphQOkvFxowPu7An1rSmUtmVUEsESWOPj3lgAR4SIkk5Zz+wJhV+7ytoA76O+0GEATsHz/2AFz1cpe5ef7A8yw0ZpvNBsPfhRd/LWQMP7R0daWSeZ9RGKvRMKEB4Ykb3/XQIiwECCjnciQmEdeFBSbc74jI9KeT89i/6u+RTyLLkq3giTdkTNT+9/Sv56jeqoJW7I3KIe6zk8JsRc8c0cLQyEK+eb1RMQBs4QZ2f0SkfkF6dRcjF94+M98h8mTbz3x7KR4CU2X3BbCDFOAGEjH31n7huvUTp1FpISx6vfMbPB0zNfJVYtWjmRmRDg
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 14:16:50.2574
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bcbb6b30-b249-4c0a-f181-08df667f8be5
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008556.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7593

phylib creates the "phydev" and "attached_dev" sysfs links when a PHY is
attached to a registered netdev, and removes them on detach. A MAC
connected by the "endpoint changed" IRQ handler has these links.

On remove the port netdevs are unregistered first, which deletes their
sysfs directories. The later PHY detach then triggers a warning:

  kernfs: can not remove 'phydev', no directory

unregister_netdev() calls the stop callback, which stops a running MAC
before dpaa2_switch_remove_port() destroys it. This is no longer needed,
as dpaa2_switch_port_disconnect_mac() now stops a running MAC itself.

Disconnect the MACs of all ports before unregistering the netdevs.

The probe error path has the same problem when register_netdev()
fails, as the IRQ handler can connect a MAC to a port that is already
registered. Tear down the IRQs first, then disconnect the MAC of each
registered port before unregistering it, in the same order as remove.

Fixes: 84cba72956fd ("dpaa2-switch: integrate the MAC endpoint support")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
index ee9f4638b0605..e2945631a2f28 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -4001,6 +4001,9 @@ static void dpaa2_switch_remove(struct fsl_mc_device *sw_dev)
 
 	dpsw_disable(ethsw->mc_io, 0, ethsw->dpsw_handle);
 
+	for (i = 0; i < ethsw->sw_attr.num_ifs; i++)
+		dpaa2_switch_port_disconnect_mac(ethsw->ports[i]);
+
 	/* Unregister all the netdevs so that they are brought down and the
 	 * shared NAPI instances gets disabled.
 	 */
@@ -4210,9 +4213,11 @@ static int dpaa2_switch_probe(struct fsl_mc_device *sw_dev)
 	return 0;
 
 err_unregister_ports:
-	while (registered_ports)
-		unregister_netdev(ethsw->ports[--registered_ports]->netdev);
 	dpaa2_switch_teardown_irqs(sw_dev);
+	while (registered_ports--) {
+		dpaa2_switch_port_disconnect_mac(ethsw->ports[registered_ports]);
+		unregister_netdev(ethsw->ports[registered_ports]->netdev);
+	}
 err_stop:
 	dpsw_disable(ethsw->mc_io, 0, ethsw->dpsw_handle);
 	for (i = 0; i < DPAA2_SWITCH_RX_NUM_FQS; i++)

-- 
2.53.1

