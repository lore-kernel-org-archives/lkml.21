Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.113
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798640215;
	b=EaXLnrPMtXZV8pohBKc9f7nyROVN7qRzFRaU1Inz5eiEsuQJwcXpQVjpR2pZ08znu5UQ
	 8k4nEe9ElN+ZC5oX3zhJi27Ak71ZVwGM3zO13qO0ywe9ySAL1XMuyVESZP8yrx5bwaE2Q
	 G9YvJZUdJ9Im/eW1CDhri+OJG96errOqplxl8BKVseACLM+7Kh+U2kmh+MVraXNWVK8C7
	 JZtQ0XqAb4zU780V6wAcIUMyV8yZUvbkjovJiKVHhDouE9n4n63Keq2UCxwZSfY0sfX5+
	 TAOux9wvZfR3uepvIriH5mZtn0+Vul+i5IDuRRY25AeEJ8tjzPl7H9ShR2KfgnxGlxQ==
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
	bh=jWhCizfbmNTl/QtnpGZH+g7tj7wa4YlwQEbV4+rRaEo=;
	b=HvlMXxa+O4kesyWKChP3jysMQfjgj94P2+wED9aEcWJEBXc13hGBVIDvtjzVZ7uH5C1t
	 dKS6r7c+P8OHlBp27Pfvh7UwvSlNPiyil9fuK8FWeRAGiKwwEzwsWYhLVAvPJdPePs+Rr
	 GbjmzYerFiSgzQZAYRschDMu1Fc3l91a2THKXDRob5vOA1FH/6habH4RQfGoyZGz+Xhvq
	 kCqAyOMkK1UK34TiVBpHf6UaF51l1CMll+bkGQ61i7ARyq91YJpqOmQM/7Kx4toxI3scP
	 a9HjyhoiI0oMKKopwswYIYS9cUKiPAqilwsq5Lxl712yMxCCVE8GEcvAbQvLD+l1uYA==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=LiQBQ0HO;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=LiQBQ0HO;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.113
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023113.outbound.protection.outlook.com [52.101.72.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25796606A68F;
	Wed, 30 Dec 2026 14:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25796606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=LiQBQ0HO;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=LiQBQ0HO
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=gSTTxkZ6jxmkazncSzALq5ff3ynCpbtm5gbVuXL9wyv60ulsmXdRKKpdjmC2pu7c6xnSZaDQnoKg3OFv03S4o6jtM2WMhFa58oSRY7KvAzrn9nBX/kYHXXGQnJ8MuUjeYHCXEHLSVA3+oenr3kixn9hnNYAyYOW2mYJ1VfemGQ+eKAj1cz2ThWsBGAtx5620ThWK+RXimXdRPfAt+DGpZuCwmmAo6xrFhbS9D/tEV3izJGzqqqNeKY+s1IEAODC8BU+Jwkweb7P5pII3Zu0cNcqsv7fjYN6uwmvIChRI1SW2zg19DuVEE4sJ7uo/h4wRJCb+zC/e4d+365ToLqIsBQ==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jWhCizfbmNTl/QtnpGZH+g7tj7wa4YlwQEbV4+rRaEo=;
 b=a3H3GeP7xYl0JxVT/m2l9jMHSSXORWiXegB+/rKn5ZTnYIni6inioXNJiglh7WmVqLrPaI/GDKwuFoHIfFbTEdkyHpYOqB32QRaMtgm8LRalvMiVKxRQ8NjvnUXUHIRrv5q7ZJfDeBOK920awcNi+XCmJ8x+oq+i5K4/ILQukInIhwmNgtKzAbS6hGVrpwhSWcvolb1plmHCZMZ1NAb5GAPcthi375s1pmRX2asqf7u7tOO1+JihJIIU6NyTURMzULvWyQ0YtN4H6QKhTLJmliJ+Z4vuTexECayDirlk6OtWkDjR2QJr816IYKHqLU0nwXJa7acMMvxowdxqVr8Ysg==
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
 bh=jWhCizfbmNTl/QtnpGZH+g7tj7wa4YlwQEbV4+rRaEo=;
 b=LiQBQ0HOFyK9R10brJMTrt9TIri3D4TGQLYfl+iqygCv/67nbZ924jDNsIzpO6P/Bi2Qe/aXDATCHGNYRnA1Oj/K2Wf8mfjXUwbTOOFIoK1xk3M0SdelLub9IhKDAWFA3POowNAPqGl+kxM7epsOEJ1XutSBweV9UqHtUXw/SsQd394h4QudHeKxloLOfGlluTum4XiEYtvu4OrY5gnYFY/Pgcp/Djhjhtxoqyj8D9yG8Y7yZ9yyW5kO/6U7peQl4RMLe3f/cEg8FkRuzvl1Rs2CA8R5fm4tTjgdrJtt6OjAH0wGB5zx+fnLhxFNuJL+QiC/a4fRS0TJxDJAqnDkEQ==
Received: from VI1PR06CA0181.eurprd06.prod.outlook.com (2603:10a6:803:c8::38)
 by DB9PR04MB8316.eurprd04.prod.outlook.com (2603:10a6:10:246::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 14:16:49 +0000
Received: from ZR1PEPF0000E6B5.eurprd07.prod.outlook.com
 (2603:10a6:803:c8:cafe::12) by VI1PR06CA0181.outlook.office365.com
 (2603:10a6:803:c8::38) with Microsoft SMTP Server (version=TLS1_3,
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
 ZR1PEPF0000E6B5.mail.protection.outlook.com (10.167.241.68) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8
 via Frontend Transport; Wed, 30 Dec 2026 14:16:47 +0000
Received: from emails-5102185-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-228.eu-west-1.compute.internal [10.20.5.228])
	by mta-outgoing-dlp-571-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 04C947F023;
	Wed, 30 Dec 2026 14:16:47 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798640206;
 b=aNA5dWYkGsFrBWVUoLxXFgchtZYDF1D9R2bHtBoZvhO14x9xAPTguse02Y/hyVnQ6OeMZ
 x1yj9PwkB0S4eIPGSOQ3gs5utrMo/TkBP05QX/s3MeJMJzvzplIvy7fhCE/xJkZJUoPfCb3
 Nlrn6LJQcR2O+1RjSDylwje9T7W752Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798640206; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=jWhCizfbmNTl/QtnpGZH+g7tj7wa4YlwQEbV4+rRaEo=;
 b=eNJeJ8TP08zwWnlJxRipwVArD1RyYNtFsKfZPcE85GuFmPCA37LSPVgm1/cJR4W/z0HFc
 lmUsNcxAx0hK2LID2JX+IZuAUcr5AcLYUvycrPquPQNbsS2r/0/fmFmVmVRw9pMFi075A1s
 dSZ7QZJQn5HZWjFyjTPys1xOgsEzZKY=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jWhCizfbmNTl/QtnpGZH+g7tj7wa4YlwQEbV4+rRaEo=;
 b=LiQBQ0HOFyK9R10brJMTrt9TIri3D4TGQLYfl+iqygCv/67nbZ924jDNsIzpO6P/Bi2Qe/aXDATCHGNYRnA1Oj/K2Wf8mfjXUwbTOOFIoK1xk3M0SdelLub9IhKDAWFA3POowNAPqGl+kxM7epsOEJ1XutSBweV9UqHtUXw/SsQd394h4QudHeKxloLOfGlluTum4XiEYtvu4OrY5gnYFY/Pgcp/Djhjhtxoqyj8D9yG8Y7yZ9yyW5kO/6U7peQl4RMLe3f/cEg8FkRuzvl1Rs2CA8R5fm4tTjgdrJtt6OjAH0wGB5zx+fnLhxFNuJL+QiC/a4fRS0TJxDJAqnDkEQ==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by GV2PR04MB12137.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 14:16:34 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 14:16:34 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Wed, 30 Dec 2026 15:16:28 +0100
Subject: [PATCH net v3 04/11] dpaa2-eth: Stop the MAC before disconnecting
 it at runtime
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-dpaa2-crashes-v3-4-fca80faac3cb@solid-run.com>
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
	MMZPR04MB400504:EE_|GV2PR04MB12137:EE_|ZR1PEPF0000E6B5:EE_|DB9PR04MB8316:EE_
client-request-id: a9d67aa2-531d-44e2-bdef-ec53d339c18f
request-id: dc3303da-d30c-417c-511a-08df667f826c
X-MS-Office365-Filtering-Correlation-Id: 73b6882e-6886-44d7-fa3b-08df667f8a27
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|7416014|52116014|376014|10070799003|261223233116899003|23010399003|1800799024|366016|56012099006|921020|22082099003|18002099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 qEuKqlujpWqp+cy9Je78+AmtFDJcD1FEwduOf/NMr7NCrK9kg/qXs79lOtRL1i9I4+FaaPMT0wSFjG71j/UJMPMbR02UMBCIcHFdyaVqdBXOyKLLBazJSbBBmSKQdHwD5SdSS4mtAhAxUWqkPX33U3M6Z8P6DtUk4aEPn5eOH6wUxQrEVi1NimBHbt+2ih1E5q1mYYF81wjUGXgjT43wmPn858Ss5jFMzme/SS3WCbl2aECV6+nhFOlVtJ7TpFVgTf9mt2Lcu5EyRncRaE/kEW6kSsj7HUdvJejua8IkXeLJCx6yEtt9bYyGz2nFhRenvUOfw8ftytHNxy6P/azwUzUVS7XcUsq+brE0LPs9ku4xA1gu1nSiaafuAAuI205MvX6W/tn//vyDTFdJdLLLT8lnmiCze6/sawe/prDmKgE5v1PHmeMnXYmkS/kR/CTDIR2Toa9yirmE9J8mM4DAevNqp+M5dofkM0hwxgOEoglkK2Sz3EW1GiRfgjefoYeNkl8D5nzFvDeK8yidNvpDjwbRhvoLvrs2Cn+VNDTGP+FI3pt0xJ7QfebhEJLlVZEwgHhOqbLKMHAole3SJzPxCAdlgaEVdYJdoiQBRIqv9dcPBeFlM/TU3gOZYWsYVIjJNezZYB0gAImd1pJO/oXdeuD8MR9BkM8mMRhr9IBj6ftnDc+exTP0OEK0hBL9VhY8Os5vgG/jOz+KayNlwbjYvQ==
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(52116014)(376014)(10070799003)(261223233116899003)(23010399003)(1800799024)(366016)(56012099006)(921020)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 cHrTJB/M9RYFari4xvZrsjnrFKpjd3OYpzVm+jYUNpdvRIssTGkX7SUGZqrie9oFVkhNplBAhvCXpyfZ2QAmnWg+5xoaJQy5yDMv9Rhd2awZTAboFj2RR37AdDwOmBvblSLOQhgzoy+4XQqYb4QKXpuWIFlUGMsxm9MsQWqMN94hjyLO2LQtTE8j/2reYOw21ttq1i3S8FdDBTBpltGRq9VALar1jz6qzV5vR+JcfGOa3+MKzrdAUpEcn/sYhg1doLA44Wdja37lX5TjSRbFTUdSqBGuzp6psrZE7Wj56Sy/PinBhcSgU1gtUc4iuXsIyYskCbjzOqPn5+ppGgN/ug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12137
X-CLOUD-SEC-AV-UUID: fa5cb3f86e5c45ce859eb4d53a8c1a8d:solidrun,office365_emails,sent,inline:68ce1f119901bf6805c4595a8e2a14cb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sn9cYD0Avo1v5vj0ae7miJgtgGwmPAwkTjXcE0JDA9tyDJlUIY17BehjLmPzc08f7uehgS/kpeSUbbuALCRDD5FFgjFIXfawAhft0VNIAk6wHnai6ade1NWJ5OlaXHu291pTP5457w+BWGjJ9ldlC9ZEAStFbhbyMSGrVAjm9NZA8lerplpOPcEMl6jFdPGqZvOi3snc0fMX0igE6f2S+1Sf2nr9WMMq1xHbklavFznBqo+SpcdTiIwhz0xKWdXLMb3AFC2saL58mTOe0fNXZBX4EIwHg+8d+V5Y2CYLzpCNQtVSHkvikCXlQDh74KgEgf/dWjHW3Ag37q7tentb/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jWhCizfbmNTl/QtnpGZH+g7tj7wa4YlwQEbV4+rRaEo=;
 b=GNFKnnm7RkfM/l3Rz0ehyIlQ9b1u7AS+9cU3PzmYwy/N8DarHk/qhQT/YP4a9zXKAFZxjn673zdTe4Uf3htFvP9ZYa2Q4EWDhec7vEEx55S8gbEwLdz05isx4DFVxiXRaI4RdSn3L0tNXP2JRAcgXa9F+77i6M6FY+g0LCtUTEplnCzTFRvMG+4hG+IvM8I4rc1C/Q/gqHbG1WRh8Pd0lkK7oYRCWD0diATWHkWMy/uS8Mqu53iBfkCFc2P9wglGW/nl0NBOd/BXJqUiTmNUwHlMCuc79aFBfbwjP6CRB0aItAb+sfEVCrROUOX6YTBizkAI5LP+BxhuCs9SCNIy3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000E6B5.eurprd07.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	dc3303da-d30c-417c-511a-08df667f826c
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|261223233116899003|1800799024|23010399003|14060799003|7416014|376014|82310400026|35042699022|18002099003|22082099003|921020|10067099003|261026140227099003|261009223027099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	xldrqR+UOrTR0AGJrU0e/Jn0+7HDIy1lx1BJZjb6BC/R77jni15XeramiXnDjh3g2pkRTQ/znkz/EItzIGPXOrQvHYiiBZGaME0l8Pv+sne9hvhzxCuftcdLnuMFux2obmGOJD+x4Hf+mP0++hACixtsShGlWrbcAtEqRTaG9hA9TtZoNBLA+TkJkZ6asSEIfwYNAAXmCxOd2hrFc7SVsZqmONsTgaQ5C4kqnQp3geS4SfvScuaKxQtDKcgD67PjVt0T61BER4Z4Uz4Jirdrdj5hVLx77SfZHzraoImqWYlmyEck+MJQXYn93By7+SD8dOTI02cdQ39pgW4GYFHRWPSzk9U43z5dlJTnwuJlTJhjMSFaXDdE01WiE/m2bOWAGEV8dPcLj4EwK/SsNc2ofI+o+3PmypvBvT6VeBjA+TH875u4dzb/xHA71ALsOZaoxciTqqCxMhn2SRDvc6cDlOwa18s/W/wa+wh/Fr6DjzKGObI3g5v14GTI5QMDD4mnm8xIClPB+uvFfnQdCfXBzyx/at1CmJsNEyn0v/sO+/IdfZMBbNZgth1kM3SQnKW0K4cSjmlX7lXe5nODdB7gjQDSdCzkEGK9ruFpKbhIYGUtEif1N4vjwJF/KYUVCFt90VXEAdA1dguiV/DiF8mlWbOQI6z3tT4bPMO5fE0t7qPXubQhga+nGo+RCEbIrVjk/98TYXOv4W5VUmuBchZJIqfklfbrVIwEUKTqTf70O0vq/XQBMyBVXrlQtJoDtd8f
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(36860700016)(261223233116899003)(1800799024)(23010399003)(14060799003)(7416014)(376014)(82310400026)(35042699022)(18002099003)(22082099003)(921020)(10067099003)(261026140227099003)(261009223027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261028144727099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+iKELREwB3/tZ40YG5jd4fq+3iVa06Ud5cG1kuL/ceK1dCxmgFvWn5inT66Pn1RMyjgy6sPYy5BM+pPQsG7hmq0S8wHUIADwmjvy5Sbs1hv4dekBry/ZQDeJfV5AL3Sko1UciqyqgZT6lGjp6GinzyqtN8OAP2evLUzLexeamA3Rcg9JJT4ujHFknzCXpB7eHXg8VW77lhdCGLabKBFzVREnJX1HwACoMzBpvmlyOA65uLDy+jtH7gJYTd7DCubAj0qDFb+9aNuYvuX/TGCFpIpA85+ct6COHv9xI6LbVhGkhY40vLgPp0an0xvvB/KoKFMsDLikQ7MZgNVR/w5omrP+FfYwSEeUuxrEOnmPsOFiMlPY7GFp34nLSCLLEUVJn+7NMlSDjZtXSCJcZ1NFp7m1lb3qFDzZH+u172OqsTZt0L+V6zUqERyMajpQNPjE
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 14:16:47.3371
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 73b6882e-6886-44d7-fa3b-08df667f8a27
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B5.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8316

The "endpoint changed" IRQ handler connects and disconnects the MAC
without regard to the state of the netdev. dpaa2_mac_start() and
dpaa2_mac_stop() are only called from the open and stop callbacks.

When the MAC is disconnected while the netdev is up, phylink_destroy()
frees a phylink that was never stopped, with its link poll timer still
armed, and the SerDes phy is never powered off. A MAC connected while
the netdev is up is never started.

Stop the MAC before disconnecting it, and start it after connecting it,
if the netdev is running.

Hold the RTNL lock while setting or clearing priv->mac and starting or
stopping the MAC. This serializes against ndo_open() and ndo_stop(),
which run under RTNL. dpaa2_mac_start() and dpaa2_mac_stop() must also
be called under RTNL.

phylink only manages the carrier, while the TX queues are started and
stopped along with the link state reported by firmware. Restart the TX
queues before starting the MAC, on connect and in the open callback, as
they may have been stopped while the link state was not managed by
phylink. Without this a netdev that was up without a MAC has carrier
but does not transmit once a MAC is connected.

dpaa2_mac_stop() turned the carrier off, stop TX queues and clear the
cached link state, so that the next link up reported by firmware is not
ignored. Then read the link state from firmware, so that the carrier
does not depend on a later link event.

Fixes: 719479230893 ("dpaa2-eth: add MAC/PHY support through phylink")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 27 +++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index bd8ebcd901633..e2ecf3d227749 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -2215,8 +2215,10 @@ static int dpaa2_eth_open(struct net_device *net_dev)
 		goto enable_err;
 	}
 
-	if (dpaa2_eth_is_type_phy(priv))
+	if (dpaa2_eth_is_type_phy(priv)) {
+		netif_tx_start_all_queues(net_dev);
 		dpaa2_mac_start(priv->mac);
+	}
 
 	mutex_unlock(&priv->mac_lock);
 
@@ -4705,10 +4707,17 @@ static int dpaa2_eth_connect_mac(struct dpaa2_eth_priv *priv)
 		}
 	}
 
+	rtnl_lock();
 	mutex_lock(&priv->mac_lock);
 	priv->mac = mac;
 	mutex_unlock(&priv->mac_lock);
 
+	if (dpaa2_mac_is_type_phy(mac) && netif_running(priv->net_dev)) {
+		netif_tx_start_all_queues(priv->net_dev);
+		dpaa2_mac_start(mac);
+	}
+	rtnl_unlock();
+
 	return 0;
 
 err_close_mac:
@@ -4724,11 +4733,21 @@ static void dpaa2_eth_disconnect_mac(struct dpaa2_eth_priv *priv)
 {
 	struct dpaa2_mac *mac;
 
+	rtnl_lock();
 	mutex_lock(&priv->mac_lock);
 	mac = priv->mac;
 	priv->mac = NULL;
 	mutex_unlock(&priv->mac_lock);
 
+	if (dpaa2_mac_is_type_phy(mac) && netif_running(priv->net_dev)) {
+		dpaa2_mac_stop(mac);
+
+		/* dpaa2_mac_stop() turned the carrier off, stop TX queues */
+		netif_tx_stop_all_queues(priv->net_dev);
+		priv->link_state.up = 0;
+	}
+	rtnl_unlock();
+
 	if (!mac)
 		return;
 
@@ -4769,10 +4788,12 @@ static irqreturn_t dpni_irq0_handler_thread(int irq_num, void *arg)
 		 * so we are not racing with anyone.
 		 */
 		had_mac = !!priv->mac;
-		if (had_mac)
+		if (had_mac) {
 			dpaa2_eth_disconnect_mac(priv);
-		else
+			dpaa2_eth_link_state_update(priv);
+		} else {
 			dpaa2_eth_connect_mac(priv);
+		}
 
 		dpaa2_eth_dl_port_check(priv);
 	}

-- 
2.53.1

