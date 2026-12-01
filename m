Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146845;
	b=wn0sIqV9/7xedTUd++hdERtUFYwqdTzWnL0g/Hs0h1csVvD6YrisJiaZjh18IjCgQs2m
	 WdWf1QK28qHQ7Zy7B3g57hu6Xq3+DYQjuKFiUw7E8Py01x3U7UYaCvtjB5pI4oX+RrIdN
	 /KgooWOqLVx3y772QMGpybreG6AXj1pVEumoGgePzf5arzDdZszGhXnq7PMfnna8aV/C8
	 IO/sQzOUVkOLES7TEDs/54kEgvd5Q7fKFhX/jCOojTyf/Ti85BhXxVhrHQgJDE5NWo3fE
	 MycUUYnCrUyMUYUQBQekM65VNO+wF2VleCMOfZSTEj0x4Hd28CzQQos2uri2xOsytpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:In-Reply-To:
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3QXVsfJWZS9RusVinvHPYkcgrlaXHoSJ4cD8AYeNTD0=;
	b=UMZ5n9yqNyCq6sY4KGj6eGXqpAi6HcBBLW4ZdPI3YeIhfzq7ltyf+O1e2Ncdntdmmk/T
	 vaANN/AmmRY0g192z9iN8gFVdIEXCIljwFzKXXFhBdJcDmExVq5BDsQFVIZWvg3NCQH8r
	 n4sQvy9iBABki/Uzeo1xYMJJVQHaqv7kaBfethjCAezwu9Vi2CDEjKwd+wVlIbqGVEwEq
	 GpIf3LXZpmL65Q+xQT0wXmLZqAOYGNCmQem1/1WMl3gpMPcl91uWqo7eSoch8kJ7iffHL
	 eTfUJmG2aBXIwTTUN5sK9YJo56YKtl305lWyiAMQxNvBHGUvV1mb/647njCYk/gdfnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="jYWr23f/";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Hwh4actU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE41606A31A;
	Tue,  1 Dec 2026 17:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=jYWr23f/;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Hwh4actU
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1G6cPF281931;
	Tue, 1 Dec 2026 11:40:10 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=3QXVsfJWZS9RusVinvHPYkcgrlaXHoSJ4cD8AYeNT
	D0=; b=jYWr23f/riUDraACLXjLIWxSRfSxGI9gkGEbjM/M2l0ds8RGVhrQTlysO
	5pMAOcEFpaQ+z8/x1tltmuInRT3ycxY2EvtHoY5EHsguNVCDkm1C5/Q10bYrzzGD
	0LkzyJVpmUqHrWX0rx6woLLYTOZYJCNPvqNlK6fppZiwNBO1tJAntOo7W/8Opy5J
	HREZDvf9Kp0GZVYx1HxockjthzOzLirRsqhm9E3P/tDdqbo9mf1RNC6k89yZUdOO
	gfG8dWcxmImD/LnGkrOyiKJ6yAGz8e8XEmvGG/Vftw3/QS2z89jUEd9MGCkyfKf+
	KlsJZbwEKrbPNvi5zFzzfnpJqRsQA==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010023.outbound.protection.outlook.com [52.101.46.23])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j9q36c94p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:40:10 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NB56wkp4442B/HYuIfsem0QGv9ashZ9MJ+taE13HJcz232cFkRMh1PNAXLIoSWZn2g6lLZBvkp68prvnMpPFdGWbHKRH8TdSlfjRo2E5flup96dSc0dxzBCe7C+r1c2CZvhsaXTLtKHr38qrR4kcDuK4w4fMhyTaoXx7L89GAVfqQbVF6KTT+QEEse949JMLxq6HN2QOlVWJ5VhEEXC+BrR7IdF+QiiWo1+3VFRUy5zqAo/6SYu32r0ikoRwftDgj8TI/PZnXXKR00asj7bW1t9kjJF0QGlGypS4V+ZZ9GnwyoX4M81e2ZC70+ht7VlnHOE5lu5Wcj+3IqnpzrJNmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3QXVsfJWZS9RusVinvHPYkcgrlaXHoSJ4cD8AYeNTD0=;
 b=v2Dq0hNUskVxlse2uRjmNmKUt6kyzBzGivRBtHR+3nmvUEVHsUjChTqs48Z2AkhRDH0xbGO6+Ujbf/ogHPzxcM+MDqx0XfkyackYK5NrsrCrKOHC+ntWiEMiJaPZwF7Ke+AYhJw3X5ixu0wbtGn20agJV3RiC+6NwBahCYcbC9dAByhIw4RNSAymM/BYsq/0AU08Sf92eX3Htbz2k5MCbkCHzxpgdkLD7tVB5YNjXyYp7/k+2rSD4hfgiC75wCP3muSD8b4JVOjNB/3ifxAbU7e7o6+4Hj4iS3Rg97GUueStzjnjNE8+9OickrKxpxqfgXlx6Lj1g6Y2nax8i2DOCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3QXVsfJWZS9RusVinvHPYkcgrlaXHoSJ4cD8AYeNTD0=;
 b=Hwh4actUanl0GeN8U1OWaSRRrHN8D8PfWpuIefIYceh6PRV3FQgw8YMDR8LM8Qabg1xGUsrkSfNhW1M7a7+iK29FUA6RqpesrzFiZ4hksKiS9kmRF07T+eTZmD2iLexA6zS39c//HmoY2UD6FOOMvI64fJ48r2Lh0GUT9O4Njqk=
Received: from MW4PR04CA0390.namprd04.prod.outlook.com (2603:10b6:303:81::35)
 by CH3PR10MB7777.namprd10.prod.outlook.com (2603:10b6:610:1ad::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:39:53 +0000
Received: from SJ5PEPF000001F0.namprd05.prod.outlook.com
 (2603:10b6:303:81:cafe::22) by MW4PR04CA0390.outlook.office365.com
 (2603:10b6:303:81::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 17:39:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 SJ5PEPF000001F0.mail.protection.outlook.com (10.167.242.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 17:39:53 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:39:23 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:39:23 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 11:39:23 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1HdKDS3876424;
	Tue, 1 Dec 2026 11:39:21 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: Nishanth Menon <nm@ti.com>, Tero Kristo <kristo@kernel.org>,
        Rob Herring
	<robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
	<conor+dt@kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>,
        "Krzysztof
 Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261113185249.182956-2-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261113185249.182956-2-krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH] arm64: dts: ti: k3-am625-var-som: Correct missing
 space
Message-ID: <179614673184.798392.437109286020821400.b4-ty@b4>
Date: Tue, 1 Dec 2026 23:08:51 +0530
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001F0:EE_|CH3PR10MB7777:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d2a39b7-8b04-462c-3d67-08df4fd21b75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|18002099003|261009223027099003|13003099007|22082099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	xglI8MX2w5ve+NClUyuxjdFDpuVBpVVFLRp5f4jKZbwWNaG7Ha9K/fa7+JU17xJahZhdaIKirsUhlTP7xP1DoNBRkSwKJdrog1n/Cvd7ChxvXFvKjmVuHB27cLYNcCsakcW3xp4FVU5XGyT2GuaWsw7hhTIJ0ER7Up7m7klUrGfSbtvDQGDKiCHfl5Jfbtbx22mLIpcy39Lr9Y7WQPKsZYQbX1Cb0Ks4d88EZ0sK1W51OigwKCPZz+BKmHaDNJ413wkr1ce7wLSqisOH/PlIIacNToVijZTMvRp0o2SzG5TX4C0cYI2CYzPODO5ErB8/DyX5xApPWR3Z+vEsK3ahLaVqkg473PxGuaKMnTHXcs3qQMx8M4NMq4nOHYAi+EVQ/ZR4s7pLtxn7jbn34LNa/DnHCEINiDkXriFM1FxrL9qOK2QrINXtIJeW4QJpSABMHUD84NI5nC2lGPyl8uFAnz/Z9JC1J2O3R8XtNTvPML5BUr+qQkbjUCVIorWKmU0iibfVtVKdHXb1/P7+yAhpwQr898KiDMYAp+awAmABFpfp96LbLd1drs6OVRg3ibnH+btWWM+417XJoLuu65aUO91tSFqiz8vt47K5uvJ8o6GNlAULDaVcU8QyifJA3VnlyRkHDyyNzqLodR8xSfNTcw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(18002099003)(261009223027099003)(13003099007)(22082099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CpIMrHgWKRt929saVMna1YZcG8YN0+Yg//AeHnvsPh9b0n5A5HafuoUOE7MTqFRlb6BhBPt+D7rXzR0mRBKhODkhYqLwRqRM2ey3ez21Eesu+jD+cpcDbXdtMrpUNW72qfd7egeoFEkH4Nbz/p0m5uZsjm5ky0HNF86nRd2kaMqmQendfWDokFsNYxqg2oDKG/5pFzohk5N3H7xvejiz85+XDQ9wuO5y5Pi4jsC8W3eYAh1w355MF5M5O4N5vJy6CHbJXMWXyMfoyjJHEm7bewIA+e6/eZBnQGVRezk5juVi7ubiodWfs+k6egbQ63BnyZLV5YpOkLAjE5tNhLL90kakuXXuHEU7GBjbLEokVxYq24tkXo5DlE2Pj1MIq0bfEoLFqi+SGtwMLHQNLq6rp2vL/VYAS1Vd392q33O8WvPsYONkJzGqf/ZOHGoT5VEr
X-Exchange-RoutingPolicyChecked:
	mTawzYf8Z34yvPbwcc6nk9DKszuFhHs6eU004nLtwEzTikLHCqzPmB1VAsMeNDqf5EWqs57s1uNZUToEAy071GFZqqUMiV10aHBI5gya/S9HlAGxded6+zuFAt7htXOqJlGbFbfljQxVKf+x+Bh7QmY3cjB2yHR30u03hn+GU4XDGjXwhFa2mmcfjUxQ+nHC3h6k2SynZA12EFwMPZuG9mQJ+HlFa/eGFM/H31y+qIOSlwiMiegRC2Y0cfV+WBZ85kwRDahrMm7y72e1KYGXbzKXyncu1jSrbVMlqvtAByoB2pKCqbfJYOk2iBY3MyV3ImBlXlP9oS9Jwgc8JkXjOg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:39:53.0881
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d2a39b7-8b04-462c-3d67-08df4fd21b75
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001F0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7777
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX+iIX5XMyNFLf
 kVqt4Cy+EWigLAxzJvZwkWS0wzwmdOj+fXFCmPty5lFUXDyL0MKfxnQ3iDqrwvnpjEFlw+3BQaU
 bJYN8e1PQnuOYxeGq6vBcuIQNp+yr/zgWVboMnOxda3V/zd9lZ3DNNzZ9Us4gK65sbDPyzb1a1B
 niCN1AkPzS/CeWZJIp8+0BNFuN/HmoE1Pml5aaJF3mFK7E2iKZPXLmiMUZSAy80jq4wuim+eOOF
 76fiOLM+O92zr2veWczmFobOpdZiECPv2HzMn25uUSHbixbNzfz9aUbgWzFmlbWKDpRhMoO5tdz
 Mch5MurWiEbq6QGoRAncc260WD43r6YvYd/FG/i7S9BuCfhEoUrLXfgc8tTpFAjo2My6Q5AYa9g
 yUE0zy6MaZyLq+WFDAx8NpTd2UaXEAK89e2OKWV/LMbFPW8FqRZxRzAhwttDJSsuHoejnRp/G+P
 ukiADikF+lRvmaxuK9g==
X-Authority-Analysis: v=2.4 cv=G62JgNk5 c=1 sm=1 tr=0 ts=6b0f067a cx=c_pps
 a=f30+ahQCdjj2/zPB7vFTLg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=uBsx77wIxCp2eNyvnakA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfXxkopntXghOgI
 WjKnS/0dff8wXc/6bKlNDzRLPTX+idtmFNAnHOM6FiGfwnWEp6aIQVWugIJSBpF0wUSBFoUysNZ
 EOUFMT9pRjTAxKE5gu76u4YakgI9Th8=
X-Proofpoint-ORIG-GUID: uV87BynTVvIX4axT3iYl9ruWz7FvOEp8
X-Proofpoint-GUID: uV87BynTVvIX4axT3iYl9ruWz7FvOEp8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 clxscore=1015 spamscore=0 phishscore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010070

Hi Krzysztof Kozlowski,

On Fri, 13 Nov 2026 19:52:50 +0100, Krzysztof Kozlowski wrote:
> arm64: dts: ti: k3-am625-var-som: Correct missing space

I have applied the following to branch ti-k3-dts-fixes on [1].
Thank you!

[1/1] arm64: dts: ti: k3-am625-var-som: Correct missing space
      commit: ba9109477610256ddd231ef0bf336a73d0149f63

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git
--
Vignesh


