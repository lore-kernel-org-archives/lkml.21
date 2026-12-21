Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841998;
	b=vdcrpkCMtFZmrHvwK+MCjily/UdA5xNxn6orlt4ZVwbksUFeybB6isl9SahnzllMFgCS
	 B+urn2elbPquWJ9lr4hYn0onrvL53cp5riUudoqrne0iSqEbDFx/bVMYx8y2DRQ1MOb0f
	 LWGWK/+ypy0/V3shEb43Nfy6debXD/Gw0K9pBQSzHjenD6Fd9x6vJYaZuwqNVSsjeHxL7
	 JsJYH+kUHr2BSHsYye8K/tI0sz7r2uUJHjHoufpk6AOXFddQ/IcmxZaAPRbh2LdbmHPv6
	 uR8Igg7N06TQfQxlGhGyliA90YKOjoMwvxGgui00cHpndwOQK1VLXICov91yFxFGW6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841998;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LYdClvCeEfIqzZcORXc6NoOYiwecZh2rk9dPIYlTaDs=;
	b=fbQPEa0v0diP8jtV1Me8V15HFE4if62iEhYjvMyXuCP18nw/kvdwYrh/JdSylniUZSUk
	 EhQqTaWKLbWF/WAJIHpIwYIUHs1ycE4/3mg1WMR0EH+N8PoEA8mVi+rMBnowxgOSG6cTz
	 s5cmqsogzI4khDOH1wx7BLmHrEP7H6DTaO9wttw5StED2c9wv5RAKRX14W20b100wZ/Oa
	 AyopfaGZa4iTBkK7CQfB6CMvLZSKAomVdbt+Csh/Vxe9Md+k4JxeMyd9Ipzo9PlJzIeha
	 ASqjSPSezHK/x4jHiMc2EhVXE7LgBei3KDPejmyYqSsiXO1VZb5DbTdnveAD0joIAeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=g+T3h+G1;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=YKOJvRfE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE8E606A336;
	Mon, 21 Dec 2026 08:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE8E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=g+T3h+G1;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=YKOJvRfE
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7oiBU4047506;
	Mon, 21 Dec 2026 02:32:45 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=LYdClvCeEfIqz
	ZcORXc6NoOYiwecZh2rk9dPIYlTaDs=; b=g+T3h+G1PgYl/jFFuxRE6bZcjuOkv
	m2me/O6oxQ84U+UYXn5N4YhTDBwZoMJO4xy4rAARE9SymmoNugwnzmRmcy2fvx9U
	GL/x79Vlv8siP+ltu0BKH03Us8wUL86Eh+wBw3ajsc7XGmcJlNaAhBBEh4VV/JAV
	zolbIJTKLbBfn4+7vJilOZ0AHfSGbh1DXocVpCefyaocUXMR7SDGrszOdsr44YoL
	SJswKXXwkSqwhk9rgUYLv38TBSGmHEhhY1o6BKS0BlGWwDHIGOJRgWCA0Pbxx5Pg
	wU55q0fcNCjJGczwlRKEYhDHE+e8zBFOrMzRF1d2vWaoKnY26VQkFv6Ng==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010003.outbound.protection.outlook.com [40.93.198.3])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jp9xqv9ud-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 02:32:45 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KNijc8U4/9wylZxSxi38NQm1/X/b6cV/MsOJJXPb3ZkmGS+dHIzSPc89f/jFjBkh8witzmNRIYdCqvjmOzkXp28L9x8/ZD8YDQi+3gCCndotCBRlp0rslgWaDI3SBKT9SYzj2zfdHE9FRYkiBrMnnaQRvS6lrcdN7xfgiB49PxLNHIymsmP36lfPIWbWt/Ie6lTg3+1hTcU+7ndIAyk6LIiICf/3KmaOGCPaklfetzPKMIpsZPwbB13SZzqFwPnMj+0qyYnYK5VzaVC1Fr1W32KsBBDzZtiNAUJPP0nHSQqzt5krti99rq2+Or/bfbk6GgSuxyKlOPcNpwBFt9Ee2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LYdClvCeEfIqzZcORXc6NoOYiwecZh2rk9dPIYlTaDs=;
 b=CErDYyoMt3mUbULhLbeJrCAdlWeAfhj0XFdMSayzsb3BU0YEmm5AIHvFaKMtVKyT82LYaA51+PvqmQk0Gc1SQSujVjn9jGHDfnIN0NeCzO/c5fSLfgS/qAs9VUkVUgEFHNAEk8FXSHIV5KFweOnT7UACZwhJmelZDmnKkvje4BUiPD+CB0IB+WQ2jv85R39k6mgcchLXMPFuqIizB0ZhnMdkkH8CM7gnYoLsKyE+GXx+Hx+N/3HY6MptsVjew6ZnTYLu6OCWGCVWWrSL9rF4rhgGDxipoQlYgeMTQmZP8JMaYT3uazXBSf52RZ1L+6YZwasisuoZUIKdlRp209XqPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lunn.ch smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LYdClvCeEfIqzZcORXc6NoOYiwecZh2rk9dPIYlTaDs=;
 b=YKOJvRfEq/I7EJiHBhREu4aHzGDZtDWBwfGER3uValV/xmGwGUyWAHtaP5fxgWRxUd3rZLBXE3JLJnN1f9u7qJPckOXv+fVnwbHNXfjg93giogg6jhnUbf0ECNLCpifLJ49YRj0ziZbOTperkjt0/6nBCkygJMqfA6iCe0gku5Y=
Received: from PH7P221CA0074.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:328::16)
 by LV1PR10MB687211.namprd10.prod.outlook.com (2603:10b6:408:505::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 08:32:43 +0000
Received: from PH3PEPF0005961C.namprd05.prod.outlook.com
 (2603:10b6:510:328:cafe::a3) by PH7P221CA0074.outlook.office365.com
 (2603:10b6:510:328::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 08:32:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 PH3PEPF0005961C.mail.protection.outlook.com (10.167.243.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 08:32:42 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 21 Dec
 2026 02:32:24 -0600
Received: from abinash.dhcp.ti.com (172.24.231.189) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 21 Dec
 2026 02:32:19 -0600
From: Abinash Ray <a-ray2@ti.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
	<davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Nishanth Menon
	<nm@ti.com>,
        Santosh Shilimkar <ssantosh@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <s-vadapalli@ti.com>,
        <u-kumar1@ti.com>, <srk@ti.com>, <danishanwar@ti.com>,
        Abinash Ray
	<a-ray2@ti.com>
Subject: [PATCH net-next 0/2] net: ethernet: ti: am65-cpsw: make ring sizes configurable
Date: Mon, 21 Dec 2026 14:01:13 +0530
Message-ID: <20261221083115.2203565-1-a-ray2@ti.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: DLEE214.ent.ti.com (157.170.170.117) To DLEE201.ent.ti.com
 (157.170.170.76)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF0005961C:EE_|LV1PR10MB687211:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f9c4889-92ac-4c0d-b7c7-08df5f3cfaf2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|6133799003|18002099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	I7JhxbjJlF4SVToMLHcGNdXbVe4F8lsG9kbqaAcpsEclyIvrGTkjLFvUb3+zzKXHDkQNR3+FcOn+iOQE5bcOnEMYWODT22r4bbgnQOY2cEqyeeD1bMApE8dySYWxJp0lFkn2kJn674vUznnjIVn6/ZDZWUR+ZubS5/H4serLYbUvrqSLOHygY6RDuXSSH6vIrNqvNwMKD0/q/4NiValD5pS/dxLFJusiR0FVu2CuYe9UaYL22+K5MVXHjl7x7aBLLlXTjf8RUIigbte+9EG9uJVG9629sW5MUwBiPPvYxK71goesL29sojGVORcfbbzP3hGaRiCm0/P/ZeV4zTMu7T1ChohMJ/ZMs/W2nA0ubh7fV6vdhu6YoPEg7pN70cHuNTmhDyqnZjvtNwDoz6qbuJPifJZWxLVVmC9DjXyVWQpI7Pg5h12hraZiyjspup+PtS0lcmG1g3FZklJbOi04L2aCOr9n2DC7BuqHjmoqQfSz7m0mJJei2h/ID9Ne/wV/12rU/Ap1RtwtdVUSD/G5NMkquH6uK8Mmb/Mhk0ekpXheIbra9QmXPsi59h30HmQo2iLk2qKOqWsYZC5DBW5Dn5NxTCkkHpv0vKS4wUhtaXuebatSsfuQreyiBop3CfSYQS/6zsF46L6QneHqfJ3CYHBDgS5jB4k6wVpblqv9ZPM5/wfaoXSLo4Xbs3e6HikEmK+N/Xq9xKtjonUdHZgeNw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(6133799003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	F9r/y8CwFcFC5HQrPiB0JuPtuy2hzxxjuPnpgV2hh+SrBfVWUTvpcIyQmi1OdBBaPLQUbNCMq5SzkidoXVjwk6R3FwoFlU/wEiVwDzqf1gZqSG/0tgksBfaAk2FpY3yZjUkKNaHTqYHWxKzVaqY5Dxr8NWOggvAHmcK+kMonhVn1tBAmWezLlmDCTLYbjlxBVzPHsXYNa8dKqZq/6FTS2j6EKtnD+Y1s7LLLMotzp2TQ2b0Z0o70FB5F52HCRCkxPbO6Wm3q8JLqUtkQqwueVO2L2bU4H/ygn9smAbjr3I7Qd7SwFGB9QNo+VeW5yQc1Ub+KL2pSL/xIgkyaUxtpm6mbh7FLdna4LKy5s1JzDCAeIYA/XReZbQSM2Bcpynbfu0WTubePJU7ny45UDc3ktq8NlkP0uq8IqMTy+J7kPaJJLAThEKreQA00liVroDyl
X-Exchange-RoutingPolicyChecked:
	SVt18PqLaFSq2EV/PxI/KMNW59JJ3jVAn2jGwp/VdCSAMtY0FLbwMtrMKJ/yhBuwc3Gslx2iOgLR6iNWYGK4xf1nuEGwXW2PhGBseqtW6MDCN4qF+0lkOKyGXUy6m1qRxyj6fwXgY65fK6GCEtN1o/stZNQnwc8QRC4UN85DZcf+irHu3fNpBim5EZz9WetJCvQVITxkIoFIb4ZVPdUX7fVI8j3pi7utlyMpmu0LFpKQA0dETVcGsqnQynfZxISQ9FC+7BzqciICb+YAp3mf9WtTrrvkpvBIB9yAEpGVzk9Ky5ZtHmc/263okJVrabC2FiE4+VAuzqywM75VZeZ65Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:32:42.1739
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f9c4889-92ac-4c0d-b7c7-08df5f3cfaf2
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH3PEPF0005961C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR10MB687211
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX2fe7OBCM2IP5
 FdgVTIyUCchp4AWc/coM1+GMwl01A5SJUwFKx001Gqi1BpfNaqmn8vd86ASqP7/RawY4BrV825w
 7MkQIuvHBMzRTRTKOW/Fca3fEgS77+E=
X-Authority-Analysis: v=2.4 cv=dOwzC+Zb c=1 sm=1 tr=0 ts=6b28e42d cx=c_pps
 a=u8Zh/y5cvmLMdp3U04oolg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=fjz55Y-I6JgA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=AvR9eEe6ZJtPFetnQ_MA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX3JkvrCphEbRu
 /QtARpeKjUW3HI7wb35KDnpppmVaSV79y13U0xYy6SGaV2ZTkqztriH1a9rEAlsiiJ7HNr9P+FB
 /8OYcIrhq0f18J9MpskJzyxipbWV4zv2P00sw11D84PVtIckkiUm/MlGAHo419KqT8ktuyja2U+
 xejHr/B6o8ORzQN/wOoczNU1ugwTqySeaBWtwu9aOd0QJNGRUIHKvsKJA/hyp1yl40gW+nxkiux
 UWnr/YFuDENNssc+Ba6+1lRKtXaK3iBuVFtbHymk58lhcKuzW9PXNIRmuJSxLQw9AbzHo6KmKKl
 Ki4817JHrQRqVbKQa7PvyvCL+zOcwb/U8u5ANaRETeTpNGTaPGQaMk5iKreDOifnSWrYhzt/xPC
 Uq1JBBbDmtHr3fTlMlwzUK68QpwKC5VP+U0CR6kijQSmu8UMcObALQxSISWZU5LBCPVUglNtvaM
 G2Bp5BdAlyzIvCajphw==
X-Proofpoint-ORIG-GUID: m9ZnKcd_kUJ5EkWeBnilwmoGZEQCLwFi
X-Proofpoint-GUID: m9ZnKcd_kUJ5EkWeBnilwmoGZEQCLwFi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 clxscore=1011 suspectscore=0
 bulkscore=0 priorityscore=1501 impostorscore=0 adultscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210023

The am65-cpsw driver uses a fixed number of descriptors for its TX and
RX rings, and users have no way to change it. This series adds support
for setting the ring sizes with "ethtool -G". The default sizes are
unchanged.

Patch 1 moves the ring size masks from k3-ringacc.c to its header and
adds K3_RING_SIZE_MAX, the largest ring size that all K3 SoCs support.

Patch 2 implements .set_ringparam() in the am65-cpsw driver, with
maximum sizes that every K3 SoCs can support.

The DMA channels are shared by all interfaces, so the ring sizes can
be changed only when all interfaces are down. If the new rings cannot
be allocated, the driver goes back to the old sizes.

Abinash Ray (2):
  driver: soc: ti: k3-ringacc: expose maximum ring size common to all K3
    SoCs
  net: ethernet: ti: am65-cpsw: make ring sizes configurable via ethtool

 drivers/net/ethernet/ti/am65-cpsw-ethtool.c | 46 ++++++++++++++++--
 drivers/net/ethernet/ti/am65-cpsw-nuss.c    | 53 ++++++++++++++++++---
 drivers/net/ethernet/ti/am65-cpsw-nuss.h    | 12 +++++
 drivers/soc/ti/k3-ringacc.c                 |  3 --
 include/linux/soc/ti/k3-ringacc.h           |  8 ++++
 5 files changed, 109 insertions(+), 13 deletions(-)


base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
--
2.56.1

