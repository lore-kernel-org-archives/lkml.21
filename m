Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796147074;
	b=T1IY5u5hjG1DyUPMiNDYkzhRE9uMb3QdCK7EbGro/wQBrj4celuAMJ/aQE29sx/EcxBe
	 CRtU9I1fTN/BJr2tfyb72q0V4PIgbJ3PpxQD5lVDbjbT6cnI8n45NRXFOqGlw7x4QV3Ry
	 +9Pn9baMw7dJGnJeDKduQXFNhCjLqa5YhoiO933NN2w8y+S+vWHGxThj9GGrSSY8oxGEz
	 nyuq/M8ZGS3PfZwJr8nXfbq0sIfiaJgO1lFrVR/6mdlQfhcSBOIUk2M48nM0qIJLhPaN7
	 /BHC8Qbaikmq2LIFXhB9bEjlxh2yNvh5yI30TGu4t72aEcSAvRWFtXb19lxQWSIVubw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147074;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AIiHbP3aslU1B6Ykd7qKkfTrH7srYX+Ak4aS87F/kqo=;
	b=JLBEoCUiwfyRs74R+k9Gkx6Li1fLEXjOwm+Elq1LTLzAGtvJVRZQ1kV8ThdsykfJSLMD
	 ENc7Wh31gLGcsx4nvocRw/3pmtU1N5vjQK7S4FSRksbXkb0QFXD2boR49XQaZF5StIVyt
	 a+EjbExB3ZGeVXbLe2D18HSZjcr6eS7WVSGBBIie2g4Isf5YfdNxgqhHBwdLSdYavvOnm
	 0sjC7Qn9v7KoMYxX5eju4haH7Sx+ZsMpLCnOKZZCNz0XQYBgX48v45R51c5taeQI3Xo2I
	 l7EcyeydpVfh9cji9fF0rJ+/a6cj3BALplvUyVPTde4mQ8SIvlsInpO2iC/YX58/XlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=A9HfO9m2;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=bqtvdYwa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27934606A31A;
	Tue,  1 Dec 2026 17:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27934606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=A9HfO9m2;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=bqtvdYwa
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1G6iZe270777;
	Tue, 1 Dec 2026 11:44:22 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=AIiHbP3aslU1B6Ykd7qKkfTrH7srYX+Ak4aS87F/k
	qo=; b=A9HfO9m2yHhuqjGQRyJVKRPhJvlWnzTDwvqAE0HS5K+vFkgytR8iJMVd0
	wniEZfaJ1lSy4q8F8FuwFEsU4SzbHcf5xwkn8dBpfE4OPGsCTNKO6wvWxb84HL2y
	NvZHO4qxln4sjZi7VDCn7ZDP2946tG320EdY5KufyyjPaz406nKe5m/gFNMPgKeB
	Vg4ylWRFZgbQ8LBMzi7a3D0kl6fsl8TAO9a8MiYD/eGh20n+Gmox/X99lFqvQC0o
	/vE1yMADqLjVhKXoqNnFjq37JkOV2PzKSFAvasCNZzFs11YtnmzlsInbtTABb+6N
	pjEIICvJkZqAMX9C/GrJWbDhavJsA==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013069.outbound.protection.outlook.com [40.107.201.69])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j9wfma93v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:44:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DsiR//DbzOnCdutj2YZJdeWQfmI/YY7/8o5UI5dSJuc4P1XXfTB6elj01w0uV4gfeCZqzwZdZlHasNxS1GgA5a7u4RdFB+RdGQVrLfYou7cVPyubF8qRk7jkqe+OxpgUZz3wKcHcTsyU7TdetbtaTBrxtP6uosd1km6jQWUAAdvu5rO/vuJI/tEG6Alj2RqS3LVGx9opXtLhdBLwvREq5EJOggIgvdn66//0L/iHb/7YpKUoBecBhN601mEWqwuY95u9QdYEYctWcHplcbMPOx63VPFhlzPMoVzlm4vlSAa36pxRErMZXab3atziFsOJBnHhDjVVf9nblB9XwWIO3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AIiHbP3aslU1B6Ykd7qKkfTrH7srYX+Ak4aS87F/kqo=;
 b=iyoSFU/20XeS3SwOdtRAqzS7VI8T0idslKqm3vRLR21LDrEHuEqvoU62Vm0wbDZsGoxbvTrAY1guipaENfyfquPZovlJKAhCDcAAmV1C910N0mKxahqcB8KWJgmRflF2BmcPjrp/0znXC2/RRRSAd2Wyf29+a0GcqslJ0homA70aF6gJLeCYCwGSEW6rdlsl52aZAzzM06o1RbrcJT0REcYYJKcQJu+9Qh/7m/QpU8By9GfgPFfvSQZmAQcHHnv9drgnbwfJ+k+tgNZ4Nbk3CI/h27mUtyIFPiHeMkQ++6AIo4a5Z5uyHtufTT4ONaufAM1jUL8dmO6e96LOGpbwQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AIiHbP3aslU1B6Ykd7qKkfTrH7srYX+Ak4aS87F/kqo=;
 b=bqtvdYwayx52r37soeGwglhmjJWfbYjZXxPuFW94qheWfZK49F8EWfYJ/12vKJZLmZj/TdSnWfsgPkuHMUjO7bk+gHKkaijC8uj/ZjUcooL7DftNgtxIu9a/vYcvNewEknBcv+5sf7NlJt7n+iN/ibzld+1du0jPG80YqOTyNNo=
Received: from BN0PR03CA0052.namprd03.prod.outlook.com (2603:10b6:408:e7::27)
 by SN4PR10MB997945.namprd10.prod.outlook.com (2603:10b6:806:504::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:44:18 +0000
Received: from BL6PEPF0006C3DA.namprd02.prod.outlook.com (2603:10b6:408:e7::4)
 by BN0PR03CA0052.outlook.office365.com (2603:10b6:408:e7::27) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13
 via Frontend Transport; Tue, 1 Dec 2026 17:44:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BL6PEPF0006C3DA.mail.protection.outlook.com (10.167.249.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 17:44:15 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:43:21 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:43:21 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 11:43:21 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1HhHdi2902791;
	Tue, 1 Dec 2026 11:43:17 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: <linux-arm-kernel@lists.infradead.org>,
        Thorsten Lannynd
	<t-lannynd@ti.com>
CC: <b-brnich@ti.com>, <praneeth@ti.com>, <r-donadkar@ti.com>,
        <devarsht@ti.com>, <kieran.bingham@ideasonboard.com>,
        <jai.luthra@ideasonboard.com>, Nishanth Menon <nm@ti.com>,
        Tero Kristo
	<kristo@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski
	<krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261105033224.2880607-1-t-lannynd@ti.com>
References: <20261105033224.2880607-1-t-lannynd@ti.com>
Subject: Re: [PATCH v2] arm64: dts: ti: k3-am62x-sk: Add orientation to
 IMX219 sensor node
Message-ID: <179614698573.894217.15517284520877784747.b4-ty@b4>
Date: Tue, 1 Dec 2026 23:13:05 +0530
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
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DA:EE_|SN4PR10MB997945:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b7eb19c-583f-4a4f-0142-08df4fd2b810
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|261009223027099003|13003099007|10067099003|56012099006|261022075727099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	rJ3mQz77I9gLHkO7FkQ6yhkGdmdV7dAr8+8WE6XNAifpfqqvvRqvkVEbF28i4GtS8C1JeW61m2VlNqBOAfRXxL0LFTWsVbwUQZI1hvqc/XbXoZS4UQ57JDPYfHvI+ykVE+LfBnk09MK2/RarSjewjVzcyWuPGhinYwun4Gt+KF74kNL2HQdPgxjqkrIZkTJZ0h46GIMLnepHEXb+/HD5X7USpYLAk633xDFyr76EKxjEzyxUcQEPjNAxAFnh1khGuevQM697S09A5GPAwZVSDBlDKO822bXcx33U8tiA0VRrlEE18QSy104C5FllvtP98684S5JvdpRsooqfkzyC6enLi+aHVXjDPxGhJRW5qBTxbk6T/DNeCNLlnK7db8SnUWsuIIcpeTr0z6ev1Z9Vwn2b+JaS0gwDrVBa/HlcJivUptEMMVxLBGKevlFssXSlIIWfFj57IbOn7D2ThCnzSchriiJF0RyjGyrZGkeYV2zMRbpRl6YuPJ4teNppgibe5VkPwWgHrTvSlchfJC9kZu1Ct38u3Rk2ASr8h5rmnQSLSduWV4SUWWXf3F8kj+cbTrBbj/ortZ7+pR7FI3o2S96LoralKJ+cX3QwqScIejlgTAECmlh56ue9h20nZLKXZP9dwsx9Fh7LpgYVUAbb4g==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(261009223027099003)(13003099007)(10067099003)(56012099006)(261022075727099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	W7JvfrzG/yKnlpge7snItcdvItv/krMOXzbR6ibUuVKNNRcngrTwj7X0zK0psCuT6bU+BnZ+wUgI3vLcXAWGqf49VWmWxhHxYhoMQGLNj5bAIX6Ctyulf8W32FCLipRH3iAMWu9WOIXyyPok8YP5c5icQCVmmToha4zsANLz/BLPIeMfd/WLofEeSQyuBg2uKUcfgyPLXS+cfMQWTMPAiGweuLLTRPli85aLBbnV4MhRi8UEoeExCn5gjoGLazo+vvZvDsiybhi8zUqSuT5u+XMhay+O00w3WqpfGiU2CEvKtgJHPJQ6V4QguC7OxKLd+hlkm3pQIEty6/Sok5tCctne9a8yvc20Oj8TdzgtYGd1EHJRchRQaiSegmWhsRXwa4CB261tIgazB8JGHILHTOIk02CJ6HNixM+KA8LLNKUADxYczwwYZzdAav+KZ0HU
X-Exchange-RoutingPolicyChecked:
	Zy2qXfSe1GhoogKZsgUrvuFGAK1+UyynUz22EO9P6HRxHz/wvJnYFJGilBWhIDK5iDU34ZS5DUmecMr4mVQuEmNm7TcALKiS4w2LK9pqYVB4JUqHbQ3SvXwd+g9gldcge2OW91p6/McyBs2frDeqSNPWupm//bA88eiwsgNFWo1/eoZOgD4UQ//jsfuu0xl2d7WVc+blnrlyVyDHI1m72TSQR0j62qL7bcTsATQbZWMTZbsJAkOHkfKz55WB70I5b9BRZ6XkGnKsqgOMUpi+V9o/VsuKtA+Vv2O9wERBgL+ixUjPoIKYlnSK3Esg7Sw47Mi718gq8GzY7r3lPNChOw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:44:15.8551
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b7eb19c-583f-4a4f-0142-08df4fd2b810
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DA.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR10MB997945
X-Proofpoint-ORIG-GUID: _seRln8GoC7ECSjn2bH5q30T_Jrn5kcu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX9ahW1Fge3jzv
 P3QrQynG7DW13/Z660ZvgTm4aYHUoyE2eHAacyVYof/WPR/ZVDoO0PZdiaexBgcMkHVQE2XOh8d
 CAaqvNIvj3lBCdRvLK6+wPAaycd4geA=
X-Authority-Analysis: v=2.4 cv=XcccX455 c=1 sm=1 tr=0 ts=6b0f0775 cx=c_pps
 a=x8MjW6KKBoBq+i/1BMmcjA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8 a=G6Yah0UILDi6cGWwZssA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfXycplRIG86aP3
 g+6yqqxtAx79KJ/ld3mQQx5sHgyDGt2BN+UlsWXcOnCM9vXvlF40sZpAJpNhpiQZPsN6vCeQBMT
 6aKICz+jTQtAJuJt6G+Li4uKG3dXNxjX3dkjeHafpcGgaDpJuk++1bd9khlAxUv0R5T1hndOKqh
 4loIn3JA5EKsRNEnIAnAqHY0BRMrb8ubvCUb5tLUqu07DddNuh1Fd5dYW92d715/vRxyWQK6n5I
 PMHnfdFToimj8/Gjk8XyNmHyl6GuhGxSn5zMdLjbz0FO6ONyq/DHUE9blvVqCuifM7CDm4w2rzj
 vmGaYh6tS9y7n0QziarR5Bvz8aPhrBHWMB/JMBCqi8UE3CHDCR+du0WwMEs5qVTDGUGsu2CMWJ/
 U/OmKMvAZLdok4fkXk95BJJuJD3o1gz/oa/FAsyll8A44HxvKWGF/u1gxdDoTiQIYdh5xL9etyv
 7gfOYtFLg9+lgzdwYwg==
X-Proofpoint-GUID: _seRln8GoC7ECSjn2bH5q30T_Jrn5kcu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1011 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010070

Hi Thorsten Lannynd,

On Wed, 04 Nov 2026 21:32:24 -0600, Thorsten Lannynd wrote:
> arm64: dts: ti: k3-am62x-sk: Add orientation to IMX219 sensor node

I have applied the following to branch ti-k3-dts-next on [1].
Thank you!

[1/1] arm64: dts: ti: k3-am62x-sk: Add orientation to IMX219 sensor node
      commit: f8b73a7e17f05093d9fecec68e5c2e683bb4a516

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git
--
Vignesh


