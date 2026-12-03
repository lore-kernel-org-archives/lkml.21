Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281776;
	b=j2s4dXFzs5bo01AxwSsspRuQAQM8xiyrNORv7/x9J1/nBoOW9Mxl1q+VsfFDSSuvjsLB
	 PGEcS2/LxzMum908m9DWS8GMv+uyeARzI1jrxM2CMB6eM7fTgm0arqAit1NjWPqDoh/sa
	 zIEz6kQKM0+romPU+7jozofa9wV6rzXjNmDy710RmOsaom7KaoaLoEDK/62zbZUAdnRVa
	 fe9cbhjpad3V3wlpGRsTimUbCveQSbz+QtNfnqUjyQEh7tkzJqF+cVIaCpQzJvDVIviN7
	 9VSyvCgBaZpC7BmdL9I9+w+NnEG5Z/0ISt6aMvDU2CC/87psb93UZogTLC9v2m8gv6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281776;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vq508TnyYskQI7WC+lqRIQXqyhV+TCTW4ssTXjHfHkA=;
	b=d2Z3QnI8D7xqd08Gtt7wQBNPjkWpHUjYCNFQVALyfYqCF0AZ60Kl9Ep/y/fDP5RERVUi
	 XzWKPMBU+fvD7fS+atl8K5xOCRFhoADK2SeRz4UewkrFSiMCk9MV4oxH5vS24KVpdYWVi
	 lGBDp7XzfI0KzUfxfOTiDiPChbAd1DnJw3hlDMgx7GHB6dIdwBB8dBs/WmDqwuMHA5IFw
	 /BmUNqXxktQyIkf3dTx5k1SbJNjstr78Pdi9lUBGuq0hOoRVs1/u6obwjPmaXpLg/26IJ
	 BkEPAi3a3eurK6AquYyjBk/3bw8xDKCrZSLmXP5AaTYIK9v3KG9cTzSXMPqTzMRBS7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=QfrpsTld;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=PFJSupwc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CE6606A334;
	Thu,  3 Dec 2026 07:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CE6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=QfrpsTld;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=PFJSupwc
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B36jMr4512244;
	Thu, 3 Dec 2026 01:09:30 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Vq508TnyYskQI7WC+lqRIQXqyhV+TCTW4ssTXjHfH
	kA=; b=QfrpsTldnBBiSuQpiKeD5orynFplm7o4PNPXNylERFFS+LX9zQgzjIsB/
	cLdAT1RPfcSshjo/mD5e6LibAxZaezMcJQ4Gclc4q2+M4OXUzdBFRX4hYTjNUduL
	jVQaDI50xgJ8bnCNbKHSBTcZbxoqlmXSRPq0ca1qotWA9pembP9+zJeekTz6+cDi
	BAvcOtkSqz35rAE6y+EKGwDO82dKX4lcaDo+kaParsO2Ta0Flvm7WdHxN5OjmBtv
	17E4o4df87lHUBATamF1w7fjs36Oo6DoZ+5Noc0UQve8PIHKBqDvB287B2ZZeio6
	vhaa+m1VAsppcq9o2MmnInAqbwzyg==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010049.outbound.protection.outlook.com [52.101.56.49])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jant74gps-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 01:09:29 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QrK9OdyVdsSpfBFddv1X8kp8sH+dUVe8ebtgjc93n9BocIEQT6OFRBDli05OqiX+5EVU/noE3pdVN7ySShrNftvb+TLOlwPvm4B7B9t4p3AV7Po3gEvRxAvDlMN+fLjBkQC6I4E4N3V23IldfEst7qSykTPa2l2gI5VMy2/ihTbgNPC3OrRtZhyXF5f0tpBu0DpaDihJOPNHRZQ8l19VVeY+fMR6863q1GFxoLdcejpCPdzpSKVnkdVm+wQaaRzx4Le2loKJQo00F4Ngf0WzDiO9ti0TKEAUodH60WzUmOiv4VRTHJJgi0A/JAC46ntvFlgg6h89nrgNSBmKyVtAaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vq508TnyYskQI7WC+lqRIQXqyhV+TCTW4ssTXjHfHkA=;
 b=UI5HwU6wPbGXHnbw/lPa42pmZmAa/9UKHbNm6fvbTrlMIyKVTT+67CY12xDxImeI5J/xNw9IpA5bf17R10+GqJF20ca0M6r6+6XlY6F+zAKaJd+l5yuchzQ/eh5TK8ygXb44ZyGdE2qaSVbsjJUNKlbfFsY9vBJCI56rmwkCcfzB1gU50pIva5CfPi4qPq0gzH21a+QqBq0nnhX4pN2uhT005+0BlHNzdvgvTqGMasYP7GZ0Ge6z1TizbsROymHuDYWK48OnTDFN2e79pkqivdeNNeU4PENAFu1BQEII6ng/3+7Dd/BRvdy13W9DSUOR+B1dqqjgKy6E77gugCTwlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vq508TnyYskQI7WC+lqRIQXqyhV+TCTW4ssTXjHfHkA=;
 b=PFJSupwceL58eC5pDQvETeKE3KoTU1IaQetaB/vyhQ5w81HR2jbTKN5o3Tzk6zzGPaw15pKVgVF0GNda//8ywnNYg4nFYyuPZzcejjiftfKDCD1eEJbsuKp3ttDMVR4HLCTFhbBJwWr+qaCQXncezyYUcEVtpe8VvksYIaZ7zCc=
Received: from BY5PR20CA0011.namprd20.prod.outlook.com (2603:10b6:a03:1f4::38)
 by SJ0PR10MB6301.namprd10.prod.outlook.com (2603:10b6:a03:44d::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:09:26 +0000
Received: from PH4PEPF0000B60C.namprd21.prod.outlook.com
 (2603:10b6:a03:1f4:cafe::3d) by BY5PR20CA0011.outlook.office365.com
 (2603:10b6:a03:1f4::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 07:09:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 PH4PEPF0000B60C.mail.protection.outlook.com (10.167.243.87) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Thu, 3 Dec 2026 07:09:26 +0000
Received: from DLEE215.ent.ti.com (157.170.170.118) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:19 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:19 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 01:09:18 -0600
Received: from uda1263461.dhcp.ti.com (uda1263461.dhcp.ti.com [10.24.51.245])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3797Wa3069243;
	Thu, 3 Dec 2026 01:09:16 -0600
From: Ramesh Ramalingam <r-ramalingam@ti.com>
To: <johannes@sipsolutions.net>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <r-ramalingam@ti.com>
CC: <linux-wireless@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: [PATCH v6 03/17] wifi: cc33xx: Add debug.h
Date: Thu, 3 Dec 2026 12:38:52 +0530
Message-ID: <20261203070906.1294171-4-r-ramalingam@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203070906.1294171-1-r-ramalingam@ti.com>
References: <20261203070906.1294171-1-r-ramalingam@ti.com>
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
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60C:EE_|SJ0PR10MB6301:EE_
X-MS-Office365-Filtering-Correlation-Id: 29726f13-b5f7-4ba9-80d3-08df510c5dc5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|6133799003|22082099003|18002099003|13003099007|3023799007|10067099003|56012099006|261022113327099003|261026121527099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	BDb9eGjn6wQrAbP47DIRsTq6W9LPRYByHP8cNzrdgBae9Q+4RXJ7VwnXzA+2KnzSViDhO8Mn6wMBDPrx9uOHhJFZLk4/JMfdsUvZqDlAV/6kHH6CV0IGn4c95fcxucPyY+dC6ZBbPwkm4+w68UPGlxd7qALRjh88cnrve9Y3JF6F/bWxkK42/a/TMJS1LbYho0XC7Cd+V9aWxFPvv6WKsIvSXPcQLywlHfLLhVXrmBOWICzfYkb0szzRTsDpTIYjfpPqdaUkQcbtjjm/vt3cziulZmFgoZbWbPQVMjjGvrR5BQtEx5AyPFqlyA4opYSjIN/T/nbeGZXWs2Aefq/1Mi5lmraodkMSq5qp3GKqsT6smAQwXbbr41aIirb0zT70J6Ysdw5DC5rZdCLnutplQdMAKGHY/UMytgI1ZnsEDv/Vz9wnPNUKeypTiF9wdIOKrtCteP96ipt2OMkPQCKS87zDa2AI2O/GTjxIoG+3reH077eo2ZBxWRx/RETYgcPrBM/xKFBYhDIvWo08IzMjINN69Ru06iafyRtk4B35VNrdA4Ew+vaRa0i0mV3EE4dtXtu1ERzc9+RU37yac6DBjATj4xyASk+mt54hDLdzSIkqnKHM+Qah4el6BGxgAR01/RmXKL1k99PoVyMcI2DRbA==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(6133799003)(22082099003)(18002099003)(13003099007)(3023799007)(10067099003)(56012099006)(261022113327099003)(261026121527099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JV9Km+xyBdctpdoeM4M8YeU3rryDomST4Glq4vzjAvRgtzacUq7IWcoH/mawftFajt+5dseoNjTTw8EjRSvxYrjYq1LpZKjQe5VeQ/4+5yBRxPuT2yOkgGwmcxlGnglmrV1xTybS3AAoHD00u7k/VcsHwNDDRc9EDA86zPNIiwOzQhFtgKLalxim/dEM3A9HDtesOf5ZcmaqYP0GdAsIM7CdOSxHQJxSBIqdn7UO4SryrxjplJB6R5Fbnw0UYIEbf0h8g9TZ08ROz6LiWdJ4TF0eou/Ff2eQe5C/QQUB9Ts7ZwqiVmLrzs8SQCWBEoFAcltfn9/BA5lS0ytz31j1O1/XUhWnTtIRGHyOp5VMP2UsQwPPGLmeQlmyzdpSEqKwz5e1wWvXczTUiZ3e+iHBeOfiq3tLYvaVU5SGsFWKldlF3ydI2UxOoEsIS8EmG3OX
X-Exchange-RoutingPolicyChecked:
	Ub1N5yiXJoIG+4c7aj98ygSmZ8euDpgBubiOcQX8gIo92VkDFNMMoHKRHkqu1tJYFQAZzo1hku1kg5K2VD6RTBtWJn9K4/EY0d1Wp9rNkJyvODwtahcXViubA/9ydoKLY1+qUyuiHvGjomXj8qgXKJK5XmtrllUAuliBbchDfO1zPcDm/PfE7E1BSXom0oyXfEUXiPgcCcOYfEenTbRhLZCqfr47I8PtfGbQLBy2P969u2pJEf7EEolN0nTBhSPQ0H0UZQx1iNLhi7s8hQ7H3liSDQMPriZituM+9IgoMAGvyuf1+62EuFUHWCT2hgePDacCYJT594vVPDeQzJjL0w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:09:26.3611
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 29726f13-b5f7-4ba9-80d3-08df510c5dc5
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB6301
X-Proofpoint-GUID: j-fjSTYpxAimL3GEf5SMQsBn5qJIy-ck
X-Authority-Analysis: v=2.4 cv=YJIKWhGx c=1 sm=1 tr=0 ts=6b1115a9 cx=c_pps
 a=gJeMUiwA5g2xtJW4k6eMww==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=kvI2zBXAK3qt38RCDHAA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfXyDXj/EO9DeK8
 e0xcxKVfYOkpMsh01WAbOzPn8dnJjNKkxffKDSSptyK74qYz/tP01bPHgPtSo21fTmkMI7MV9nj
 rKWdlF5Jju2bXQkqldF+o7WsOUSu9mc=
X-Proofpoint-ORIG-GUID: j-fjSTYpxAimL3GEf5SMQsBn5qJIy-ck
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX+7ZVM9xKUX8z
 xQ5rT6qaD942nWML4HoLznM0bDEeBkT1x8pKVoIZQ0Del6rx/9qcxinV/mr5Na6ZcPftMmhEomF
 x2vyfV0PwjAJfJrdeVEsO03ldt0uodTEWSKOCQVwwwvzhS55CbT1qYKilRz+YqPPBqTLudgcMH+
 pDRSiB7GwEL6huE8Fqc6mo34oeyWaYL7kFGEY1OWjcGFS1LHkrIQlmZBnF718uErOnEjwokJw4q
 Uk7CO+ZnzwIIVM8dTTHVKGFmnTjvhe3p30nPHnckI3Ck+AQbEq1xnfsTqCapUkWFMZvRUuAT3RA
 uJgkC0lQ9CxFQuxKtQrxC5eze7O9YuST9bralirnb5hN+vfEe0NdUvHEQKhJyojQl+yat/XurBd
 VR/zJCKYF81NJVZGcFHka8+6PC5sg6DH+JGh4zGhMFHliqKgw45rhczPtgYYgghrrgvspwON8EG
 0q4T9fDNaQMKdKCXqFA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 bulkscore=0 malwarescore=0 spamscore=0 suspectscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030028

From: Michael Nemanov <michael.nemanov@ti.com>

These are trace macros used throughout the driver.

Signed-off-by: Michael Nemanov <michael.nemanov@ti.com>
Signed-off-by: Ramesh Ramalingam <r-ramalingam@ti.com>
---
 drivers/net/wireless/ti/cc33xx/debug.h | 70 ++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 drivers/net/wireless/ti/cc33xx/debug.h

diff --git a/drivers/net/wireless/ti/cc33xx/debug.h b/drivers/net/wireless/ti/cc33xx/debug.h
new file mode 100644
index 000000000000..0f47942d4ecb
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/debug.h
@@ -0,0 +1,70 @@
+/* SPDX-License-Identifier: GPL-2.0-only
+ *
+ * Copyright (C) 2022-2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+#ifndef __DEBUG_H__
+#define __DEBUG_H__
+
+#define DRIVER_NAME "cc33xx"
+#define DRIVER_PREFIX DRIVER_NAME ": "
+
+enum {
+	DEBUG_NONE		= 0,
+	DEBUG_IRQ		= BIT(0),
+	DEBUG_SPI		= BIT(1),
+	DEBUG_BOOT		= BIT(2),
+	DEBUG_CORE_STATUS	= BIT(3),
+	DEBUG_TESTMODE		= BIT(4),
+	DEBUG_EVENT		= BIT(5),
+	DEBUG_TX		= BIT(6),
+	DEBUG_RX		= BIT(7),
+	DEBUG_SCAN		= BIT(8),
+	DEBUG_CRYPT		= BIT(9),
+	DEBUG_PSM		= BIT(10),
+	DEBUG_MAC80211		= BIT(11),
+	DEBUG_CMD		= BIT(12),
+	DEBUG_ACX		= BIT(13),
+	DEBUG_SDIO		= BIT(14),
+	DEBUG_FILTERS		= BIT(15),
+	DEBUG_ADHOC		= BIT(16),
+	DEBUG_AP		= BIT(17),
+	DEBUG_PROBE		= BIT(18),
+	DEBUG_IO		= BIT(19),
+	DEBUG_MASTER		= DEBUG_AP,
+	DEBUG_CC33XX		= BIT(20),
+	DEBUG_ALL		= GENMASK(31, 0),
+	DEBUG_NO_DATAPATH = (DEBUG_ALL & ~DEBUG_IRQ & ~DEBUG_TX & ~DEBUG_RX & ~DEBUG_CORE_STATUS),
+};
+
+extern u32 cc33xx_debug_level;
+
+#define DEBUG_DUMP_LIMIT 1024
+
+#define cc33xx_debug(dev, level, fmt, arg...) \
+	do { \
+		if (unlikely((level) & cc33xx_debug_level)) \
+			dev_dbg(dev, fmt, ##arg); \
+	} while (0)
+
+#define cc33xx_dump(level, prefix, buf, len)					\
+	do {									\
+		if ((level) & cc33xx_debug_level)				\
+			print_hex_dump_debug(DRIVER_PREFIX prefix,		\
+					DUMP_PREFIX_OFFSET, 16, 1,		\
+					buf,					\
+					min_t(size_t, len, DEBUG_DUMP_LIMIT),	\
+					0);					\
+	} while (0)
+
+#define cc33xx_dump_ascii(level, prefix, buf, len)				\
+	do {									\
+		if ((level) & cc33xx_debug_level)				\
+			print_hex_dump_debug(DRIVER_PREFIX prefix,		\
+					DUMP_PREFIX_OFFSET, 16, 1,		\
+					buf,					\
+					min_t(size_t, len, DEBUG_DUMP_LIMIT),	\
+					true);					\
+	} while (0)
+
+#endif /* __DEBUG_H__ */
-- 
2.34.1

