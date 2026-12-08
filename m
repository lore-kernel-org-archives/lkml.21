Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796766839;
	b=dLbf0k7H9UyWlK1lSEf3pOSQ7ja3CSld/+8Km1GFluvrH1apc4AyvKisajuwZ3khLxx8
	 Bpwz/I1Y6GHvZkQF3jhZ67fjJI3MxkR4a6SffdHFHTX5DR88rMnfLsNZDrjhB8zjxRE+c
	 iMRAW2hDuXbMUyyBRUnn3R/8keMGg0TltjU2CxMoa1/4StQq6+u86uA+iKNrqJaGf98QQ
	 YqBGm88EqHSmfXR7PgyGgjy5uR091CqLqmy/s35mW7oOdpoOdjt/inDJMlikuqbn/CZ+8
	 GNyMUv4mFCYNDlTx4SVD4HDSwsD/2Z5HhQ3VaigHr8W6NwwKqixfTLizm/tPzAk41Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766839;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HaJqDqr6vZ8DFtP1g3Y7KpxnbrjD5jITpuYAz8JlgZo=;
	b=5DYl90AhHqdskFXwgS2apUOnHXZnGeLGKtIZ309J6bgUELlrnjPBRfm7J6PMJYpI59iz
	 6goEk/cAUIEnnQwSWVcDNSA4N0sH7rorYXFp7t0MILCNZFADGc6JSpjFHipRx2CB98OPH
	 p5+q0YCubY71J8GcufqvrPbUCANB67zchi5L+6TXudnoZn/OVN77A0mwT4HaRHjB9modU
	 CRKRP0PDMc2YYgqnbfOOKd1n/Hu8vz4ApSiOqEhk1z+sEJPEs5ADV/LzZSloJ5tDvgJOI
	 GB44ML1rJETksFiqrP+RCM0YRUdyrF7OiqmAEYoZZIydocZLCDYmNV0mboKGZg+OEYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=qKnK5aox;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KnkoMtca;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F61606A31D;
	Tue,  8 Dec 2026 21:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F61606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=qKnK5aox;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KnkoMtca
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B8KjRDi3790350;
	Tue, 8 Dec 2026 15:53:39 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=HaJqDqr6vZ8DFtP1g3Y7KpxnbrjD5jITpuYAz8Jlg
	Zo=; b=qKnK5aoxGQygkIpF7lk0V/7TU0DGqw5GwEB8CBwx9TCrhiJzuwQzLvvhB
	k5yiqdTx6jW/428u66lXtGbSrQxSNXvgCYErsmnB5RGlRxmjNSEdrC8IGuDQmR5f
	Dlhpq1N2Zk2G/pSLkkpLF2U1JaU7iPBXGy5vVrloQiCjngDmne3CfTjuo41MvH49
	/hAFVdbmhXncMuYbcOsOewhwkPMaS6vLK1+Ahm0RrscWNATdgf/AwkL+pVscRl6o
	BiYv5Z4IhAxS9BCuNYDr2xR4e44WdOdi3jgJh5ZDHd6JRbIOv8zUGCLUjOnIecft
	VRRWRagcGxzDWxm2x3x2kGCF6WZhA==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010062.outbound.protection.outlook.com [52.101.61.62])
	by m0380145.ppops.net (PPS) with ESMTPS id 4je8awds37-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:53:39 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=taOLaQcUSFz0QMXi0W6glrjpHIhb2xKTB8zubUosBB+zvNWHr0Bc/9SiZ0hzm2sHPCVhsAgfLUR/t5dFZtQEki3i8whILbWdeG4Q2Ju8glkRu+7V+gkFc315EcLBUklRYrmLDtZlp/5IumkePCBgXm0XY6ulAT47mx/DwkZoohlL3MYi020oIVmFYUxif3zLmbC09F3hjVBTxibGVZKwuLOnMHUkaxc8oGfrjwSl3YICCFhGggcHrt+UbgI4herSFQp+kFLbgbkxGuBZeyCt38ccfA3upiH6eHrngRLx3+nivWPSUp0e7Kzciyp0taA1YwCOBdVj4cOCOZlYm2sMrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HaJqDqr6vZ8DFtP1g3Y7KpxnbrjD5jITpuYAz8JlgZo=;
 b=cds0/d8VNZl62Qp1wAL7LygAjSJ6P22UoEHIfkGTfs3PDhEc5f+3yhSOC2v+xCgbvZEzfkTJBK8SulHoDxZYgcoOOIz/+WOX7oLMXz74bvikzE14OvlfNiSMwtEIcwSToz/S672A2AI12mFMMLMA6F4Kbn4pAOLwLp5m9teRPnLbK5V0Z803aZiG5VjlIDSfUNc2TCs6yM3FyY4Maz76bGt1HauVG6KhZ67X+wNc2LwUIMAr5sLFpp43GTo3gedvJgF5U120UE4iKbg83wqi3rqSpzqcxAs5uydzA1c36oqjUpx6QhqtibblBBwj9hnCZWlikZcp7Z0Tg78fO1SJjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HaJqDqr6vZ8DFtP1g3Y7KpxnbrjD5jITpuYAz8JlgZo=;
 b=KnkoMtca2r6sChhChwJYO+rGDIfjV4IUvOfgLAkbwzYtsVWcLqcqVVRJCqmGPVATnSG+9LtqawcYeptYGPvUw67wJmurLtCCeYFUC4dcOQ7DcTTomr43YJTuUPzFPJPnE75PYRA6ulmhUd665sy0wvICmvAqv52iGKqY6qqocPA=
Received: from PH8PR07CA0037.namprd07.prod.outlook.com (2603:10b6:510:2cf::17)
 by PH7PR10MB6402.namprd10.prod.outlook.com (2603:10b6:510:1ac::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 21:53:35 +0000
Received: from PH7PEPF00000011.namprd21.prod.outlook.com
 (2603:10b6:510:2cf:cafe::d) by PH8PR07CA0037.outlook.office365.com
 (2603:10b6:510:2cf::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 21:53:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 PH7PEPF00000011.mail.protection.outlook.com (10.167.243.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Tue, 8 Dec 2026 21:53:33 +0000
Received: from DFLE211.ent.ti.com (10.64.6.69) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 15:52:42 -0600
Received: from DFLE211.ent.ti.com (10.64.6.69) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 15:52:42 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 15:52:42 -0600
Received: from [10.249.35.225] ([10.249.35.225])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B8LqfOx1945803;
	Tue, 8 Dec 2026 15:52:41 -0600
Message-ID: <388bd0cb-f5ac-4d69-9ceb-512cb7ff41fb@ti.com>
Date: Tue, 8 Dec 2026 15:52:41 -0600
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
Subject: Re: [PATCH 1/3] dt-bindings: soc: ti: add AM62 DEVSTAT syscon
To: Rob Herring <robh@kernel.org>
CC: Ahmad Fatoum <a.fatoum@pengutronix.de>, Nishanth Menon <nm@ti.com>,
        Vignesh Raghavendra <vigneshr@ti.com>, Tero Kristo <kristo@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <kernel@pengutronix.de>, <f.diener@pengutronix.de>,
        <linux-kernel@vger.kernel.org>
References: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
 <20261201-am62x-devstat-v1-1-f4ad99454fa2@pengutronix.de>
 <20261208163534.GA449882-robh@kernel.org>
 <7fc2010b-b2c5-42e7-981a-5525705d44a2@ti.com>
 <20261208201140.GA2241606-robh@kernel.org>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <20261208201140.GA2241606-robh@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000011:EE_|PH7PR10MB6402:EE_
X-MS-Office365-Filtering-Correlation-Id: e996665c-7973-4851-048b-08df5575b44b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|7416014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261009223027099003|4143699003|5023799004|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	gPMNLG+9jVBElyfTFDvbfoNauDQ3zBc4WnGtHvtNwilPP3n6RrECfnRM2bLImZQl+3NNT5dDvi8iiN2dwNVG7x3BPggLHjax44p6KCJ6B719FlY4IX7OxVmaSc4Njk1b3Kz8z15A2qVMWWXjgy8cF/4TM3yF3UTdaqTuwmPrpc20hn3UMXB8FsBXnDYw1Ud/SWQeSs468+D4OccTNZJJSxIyg5c0bNaN/kJgTU4ZSSSi7p5x7/RCfwxuXTwVuz0fMWiqZ5xbox5XjPoJ9Y5hS6Gj1uGiR+nNc28TrjhMGxf2Temze07wX8UrtYmdkII/WSUu83rT6A61eux/yA1foyjx7DpBUhLcB4K+XO+SDlNieKijtmGLDctIjGfBVhlhYdtuWVLduw8ElciXirOeRfEpM0d4Lk+wWdhYiUs4KDAEOgdWnaNYXE8FjlvSqkMVsdpKrnPBB6EldFgcD3xwQcYiqU8vGiWIYdatPCVbkiXWZXKDhf08QsRbKbtAvM0nTb+Aoivd/sDYkDDXNXE9JSsXKoUt30KZbBRfDDpQxzMaClu2kvkXQut6rlFZ6ELnryTju+XutUvWpFut5q6GjMSVkr/VXfk9YHiq22QHrno02TVWcP6NEBxdQUQa3EWTG1GVDNlfE8gGnRqRVP+4hA==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261009223027099003)(4143699003)(5023799004)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mOIfD/xmNclnFfBpj7O31uGZznbBJ6ImD+rg/Z0j+v+XHvQ9atijBZeZvPJU6WW4dwvjgJTsO3QTQHWmLdJQeFDWXFiM1I2ERtKW39y/5NM5opF9Prf86iImXpsBTInyFEcvYI6B8Qc7p4x8mBDy9SR8wVz/ODqCFtn+f76nrtICdrgxw6kiLvP07pZJXbPxf0dvY9Kti4AMRrZKki2JIhm9Q8owxOn23xS7d5qyKaM5oGQo5RnCz6I2UPECzIzh9DZ5L0qs9TMAJhu8HSQxvkAt4aMKYjFijPA1D5aWWhJRGL7REOBmDjPSXLDBnPISpPKVHWSVxsIQKTwh3EFToKr9HsBz0+euRYSZ9joK3sYfTYV867fG/wtZZ7u1QrXREL2j380H3z6uzzQZj+5TKZ204cFIpRsyn3O4BmCZSGFLz1oxDOWV0ZHJu6H3yGXw
X-Exchange-RoutingPolicyChecked:
	OPeEL/uIkaSDrbUqC6fqJv+9EnYkd3A++JrzJIakLPTBkkhEgsLmMVUcWZAO/dO4T6c5v1eud9kp7OXnePsatDyU7WXuj8LsB8Q6wAO233pdIzg8v+LPhtv7w6GMvkHkxt194DgprLZe6Mq+Tk6h/eIv4+fC/hTVZNrrjOnf9beuIsWmWeluJy/Fh0Q2u+/RvTR1E5Pd0iErf3RVjCJYlmmVZj1wMvDV334yoG7M8YdJWQt7lZy69vyH9nZtzubagG+SE8wsYSXhMxe+r9onV2Ik7aI5RFaPGHdXse4cXV5RVh8d5T87yOKjsEgiEtyvLhvdUo0eQ/EwunHNajsy8g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 21:53:33.3237
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e996665c-7973-4851-048b-08df5575b44b
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000011.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6402
X-Proofpoint-GUID: dn5194uhWvYLsoHUq8UpHStsxFu233QJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4MCBTYWx0ZWRfX1rO29UmuqOgr
 XR8L3wgly/fHLDivjzo+4dnU3lpHTkMT17KmZYlxZM2YDRq1wgAJW2ZVPLycO+1eFFJ4ZT++U3v
 2khVpjjS4crRdLSfFf3SBUd1scWBF921kJs6Y0gshgyilmvBuNVMkKJMG1zkucDq/bmTg34Ovys
 NfHJmKmHXczvahgXlQ3vK7QIglffovCRiw5OOxEZFhb1jYFZWs9hyVeWcxMmOQkNIXDpOYsexpA
 WYEFXgqTRpMX0Dsfj2NpbPR98ZHYGeag/C5yEX8DAwkZCcyWBcIiBlMSX1dtRx/1DUMikTU+stw
 CgD2HMoEGwfLMqTxDnvk4haULqB+JM2vwvbcVqol7rujuxOcJn4JKdnpbQnCeQC/c0H/G9T9H6j
 WdBWFH14mPX4A8TXY7sxpViikI3taYhBs/54iIZjQuSpcAVoss2Yyvii8huh8tVdVHgbkXg10Nn
 m/Bxb9dyh8uq6hrIbrg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4MCBTYWx0ZWRfX05B9cPXtKGaL
 DpTG12YMujxMuXp7IXpnrzH6I6+HllEqlaolgdN95/raKpWl2sEoZYqM6UL6V5LAtU8TPBoE9qV
 z5J0NAHbEwKlLKs3KUa4Y2bzoGh9PX4=
X-Authority-Analysis: v=2.4 cv=NIBAaE6g c=1 sm=1 tr=0 ts=6b187c63 cx=c_pps
 a=rA8xTxhMCG4Q6PG1LLvkJA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=gEfo2CItAAAA:8 a=IA0wh2spAAAA:8
 a=L68L9xv7aZDAlUt3MaoA:9 a=QEXdDO2ut3YA:10 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: dn5194uhWvYLsoHUq8UpHStsxFu233QJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080080

On 12/8/26 2:11 PM, Rob Herring wrote:
> On Tue, Dec 08, 2026 at 11:12:01AM -0600, Andrew Davis wrote:
>> On 12/8/26 10:35 AM, Rob Herring wrote:
>>> On Tue, Dec 01, 2026 at 03:45:18PM +0100, Ahmad Fatoum wrote:
>>>> The DEVSTAT register in the WKUP_CTRL_MMR0 module, at 0x43000030 on
>>>> the AM62x [1] and at 0x43010030 on the AM62L [2], holds the boot mode
>>>> configuration that the mask ROM evaluates to select the boot medium.
>>>> Software can rewrite it prior to a warm reset to boot from a
>>>> different medium next time, e.g. SD or USB DFU.
>>>>
>>>> This readily matches syscon-reboot-mode, but lacks a binding for
>>>> its parent syscon.
>>>>
>>>> Add a dedicated binding for the register with an optional reboot-mode
>>>> child. syscon.yaml isn't extended instead, because it allows neither
>>>> simple-mfd nor child nodes. The AM62L gets its own compatible, because
>>>> its ROM supports a different set of boot devices.
>>>>
>>>> [1] https://www.ti.com/lit/pdf/spruiv7
>>>> [2] https://www.ti.com/lit/pdf/sprujb4
>>>>
>>>> Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
>>>> ---
>>>>    .../bindings/soc/ti/ti,am62-devstat.yaml           | 54 ++++++++++++++++++++++
>>>>    1 file changed, 54 insertions(+)
>>>>
>>>> diff --git a/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
>>>> new file mode 100644
>>>> index 000000000000..1a9b5d2fc68e
>>>> --- /dev/null
>>>> +++ b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
>>>> @@ -0,0 +1,54 @@
>>>> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
>>>> +%YAML 1.2
>>>> +---
>>>> +$id: http://devicetree.org/schemas/soc/ti/ti,am62-devstat.yaml#
>>>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>>>> +
>>>> +title: Texas Instruments AM62 DEVSTAT Syscon
>>>> +
>>>> +maintainers:
>>>> +  - Ahmad Fatoum <a.fatoum@pengutronix.de>
>>>> +
>>>> +description:
>>>> +  The DEVSTAT register in the AM62x and AM62L WKUP_CTRL_MMR0 holds the
>>>> +  boot mode configuration that the mask ROM evaluates to select the boot
>>>> +  medium. Software can rewrite it prior to a warm reset to boot from a
>>>> +  different medium next time.
>>>> +
>>>> +properties:
>>>> +  compatible:
>>>> +    items:
>>>> +      - enum:
>>>> +          - ti,am62-devstat
>>>> +          - ti,am62l-devstat
>>>> +      - const: syscon
>>>> +      - const: simple-mfd
>>>> +
>>>> +  reg:
>>>> +    maxItems: 1
>>>> +
>>>> +  reboot-mode:
>>>> +    $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
>>>> +    description:
>>>> +      Reboot modes selecting the boot medium for the next warm boot
>>>> +
>>>> +required:
>>>> +  - compatible
>>>> +  - reg
>>>> +
>>>> +additionalProperties: false
>>>> +
>>>> +examples:
>>>> +  - |
>>>> +    syscon@30 {
>>>> +        compatible = "ti,am62-devstat", "syscon", "simple-mfd";
>>>> +        reg = <0x30 0x4>;
>>>
>>> Looks to me like the parent of this is already some form of
>>> syscon/simple-mfd. And with a single function defined, this is not a
>>> *multi* function device.
>>>
>>
>> Agree on this not being a "simple-mfd", but the parent region is not
>> a "syscon". It is a "simple-bus" as it contains a mix of syscon like
>> register spaces in addition to normal device nodes (like "ti,am654-chipid").
>>
>> There is some debate on if the parent *should* have just been a
>> "syscon", and going forward our new devices will be treating this
>> region as one big syscon, but for existing devices it feels a bit
>> late to go redo this.
> 
> Well, you have to modify the DT to add this anyways, so if it could all
> be changed in a compatible way it wouldn't matter.
> 

In one case we are only adding a new node, but if we were going to change
the already existing parent, well we tried that before and got told no
even after verifying there was no compatibility break[0]. (although in
that example we going in the other direction, "syscon" to "simple-bus",
but it was changing this same exact region just on different device)

>>> So get rid of this intermediate node. If "syscon-reboot-mode" doesn't
>>> accept "reg" instead of "offset", then make it accept that.
>>>
>>
>> That feels like it defeats the point of "*syscon*-reboot-mode"..
> 
> Having a "reg" entry does not preclude using a regmap. All "syscon"
> means is provide a regmap. If a node has a MMIO address range, then it
> should have "reg" (even if Linux doesn't currently use it).
> 
>> Maybe this devstat region being so simple could just be added to
>> the trivial syscons list in bindings/mfd/syscon.yaml?
> 
> How? Those can't have child nodes.
> 
> I suppose you could make the syscon-reboot-mode driver handle the case
> that the parent node is not a syscon. It could create a regmap from its
> own node (using reg).
> 

I was thinking we would have that driver take a phandle to the syscon node
to use. This is how both neighboring compats "syscon-poweroff.yaml" and
"syscon-reset.yaml" do this, they take a phandle + offset. For some
reason "syscon-reboot-mode.yaml" only takes an offset and expects
the parent to be the syscon. Would be easy to add the phandle support
and still use the parent as fallback for compatibility.

Andrew

[0] https://lkml.iu.edu/2507.0/03619.html

> Rob

