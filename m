Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841997;
	b=qNAjnUjCfmky6756wRbsUQfu6Mz/Pjs8X8LM3VlDvxhGwVx5JzgevUEXngh5JmbTft5k
	 NZ9aE758sscjxJQGmpBYOgdhwdo4ueCDiW2o0iXanq+vUUGUGvIIB4SG1Ry0In5BcfvdL
	 fjpGxTxgl51Sd71d6j0xdFUUYEMOjPDYQmqw8qX1QYd6fkI0NH18rP6kuupOT+1IG0WSH
	 B7qGCSfl+uBYW4eiB87x8NqELwoS75Cqfv2nr6NIzoe786o+FlvxTmQUiNtVVxVPrHej/
	 GGofXFr+G3sHXk8D8cXszGxWzXNC/mVqVgCX0dqaBKBYcBETaSMyDuCBo4iQq8pm0hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841997;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=oi/6pSBZG7iuicdYpM2kr43zF7wN2C0cWQ7pVgPstWk=;
	b=mseYYlOieqaBPwh5jsuo4RpnEOWjLdJ/4xot7jE0iJKHFeIj2pJZ8TxZqqTLj3LX/I5E
	 83TL4gUJwfoIlpxfIhcIduPH1aDih/F24ELwf1GMg4DYt95XAH2mP1ohmmCBibvHxmp1Z
	 EfLA/v426CqR52OqwRDfOX2t3+YD9J6ObviKPjytBITCsKAJABs4Wh4XwNWGj95Xam+am
	 EnfRp1OBv19FiS9YWWwntRjDTKKXikzsO/yHMkzjWbsEoPvJOwxoFXpmtKW+i2SNAiUkf
	 dhEQa3XfEAoTYIl3woGiEyeQ+4kkVT35rLfHOHgpJK7xJQrvvxcK7pss3U/CNYxuSwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=I0XL10vE;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KtLm072J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4770606A31A;
	Mon, 21 Dec 2026 08:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4770606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=I0XL10vE;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KtLm072J
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7ofHh4047238;
	Mon, 21 Dec 2026 02:32:57 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=oi/6pSBZG7iuicdYpM2kr43zF7wN2C0cWQ7pVgPst
	Wk=; b=I0XL10vEZTpmnwrqBUkmFWPg8qeC2P07R9P9eGbVi+77vTLA+H1/PtKeI
	oqCpEwmfcgyVUuiYZ+WMmXemm8xXLL1iVHcyJ+dCttW38sUtvYv0Uvfl53ePh8s0
	Uknp+9UyNI9O4SPRHxPo3K46qDYpnkpEs6DEidhtccWIC9oliKhH2rCD06vGaNih
	+HKwvAoBOksGIVqzECpLEPQMu5wMA4D9GQL00d4TVdbUHciok7uUOf+p5KCvSBzD
	Igd6d4QNek5UTYRdOdrnT50SmgVVC6DZDtNflvTCfe+d8w94j+1B7VDjIxii6NGY
	AGZS9rZ+aBKK8mO9zamO20zyKz1fw==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011005.outbound.protection.outlook.com [40.93.194.5])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jp9xqv9v8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 02:32:57 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AeIgqQvginnIrhRRtS633VEW0tV1OYx7d462InHi33woXbwyiWM8K2+hD9Q0NSf+F/yGYIm6fplco1RGevtssJmeRFkBTgHNs7M/D8E/tFfnn/zIn09dxj7VnHUestQpkpH8PXI2QrMAmaPEHMCNKvQ+2+uuThs0SSpmZa5x5VsnfGiRoxegzuTT6R09ecD3JAEmGTNBdIub4i4ZFEeH5E0TBzsOOOhll5l40V0DWEbB9ODR0qpCK0vNrtbauTriMEKx1iaQkjquAgf9pvIOOnL4tfOg20PQuRYoYAZxbAXIu6eoR4FzC+9q1MndLIyEgtQkKjz5YXc/w/uqr4L2aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oi/6pSBZG7iuicdYpM2kr43zF7wN2C0cWQ7pVgPstWk=;
 b=Vpt90JVbyfXkKwbbIKoAK8tvUp3Zw+dQET6uOpgQ+tNCz698b6ynAxdgpip11yMt9rgmCDBr/wfjBx/BHBkj0UwlR0cqKLfrOyHG0Rvk5ebu2kPQCCC80X3mabX18Rew1AzXWn4GVPfSuSgqti5okFGuDKwnMzCm08XqjeYScTT1aXDdJF3TXHpuyh/75cZFqF42Hskdvg4vRi4dnNBO4vodUj3+y92QYPt303f+yc3xyGCDP4SJN32zMSW7fEziPugwr54Qcm4ucdgiB9wotXHYRrfEtSnyvsYMXD1IIXNVu5jm5cRtmFLR5PDR1O5rg+r6jKV3CDnz2wpVG8WLtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lunn.ch smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oi/6pSBZG7iuicdYpM2kr43zF7wN2C0cWQ7pVgPstWk=;
 b=KtLm072JWAqvTLt7M8yL8ULauSFrcxrt2ptCLqJzFyF/r+uGFLivHn+DbLD15/R0BMP4Jt406km6ZUwIya4L2/HOTQAwU8VZdVFmlLRxETOINwIwAYMycPUikook00+NIdnwqbEmgicVlrI7BmlosTIv78TEvZtK3HhDe8bwLDM=
Received: from PH8P221CA0041.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:346::13)
 by MW5PR10MB5668.namprd10.prod.outlook.com (2603:10b6:303:1a3::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 08:32:53 +0000
Received: from PH3PEPF0005961A.namprd05.prod.outlook.com
 (2603:10b6:510:346:cafe::9c) by PH8P221CA0041.outlook.office365.com
 (2603:10b6:510:346::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 08:32:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 PH3PEPF0005961A.mail.protection.outlook.com (10.167.243.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 08:32:52 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 21 Dec
 2026 02:32:37 -0600
Received: from abinash.dhcp.ti.com (172.24.231.189) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 21 Dec
 2026 02:32:33 -0600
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
Subject: [PATCH net-next 2/2] net: ethernet: ti: am65-cpsw: make ring sizes configurable via ethtool
Date: Mon, 21 Dec 2026 14:01:15 +0530
Message-ID: <20261221083115.2203565-3-a-ray2@ti.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221083115.2203565-1-a-ray2@ti.com>
References: <20261221083115.2203565-1-a-ray2@ti.com>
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
X-MS-TrafficTypeDiagnostic: PH3PEPF0005961A:EE_|MW5PR10MB5668:EE_
X-MS-Office365-Filtering-Correlation-Id: c0d00af6-54f5-493b-f767-08df5f3d00fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|82310400026|1800799024|23010399003|56012099006|22082099003|18002099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	RuNA7uFKO1NnkuOnvOzzcSmlzd1dxSqDjRiJp2xSWWUpVPdguSS85vl+fKxDsg7iGVOfJvA506I+wVghB3cBSU1guNt7FcpxkimXgmspouapDkcP3Qf1zNx+FQB39hrOWY5H2X2JpevzJBOvooC2eekGSRsl87Yx7BIvrhzBtBTyP0qIvQ+Fs58RrG1uWMYrBBJeUqzIt/GSwBCuTcD7nvzirHfOBg60am341AGl4nXMwDovOfXiKD9vdrpmUcNBqWIWsudFP5mC6PAa+x4NdHBnTowgxr/vgxhRL5o/uD0yTcpwMx5B/p4HRG3xy+g2fR+opKgz6GmFd89FFFj8rtVNOBTSNwS6rWynNyNVLt/mRFH+wIqrd3HmuZxxP7L95VyO+EDv3YWAXP8mmzYOT59/0cjDqG8Y7C6qeIRK2G83Dixk6wHR5WZ0eDvOZ80fFF9CwUSF7uXZaz6dwP4dlTZION82+6cOq5Hlgfd9UXUGsQ1izKEBfGjuIj2P3sItAXQ9MzWUhF+GOVdaYHJIenIEsQutnMSPBkLkcpOthpAcQFgocIr8sG9bB/iH3hGfDeUrHhYYlFhJySyz2r1FjF27rGjIX+lbUTuEbBnzu3tcNIidRloGB62Vy6CRsYO0bpzQKcr6Qbt1VoIYVUQhpv9Hdt7+Ga/Ars/26GHN7LJxtA5YuzLi8qXDaK5Ynxes8T28h1o1XkqUp+On2E9CsA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(56012099006)(22082099003)(18002099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JyZ74j6ampeB43lpsiXZP6DSsAo9TLkX6soQUjxxOp3+APTZAJzAEpG7quNDMBXJ+Z5Mz/izsHhEOFSbErrVJjEzLHJPiVnLf8QZ0K2voG3PZqNCp5MqCx0L2frXftdwsdol+L+cVAE74Xof6a9qYzcqYNNkJ1fwko9ZbJCJyMfL8cKOku6G6YT5U2mH5x038yU5WUPGf6arCwTpcSE83T0/1Ox9dgHTXvzo4UPZiGb7auwCvuBKt/+HGWzPS1PPGvYDdb+GT2+LLB6iP2P+j1LTb5OO5CmXVQIlMo7iMGt0nhZ35MMmoc34p9Zv9M049JCkzT9WHSDMS1rwNjprBo0QddVoi5l0MJZAWIofUg/RMMN8ZZh1DMImp3p1167W9b6zdoIUE+cBtVOr50bMlyy/krU8iQeZFHQgeV4i+tjjwEDu73WPpohgMSGTjnxT
X-Exchange-RoutingPolicyChecked:
	mUOXTCd8RZ7zAlPXacSTP2yvbF6V4IS3RfRdrMDjcn+lw8bdGQkPkCmQbu6+GUHfCOL9SCDLmNa/7G1tFJdi+hxJNdb5LaWhWleGk+aB2iUOiSgFVrH3sbWnzKvsuwdilqiK4mhZLS/Fob8bFGFGkJVsADcEA0cIMAXajfHZ2wJMhn1R2nQG+rzzE2sL6SsiDmbwjx+LLLcwvIerEES+NiwOtUnl53tyXecfmq4949qdAs1u2DbXyBoQaabw/UBWrzRQaQrM0ajdrY77sV5AvlPZ01LyaxWnsThr9p+kj0KbGvJtjWq0MWvPBbXmQsude8GNQ9WZQDW92ZDn0PwAtg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:32:52.2979
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c0d00af6-54f5-493b-f767-08df5f3d00fa
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH3PEPF0005961A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR10MB5668
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX46KWOahwvY6W
 eN+T4ejtn63w6h5++f9O96o/bH8WbgEsn6sQlRofII+snzJCBj8Te4yDkCrBaNMCohV2MOnX88S
 ei5qJfsIckgzURjt1HyBQkWJvsCv+Z4=
X-Authority-Analysis: v=2.4 cv=dOwzC+Zb c=1 sm=1 tr=0 ts=6b28e439 cx=c_pps
 a=C68BMzITeltispUgf6+s6g==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=fjz55Y-I6JgA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8
 a=XSN_eES1mht4zyOqj9YA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfXwImlWe5Slkvb
 /9ICtT5xMZ5HQu6FmBcCtVPYAWoTqj38aei5YBoPzycRNGCLIAmBTnvfjotDbfwPePIVO02pV5t
 nHWB+UrSkA9XofEySxl3fLLnABtkfNFEQUXSLHLQU2ECTqsYaSNGbAtHc/9hpwr8MqSK4ugWrIK
 VKqN69LF4VhPE5QuZ+ShcKp7UGH+oH52/bYClVTTePDZpkDeEskGmRpbGkfdEyFe6ZkQVMalx1F
 TldCI1JVnUqBDzsooQU6D29dKeAwwX/uySRQ4GNpzehWTU8xw86hf2mgI0Hve5qPpyaLiVlsDSl
 cf/Ycp3t3J/xZqoQQvtVbDnpDogt4v8mnvuXrEe7Wvs4hkbXJPPBAxSZxzuuU1s+YWdb3HfJdVN
 i4PM2ZyvvRYcjL18B2KwIyMtwmE2a4g+w7gN33sHBImyJXRfHgtCbNp6KvaHrozYotS39Epe3yu
 oj+2fiMQbpeGPUJUFsg==
X-Proofpoint-ORIG-GUID: xbXhX1LbHJS8x3HKm68vvu-6VEpIWnpM
X-Proofpoint-GUID: xbXhX1LbHJS8x3HKm68vvu-6VEpIWnpM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 clxscore=1011 suspectscore=0
 bulkscore=0 priorityscore=1501 impostorscore=0 adultscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210023

The number of descriptors is fixed at 500 per TX channel and per RX
flow. Implement .set_ringparam() so that users can tune the ring
sizes for their workload with "ethtool -G <dev> rx <N> tx <N>". The
RX ring size is set and reported per flow. The defaults are
unchanged.

The TX minimum is MAX_SKB_FRAGS + 1, as needed by a maximally
fragmented skb. The RX minimum is NAPI_POLL_WEIGHT, as very small
rings easily run empty.

The maximums are based on K3_RING_SIZE_MAX, which all K3 SoCs
support. The TX maximum leaves room for rounding up the count. For
RX, the limit is divided by the maximum number of flows, as the free
descriptor ring is sized for all flows.

The DMA channels are shared by all interfaces, so the sizes can be
changed only when all interfaces are down. If the new rings cannot be
allocated, the driver goes back to the old sizes.

Signed-off-by: Abinash Ray <a-ray2@ti.com>
---
 drivers/net/ethernet/ti/am65-cpsw-ethtool.c | 46 ++++++++++++++++--
 drivers/net/ethernet/ti/am65-cpsw-nuss.c    | 53 ++++++++++++++++++---
 drivers/net/ethernet/ti/am65-cpsw-nuss.h    | 12 +++++
 3 files changed, 101 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-ethtool.c b/drivers/net/ethernet/ti/am65-cpsw-ethtool.c
index 98d60da7cc3b..e6b4f430400a 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-ethtool.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-ethtool.c
@@ -456,9 +456,48 @@ am65_cpsw_get_ringparam(struct net_device *ndev,
 {
 	struct am65_cpsw_common *common = am65_ndev_to_common(ndev);
 
-	/* not supported */
-	ering->tx_pending = common->tx_chns[0].descs_num;
-	ering->rx_pending = common->rx_chns.descs_num;
+	ering->tx_max_pending = AM65_CPSW_MAX_TX_DESC;
+	ering->tx_pending = common->tx_desc_num;
+	ering->rx_max_pending = AM65_CPSW_MAX_RX_DESC;
+	ering->rx_pending = common->rx_desc_num;
+}
+
+static int
+am65_cpsw_set_ringparam(struct net_device *ndev,
+			struct ethtool_ringparam *ering,
+			struct kernel_ethtool_ringparam *kernel_ering,
+			struct netlink_ext_ack *extack)
+{
+	struct am65_cpsw_common *common = am65_ndev_to_common(ndev);
+	int ret;
+
+	if (ering->tx_pending < MAX_SKB_FRAGS + 1) {
+		NL_SET_ERR_MSG_FMT_MOD(extack,
+				       "TX ring size must be at least %d",
+				       MAX_SKB_FRAGS + 1);
+		return -EINVAL;
+	}
+
+	if (ering->rx_pending < NAPI_POLL_WEIGHT) {
+		NL_SET_ERR_MSG_FMT_MOD(extack,
+				       "RX ring size must be at least %d",
+				       NAPI_POLL_WEIGHT);
+		return -EINVAL;
+	}
+
+	/* The DMA channels are shared across interfaces, so all interfaces
+	 * need to be down to change the number of descriptors.
+	 */
+	if (common->usage_count)
+		return -EBUSY;
+
+	ret = am65_cpsw_nuss_update_ring_size(common, ering->tx_pending,
+					      ering->rx_pending);
+	if (ret)
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Failed to allocate DMA descriptors");
+
+	return ret;
 }
 
 static void am65_cpsw_get_pauseparam(struct net_device *ndev,
@@ -979,6 +1018,7 @@ const struct ethtool_ops am65_cpsw_ethtool_ops_slave = {
 	.get_channels		= am65_cpsw_get_channels,
 	.set_channels		= am65_cpsw_set_channels,
 	.get_ringparam		= am65_cpsw_get_ringparam,
+	.set_ringparam		= am65_cpsw_set_ringparam,
 	.get_regs_len		= am65_cpsw_get_regs_len,
 	.get_regs		= am65_cpsw_get_regs,
 	.get_sset_count		= am65_cpsw_get_sset_count,
diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index f6e7f0d5ad27..760fbfde4fd1 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -151,9 +151,6 @@
 	 AM65_CPSW_PN_TS_CTL_RX_ANX_F_EN)
 
 #define AM65_CPSW_ALE_AGEOUT_DEFAULT	30
-/* Number of TX/RX descriptors per channel/flow */
-#define AM65_CPSW_MAX_TX_DESC	500
-#define AM65_CPSW_MAX_RX_DESC	500
 
 #define AM65_CPSW_NAV_PS_DATA_SIZE 16
 #define AM65_CPSW_NAV_SW_DATA_SIZE 16
@@ -564,7 +561,7 @@ static int am65_cpsw_create_rxq(struct am65_cpsw_common *common, int id)
 	struct page_pool_params pp_params = {
 		.flags = PP_FLAG_DMA_MAP,
 		.order = 0,
-		.pool_size = AM65_CPSW_MAX_RX_DESC,
+		.pool_size = common->rx_desc_num,
 		.nid = dev_to_node(common->dev),
 		.dev = common->dev,
 		.dma_dir = DMA_BIDIRECTIONAL,
@@ -607,7 +604,7 @@ static int am65_cpsw_create_rxq(struct am65_cpsw_common *common, int id)
 			goto err;
 	}
 
-	for (i = 0; i < AM65_CPSW_MAX_RX_DESC; i++) {
+	for (i = 0; i < common->rx_desc_num; i++) {
 		page = page_pool_dev_alloc_pages(flow->page_pool);
 		if (!page) {
 			dev_err(common->dev, "cannot allocate page in flow %d\n",
@@ -2312,7 +2309,7 @@ static int am65_cpsw_nuss_ndev_add_tx_napi(struct am65_cpsw_common *common)
 
 static int am65_cpsw_nuss_init_tx_chns(struct am65_cpsw_common *common)
 {
-	u32  max_desc_num = ALIGN(AM65_CPSW_MAX_TX_DESC, MAX_SKB_FRAGS);
+	u32  max_desc_num = ALIGN(common->tx_desc_num, MAX_SKB_FRAGS);
 	struct k3_udma_glue_tx_channel_cfg tx_cfg = { 0 };
 	struct device *dev = common->dev;
 	struct k3_ring_cfg ring_cfg = {
@@ -2323,6 +2320,8 @@ static int am65_cpsw_nuss_init_tx_chns(struct am65_cpsw_common *common)
 	u32 hdesc_size, hdesc_size_out;
 	int i, ret = 0;
 
+	common->tx_desc_num = max_desc_num;
+
 	hdesc_size = cppi5_hdesc_calc_size(true, AM65_CPSW_NAV_PS_DATA_SIZE,
 					   AM65_CPSW_NAV_SW_DATA_SIZE);
 
@@ -2434,7 +2433,7 @@ static int am65_cpsw_nuss_init_rx_chns(struct am65_cpsw_common *common)
 {
 	struct am65_cpsw_rx_chn *rx_chn = &common->rx_chns;
 	struct k3_udma_glue_rx_channel_cfg rx_cfg = { 0 };
-	u32  max_desc_num = AM65_CPSW_MAX_RX_DESC;
+	u32  max_desc_num = common->rx_desc_num;
 	struct device *dev = common->dev;
 	struct am65_cpsw_rx_flow *flow;
 	u32 hdesc_size, hdesc_size_out;
@@ -3505,6 +3504,44 @@ int am65_cpsw_nuss_update_tx_rx_chns(struct am65_cpsw_common *common,
 	return ret;
 }
 
+int am65_cpsw_nuss_update_ring_size(struct am65_cpsw_common *common,
+				    u32 tx_desc_num, u32 rx_desc_num)
+{
+	u32 old_tx_desc_num = common->tx_desc_num;
+	u32 old_rx_desc_num = common->rx_desc_num;
+	int ret, err;
+
+	common->tx_desc_num = tx_desc_num;
+	common->rx_desc_num = rx_desc_num;
+
+	ret = am65_cpsw_nuss_update_tx_rx_chns(common, common->tx_ch_num,
+					       common->rx_ch_num_flows);
+	if (!ret)
+		return 0;
+
+	dev_err(common->dev,
+		"requested ring size allocation failed: %d, falling back to previous sizes\n",
+		ret);
+
+	/* All channels are released on failure, so set them up again with the
+	 * old ring sizes to keep the interfaces usable.
+	 */
+	common->tx_desc_num = old_tx_desc_num;
+	common->rx_desc_num = old_rx_desc_num;
+
+	err = am65_cpsw_nuss_init_tx_chns(common);
+	if (!err) {
+		err = am65_cpsw_nuss_init_rx_chns(common);
+		if (err)
+			am65_cpsw_nuss_remove_tx_chns(common);
+	}
+	if (err)
+		dev_err(common->dev,
+			"fallback to previous ring sizes failed: %d\n", err);
+
+	return ret;
+}
+
 struct am65_cpsw_soc_pdata {
 	u32	quirks_dis;
 };
@@ -3644,6 +3681,8 @@ static int am65_cpsw_nuss_probe(struct platform_device *pdev)
 	init_completion(&common->tdown_complete);
 	common->tx_ch_num = AM65_CPSW_DEFAULT_TX_CHNS;
 	common->rx_ch_num_flows = AM65_CPSW_DEFAULT_RX_CHN_FLOWS;
+	common->tx_desc_num = AM65_CPSW_DEF_TX_DESC;
+	common->rx_desc_num = AM65_CPSW_DEF_RX_DESC;
 	common->pf_p0_rx_ptype_rrobin = true;
 	common->default_vlan = 1;
 
diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.h b/drivers/net/ethernet/ti/am65-cpsw-nuss.h
index df2a6ef866ee..fabc002cc268 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.h
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.h
@@ -23,6 +23,14 @@ struct am65_cpts;
 
 #define AM65_CPSW_MAX_QUEUES	8	/* both TX & RX */
 
+/* Default number of descriptors per TX channel and per RX flow */
+#define AM65_CPSW_DEF_TX_DESC	500
+#define AM65_CPSW_DEF_RX_DESC	500
+/* Maximum number of descriptors per TX channel (with room for ALIGN) */
+#define AM65_CPSW_MAX_TX_DESC	(K3_RING_SIZE_MAX - (MAX_SKB_FRAGS - 1))
+/* Maximum number of descriptors per RX flow (FDQ is sized for all flows) */
+#define AM65_CPSW_MAX_RX_DESC	(K3_RING_SIZE_MAX / AM65_CPSW_MAX_QUEUES)
+
 #define AM65_CPSW_PORT_VLAN_REG_OFFSET	0x014
 
 struct am65_cpsw_slave_data {
@@ -165,6 +173,7 @@ struct am65_cpsw_common {
 	int			usage_count; /* number of opened ports */
 	struct cpsw_ale		*ale;
 	int			tx_ch_num;
+	u32			tx_desc_num; /* per TX channel */
 	u32			tx_ch_rate_msk;
 	u32			rx_flow_id_base;
 
@@ -173,6 +182,7 @@ struct am65_cpsw_common {
 	atomic_t		tdown_cnt;
 
 	int			rx_ch_num_flows;
+	u32			rx_desc_num; /* per RX flow */
 	struct am65_cpsw_rx_chn	rx_chns;
 
 	u32			nuss_ver;
@@ -227,6 +237,8 @@ extern const struct ethtool_ops am65_cpsw_ethtool_ops_slave;
 void am65_cpsw_nuss_set_p0_ptype(struct am65_cpsw_common *common);
 int am65_cpsw_nuss_update_tx_rx_chns(struct am65_cpsw_common *common,
 				     int num_tx, int num_rx);
+int am65_cpsw_nuss_update_ring_size(struct am65_cpsw_common *common,
+				    u32 tx_desc_num, u32 rx_desc_num);
 
 bool am65_cpsw_port_dev_check(const struct net_device *dev);
 
-- 
2.56.1

