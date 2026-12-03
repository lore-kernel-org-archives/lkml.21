Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281839;
	b=j/ecwUXFBnO96VpoCvLKeMM366/xuG6VaFZKagsq/ajJ3rMMNxmHIqgSIVorPuCBzKNp
	 YUmwIhIWpDvOqQNemiKTBd5Dnyb52fHgmkxRTfH6ougDdp6sCm8tW3P3aeBUbrDN6BcyA
	 83Hh7huV0ZbVWWlOtVgkb24ZkZKwbxDS1FWQTZanivabZjkJnrNkFmrwE4bZ2U/tEDh8w
	 TBomUJemPS6URzBzbw8FnFopRZnxq8SuNFxHc3xQTeKvTCQkr+GU4J1xcjwtQsIGqIKxL
	 fNNLLXbyF4A4yPEwr8hZN3lZs4m+S+lC35LerpwjP8oqFslGp1nv0P0WOkApqH+MBzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281839;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7cXcZG/VxGn9KrOEVee8O+96PAdirLGqJUmqt+PcgiQ=;
	b=VzNB7DEl4X31Otq/Mlu0R4IhCGIVjqABp/SM7C3AjF1JboBXUgR86bHTS6zaz3V2oGkz
	 xdJRqU2KMNPGs/DboDODC1bUGet90Y9WU5fbs1N1Xj+C2+Irq2lAVOrzd/AVUXclmCAkt
	 +IfxHiyRRvr1WbNFBvAGFnI46TFt415oaIsXqZFKD5Q5bbwzNslSYDDW2G0QMFWGEhxIF
	 h2FkGLJcC9uxvnZ1y7yj/p2Jb0BEJcI7iyfc5R/I0kECMJuEA1fouhu1t0issL4s6IErf
	 DBL+B9J96PlOwVS44IogwNrLwzgs3GQLA43RtgUf1oQjZeEn0GtqCrafrGCR5/TiSvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Jq2Y4PNQ;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=P2INOJgj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC27606A697;
	Thu,  3 Dec 2026 07:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CC27606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Jq2Y4PNQ;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=P2INOJgj
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jrak639309;
	Thu, 3 Dec 2026 01:10:33 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=7cXcZG/VxGn9KrOEVee8O+96PAdirLGqJUmqt+Pcg
	iQ=; b=Jq2Y4PNQ31uLUfJIv/kHN1CATAVf7YjUhjNHAuGOdLCFi3biylZoPn6Ba
	IkgKZ1aRfDpa8Li906DEBIUg3XTEUcJcY2GvsdV+JzYkhw/x5kUYXpWA8uW37ZHn
	o/Zenfk+YPM73+0AHPXIHV/SNCcwWAIByqfrV/nW2vGSkcdzDHV/gJyzf5DPEhkI
	jsUxkP4Yfvccmj3ifzAh1iJkyMFs7Za8+bNcvtrpnmjpnIZ8sY9Y6adxyQtVD4LR
	4I6sAfBhGBXpnWALSJB77wCEI4TFHUG0+T7/PtnWqgGCNWul/OG2uAEZP4gI+4LM
	6uc3/YYHtYMQTdMfrBQct6khUPmGg==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010039.outbound.protection.outlook.com [52.101.46.39])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jay941a6m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 01:10:33 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=stvzAYIXUtbslpI0xT4P5OtElGoMIl4bYZWSqlv/ohULTHHRPOnnD3E6+1Afx4ZIya7u7Oe76aVhjR3JSfBvdzov913bpUDS19McTWMdGI2H0zK0G7dUulHQwYfBiTkr7M22+hAyFRlY7dGfKOyMsTS+BJ7fih17Bu3ywB8uBeEant8RAjuWpF4a15dz3MSRBX4hB3l3htJk3QgaXXSP1t7+S2+exyy7hrUhwxMYZU3xeK/J9UOMMjm+WG9bM8NpS01qzu5erBqmXaYswDrj+pZUUzf91LiByl0uPk+Na2IrHcyKAmDMgeB+pC1H1PXLLM9wwUuALYkkSMmbRkezYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7cXcZG/VxGn9KrOEVee8O+96PAdirLGqJUmqt+PcgiQ=;
 b=D/HPFv7KTWw0MPQaGcjFkODl34VzDEhCiJxfsn535rboVFoeB9nWoyuVNytG3TBiIFN3vU239IHJU3q64CiuRQNpNB1HcofZ4QM9+oH9HsGLcjcYvuB6IxZ4/u5HlrME/TEfs9p3g7wl6DsK21PcBQ7q6ad0Law55XTbwbCeKh66UZnAY7Ba2k7pNwu/cJGppmZf8kvJmuzGj+LPvSHoToprUL9N90j+oMfRzUb22ccMOWQkGsvSDCmZbITpQSODaboMr2vv59qLIxsqv18TrOcpG7hlWmNTpX0pW6o3EczxaMIqvHNL2vuaXb43JRjx0ZbiFfz8f7p2bHSoLicOEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7cXcZG/VxGn9KrOEVee8O+96PAdirLGqJUmqt+PcgiQ=;
 b=P2INOJgjLY8lmfjS7Hf5TQWygIjA/mX/cQxHZ1qEcS8KWuHI3qxQx+CF6sqgwM19r9XpiiT54mV6n+lOvWDehu1xp9s8VrAwmK7IkyvmqLG687MXiVZ+TO4tq3OQcNEu9u/SLjjcZtNhS1TJe9SarPovOxW7NubJfsOV634mpBw=
Received: from DS1P221CA0010.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:451::16) by
 PH7PR10MB6155.namprd10.prod.outlook.com (2603:10b6:510:1f4::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:10:30 +0000
Received: from CY4PEPF000392DC.namprd03.prod.outlook.com
 (2603:10b6:8:451:cafe::35) by DS1P221CA0010.outlook.office365.com
 (2603:10b6:8:451::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 07:10:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CY4PEPF000392DC.mail.protection.outlook.com (10.167.247.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 07:10:28 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:53 -0600
Received: from DFLE210.ent.ti.com (10.64.6.68) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 01:09:53 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 01:09:53 -0600
Received: from uda1263461.dhcp.ti.com (uda1263461.dhcp.ti.com [10.24.51.245])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3797Wm3069243;
	Thu, 3 Dec 2026 01:09:51 -0600
From: Ramesh Ramalingam <r-ramalingam@ti.com>
To: <johannes@sipsolutions.net>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <r-ramalingam@ti.com>
CC: <linux-wireless@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: [PATCH v6 15/17] wifi: cc33xx: Add ps.c, ps.h
Date: Thu, 3 Dec 2026 12:39:04 +0530
Message-ID: <20261203070906.1294171-16-r-ramalingam@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DC:EE_|PH7PR10MB6155:EE_
X-MS-Office365-Filtering-Correlation-Id: 603fdfe0-5f92-42ab-a5d0-08df510c8290
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|36860700016|82310400026|10067099003|261026121527099003|56012099006|261009223027099003|261021121427099003|261102123227099003|261022113327099003|22082099003|18002099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	k+uxQse/Xyzxnt80cEXnwXmLPcXjpAMF2O9AM8+2egiaqBX70XoeaOsMWsDS+qVQ6v8fIOEWb+QB7aF1A1Yx5WT/o6N9xGuvTgQhwlfbMUEI+MDSbOZ3mfOGK1CvIdw9igWrkJCmMuSmNsT+32iCKiTU8lseLWvrzK07KKjWu55RdyUg3sCNK0GbkjSVfCwQmeBx8BwZ0v21HHcl729ZMzs486AEnAKIxzF0lM/7aJyNfUkC3YZcrsHe9l4EoUv+sbR7cmczBAAtEFMfthsb69BM+l+L+wQ9OrurIF4aP4naHguDMAL3eLluociS5Nhsa5fW2Mf4+CGsHdPrWYjtib4vGKbqhC9PVhrHbkAZKqr45s1z55f93khRlxbR8I69kFPmHwK2JOiS4a7SboFqwJ5xmgRG8YceQL7Qq8d4SGRlH5drMpDCuDJxeyXsuQYdz+1+gU04DAppHHAC7XQ4d0twoL965WHxC+EbcIzHEakw3YK1TJLgmaEhcXpBB4EznCEJt71gigzcXqLYa1BHUrNfvo+H6FnnAkiqpwMvnztWBA4jPQrzX9SHzi9GVkWaNnFLigvjyhRX/EpodiWYBW6cF3OYdj1ryV2jnY2OfLEDKh1aNmFTZPZ4YC8Nts33g8vsxn7f36NrjAcqa0QhLw==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(36860700016)(82310400026)(10067099003)(261026121527099003)(56012099006)(261009223027099003)(261021121427099003)(261102123227099003)(261022113327099003)(22082099003)(18002099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	geKhI3vP2BKp+dcshcgIbc/ELukPBZGIcuOX7/yAfwJCP5bSb8/G0kiDDHNrXSdEAeYuNJ/xsmripfD/038ZxoeBbnT3pY+oeNVqNrQKApWKP8EWxB7DUEDMcvtmzGSKOYAlj5fmdzVGTxM0/2fS05bHAGkhlOu1vJF/zgEz4mn9e6aHjCroj2+qlFZ7rOTbHnN1wf69iQcRtlbrDRbTD50rlAsmRXMMNxd5caH/YcNjLKoqlegfBocrm55DW3WebZ3aFnVo9GafWuMLrDyNcj+HYQB2m5K9M7C4uXeFDWpC6TK78gvkMk3X7MlNKEjyjpMszECy7tCB1E/kRO8Pbp+hxryuPCMpjzx95dCTptZbalga160muPFxy4Zbl/n2+xo3WYpcmMaCDB5cb+Bh0mq2Oi/pLnTheHupZYyquTuDQFHJ75J7gtt8XSYAtRyB
X-Exchange-RoutingPolicyChecked:
	KTlp0YKa1NCqoXKXsXV36PwaHqLMq6rQ182CfqNqctwBu46DyHCft+PN/mMIfOt+S4zKRMfSWDYIO3m8eIiAYawcjLcaQfwYwGl6F7kxok95iPrG0A+25b8rEp6BRO8ojLQ9CSQBvdsGMhq+9iuwMu8dlkIbvr+oNr5gqj2WOJ/xrp4a1JSK66KfK2UedxozJZI+QS8psPMGJHpVRITQwTJ+A1fkc7nLUyCvzvb8LegvzdNMkBAuO2bBQNFpLnC/c+vQgt14/hkaN43GrCzgkcVXxOtQPf5usLHcql30UQqZWesBn8I9hr2L4bmluHz8eDkMc6K8pVDbnQPrl0iEgQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:10:28.0930
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 603fdfe0-5f92-42ab-a5d0-08df510c8290
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392DC.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6155
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX3Beo4NdWr7B9
 PKxctI4ET2sCW32N4VZ+Yhpk198SuXVz7vJJyfjBHJeDwLBDprkSAkZhonF8Whi2Cw/3N/k19la
 yQRxcuzsB6EIXGf3sSjiVoEnJVnb6xw=
X-Proofpoint-ORIG-GUID: H9chmja8hnabzuHx0AOEXhfCIPZN8BPl
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b1115e9 cx=c_pps
 a=yHj7y5KTVbbUXXBv8k4PkQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=zr_CMkyb7xnt4o71yr4A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfXwFkcNAQ5F8h/
 yvPIMPmZGHt4CpBRdK87CKWk5n0GmlMwHbsyHjW7BxZ4OhG41sAOMLQB2yZ/C9PwaRj3I/OkSOn
 quvnNwifs9o8cbqaDEQQfxa3kPdHPD/9n29p3nwiSCsGt5pSaqn3yolXKBO5ouzCIU2UzztuBYu
 z6GOh0SxvKdznXWQtOyP7fhIoGoXvjfO8/zTIktSyLxWK5h8UGRsvz9QvOfKcmwye1PkiqKAeFK
 NVeTWM6GG0DFIRIr6Rery1dSd16eKHayJou/VE511J2nhRMHGxyGt+D15Dxz0ufBLH1uOiDNDIf
 SXkBEQA6Dvr0zc0LBKwcT8R3su1kVuYfAT4k9nW84F8efJBJR1zZyou2GzUv+xFxRvbVHcfBYN5
 oiY5OmwvuvjMzmcVpHOLOvoUV/zmMXjeadPFBSKfYfbKPLyuq6biE2QJaZelUlM8qC8/evI+NMe
 Jg3TW1IBB3hm+02k/rw==
X-Proofpoint-GUID: H9chmja8hnabzuHx0AOEXhfCIPZN8BPl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 impostorscore=0 adultscore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030028

From: Michael Nemanov <michael.nemanov@ti.com>

80211 power-save modes are handled automatically by HW but
can be overridden here.

Signed-off-by: Michael Nemanov <michael.nemanov@ti.com>
Signed-off-by: Ramesh Ramalingam <r-ramalingam@ti.com>
---
 drivers/net/wireless/ti/cc33xx/ps.c | 39 +++++++++++++++++++++++++++++
 drivers/net/wireless/ti/cc33xx/ps.h | 14 +++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 drivers/net/wireless/ti/cc33xx/ps.c
 create mode 100644 drivers/net/wireless/ti/cc33xx/ps.h

diff --git a/drivers/net/wireless/ti/cc33xx/ps.c b/drivers/net/wireless/ti/cc33xx/ps.c
new file mode 100644
index 000000000000..f2ed1678edb9
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/ps.c
@@ -0,0 +1,39 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2022-2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+#include "ps.h"
+#include "debug.h"
+
+int cc33xx_ps_set_mode(struct cc33xx *cc, struct cc33xx_vif *wlvif,
+		       enum cc33xx_cmd_ps_mode_e mode)
+{
+	int ret;
+	u16 timeout = cc->conf.host_conf.conn.dynamic_ps_timeout;
+
+	switch (mode) {
+	case STATION_AUTO_PS_MODE:
+	case STATION_POWER_SAVE_MODE:
+		ret = cc33xx_cmd_ps_mode(cc, wlvif, mode, timeout);
+		if (ret < 0)
+			return ret;
+
+		set_bit(WLVIF_FLAG_IN_PS, &wlvif->flags);
+		break;
+
+	case STATION_ACTIVE_MODE:
+		ret = cc33xx_cmd_ps_mode(cc, wlvif, mode, 0);
+		if (ret < 0)
+			return ret;
+
+		clear_bit(WLVIF_FLAG_IN_PS, &wlvif->flags);
+		break;
+
+	default:
+		dev_warn(cc->dev, "trying to set ps to unsupported mode %d\n", mode);
+		ret = -EINVAL;
+	}
+
+	return ret;
+}
diff --git a/drivers/net/wireless/ti/cc33xx/ps.h b/drivers/net/wireless/ti/cc33xx/ps.h
new file mode 100644
index 000000000000..155c903fdac3
--- /dev/null
+++ b/drivers/net/wireless/ti/cc33xx/ps.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0-only
+ *
+ * Copyright (C) 2022-2026 Texas Instruments Incorporated - https://www.ti.com/
+ */
+
+#ifndef __PS_H__
+#define __PS_H__
+
+#include "acx.h"
+
+int cc33xx_ps_set_mode(struct cc33xx *cc, struct cc33xx_vif *wlvif,
+		       enum cc33xx_cmd_ps_mode_e mode);
+
+#endif /* __PS_H__ */
-- 
2.34.1

