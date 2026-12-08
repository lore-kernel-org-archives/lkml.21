Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748772;
	b=nz0PCxOdtGfxlvb+bPdC1BAyRHshTri/KN5XVKK1QxGuQKY1Vh75jWxhh9vSlPRRcrp6
	 ts7C+AEhYUsRdZ7Xa8VjG8TeccIrvqisVhEXKSovCNaBo8VaZGfO7OXLJh6tk4RdlUc4s
	 n+/i3z5higmmYwIMAf83ofsu15apueEUnvrWptKAaM2BGIgMEjWKVFLBXudFETlHxUgMy
	 vJuRcsprb3SvwpjBVvNXv+7LOlz709EZSwb3j/1abhrVmKD2VixDmGKtOt9NE3xPZvIy1
	 znlP/3U9cCK+DHXwAQv6ZhbQq6/m2F2nULO6/zLEa0nNIjEf/z4Qx3t0XO20TDnDbcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748772;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+WGS/qUy7WQHxf+MLf98D8q0ttp8P1dKv0zQavjtGRA=;
	b=EoeipKwrs9XPeFdbwDtSDyrAwvK5Xx3SjWLSLIThpeimxMmKv8J2QZ3HqCrhftWpRu+5
	 qQnof4a+9bdbbj5Q9lsn0g0T3pa3C5OUKViN/oJwcl3MMjgYVsxeR1qX8El4FjCczpgvy
	 JLv0E6utiDhM03Uu7g/VYbuvWJGHbgZYCXWLykfB0GJVu4UG4RF0PCFfYRaiyncF5X3aX
	 AkGAU46XyPgfyjBWhv8XhLrlhWeDO03DgbO1SZBCxuX3eTo46J033yCom7Q9ZAIm7OnG7
	 l7WZILz7ThmiKFPAkVcCAj4lhLbMhTlTWJpjK76LVHhv44pWMnyIz+J5ghzOpScmjOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=JGS2wYFL;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=o3E+wgwr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4EF0606A32D;
	Tue,  8 Dec 2026 16:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4EF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=JGS2wYFL;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=o3E+wgwr
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B8FjopL3205930;
	Tue, 8 Dec 2026 10:52:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=+WGS/qUy7WQHxf+MLf98D8q0ttp8P1dKv0zQavjtG
	RA=; b=JGS2wYFL5QkOk1E0bOB03NXTfPHKskjflkCW+RygshCbhVUI67i9Rk5k5
	jRfhDQbuM6GGVw01vby2pMLz7Er0f6hiI+33eQQd42e7xGktTJYzfZd4dmMPHMmK
	0mssA3I+0kAlGX5nYYaInSv+XiRgCYW144idSN+aCtWVre81c7//nqvQ8f2HHvtG
	cRIvxHx+GhBgwWCMXOW9Z2pX8c0zg37gpHpshU6KLszjp9bXCx3H9E2/1c0nq0LW
	69KrPn0KEC8PixBv/4XHXy47Q0W/0Ti6Pyhwyz6czSHVdtVelF2CSEsxxUV6NJtg
	cx1KXr5kjRO3WZsX8l9PR6ZvnrzSQ==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013048.outbound.protection.outlook.com [40.93.196.48])
	by m0380145.ppops.net (PPS) with ESMTPS id 4je8awc6yt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:52:34 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wI7QBxhiangN5yHSLVYV7lX5NUxmnvPKTgREFxs2elSmYEVwXJVCsfqNGuvqZ6w+waVtSd6wf+dp4MaL9cDca4E3QM6o8T5y96HFgFSoZiNcVPU95HO85F4OvOMHk6RtgxUkLcVSK2XrsFfzFbSOc5pkQTjtsl0XOEPEfgUVtFdfmeRCxeSY3ALDU0uAfy2wgGFuQEDQxDWIQKZmjtkjigDYCuv+pauRz8LzZeZVZRX1H9w+3fHmon2exRUGs/BwJ3r/0Aemcfua+VaEzQRRAsmKYh4v5hwQIwMTrZofkMD64/Y7pkeOHdZkWTKSNwts2P2Xf5t1FQW8TOl4ty9dGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+WGS/qUy7WQHxf+MLf98D8q0ttp8P1dKv0zQavjtGRA=;
 b=xgov9wC2NeFMpFlqpx4Ghn5G4lU33OXvbJ0hYsgz7L9JfScil3Oh/WQorMkn5jzOalX3MSAxyt9UalBMF1+Q+qwmN89+wfoqKClpjWzHhqwFKtDyB+oBMyd5qmF4d9faAX93z8RLOxDzu160JpczB/KWlrlxaHjmC49VimaCdYVcdVKl3iAcMQYjrzZRm/eHpFmOcgaPvW1xMRHxNe9F3HRsciKYkPjuv+mNxS2aI6Lat6xM7GnIl69FkN0zgWTF/2uwZVSp+YFR23Ydt2UwSwlMkcFALlIoH/gqvlC8W9hJBXmd2O6Y39xzlezXJk7XR5ygoUHN+P8X/TCekdLeuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+WGS/qUy7WQHxf+MLf98D8q0ttp8P1dKv0zQavjtGRA=;
 b=o3E+wgwrWJ5Ajlj99iNIGFN2SYHd2MqBNiyn8aMBLiEsgs314rAsKS9D7+w0KGNhQsRJu0oSBIRU3GDHfroeB0J4sGCh8kLV+SW819yXQJEbGYDQOWLAQt4pm5msDhyhcP4T4j105BsWvvzrSGmb1dTatfgAy/clmQFrueqFD0c=
Received: from CH2PR11CA0025.namprd11.prod.outlook.com (2603:10b6:610:54::35)
 by LV8PR10MB7968.namprd10.prod.outlook.com (2603:10b6:408:200::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:52:29 +0000
Received: from MN1PEPF000793FF.namprd05.prod.outlook.com
 (2603:10b6:610:54:cafe::11) by CH2PR11CA0025.outlook.office365.com
 (2603:10b6:610:54::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:52:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 MN1PEPF000793FF.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:52:29 +0000
Received: from DLEE208.ent.ti.com (157.170.170.97) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 10:51:49 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 10:51:49 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 10:51:49 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B8Gpjpf1518791;
	Tue, 8 Dec 2026 10:51:46 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: <nm@ti.com>, <kristo@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <w.egorov@phytec.de>, John Ma <jma@phytec.com>
CC: <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <upstream@lists.phytec.de>,
        "Krzysztof
 Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261027193901.3538135-1-jma@phytec.com>
References: <20261027193901.3538135-1-jma@phytec.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: arm: ti: Add bindings for PHYTEC
 AM62Px based hardware
Message-ID: <179674858219.717138.10730703623030780247.b4-ty@b4>
Date: Tue, 8 Dec 2026 22:19:42 +0530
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
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FF:EE_|LV8PR10MB7968:EE_
X-MS-Office365-Filtering-Correlation-Id: 17cd35a8-bfa8-4719-2d80-08df554ba55b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|7416014|82310400026|22082099003|18002099003|10067099003|56012099006|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|13003099007;
X-Microsoft-Antispam-Message-Info:
	cns/TCt76EGUuBKq4wfgWoV7D3TbBWWTYO7en1e4xq3xIGznQzcz/KVXcw0INvAS7KRG6P/zPI7OFWgpnLqaZnidBlXPVF5mvBLfCeVwq7YoOCuaJfpxfkPdT550Ga0n2QE48DKkW9MlHkgtzg/Vk/PIodO/cnegjNcys/1hQuHm5xKf5Z0pk9LIABbIz0trzOObEHve+gnPPMCTRm6zNnp13hHcAILqe8+jl6oqtdLIA+L+yINassU8Kqoj9SiKafe599er3zm2l0M1nmQdwiKbRc7fN72b+iMHDr7DcF7InCEEsGZoPodqvug5qtRJpkjmPRX+PEC6l1mzi8jLkiAncIsJhPY2J5tFircmAzJxPlQtdk9DWdaIWtzz4exKUOoxyT95hsyJ5CK+UxoLWVsiDu1I8cZ9yuEUmieYNutaqZwD79U4MaJk2qgxIBB+hOlwWs577zGxgfLZRuvJ9tZUfds39A1kqXDWxzWmNYmOWvMMQ9dhelP+5m6/9d6B9ow7pVNgfppcF8cUb3q0x//lY7YITpYQEE02EPBPGG05zUuJKih+4KpFaLMDN5SPuDN0NUdoX6+vZ7vlDJl8jeId0beVqxePqXgiBWaj3YwHmXmocKhUscJMcN3A2EUf0q75g/9ItYWGnYlDGxMnAMaBsZBAxP8fKbCNr6wbcoM=
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(7416014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qmkOiqvQf7XRBPxBSlpLlNSbEZdD2GWmRvtcG9edV09r/7NC226+UTBGotg+WTYfAkQL4TijTclwygc3zi6bmGJXMDNPe8WrF3/cHLr8IKc8yWpc7eCtzxR1nF2NAxXiFV/E9pVi6MhMltGwSFQtxNXsr6uchOYckKLDppqL0YMvdIDEunwg3MpyZ9H0d5kCVaP6qfZr+nsK6zJiiJpmMjp7HMlxPZxQSzi9oMVhc3U2uqmP2Idfo10x2Dy0e+DN0hh8NQki5faBgB43+STNPE05BN4XwKzRIJYsolrGfmZ0si1VXkyRxLaX9wnmX/8y1HFD2xmy8IeAEUiX+f6xx+8PqMeYgkSDDv6Uhjo3OKHtxyqTikKgo+VPRhJJH/o1vIKSorW6L71I2hc+hoAyZIhzqYCFvCpVPDJJmDngty+049YMdz42Frvyrk6VgeOn
X-Exchange-RoutingPolicyChecked:
	Q11uPKV8PBLbRprps+RQlcbh+IGzbjxflXK4o8Cgt11JzsEP2XeYxuvNbkqV2I8AQmBt4NjFV5tef3KwD7OyQANHpr/n8pxeqeYjrFzppG18CW+Dt0x1XvrWuG2a9INVt0R8a1ej4toUS3+S7QAgIdTcjCm0JuyJsdfzH3vIFtlZfrkBb9AgOHPlxcEkt9MYvQAdlQ7jrZ9wGLfeRule/v8MQSyySodFwp4TpeBTbbhQdooy1cwBWhUCrwfuVCXMpTwyBvyLT0Xrtlkibb7D1u5LO8pHJfdE0qvKoh7RgfeYtxSEWkovZ1z2/CEMxloxLwrv/Csr7d3+3Uk3XrsXdw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:52:29.3863
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 17cd35a8-bfa8-4719-2d80-08df554ba55b
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN1PEPF000793FF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR10MB7968
X-Proofpoint-GUID: hxonWJgKupqQQJGWcSoNk741KQTvGtvV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX9n1c0y0a23ju
 4dSZDzBpBm+TQ5iQhYorgQdC0GlyxYTxQVF0H0HDk1sTacw5wEoZqZd56iN2c1+2APhi5gKWnmH
 ETa/infGzLNHZP8xHNGjexqUEb+lrD/cdAD3yAhEyPiSp2//WfNf4GU2u+k2x8652jcgF4F4mKl
 3EO/L4+ptUo+wJFlneGwhwtf/IBMC7zx9j+TRBgzLvRPHHtGlc2BaJ5uW4k9tAwKGrv+75QWjO/
 cD/Zn5rSsDEnXWdL5ah+MazLyyEKdmbqpnM5zsp2x6+zHnSYSE9Gr6Rs7DXMpXNJ4BBTNEEiS39
 eFih22YVfKusRq9VoWE3q9MKnQ/H6fZcc0c7ZBKpYn1aUs2p1i7JRCBa9f+HkUqL6lCe5P0Ht37
 CK9pVp3xxOlZ9j5PyIkpG0kPxY8g2evR8m0UDjxA2U2++VzzhK0WDEqMdkDEmGWNbkRY2HGygCE
 wk+wGUu1q6onwj9NDcA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX3ZZ83tlJbbJF
 tePc0iChAb/h1DB00XhU+5nq1r2UHeRITQzYjCBeaI4R7Ft6f2TiZWy9ohzP9/pnm7pTAOFkFZB
 WEhMHpWAD95QXosufjMVbW3egsaX+BM=
X-Authority-Analysis: v=2.4 cv=NIBAaE6g c=1 sm=1 tr=0 ts=6b1835d2 cx=c_pps
 a=BzYQZFXHgS3DonsPiq/7CA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=VwQbUJbxAAAA:8
 a=o1kACPpZKAZCWsj7fAYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: hxonWJgKupqQQJGWcSoNk741KQTvGtvV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080060

Hi John Ma,

On Tue, 27 Oct 2026 12:39:00 -0700, John Ma wrote:
> dt-bindings: arm: ti: Add bindings for PHYTEC AM62Px based hardware

I have applied the following to branch ti-k3-dts-next on [1].
Thank you!

[1/2] dt-bindings: arm: ti: Add bindings for PHYTEC AM62Px based hardware
      commit: 84fb99ce9e5f29ac8ffba9ab03cbb49a7c8e2b0f
[2/2] arm64: dts: ti: Add support for the phyCORE-AM62Px
      commit: c1279c58fd6755905654416874bb246f6a247fad

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent up the chain during
the next merge window (or sooner if it is a relevant bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git
--
Vignesh


