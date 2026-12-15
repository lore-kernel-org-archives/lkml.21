Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797342769;
	b=o12BHqpJ3BWSEUNS9rLRx+goRUhjF0UvsHlnZ4mG0FwFHL+NTNsixMydo+A6nnrO7Ur4
	 v5VUnXBuE9uUuC8k35/ierNWKBhJNobSB0wPN+xcR0ynbvpbK6MBgQaF8iE4BPJ4/qCk0
	 h05z5Am63p++cYCISFl1ucvmveRpDDRTCqYuQ9Hobaus2MWwrrZJhFSE4vPxdiFUZXdi8
	 X1DKtHzBWNWdgJnE12fLzHzyBmZhgCUs3l9S9WZlboKPP1FTEZP3n7KUNZXAwjeI8cZWj
	 JIIJEl90XnyuiPfCt4JLskO1s+Ce8ESQXb642bjAM+l7qkSo3iDTqbr3fsWKZ2Qtlrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342769;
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
	bh=lD54pMrT5aK1alaaFl7vE5pf+Q9qEa4TW+rwzBReNRc=;
	b=s5TWKoYq+OS71M5NZ5TZBfhB1jJLoV32ZLUHPUvMCRarSWhDgcm5W+Mp9bZOKjRyBBXD
	 JLVfJqG5mdODhdGkmX1GIOW959RcSgnm+8TU8DHFKICVLG2d1sPq0CVeeIsgwzMVFMvP4
	 TTAxS2Sg1c2M9LjhpCZjUVqkkZp+7EUu+a/64XdTyL47UxvE4jxzh5mlehl+INjLG24dK
	 f0E8SEBEzDcGLcQ3/109MIYh3/EdNNrLIc+uFswJAtn1LlSl2RBsPmLl0FfRxi/VwgvLV
	 4A5LsdJg8CYh5tLlAokweLaelV+LeAfBp93PvVDS28cGhmuKh+Reqw/wAhyxpUVMhsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="UrORec/7";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Yx2WP03v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9428606A31D;
	Tue, 15 Dec 2026 13:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9428606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UrORec/7;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Yx2WP03v
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1RQa760993;
	Tue, 15 Dec 2026 07:52:37 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=lD54pMrT5aK1alaaFl7vE5pf+Q9qEa4TW+rwzBReN
	Rc=; b=UrORec/7BELmlqtPi33E+4hLtBMs28Pgu/lebBLBdHV3J9DqDVdYZrTJQ
	njoxSu8iOWNhmnSZNzHimXY0HOx0MukfaB8X7teHeCbMERkg+c70AdJHtTUTTlxa
	fD2rWaZNNXX48Fs9oswNtcCV6L7Fp5yYY8udr+BjfjAlfRwZ18Lz7gFQhfU0wIAJ
	qaYvseAUKe/OS3ZjgH64rUFzlX97bB3vMU39w+j2oLj/tE6eb68q+PtdDns6T8Hx
	eRONHO5KnfxsUTBPx7eLtprC7bWMSS3Kd3URvjWhlKYZVNimKQYH1WtRBOhxzG79
	LA25+SK6Vpr8Y+xkD5kXVbSRfiB4w==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012017.outbound.protection.outlook.com [52.101.53.17])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jjyr7t8aw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:52:37 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b7r5PUl+LRm52JsFgoBOqAcZFfB1Opwp9hZWleRQ9hqNmiTVdi0i61hyuixfezirc6cVliRFn+iUK2oBT3fCQ+v+Ejm7IyZu1p7QEbs9EPPFvkdeIX2eRtSHE5i/bN76iNbR4Y3dIOtNbv+orOWFgUseBwxkjftQly5iMT+OY2Ajo079G0YrcjGVGLVo3j8zfqYH+1irj1N90g/9kNLO8+9asok3CXmyHKt8KSSAa8G4JWkQLynTQ0mSDXG9FfrrxdPcm4Z7oaElxXPOcUzwTniy1xzSSlyYbBpS6YDKfvYY89QfMwt/yxpTHDkGXxhvrbpz14KZYcYpU9xt8uNsAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lD54pMrT5aK1alaaFl7vE5pf+Q9qEa4TW+rwzBReNRc=;
 b=lb9kaJS/U57ETf1Hj7EFN21tzY5Qz6IOXp7QRAqYeWXLbl87xOOiKCfPi6WN5NIkPTYakXlsMFCN5jtMWOz6toZdkKcjyoX0bSO+0niRcnN8L2i+SAl8oG107GslVuhgM7g9JTEN5TGnno8kwtuVKontz5Dak1XurSatRrZiN/U56r3ipoMiXsa0rvn3t1gvZJ8ekFDUqTYh/Us8q6pfrjkbZXXpvVYnXx6ZFz/MxR9bDlyV6eIhMTHAuGNICLbutnqC5ytzsUaEe5OVBHTJmyygqDRb8JAHQTiTfDCzwv9stzgC1kgdLiV0U4+YyvN+8Z0wtZM2CA9K4WiCicedfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lD54pMrT5aK1alaaFl7vE5pf+Q9qEa4TW+rwzBReNRc=;
 b=Yx2WP03vvfCC4fxzWmQCblQpbB8kwKVmP+BUIzQp0YPjBaKf/3PqprlY/I/VQiEvz16gRXBHlVeiNXCfucdpCL21j80mw5u01UEdZXYUlPArmIiL1cCMubAi7aqaOI6wAPBUsXFrsGpZBi9XKDYKEdBQgGSrgX33gqkJsi7MOhE=
Received: from DS1P223CA0001.NAMP223.PROD.OUTLOOK.COM (2603:10b6:8:453::16) by
 DSWPR10MB997885.namprd10.prod.outlook.com (2603:10b6:8:3af::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 13:52:33 +0000
Received: from DS2PEPF00007107.namprd05.prod.outlook.com
 (2603:10b6:8:453:cafe::65) by DS1P223CA0001.outlook.office365.com
 (2603:10b6:8:453::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 13:52:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 DS2PEPF00007107.mail.protection.outlook.com (10.167.23.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 13:52:32 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 07:52:13 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 07:52:13 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 07:52:13 -0600
Received: from moteen-ubuntu-desk.dhcp.ti.com (moteen-ubuntu-desk.dhcp.ti.com [10.24.50.20])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFDplQq2482685;
	Tue, 15 Dec 2026 07:52:08 -0600
From: Moteen Shah <m-shah@ti.com>
To: <conor+dt@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <nm@ti.com>, <ssantosh@kernel.org>
CC: <u-kumar1@ti.com>, <gehariprasath@ti.com>, <m-shah@ti.com>,
        <vigneshr@ti.com>, <afd@ti.com>, <a-limaye@ti.com>,
        <y-abhilashchandra@ti.com>, <johan@kernel.org>, <kees@kernel.org>,
        <jm@ti.com>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH v5 4/4] soc: ti: Add TDA54 SCM configuration syscon support
Date: Tue, 15 Dec 2026 19:21:47 +0530
Message-ID: <20261215135147.1094419-5-m-shah@ti.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00007107:EE_|DSWPR10MB997885:EE_
X-MS-Office365-Filtering-Correlation-Id: 0310fb0c-384e-49c4-d1f4-08df5ab2aad7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|5023799004|56012099006|6133799003|3023799007|13003099007|18002099003|22082099003|261026121527099003|261026140227099003|261022105027099003|261022113327099003|261021121427099003|261022075727099003|261028144727099003|261102123227099003|261009223027099003|261102130727099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	I+ayXJ9SFIze6nURgCIkvBb0cfYsVUqUdqvFI8eR5r37ZtkB1XQO+KpfTR0W+8ZOOXuW3KRLPNByzPNtiETuX7/1vXiwQ9kSpHaR1BJ4dmBxMBprClp8EiCD2zVmy45SFZvRrTw/7k6Btk7FF5bwEr3BFNwmR8ZFnVEL9nsOTuePeYvZjGmOJ9b3D5nXYbYFHuGWdBr4iQltMk7yXQ5ETrJPUnWuK5/yLjXOJo8eKiDq955UqFapuVlzG/lvEPFR7Gb0z3oNcsbxNq0cXO+M9ApGI+7OyUVpZu6lycOflOOOCsI2gigS2PD/J66wKrhgopE85VUeeJbQJ0CygBbQgO0SU/2x9R1NKfWA8D+Q6Xy10FVjTwLJAT4OLAoGz3BtODFw27emY+QCkMLx9/I9PDQwz286UtqQApdTvVOFlId8kB9n9UBqJ5QQpT12krbOroEgZ0jtRYOi5gEwFo2T/sw7OUHThmjF2d1tGzFbnMrF5fSpe4oR+rQx/wFCDNw4xCBhfRm5dteebUeetYW1RE9EBxxXNvdSPDE3XPelW1Yl1lZnW7otPPu9XiAB0K/gfpcXIWmScDc+is34iR22pMU0spjMh35KjRZXlmzRKzgD8BGwk1pMp3x9vscp+qi80mF1BbHxVXa7bHs42yDbiw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(5023799004)(56012099006)(6133799003)(3023799007)(13003099007)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022113327099003)(261021121427099003)(261022075727099003)(261028144727099003)(261102123227099003)(261009223027099003)(261102130727099003)(261009221227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ymMntTFV71+lhzA9p6dtWZcVxjVdlOS4+ASB2P2SFuwvxQVTbHCWf9EkDITE8T9LMslaVILyGXfoU5edMS/9bTYMvjUhDA/RinVzuMS4jXjf7lyfuv61HFteKQiz9yGV8f3nZ8xjyB4m9w4dByCvKQMkupEQ+VPr6cdyhYr+qXKAZUdMM9lYJMwXtVR6gSSX6xSVlJhWOcHlGdEh0kXM4r6hs3AbV1w0MzVcd65QN4FixQzrK62nT20zPFENuYWEHUJVjnx+i5kCV1TTvryUB7XS2YtpqpQXhkQC7S2RIdlB9ZVS6n4xHFMy5kKiMWv6hpFBK+ca1+J8+eVB2p1APbR3PirM4LxZyXWSLczYCyuUCTcrm3FsjHkznLuSyoqDfw6WUbymB1NwwfOmovAgeX0hLbGkvIM4eq988xxx6QynANQbKK2+g+pabCMTMan2
X-Exchange-RoutingPolicyChecked:
	fdLQPcZL0TuwOT8FvrWXNJfJ0nmXVorHRQ7qY0qAstnevwG7E7Hcro6pKCjnaenK8hNcs1bN/KMm07F1TZMHh0Fk2xkGlEDr1WA+YejiNB8KCr1A6vunv7Hmqz3szmLeZOdT+o8Wty4eIjGM1uFOhQKssDRNp7dCioThT87sntL1aj7a8oSf7Bk9sG9N4RfgDDxO6xsiOgTu1Bya/jlTOTBHcAj5f1F4G6MiSEJs0x81HwH7FABCvJ1hRivx6wqyLl50Gu60pOmFl30HnZ1WyLO1HAZCHNO5fKiFJlRflBENUHefuUCGOSzqugTppzYSnJNgBvCC32NLyVt4bgKLoA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:52:32.5912
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0310fb0c-384e-49c4-d1f4-08df5ab2aad7
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00007107.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR10MB997885
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX1m5wf/iRwOzW
 /h37i7GewFkPHWL+Yj2uTCKPkv5xN0pNyp2sfs79FnQf7ufkzSyI46jCYCefRSHKToFBl6Ui6NN
 3ND820fiLKkwHwCwCGS0/dxrD9sdwE/unolr8VQwIML8aCSMGlWFhhvns6q+73fzYxD7WrXaBnH
 NMvmtW5JMZRuIgCCzYIVzLbHLqx/PIR0BJjYAd7/KFD+nPgoGqAwcGw9VVm1kYFmyinyTl1n6TW
 IfZcmaFfqTHPlr72NO57ZERdVa+kUw67B8Yk+4f2OdC58shbh2Xch+TotnsZOEl7HK5+KnEqZz/
 nnYULS9Yr2y/F2ZSd1MZrMVcWqUQzFd7SQ/yzdhGOe9l0FfkY7hCLOx7FzUCG0BKg1zSHJ71kRm
 PLvBEUF+wwjk9ECFmQgcBSMEFp8TdiSujaT47ovUhYE4W1cBD7VWSnLLGtLkmpecJrLWO592GXt
 MBKSVqz99mfdrYiXu6A==
X-Authority-Analysis: v=2.4 cv=ZKNCCn7b c=1 sm=1 tr=0 ts=6b214625 cx=c_pps
 a=8SVoR3TXwnQnu/Z+5+8XkA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=hU-JDQfdbdCR0hOrdIMA:9
X-Proofpoint-GUID: OOXAaezYFL5v9Axgk4S4GKsdM7Bk_y7Y
X-Proofpoint-ORIG-GUID: OOXAaezYFL5v9Axgk4S4GKsdM7Bk_y7Y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX4LHE2XGeNga1
 9H7MMEKaT9I1YkKi1VKpmH1mIUoJMSzR58PD7OUazxqNW8Xv8y7N0ChnKVgIFdR22SWYdF/BjTK
 5awzUNtneI2Y0V3DLc2I223molIaMSw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 priorityscore=1501 phishscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

Add the TDA54 SCM configuration driver providing access to the SCM register
space through regmap/syscon.

The driver handles proxy-based register access and SCM unlock/claim
handling, and registers TDA54 SoC information using the common K3 SoC
info helper exported by k3-socinfo, for which the TDA54 part number is
added to the SoC ID table.

Default the option to m on ARCH_K3, so that the driver gets built for TDA54
boards without requiring a defconfig change.

Signed-off-by: Moteen Shah <m-shah@ti.com>
---
Changes since v4:
- Drop the ti,proxy-id handling and the proxy window offset calculation. The
  registers are now mapped directly from the reg window.
- Use ti,unclaimed-write-access to choose between checking the claim status
  (proxy-0 window) and claiming the register (any other proxy window).
- Limit the regmap to the 0x4000 byte proxy window through max_register.
- Skip the claim for registers above the claimable block, which have no claim
  bit.
- Use devm_k3_socinfo_register().

Changes since v3:
- No change.

 drivers/soc/ti/Kconfig             |  16 +++
 drivers/soc/ti/Makefile            |   1 +
 drivers/soc/ti/k3-socinfo.c        |   2 +
 drivers/soc/ti/tda54-mcu-sysconf.c | 214 +++++++++++++++++++++++++++++
 4 files changed, 233 insertions(+)
 create mode 100644 drivers/soc/ti/tda54-mcu-sysconf.c

diff --git a/drivers/soc/ti/Kconfig b/drivers/soc/ti/Kconfig
index 163aadd589d3a..ea5da6722da29 100644
--- a/drivers/soc/ti/Kconfig
+++ b/drivers/soc/ti/Kconfig
@@ -82,6 +82,22 @@ config TI_PRUSS
 	  processors on various TI SoCs. It's safe to say N here if you're
 	  not interested in the PRU or if you are unsure.
 
+config TI_TDA54_MCU_SYSCONF
+	tristate "TI TDA54 SCM configuration controller"
+	depends on ARCH_K3 || COMPILE_TEST
+	depends on OF
+	default m if ARCH_K3
+	select MFD_SYSCON
+	select TI_K3_SOCINFO
+	help
+	  Support the SCM configuration controller found on TI TDA54.
+	  The controller provides a syscon regmap and is also the
+	  hardware access path used to obtain and register K3 SoC
+	  identification information.
+
+	  This driver can be built as a module, in which case the module
+	  will be called tda54-mcu-sysconf.
+
 endif # SOC_TI
 
 config TI_SCI_INTA_MSI_DOMAIN
diff --git a/drivers/soc/ti/Makefile b/drivers/soc/ti/Makefile
index cb800a745e66d..33f4ddca32ed6 100644
--- a/drivers/soc/ti/Makefile
+++ b/drivers/soc/ti/Makefile
@@ -11,4 +11,5 @@ obj-$(CONFIG_TI_SCI_INTA_MSI_DOMAIN)	+= ti_sci_inta_msi.o
 obj-$(CONFIG_TI_K3_RINGACC)		+= k3-ringacc.o
 obj-$(CONFIG_TI_K3_SOCINFO)		+= k3-socinfo.o
 obj-$(CONFIG_TI_PRUSS)			+= pruss.o
+obj-$(CONFIG_TI_TDA54_MCU_SYSCONF)	+= tda54-mcu-sysconf.o
 obj-$(CONFIG_POWER_AVS_OMAP)		+= smartreflex.o
diff --git a/drivers/soc/ti/k3-socinfo.c b/drivers/soc/ti/k3-socinfo.c
index 3fd925b51fdee..009d83125db31 100644
--- a/drivers/soc/ti/k3-socinfo.c
+++ b/drivers/soc/ti/k3-socinfo.c
@@ -50,6 +50,7 @@
 #define JTAG_ID_PARTNO_AM62PX		0xBB9D
 #define JTAG_ID_PARTNO_J722S		0xBBA0
 #define JTAG_ID_PARTNO_AM62LX		0xBBA7
+#define JTAG_ID_PARTNO_TDA54		0xBBC1
 
 static const struct k3_soc_id {
 	unsigned int id;
@@ -66,6 +67,7 @@ static const struct k3_soc_id {
 	{ JTAG_ID_PARTNO_AM62PX, "AM62PX" },
 	{ JTAG_ID_PARTNO_J722S, "J722S" },
 	{ JTAG_ID_PARTNO_AM62LX, "AM62LX" },
+	{ JTAG_ID_PARTNO_TDA54, "TDA54" },
 };
 
 static const char * const j721e_rev_string_map[] = {
diff --git a/drivers/soc/ti/tda54-mcu-sysconf.c b/drivers/soc/ti/tda54-mcu-sysconf.c
new file mode 100644
index 0000000000000..ce69a1e6bb7f7
--- /dev/null
+++ b/drivers/soc/ti/tda54-mcu-sysconf.c
@@ -0,0 +1,214 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * TDA54 SCM Configuration syscon driver
+ *
+ * Copyright (C) 2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/io.h>
+#include <linux/mfd/syscon.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/soc/ti/k3-socinfo.h>
+#include <linux/types.h>
+
+#define TDA54_JTAG_ID_REG_OFFSET		0x14
+
+#define TDA54_SCM_CONF_LOCK_KICK0_UNLOCK_VAL	0x68EF3490
+#define TDA54_SCM_CONF_LOCK_KICK1_UNLOCK_VAL	0xD172BC5A
+
+/*
+ * Claim registers start at 0x3100. Claim register i holds the claim bit
+ * for each of the 32 registers in the (i * TDA54_SCM_CONF_CLAIM_BLOCK_SIZE)
+ * .. (i * TDA54_SCM_CONF_CLAIM_BLOCK_SIZE + 0x7c) block, one bit per
+ * register, i.e. bit b of claim register i corresponds to the register at
+ * offset i * TDA54_SCM_CONF_CLAIM_BLOCK_SIZE + b * 4.
+ */
+#define TDA54_SCM_CONF_CLAIM_REG_STRIDE		0x4
+#define TDA54_SCM_CONF_CLAIM_REGS_PER_WORD	32
+#define TDA54_SCM_CONF_CLAIM_BLOCK_SIZE		\
+	(TDA54_SCM_CONF_CLAIM_REGS_PER_WORD * 0x4)
+/* CLAIM0..CLAIM51 / CLAIM_STAT0..CLAIM_STAT51 cover offsets 0 .. 0x19fc */
+#define TDA54_SCM_CONF_NUM_CLAIM_REGS		52
+
+/* Per-SoC register offset data (platform data) */
+struct tda54_scm_conf_data {
+	u32 lock_offset;
+	u32 claim_offset;
+	u32 claim_status_offset;
+};
+
+static const struct tda54_scm_conf_data tda54_scm_conf_data = {
+	.lock_offset		= 0x3008,
+	.claim_offset		= 0x3100,
+	.claim_status_offset	= 0x3300,
+};
+
+struct tda54_scm_conf {
+	void __iomem *base;
+	bool unclaimed_write_access;
+	const struct tda54_scm_conf_data *pdata;
+};
+
+/*
+ * Make @reg writable through this proxy.
+ *
+ * The proxy 0 window is the default access proxy for all unclaimed registers.
+ * Its claim bits are tied low, so it cannot claim anything and needs no claim
+ * to write; it can write @reg unless another proxy has claimed it, which is
+ * reported by the claim status.
+ *
+ * Any other proxy window has to claim @reg first. Registers claimed by a
+ * proxy can no longer be written through any other proxy's address, until that
+ * proxy releases the claim. The claim status is set once any proxy owns @reg, so
+ * read the claim register back to check that the claim is held by this proxy.
+ */
+static int tda54_scm_conf_claim(struct tda54_scm_conf *scm, unsigned int reg)
+{
+	unsigned int block = reg / TDA54_SCM_CONF_CLAIM_BLOCK_SIZE;
+	unsigned int bit = (reg % TDA54_SCM_CONF_CLAIM_BLOCK_SIZE) /
+			   TDA54_SCM_CONF_CLAIM_REG_STRIDE;
+	unsigned int claim_reg = scm->pdata->claim_offset +
+				 block * TDA54_SCM_CONF_CLAIM_REG_STRIDE;
+	unsigned int status_reg = scm->pdata->claim_status_offset +
+				  block * TDA54_SCM_CONF_CLAIM_REG_STRIDE;
+	u32 val;
+
+	/* Registers above the claimable block (kick, irq, claim regs) have no claim bit */
+	if (block >= TDA54_SCM_CONF_NUM_CLAIM_REGS)
+		return 0;
+
+	if (scm->unclaimed_write_access) {
+		if (readl(scm->base + status_reg) & BIT(bit))
+			return -EBUSY;
+
+		return 0;
+	}
+
+	val = readl(scm->base + claim_reg);
+	val |= BIT(bit);
+	writel(val, scm->base + claim_reg);
+
+	if (!(readl(scm->base + claim_reg) & BIT(bit)))
+		return -EBUSY;
+
+	return 0;
+}
+
+static int tda54_scm_conf_reg_read(void *context, unsigned int reg,
+				   unsigned int *val)
+{
+	struct tda54_scm_conf *scm = context;
+
+	*val = readl(scm->base + reg);
+
+	return 0;
+}
+
+static int tda54_scm_conf_reg_write(void *context, unsigned int reg,
+				    unsigned int val)
+{
+	struct tda54_scm_conf *scm = context;
+	int ret;
+
+	ret = tda54_scm_conf_claim(scm, reg);
+	if (ret)
+		return ret;
+
+	writel(val, scm->base + reg);
+
+	return 0;
+}
+
+static const struct regmap_config tda54_scm_conf_regmap_cfg = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = 0x3ffc,
+	.fast_io = true,
+	.reg_read = tda54_scm_conf_reg_read,
+	.reg_write = tda54_scm_conf_reg_write,
+};
+
+static int tda54_scm_conf_register_socinfo(struct device *dev,
+					   struct regmap *regmap)
+{
+	u32 jtag_id;
+	int ret;
+
+	ret = regmap_read(regmap, TDA54_JTAG_ID_REG_OFFSET, &jtag_id);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read JTAG ID\n");
+
+	return devm_k3_socinfo_register(dev, jtag_id);
+}
+
+static int tda54_scm_conf_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct tda54_scm_conf *scm;
+	struct regmap *regmap;
+	int ret;
+
+	scm = devm_kzalloc(dev, sizeof(*scm), GFP_KERNEL);
+	if (!scm)
+		return -ENOMEM;
+
+	scm->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(scm->base))
+		return PTR_ERR(scm->base);
+
+	scm->unclaimed_write_access =
+		of_property_read_bool(dev->of_node, "ti,unclaimed-write-access");
+
+	/* Get register offsets from driver data (matched by compatible) */
+	scm->pdata = of_device_get_match_data(dev);
+
+	regmap = devm_regmap_init(dev, NULL, scm, &tda54_scm_conf_regmap_cfg);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	writel(TDA54_SCM_CONF_LOCK_KICK0_UNLOCK_VAL, scm->base + scm->pdata->lock_offset);
+	writel(TDA54_SCM_CONF_LOCK_KICK1_UNLOCK_VAL, scm->base + scm->pdata->lock_offset + 4);
+
+	/*
+	 * There is no way to unregister a syscon regmap, so publish it only
+	 * once nothing else in probe can fail.
+	 */
+	ret = of_syscon_register_regmap(dev->of_node, regmap);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to register syscon regmap\n");
+
+	/*
+	 * SoC identification is informational, so a failure here must not fail
+	 * the probe. It is registered last and released through devres.
+	 */
+	ret = tda54_scm_conf_register_socinfo(dev, regmap);
+	if (ret)
+		dev_warn(dev, "SoC info not registered: %d\n", ret);
+
+	return 0;
+}
+
+static const struct of_device_id tda54_scm_conf_of_match[] = {
+	{ .compatible = "ti,tda54-mcu-scm-conf", .data = &tda54_scm_conf_data },
+	{ /* sentinel */ },
+};
+MODULE_DEVICE_TABLE(of, tda54_scm_conf_of_match);
+
+static struct platform_driver tda54_scm_conf_driver = {
+	.probe = tda54_scm_conf_probe,
+	.driver = {
+		.name = "k3-tda54-scm-conf",
+		.of_match_table = tda54_scm_conf_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+
+module_platform_driver(tda54_scm_conf_driver);
+
+MODULE_AUTHOR("Moteen Shah <m-shah@ti.com>");
+MODULE_DESCRIPTION("TDA54 SCM Configuration syscon driver");
+MODULE_LICENSE("GPL");
-- 
2.34.1

