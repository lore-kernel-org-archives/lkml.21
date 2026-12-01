Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796147379;
	b=RE3KJybOY7oKAwj510uALjVGMpUmFkgLhX0T4oLVSbKRyc8MGpUbECEyugytgNP3RPrT
	 muSX2ra1Wm/hFh9FcOVvQNLWiiYXPouX22HXqx8z6cD7MnleMlz1+BUDUjbbnEr+SCYNT
	 hwZA7Hp/OVoXqBT8AWGEt5e94f5eZ8rPu+n+lcTjqf3WqmONwfiUxxmIaHNLgvTGeIoob
	 +wbv+IqfrJBgjHWEP6SFSOjPoSeWPyzXEuDkiRUO3ifs3cYdXopwBQyyFmdorTuTnC7Jt
	 e7VpjvpaLJrTyeN7aC5PZfcFwB9nfT1MWca1Jz32HakKFl2OAENaBQd/fIDg3kmbfFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147379;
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
	bh=tYCOXAH9id6oHxedC9BArxcwCVvcl9+hIg6c6rKbOdc=;
	b=Vts7KsnnwxkFW2UbVP5szWsiSCohrCCXGzFjJ8PAIE0F9vbmB+blsLiPiUrkxo03NjPb
	 9Rspa2w9aGokrkkNk7k4Zx07s2IiJCfOF4zpcjzIYbOQkF95xCnPgewi92UjQD1nFsctc
	 /8P8UVW+6mQTBXMt3weT2QrA43vKzUKoENJxqebahivQp3Oyd20WEQcNQZANUXkxsqmGM
	 lff1q/E7jnOexTXfOQP3T0G9yHRDFpk/wIKKb8J9exkqXKYGbu8DIF3uDTCcf+vJvKTQV
	 TgTgSdjt92fF3kGVZh3X+W86ecfaWX4RdhrngSRAL12ytpzt8bGmR+W0+q8amhiuUDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=R4g3hPus;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ef8P5xUT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E11C606A31A;
	Tue,  1 Dec 2026 17:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E11C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=R4g3hPus;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=ef8P5xUT
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1G6ZA1270523;
	Tue, 1 Dec 2026 11:49:19 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=tYCOXAH9id6oHxedC9BArxcwCVvcl9+hIg6c6rKbO
	dc=; b=R4g3hPusD5QWRmxekR1G2vIGOPOXp1lLop2tTfGu8zQviTWyJBDTFI4e9
	cr4c08AbrPI+9pJG5uHI055E+hegjSPse/fE7mWAc/oCQuJAo/NEzZNqjD42VFwg
	VDJ5yzybKnXAcNZMpxcSV63wDDp6rvP4wKOD+lQyS5AChNIisuji/t70+g+8cehP
	PSg7c3OnHC7AFVuKNnt+O1iLFTUwWYs7s5heygQWQ/IqJt23atf9xnT+GSs4Wey4
	RCaXFIEXLUS7IA0y1OGoJPNSpip1AwkFe0reF20fHf9S7WdB29b3oA+MaSjYmmO4
	RuwB+JHsqCyzqqgu6ztZnlubyVRAA==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012033.outbound.protection.outlook.com [52.101.53.33])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j9wfma9wj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:49:19 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xUTKKj3HKE7I4EjDsZLFxrtmjhyw5R1xq0ei3QDnb8CyzIW9QkmcQPomcryjDL3Ajn9Fvelq930suXEPmubcAnVjMJ4IceDF6WNUT8G9S88NqXOL5O5xrWCERhcTxB0bDzS4VFCVxeHrCQ8B88Rrpgl5dJpQgL4kYLSgf7ASqhXidpNlHamzEz52A+bdHnWzGFuH2XeNwcbCGiaMkm2JrG6ZAbx9XNEV+oxv9AZsfqoXkbl4vs++lMA2QVHSjj/eD1G7vGEcb7AEvu018l51f/Xwanz+86QmTqvV1ksXcl62c2gbbfnXYwnqSXXgl1X+JgwUFKL1RdGElI8box3PAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tYCOXAH9id6oHxedC9BArxcwCVvcl9+hIg6c6rKbOdc=;
 b=n4J8TEa2fiszrpCs5lCXRNSw4KbhZJNwKkgcmoU0c3+Rj+kt4E0XJz9stjz83fjrqzIZcEGPD9N/KPjCFL9p9CPgWSmi0OckZKaRL/EXIzxIytH//yCNmM5ktWirtzlycpm9ZzwHybdZeKfN5FsOib6OWNXn3jzDVohgg8zX5eCqEpnuH9+2TCI2DA5GVwlGOMVALILYjzTWSpG67EllWSNqSk18f8CZijiLQhg+eb/rprMW/q06oVjvw1ZH1r7AV36/chEsXlX3X1T6l/F3qs/yFnZMtZUjqgWBwIEMjR+s1Kp6e6wWyrczr8JFUD2S0VL9wLzog2353VsIOb6whA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tYCOXAH9id6oHxedC9BArxcwCVvcl9+hIg6c6rKbOdc=;
 b=ef8P5xUTnuvQ0m0RsbHYhub9QIzwC3B0GoA4GKh6FVJPZOx5Ei4dhorGIoanyYzYt+E9Gb4qaj8E0u5E5SrDHqEhT3LmqSDttX7ixtz/CH/cEzNrh7EhogxHhBxCEJRtP8m1q/7QgSfeGdHR1x/6XJWwvxE8bKn5VkH+ZMqEGpQ=
Received: from BLAPR03CA0030.namprd03.prod.outlook.com (2603:10b6:208:32b::35)
 by CH4PR10MB8049.namprd10.prod.outlook.com (2603:10b6:610:240::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:46:56 +0000
Received: from BN2PEPF0000A891.namprd04.prod.outlook.com
 (2603:10b6:208:32b:cafe::72) by BLAPR03CA0030.outlook.office365.com
 (2603:10b6:208:32b::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 17:46:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN2PEPF0000A891.mail.protection.outlook.com (10.167.248.183) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 17:46:56 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:46:27 -0600
Received: from DLEE205.ent.ti.com (157.170.170.85) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:46:27 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 11:46:27 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1HkNtX2906827;
	Tue, 1 Dec 2026 11:46:24 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: Nishanth Menon <nm@ti.com>, Judith Mendez <jm@ti.com>
CC: Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
        "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Moteen Shah <m-shah@ti.com>
In-Reply-To: <20261005224623.1836410-1-jm@ti.com>
References: <20261005224623.1836410-1-jm@ti.com>
Subject: Re: [PATCH v3] arm64: dts: ti: Add k3-am62p-wakeup.dtsi for AM62PX
 efuse GP_SW1
Message-ID: <179614717390.981930.14870805933289769347.b4-ty@b4>
Date: Tue, 1 Dec 2026 23:16:13 +0530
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
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A891:EE_|CH4PR10MB8049:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d19149f-d0ba-4993-ad12-08df4fd3178f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|18002099003|22082099003|13003099007|56012099006|10067099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	QwWmldIxR/1nvz3w6FPr7A9Q33snqsoZiqVlTxpfDNse/PfIpMM3nbC4S09G3II7vXbXsqNCJWCXoo0F7sAAjoH8EyiFSc13lV2npqOSxgRnnMYMEhQL7/ymXo0f9913DBPWkiwSwqaj4Vx+Ki2cc9cVURPP4rglxTW8EiXurj/39ufBm1cQlMP9Z8vR8SdGWO5KQ4EdWFJkCB68YGXE7Gw1ONj5t9/o9WHVM/t/Ucfn+BqBlgPbo3Mk+WWXa4QqB0Lax2LmY6wrRxRKF6DaJg5dAGeJ80XcQHK9AQXGjdJD3273PAeBFfF17mXGJ/U7Fwy+UAlOK6IoXUic40bAcPD7DLirbqbexLk+A+W97IH1e4+wCBgkWX4pLqDSAXh50/23Lbp5n4PXxcaRN0jFFgUGK8nx6ejdbT9ybp0z1VoBY4BIHeVx/cU6XDzWim3Zce6EFg5tE1pglG3D/MX0OVVp7UP6nPRrSZDJBjUvqJTlyhNvpSNzKgOrah587EpkA5SiWDpYUXLhC68ur6KzHYxNCHMBpHgGa4T1AodmWPdJamTqU3O8omiowvfCF/QocWBoJ14ttdLPxBZGkVIl0zCg6KkFYzoQ8V4liHf8dYovptO34KaAoZ81r4CqD8NaAT8gUO6CgRXWdSlrWCwNkQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(18002099003)(22082099003)(13003099007)(56012099006)(10067099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4b1ZwZfp2AmxnWk0iNE59Ap+8NlNZSaaQI9hZpGgGibGCLSLwJmDZijhaFQNLVdXAqDY6l0eimccpeq4liin55lGG8PPXsre7zZ1xV8wIgE3NjOHWi0+l9bz9tadRKqUpKg2EUvGKPsoHLvroNIgYRIqx3kgPd/DWJ9TQyzP1YuzFI3yZdiomkfvvs7DqZRigTlyPDW1EuCkn88FRUe8X1y7R5SLC7hxmpaKIYvl5ja8u3UvpO1s0RehkOXljUZvNs7Vb+/lKvkvTObHwXdaeZ2kjwuhTN2fkKuy0ujBEhkEIEpe7zzxiPIm/YZehBhxf9Xo1ui4hTG4G04r6wqhf0W6f0zyyN45ylIOy5QgONowB38tJkfuHXWd4pEXPufHC8f2dvfD2XEu8hGO4TZOWUcbk3XKYiLVn71+t21cfZQVY/rMohH8P/R9adqNpHOm
X-Exchange-RoutingPolicyChecked:
	eou8VE09YtgTaNn8iaLTsJHBPOTUVaFnbWrgaUaN1NynWJEP/4ixZ4axgQTO9zXckm8U2B+A/zl5OCYSkEXi5w7nFnQ7AVNZlk+7zBFUZpIG8u6tF983EG+PlwCHDcCaFieQlO/E447nywzhFYJHMhlwLhd0/LWK65wUHAMmWzEKsYBRceTg+yl5cNBnj+mp0ZP7WuKNXB1AcURMb1pDo7jjvGrQ1Gl0obwcc0i1JZdNJ7/7w1gt1x84Oq9sTGL8FSfu18xoEMxV8gNpdVlllIRgUKfEJ1CCNddgUxMBqqkMkSxwbKk2yTLyOkq7CTrTQ3XfxL5V96b5X+960Q8h0g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:46:56.0708
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d19149f-d0ba-4993-ad12-08df4fd3178f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A891.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR10MB8049
X-Proofpoint-ORIG-GUID: EQxGh81SmvUQkoG3kGgoE3t9OKzeyMID
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfXysZy5Sgb+sNb
 69JA5MLPu1G168NKJzocsxXlQkA4Fi9FaTAsFqJQU7OXIPwzT7vnQttT4mygyHOrk6J9Zowzmdm
 hswq1mW93DgXRDDK2NPj3eXLm9dxlso=
X-Authority-Analysis: v=2.4 cv=XcccX455 c=1 sm=1 tr=0 ts=6b0f089f cx=c_pps
 a=CgODY3tvNtn0KPtxrBvszw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8
 a=WR2-T59luijk-_-RtrgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfXw8ukM1Q6owy0
 stv4hqPuVsXk31NmvtzYtFNNB4XgVUb0/aQf/syvPI/glRcsAvv78W1fEdzT0UDzyjQhZK/dmxZ
 U2/Zv/UvB7mp+tjrzbhur9tWZtd8h/G4KyTvv4Hz0ho8XgHXVj4lpUaT1LQCnSuliN78C36vmCE
 zWE7GeEtvZfFTxamZsj3KJhn8Mcpf7krftc/N28c3Npxv5VBxHU4pGrioYVV9r6TNbmTMT7pSrY
 KAwL8Kcdesi8D23j97DWSInKbtuiTwu4wMjpz0tjxoFF+G0LPL8BlU0xGvFtzobfdT/ULsUtd19
 QEw5Df6g8XZ3KqZsZ8POqgunk5BXY80xHXQelnc1/2FY+6cDmxbTcdw/dF7PnqX12ng6AtUxEKX
 c4x/4EACdL0lsW+5C46nXq/YqAde1vc+I1SJpAg2kp6MMUeXjpBC5jO4/2mRHphv07uDQhHL8sm
 rA0Ki9yfvP93Ue/tjpw==
X-Proofpoint-GUID: EQxGh81SmvUQkoG3kGgoE3t9OKzeyMID
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010070

Hi Judith Mendez,

On Mon, 05 Oct 2026 17:46:23 -0500, Judith Mendez wrote:
> arm64: dts: ti: Add k3-am62p-wakeup.dtsi for AM62PX efuse GP_SW1

I have applied the following to branch ti-k3-dts-next on [1].
Thank you!

[1/1] arm64: dts: ti: Add k3-am62p-wakeup.dtsi for AM62PX efuse GP_SW1
      commit: bf8189420743328ec2598af1a47b298ed8e5ca45

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git
--
Vignesh


