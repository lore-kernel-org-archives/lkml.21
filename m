Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842033;
	b=2n4wIguLp0ZezXUITaZEmfrTAEsFRqRxxDiAmKWEAp0j/HpxajdR/NDQaa3Sm23IZZbJ
	 pDNO0/E5n1sOHBbF9reWQFeF6J1e7guXQP6NT3CjMRj3+mzaMhfsUHs3thfIGuahF4+dh
	 Ugo6qf2vH9cCMfTueaDB9TA2YENAna4eglVic+9Z3B/JzNP1dgS+HQZW6Q9ukLr5m8GIk
	 Cmftf1QwUt6K7FvnCCDRFsHHmwOzUTJnAdW/sDVfsUNc8OCUlbOLi7QJaWWacEDcOfgdq
	 syNW5pT6SXBTLWExnJDKoxcAhXZEX/qaIi+MYnvmgWX98Efu/9TuwYMhhFnAT+h+aQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842033;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AooFmpE3ZCSJVFnllGu3UsrL+ep4ct1q2jHnn185BEQ=;
	b=TgAPTX1GRW/hW3IOCHGU7nbQyNaGQSmkfHE5KjnzBrA3gMlTU7Uk4UsL58z08ViNz/8U
	 xinjdjV0oyk6uWEzlqYAABAGkZJd45cRBaIdzqOWr9hiYLh6A7BuJZZ1CPzOis/J4d5dk
	 bg0Uoa1WmGzu8K28CEsVbqyHJLsyrBqC3N1WBTkytLcn1Ah7v4UY3OD4snCWu9WTmq4bp
	 u399mauHsC1UppOoEWKD9MysruGebObP+NfGlP2J5kI9xfnbC/2vkBb5Ek4HHHlH0aV1x
	 Rgw2pmIc4NMMCbgRW6EeiFKFGdGQcpIycp3U/bXxlMX6jYeraBTfodlMwsIEXM9s0Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Kir5qGiQ;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KKVzpdUf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17E5606A31A;
	Mon, 21 Dec 2026 08:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F17E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Kir5qGiQ;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=KKVzpdUf
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BL7oU0C2477903;
	Mon, 21 Dec 2026 02:32:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=AooFmpE3ZCSJVFnllGu3UsrL+ep4ct1q2jHnn185B
	EQ=; b=Kir5qGiQJ2HIiEsrQId4KECzTpL6Io+aZtUP3zwi1PKGyyqM1Lv/Lc0Ig
	VwB2SY/JfJ09oOWObKQ2JauxD27g9cXPYVwhu0u0nsmaKaEAVHQjuo3tbV/woCSe
	2HpFg//dcgMY2p4h0HLi35H0+8ZkUtw6GX6z2X0RHsErBlrpvfkURv1n7Eis0RnW
	lx1ZGyIf1cRDldC0fV1a+M1A6w1hq02Cm9JDH5EmzdAxQmJhsAN3Xts2S7gdvrwJ
	viKAoYkkLx8Q2KjmjG/0XqThZRoIZg+0gtFkMJBR7o6bUeaSUpyr7C/seFBb/HUu
	45Zq7fIFHvJ3n7kT+JaGxJVE8/jUg==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013034.outbound.protection.outlook.com [40.107.201.34])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jpcrs3y15-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 02:32:53 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MTpDmQKcMKtzbNMZ/f9MWnFwwMl8C2GMxJwlMnCDMEPtJtmH2kQ2sz1aeS3GDzG4vM8FiWEJrvapiWkf4WxJnLVzzBp7xfcwqCXuatgBlfzoGSgMddIbQxGBi4L/3nyyuRasDbv8oBP1G6bww8DEiPEULjvGd/j1NOQW3A8FrPE2j1trV0MyDVUlb5/vWz9AbnZCCIneMxncT/u0TDn/J40frJuUc/LtSFCYqrrDitBHjRtn3/qIcBJJiDU9QmS9Jp8airlqsHhNPcPAuIidTlboUHYB3Cghd14DkauLPG6C+DOGE4u9k3nJFGN4cwOgJBVOUcbpJkmOIwCTj/M56w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AooFmpE3ZCSJVFnllGu3UsrL+ep4ct1q2jHnn185BEQ=;
 b=SksrN/QD/RcPwlbn8Cd9la/HjaNjFcfC8LLRxe8N7FaEEFr8zUNYWGMWTxW7pYzPJUKHNhbTPVaA5vfDnwAC4Jt13m1RAF0Hi7lRfLa2Alt6mdTGwlZfYntHtxpvijbVeMlpw9HbNc6IrMY5VncZZJy0KxD35bqve6Vhd6UxPJPUsi2QVBl+mawaQChPGDFy5H9dpAXL71RNLtkeh/FMCKixGGtG/WBpZMoHy5KUvVcHWw/clwJPu/BOxmVSpWkdZruq8pfPxcF7dhSi7ezY9n6jl5DJ2Oz3T7vPDgrBLxK4R8HzldZv2DUXw2XgT9vrUPO5xnfPb9h787UDJar6Jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lunn.ch smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AooFmpE3ZCSJVFnllGu3UsrL+ep4ct1q2jHnn185BEQ=;
 b=KKVzpdUf96sdGJBqtR8wHBAlr0Y68cJq8roCXjrTOIE8TSC4iHhRCZnCNdPZeXH1qchGS+DXJnr4UloPjVXPBXkedd9Y7XtKt0NmGQ5XTsp/UBFatU6oAu1ly1Fa5N6rv9qRnh8n53Nv7mPWp1P9aCYXPqAZ/6puSY5fuSh+tYQ=
Received: from CH2PR14CA0010.namprd14.prod.outlook.com (2603:10b6:610:60::20)
 by SA2PR10MB4649.namprd10.prod.outlook.com (2603:10b6:806:119::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 08:32:50 +0000
Received: from LV8PEPF0000005D.namprd02.prod.outlook.com
 (2603:10b6:610:60:cafe::3e) by CH2PR14CA0010.outlook.office365.com
 (2603:10b6:610:60::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 08:32:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 LV8PEPF0000005D.mail.protection.outlook.com (10.167.245.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 08:32:50 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 21 Dec
 2026 02:32:30 -0600
Received: from abinash.dhcp.ti.com (172.24.231.189) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 21 Dec
 2026 02:32:25 -0600
From: Abinash Ray <a-ray2@ti.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
	<davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Nishanth Menon
	<nm@ti.com>,
        Santosh Shilimkar <ssantosh@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <s-vadapalli@ti.com>,
        <u-kumar1@ti.com>, <srk@ti.com>, <danishanwar@ti.com>,
        Abinash Ray
	<a-ray2@ti.com>
Subject: [PATCH net-next 1/2] driver: soc: ti: k3-ringacc: expose maximum ring size common to all K3 SoCs
Date: Mon, 21 Dec 2026 14:01:14 +0530
Message-ID: <20261221083115.2203565-2-a-ray2@ti.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221083115.2203565-1-a-ray2@ti.com>
References: <20261221083115.2203565-1-a-ray2@ti.com>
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
X-ClientProxiedBy: DLEE214.ent.ti.com (157.170.170.117) To DLEE201.ent.ti.com
 (157.170.170.76)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005D:EE_|SA2PR10MB4649:EE_
X-MS-Office365-Filtering-Correlation-Id: a78b4784-6568-4858-1562-08df5f3cffbc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	oFwHOxagj0KYIBDBCFz13pKRxw93wFO1sXjgrE1NmMj5w5EJg1EJ0cVYxWxzUzdhs5JfT0ko7dZvRaY3g+apT+03HFunFX+3hcp+pko4LkVMKM+OBR61F6VO4R1XImQ8FhFbjIS+4k9OEcfPwO6yL9GvYD3UfQqzyQcWQYy0/QDOq5hwmvjdEG2Tzw+3YPmOdOaXZsin7MDAXya/gjDpfVMCqlwIJvd6ZveafDJ49eOvAGY8xjdPk2xYc9umos641+8EP4lJfcvLgl9d7c69IWsylGQVljH5LUVcEKorYbrlz9tIknqXRsh3koQNJdS1Y7IGT4b3QpoqIYMf5T/7Qvf/oCMAV+gf3ats/IVZE0B5Dc0b7V6sw/2KoBCj64gZ5zf6UzgDfW9dDs+icBwbg5C8ItaEuJm7OWysMLHh29vjdYEKTBHdqVH7vLxT1LkTsWfKQocl4uTlPt/5OnDM1rgFg+tb8dxI63z56Ut0hrMKY6QC7IFnH/BGXJMm0ocXLA64sr/n1VOm9FUIIpP3ycC+iatZ5HAOBkdav1/tR8TZvdCAM2DZZy0AcijCfp89LND+rqPwcuBiNymGG7j9CUqjNB//Yr9mODDzYeYii/a9Yn5mUlpbcCiWxZMBjArowyQdyhMYcsEHsJqW1oE1NJOAXBcptExmcRPx7L3UCllpLLJx0wlQhn8TraNQ8m7WxiV9nE3XR1EQ6HH0EgGmWg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	uUkPq0YXy2BXf/p3EGPHYH0F59MiB3gyHQlno48Cbyo55PWehZaPRH7W650GH8G41ooxnTd4nxbfWHR0B80Hjoq8TTfaZWJuRz37HSoksvY5gewKrTV282NmVvr36ekTv2h/ZD/9+Jf53CfpQcQpOhJaVb0bL/xwUhXaeT0g1SVoWwV4G+u3CgsOvgK+weIi0Vrxmla289DEcDwwhYsnFXb5nfni2WzTiKyvPq+hmx9D86vwFzsfQzrxuNz9grRPYnbbdEI4DWHq3QYqTVe88elrK+u3YIKHu8oQLQI8ohXJUiDyxSuDm9tY2sAi6THxmd0xJozz1UgD88EIFqVVngxiEIJ3r5TG6J8K3a/4/4T61W7t8ymIyvyO/I1NiZOM65jfgo1GUY3UXjlEcpvxefhGgSgttN/ueQOrKVjRA2HV2Ot3IEjktWgcMoNPG5Pi
X-Exchange-RoutingPolicyChecked:
	hkoCvUsLNd28GMbiyZWcLxK1NZI6pAuWURgcM6f6WplpXqI25L5TaqVsBERwZ4EeBvR1nWNuVy2LaUs+VpBo5jpFGKEHr2zpgArTiLKquUrcMKwMvISsEXLqGnKh1B5sg+BNaBShum5Sngh5WqPp9fa4GrJvCys6FXUmyJZApt7JfRTAq0HfXpQhXquTey9tztORwY0IGE+6vaaMs11uQ+E+HaiNAv8Bc9ThTh5Ez+jGb4tm2rTT09ebrRzvkmd58N7pexuaPBedvVfDS0mSZALH3uJIipGlRXLQho/mZ8THxX4OAJazP1I2f9Ydir4DHnkLU6F+cb8P7iiVXtRcag==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:32:50.1954
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a78b4784-6568-4858-1562-08df5f3cffbc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4649
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfXw404VDQMbIwl
 /ZKntCs6KRS/ijRI5BjIQhDU5NwVdaQPecIMmZOPfbXq8gICKSL6I3VSWndxtVtYAM8ILIQ326T
 ZUkbrbSZoZtZ16T/NqqS+CwdU2Tg3PI=
X-Proofpoint-ORIG-GUID: 7NW3pSZnabxkdkgD_fSTVbgJi3m7MU2u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX9JtfkLoaqo2D
 bJOkOO16bmFHIKfZ72RILafVJvKbqka4ZkXex49aOuSgha9RLjJM/ih2ZxWmaJZG/3bx9dL1irX
 srJuS60MDY+B9NeAF5aa5Vfl1inb2PVAXvxFYB6N0H1xVmG9cE3l3YHUYAjU9ssCDyDE1DTv/Zr
 J0OCE8ImVx9OkHMJgeHMLaSiwu5JK/zf24v4mmmCWjk164OjniUSD0f3Ylkpk/20VYGrDiYKgJ2
 pJsTHEtOd21n8JJbBDeeLf2i30jI6xwsfuzbVYo16ryIA/J04EbaeoO1bYG/xsU3hibG9D6cLtQ
 2l1HY7oCiwgnF9exJSmv8nT+1f0gNu0U/KQfGS1PjmkUS1p43+nbuKxIMALaWsm6eH+dU8I4bJU
 Ve+8+XDHMlQaOFgwZHN60pd77OkcmCSRBaEEjOWeWew4v/Pbo60Acy7fUKEBuK7ZwOj2YAAqBJe
 WgAEfEYLS0LpvuDf6+Q==
X-Authority-Analysis: v=2.4 cv=de0VTnXe c=1 sm=1 tr=0 ts=6b28e435 cx=c_pps
 a=8SlpipC/tMUw4p3hnqM13g==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=fjz55Y-I6JgA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8
 a=LeF4nInzcQWqtf7fvpwA:9
X-Proofpoint-GUID: 7NW3pSZnabxkdkgD_fSTVbgJi3m7MU2u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1011 impostorscore=0 phishscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210023

Drivers that let users configure the ring size need to know the largest
size they can request. It depends on the ring type of the SoC, and the
masks for both types are private to k3-ringacc.c, so drivers would have
to hardcode the limit.

Move the ring size masks to k3-ringacc.h and add K3_RING_SIZE_MAX, the
smaller of the two, which is safe to use on all K3 SoCs.

Signed-off-by: Abinash Ray <a-ray2@ti.com>
---
 drivers/soc/ti/k3-ringacc.c       | 3 ---
 include/linux/soc/ti/k3-ringacc.h | 8 ++++++++
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/ti/k3-ringacc.c b/drivers/soc/ti/k3-ringacc.c
index 8c5f685e10f6..7b5fee3348ca 100644
--- a/drivers/soc/ti/k3-ringacc.c
+++ b/drivers/soc/ti/k3-ringacc.c
@@ -22,9 +22,6 @@
 static LIST_HEAD(k3_ringacc_list);
 static DEFINE_MUTEX(k3_ringacc_list_lock);
 
-#define K3_RINGACC_CFG_RING_SIZE_ELCNT_MASK		GENMASK(19, 0)
-#define K3_DMARING_CFG_RING_SIZE_ELCNT_MASK		GENMASK(15, 0)
-
 /**
  * struct k3_ring_rt_regs - The RA realtime Control/Status Registers region
  *
diff --git a/include/linux/soc/ti/k3-ringacc.h b/include/linux/soc/ti/k3-ringacc.h
index 7b7fc237c08f..13547b44b361 100644
--- a/include/linux/soc/ti/k3-ringacc.h
+++ b/include/linux/soc/ti/k3-ringacc.h
@@ -85,6 +85,14 @@ struct k3_ring_cfg {
 
 #define K3_RINGACC_RING_ID_ANY (-1)
 
+/* Ring size fields, in number of elements */
+#define K3_RINGACC_CFG_RING_SIZE_ELCNT_MASK	GENMASK(19, 0)
+#define K3_DMARING_CFG_RING_SIZE_ELCNT_MASK	GENMASK(15, 0)
+
+/* Largest ring size supported by all ring types */
+#define K3_RING_SIZE_MAX	min(K3_RINGACC_CFG_RING_SIZE_ELCNT_MASK, \
+				    K3_DMARING_CFG_RING_SIZE_ELCNT_MASK)
+
 /**
  * of_k3_ringacc_get_by_phandle - find a RA by phandle property
  * @np: device node
-- 
2.56.1

