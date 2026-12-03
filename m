Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796314219;
	b=Yqy4Lfn1BPNX23IEHtKaIZgpkdTJBSRCivRWq9JjTdP9IIemhBsnwNMkFuAZYjWKnThe
	 B1ofORDpbWbQMtSZihu57SuDhJGbxvDcMPKQFPVgcvZ/lXyBtyUEKRVr2fEdxNPQMcd+n
	 b4ExfEm5mY5yIQwLby7DqE08WaQID+IveNm5KjDvd4lVhSEaYh9/19AUPnHfb4nAO5fte
	 9ChSz8eiVRGxu3PpDax8ge0WJSKNwMa+d2PfY/22YWcauM4h5f0MISsZ/TtVyge1sYYhj
	 XJYd56Yjyzo5zcSnle8jCXbMhTnQytLVlQRElJ4zXUPeje+D1eB8B87mZckNEAq7sLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ASR7MPrRHn6uhtg2tMy2OXLGoKPCAQHF55oYgWSkEb0=;
	b=ohRj1PV5KQOYFcz1VQJEYHs5DYn6BmiH063tqTuDJZgJJegUVtpiKRKSCih/IAzSnxHM
	 e0kXmC9Cd0PP/dAIR7N5uLbfxLG+/+Hsv7XW9mbjUyRvGkan8PGjIqagpvXafICfAytGY
	 KCIJ0dtQWQarsNxAoKBCsICW5KzNiZQzvgH/iSS717fHTejisjKHcWD34YQAxUwAFI7jn
	 2WIPGp86Aqs7AYI0iO1DyEymSN67syQS/u0A2CVnU35JdLVrwBpM16byWeEMfci69bL+z
	 i5YfHGLI/van8p6dKXjfW2fXfTQQHZQusa3UEG6KRgC4JIi/8C32MFR2cVOxjvy+I0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=RMn9oOhi;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=XXJWd6y1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBE9606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCBE9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=RMn9oOhi;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=XXJWd6y1
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FoRuD2502635;
	Thu, 3 Dec 2026 10:10:08 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=ASR7MPrRHn6uhtg2tMy2OXLGoKPCAQHF55oYgWSkE
	b0=; b=RMn9oOhie8QNM3n9/ljyWM6eWamrtG+Y4KeDHT4pgPYCRulJFahhmpJPg
	BpBIDkmMBDXgYx/E0jXJja2mwsahe9JStGGGCOMpMYAYvZDmrdT4b1W6m5WpxpPR
	65PIAtrUZCdhQUrSOWPD5giAyaL176V4sg/6mrG+jN5ORuIVta/JvoQpWcngNwm4
	JYl97aPkhWW+P/swp7BIapzMHfvJEkGzgzrq2Ag3llTcFxPDKe5fkWP9DZbOVSEP
	u4DJ3u3iLD4FLsKMoBeMjRHcSGwX759cygjprXkxl7c6FgN1ukDefSw59oueBnkB
	gZ/1v7qDB8jYULwJ3t3NS70ND3Edg==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010055.outbound.protection.outlook.com [52.101.61.55])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jb6c21vqh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:10:07 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R2vdzsYQCSKoIpiRW9BLZ70TXoGI6HrOPi6Y0UvoSiU8b4hq4DplA4cEVKJThWL3er1bINf1vK8JABZ7grq0V/fT8PbPt+lIW9ta4415n0lh90cdhknmT7qA3DJ+Hf5azecu3RP6HPv5WND60LzS786f8ftfg5HBnbmYJpIbLxIL4POGF5G03TVKNkXpATrfagzhKfHzMh/ZRfsYtpWXrc1lSAAL+JTi6Ryz2bpYI6oriUOYArOPLovk/oQhjwN5aE3gvQanEsNBZlst9A+eSkmomqJpL/vZG82wy9P10+B8vW289ulgde1qOmLsC/dE+vUuCf0AxmJRg7zUuzONUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ASR7MPrRHn6uhtg2tMy2OXLGoKPCAQHF55oYgWSkEb0=;
 b=KAzoGT9v6zD16SqdA5fO5lc3hcYVL1MCxF4q8TZIaBYhT2bj7kBAFxoAykV15cdxXCNkT4rnFVn00JLsqeDN8E6bSj5akYPKpBU3kjbtqBeya1VBMIttzqDhzEhdjj87XHrbkv/QgH1ehZfBFeNESFyf026HKp53wcOm02HjmhpHmVdT35vtMFsaV0r7+0V9JCGFSbCQxhlRypv4aKfnefzLHFQVShdvsqnG/k4RxQHHK3J3YuJwQbYZPqdEMKDvVmn5BOy2NWnRnfqI3LjzxYKl1QI22jDkG3BhgTIG/41qGGY71STatRo/oIblxNixdITLoskqhBaq2ZPdMO76WQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ASR7MPrRHn6uhtg2tMy2OXLGoKPCAQHF55oYgWSkEb0=;
 b=XXJWd6y1pqHeiTc96Ztblb2rFC9cFWmD5l1XKi0Wc/WvlEgICLjp3Y1IeUVu67g/hyvXWbCepnhs6S3ib03LWciBnlFK407GC4M7XvPUS+fQJCYZ/oxV/Mrq5oD7+XvjY65pDgO/9QWlk2NePtPzL7JiPubOFayueE6aNXUPSSY=
Received: from BN9PR03CA0144.namprd03.prod.outlook.com (2603:10b6:408:fe::29)
 by PH7PR10MB5721.namprd10.prod.outlook.com (2603:10b6:510:130::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 16:10:05 +0000
Received: from LV8PEPF0000006A.namprd03.prod.outlook.com
 (2603:10b6:408:fe:cafe::7) by BN9PR03CA0144.outlook.office365.com
 (2603:10b6:408:fe::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 16:10:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 LV8PEPF0000006A.mail.protection.outlook.com (10.167.248.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 16:10:04 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 10:09:47 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 10:09:47 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 10:09:47 -0600
Received: from [10.249.32.128] ([10.249.32.128])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3G9luD3874130;
	Thu, 3 Dec 2026 10:09:47 -0600
Message-ID: <69b96e7f-4c34-4296-bc7a-fc346fc10188@ti.com>
Date: Thu, 3 Dec 2026 10:09:46 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ARM: keystone: Fix OF node reference leak in
 keystone_pm_runtime_init()
To: Yuho Choi <oss.patchbox@gmail.com>, Nishanth Menon <nm@ti.com>,
        "Santosh
 Shilimkar" <ssantosh@kernel.org>
CC: Russell King <linux@armlinux.org.uk>, Kevin Hilman <khilman@baylibre.com>,
        <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261124154623.340362-2-oss.patchbox@gmail.com>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <20261124154623.340362-2-oss.patchbox@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000006A:EE_|PH7PR10MB5721:EE_
X-MS-Office365-Filtering-Correlation-Id: df46dc64-956e-47c5-0f8e-08df5157e464
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	HJVP6svOnP4eH3QlCVXBLN+mdxAmLgQtIzIe3/lgsj1UMkPyeeWUlhtoBa/MI/ng6W1s1IWtYhH+UWlvCzXxdPCMlc7p+zbKofHwFd1N0cQy02wZzWflaTx2PiELJ74qcIbxguR/DqeB2FYPfw5q8MJLB/y02z0V/R3guRsWn64NRC42F2sHV/NBAfs8eKdJtlzSBdd4Nj32KCuLe2QVDs3aeZZogtWPiJm0ynf6xPPRQ4vV17cXP4/6DRg51MACk/K0UA4hVDU8vNN42wNbX2MFB+zeAd9GbWjV7N0Grfp6FBNItp+Wj39wfVeKahjl3W7nny7DxhzswNbNQgsbv9nLPQEadcZaJDH5YayQTmSIyeyoY2rzFjU5R2pmNKvzOaaP2a8ZONypBs68K/2o7FhMKqbMfWLfVVJr0KXHjm3vkFp70pG7ZVIjeT2MaJUaLRzQn1bRW9VZ/Ytlaabfk/5SNMEi+NWN/WUVMXUavXgn1LQ4UpeZCnJvmoi736GZzvgHtcY/Al2KiBvoTI6PZV1Rcj9WD3gNwmcy3TDTnW/s2O/IIpuSK50WPjjXTbCJcq2i2aKcWzYyicZAoa/znoPafdnx5itilVUSyhkPHq9GVG1CKDLTWbbEqH9EG/1HHSLJrax44Rpu7PiE/3ki8LrfTv75RxSt6ghrFp8PBqadw3T05oFiHhrDMIKCAwxi
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	H6kZy0P+Gj8g8MJIEUKCYZkEhflYvJUJWBJ+nTfkaSaVXpxHyko7BTvAmyKyVsxRAyiSTRu8BCmIYZgN83uTxJoSWSbM/rz2cscbdyjWZYdNAFPHu+UfEo5UBizbSIobc9mRJMoYYa0cDAqqZacfB0EwzsQ+zgxXX78BcNNyaRbh7F+hJzXhADMhgqFRoWD/+cwZ4EtEF9YaGEQeSeQeOjQVGTmZ7naAD6U4qWLLIq0xEeUIRCjbfB8T/ngKstsbxVkwEe7ubLjeMEkkbs5IsA5HSQeRMLqE7+98pMPP7a6IlRdPgueYHgbhNL7QvSz3l3+G2QVRVgL1MIiIWve19CpPhVj32/ecl3a+jRGaKrrLX0TA/6O3z+abVjWpagULj6Cp8oWdn3yMs9TZze9BaXQwH4A25iYJNDBLO8Gm9D64hRA/yZ6dbAIpjAf2gZwU
X-Exchange-RoutingPolicyChecked:
	RQHGY4XoVS2e1x0kvLD2zNLe0ZARk+qnsifvsdH68j8gl8FoZAcdBqynP95ulDpg+UJGRzKhTj0hZp44Wjq7BrVSXA9XmMSvH/6PpNqBlk8XBYaXgwJmYMp46NWJVStMbdu9LAgbnoMSGwJfMySjNyunjIV9mcXCgJEyIzpEA/cN2s3d0f5o40FJxSJDHmwFSG6V4kcCSPKoDNyrVeuPJzgQM4MS6gNPGpR2nWxlENr8A2GFQjo86CR/4ozqz3gjy8niY8TPcugtOFEtxBHbf0xdG0+6LdGOdDxKJN+R5fFqW+av0veAHeKxH/1NEW0sDc0oH2zj5H2c3/NABLOZww==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:10:04.4491
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: df46dc64-956e-47c5-0f8e-08df5157e464
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000006A.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB5721
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX9yeMaCjTqRFq
 ugtskDFr7RF4jTrC7yOD0bogs2gQKjCQBmhRhKu2kda3QPfQso8nw6Mj02XJMcE3Yzzqqfi5HLx
 QGA4tb5rJWKw01AHV0BWdf1grV8jDAK6ecQ4adsiVb2NVx+x/QcaSwbWccx56QCCoAtyVGRDptn
 OAkSYA86Y1A9EzwtM4h26gyHEJa3Zil1bCsX1e6dzza8cfdR68vHszFAH8rOqnddJhuRo1s/NGO
 /qGsVS0FpZ6NCifuLWCyr23I0kDshfs8nv5DvGH27hT/d084RqOXfH5KRKdCug48l5nYoGL2klv
 5vyAoweUXkFjtIaEMSG2ehmm/4goFCKtrVhDagS6S21DnAob9IG3Wylzc0BZhC6CAu+Y0uEaBpp
 F6SNRqKQ5clYGybCovdB8+rKX5tZL1OcujhxetEhjm/ygIr+YtgUfGnArnk542VW7N4qNN4hywj
 RpCIC9JhV3+6uWgHXUw==
X-Authority-Analysis: v=2.4 cv=eLOGH3p1 c=1 sm=1 tr=0 ts=6b11945f cx=c_pps
 a=WlRzkYvQEyJpYq9ouSSplg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=pGLkceISAAAA:8
 a=sozttTNsAAAA:8 a=o8kese_v1-KfOfDC158A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: _uzYaIgRUQms05PNnvA6Vv0EZXvruav0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXyJr93Ei6UXPs
 sce9L3UlnW/rB+8gxDCo6Zjb2cHg3xoFHF5xqH7R4PkX0u4QCtjQBpz9hZKsv+pLO0qfLhZ9unF
 ijVjDLY/qBNloD7a4sh8pRQL4tSYwGY=
X-Proofpoint-ORIG-GUID: _uzYaIgRUQms05PNnvA6Vv0EZXvruav0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0
 lowpriorityscore=0 clxscore=1011 adultscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030064

On 11/24/26 9:46 AM, Yuho Choi wrote:
> keystone_pm_runtime_init() calls of_find_matching_node() only to check
> whether it runs on a K2HK, K2E or K2L SoC. The node it finds is
> returned with its reference count raised, but the function only tests
> the pointer and never drops that reference. keystone_init() calls it
> once at boot, so a single reference is leaked.
> 
> The compatibles in of_keystone_table are only used on the root node,
> so use of_machine_device_match(), which checks the root node without
> leaving a reference behind.
> 
> Fixes: 8620d2c536dc ("ARM: keystone: fix PM domain initcall to be keystone only")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---

Acked-by: Andrew Davis <afd@ti.com>

> Compile-tested only (ARM multi_v7_defconfig, W=1). I have no Keystone
> board to test it on. All uses of the "ti,k2hk", "ti,k2e" and "ti,k2l"
> compatibles in arch/arm/boot/dts are on the root node.
> 
>   arch/arm/mach-keystone/keystone.c | 5 +----
>   1 file changed, 1 insertion(+), 4 deletions(-)
> 
> diff --git a/arch/arm/mach-keystone/keystone.c b/arch/arm/mach-keystone/keystone.c
> index f63671a3024c..4e1f02a73887 100644
> --- a/arch/arm/mach-keystone/keystone.c
> +++ b/arch/arm/mach-keystone/keystone.c
> @@ -53,10 +53,7 @@ static const struct of_device_id of_keystone_table[] = {
>   
>   static int __init keystone_pm_runtime_init(void)
>   {
> -	struct device_node *np;
> -
> -	np = of_find_matching_node(NULL, of_keystone_table);
> -	if (!np)
> +	if (!of_machine_device_match(of_keystone_table))
>   		return 0;
>   
>   	pm_clk_add_notifier(&platform_bus_type, &platform_domain_notifier);
> 
> base-commit: 8dac6df92a2e66e2098bbc69061964cfe7e8375b

