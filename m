Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797342756;
	b=doPXndCRrX+xCc2EgIJ30Vjk9ZiEOuIxPFtzlhMHOOsHEUbmY+Ig5oI2qvMROinSrg/l
	 h4/QCOf5i8HeykgHH0V8ZD/xBaUmxrK+D6UkLurorFee4YFeIpu3mH74cI6+HSX95JaOs
	 CL2/7tc9i7euzktHPCBJ+fTv0ZkH68mqWLyNpVU/7rgvLZS/AJX5arKqYZq7a0Ebq3GHo
	 EV3059ea145OuFsOMuieDaokzgD5np+HtHLlA2Tfjm2hGuqDogE33KOt/IOcQNQK6K1cI
	 nPyQlXvhOUPulg/RBUJwAC0hAAcfLZkuthbuqM90XJLdQ+Rk8w+9p72R5B6ZgXQE5vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vWOfb86IMIVQWwuxFu9oDVVnW/txgeteE+GQiC9V/7Q=;
	b=xR9OGuQ6WN7+yFtOkfN32aatNfiiExGj2TBnI3GZGKYVnvLSm0BP/Rz2AEchXcz697zK
	 73h6PDYllPLP8Pi9U9w0Sboyy0rabNw8X2CQRhXafeTzfKCQLHlb/WbEbiOCmST6npUgV
	 TRdwN5zxP6HWZiPMgaMjK7K1TWpDMj52OhFLYtMqfiUY84kysHtUme81NJQZUnkaAV/xe
	 byVfuIDbSqaUM/YZFWVgCavA8HErag2tPhIaowRbp6OrzmtVuGFD/uav67lXgh8960l4m
	 i8L+BBa1Vbg7qVL1w54qC9BXQkptgkZCJQSvK0bVKIku4wSNfhxi2MjOlXVhHXxvdTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="iO7g6u/3";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="i/Gt2ydl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FB4606A31D;
	Tue, 15 Dec 2026 13:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=iO7g6u/3;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=i/Gt2ydl
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1QYo760972;
	Tue, 15 Dec 2026 07:52:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=vWOfb86IMIVQWwuxFu9oDVVnW/txgeteE+GQiC9V/
	7Q=; b=iO7g6u/3A72S2tX9cCRY3heuvAqwExi3i850pMvcagPTLjGHHxcH/FAiV
	XfBNNdJUij9HEF/OTBRg+/KT3FeTgFs9D3UtGM8RIveZgKa7ozZtrfizKbCHlcGJ
	b8ca8KzvXzJpW43AS+TdFT8VWArggbYQdx7zc2HTDY6zkIhIIp9VVvOmxDxG/w4W
	tTqUKe4KVbceolO8Exa39zGqUQSjw0u9JoOUPwRu9cVSwNL0tTJHjg64Bar8sg7I
	N/XbdaldeI7Gyf5k673ObftD9XEm4tLmkOSn5ySnfaa5qmYUFdBw48El3zeTXw5Y
	4wEFr4TbgucyIUC5XeZMM5JwIe6ew==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012063.outbound.protection.outlook.com [52.101.53.63])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jjyr7t89w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:52:27 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EGAUcA7xnoa7GFWDrejZHiXepPcLJGB0PWBAzoW73dge2ZdtYlEaMSWnP+tKtv9Kkk9WTJT7UWf2TxitHGtBq8wh1Vsf0XtnTmDUGBVHxu9Ih2Jpk5L1zULvLHefLZwH5XqwY82nA3ktfxDdnPFa63Tut3Ci0oT6vTabetiot02VLbw8xFZ9M4N+1r9qc+2p5aZTPIvQc1ebAHBnvANwEK3f6G50B3EAQE4AcLkOGfvxbfiUKDJHZZ/3jVJ86HHGEplQ9xUcRVP2GMJXt1S/5+z4go5UzEvj2ST+LpH3DMy59mtqm64QuqyFVghCInK3lwAwmEdPQhyPwnnw9YP0Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vWOfb86IMIVQWwuxFu9oDVVnW/txgeteE+GQiC9V/7Q=;
 b=o7UsOfTyQuU3w1BzwiBiQCG3XVIWD+TMBwB4kAuI4NivFJbSr1AHHe8N7i8V2x/A+JMBkHF24jHjLAcEZtlPFqWTctOgLKO/giCX9tJHs55uIzTV7q+xlPEfRQq1AuAyKggzEc5xT+Rz8jaF5tXuH2L+CrJOQmf5b3LtNTx6XpPoZOGXLmHFvDrbBpPwxW/45mhUWMd5KN9hy24N5EHjiQ0+rYLehIM2Okg/uz6Uue8ybX87ZUgLtbljOazxsK918Zr3jhj7JFrE3tIbwaPbbHdDDlgFkSZ0iyPWPf/A4aMiWo6MgNGWVBl8MiIvCNl/DskqIIQnxpegHOUJFKccvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vWOfb86IMIVQWwuxFu9oDVVnW/txgeteE+GQiC9V/7Q=;
 b=i/Gt2ydlESGeYa7M7hpd57PgHXxVsne1rUa+lSsO2zvUVj29vWWAZmEeV6c0MoLN6ledxxjg35udL48azDtJ4S02+1Nh6U1WZbyxaJPOet5gDSz4Za60ad6rnMxcAmsVzeBMPA6xNv31oqvwvwPmdw4G5ViHRJ40ah7/mpKDKz0=
Received: from DM6PR01CA0026.prod.exchangelabs.com (2603:10b6:5:296::31) by
 PH7PR10MB5879.namprd10.prod.outlook.com (2603:10b6:510:130::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 13:52:24 +0000
Received: from DS2PEPF00007106.namprd05.prod.outlook.com
 (2603:10b6:5:296:cafe::7a) by DM6PR01CA0026.outlook.office365.com
 (2603:10b6:5:296::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 13:52:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 DS2PEPF00007106.mail.protection.outlook.com (10.167.23.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 13:52:24 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 07:51:58 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 07:51:58 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 07:51:58 -0600
Received: from moteen-ubuntu-desk.dhcp.ti.com (moteen-ubuntu-desk.dhcp.ti.com [10.24.50.20])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFDplQn2482685;
	Tue, 15 Dec 2026 07:51:53 -0600
From: Moteen Shah <m-shah@ti.com>
To: <conor+dt@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <nm@ti.com>, <ssantosh@kernel.org>
CC: <u-kumar1@ti.com>, <gehariprasath@ti.com>, <m-shah@ti.com>,
        <vigneshr@ti.com>, <afd@ti.com>, <a-limaye@ti.com>,
        <y-abhilashchandra@ti.com>, <johan@kernel.org>, <kees@kernel.org>,
        <jm@ti.com>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH v5 1/4] dt-bindings: soc: ti: Document the ti,tda54-mcu-scm-conf
Date: Tue, 15 Dec 2026 19:21:44 +0530
Message-ID: <20261215135147.1094419-2-m-shah@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215135147.1094419-1-m-shah@ti.com>
References: <20261215135147.1094419-1-m-shah@ti.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007106:EE_|PH7PR10MB5879:EE_
X-MS-Office365-Filtering-Correlation-Id: 27aa83f9-66a0-4abd-e12b-08df5ab2a5de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|6133799003|3023799007|13003099007|18002099003|22082099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IpwOFp+St4avf0VnJScubyhtCPH4XqPWO7S/Z465JsTBpaugTw+WhfH4qeoVA4UjchTq0hTaaTQXV1q+67P3Uc3QKeZ5FrLL6wBtm9n5kyVZxOC9XylOjQcocUcQje0X5A+8ops8S00ao+aOUKlO9irotQaJIIITLhkYPem4CtGdX2f2fd7W41fSZ0aBhQXCGbBrxHPp5j7ThZ/0OrUmUdMROZqQ5AR7LYqWJeRTzmhhptRvQOuhUmQKgVLK0Skov/vUXaQIQAWsXKUAwBpq00PPssmK4LlFaBx66gwbGXGvJRVaLcpusGhaP8XoBq5FjWzfVrFk+7J+DYUC143AzJYmeyjiRfN5SPISUNtWq4XluJQ+IoEAbfXtTrAVXMRopObZSPk3atM7JMijaVLK7VBZ3OtpYqs7E/0iDCss6m4B+ViNb7OtnIDimFrDk4s6I8/KnBT1DDIuUtVzfIz4xQIjIq9y4lI/Bw8DLBDZxjujJOkrB9kLEejFzVgmC9LTQrKa58iMz/h59NQiM5Fdh0LH1L8xBAE1zBZEkAayteql065UWxF0y+8mmnv1p66iojFtYclWh5oJ9QUqx6HnDMcfxhHbwvUaNal7SDSj8MC+pEZ2pKMvnyYhO51792Pvoy+YMQte+O5GSGFhIfxEPQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(6133799003)(3023799007)(13003099007)(18002099003)(22082099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OIBMElrLdJBYvCOUTzze+8pfMRE24GSLeMekmnnB8Q3M6j5ZROMwk5690/DyRGa7tmxnPlbBXvb9ap0XgzScf3qicd3AXNU6d9eO4M4N/ZI/s6tdjIQOnD87U4hIxmTmYISWg8ZRliGXLuuVm9H+CyuJt4QAIo89snIQkJUeb+ewJW99LXL46WOm1o/D685LBt6qjwGsGcXTDnahOoNW0zJra/begGMWe471ucyybvUHDwI/0BL+NShGqhVQsDbofofxwyqWWn5X3IXQo6NvCIlPHsNwKONqcQFcP1ZV806yyBd/AEU8V6n4wNqvqFLIZGFI8wc+E2qhrTeam3bwv0z7ykHeiMf7Ft00viixpqnBIpG9mANSyLlvE+BDsKmGOhGM4JqLDxTFoKcf4Bb76e4wZZCTh2Qnhq7zuVu+P385SRbiYLQgFXmfbsDkagqa
X-Exchange-RoutingPolicyChecked:
	i5t+CFNs/6X+MhoKeAUI0xxlaDBHAFyIz8Rid3Y4u7qHJtIHrFhtnnuSm5DGHOT1V6oIRmBsJNPOQvoK8NtslKheESGm8VAEHLpFz30VdvV6q/2x14Dg7+8Jv6q84dk1RB7cs2ZHgwFSTmTbXbl9LHGxJ9XFlf8qj23q2EBkHryKm4NMCo0FcHsllnh8z+ddGWC4xDXjO4Q/md5aasuV047MeaoPHlj0M9hzoolgJBofCq6CW5DOKrqqOvH7hh5XPJMW1Pp053IHD6L+XTkw3ExmMZ8M0qwF0oMsXzqoVE/C8kik0/ZJOdLmRAozKS5e9IsS76FkCBZ8hMMgOKFi9g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:52:24.2447
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 27aa83f9-66a0-4abd-e12b-08df5ab2a5de
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00007106.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB5879
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX3MbGfcTAsg30
 d1TZMirwUjXc37KmlknXyeu7ymxfMDWrnCei8CerAOKCb9MPKMAf+7gD86fo4+bwZUYuWZXLmCx
 VOTtaqSqupkoBbYHx7tl8h1OwKjy16cSM7ypYbgcLR0738hI6QE+vTXnU109p75mi1z8Y1Y5Y/8
 CxCrJ7LrT/noc3/fN98gDP7QTD9Nn992307cQuXOiazjNu16xQulPCM1xmJiRQQNIL+uFNXO/Jf
 ZVz5gEkxM3BR/DodPq8TBLwvtRqBFcv32nvfxL8RIHYbZcVqGQmDidhzupMvcsHl9fLgvRt723h
 hYcRImbOVkucCgmc+/qOeeeDIla5rJIYuxshP29yS2+Qck6lMiKU6lyX+Vnf2VobpqcPUHhU9QB
 jrfohF2r3Aq6xloYFHER4/ob9jZy61iqGFbRYQMSIgSVRzYaMM+OPtEOmb4Nt0aTi8CVQbs37BQ
 t9hMLPDPNgeItgWlt2g==
X-Authority-Analysis: v=2.4 cv=ZKNCCn7b c=1 sm=1 tr=0 ts=6b21461c cx=c_pps
 a=e6K3ZeJSw2wYQu/wAm/p+g==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=gEfo2CItAAAA:8 a=sozttTNsAAAA:8
 a=xBFRbQFm2MPXHlulFKgA:9 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: jk5JUDIArihLrXFVt-UbSnlj6twkT9Cp
X-Proofpoint-ORIG-GUID: jk5JUDIArihLrXFVt-UbSnlj6twkT9Cp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX9vbO5y2sspsy
 /5MkA6DzALjipZQc2hAAg6MsOKYIkXWfupkE9u7SHv8lc1SXsfZDDd2DELZbTqL8lpBHP4KJCWC
 lIBkpfCJhHZG2bFm1BX6jdtPbJAi0Ao=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 priorityscore=1501 phishscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

TDA54's MCU domain exposes a shared scm_conf syscon region that other
peripherals, including chipid, access into rather than owning a
dedicated register window. Rather than a bare fallback entry in the
generic syscon compatible list, give it a dedicated binding
describing the region and the proxy/claim/lock arbitration scheme
that gates write access to a subset of its registers.

Some of the claimable registers are gate clock controls, so also
document the required "#clock-cells" property that lets the node be
referenced directly as a clock provider for those gates. The clock
specifier selects the ePWM time-base gate by instance number.

Co-developed-by: Aniket Limaye <a-limaye@ti.com>
Signed-off-by: Aniket Limaye <a-limaye@ti.com>
Signed-off-by: Moteen Shah <m-shah@ti.com>
---
Changes since v4:
- Drop ti,proxy-id and the 0x20000 byte reg. The node now describes only the
  0x4000 byte proxy window visible to the host (or VM), as suggested by
  Krzysztof.
- Add ti,unclaimed-write-access to mark the proxy-0 window, whose claim bits
  are tied low, so that it can only write registers no other proxy claimed.
- Describe the proxy windows in the binding description.
- Add an example for a non-zero proxy window and drop the unused scm_conf1
  label from the examples.

Changes since v2:
- Drop the additional "binding" from the commit subject

 .../soc/ti/ti,tda54-mcu-scm-conf.yaml         | 93 +++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.yaml

diff --git a/Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.yaml b/Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.yaml
new file mode 100644
index 0000000000000..8e6c5de90eb53
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.yaml
@@ -0,0 +1,93 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/ti/ti,tda54-mcu-scm-conf.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Texas Instruments TDA54 SoC MCU Domain System Control Module Configuration registers
+
+maintainers:
+  - Aniket Limaye <a-limaye@ti.com>
+  - Moteen Shah <m-shah@ti.com>
+
+description: |
+  The TDA54 SoC's MCU domain exposes a System Control Module configuration
+  register region (scm_conf) containing miscellaneous control and status
+  registers for MCU domain peripherals, including the JTAGID/device
+  identification registers, boot configuration and status registers, and
+  device feature registers.
+
+  A subset of these registers is write-protected by a proxy/claim scheme:
+  the register space is mirrored across 8 proxy windows of 0x4000 bytes each,
+  and a host must unlock via LOCK_KICK. Any proxy other than proxy-0 must also
+  claim a register through its CLAIM register before writing through that
+  proxy. Proxy-0 is the default access proxy: its claim bits are tied low, so
+  it cannot claim anything, but it can write any register that is not claimed
+  by another proxy. For example: Proxy0's CLAIM0 register sits at offset
+  0x3100, while the same register mirrored at ProxyN sits at
+  N * 0x4000 + 0x3100.
+
+  The node describes only the proxy window that is visible to the host
+  (or VM) it belongs to, so that each host accesses the registers through its
+  own window.
+
+  Each of the 8 proxy windows also has its own fault status and
+  interrupt registers, but a fault can only be handled through proxy-0.
+  Hence, interrupt/fault handling is not described by this binding.
+
+  Some of the claimable registers are gate clock controls (e.g. the
+  ehrpwm_tbclk gates). This node is the clock provider for those gates;
+  writes to them are still routed through the proxy claim scheme described
+  above.
+
+properties:
+  compatible:
+    const: ti,tda54-mcu-scm-conf
+
+  reg:
+    maxItems: 1
+    description:
+      The 0x4000 byte proxy window of the register space used by this host.
+      Window N starts at N * 0x4000 from the start of the register space.
+
+  ti,unclaimed-write-access:
+    type: boolean
+    description:
+      Set when reg is the proxy-0 window. The claim bits of proxy-0 are tied
+      low, so it cannot claim registers, and a register can only be written
+      through it while no other proxy has claimed that register. The other
+      proxy windows have working claim bits and claim a register through
+      their own CLAIM registers.
+
+  "#clock-cells":
+    const: 1
+    description:
+      The cell selects the ePWM time-base clock gate. Values 0 to 12 select
+      ehrpwm_tbclk0 to ehrpwm_tbclk12, i.e. the gate for ePWM instance N is
+      specifier N.
+
+required:
+  - compatible
+  - reg
+  - "#clock-cells"
+
+additionalProperties: false
+
+examples:
+
+  - |
+    syscon@5e800000 {
+        compatible = "ti,tda54-mcu-scm-conf";
+        reg = <0x5e800000 0x4000>;
+        #clock-cells = <1>;
+        ti,unclaimed-write-access;
+    };
+
+  - |
+    syscon@5e804000 {
+        compatible = "ti,tda54-mcu-scm-conf";
+        reg = <0x5e804000 0x4000>;
+        #clock-cells = <1>;
+    };
+
+...
-- 
2.34.1

