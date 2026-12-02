Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796215650;
	b=MTANrFDGfTKWpo+h1L0hYGWcx5bvDdCIb687L9NSBAqsW047Lp+bNuyx12KSqFLPuer/
	 djtLUDP50xTGj9FJwIJpc6iGeEOyS60eBOl1wd28ZOak+29TcxfKlOOuUJGTD3ht6Sdkc
	 nsiYcDIvKiAn+o1/NdoztHDRQVpxipMUfXUfA6+hzfkdoWB47YNA604pamWcqG7KRpWZq
	 eWi+3v0eWEcp+nEyYpzDjcJhBl2Ixv2f1pwkrHl5YA8PPxabxh+xVUDRy/DC8oj07r4em
	 nV7l5klUcNL83kDzuQEqjNX31pYOExufysfzlURmjmhvXBlUVhWDRZo3Bv5d9ejtjSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215650;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1Ag4oN8GVeRbF9Kjlb1mMFHIguLizJSKSi8MeVOnImI=;
	b=wcYbDqfICTHEV524GxRXyZXxBqjoPQdvTv4EUX7bPIzOVKW7VXdd1E1BWNNBEH8w0egR
	 Yi/PZJRJ+DJbB+4tZun2GIpfPzf/MN+eBgjMppQ3Z26hA0jvXC9QB3YxOqDzfVPwLOTEP
	 cORN161YXm0/fdvYOZfGfZeDlY5EqAFwDxsfe2JFMfaVTeXmFPQFHbOhAuuw6Uht0wwt6
	 h7yJhV6wyei2M4UtQtSSAqPU9MS6Ihblv8Af1PcJoQp20wjktf2gb4Fbg2/dM+QzPVCUT
	 PwSVx4xQ4GfHIpUVpunIMjO2Hr1eICgguC3AerlKH1wzqbRkOyuy4A6xNx/U7VRN/ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=PKpyCgDm;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=XW8egiY7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C39C606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C39C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=PKpyCgDm;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=XW8egiY7
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ArFUt2009220;
	Wed, 2 Dec 2026 06:47:19 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=1Ag4oN8GVeRbF9Kjlb1mMFHIguLizJSKSi8MeVOnI
	mI=; b=PKpyCgDmebIwl272leaLOH6SjLdFzspKdY4lKsT06LqmcFBTAELK5edSN
	lbaUwDQIZvq2pbzG1L1w+NuqzNAZM8iYfOzVdqWBbBh2B/LOLwJU/OxWpP/ZljAW
	5WE16gJXkXTMvwHSnwzTNJBojFZ6qiv5h8AG2sYd6VIKaEauiT2XeGDEB9QNWPBB
	EVADm/iSWpN0ESWHIDF1xHfbS03LuPYnX3nLtcLHOGz5KkI6K+YYDZq8q5jvMscw
	PFaZETx8tZ7UYJ1NTezeS/aN4hq0iqAHV66Nkp6r06xW3O6JIYnPuVEhpihViMVe
	t+9izwbYU+F2nLY8fbV0yBYm4HB+w==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010018.outbound.protection.outlook.com [52.101.56.18])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4ja7kcbrpg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 06:47:19 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QoS9I7oa6V22cIK5GWiiA2ARRsYEXC10qHP4jGc6YU2LU4iMgewp5ScJHvjIPVe4HyVdvfodCr22PU3gE86MGBppHXJ4anU6svzyGBLPs83sOF6NH8o5Tej1VF/sGI7QmyH7y9cpmtz1IRN5yMwEXKkyn5ioioTo8Pv6o8V/6rprpmeLDOv9JyU8fM83S4TaeJ0OIz45sdaeUSZ2XDFHelKa09S7K5zUavBrnl6H0M3cZ0eHk1HwldWkyapln0Ycys18KU4sl8SKrpKZBPG50Bckrw0D7Vf97Bf0RR9F9yOeBoWUy+SldblDmwCXgNcxEMA+fdNzuvsOIvR+T8qeKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1Ag4oN8GVeRbF9Kjlb1mMFHIguLizJSKSi8MeVOnImI=;
 b=TsaPFnuGFMr0AavOp0lwQedaGDq0/ILabEAMXOow0i8Ovt9dhkrucf35o8oltkfZ3N0Hypn6+j98nZD4dQ9jChSFWXM7ZSAbogYYBHOR+aGYyZLEmfm9NC+dHCuO2ATe/lYAu1Tm06uDlcjKhxsqUQZfd+ZgEkxkvkveJDIb2fO7Wjg8hjOyWUH0DUgCGZ6ljHrn819xH+M1XcbhtZ/Z1q34nM2rfT8k9989pVqtB5pCr9PdetJg7Cb7zFjiiuwyKHQbrO5Nyade7jjShOGjtQ6pvhjhZs71eUGGVJkzIvDqVXXRLuMqbnlJEjfHhaB/tDFijrVbZ3dg8VMX7VKcLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1Ag4oN8GVeRbF9Kjlb1mMFHIguLizJSKSi8MeVOnImI=;
 b=XW8egiY7DNh2BzffMdQdu9TsL27sZnRz110/h1P5z4puCenLNcFJOfDJTnAv5SzamDE/D6O/uBeAVINONH+tyNI3D6R7SjOzrM8YrPm5ERtGzdJuyRRrRB0o84w5pXTKjQhKFMC/9hnJdxb/UjHMpmrg9AAsOqpo+GJo5vEYrCI=
Received: from BY3PR04CA0026.namprd04.prod.outlook.com (2603:10b6:a03:217::31)
 by MN6PR10MB8023.namprd10.prod.outlook.com (2603:10b6:208:4fb::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:47:17 +0000
Received: from PH1PEPF00062F2F.namprd03.prod.outlook.com
 (2603:10b6:a03:217:cafe::a9) by BY3PR04CA0026.outlook.office365.com
 (2603:10b6:a03:217::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 12:47:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 PH1PEPF00062F2F.mail.protection.outlook.com (10.167.243.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 12:47:17 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 06:47:02 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 06:47:02 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 2 Dec 2026 06:47:02 -0600
Received: from [10.24.50.209] (uda0490799.dhcp.ti.com [10.24.50.209])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B2CkxdO1421822;
	Wed, 2 Dec 2026 06:47:00 -0600
Message-ID: <ce140487-c0fe-4931-b5bd-93e554cf6243@ti.com>
Date: Wed, 2 Dec 2026 18:16:58 +0530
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
Subject: Re: [PATCH v3 13/22] soc: ti: ti_sci_protocol.h: Add missing
 documentation for structs
To: Beleswar Padhi <b-padhi@ti.com>, <nm@ti.com>, <kristo@kernel.org>,
        <ssantosh@kernel.org>, <afd@ti.com>, <vigneshr@ti.com>,
        <u-kumar1@ti.com>
CC: <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <20261029181147.266771-1-b-padhi@ti.com>
 <20261029181147.266771-14-b-padhi@ti.com>
Content-Language: en-US
From: Sebin Francis <sebin.francis@ti.com>
In-Reply-To: <20261029181147.266771-14-b-padhi@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2F:EE_|MN6PR10MB8023:EE_
X-MS-Office365-Filtering-Correlation-Id: 453d984c-0138-4ebd-05c4-08df507265ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|36860700016|1800799024|82310400026|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|22082099003|18002099003|4143699003|3023799007|13003099007;
X-Microsoft-Antispam-Message-Info:
	gFuC8iXa6+R7tgIUpuNseMydrEe8HAPw6tIVEcz3x7yPauyM9KFFLj/5OwFfvWO/WCiqu1tpvB/564iyc+RpHmAwgWyNpkAeo97H4n56NzRHrTR8kXaPadB62VdCTwrLOJ3G18MExr6ZbKtSNFcx3kz8KsKXMECNlaboedYcv8dN1m66wXwhUTwk8s2NX7kwta0fC0UQ8sZ8Nd/nbZVEJu1MZgdqSYmYy6JSV0R+mgRRGVcG4Gj/eBR7CboUXjGPzvUwsAkj5irf2QeE0yi+izahBYQeEtMIKtd7QwkiwAk3kOW8/YVmAo3cmLdnwiYYNXBBGSCTn+el08fjDwNOMVCkUM/C1yRtyTRnnv70rV+E5g7EDCM7YzAJRjSG5SHKNKuc1z74VWAdArBgCXer/UJEUgGQJB5amD2HmmEk+n1AMqE7gIDpF70+4IXBntcB/Q5rZxyhAgglMyfjbK5c+QvBpYnO3kFToOVEyfAnJ4qRvBtpOKS7R6COQrb4Fmp4GU9Cmpmzi0OwbwI1eHRTrRczoeLDjw9Nt3qdRln4jNig/hOiFDrUMh+JxJeMjuyyJ+UY26JuSd9h1qrqSRmy1I+8i2oSZv6CMUXdRQqOpshPlFimQN+xnfviF2M9hrjFw1orW5YONTvvi47c6wVRn+QGtmbrxgk2lLB6hF2oqjA=
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(36860700016)(1800799024)(82310400026)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(22082099003)(18002099003)(4143699003)(3023799007)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3qAx1lhW7be0B6Jl8HrM4G9Bg7/bIPP4dpK7QdkBHuZ4Qt2Yu/fhYcstZ/rsYBoIdpmIlzj1FczAxYFVOyJiJ3CHmv2noCbBovVppWPdZ+S5O8GsRPfu5c0AMXrKqcNOHZTy8HkiYresbYKbWeO/G5DZJ/6JBIaroSnPNQTPRdeEMvx6NGUzopbXgABZt2w16o+0WC36Q85phrr5SqG2gS5ecqQ5Som4FAeAirZpIA8QoGxKp3DaPnMEU2HioLWiXXfRLFnk4uqvYCE1Rrwhi0QenefkP+x12dMzF9ncFkalXYDA5XnJ3vtwfInTQn4KyFYMtvdbknxpyJHv+AU2WftTJSTY04Z621ctQUqGEzxHvVEI8v+b2/Lnl5NXZXyBEnOKeBnDXUGkIW5d/oiWBqIk4B8E0+IW1y/YckR+mRl9J0shesvT3/sFWXrr0ZzQ
X-Exchange-RoutingPolicyChecked:
	YMkJR6lKUJ5DmmvvSyqP/Nc3/mbvR9blfE2Hb8sa7kSabYHQZWBINzjYFAromZGkh2BYmI1ITAL83RgJ0q33xrA/s/cMIQfc6Z4mbzzr8ioorgX332DGseZOGNIlzMTsbQNvUITeICXxGgVNpFrfZOPbsrH4ZvyaKIpoNNud8T8f2aduyDKYCI8AWgBT9ZyccD/6/NlnLvbcblD5cs2IMtuzQTRuvYroBwATYWIwqbHqYpuQGyRlqhXh8D3NFbxZygoJ1SGcbWZmivU3y2ls1qWvMBbun1yTvRIwL0iY5x75J+kf5gG/8lXtjxuDEnVmYfV/7GkSMmnQzgZ0mmGQ5g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:47:17.1166
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 453d984c-0138-4ebd-05c4-08df507265ae
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F2F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR10MB8023
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX909CO749Q5en
 vmWEcwml+Gy1TImyCcyShuGz/xSQaeN5OVv5y5I4SdKG+M5XTv9a1KVGsWFrHyORkRAU1jRN3OG
 VRhD3kHUW4Hc0OlhN0D2yrXpvI0Wqvs=
X-Authority-Analysis: v=2.4 cv=XYAcX455 c=1 sm=1 tr=0 ts=6b101357 cx=c_pps
 a=GAehYNPk9jHZ2DyfQldz4Q==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=AXWTN-IN1Vv0TXV6PdgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: seffPzbVG9qmOFvjdkHs7pFB-kJsp-HB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX+Dh8mFDXjxU8
 0xuMMoqW5YfkYpUthof8ZIiZgrSkUfume4Ejm2I/tqiKDgRVVVz7quL6oLSf3tfU5I/8GIBpZo7
 ghBsqxFDxXGtnKEMNCqGo8ftHgc/trWObtWH81Sc3vQ60wAeRF3+xEeMLQvLC+1dCjasq+KKiTM
 pe62uOXroev7O2XpFTjUHjPiuTkrMh/68V0eL/kDqu2lx56akpy4HlhlRUSHmDRi7OPHxFgfON2
 jsYNpNTEsOCtdXc1GQfyA8E47NY1lCPgtSoq4S5EsVVP3eEOSUyHT51BH3k0kMFjFdX7gr3ab2d
 cTg32DS79iWLPg2+94p+RVEb9tLB1Rco7MSFkmLvIDKa1S/XlCmsGvVzyeH05xvYefR6qRLbErt
 UzdO3POzqzqNyrBwAs6DmTLyP4xOBYExgzvky8oCo/PftiBVB9QbCJRQUjYSFi8o2IxCFcU7Ody
 /uUpr88iN4DCkdy/ROg==
X-Proofpoint-GUID: seffPzbVG9qmOFvjdkHs7pFB-kJsp-HB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0
 spamscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020050

Hi Beleswar,

On 29/10/26 23:41, Beleswar Padhi wrote:
> Some of the structs defined in ti_sci_protocol.h were missing
> documentation and some were not in correct style. Clean these up to
> resolve static warnings.
> 
> Signed-off-by: Beleswar Padhi <b-padhi@ti.com>
> ---
> v3: Changelog:
> 1. None to this patch.
> 
> Link to v2:
> https://lore.kernel.org/all/20260930160607.2674980-14-b-padhi@ti.com/
> 
> v2: Changelog:
> 1. None to this patch.
> 
> Link to v1:
> https://lore.kernel.org/all/20260929201746.4078803-14-b-padhi@ti.com/
> 
>   include/linux/soc/ti/ti_sci_protocol.h | 374 ++++++++++++++++++++++++-
>   1 file changed, 363 insertions(+), 11 deletions(-)
> 

---

> @@ -558,10 +905,15 @@ struct ti_sci_proc_ops {
>   
>   /**
>    * struct ti_sci_ops - Function support for TI SCI
> + * @core_ops:	SoC core operations

Minor:
core_ops is getting removed in the next commit, if we reverse the order 
of the commit, we can remove this line addition

Sebin

>    * @dev_ops:	Device specific operations
>    * @clk_ops:	Clock specific operations
> + * @pm_ops:	Low Power Mode (LPM) control operations
>    * @rm_core_ops:	Resource management core operations.
>    * @rm_irq_ops:		IRQ management specific operations
> + * @rm_ring_ops:	Ring Accelerator Management operations
> + * @rm_psil_ops:	PSI-L thread operations
> + * @rm_udmap_ops:	UDMA Management operations
>    * @proc_ops:	Processor Control specific operations
>    */
>   struct ti_sci_ops {
