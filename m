Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797402580;
	b=hWiwZpnMzYQ0+nboJZo6sKyYejQEyUoE3IqD15XfaoiTHr8GG6lxNqlvROf/T92gfAJv
	 d3LdpBwEBKSylxtYzR899WdQWj/fhwP30+zEN9dDprt3Kkp4mn0GQ9xGUT2VirLAq54CY
	 fCh+8FjCE4j79v+iov87j4y5if3zeeoUVGO+dGIqq7Vkr/WdotvlExwVO50r2WmuZoeuD
	 4yttEbYdjH0apw4mCtHIxHDPQ7eC/GKVTZGVvKS6CRj/vCJlmsmRzCYFBl6ohq0GEI6ec
	 CQVkEBYUWU+y3Jp9q8IlDcbn/AuUTTSnQLrDTPCZlPe6wFT6KvZzK3JWORBHzLQUHqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=7KhLxgmwf19GaBtZMg7jiKzCMaAyrmUdE5JX4PSPssU=;
	b=hx3AtOo/+tWWLxUsKpzcjj0O/ysbHE3KXST+kUEFEJt/M6NaTldrW7JL7JYUngdZA0ax
	 9b3wih/fMsC7MYwJE69hs4vvtLBh47MPbx1T0h/E0vtMbyXAq/DwAjm1zqStR1YLAiySR
	 OQ1SwzTzQScE7op9mE1JvQ7+CWUQrHa5FJ43t4vUMWKXlAi3pocdaw3NwNY/fcampQ2ED
	 ke+mns+iWFNxGtYwEaQZcXPHF2/xbzt6CJkD2w67aXUHpOKslwVb32rfKch6NXF6cCO4R
	 FtSYkBZ5Rnl41DRZAUtczSZALb2WNR4ZF+DjW+FoDgM0SsCscwoG5fZjERUZFYNqWJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Cj+NXglS;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="R/GoM5rW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA88C606A31D;
	Wed, 16 Dec 2026 06:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA88C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Cj+NXglS;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=R/GoM5rW
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG1atBv2607434;
	Wed, 16 Dec 2026 00:28:07 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=7KhLxgmwf19GaBtZMg7jiKzCMaAyrmUdE5JX4PSPs
	sU=; b=Cj+NXglSyotWNFEYHNfjUCxntyeF1mdDIZ6MFd+HAj7IBR7zMRR8hkEe6
	x4ACA2NJy2aE5zpyFKdvTbk8cC//V+BsErYJEHeqnQoMjYucCg0rcZfFoRP4iM4I
	z9DV5dnOvf0h+US4PGkyIdWKrC2PjoBlhGVPXmSFkT42QjWhS5VXal0np98OvaVU
	6J3TboqQQS5M4RYq7y0FA6X0N87VQk1hMdC/54Kvp4U8a/pWYON7axA2ZHtjDnr4
	RVRWk+jN/ScxA1ExcYJskKYfR3xJAFHs78j8B0hsPoDBWKAiKkXEJuGCDmT2+0Th
	zTZI+fKLZrXdAbuQEtE3k0ErfbXfA==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011004.outbound.protection.outlook.com [40.93.194.4])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jkgq1hfax-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 00:28:06 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RDx5Hxt7fwFBuwJ6y3FxG/qOQfeWlGJXEO+GU+adOFvJyHTxBaF9kDmRqq4GhzIP0vLUozMQIDrqn7BYNdnWQxZRCEv06927Ai5R4a92EDrbNrekHsdvHKU0w8upEJakd13FkF9dEElamXaDX3RuAglzXaVPaU5QYe+RHxEO0yluFhG3b5SMLD81VcdBuTcgY2zn/+WW0bglwvGI+gFmxQ87DdzGikYcc8hwk57LT4UVxXBxDEV4DYG0MzF1I+IWbVmSmw9fQ5TBssqH+tP5Oie6SI4wkP8cQ9FvtBWm44paC3B2CGfPZikS8sj4QHaILym65AWn+42vFBXyS3HIZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7KhLxgmwf19GaBtZMg7jiKzCMaAyrmUdE5JX4PSPssU=;
 b=qNi65noNpmSuYXHCGj43FEvnjxRDlyR84Z5RRRIwRoW/puA85xx9XgDS2k9Mn87GnT5oiqHB9HykVGhJYS8jJhKaP2deZt0p0jTuQZPQfTyvacMl1JbBKlRH1c2RQhNNBsDbdUzJxPGApFYMefdOTzfJ3LUGY9l2DGshiEKeTkHHOo6dxKjVTjop33LhPnxggIRg/hQX/5ZZWOd5s9nBjnl7nkubekSg9JsdhFRngzKz0I6knPtddJ94+1i4Dn/8hvbTlchnYYyCbk196eojI3Pc1wYgKpZtnCWZ4U3cIApLgAas4dJWe2U45D+IKHKTZA+rq30rnLaDAi+D/054Jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7KhLxgmwf19GaBtZMg7jiKzCMaAyrmUdE5JX4PSPssU=;
 b=R/GoM5rW+ncoYSc6JynREpEF4eR+Qgddm9f545bYmNZx/FLsVPkjqek+1L+roC/oc+opD7bc8itkRvr8FMCVlFA3+aqG1YYkzzWuGvvzq2s/ky1c4Xn2ZHkqDIbN0odDVNQQagQzcTM/PlwM9KwwjmY1AKCtBGOzNZlNbGp2WNU=
Received: from CH0PR03CA0292.namprd03.prod.outlook.com (2603:10b6:610:e6::27)
 by PH7PR10MB7851.namprd10.prod.outlook.com (2603:10b6:510:30d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 06:28:04 +0000
Received: from DM3PEPF000265AD.namprd02.prod.outlook.com
 (2603:10b6:610:e6:cafe::a5) by CH0PR03CA0292.outlook.office365.com
 (2603:10b6:610:e6::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed,
 16 Dec 2026 06:28:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 DM3PEPF000265AD.mail.protection.outlook.com (10.167.23.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 06:28:02 +0000
Received: from DFLE207.ent.ti.com (10.64.6.65) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 00:27:14 -0600
Received: from DFLE213.ent.ti.com (10.64.6.71) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 00:27:13 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 00:27:13 -0600
Received: from [172.24.231.93] (meghana.dhcp.ti.com [172.24.231.93] (may be forged))
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BG6R6O03018389;
	Wed, 16 Dec 2026 00:27:07 -0600
Message-ID: <dcb80691-4c50-4832-a22a-c654c8bd28b5@ti.com>
Date: Wed, 16 Dec 2026 11:57:06 +0530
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
Subject: Re: [PATCH net-next v10 1/2] net: ti: icssg-prueth: Add Frame
 Preemption MAC Merge support
To: <netdev-bot+sashiko@kernel.org>
CC: <icheng@nvidia.com>, <kees+treewide@kernel.org>,
        <marco.crivellari@suse.com>, <haokexin@gmail.com>,
        <laixiangwu@cmss.chinamobile.com>, <arnd@arndb.de>, <afd@ti.com>,
        <basharath@couthit.com>, <parvathi@couthit.com>, <horms@kernel.org>,
        <vladimir.oltean@nxp.com>, <rogerq@kernel.org>, <danishanwar@ti.com>,
        <pabeni@redhat.com>, <kuba@kernel.org>, <edumazet@kernel.org>,
        <davem@davemloft.net>, <andrew+netdev@lunn.ch>,
        <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <srk@ti.com>, <vigneshr@ti.com>
References: <20261202191238.2221903-2-m-malladi@ti.com>
 <179632839318.3146.10515780344366015302@kernel.org>
Content-Language: en-US
From: Meghana Malladi <m-malladi@ti.com>
In-Reply-To: <179632839318.3146.10515780344366015302@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265AD:EE_|PH7PR10MB7851:EE_
X-MS-Office365-Filtering-Correlation-Id: d2ca7e81-9f02-4188-f65c-08df5b3dbcb9
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|7416014|376014|1800799024|18002099003|22082099003|10067099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Hbo9frQAcjegJN2D0KBnacGd15OXQgVRVheau6PzfiiwyAAL2cYnfFlQ4MwHI0i2K+o741NQ5uacXgLubLuBeewVwR49mk1KHNCnRnGmp3SN3c2BWoRlay8ESh1GKgbUqb8JvInO1lvs5M5JMYn8t5FPxrkghdLj43FPaSrcwpMW0oaj2rRt1sx/TZgCcyndN4loC/lHYfvpsRpGAo9zJifY/GjAYHzk1IjiuLGSih8YhmoL+n6mME5U31lkBR4DEypifm7lILfMtmbF6Gm1tJGgyMK0qv0Bms4X9mDvsBF+aP1uvSQvZHjAfpWjz2x2rOp6qg55Oq91bz3Za78zAXWwostSbwWRD0XTNaF4/yDEKHm4RX6g8CY2uuomm1QQ/UoWSGRsjaCzwqOptWATkwjtzyy5qv05tq0ZnDckAeBq+weQ7ayIREgWlU1ixcTyHEUtiwpyjRKipud9NxzEusuOxF/ZW0jlL4Hi3j9iSbRE6b/vGXKOGda52icADDBtIvJbQ8BVIIGy8TPRCt0iV0dZDBc5U5O/pnuv32eszpUA4+yW48z40se4kBhSHNrDDAvdJ+2THs+/wWAuhkcaTWTpsX4Uc7MxfHIf/J6+hptkkMUeaMSnoPfFZRH92GlMK5rm7mx8dEGMCeQfO3jSPsKBdUwaROQoAaBQ73OdtaOoDsmKDPWxn18ikgRMMDtb4uykDAOEk0x9KLn/EvuWrA==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(7416014)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tqNSgNDskK6Xq+1DRna3/eY7hdjYJ90GTpsXkl+/QlEA8w1QJQBEnd4sLhyQ2io+1UTLn1hbjaybtriGfhJXMIDZWr+heigfxiZN4nITd3sqE+/oYjuxC0SqzM86ALtFQPuC2lemzTW88ibpaI++J/r2aKT+j2AupHQ/5VDUpYkm1y1MGwweNewo5+dNFI6lndwj9+dzyaVfiuTOaxBuDA7frrLBsPTHAtspwbGKiSRA2o6qtXyj+hwcjpqls0m1dVOoXQm3yBZP55z7X8lu/i/6dklKWZ5yvl3ZXUteYKo0JoE+7g1Ubs0feCB8BPSOfz5yl3jtPUEO1I5S4AjtEDdmHAXePnD5eOdpzzSbZ6rvEnkCIKPzs0OV2YE3/VEudoAzgbIfXMhjUmXOoYMV4Ufee7Dk+KGI6+8KcB3P4qHwlpTOKge8DcG2ialng4fE
X-Exchange-RoutingPolicyChecked:
	oJf6myZbB4/z3MRabyXqRAk9K4DWTJ1qbIu5kMU9tmAnhkAaA5VA5iEX4lDmHXYQ5NIyMkSG+AK5OOTgZfEb/isnPfzYvKs0cOhhCRDhp8IpMKBaMll9qpk+APWa64W4nIzjvWgDfJXpH9fT49LUvnFtQWBJmc2k08YofZ/VHI5ni2TBOGLx8X54cFNoK/NLKHpchplnt7cmBYmeVPQMAR+3EUArqe8c/JqGByPi4j1BRGp9X9wwRyfTzajWjvWkWicgWl/OGkG3HHb/pp1XoTiuM9MMp23RHB4Yc1ZB+L7LU6+rwxfjgE49M+i5L/Rbw5wdqwD1/gTWxTf/hfmJhg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 06:28:02.6408
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d2ca7e81-9f02-4188-f65c-08df5b3dbcb9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265AD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB7851
X-Proofpoint-ORIG-GUID: LiMouJD0mniXSeuEbc80EGm9TFVFqRig
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyNSBTYWx0ZWRfX/Jk4P+4VdWvl
 rkM32Zo7daD/Zg4lR4F/d7du2Al1rUT8LwVvNzWFLS586yDONSxKixxZk6kQOJYDRv0dS0BQ/3q
 3DfkRpr5juM9XRTWK1cHwAZs9pHKX0c=
X-Authority-Analysis: v=2.4 cv=W5GtxhWk c=1 sm=1 tr=0 ts=6b222f76 cx=c_pps
 a=FYRcjPsbj8Vbl0y3HSZiwA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=VwQbUJbxAAAA:8 a=wfDLihAWxp0N_4a-zRkA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyNSBTYWx0ZWRfX4k9yK/ySAPOO
 9CLOmEWz4BAQX6bMSXqCIXClghuRdGq7FUOocXaxx0M/f8Tfzen2nf2OtUojI/NXnr4TSEO+Bc0
 YqMh8jqjXBjlOnqKgob8Q+Wam7Fee4F9STUKrxAV99kkBrONCHwlJA2XlqqN1C/RNnJ08hR4AdP
 GdmCntNb1SP2y7kOKPPHx0TEnsgjUylI++fASBMjcdya7+hYhJHyfnYBPRuo+Gfd5/XBarwWEyg
 jhFMvH1yZijiyero5/b69ft+vmi7b5vL+otH2HjyUpnMi4dA/aLBQjnl7Lsd5Uaph9WV8ttZMlK
 J594SVI3AYxFuapgCT83nZ21V0cUHULkoogv4TG2EVdHWMYTssMxvQjCby5jJ2NE+coC0/iL6qp
 sgSd3R4G6YC0kIcroC7NDGGtJU3jJT/aSPePphPqObu8rlmCYTajua9pe73jz9dhzdXZt6EU9zz
 9XNLMlHMQVMtJm6mXnA==
X-Proofpoint-GUID: LiMouJD0mniXSeuEbc80EGm9TFVFqRig
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 adultscore=0 bulkscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160025



On 12/4/26 01:36, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 2 · Medium: 3 · Low: 3
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
Few mediums are valid, will do a respin.

-- 
pw-bot: changes-requested
