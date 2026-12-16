Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437197;
	b=g3TzUg4v/VJQukLGAcy9RzOpJDX2RZoAs0MzlzqE8srt5lLBtmR67xGHyLGc8d02buOh
	 T64iom1W2ArnmPoxs/1OoTrMAoyKiJwJXghzqwviWDHiH8xQofIT2INmE9ltnX84QFXbj
	 BxsbM5gvZ5GKjywcKFA1h5OZGIGMd2Tyuliz6tERljaDyHfFmzjKEf14WxAcrpbQBvgwR
	 rbKos5ZRsPeiEocUnyyXpykNA/8X5mJzYg7msqeo3xiH37Plh4YjuQpmloy1spTffjFQQ
	 LPtKYliAHddh9/9+ov7bz9Tqr2TklJ2BtzUn4WPv+7u2kRkk4rDAZaj8sOdC0+2PuxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YmX/DTJOb/Qi/ImtgRbgLYm7d+TbUijm1zh7ZKKJ2W4=;
	b=pFyPemG7S13iQkhrKL6RKv5wS8Ju6At6gE6HOywkGzn0dsjylF95C8bAP4WSwEy+KBwp
	 jus/WOMerdhBFpozYMs5qH1gOZP8Yv5N20Rb0ui3UEr/quXKPUi3GTxfZwXMrYDr1U4do
	 QzAdv3L45VKolSezmOtOyMqWci9XNNQE6ZvoEzPGZ3WZtZSbB3qc2cbZXGBJgDdwdmGFo
	 JvAY0QxdvtToH8uotnI/M8532lzif/3N9hwhrUi5QZJJvBtjHgVJW/avTjjmpmvSWGYow
	 h0vhtpbMS1x/qe9pPfBi1+0SuNux/HoJiFqJkDNPiM7NjL0yk7ph0851a7aEVT5B5dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=edDoVEFU;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=FvleN4Sp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB9F606A326;
	Wed, 16 Dec 2026 16:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB9F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=edDoVEFU;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=FvleN4Sp
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFoVJO3917913;
	Wed, 16 Dec 2026 10:05:21 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=YmX/DTJOb/Qi/ImtgRbgLYm7d+TbUijm1zh7ZKKJ2
	W4=; b=edDoVEFUcfBHFTbny+6+wjplQe/5Y+2l5DH668JVdxOAByVARCzTkpZMv
	7cfig/6iIgQtlZLtYVMzgdrRUtlgtByxKCSODZMrAHhVL5+VcPzSJQ1CF8OkcZTx
	VmteTDGsqNXjDnZPKTE2H85K2BsJ7s13izmj69sl8bcEhbAXzuh/pHP/abp1MUMN
	2Pwg7UG7524r1yBZiiNH3BwO7mmYosFLYUqWCQbbFVU9SzuhbAVA5tdI41l4Unt4
	NwPUglsRtMCKoX6tpnhMsd2RaSsXheb++nL1m7F0j04XzCCXvQoxIzLZaWTyQbr5
	Zz3aG6jJvKazZmZw+SyRbjsoBwO4Q==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010005.outbound.protection.outlook.com [52.101.201.5])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jkqwpj5vy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:05:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oglQuYa4GDrxYW2uwiqyNnvzUvHrAUG16s3+ucVjdigHdk7HZdbICVywhQlOhIMXkdMF1No4tk/ymyW1McKboQ+sTGZQf2WRrnESnZNoyRgZP2odI001rrrjNmm2vvW3nhu5PqusNIxxA7Gj5s2MKPJ1hfPWpwah7/F9fv+67qPXb87vr0hMbaCtxzfTz9Xw36RKd3Df0ktwPM/2gL1Q1R5CUUdQfGdivJmt4MsBbfSHIHCYRQnoY+EO+R/E/2NfyMoAaJo+u/9sjzjkUTj5SsdNVtONbjULDX5HxPaKhs8MiBWy9Kfayn5LAhm5g/DWOkfJ110AGm657/Iblix3Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YmX/DTJOb/Qi/ImtgRbgLYm7d+TbUijm1zh7ZKKJ2W4=;
 b=cDejwIDF2ezfkljDYHO/nuzilEAkQ68yQ3WnrbZuhGkMzUMxcYOaX7hniexmxpGGLvvNFJQ9LTuC9Mdodve7nix9tDnQkVkkPoQugievlIdSwMBEvnETc+TPfeR9fO8eq45SeGlTDeU5IkU/276f3L3xWcT2clPiwszH0B0WmKyS4MnxNthEsC7bVPg0iFTIhgaFxeFxR6GGTHsvyKknCJdKAyHONqPRXcdT4ds0yFBwzEhcjSjX6lM/EOrctNzcE3QjkMmtJvztlDXPg2m5+RBZW/NVyGLTshzTyY1fgwn7pyR5xsXcrgLqijdcVgUpTlhYNZ/z8eykGBtKTxwdIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=nvidia.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YmX/DTJOb/Qi/ImtgRbgLYm7d+TbUijm1zh7ZKKJ2W4=;
 b=FvleN4SpdbVMUfrAeLiUEqN6TQD1rEXgGLOIg68BxX250iNRwikDfHgryUUL9nkTIbVgkooq79sk9vEm+pDCfGys3e5vDe/WUrhfOtbVYcblpLYYh7q9ubdJxiXC2IhbfsfVWHWqmO0ZsLwDO+Sqv70fwp/k7af8mStMwouk66M=
Received: from YT4P288CA0040.CANP288.PROD.OUTLOOK.COM (2603:10b6:b01:d3::21)
 by SA1PR10MB7633.namprd10.prod.outlook.com (2603:10b6:806:375::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 16:05:09 +0000
Received: from MN7PEPF0000014A.namprd04.prod.outlook.com
 (2603:10b6:b01:d3:cafe::4a) by YT4P288CA0040.outlook.office365.com
 (2603:10b6:b01:d3::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 16:05:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 MN7PEPF0000014A.mail.protection.outlook.com (10.167.254.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 16:05:05 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 10:03:52 -0600
Received: from DFLE205.ent.ti.com (10.64.6.63) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 10:03:52 -0600
Received: from fllvem-mr08.itg.ti.com (10.64.41.88) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 10:03:52 -0600
Received: from fllv0122.itg.ti.com (fllv0122.itg.ti.com [10.247.120.72])
	by fllvem-mr08.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BGG3qc51610505;
	Wed, 16 Dec 2026 10:03:52 -0600
Received: from localhost (meghana.dhcp.ti.com [172.24.231.93] (may be forged))
	by fllv0122.itg.ti.com (8.14.7/8.14.7) with ESMTP id 6BGG3oFM010519;
	Wed, 16 Dec 2026 10:03:51 -0600
From: Meghana Malladi <m-malladi@ti.com>
To: <icheng@nvidia.com>, <marco.crivellari@suse.com>,
        <kees+treewide@kernel.org>, <laixiangwu@cmss.chinamobile.com>,
        <arnd@arndb.de>, <horms@kernel.org>, <afd@ti.com>,
        <parvathi@couthit.com>, <haokexin@gmail.com>, <m-malladi@ti.com>,
        <linux@armlinux.org.uk>, <vladimir.oltean@nxp.com>,
        <rogerq@kernel.org>, <danishanwar@ti.com>, <pabeni@redhat.com>,
        <kuba@kernel.org>, <edumazet@kernel.org>, <davem@davemloft.net>,
        <andrew+netdev@lunn.ch>
CC: <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <srk@ti.com>,
        Vignesh Raghavendra
	<vigneshr@ti.com>
Subject: [PATCH net-next v11 1/3] net: ti: icssg-prueth: Migrate from phylib to phylink
Date: Wed, 16 Dec 2026 21:33:40 +0530
Message-ID: <20261216160344.166468-2-m-malladi@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216160344.166468-1-m-malladi@ti.com>
References: <20261216160344.166468-1-m-malladi@ti.com>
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
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014A:EE_|SA1PR10MB7633:EE_
X-MS-Office365-Filtering-Correlation-Id: b06736dc-c7f1-4871-25d5-08df5b8e59c9
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|7416014|23010399003|1800799024|5023799004|921020|56012099006|22082099003|18002099003|6133799003|10067099003|261022075727099003|261026140227099003|261009223027099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	0s59ga5nB5Dql4ztJSAy1eTrLeouLR4tNhRkYSmpbwdOKDVP3sxbqFSrqQzto4V8m+ctqYOxjB9wVWUyr07wT5Ujc8SjtA6Th0oWauKv11PgS9N34wCAW6gvODmegoiLxMK92uwIPFd4IqpgmZOjunddIp16JcP7REPqMkY/YzrSHqTI7HZ+6ADnVCg6mBzaM6yhRcsiHahbp8NtFwtSfRu7/7J5a7TDZEgES2SALmXOE1A6Pu+lfFFZUtDbZ06rdEMYEgeCW/8bgr5L7OYtljA7L8D4Zgd2Pas7gT5YCk0xy32USkSW2n/1PkGI7tBWmXEhhxLv37lVK8VV5Zc2JIFfTszhb9dY2E4BFz+WK0HevH65IdhiwKbNAvzr3qNyxFzHH+fJDRC6y0rfQkSVfHl68ZsjU59fk35wTMYSNx759BE/INY+ccFj2WjQ1Uyn5k7iEK74LgTgIyfoHvgVS5sMj/zrWdg2MN7x8pXXCT94nRdVrn2ZnQfnm9cg9HNCyBoM6VMq3UfWgnC/467ykOT5s4Ybbv2mAU8MnEe+1K7yhfM4pNS+am2XEAFCExsijQXV1EU8pSzXjNRSFWv3WyN9u7M/i6gknr6uJAFhkbrSyvxs4OGSmEoHYEhLegnPFLZqBSNpPqjP1bqecOvYHz5YGwC/dOmiApKbXjVYExQXke3TYEbgaC1vXcDj55DeegpmA2rt1/iewJNZ/gYB9bIb3QhCxFa/LX4Ec7BVuYSbtX3ay8EcBfGC6mQhHGXk
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(7416014)(23010399003)(1800799024)(5023799004)(921020)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261022075727099003)(261026140227099003)(261009223027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	S1n+7jYCojJj4207XBwDiKtMyFFgUd4+KEipOpt7+NyQKd74bIdoADIbSH77aNSCx6lj0xDAf1DMWMxn3OwVElkItLilTmwsUm/g5h/dO6Jmu2S8jf/e8w1ZgfrXe4zO6NG7ryocfT+FEkhkyyv87OwX/rNrS99zZpEdPqzOM5hiq/0rEYtmVrIQxj5HiPQw4b9Z6jqm5HpVc2gNvotO7DmIliD8wIIhdaXk0aFc9Gi5gd7TggmS6u7cv2vQHWoC9pRhmH+CkX1RRB6cUTlgA+taDN8SSODXiz0DPyPkOXJfwRKJoI7906z85gj95EHUr712wt2OKZBrBGAbsuc4DCo/TXOikFaJjgSw+fRS/HEcgBsuc0Vdw0ye3gPn5QM5DIOBIi4dUxf1L/QXCWYEZOQyWj3BQP8iTwZvL3j7TLeavvL9geX85vgL02aIGGBz
X-Exchange-RoutingPolicyChecked:
	k71e9T6ak7h6vlHm/oRlrAhM7owrXrn8HBVQ7AIzhFb1XF8XM4cY07gE0G5E+2zWLSOnhIk8hkXf0aKYh7Tq1OryD64N0tiKAG0bIKCJjTHhg06I06ySgYVsTYnV1s4fS9yR5COhYLVZ7b2OvX82XzuNcy8qgvls/WOKXeHBq4mA903KyCzEWslq4cMQbtwH0t3hgqawc2lNM8RnfdcobzHKlOFX7UV9F/WMhWP7JwuPo5wng61zHrsIHEeQCHWPU/oUjsvfhkCj93ZEu9iuhTUZgdTtrI1bTkqIr7oyiGJUFZG2n3c4JdpkrO9pZorfzN/eV91dfBwMhUm9JZM/5w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:05:05.8471
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b06736dc-c7f1-4871-25d5-08df5b8e59c9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN7PEPF0000014A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7633
X-Proofpoint-GUID: HGP6O1IIYpsTq3A8JMUsXso4MRsX_ufV
X-Authority-Analysis: v=2.4 cv=aKtlOr9m c=1 sm=1 tr=0 ts=6b22b6c1 cx=c_pps
 a=q0do3moUNMjvKVsQ3EtoVg==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=jtHc9rbMPBbl7Y0iaHUA:9
X-Proofpoint-ORIG-GUID: HGP6O1IIYpsTq3A8JMUsXso4MRsX_ufV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfXwEHfYCIsCGzT
 x0j5YXLojDNjwbSDMnaR7sypGg1GiA51muvHZ5ImcV3lA6mzfxAqSXiWSYbigJC9l0UwlQUJ8/c
 nte9N7dLV8uY+ydZk7HhqdK6dKifqZJdKMz9srAiTzm94p4IxVLpi6sWC79/yf8Q2ap5JTuM9Xw
 ivwu85MXGmlx4UK/ZRxFNc588h4JXc+rIAMp9CljjDm5Yi2iaVLJaKfK1Na+3iv9B94kiXXehBd
 w7O69cfaNaEfoica9/DcGfn4GDRRPZcWqH4fUeHXS0koPygmyvKdFK9eX2p38LA80JjTITruqTX
 hbafMAida7rQvn/K/16oy4TR0FdRCXhdO1Gi6rVfGsRfV4cWNKLNmWI9VMBXXVL1PUpxxWyK8aO
 YnVBt3d5euUT080zO5oWFwrRDi1y4pARti9UwtgriZYYVsNa1bP6VYdZ5l5bMDNBmXDw6d3Cibz
 XM1GK85a+sX/p+1Vjvw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX8E0hzGba2Nmw
 3js2MimW/o0Tw294rIIdN5gdeEJZhRTITbm4z5KodmakGxaUEZPxD6Vr3Nhk47nxGkYfwFdIu4Y
 wDGLXVyfpeHEdFB84y4530t3qSk33iY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160064

The phylib adjust_link callback is invoked under phydev->lock. FPE adds
a synchronous firmware-driven verify handshake (up to 384 ms) on link-up,
which would block pyddev->lock for that duration. This also forced
pyddev->lock to be taken in ndo_setup_tc and emac_set_mm to preserve lock
ordering, introducing a NULL-pointer hazard at teardown and an ordering
violation in the firmware restart path.

An asynchronous delayed_work approach was explored in earlier revisions
but rejected: cancellation on link-down, restart ordering, and preventing
stale results from a prior link session each require careful
synchronization. The synchronous design is simpler and correct once
pyddev->lock is out of the picture.

Phylink resolves this: mac_link_up runs under phylink->state_mutex, not
pyddev->lock, so the verify handshake does not block PHY management.

Changes: replace emac_adjust_link()/emac_phy_connect() with phylink
mac_link_up/mac_link_down/mac_config ops and emac_phylink_init().
mac_capabilities replaces phy_remove_link_mode()/phy_set_max_speed().
prueth_emac_common_start() replaces the WRITE_ONCE+adjust_link trick
with direct speed/RGMII reconfiguration using values stored by the
previous mac_link_up(). Select PHYLINK instead of PHYLIB in Kconfig.

Co-developed-by: MD Danish Anwar <danishanwar@ti.com>
Signed-off-by: MD Danish Anwar <danishanwar@ti.com>
Signed-off-by: Meghana Malladi <m-malladi@ti.com>
---

Changelog from v10 (v11-v10):
- New patch; not present in v10.

 drivers/net/ethernet/ti/Kconfig              |   2 +-
 drivers/net/ethernet/ti/icssg/icssg_prueth.c | 240 ++++++++++---------
 drivers/net/ethernet/ti/icssg/icssg_prueth.h |   3 +
 3 files changed, 129 insertions(+), 116 deletions(-)

diff --git a/drivers/net/ethernet/ti/Kconfig b/drivers/net/ethernet/ti/Kconfig
index c60b04921c62c..6e5b9e37226e7 100644
--- a/drivers/net/ethernet/ti/Kconfig
+++ b/drivers/net/ethernet/ti/Kconfig
@@ -185,7 +185,7 @@ config TLAN
 
 config TI_ICSSG_PRUETH
 	tristate "TI Gigabit PRU Ethernet driver"
-	select PHYLIB
+	select PHYLINK
 	select TI_ICSS_IEP
 	select TI_K3_CPPI_DESC_POOL
 	depends on PRU_REMOTEPROC
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.c b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
index 9bb67e185a3ea..3786eb8c9e417 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
@@ -25,6 +25,7 @@
 #include <linux/of_net.h>
 #include <linux/platform_device.h>
 #include <linux/phy.h>
+#include <linux/phylink.h>
 #include <linux/property.h>
 #include <linux/remoteproc/pruss.h>
 #include <linux/regmap.h>
@@ -53,7 +54,6 @@
 /* CTRLMMR_ICSSG_RGMII_CTRL register bits */
 #define ICSSG_CTRL_RGMII_ID_MODE                BIT(24)
 
-static void emac_adjust_link(struct net_device *ndev);
 
 static int emac_get_tx_ts(struct prueth_emac *emac,
 			  struct emac_tx_ts_response *rsp)
@@ -272,6 +272,8 @@ static int prueth_emac_common_start(struct prueth *prueth)
 		icssg_init_emac_mode(prueth);
 
 	for (slice = 0; slice < PRUETH_NUM_MACS; slice++) {
+		unsigned long flags;
+
 		emac = prueth->emac[slice];
 		if (!emac)
 			continue;
@@ -279,17 +281,22 @@ static int prueth_emac_common_start(struct prueth *prueth)
 		if (ret)
 			goto disable_class;
 
-		/* Reset link state to force reconfiguration in
-		 * emac_adjust_link(). Without this, if the link was already up
-		 * before restart, emac_adjust_link() won't detect any state
-		 * change and will skip critical configuration like writing
-		 * speed to firmware.
+		/* icssg_config() resets PORT_LINK_SPEED_OFFSET and sets
+		 * emac->speed to SPEED_1000 by default. If the link was
+		 * already up before restart, re-apply the actual negotiated
+		 * speed and RGMII config so the rebooted firmware starts with
+		 * correct settings. mac_link_up() will have stored the
+		 * negotiated values in emac->speed / emac->duplex.
 		 */
-		emac->link = 0;
-
-		mutex_lock(&emac->ndev->phydev->lock);
-		emac_adjust_link(emac->ndev);
-		mutex_unlock(&emac->ndev->phydev->lock);
+		if (READ_ONCE(emac->link)) {
+			if (emac->duplex == DUPLEX_HALF)
+				icssg_config_half_duplex(emac);
+			icssg_update_rgmii_cfg(prueth->miig_rt, emac);
+			spin_lock_irqsave(&emac->lock, flags);
+			icssg_config_ipg(emac);
+			spin_unlock_irqrestore(&emac->lock, flags);
+			icssg_config_set_speed(emac);
+		}
 	}
 
 	ret = prueth_emac_start(prueth);
@@ -336,71 +343,105 @@ static int prueth_emac_common_stop(struct prueth *prueth)
 	return 0;
 }
 
-/* called back by PHY layer if there is change in link state of hw port*/
-static void emac_adjust_link(struct net_device *ndev)
+static void emac_mac_config(struct phylink_config *config, unsigned int mode,
+			    const struct phylink_link_state *state)
 {
-	struct prueth_emac *emac = netdev_priv(ndev);
-	struct phy_device *phydev = ndev->phydev;
-	struct prueth *prueth = emac->prueth;
-	bool new_state = false;
-	unsigned long flags;
+	/* nothing needed for RGMII/MII interface mode changes */
+}
 
-	if (phydev->link) {
-		/* check the mode of operation - full/half duplex */
-		if (phydev->duplex != emac->duplex) {
-			new_state = true;
-			emac->duplex = phydev->duplex;
-		}
-		if (phydev->speed != emac->speed) {
-			new_state = true;
-			emac->speed = phydev->speed;
-		}
-		if (!emac->link) {
-			new_state = true;
-			emac->link = 1;
-		}
-	} else if (emac->link) {
-		new_state = true;
-		emac->link = 0;
+static void emac_mac_link_down(struct phylink_config *config, unsigned int mode,
+			       phy_interface_t interface)
+{
+	struct prueth_emac *emac = container_of(config, struct prueth_emac,
+						phylink_config);
 
-		/* f/w should support 100 & 1000 */
-		emac->speed = SPEED_1000;
+	WRITE_ONCE(emac->link, 0);
+	/* f/w should support 100 & 1000 */
+	emac->speed = SPEED_1000;
+	/* half duplex may not be supported by f/w */
+	emac->duplex = DUPLEX_FULL;
 
-		/* half duplex may not be supported by f/w */
-		emac->duplex = DUPLEX_FULL;
-	}
+	icssg_set_port_state(emac, ICSSG_EMAC_PORT_DISABLE);
 
-	if (new_state) {
-		phy_print_status(phydev);
+	netif_tx_stop_all_queues(emac->ndev);
+	prueth_cleanup_tx_ts(emac);
+}
 
-		/* update RGMII and MII configuration based on PHY negotiated
-		 * values
-		 */
-		if (emac->link) {
-			if (emac->duplex == DUPLEX_HALF)
-				icssg_config_half_duplex(emac);
-			/* Set the RGMII cfg for gig en and full duplex */
-			icssg_update_rgmii_cfg(prueth->miig_rt, emac);
+static void emac_mac_link_up(struct phylink_config *config,
+			     struct phy_device *phy, unsigned int mode,
+			     phy_interface_t interface, int speed, int duplex,
+			     bool tx_pause, bool rx_pause)
+{
+	struct prueth_emac *emac = container_of(config, struct prueth_emac,
+						phylink_config);
+	struct prueth *prueth = emac->prueth;
+	unsigned long flags;
 
-			/* update the Tx IPG based on 100M/1G speed */
-			spin_lock_irqsave(&emac->lock, flags);
-			icssg_config_ipg(emac);
-			spin_unlock_irqrestore(&emac->lock, flags);
-			icssg_config_set_speed(emac);
-			icssg_set_port_state(emac, ICSSG_EMAC_PORT_FORWARD);
+	emac->speed = speed;
+	emac->duplex = duplex;
+	WRITE_ONCE(emac->link, 1);
+
+	if (emac->duplex == DUPLEX_HALF)
+		icssg_config_half_duplex(emac);
+	/* Set the RGMII cfg for gig en and full duplex */
+	icssg_update_rgmii_cfg(prueth->miig_rt, emac);
+	/* update the Tx IPG based on 100M/1G speed */
+	spin_lock_irqsave(&emac->lock, flags);
+	icssg_config_ipg(emac);
+	spin_unlock_irqrestore(&emac->lock, flags);
+	icssg_config_set_speed(emac);
+	icssg_set_port_state(emac, ICSSG_EMAC_PORT_FORWARD);
+
+	netif_tx_wake_all_queues(emac->ndev);
+}
 
-		} else {
-			icssg_set_port_state(emac, ICSSG_EMAC_PORT_DISABLE);
-		}
-	}
+static const struct phylink_mac_ops emac_phylink_mac_ops = {
+	.mac_config	= emac_mac_config,
+	.mac_link_down	= emac_mac_link_down,
+	.mac_link_up	= emac_mac_link_up,
+};
 
-	if (emac->link) {
-		/* reactivate the transmit queue */
-		netif_tx_wake_all_queues(ndev);
-	} else {
-		netif_tx_stop_all_queues(ndev);
-		prueth_cleanup_tx_ts(emac);
+static int emac_phylink_init(struct prueth_emac *emac)
+{
+	struct device_node *np = emac->ndev->dev.of_node;
+	struct prueth *prueth = emac->prueth;
+	struct phylink_config *config;
+	struct phylink *phylink;
+
+	config = &emac->phylink_config;
+	config->dev = &emac->ndev->dev;
+	config->type = PHYLINK_NETDEV;
+	config->mac_managed_pm = true;
+	config->mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE |
+				   MAC_10FD | MAC_100FD | MAC_1000FD;
+	if (emac->half_duplex)
+		config->mac_capabilities |= MAC_10HD | MAC_100HD;
+
+	switch (emac->phy_if) {
+	case PHY_INTERFACE_MODE_MII:
+		__set_bit(PHY_INTERFACE_MODE_MII,
+			  config->supported_interfaces);
+		config->mac_capabilities &= ~(MAC_1000FD | MAC_1000HD);
+		break;
+	case PHY_INTERFACE_MODE_RGMII:
+	case PHY_INTERFACE_MODE_RGMII_ID:
+	case PHY_INTERFACE_MODE_RGMII_RXID:
+	case PHY_INTERFACE_MODE_RGMII_TXID:
+		phy_interface_set_rgmii(config->supported_interfaces);
+		break;
+	default:
+		dev_err(prueth->dev, "unsupported phy-mode %s\n",
+			phy_modes(emac->phy_if));
+		return -EOPNOTSUPP;
 	}
+
+	phylink = phylink_create(config, of_fwnode_handle(np),
+				 emac->phy_if, &emac_phylink_mac_ops);
+	if (IS_ERR(phylink))
+		return PTR_ERR(phylink);
+
+	emac->phylink = phylink;
+	return 0;
 }
 
 static enum hrtimer_restart emac_rx_timer_callback(struct hrtimer *timer)
@@ -417,37 +458,6 @@ static enum hrtimer_restart emac_rx_timer_callback(struct hrtimer *timer)
 	return HRTIMER_NORESTART;
 }
 
-static int emac_phy_connect(struct prueth_emac *emac)
-{
-	struct prueth *prueth = emac->prueth;
-	struct net_device *ndev = emac->ndev;
-	/* connect PHY */
-	ndev->phydev = of_phy_connect(emac->ndev, emac->phy_node,
-				      &emac_adjust_link, 0,
-				      emac->phy_if);
-	if (!ndev->phydev) {
-		dev_err(prueth->dev, "couldn't connect to phy %s\n",
-			emac->phy_node->full_name);
-		return -ENODEV;
-	}
-
-	if (!emac->half_duplex) {
-		dev_dbg(prueth->dev, "half duplex mode is not supported\n");
-		phy_remove_link_mode(ndev->phydev, ETHTOOL_LINK_MODE_10baseT_Half_BIT);
-		phy_remove_link_mode(ndev->phydev, ETHTOOL_LINK_MODE_100baseT_Half_BIT);
-	}
-
-	/* remove unsupported modes */
-	phy_remove_link_mode(ndev->phydev, ETHTOOL_LINK_MODE_1000baseT_Half_BIT);
-	phy_remove_link_mode(ndev->phydev, ETHTOOL_LINK_MODE_Pause_BIT);
-	phy_remove_link_mode(ndev->phydev, ETHTOOL_LINK_MODE_Asym_Pause_BIT);
-
-	if (emac->phy_if == PHY_INTERFACE_MODE_MII)
-		phy_set_max_speed(ndev->phydev, SPEED_100);
-
-	return 0;
-}
-
 static u64 prueth_iep_gettime(void *clockops_data, struct ptp_system_timestamp *sts)
 {
 	u32 hi_rollover_count, hi_rollover_count_r;
@@ -1095,8 +1105,13 @@ static int emac_ndo_open(struct net_device *ndev)
 	if (ret)
 		goto destroy_rxq;
 
-	/* start PHY */
-	phy_start(ndev->phydev);
+	ret = phylink_of_phy_connect(emac->phylink, emac->ndev->dev.of_node, 0);
+	if (ret) {
+		netdev_err(ndev, "failed to connect PHY: %d\n", ret);
+		goto destroy_txq;
+	}
+
+	phylink_start(emac->phylink);
 
 	prueth->emacs_initialized++;
 
@@ -1104,6 +1119,8 @@ static int emac_ndo_open(struct net_device *ndev)
 
 	return 0;
 
+destroy_txq:
+	prueth_destroy_txq(emac);
 destroy_rxq:
 	prueth_destroy_rxq(emac);
 free_tx_ts_irq:
@@ -1139,9 +1156,8 @@ static int emac_ndo_stop(struct net_device *ndev)
 	/* inform the upper layers. */
 	netif_tx_stop_all_queues(ndev);
 
-	/* block packets from wire */
-	if (ndev->phydev)
-		phy_stop(ndev->phydev);
+	phylink_stop(emac->phylink);
+	phylink_disconnect_phy(emac->phylink);
 
 	if (emac->prueth->is_hsr_offload_mode)
 		__dev_mc_unsync(ndev, icssg_prueth_hsr_del_mcast);
@@ -2414,13 +2430,12 @@ static int prueth_probe(struct platform_device *pdev)
 
 		prueth->registered_netdevs[PRUETH_MAC0] = prueth->emac[PRUETH_MAC0]->ndev;
 
-		ret = emac_phy_connect(prueth->emac[PRUETH_MAC0]);
+		ret = emac_phylink_init(prueth->emac[PRUETH_MAC0]);
 		if (ret) {
 			dev_err(dev,
-				"can't connect to MII0 PHY, error -%d", ret);
+				"can't init phylink for MII0, error %d", ret);
 			goto netdev_unregister;
 		}
-		phy_attached_info(prueth->emac[PRUETH_MAC0]->ndev->phydev);
 	}
 
 	if (eth1_node) {
@@ -2431,13 +2446,12 @@ static int prueth_probe(struct platform_device *pdev)
 		}
 
 		prueth->registered_netdevs[PRUETH_MAC1] = prueth->emac[PRUETH_MAC1]->ndev;
-		ret = emac_phy_connect(prueth->emac[PRUETH_MAC1]);
+		ret = emac_phylink_init(prueth->emac[PRUETH_MAC1]);
 		if (ret) {
 			dev_err(dev,
-				"can't connect to MII1 PHY, error %d", ret);
+				"can't init phylink for MII1, error %d", ret);
 			goto netdev_unregister;
 		}
-		phy_attached_info(prueth->emac[PRUETH_MAC1]->ndev->phydev);
 	}
 
 	if (prueth->is_switchmode_supported) {
@@ -2461,12 +2475,10 @@ static int prueth_probe(struct platform_device *pdev)
 	for (i = 0; i < PRUETH_NUM_MACS; i++) {
 		if (!prueth->registered_netdevs[i])
 			continue;
-		if (prueth->emac[i]->ndev->phydev) {
-			phy_disconnect(prueth->emac[i]->ndev->phydev);
-			prueth->emac[i]->ndev->phydev = NULL;
-		}
 		unregister_netdev(prueth->registered_netdevs[i]);
 		disable_work_sync(&prueth->emac[i]->rx_mode_work);
+		if (prueth->emac[i]->phylink)
+			phylink_destroy(prueth->emac[i]->phylink);
 	}
 
 netdev_exit:
@@ -2522,11 +2534,9 @@ static void prueth_remove(struct platform_device *pdev)
 	for (i = 0; i < PRUETH_NUM_MACS; i++) {
 		if (!prueth->registered_netdevs[i])
 			continue;
-		phy_stop(prueth->emac[i]->ndev->phydev);
-		phy_disconnect(prueth->emac[i]->ndev->phydev);
-		prueth->emac[i]->ndev->phydev = NULL;
 		unregister_netdev(prueth->registered_netdevs[i]);
 		disable_work_sync(&prueth->emac[i]->rx_mode_work);
+		phylink_destroy(prueth->emac[i]->phylink);
 	}
 
 	for (i = 0; i < PRUETH_NUM_MACS; i++) {
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.h b/drivers/net/ethernet/ti/icssg/icssg_prueth.h
index df93d15c5b786..cc786f3691337 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.h
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.h
@@ -26,6 +26,7 @@
 #include <linux/of_net.h>
 #include <linux/of_platform.h>
 #include <linux/phy.h>
+#include <linux/phylink.h>
 #include <linux/remoteproc/pruss.h>
 #include <linux/pruss_driver.h>
 #include <linux/ptp_clock_kernel.h>
@@ -203,6 +204,8 @@ struct prueth_emac {
 	const char *phy_id;
 	struct device_node *phy_node;
 	phy_interface_t phy_if;
+	struct phylink *phylink;
+	struct phylink_config phylink_config;
 	enum prueth_port port_id;
 	struct icss_iep *iep;
 	unsigned int rx_ts_enabled : 1;
-- 
2.43.0

