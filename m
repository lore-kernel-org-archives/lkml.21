Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437200;
	b=fC03Duqfbm16w3nbvDBhUv03Ugy2IieoLxs8RVSPyjTtub9HggnpSoNwLAMkkrY1u0gi
	 JaaNrzkHjC6rFI4P/uGLJAxi3lyw8z+xtLc3z/p8S4NXOltuKaOICODiaxuVfJt3P9Qb8
	 73BE3enTf2Quj0/y7nlYqmi/WKUnOlPd+c1dJKG4+5xESfRIVWAbY9XbAGUAHdHwxIVvM
	 qSuCHmLAm7nFyXXDunhc1GgjvNJYwWCVoQlb2/iSEeNhAN/3JfQSBO3KYOefjL4ziXeWT
	 nTgoTIhnypF3IPuzvljFSAirBSCwwUh/l3KGBbYJTIpKQCzqLvGR+B4WfWYwhk15pJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gpz2dvkOeMtH0Xp5OUMHFVBhLF7dha8iXj5IVZOBN0Q=;
	b=IVVrJNf5zxXSba52JITfWD92CDnyhj9sGC8BeRfxjZ7o4tKAHpws59AspO40yIyZ0oRR
	 Hg0AqM4DNxGqr4H/4ZImtWT/W/kMfEyNG0jO6dxti5u3qVuxMnHV5PUI9KYzfWw5DEC/Z
	 ZO2NyJ8yzfkr7pFLNZAD4XtQE1bXkleb5H+4EWFzo78aUZvuswbQROYyydbPcPQc9dcqR
	 1lwamzNBJoMQPqkN+EeRYHMlq9HVXwJ+wU+0mec4QLWXcGQpQvUsC0QI9qcUQ/3lfh5wI
	 e4Twiy0kNXfH5+H0bDd13muIGtoyz1QpA/jC0G9Twtz9DxeLil1d9muqDlxypWWKKFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=J5aIjefN;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DXc1M9HU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51536606A682;
	Wed, 16 Dec 2026 16:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51536606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=J5aIjefN;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DXc1M9HU
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BGFoZqM2723669;
	Wed, 16 Dec 2026 10:05:21 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=gpz2dvkOeMtH0Xp5OUMHFVBhLF7dha8iXj5IVZOBN
	0Q=; b=J5aIjefNjn9huDnDrhVw8DYbOThpbBldj5uN9ZfhJBQsTiihPK2X3ewCr
	5tEP1LomwtD/Y5wpx55SKzjzXjgXZ49faJH0FPqz8xVszcvUS6iQFmzwr6zrWXsf
	OoeNVeFIPtGyW7Uv6Y162dJuPSi1G+TAz//Tfa5kXFr9QsIcYoUpMxVOpORjTr6N
	PP1DkJmcKhuhwaIbuKwpLHX4u/iChRf0rpbBsqzMWI4F9ab1Xkk2i/FC+8TEOlHb
	5I0+pyasG5kef4Ms/kkpBSS2x0t0pUnXuT2veYHAtKsy5U4b87a0y7f9Ujxg4Yok
	Me1jnHDigRK4kqE0knFfnBl2mCG9A==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011034.outbound.protection.outlook.com [52.101.52.34])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jkgq3cmdy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:05:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bATTDSxlFrresb8nDi/QJslgrMHLXB2FFEAIPFSuYT26lCN9iHhdLlpdG9aT6VSJ0VtiYv+9gV+Yqb3pXJ0MORn2+E3VAnNDhd8Tkma2zl51QzlVXvRKPo5796YNtevYPArT+I+GxXh/HS54Saz4TMXWLVLTKfJMiIRIzPWMb2vLLKe5TLpIiuhdTrXMvVdgHujyraVHPIUt3BTH9KV6ayI0xPC7ScZc1N0GKOF4D+4cLQcgu7CIzWhqKqbkT2ndW7pqlZdcPenmKGw+1N7hruXOF8nOq3H2YNLcI170IV9YVfE5/DR5kLpLfUc5b7ofHf0SGSJ85jrOWCxJyYejPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gpz2dvkOeMtH0Xp5OUMHFVBhLF7dha8iXj5IVZOBN0Q=;
 b=QkACWmalj+rbCmxbMk1+Vuvk0yyEmP9WpdEc6JV5OPByyf+SLkugMSp24ffXypli2//mzP6sBXiT2bqMMHvcu5eFZL1JF3wqrDiQa5QWVZkpL0b3YUS8iPqFqTurpRPLNO+UHc/lnYJENEtftl4jSd1Dbh4MDCVMSf+DoFJKAt5FQIt91zzsQx1z3H/dDDXvoO9r58tuuGkITRlDkd2PpLHlWiNjUiNqLT2lFnrm52ZcFY57pdTaR/0D1PNA4nmJt/dX7NX7ZclfSBiJJjSiXCe3DezDIfZjZ8kPSeZECkReE+J0c6qK/EvjSZwbo00Gv9ZXJgmmks8h0nmrM4rhJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=nvidia.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gpz2dvkOeMtH0Xp5OUMHFVBhLF7dha8iXj5IVZOBN0Q=;
 b=DXc1M9HUfQuUhEoLHVGoBhVTTmzkcwCIN5Lsoxxs5ozA9VbIosXgYhwp8aW7i517qD2U59thlgLAn5VvkHG883FV9MBhbBwlQcirayVq1X90YCDLqyP4SlVH18TH97Ww8ltIU5O2OAJa1dUCrZXtOGXe45SuLDfmKRTt7KZOYBI=
Received: from CYXP220CA0010.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:ee::13)
 by CH3PR10MB7742.namprd10.prod.outlook.com (2603:10b6:610:1ae::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 16 Dec
 2026 16:05:08 +0000
Received: from MWH0EPF000D8952.namprd05.prod.outlook.com
 (2603:10b6:930:ee:cafe::90) by CYXP220CA0010.outlook.office365.com
 (2603:10b6:930:ee::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 16:05:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 MWH0EPF000D8952.mail.protection.outlook.com (10.167.249.218) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 16:05:02 +0000
Received: from DFLE210.ent.ti.com (10.64.6.68) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 10:03:56 -0600
Received: from DFLE209.ent.ti.com (10.64.6.67) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 10:03:55 -0600
Received: from fllvem-mr08.itg.ti.com (10.64.41.88) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 10:03:55 -0600
Received: from fllv0122.itg.ti.com (fllv0122.itg.ti.com [10.247.120.72])
	by fllvem-mr08.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BGG3t4v1610545;
	Wed, 16 Dec 2026 10:03:55 -0600
Received: from localhost (meghana.dhcp.ti.com [172.24.231.93] (may be forged))
	by fllv0122.itg.ti.com (8.14.7/8.14.7) with ESMTP id 6BGG3sbw010528;
	Wed, 16 Dec 2026 10:03:55 -0600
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
Subject: [PATCH net-next v11 2/3] net: ti: icssg-prueth: Add Frame Preemption MAC Merge support
Date: Wed, 16 Dec 2026 21:33:41 +0530
Message-ID: <20261216160344.166468-3-m-malladi@ti.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8952:EE_|CH3PR10MB7742:EE_
X-MS-Office365-Filtering-Correlation-Id: c9674b47-549d-45f4-9466-08df5b8e5801
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|36860700016|23010399003|82310400026|1800799024|261021135927099003|6133799003|261021130227099003|261021121427099003|261021123027099003|261009223027099003|261022113327099003|261022115727099003|261022105027099003|261022075727099003|3023799007|13003099007|261021133027099003|921020|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|261026130827099003|261102130727099003|261026135527099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2O3p+Ysm54i20oN0AiSOEEE2u2N5xScvkjGfoZ6fTcgMuCemFlfymqSjiYTlBjQ/WqR8FyPQLRiNuSLR7coJulYJOzGdsfM6FZZV73rwFwHqBdbYdZ8E6YcNi5msMfAqdQQlkD9tKIpRJIzQtGeEdpo2pQFMdThzdqDFCOS2BiYVO0CIEXNv1/GUo54l60PaJMnfyXClhd51x128hHdDr6K705IT/MpdhgHpua2sUY04ncmxptIZRAKzdy2xvPBWGxhsd2hi6D+vygstE4NVKC2wIhTiNtB05QwYEVGHCCqcYod0sJw8Sjw/gYXULZneFEwT7yiB/+OR1nkgrRMjMDk8pcZ1zRpOTqpFkbO3shngYmYt4pX68LD65cpyc3gimg3t8jkNT8xhoVqZVLiOPc0+j+vCmWFCXKgUK9USVmanMse7r4RiYR6ONbiFnZMm5r/El+OO1MQj6OuUXGA1E3xAlG3NBsV1Lu8ObWSOaX+sr3yb05k6+bbfMjhSHOp9DMqLhdftkrWs6T596lyKU8DS77XxPwfd5mwNrRT/dNlIJuBb9lCAcK9Au8ByOG8+ae5AgDEt80Tm2u+wmchJyKlNcNHhP+WGtTxUHDuN/VT6p9HyKsCN74tL+k/T1cjWTfsrpYynCdPN288EZESmyCohOvlKVu/JJSQsZE7j3RwHB1VP31KD7ZhzDQhy1sHJ
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(7416014)(36860700016)(23010399003)(82310400026)(1800799024)(261021135927099003)(6133799003)(261021130227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022113327099003)(261022115727099003)(261022105027099003)(261022075727099003)(3023799007)(13003099007)(261021133027099003)(921020)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(261026130827099003)(261102130727099003)(261026135527099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4AyX4d7Q4OJ1vWBjylZPXWVN8oJ4v0uNNuoCp7gsdNms/tJ2X7NBcYQ/P1YOE0L3/ZF2Icrxsk1oDKVyOke3QyjYRA3ay+KRP/IG59jTDW/LOOq0GZIItFnUCtLAOcHqXIIqTueTF6/Z5/XVsPS5XxVSYl+AQkMa6VpzuVqYlsO8po+mJqeny9A/epj5BZ3v2d6JHBE5bZBS7AM7cvYLuwc982PRGPbjVFb7rKSQWFjgmkivAzG2vaHsVvAQzNv38qYlWv4d8lak5i5OWU7p8n1PfKRMHT4hPw40C8ZDJGHTniDr636ftm9N7ucSuSmxIgCTEjPOCXfwvt18KKUE3WHG/s6p9B4Gg2aYflVRUlLUFDUo6ZGfpGmfwpejqV3kLrk7Gw0RJhOePa59H/ZM0avdJ0xQAZO2o3ke5G8mDd+TyEx24YEkDealWvewltkg
X-Exchange-RoutingPolicyChecked:
	DSKRLmtiLb66OweArFJH99enfjRZ74TKvOXcwqL7iF/yA4XFb6b+6I6I63ZsCux93WXjoSl+BV4ZTsb7+UvhZ4mqNZjR4jtFFV665WtFNADEjOnKa3ngCYXPqMViqDYHB3tSuj03X2+HnJXU3EljpvzLcV9ElWpY5QW9Si4bWrjXLtWId+ST2hup2V7dxWV/hs3NwjVnS1AcZ+/uU5m8Z3kO4r87P3hSF8pS1CsgDwVlqCj5jpd72AQA2reB6z+XZc0etpG59N+dboVfjLwZsBB4AH8h1zmx4hrgqbp+vuI1gJCT6+5Fj7h1mibt6xWNDOCQAmRelB/N9bsWmHetAQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:05:02.8498
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c9674b47-549d-45f4-9466-08df5b8e5801
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D8952.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7742
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX09zCOLpmgRi7
 iC8rNdEdG/ymA5m2RoX9Pn4n1yDSEnRNcapd3IFGrtBpmtVuNlSGfYUXoB4F3Zz6LKYKTUaJeiD
 Rn05fB3V8qFGO0ASLmgNPvS488apVyvyPSpwjGfcWYfO2QfUFq7EXfKjr1raOVwn8h9nLhzRrgX
 SknB55P/aAJmMZw1R+VOSd50zTyIpyP8z/URi4HX/cisKf1DNmOj+924s/u90ahho7ncd3sC3IK
 2ittO/Uf3s5cjkRCM7m6M5fUE/scxaq4vmSC7lC11/ZXfaKVX4LwykodRRLLR2KFCuHekmLCy8V
 x3oA8xfm7gfS2D/gGFjJE5U/JbhP68YxrahMUpd6iwVrJuPQXxIxU7glj6+9IlbFCydxqHw/E2L
 4sG95z/KINaWO2pV4BJELmKn2JWIlId4eWJR+GqnudbkYyuib1+1mF6q4aVMRQk7SRj8oby2kRY
 a0HyFIcfG+6GtLsKCEw==
X-Proofpoint-ORIG-GUID: pe9kfzT5XUy9ziBci_7G7f-Pf-apxZxF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfXy6dt+0JY9CH8
 WB/S1F20y7T7FFbdmzB4tVLOhBz/e9rqF3Usi8xTBoEXg+panlaQSpqS0p9r/lI1PAXOXnE9tMx
 NZqxDQaBZRIXj9KtjVz6mSbtoXykE5Q=
X-Authority-Analysis: v=2.4 cv=eLaGH3p1 c=1 sm=1 tr=0 ts=6b22b6c1 cx=c_pps
 a=8o+REoaIO3XrXU6fRoneHA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=g3IfU6Z8yLfqMGPOb9sA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: pe9kfzT5XUy9ziBci_7G7f-Pf-apxZxF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 clxscore=1011
 impostorscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160064

Introduce QoS infrastructure for Frame Preemption (FPE) support in
the ICSSG Ethernet driver.

prueth_qos_iet tracks FPE enable/active state and verify state
machine status via firmware-reported enum icssg_ietfpe_verify_states.
icssg_config_ietfpe() configures IET FPE in firmware, triggers
verify state machine based on ethtool MAC Merge parameters.
Polls firmware verify status up to 3 times with verify_time_ms
intervals and driver handles timeout by logging error and returning.
In case of any failure during configuration for enable/disable,
IET FPE falls back to disabled state. FAILED verify status is
preserved through the fallback so get_mm() can report it accurately.

For MQPRIO qdisc support all queues are express by default later
gets override by user-provided preemptible_tcs bitmask via tc
qdisc mask. Preempt mask configuration: Maps traffic classes to
queue express/preemptible state and applied only when FPE is
active (Tx enabled).

Verify state machine re-triggers on link up/down events based on
fpe_enabled and fpe_active flags, and for memory protection,
fpe_lock serializes all FPE state mutations, preventing races
between ethtool config, qdisc setup, and link events. Callers that
do not already hold phydev->lock take it before fpe_lock to maintain
the phydev->lock -> fpe_lock ordering established by emac_adjust_link().

Default values for verify_time_ms and tx_min_frag_size are set
during init to ensure get_mm() returns valid state before the
MAC Merge ethtool uAPI (.get_mm()/.set_mm()) is wired up in the
following patch.

Move enum icssg_ietfpe_verify_states from icssg_config.h to icssg_qos.h
where it belongs alongside the QoS state tracking structures.

Co-developed-by: MD Danish Anwar <danishanwar@ti.com>
Signed-off-by: MD Danish Anwar <danishanwar@ti.com>
Signed-off-by: Meghana Malladi <m-malladi@ti.com>
---

Changelog from v10 (v11-v10):
- Remove pyddev->lock from emac_tc_setup_mqprio(); prerequisite
  phylink patch (patch 1) makes it unnecessary.
- Fix prueth_emac_restart(): clear fpe_active under fpe_lock before                                                                                                                  
  prueth_emac_common_start() so the post-boot re-apply goes through                                                                                                                  
  icssg_config_ietfpe() on the freshly loaded firmware.                                                                                                                              
- Fix icssg_iet_change_preemptible_tcs(): return early when                                                                                                                          
  !fpe_enabled && !preemptible_tcs && !fpe_active to avoid a spurious                                                                                                                
  PREMPT_TX_DISABLE R30 command on every link-up for non-FPE users.                                                                                                                  
- Fix icssg_config_ietfpe(): clear PRE_EMPTION_ACTIVE_TX before the                                                                                                                  
  non-verify enable arm to prevent a stale register value from being                                                                                                                 
  accepted as firmware confirmation.                                                                                                                                                 
- Fix verify_status reporting: timeout now sets FAILED instead of                                                                                                                    
  DISABLED; link-down with mac_verify_configure=true now sets INITIAL                                                                                                                
  instead of DISABLED; verify_status set to VERIFYING immediately when                                                                                                               
  arming begins.                                                                                                                                                                     
- Add icssg_qos_init()/icssg_qos_exit() calls to icssg_prueth_sr1.c                                                                                                                  
  to initialize fpe_lock for SR1.                                                                                                                                                    
- Update prueth_emac_restart() comment to reflect phylink behaviour.

 drivers/net/ethernet/ti/Makefile              |   3 +-
 drivers/net/ethernet/ti/icssg/icssg_config.c  |   2 +
 drivers/net/ethernet/ti/icssg/icssg_config.h  |   9 -
 drivers/net/ethernet/ti/icssg/icssg_prueth.c  |  37 ++
 drivers/net/ethernet/ti/icssg/icssg_prueth.h  |   2 +
 .../net/ethernet/ti/icssg/icssg_prueth_sr1.c  |   4 +
 drivers/net/ethernet/ti/icssg/icssg_qos.c     | 360 ++++++++++++++++++
 drivers/net/ethernet/ti/icssg/icssg_qos.h     |  70 ++++
 .../net/ethernet/ti/icssg/icssg_switch_map.h  |   4 +-
 9 files changed, 479 insertions(+), 12 deletions(-)
 create mode 100644 drivers/net/ethernet/ti/icssg/icssg_qos.c
 create mode 100644 drivers/net/ethernet/ti/icssg/icssg_qos.h

diff --git a/drivers/net/ethernet/ti/Makefile b/drivers/net/ethernet/ti/Makefile
index f4276c9a77620..d19bcd25c9d07 100644
--- a/drivers/net/ethernet/ti/Makefile
+++ b/drivers/net/ethernet/ti/Makefile
@@ -46,6 +46,7 @@ icssg-y := icssg/icssg_common.o \
 	   icssg/icssg_config.o \
 	   icssg/icssg_mii_cfg.o \
 	   icssg/icssg_stats.o \
-	   icssg/icssg_ethtool.o
+	   icssg/icssg_ethtool.o \
+	   icssg/icssg_qos.o
 
 obj-$(CONFIG_TI_ICSS_IEP) += icssg/icss_iep.o
diff --git a/drivers/net/ethernet/ti/icssg/icssg_config.c b/drivers/net/ethernet/ti/icssg/icssg_config.c
index 3f8237c17d099..6202355b5a3d6 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_config.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_config.c
@@ -11,6 +11,7 @@
 #include "icssg_prueth.h"
 #include "icssg_switch_map.h"
 #include "icssg_mii_rt.h"
+#include "icssg_qos.h"
 
 /* TX IPG Values to be set for 100M link speed. These values are
  * in ocp_clk cycles. So need change if ocp_clk is changed for a specific
@@ -513,6 +514,7 @@ int icssg_config(struct prueth *prueth, struct prueth_emac *emac, int slice)
 	int ret;
 
 	memset_io(config, 0, TAS_GATE_MASK_LIST0);
+	writeb(ICSSG_EXPRESS_Q_MASK_ALL, config + EXPRESS_PRE_EMPTIVE_Q_MASK);
 	icssg_miig_queues_init(prueth, slice);
 
 	emac->speed = SPEED_1000;
diff --git a/drivers/net/ethernet/ti/icssg/icssg_config.h b/drivers/net/ethernet/ti/icssg/icssg_config.h
index 60d69744ffae2..1ac202f855ed4 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_config.h
+++ b/drivers/net/ethernet/ti/icssg/icssg_config.h
@@ -323,13 +323,4 @@ struct prueth_fdb_slot {
 	u8 fid;
 	u8 fid_c2;
 } __packed;
-
-enum icssg_ietfpe_verify_states {
-	ICSSG_IETFPE_STATE_UNKNOWN = 0,
-	ICSSG_IETFPE_STATE_INITIAL,
-	ICSSG_IETFPE_STATE_VERIFYING,
-	ICSSG_IETFPE_STATE_SUCCEEDED,
-	ICSSG_IETFPE_STATE_FAILED,
-	ICSSG_IETFPE_STATE_DISABLED
-};
 #endif /* __NET_TI_ICSSG_CONFIG_H */
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.c b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
index 3786eb8c9e417..c4c44d45c924f 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
@@ -362,6 +362,7 @@ static void emac_mac_link_down(struct phylink_config *config, unsigned int mode,
 	emac->duplex = DUPLEX_FULL;
 
 	icssg_set_port_state(emac, ICSSG_EMAC_PORT_DISABLE);
+	icssg_qos_link_state_update(emac->ndev);
 
 	netif_tx_stop_all_queues(emac->ndev);
 	prueth_cleanup_tx_ts(emac);
@@ -391,6 +392,7 @@ static void emac_mac_link_up(struct phylink_config *config,
 	spin_unlock_irqrestore(&emac->lock, flags);
 	icssg_config_set_speed(emac);
 	icssg_set_port_state(emac, ICSSG_EMAC_PORT_FORWARD);
+	icssg_qos_link_state_update(emac->ndev);
 
 	netif_tx_wake_all_queues(emac->ndev);
 }
@@ -1668,6 +1670,7 @@ static const struct net_device_ops emac_netdev_ops = {
 	.ndo_hwtstamp_get = icssg_ndo_get_ts_config,
 	.ndo_hwtstamp_set = icssg_ndo_set_ts_config,
 	.ndo_xsk_wakeup = prueth_xsk_wakeup,
+	.ndo_setup_tc = icssg_qos_ndo_setup_tc,
 };
 
 static int prueth_netdev_init(struct prueth *prueth,
@@ -1702,6 +1705,8 @@ static int prueth_netdev_init(struct prueth *prueth,
 
 	INIT_DELAYED_WORK(&emac->stats_work, icssg_stats_work_handler);
 
+	icssg_qos_init(ndev);
+
 	ret = pruss_request_mem_region(prueth->pruss,
 				       port == PRUETH_PORT_MII0 ?
 				       PRUSS_MEM_DRAM0 : PRUSS_MEM_DRAM1,
@@ -1809,6 +1814,7 @@ static int prueth_netdev_init(struct prueth *prueth,
 free:
 	pruss_release_mem_region(prueth->pruss, &emac->dram);
 free_ndev:
+	icssg_qos_exit(ndev);
 	emac->ndev = NULL;
 	prueth->emac[mac] = NULL;
 	free_netdev(ndev);
@@ -1883,6 +1889,33 @@ static int prueth_emac_restart(struct prueth *prueth)
 	ret = icssg_set_port_state(emac0, ICSSG_EMAC_PORT_FORWARD);
 	ret |= icssg_set_port_state(emac1, ICSSG_EMAC_PORT_FORWARD);
 
+	/* Clear fpe_active before restarting firmware. prueth_emac_common_start()
+	 * calls mac_link_up() while the link is physically up, so it takes the
+	 * link-up path and hits the fpe_active shortcut in
+	 * icssg_iet_change_preemptible_tcs() without sending any R30 command.
+	 * Clearing fpe_active here forces the post-boot re-apply below to go
+	 * through icssg_config_ietfpe() on the freshly loaded firmware.
+	 */
+	if (emac0) {
+		mutex_lock(&emac0->qos.iet.fpe_lock);
+		emac0->qos.iet.fpe_active = false;
+		mutex_unlock(&emac0->qos.iet.fpe_lock);
+	}
+	if (emac1) {
+		mutex_lock(&emac1->qos.iet.fpe_lock);
+		emac1->qos.iet.fpe_active = false;
+		mutex_unlock(&emac1->qos.iet.fpe_lock);
+	}
+
+	/* Re-apply FPE state on the rebooted firmware. The link state does not
+	 * change after boot, so phylink will not fire mac_link_up() again.
+	 * Explicitly call icssg_qos_link_state_update() for any port that is up.
+	 */
+	if (READ_ONCE(emac0->link))
+		icssg_qos_link_state_update(emac0->ndev);
+	if (READ_ONCE(emac1->link))
+		icssg_qos_link_state_update(emac1->ndev);
+
 	/* Attache net_device for both PRUeth ports */
 	netif_device_attach(emac0->ndev);
 	netif_device_attach(emac1->ndev);
@@ -2487,6 +2520,8 @@ static int prueth_probe(struct platform_device *pdev)
 		if (!eth_node)
 			continue;
 
+		if (prueth->emac[i])
+			icssg_qos_exit(prueth->emac[i]->ndev);
 		prueth_netdev_exit(prueth, eth_node);
 	}
 
@@ -2544,6 +2579,8 @@ static void prueth_remove(struct platform_device *pdev)
 		if (!eth_node)
 			continue;
 
+		if (prueth->emac[i])
+			icssg_qos_exit(prueth->emac[i]->ndev);
 		prueth_netdev_exit(prueth, eth_node);
 	}
 
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.h b/drivers/net/ethernet/ti/icssg/icssg_prueth.h
index cc786f3691337..ac9a35c26dfc9 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.h
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.h
@@ -45,6 +45,7 @@
 #include "icssg_config.h"
 #include "icss_iep.h"
 #include "icssg_switch_map.h"
+#include "icssg_qos.h"
 
 #define PRUETH_MAX_MTU          (2000 - ETH_HLEN - ETH_FCS_LEN)
 #define PRUETH_MIN_PKT_SIZE     (VLAN_ETH_ZLEN)
@@ -257,6 +258,7 @@ struct prueth_emac {
 	struct bpf_prog *xdp_prog;
 	struct xdp_attachment_info xdpi;
 	int xsk_qid;
+	struct prueth_qos qos;
 };
 
 /* The buf includes headroom compatible with both skb and xdpf */
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c b/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c
index 21a14b3bc889b..2325a9914a48e 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c
@@ -785,6 +785,7 @@ static int prueth_netdev_init(struct prueth *prueth,
 	emac->port_id = port;
 
 	INIT_DELAYED_WORK(&emac->stats_work, icssg_stats_work_handler);
+	icssg_qos_init(ndev);
 
 	ret = pruss_request_mem_region(prueth->pruss,
 				       port == PRUETH_PORT_MII0 ?
@@ -879,6 +880,7 @@ static int prueth_netdev_init(struct prueth *prueth,
 free:
 	pruss_release_mem_region(prueth->pruss, &emac->dram);
 free_ndev:
+	icssg_qos_exit(ndev);
 	emac->ndev = NULL;
 	prueth->emac[mac] = NULL;
 	free_netdev(ndev);
@@ -1197,6 +1199,8 @@ static void prueth_remove(struct platform_device *pdev)
 		if (!eth_node)
 			continue;
 
+		if (prueth->emac[i])
+			icssg_qos_exit(prueth->emac[i]->ndev);
 		prueth_netdev_exit(prueth, eth_node);
 	}
 
diff --git a/drivers/net/ethernet/ti/icssg/icssg_qos.c b/drivers/net/ethernet/ti/icssg/icssg_qos.c
new file mode 100644
index 0000000000000..e2ce9f6eca8b9
--- /dev/null
+++ b/drivers/net/ethernet/ti/icssg/icssg_qos.c
@@ -0,0 +1,360 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Texas Instruments ICSSG PRUETH QoS submodule
+ * Copyright (C) 2023 Texas Instruments Incorporated - http://www.ti.com/
+ */
+
+#include "icssg_prueth.h"
+#include "icssg_switch_map.h"
+
+static void icssg_iet_set_preempt_mask(struct prueth_emac *emac)
+{
+	void __iomem *config = emac->dram.va + ICSSG_CONFIG_OFFSET;
+	struct prueth_qos_mqprio *p_mqprio = &emac->qos.mqprio;
+	struct tc_mqprio_qopt *qopt = &p_mqprio->qopt;
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+	int prempt_mask = 0, i;
+	u8 tc, num_tc;
+
+	if (!iet->preemptible_tcs)
+		goto reset_hw;
+
+	if (iet->fpe_active) {
+		/* Reset all Q_MAP entries first to clear any stale preemptible
+		 * entries from a prior wider TC mapping.
+		 */
+		for (i = 0; i < ICSSG_MAX_TC_QUEUES; i++)
+			writeb(0, config + EXPRESS_PRE_EMPTIVE_Q_MAP + i);
+
+		/* Start with all queues express. Only clear bits for queues
+		 * that are explicitly mapped to a preemptible TC. Queues not
+		 * covered by any TC (untagged, XDP, special priority) remain
+		 * express by default.
+		 */
+		prempt_mask = ICSSG_EXPRESS_Q_MASK_ALL;
+		num_tc = p_mqprio->qopt.num_tc;
+		for (tc = 0; tc < num_tc; tc++) {
+			if (iet->preemptible_tcs & BIT(tc)) {
+				for (i = qopt->offset[tc]; i < qopt->offset[tc] + qopt->count[tc]; i++) {
+					writeb(ICSSG_PREEMPTIBLE_Q_MARK,
+					       config + EXPRESS_PRE_EMPTIVE_Q_MAP + i);
+					prempt_mask &= ~BIT(i);
+				}
+			}
+		}
+		writeb(prempt_mask, config + EXPRESS_PRE_EMPTIVE_Q_MASK);
+		return;
+	}
+
+reset_hw:
+	/* Reset to default: all queues as express */
+	for (i = 0; i < ICSSG_MAX_TC_QUEUES; i++)
+		writeb(0, config + EXPRESS_PRE_EMPTIVE_Q_MAP + i);
+	writeb(ICSSG_EXPRESS_Q_MASK_ALL, config + EXPRESS_PRE_EMPTIVE_Q_MASK);
+}
+
+static int icssg_iet_verify_wait(struct prueth_emac *emac)
+{
+	void __iomem *config = emac->dram.va + ICSSG_CONFIG_OFFSET;
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+	unsigned long delay_us, timeout_us;
+	u32 status;
+	int ret;
+
+	delay_us = iet->verify_time_ms * 1000;
+	timeout_us = delay_us * ICSSG_IET_VERIFY_ATTEMPTS;
+
+	ret = readb_poll_timeout(config + PRE_EMPTION_VERIFY_STATUS,
+				 status,
+				 status == ICSSG_IETFPE_STATE_SUCCEEDED ||
+				 status == ICSSG_IETFPE_STATE_FAILED,
+				 delay_us,
+				 timeout_us);
+
+	/* On timeout, status is still VERIFYING (condition never met).
+	 * Report FAILED — the handshake did not succeed.
+	 */
+	if (ret == -ETIMEDOUT)
+		iet->verify_status = ICSSG_IETFPE_STATE_FAILED;
+	else
+		iet->verify_status = status;
+	if (!ret && status == ICSSG_IETFPE_STATE_FAILED)
+		return -EIO;
+	return ret;
+}
+
+/* Direct synchronous configuration of IET FPE.
+ * Caller must hold iet->fpe_lock.
+ */
+int icssg_config_ietfpe(struct net_device *ndev, bool enable)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+	void __iomem *config = emac->dram.va + ICSSG_CONFIG_OFFSET;
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+	int ret;
+	u8 val;
+
+	lockdep_assert_held(&iet->fpe_lock);
+
+	if (!READ_ONCE(emac->link)) {
+		netdev_dbg(ndev, "cannot change IET/FPE state when interface is down\n");
+		return 0;
+	}
+
+	/* Update FPE Tx enable bit (PRE_EMPTION_ENABLE_TX) if
+	 * fpe_enabled is set to enable MM in Tx direction
+	 */
+	writeb(enable ? 1 : 0, config + PRE_EMPTION_ENABLE_TX);
+	writew(iet->tx_min_frag_size + ETH_FCS_LEN,
+	       config + PRE_EMPTION_ADD_FRAG_SIZE_LOCAL);
+
+	/* If FPE is to be enabled, first configure MAC Verify state
+	 * machine in firmware as firmware kicks the Verify process
+	 * as soon as ICSSG_EMAC_PORT_PREMPT_TX_ENABLE command is
+	 * received.
+	 */
+	if (enable && iet->mac_verify_configure) {
+		writeb(0, config + PRE_EMPTION_ACTIVE_TX);
+		writeb(ICSSG_IETFPE_STATE_UNKNOWN, config + PRE_EMPTION_VERIFY_STATUS);
+		writeb(1, config + PRE_EMPTION_ENABLE_VERIFY);
+		writel(iet->verify_time_ms, config + PRE_EMPTION_VERIFY_TIME);
+		iet->verify_status = ICSSG_IETFPE_STATE_VERIFYING;
+	} else {
+		if (enable)
+			writeb(0, config + PRE_EMPTION_ACTIVE_TX);
+		writeb(0, config + PRE_EMPTION_ENABLE_VERIFY);
+		iet->verify_status = ICSSG_IETFPE_STATE_DISABLED;
+	}
+
+	/* Send command to enable FPE Tx side. Rx is always enabled */
+	ret = icssg_set_port_state(emac,
+				   enable ? ICSSG_EMAC_PORT_PREMPT_TX_ENABLE :
+					    ICSSG_EMAC_PORT_PREMPT_TX_DISABLE);
+	if (ret) {
+		netdev_err(ndev, "TX preempt %s command failed\n",
+			   str_enable_disable(enable));
+		goto fallback;
+	}
+
+	if (enable && iet->mac_verify_configure) {
+		ret = icssg_iet_verify_wait(emac);
+		if (ret) {
+			netdev_err(ndev, "MAC Merge verification failed: %s\n",
+				   iet->verify_status == ICSSG_IETFPE_STATE_FAILED ?
+				   "link partner rejected" : "timeout");
+			goto disable_tx;
+		}
+	} else if (enable) {
+		/* Give firmware some time to update
+		 * PRE_EMPTION_ACTIVE_TX state
+		 */
+		usleep_range(100, 200);
+	}
+
+	if (enable) {
+		val = readb(config + PRE_EMPTION_ACTIVE_TX);
+		if (val != 1) {
+			netdev_err(ndev,
+				   "Firmware fails to activate IET/FPE\n");
+			ret = -EIO;
+			goto disable_tx;
+		}
+		iet->fpe_active = true;
+	} else {
+		iet->fpe_active = false;
+	}
+
+	icssg_iet_set_preempt_mask(emac);
+	netdev_dbg(ndev, "IET FPE %s successfully\n",
+		   str_enable_disable(enable));
+	return 0;
+
+disable_tx:
+	icssg_set_port_state(emac, ICSSG_EMAC_PORT_PREMPT_TX_DISABLE);
+fallback:
+	writeb(0, config + PRE_EMPTION_ENABLE_TX);
+	writeb(0, config + PRE_EMPTION_ENABLE_VERIFY);
+	if (iet->verify_status != ICSSG_IETFPE_STATE_FAILED)
+		iet->verify_status = ICSSG_IETFPE_STATE_DISABLED;
+	iet->fpe_active = false;
+	icssg_iet_set_preempt_mask(emac);
+	return ret;
+}
+
+void icssg_qos_init(struct net_device *ndev)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+
+	mutex_init(&iet->fpe_lock);
+	/* Set default values to prevent garbage values during .get_mm() */
+	iet->verify_time_ms = ICSSG_IET_MAX_VERIFY_TIME;
+	iet->tx_min_frag_size = ETH_ZLEN;
+	iet->verify_status = ICSSG_IETFPE_STATE_DISABLED;
+}
+EXPORT_SYMBOL_GPL(icssg_qos_init);
+
+void icssg_qos_exit(struct net_device *ndev)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+
+	mutex_destroy(&emac->qos.iet.fpe_lock);
+}
+EXPORT_SYMBOL_GPL(icssg_qos_exit);
+
+static int icssg_iet_change_preemptible_tcs(struct prueth_emac *emac)
+{
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+	int ret;
+
+	mutex_lock(&iet->fpe_lock);
+	if (!iet->fpe_enabled && !iet->preemptible_tcs) {
+		if (iet->fpe_active)
+			ret = icssg_config_ietfpe(emac->ndev, false);
+		else
+			ret = 0;
+		mutex_unlock(&iet->fpe_lock);
+		return ret;
+	}
+
+	/* If FPE is already active, only the queue mask needs updating.
+	 * Skip the full enable/verify handshake to avoid unnecessary
+	 * verify cycles and to prevent mqprio from failing on a partner
+	 * that rejects verify.
+	 */
+	if (iet->fpe_active) {
+		icssg_iet_set_preempt_mask(emac);
+		mutex_unlock(&iet->fpe_lock);
+		return 0;
+	}
+
+	ret = icssg_config_ietfpe(emac->ndev, iet->fpe_enabled);
+	mutex_unlock(&iet->fpe_lock);
+	return ret;
+}
+
+static int emac_tc_query_caps(struct net_device *ndev, void *type_data)
+{
+	struct tc_query_caps_base *base = type_data;
+
+	switch (base->type) {
+	case TC_SETUP_QDISC_MQPRIO: {
+		struct tc_mqprio_caps *caps = base->caps;
+
+		caps->validate_queue_counts = true;
+		return 0;
+	}
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int emac_tc_setup_mqprio(struct net_device *ndev, void *type_data)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+	struct prueth_qos_mqprio *p_mqprio = &emac->qos.mqprio;
+	struct tc_mqprio_qopt_offload *mqprio = type_data;
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+	struct tc_mqprio_qopt *qopt = &mqprio->qopt;
+	int tc, offset, count, ret;
+
+	/* Validate parameters */
+	if (qopt->num_tc > ICSSG_MAX_TC_QUEUES) {
+		NL_SET_ERR_MSG_MOD(mqprio->extack,
+				   "number of traffic classes exceeds hardware limit");
+		return -EOPNOTSUPP;
+	}
+
+	if (mqprio->flags & TC_MQPRIO_F_SHAPER) {
+		NL_SET_ERR_MSG_MOD(mqprio->extack, "traffic shaping is not supported");
+		return -EOPNOTSUPP;
+	}
+
+	if (mqprio->flags & (TC_MQPRIO_F_MIN_RATE | TC_MQPRIO_F_MAX_RATE)) {
+		NL_SET_ERR_MSG_MOD(mqprio->extack, "per-queue rate limiting is not supported");
+		return -EOPNOTSUPP;
+	}
+
+	if (!qopt->num_tc) {
+		netdev_reset_tc(ndev);
+	} else {
+		netdev_set_num_tc(ndev, qopt->num_tc);
+
+		for (tc = 0; tc < qopt->num_tc; tc++) {
+			count = qopt->count[tc];
+			offset = qopt->offset[tc];
+			netdev_set_tc_queue(ndev, tc, count, offset);
+		}
+	}
+
+	netdev_dbg(ndev, "dev->num_tc %u dev->real_num_tx_queues %u\n",
+		   ndev->num_tc, ndev->real_num_tx_queues);
+
+	mutex_lock(&iet->fpe_lock);
+	if (!qopt->num_tc) {
+		iet->preemptible_tcs = 0;
+	} else {
+		memcpy(&p_mqprio->qopt, qopt, sizeof(*qopt));
+		iet->preemptible_tcs = mqprio->preemptible_tcs;
+	}
+	mutex_unlock(&iet->fpe_lock);
+
+	ret = icssg_iet_change_preemptible_tcs(emac);
+	if (ret) {
+		mutex_lock(&iet->fpe_lock);
+		iet->preemptible_tcs = 0;
+		memset(&p_mqprio->qopt, 0, sizeof(p_mqprio->qopt));
+		mutex_unlock(&iet->fpe_lock);
+		netdev_reset_tc(ndev);
+	}
+
+	return ret;
+}
+
+int icssg_qos_ndo_setup_tc(struct net_device *ndev, enum tc_setup_type type,
+			   void *type_data)
+{
+	switch (type) {
+	case TC_QUERY_CAPS:
+		return emac_tc_query_caps(ndev, type_data);
+	case TC_SETUP_QDISC_MQPRIO:
+		return emac_tc_setup_mqprio(ndev, type_data);
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+EXPORT_SYMBOL_GPL(icssg_qos_ndo_setup_tc);
+
+void icssg_qos_link_state_update(struct net_device *ndev)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+	struct prueth_qos_iet *iet = &emac->qos.iet;
+	int ret;
+
+	if (!READ_ONCE(emac->link)) {
+		void __iomem *config = emac->dram.va + ICSSG_CONFIG_OFFSET;
+
+		/* Clear FPE active state on link-down so get_mm() reports
+		 * accurate tx_active and verify_status while link is down.
+		 * Also zero the FW preemption registers to prevent divergence
+		 * if a concurrent enable was interrupted by link-down.
+		 */
+		mutex_lock(&iet->fpe_lock);
+		writeb(0, config + PRE_EMPTION_ENABLE_TX);
+		writeb(0, config + PRE_EMPTION_ENABLE_VERIFY);
+		iet->fpe_active = false;
+		/* INITIAL: verify is configured but link is down; it will
+		 * restart when the link comes back up. DISABLED would
+		 * misleadingly imply verify is turned off by the user.
+		 */
+		iet->verify_status = iet->mac_verify_configure ?
+			ICSSG_IETFPE_STATE_INITIAL : ICSSG_IETFPE_STATE_DISABLED;
+		icssg_iet_set_preempt_mask(emac);
+		mutex_unlock(&iet->fpe_lock);
+		return;
+	}
+
+	ret = icssg_iet_change_preemptible_tcs(emac);
+	if (ret)
+		netdev_dbg(ndev, "IET FPE configuration failed\n");
+}
+EXPORT_SYMBOL_GPL(icssg_qos_link_state_update);
diff --git a/drivers/net/ethernet/ti/icssg/icssg_qos.h b/drivers/net/ethernet/ti/icssg/icssg_qos.h
new file mode 100644
index 0000000000000..c1e3ef85cc581
--- /dev/null
+++ b/drivers/net/ethernet/ti/icssg/icssg_qos.h
@@ -0,0 +1,70 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* Copyright (C) 2023 Texas Instruments Incorporated - http://www.ti.com/
+ */
+
+#ifndef __NET_TI_ICSSG_QOS_H
+#define __NET_TI_ICSSG_QOS_H
+
+#include <linux/atomic.h>
+#include <linux/netdevice.h>
+#include <net/pkt_sched.h>
+
+#define ICSSG_MAX_TC_QUEUES			8
+#define ICSSG_EXPRESS_Q_MASK_ALL		0xFF
+#define ICSSG_PREEMPTIBLE_Q_MARK		BIT(4)
+#define ICSSG_IET_MAX_VERIFY_TIME		128
+#define ICSSG_IET_MIN_VERIFY_TIME		1
+#define ICSSG_IET_VERIFY_ATTEMPTS		3
+
+/**
+ * enum icssg_ietfpe_verify_states - status of MM Verify returned by firmware
+ * @ICSSG_IETFPE_STATE_UNKNOWN:
+ *	verification status is unknown
+ * @ICSSG_IETFPE_STATE_INITIAL:
+ *	Firmware returns this if verify state diagram is idle
+ * @ICSSG_IETFPE_STATE_VERIFYING:
+ *	Firmware returns this if verification is ongoing
+ * @ICSSG_IETFPE_STATE_SUCCEEDED:
+ *	Firmware returns this if verify state diagram completes verification
+ * @ICSSG_IETFPE_STATE_FAILED:
+ *	Firmware returns this if verify state diagram fails during verification
+ * @ICSSG_IETFPE_STATE_DISABLED:
+ *	verification is disabled by the driver
+ */
+enum icssg_ietfpe_verify_states {
+	ICSSG_IETFPE_STATE_UNKNOWN = 0,
+	ICSSG_IETFPE_STATE_INITIAL,
+	ICSSG_IETFPE_STATE_VERIFYING,
+	ICSSG_IETFPE_STATE_SUCCEEDED,
+	ICSSG_IETFPE_STATE_FAILED,
+	ICSSG_IETFPE_STATE_DISABLED
+};
+
+struct prueth_qos_mqprio {
+	struct tc_mqprio_qopt qopt;
+};
+
+struct prueth_qos_iet {
+	bool fpe_enabled;
+	bool mac_verify_configure;
+	u32 tx_min_frag_size;
+	u32 verify_time_ms;
+	bool fpe_active;
+	enum icssg_ietfpe_verify_states verify_status;
+	/* fpe mutex protects all FPE operations for synchronization */
+	struct mutex fpe_lock;
+	u8 preemptible_tcs;
+};
+
+struct prueth_qos {
+	struct prueth_qos_iet iet;
+	struct prueth_qos_mqprio mqprio;
+};
+
+void icssg_qos_init(struct net_device *ndev);
+void icssg_qos_exit(struct net_device *ndev);
+void icssg_qos_link_state_update(struct net_device *ndev);
+int icssg_qos_ndo_setup_tc(struct net_device *ndev, enum tc_setup_type type,
+			   void *type_data);
+int icssg_config_ietfpe(struct net_device *ndev, bool enable);
+#endif /* __NET_TI_ICSSG_QOS_H */
diff --git a/drivers/net/ethernet/ti/icssg/icssg_switch_map.h b/drivers/net/ethernet/ti/icssg/icssg_switch_map.h
index 7e053b8af3ece..cd78142783149 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_switch_map.h
+++ b/drivers/net/ethernet/ti/icssg/icssg_switch_map.h
@@ -169,8 +169,8 @@
 /* Stores the table used for priority regeneration. 1B per PCP/Queue */
 #define PORT_Q_PRIORITY_REGEN_OFFSET                       0x002C
 
-/* For marking Packet as priority/express (this feature is disabled) or
- * cut-through/S&F.
+/* Per-queue preemption map. One byte per queue; set ICSSG_PREEMPTIBLE_Q_MARK
+ * to mark a queue as preemptible, 0 for express.
  */
 #define EXPRESS_PRE_EMPTIVE_Q_MAP                          0x0034
 
-- 
2.43.0

