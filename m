Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796706243;
	b=iSVoe5G8XvKrQtt7MZzgr262mU1ZOs7RYQ9cl4PkQBYHRSiiImCeESNXSrRSxf0ekOGG
	 cepY81H9H7se4FHQ4E0NRYoOPA6+ESus2y1WnxBoxvHDCUuZedm7pCXeNDekjnXpUH47p
	 QKxYVgXUHRJ9H/bmevK+yZb3VuV6TB3rHYSqRp2NYJ5kTgs3DKa9c8Y2DZ0SG49B1jYdc
	 wqW1dPtJNzQjFDIIUn1zesdrpkmOdLbsRV/cyt1ZDYEw4snHsX32FwBTbLKUrHzpcN+j8
	 qnqwn5GfPcQFjXctAb/42fVFEyK0kFxnlg1oHpLPQ6rR20OtDPnoziz9FGFUROoNvdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:In-Reply-To:
	 References:Subject:Message-ID:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zP8zwqXsJPM4gZIf6+oVGNXEyZhRvEhoRC4ZvErbMc0=;
	b=WJpecHVv6Fp7wwomEJz6CZtVdWAHuGRyV4E1q2Q7gGmkADoodECnzCoDuVNvzo21W3g7
	 pv7bXDuj3X0cQBwOMCm79bkCdfIo7kXEK9oguJEC1aTisy2DNr6Tj1+B7CT25oeE32h4I
	 EQlWYPbCSvcHySdXMb7K5INfuIFlWtmpAtBp2/ToT57UvijO+KrY79yaxMWqHx2RzA19o
	 hv28YmVAKvTMYv6h0vhSTHpzZ9TinKrRqDi87tQDc8u9HG0E49SHZxX2WyzxFfvnd7myI
	 qOjlUJH7cS6DfJAcgJI79CTMQcHGnEPn95i0O3iAl6qJrd8KpCiO95tODRxyJECDgbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Lg5C0pyn;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=rN2JgOgP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5B1606A31D;
	Tue,  8 Dec 2026 05:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Lg5C0pyn;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=rN2JgOgP
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B81WgEh1524136;
	Mon, 7 Dec 2026 23:03:56 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=zP8zwqXsJPM4gZIf6+oVGNXEyZhRvEhoRC4ZvErbM
	c0=; b=Lg5C0pynhQ+CovftFxS96Mwq9PCL+o89aTgBNa/koFcbcnhuHaWL4a8yI
	kYDZqT+PMFMnjVaTXqZb847OV+7npKxvDnxsB/lC8poWwgn7XIPLtb5iOj3HITHR
	OLP18hXV5tlKol4eFLHZ5OpOdRCdfWRV/nbLpihrYgo9GCapDpmrGzaIo0k0jGR4
	A/jJV/be3KJiVRltKI/BmPC2T+kq0LkTEA5cJjXTRrye/JIO0HhzVS9kEQ4pzZIA
	kXoN9i3LCkwR8kaa0zSkChjQcnJiEWQgsPbKfNZPkvxxPaVWs+Y2r/g37Us1Y76c
	POpChSNAJNqKOoVrn0oizPV0k/9Eg==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013068.outbound.protection.outlook.com [40.93.196.68])
	by m0380145.ppops.net (PPS) with ESMTPS id 4je8aw8t2t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 23:03:55 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t72BlgtcwNQFOu7oWalrWbMcn6F1ta3ku8a6kKaCizdBZVuXQGByf9f8RyWD+336M5ize4+iE5ZSjBR4A8BPaQu69wH7IZPOwiEjAVfTuxZtrH3tUszv+R6ZsJwHfbHCcj6oXeaV94yibsrJT/e4Sla6bh9ZRE+UHtr/VwuradSh9faJGC6HCTM0T3GcQMnWlcwmHiyvSiGauVZWmcWIb7ISHrBTi1TeH9Z5wobFtUXUYiIjDwD5nOwHD7jEkVYwxMzTEZXP7mBuOwTMcJyUjvUSNHKDj5kYRG53Dwcb0j1ayA/QliyVXLIxOLxscTAzQe5AKCxDJTgvNFSyo5dWig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zP8zwqXsJPM4gZIf6+oVGNXEyZhRvEhoRC4ZvErbMc0=;
 b=iUqo/it4rGJcxdJs0WsJZ+nK066/KwRBxaeWn8LIzgCImZ0EzjBbv+mKGRELxc3LyYHHnJxRwQDiEFRV71pbclOCUbahnTXoB8CE5LfPlaOg2UTsIvnRHtTdd5mZD/ue9lbu5sXBGjvc9245tW2hMFsOcaxRhgVakiVDXwt4SxrfiGcNEEXM9x3isXuAtDqXNC44LcGOZY+PnV1BTHvDFe6DoLT17sBNYzQjGayWWne9xJPfrMkiAv+ZxEmXTsApHn/AKL5zGWWUCrZVjJwNDTNDDFtu7gfWQYdsNpqguoYexYyFX7FhVOuUmXelgsxkxUTCOHrjvzzmN7djC4tOzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=pengutronix.de smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zP8zwqXsJPM4gZIf6+oVGNXEyZhRvEhoRC4ZvErbMc0=;
 b=rN2JgOgPrDiYTSohvuZ5hE3DQp+giyyiQcx2lSrq10KioWB/INQoGg81iQdpHAs5iROV4SpxLdLkotUQUNTavDJOjLO7BmYQ5nMbdVZNaD7CXBgCwDr9GBFhERKtP31WB+e+Azwn+mKZabNlUQlpH2OluvbLOyqLGngH2p9tGQ0=
Received: from SJ0PR03CA0334.namprd03.prod.outlook.com (2603:10b6:a03:39c::9)
 by DM4PR10MB6110.namprd10.prod.outlook.com (2603:10b6:8:8b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 05:03:44 +0000
Received: from CO1PEPF00018869.namprd03.prod.outlook.com
 (2603:10b6:a03:39c:cafe::5b) by SJ0PR03CA0334.outlook.office365.com
 (2603:10b6:a03:39c::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 05:03:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CO1PEPF00018869.mail.protection.outlook.com (10.167.249.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 05:03:12 +0000
Received: from DFLE210.ent.ti.com (10.64.6.68) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 23:02:15 -0600
Received: from DFLE211.ent.ti.com (10.64.6.69) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 23:02:14 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 23:02:14 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B852AAF418584;
	Mon, 7 Dec 2026 23:02:11 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: Nishanth Menon <nm@ti.com>, Tero Kristo <kristo@kernel.org>,
        Rob Herring
	<robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
	<conor+dt@kernel.org>,
        Robert Nelson <robertcnelson@gmail.com>, Dhruva Gole
	<d-gole@ti.com>,
        Andrew Davis <afd@ti.com>, Freimut Diener
	<f.diener@pengutronix.de>
CC: Pengutronix Kernel Team <kernel@pengutronix.de>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261126-beagleplay-eeprom-supply-v1-1-19c543de6ab5@pengutronix.de>
References: <20261126-beagleplay-eeprom-supply-v1-1-19c543de6ab5@pengutronix.de>
Subject: Re: [PATCH] arm64: dts: ti: k3-am625-beagleplay: Add EEPROM supply
Message-ID: <179670612940.717138.7707629212405095539.b4-ty@b4>
Date: Tue, 8 Dec 2026 10:32:09 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16-dev
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018869:EE_|DM4PR10MB6110:EE_
X-MS-Office365-Filtering-Correlation-Id: 91c92565-8745-404c-c2ef-08df54e88fb9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|36860700016|23010399003|82310400026|56012099006|261022105027099003|261009223027099003|10067099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|22082099003|18002099003|13003099007;
X-Microsoft-Antispam-Message-Info:
	KVuYLwWbTQJxxY8dS/ov6G0jGwZXkFVtToyyc+RY2rzFzMU7Rv8mFiquAcKtcWZO2rcppjVzuOw8/EyZcOiWKE0isWrTdRlActqqLlxHzpc+VxpnD0AHraeChDzmHn+2UfMQZgI8d8ym5hotXQspIyeHMmv4tD3KKSTDh1cHOsFUjADdjHeWIJvpFRDqVnxU3I2QdK435j9Nk+TeBPfCl621wZ3d/ZNoA6wfgWhIaYPCL6W9MvJuq3Cb9gYs5kuBsyiAK996Q1LRPD0d9HPadGm0/weF5P7TOxjoi/m14//YJv6OsupwsEGiHVVP23BxCbfco3IAq9aAzVKMW2mqwdofcqL9KuK9r8FCSpK6/4GU08FF59xeix20FFBSpfFdaWnJcldo2Xqa+sz3662Nw9XhvuvG8M6brxWmm6qbN/lSFTonJh3Z28EOGdG05AjG39z4SIvc2U4+rWbugce5mVJyP/4uPxjYZg2y7XPmswqoX1O9FedVXfNZUb2pMndw5cNf2xodNKbVBrapMe7h2a9F5E0cbWL2Fjb3SR46yJ1hTV9l+iDdK87AtIK6/7ZLgg7iDDCshx2vgH2ncz76zK2YlOqWqpK8XIOnCvJSEfsN1ePmc/aH1KzZT3Ab3zG+ZtrLLxfQHdFkKhVrPMJfsQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(36860700016)(23010399003)(82310400026)(56012099006)(261022105027099003)(261009223027099003)(10067099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(22082099003)(18002099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	07XEsaP+0X69w6BkxOHrbufzoWmIUtXgtyc/XN1QjyZbUSFtVAr2bE203Ww2B6LXVyN7oEnWE/tjyvcjkO9Lv5O9+i8/De8Q5GftIy+bYDgnEwP5P5mYQbXPX66bIvPbbaACLrgPy4lgXrKeS4rgkGKOgT4psv+9FF2c0kViGUoS1g5b/49zMsZbXE6sIu/zWC4Se62RoWw9FysjRpYn54hW/cBbLtTLtA05eS+587K+k6kocoD8fmAYCkRECTk16QG38P/yhn+rlWTUr54HqdP0Kvtv4GYdhb08cUtBe2vml5XWt//ckKHIrlrAxLOWXymp3+D8ws58u3NV9XfO6Bv4h18oeM5k4DlDi80/6j1PgzvYwQXaywnHH1nKTAHhJGiserfmqQ9cpysHRVu6kKvtG86lPkeKAJ2pD58ofYQGP6DWAljfhcXir7iv1Rbj
X-Exchange-RoutingPolicyChecked:
	HUYNR9qkodoOfC/xoztt2Z2+9CGTBcaalmJ2aLRGeqx/zn9nUA6930ez2RBxLO5mZgnMnD5e13S6Yv4Ma2aSFgaZ657dXB8q37LtCbxAtSZBJrb2uBO4Aew9v34ECYlAUF5R8NCSNbzrLrcl4WwFNDgsfQsA9aJd3MexrAK9zsFUR6kAyuVW1fgkZIZQAuKWQLQDOymRmYO6QXcD463cx/hwuImq1Ff75eu5s1k3jVncE9amTplwqqp5xL2LmVYw1yvilw+nZn8ZEgMZsg4GQ26Iz7zAmSpXCFsfN3IPZGqHWedtw66ggvOKpomlncjfk0PpVbYPUPnAMmu+mJxMPw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:03:12.8974
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 91c92565-8745-404c-c2ef-08df54e88fb9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018869.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6110
X-Proofpoint-GUID: CJEjkdi8W6H2YzfwxI88qBex5T3eGVlA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOSBTYWx0ZWRfX6wLLxeWxArjE
 +xoGL9N6yTcjOMnHhW7ILFluVqGH1E3o83uLgToePTMnmOPKcDebrtv+eVRCovn6LHymA0wsSgs
 nklw9cRYQndZskwu/eGsow707gcD7BUJGM/WNtSGE1vkdys3UUsijFXv4voAFUqy2e6zEuQIJqg
 c2T6kDHYq2AmJwASvX4DjxV5qxTwMPRhqiA+QT9LVii3OJ2sQnqhOarMG2R8E40M5KB38MNW3Wz
 GwOC2cTiD39CCRhuY/v3PKauadk2IuFSknvUZRX+qSDt5Wl7ooNXNH8tLS0vKUoMu1+RZanC6Il
 k6TOL9h6CtdOsmuV7zO6jPook4GmJBwlAAPQuy72uBLnkRAGMJMOIs3xN4xjLbf6EHmxFCCqLSg
 4HApDQuvs7XHIFOWJ2n5VLmFbd/9fZjSYjkbu3A3xWYW+SRItVpbAVhZXWiH8L5J30No0tSt4Hy
 dGt89ldtXPGYMF09lOg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOSBTYWx0ZWRfX3aZHEztUuDZI
 2PcsCPVXWEbQDXDih0CVs0QlNdS/AnTN/BXaHSff5ll/drraD6tA1bu6A5SN7uwsrZfD+jISh2S
 XujAnDg8b+sUQWYVe1hjK2rYZtT7ccM=
X-Authority-Analysis: v=2.4 cv=NIBAaE6g c=1 sm=1 tr=0 ts=6b178fbb cx=c_pps
 a=0JRlrhwbVVPmsaj0kffiDg==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=VwQbUJbxAAAA:8 a=o1kACPpZKAZCWsj7fAYA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: CJEjkdi8W6H2YzfwxI88qBex5T3eGVlA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080019

Hi Freimut Diener,

On Thu, 26 Nov 2026 09:13:28 +0100, Freimut Diener wrote:
> arm64: dts: ti: k3-am625-beagleplay: Add EEPROM supply

I have applied the following to branch ti-k3-dts-next on [1].
Thank you!

[1/1] arm64: dts: ti: k3-am625-beagleplay: Add EEPROM supply
      commit: 1f89dbb58b3c36595d4ea10054275b54d457ccd3

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent up the chain during
the next merge window (or sooner if it is a relevant bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git
--
Vignesh


