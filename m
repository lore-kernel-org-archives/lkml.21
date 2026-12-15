Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797342790;
	b=A0v4X2x0vBbX1Kpr2s7qMAMUuYnLPf0gGv8aKtBkOFxRJWSHIPi6fUp00PNSKR199kBm
	 yd/xUIwtzK8OykfBu7viUN0+PnZRRuyPoAQojRjpRHxYY3M/vrwItH7eHcFRWR3XWwdPr
	 0ss4nryBoN2LWkBta9AQjTAZfMAx2cUcATOke7GHgWF/9tqks65xlU+Bw4QdntKmaRsZK
	 ZlHf2PSlvZ5Zdg6XbIHpWh0SMEca8boXpi2ouzWhFsR45/26pdhGS5mOVwBwKlmcD/CFm
	 E0bkY0gb5WWc8iYQl4PjaK/ZKqwIWhgNeP+Qixin+fNRudM4FZBjx6KBO2/EBTgQWyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342790;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tRX5Klf+CFxNsY+vhFRH6eS423J9o1q50j29UQYgwwU=;
	b=tp0G0VFYmZgXEgaG1l4KPMheo+9mqrcR3s5rr1MkiGfe9Ugay+Uz61UEJFxmchsSsFgO
	 slZdsmqS1NuBj4ZizjJcu0D2uG9YzlJGLmzvRtu6f693Z/8ftuRyskp44BI93PEHwIYaQ
	 +YyK+l+VxGXCOahdo44oS/NnnwlHlqbZ+a2xiY45IRsMGEsElUZLAD0xScHpezj5gr60R
	 HLJEtIZNptTDoCLb8wv3PZnePkmBPA0Ip00INtU+fzUSM5CVwVpI26VVeekm8qjZSp3ZK
	 o3B+t9xHkVKxVhQI7FUAKCl6YAGCi8wsrs1NpJ8Ty6UY1othYVIBiRmRTKoNaEmLfnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XizfArxa;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=gkv0zkA3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE13606A31F;
	Tue, 15 Dec 2026 13:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE13606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XizfArxa;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=gkv0zkA3
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0WLQ1543410;
	Tue, 15 Dec 2026 07:53:04 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=tRX5Klf+CFxNsY+vhFRH6eS423J9o1q50j29UQYgw
	wU=; b=XizfArxa9J3/gsyuSFsIqIbQJzXAfa8yXYoGGaTSudyMAIVxNgk1eK4oF
	JLIlQrnLfL6+YVH9PxzdAQj8ceJKIBG7YCVjCkYqNLpP+PP69hfskL6VVpr9xiJz
	dXHx8c7QPbQrgu1BAIvSp7mjtLH61ahAq16EFQvjIDc2od1dywZlBlx98AOQ9IZc
	iDSVcKl2unK1qi335QJQfEvcMgn3hKJ5dC6HMHX2Ezo2aUX5+71nLx68tzIvpm1f
	MQQFGlEBS3aMi8EYB9GU+Cdq26yqKlIdkjQbGTHOY0I+77Z7rD8cK8fB8jGMFkxB
	Lt/ZRd3C1gALRsHlRZxCdYqiPd06w==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012002.outbound.protection.outlook.com [40.93.195.2])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jk1ebsp46-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:53:04 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OxoveP03J2tAJRn+qZe9Y5d5ajZHZfNxr7jOqFEwIpHr5DNRXfts1SJLBij23HWdEb+X4XgU/qLeiFwBvgEF6I87mMpfVPCvzZRPLJCIPHjEh66uubZ1yDI3XN7BpfOUm1LrU6kNVMP61k9MRu54vnhidPHn2/YxY+KVkR40YIwhevvVl21XaDk3FW0bEi6gMqFnIbEH76O2fOduhOuLg/6JG3QP7h0Wl6VUWjWZybk1Fe/ZPzhhZy2oPYb53ki3QQhZVJIBwxaBMNt8Vt2jtzBKnghfV8jBNzHq49fQn7aBlOlEWjlR/B4ZclK5rFY1i5tRDmL3hTVE/FZ5Zc/SLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tRX5Klf+CFxNsY+vhFRH6eS423J9o1q50j29UQYgwwU=;
 b=WBPyl9ZLFTCq29sGg8klSc4IknCkSQlybbYsCZmQ2+UEjX3KkL7HYKq8uKbm9NzzQAOQXUCLFFhVaGqcSZnzsoQCEa1FTMemZwemOHGglIkat68e/lsjaaUoAhU0XnO9tQk1yDlNy7joGzd+Fwdfd0zzbuJ1izuVWJXMaKyKkaK9b+Xp91+f3ECaoxwSLYRmM2bgnq6Bd3EiUaBnymemyTTK0U/PcHg2xNrf7A9knt/KzeeXW0uikdjYmDZmCV2n8K5uiSoHr8z1r1+hxTQ+CVNcf/79uiasTAU8srg3ug3SOYQ87uJFOrNm9LyRR1w+zxVYws8MMB/EPHAGoWaQxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tRX5Klf+CFxNsY+vhFRH6eS423J9o1q50j29UQYgwwU=;
 b=gkv0zkA3/+JTlQhFv60vhs1kt+0/oQAGGc3pvRBC0It+u88jBNjTeTdQPj+ElmAMeJO5Xoz1LTcG2yfpSbLcF0HXhqyn3Y1+H1pXuZariUgIRj3zk7xuEwG174zk/Gf5zzgQBkJe2dV+HPsd7aPwbR1qqmgWB+5v34Ui8V7MeCU=
Received: from DS7P221CA0040.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:25e::11) by
 SA1PR10MB6661.namprd10.prod.outlook.com (2603:10b6:806:2b8::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 13:52:52 +0000
Received: from PH2PEPF00048918.namprd05.prod.outlook.com
 (2603:10b6:8:25e:cafe::48) by DS7P221CA0040.outlook.office365.com
 (2603:10b6:8:25e::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 13:52:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 PH2PEPF00048918.mail.protection.outlook.com (10.167.243.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 13:52:51 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 07:52:03 -0600
Received: from DFLE214.ent.ti.com (10.64.6.72) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 07:52:03 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 07:52:03 -0600
Received: from moteen-ubuntu-desk.dhcp.ti.com (moteen-ubuntu-desk.dhcp.ti.com [10.24.50.20])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFDplQo2482685;
	Tue, 15 Dec 2026 07:51:58 -0600
From: Moteen Shah <m-shah@ti.com>
To: <conor+dt@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <nm@ti.com>, <ssantosh@kernel.org>
CC: <u-kumar1@ti.com>, <gehariprasath@ti.com>, <m-shah@ti.com>,
        <vigneshr@ti.com>, <afd@ti.com>, <a-limaye@ti.com>,
        <y-abhilashchandra@ti.com>, <johan@kernel.org>, <kees@kernel.org>,
        <jm@ti.com>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH v5 2/4] soc: ti: k3-socinfo: Use device managed allocations and unregistration
Date: Tue, 15 Dec 2026 19:21:45 +0530
Message-ID: <20261215135147.1094419-3-m-shah@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215135147.1094419-1-m-shah@ti.com>
References: <20261215135147.1094419-1-m-shah@ti.com>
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
X-MS-TrafficTypeDiagnostic: PH2PEPF00048918:EE_|SA1PR10MB6661:EE_
X-MS-Office365-Filtering-Correlation-Id: 1edef2f4-2fb5-40f9-de32-08df5ab2b63d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|18002099003|22082099003|261021121427099003|10067099003|261102123227099003|261021123027099003|261009221227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	is2USwtkk1YY0B3d8gP55ew0baN27LkumXsNIevMCgNmuWOsM9qiixX1a/2Fjfj4JpfQ5NhV7/b7gpr8vVQ8IE1UgVs1oFwYFWb+OS7xXWN8Z/uoyFXMZ/CkYMGg4/b6QE+QzSky1F0sV++nJFvcASedmp7bh0y8RnqPjAZCKwUgwey00fxnnzRlHfdvptl6NfyC/fYHqGV3t6jhi////7q6v+oXszGVktKPGJfGEcl/V9561a7uxW7Irnbw+H6uu/FmFS4vNp+aY1lCBcSJXhOPy1Kwjly5ky1OMWB9RkemWeVvFTbS3XcQjPgPsq8SV/MfYywqckstLdaVJRf0z/BzOmoyxpijTkyUY7SAbj9jsioSWLsOz7ph79LitCghJhDrTw28bA+FFtSKcwjv8bQHr5xoiNX0JIBM6QuUNUTpmFIlHHdzS72sjtDHl7y9v/fktbUp8Mu7sstIqyVshUgfPWW88Y7isOxk0fn2Rm0yzcfLGTaqSD75XEWQvORAgtrClcpE7TEiJcsclkyrxmkNoZ4PYlXFbGOZrH5Y6saqkOpYZ5S1HKOAAJAAhcwAHbKsVEKxtCKnnm+0VNlg/oCVlyDiidJ6bwIut82vwjvDt8FAgUgJBwn4sKHZgCq5yab1aSEMVsOju615tkYCi0bOMZ9gIULdF1skNNIVwrpFa1WScYjVfr0LumVon4bP18DAi0ZnfsqgUTO+JBJNaw==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(261021121427099003)(10067099003)(261102123227099003)(261021123027099003)(261009221227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KFzDsKHApxUcE/IIJt88hJ/oDRdl9YMGebnl+qYuzg6CPIcD/IjkGviF5iwyin+liWxNdMr+VwDWLzWuxSmnX6YlRhzdfbZdICn1QdyWZJsG42ICyvdl0Mcz73p9Q7kka1YY4KJna6ZM1nZ5EOu5OzQCD11DWWTDtYmwyxNCu2R8cgU0a5gk4HGRy+iDj8q4yOqzO6mfDJM9RilO0dwg4zdtLA/4dZEnsW7SgV3F1oSfDDsqU1KdXT9U12mr5xmSBts3IG6xzqeXR92kdhBcUQGzk0PNvcoF3vylE0WAJnd5Or8Iz38HtGvuBa4JuS7MevSZhGoG7f5YcwrZI1ZT3spX25Rj1M16BPO54pHFAOqTEXnauWE1wUHvg3Q+mt0sNzzLexp3cwgQf83yhdZLgmwDKYtbadv8q4IRsW6asqbzbMoCforkkjsRHW/JLPQ5
X-Exchange-RoutingPolicyChecked:
	n2G8Abqph+KUMpi+I4LVh+PtUi3PgpsNf1EmOJf+o0QbETZRCQJX5Mw2YeW8rCokYPms/9Vcg+LoaPmJnsyRSc+WgwL84jvR+/c1PWR7EIRp+Tomu8jmxvwfXAAdO6TkZeqUu7PF29ksixF+DUx2TJAfxI58Btd2aNc72k7/Dv7ho0CpbNOkQ6nZsW+eiL3wW7O+qGqgo2YAya3lFnnim+6dtRFy20+vEawTmJRK4MEovI/Z4AJw/3K4nRqmfwpkw71zO+Ivr0aelbm+DbdMHTIG+v0oiIKDZpahmGbcign+K2HAhSF+PVtAWi+WX5UaWe4tyAs9h7hDXBua7PzP9A==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:52:51.7014
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1edef2f4-2fb5-40f9-de32-08df5ab2b63d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH2PEPF00048918.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6661
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXxIEP1jUEUzMy
 /XAOJYDpegUkRN2KtVPqh1UygnaAli831sMmUrCSNOup3VpG8r3BUIFbabFdFkvHbB5ekGlx09f
 84CXAV4on9LWHJ8whL8liTeuIbOr+Ig=
X-Authority-Analysis: v=2.4 cv=DfqCOftW c=1 sm=1 tr=0 ts=6b214640 cx=c_pps
 a=LBR8CsJoUNkXwF8+XrmcNA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=oI1EYUqv383xVCJDVaIA:9
X-Proofpoint-ORIG-GUID: 64p271kqvQrNy75CHL8KiAZWAzHeXiTn
X-Proofpoint-GUID: 64p271kqvQrNy75CHL8KiAZWAzHeXiTn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXw8kr4ic3DJBE
 qurGQUV3NVz8RSqw8ejls9EMncv2/Gdl2URevjAyWmft4OEPjcFYLq6iml5MMSoSkrqqn7wRGMB
 3ObxMQ0eXNs4PCn0zOeWLTohnE1G49/7hFZQzO8Bu0kJ7cg8A8Xqtnk967Pa5bRHCckNhDmZhzP
 KHzhNwwSHiLfGyrV8pPwR1lPHIIQMyy/CRR1LTX1KtkiHhyNW1TSWDjghhyD78WbcFw/3BN9pwF
 mIIhX/BO+23G4BshTWlLlGciwcxUJ68+k8OXgGUUi1aHiKTvrEUMCT9smXKXbrzUshBFuNTUuZf
 5CRQoRLybB05azC9vkQCgb6x92+HRXIc6mPiLtNeF8kVE38vBMXAOvBZ+g6F7BPn+a9fFSvx+p9
 tckMUAifkI77KO0dE0XH6rURZJWb/ZPjZx90khO65gTESa6Wxcpa6NWcpazWCgSq8NXVfMM2Ma/
 SdSfOmqifdaWebm+KXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 phishscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

Allocate the SoC attributes and revision string with devm and unregister
the SoC device through a devm action. This drops the manual error unwinding
in k3_chipinfo_probe().

Signed-off-by: Moteen Shah <m-shah@ti.com>
---
Changes since v4:
- Use devm_kzalloc_obj() for the SoC attributes, matching the kzalloc_obj()
  it replaces.

Changes since v3:
- No changes.

 drivers/soc/ti/k3-socinfo.c | 43 +++++++++++++++++++------------------
 1 file changed, 22 insertions(+), 21 deletions(-)

diff --git a/drivers/soc/ti/k3-socinfo.c b/drivers/soc/ti/k3-socinfo.c
index 48dbef3acceb4..55580dd7e44e2 100644
--- a/drivers/soc/ti/k3-socinfo.c
+++ b/drivers/soc/ti/k3-socinfo.c
@@ -115,14 +115,14 @@ k3_chipinfo_variant_to_sr(struct device *dev, unsigned int partno,
 	case JTAG_ID_PARTNO_J721E:
 		if (variant >= ARRAY_SIZE(j721e_rev_string_map))
 			goto err_unknown_variant;
-		soc_dev_attr->revision = kasprintf(GFP_KERNEL, "SR%s",
-						   j721e_rev_string_map[variant]);
+		soc_dev_attr->revision = devm_kasprintf(dev, GFP_KERNEL, "SR%s",
+							j721e_rev_string_map[variant]);
 		break;
 	case JTAG_ID_PARTNO_AM62LX:
 		if (variant >= ARRAY_SIZE(am62lx_rev_string_map))
 			goto err_unknown_variant;
-		soc_dev_attr->revision = kasprintf(GFP_KERNEL, "SR%s",
-						   am62lx_rev_string_map[variant]);
+		soc_dev_attr->revision = devm_kasprintf(dev, GFP_KERNEL, "SR%s",
+							am62lx_rev_string_map[variant]);
 		break;
 	case JTAG_ID_PARTNO_AM62PX:
 		/* Check GP_SW1 for silicon revision */
@@ -134,13 +134,13 @@ k3_chipinfo_variant_to_sr(struct device *dev, unsigned int partno,
 				 gpsw_variant);
 			gpsw_variant = 0;
 		}
-		soc_dev_attr->revision = kasprintf(GFP_KERNEL, "SR%s",
-						   am62p_gpsw_rev_string_map[gpsw_variant]);
+		soc_dev_attr->revision = devm_kasprintf(dev, GFP_KERNEL, "SR%s",
+							am62p_gpsw_rev_string_map[gpsw_variant]);
 		break;
 	default:
 		variant++;
-		soc_dev_attr->revision = kasprintf(GFP_KERNEL, "SR%x.0",
-						   variant);
+		soc_dev_attr->revision = devm_kasprintf(dev, GFP_KERNEL, "SR%x.0",
+							variant);
 	}
 
 	if (!soc_dev_attr->revision)
@@ -158,6 +158,11 @@ static const struct regmap_config k3_chipinfo_regmap_cfg = {
 	.reg_stride = 4,
 };
 
+static void k3_chipinfo_unregister(void *data)
+{
+	soc_device_unregister(data);
+}
+
 static int k3_chipinfo_probe(struct platform_device *pdev)
 {
 	struct device_node *node = pdev->dev.of_node;
@@ -198,20 +203,20 @@ static int k3_chipinfo_probe(struct platform_device *pdev)
 	partno_id = (jtag_id & CTRLMMR_WKUP_JTAGID_PARTNO_MASK) >>
 		 CTRLMMR_WKUP_JTAGID_PARTNO_SHIFT;
 
-	soc_dev_attr = kzalloc_obj(*soc_dev_attr);
+	soc_dev_attr = devm_kzalloc_obj(dev, *soc_dev_attr);
 	if (!soc_dev_attr)
 		return -ENOMEM;
 
 	ret = k3_chipinfo_partno_to_names(partno_id, soc_dev_attr);
 	if (ret) {
 		dev_err(dev, "Unknown SoC JTAGID[0x%08X]: %d\n", jtag_id, ret);
-		goto err;
+		return ret;
 	}
 
 	ret = k3_chipinfo_variant_to_sr(dev, partno_id, variant, soc_dev_attr);
 	if (ret) {
 		dev_err(dev, "Unknown SoC SR[0x%08X]: %d\n", jtag_id, ret);
-		goto err;
+		return ret;
 	}
 
 	node = of_find_node_by_path("/");
@@ -219,22 +224,18 @@ static int k3_chipinfo_probe(struct platform_device *pdev)
 	of_node_put(node);
 
 	soc_dev = soc_device_register(soc_dev_attr);
-	if (IS_ERR(soc_dev)) {
-		ret = PTR_ERR(soc_dev);
-		goto err_free_rev;
-	}
+	if (IS_ERR(soc_dev))
+		return PTR_ERR(soc_dev);
+
+	ret = devm_add_action_or_reset(dev, k3_chipinfo_unregister, soc_dev);
+	if (ret)
+		return ret;
 
 	dev_info(dev, "Family:%s rev:%s JTAGID[0x%08x] Detected\n",
 		 soc_dev_attr->family,
 		 soc_dev_attr->revision, jtag_id);
 
 	return 0;
-
-err_free_rev:
-	kfree(soc_dev_attr->revision);
-err:
-	kfree(soc_dev_attr);
-	return ret;
 }
 
 static const struct of_device_id k3_chipinfo_of_match[] = {
-- 
2.34.1

