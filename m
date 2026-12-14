Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.186.143
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262192;
	b=cvexTD2DMjqtC/CtietcSlWsB1cudcC2Lf9vBf8hHTASSPT87j/R6lIiMwrRQtLqZnZ6
	 Rlc4ZdmIylVhnq5juE3sNdLflyZzpk9Cf5NNdx0atkdm3gV6S5eoVItASPQwdZvbSvLYi
	 qbSGaJBroghRlapGCuQxox5BrtYq7mpvXM+ljGoBI8oRoFmZB7hSRtQMhdCSvTx3KQWfd
	 iV4ltaKngW59snVLnT/BDemE9R7of9uUedGkDF92HzkdY+9vUFqi2hD25wNxI0ZjTriIY
	 oQwdEhKGFkKrSoKGpZMuQOCG1pifsj1J3U3wzXJ09FcPtol8G2Qq2z4x0dpCyj2ucoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262192;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:X-SEPP-Suspect:Received:Received:Received:Received:Received:
	 Received:X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 Received:Authentication-Results-Original:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-CodeTwo-MessageID:
	 X-CodeTwoProcessed:X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-SEPP-CCCVersion:
	 X-MS-Exchange-SkipListedInternetSender:
	 X-MS-Exchange-ExternalOriginalInternetSender:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-SM-ruleversion:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=wxgnzXD/K9wIbPpn8YrkmoHgI3gBaq5Mb+tWQCR4BOE=;
	b=gRsZiCCHd+OYgDGGkWVqEGhABlgcqjvz77SjoD4rHm56An9SDX2UwtTAjZkp7Xjk7hCY
	 x7XL26VJiw6lAb6B8joedhpuExNx/4oRZC2fT9dc5EDxy/rDIBcS/ljpjB955nBL8tJCP
	 7+zzxdkFZrZr+VlV7+i0eNjDX/btvddQoSxTm6MyDLl9kBH5o7GPpCeEV+jxRtHeJyimS
	 24wpCVz5nu9i794ktr0kATnMkfMzBK1+UyIb49lA5C9JDTBM+w88rca6N8BC4vCb9cvrT
	 VMdbCRfvzQW3RRka3U5UeCWoqDsK1ogvVNu3BbBji9RNrXKK+dqBp1VOe/Hu6TDolhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duagon.com;
	spf=pass smtp.mailfrom=duagon.com;
	dkim=pass header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=IiM6OVst;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.186.143
Received: from ZRAP278CU002.outbound.protection.outlook.com (mail-switzerlandnorthazon11020143.outbound.protection.outlook.com [52.101.186.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F5D606A680;
	Mon, 14 Dec 2026 15:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F5D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=duagon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duagon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=IiM6OVst
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xm7ApXAkUOAqR9czNBXkJADowOs/wtqCDOcHLlh8equaTAJMTSGUcWafO4hWXIzAhMOoflYqfOvW6+PAU+2tljffPaedWXxsEsD0jpGnNhxXtvvZk+oZ4xBMk/TVC3BVM+ojXjHAIuSmW8WKTVlzKDL5/z2iaQyjmyUIlsh2y1wVEFn+Azdi8CrcBabO6kb+rxwgJF8Qid0Z+R77DZmlkxC6xYCEaJlh3a35HzfsSBiS7lMgD/XIKylv4xOcnTny0JVn0Vxx7H25g7YRzwQRD1tmfXxzuQ/RGOSpvgQglYkBuUJ8wdTeI0L9iTfEV0JaXtdiNDjvB3p8wbGX9WZnaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wxgnzXD/K9wIbPpn8YrkmoHgI3gBaq5Mb+tWQCR4BOE=;
 b=dhpkhaiqTFkKkW6wcTgr31hrIbywqY3P4BXa5As5xfRHoRKls3o1WVKJlUMhoj0cOaptwmgmEZt52WdhgZ/8CMsVOsDIKHRockFEP8howY00S88SPhT8BwW5o1n3fjq2IYum9H+vQBx4PsHXkwnRutHPnjxU58U3GkoSaVo+dD7igNr1LGI0MZ0GnwpY9ZoqBSxiKbau1OPJ0auQlieitN49ybPOMEW42ZMNRuKfEZYYR5LNtZvwSWvo4Wrva22JVnsWSbE+5L/L4uyvAuXGJEMlD3aQjPWnVjb3NE8DKvGkhJ3jzJXeEY4eJCSnE6obwdN3rYnn4NphnbF+vf67ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 40.93.85.50) smtp.rcpttodomain=davemloft.net smtp.mailfrom=duagon.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=duagon.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duagon.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wxgnzXD/K9wIbPpn8YrkmoHgI3gBaq5Mb+tWQCR4BOE=;
 b=IiM6OVstTZ77Cq1kCfK3OqKC+o14iY8hW5k5BqRIsYBM2jrnPJCHwanQSFvMlLzfGhwy0Swtlder8xkqLN+c9KKuWlJPo2MG9oUjPU9Z44i6YuKGb9xN761VTBeOkQ1YOoMRmqBiH41gs/HfsNYBKjmrXL8gBvJBX8CfihIqb8M=
Received: from GV0P278CA0058.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:2a::9) by
 ZR1P278MB1277.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:6b::10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 15:29:47 +0000
Received: from GV1PEPF000006FA.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:710:2a:cafe::5d) by GV0P278CA0058.outlook.office365.com
 (2603:10a6:710:2a::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 15:29:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 40.93.85.50) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 40.93.85.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=40.93.85.50; helo=ZR1P278CU001.outbound.protection.outlook.com;
 pr=C
Received: from sy-deliver01.de.seppmail.cloud
 (2a04:d480:4400:11:f816:3eff:fe57:da56) by
 GV1PEPF000006FA.mail.protection.outlook.com (2603:10a6:718::6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 15:29:46 +0000
Received: from hz-glue03.de.seppmail.cloud (unknown [10.11.0.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by sy-deliver01.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yL28hmz2ygy;
	Mon, 14 Dec 2026 16:29:46 +0100 (CET)
Received: from hz-glue03.de.seppmail.cloud (unknown [172.18.0.8])
	by hz-glue03.de.seppmail.cloud (Postfix) with SMTP id 4jp3yL1Tcxz1xsw;
	Mon, 14 Dec 2026 16:29:46 +0100 (CET)
X-SEPP-Suspect: f18bd1ea6e9d41c283c5084ea453e766
Received: from hz-scan07.de.seppmail.cloud (unknown [10.11.0.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by hz-glue05.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yL0gK5z1yFt;
	Mon, 14 Dec 2026 16:29:46 +0100 (CET)
Received: from hz-scan07 (localhost [127.0.0.1])
	by hz-scan07.de.seppmail.cloud (Postfix) with SMTP id 4jp3yL00Gnzmt6;
	Mon, 14 Dec 2026 16:29:45 +0100 (CET)
Received: from hz-m365gate03.de.seppmail.cloud (unknown [10.11.0.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hz-scan07.de.seppmail.cloud (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 16:29:44 +0100 (CET)
Received: from ZR1P278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazlp17012050.outbound.protection.outlook.com [40.93.85.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (4096 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by hz-m365gate03.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yH1q6Jz1yx6;
	Mon, 14 Dec 2026 16:29:43 +0100 (CET)
Received: from ZR2P278CA0073.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:52::16)
 by ZR4P278MB597919.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:303::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Mon, 14 Dec
 2026 15:29:39 +0000
Received: from ZRH2EPF00000152.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:52:cafe::21) by ZR2P278CA0073.outlook.office365.com
 (2603:10a6:910:52::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 15:29:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.79.220.33) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 20.79.220.33 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.79.220.33; helo=de1-emailsignatures-cloud.codetwo.com; pr=C
Received: from de1-emailsignatures-cloud.codetwo.com (20.79.220.33) by
 ZRH2EPF00000152.mail.protection.outlook.com (10.167.241.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 15:29:39 +0000
Received: from ZRAP278CU002.outbound.protection.outlook.com (40.93.85.20) by de1-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Mon, 14 Dec 2026 15:29:38 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=duagon.com;
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:34::6) by
 ZR3P278MB1586.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:9e::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 15:29:37 +0000
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354]) by ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:29:37 +0000
From: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
To: netdev@vger.kernel.org
CC: dev-Felipe.Jensen@duagon.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mohsin.bashr@gmail.com,
	linux-kernel@vger.kernel.org,
	Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
Subject: [net-next v3 6/7] net: z87: add ethtool support
Date: Mon, 14 Dec 2026 16:28:54 +0100
Message-ID: <20261214152855.68066-7-dev-josejavier.rodriguez@duagon.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214152855.68066-1-dev-josejavier.rodriguez@duagon.com>
References: <20261214152855.68066-1-dev-josejavier.rodriguez@duagon.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0073.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3f::6) To ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:34::6)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	ZR0P278MB0523:EE_|ZR3P278MB1586:EE_|ZRH2EPF00000152:EE_|ZR4P278MB597919:EE_|GV1PEPF000006FA:EE_|ZR1P278MB1277:EE_
X-MS-Office365-Filtering-Correlation-Id: 34f9775e-f829-4526-cc75-08df59f715b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|52116014|18002099003|22082099003|38350700014|10067099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 qYDHGxbwSkvkSwItrbJcKfEmRWs6hpNQGuRDANnataOb8UHpu1s5le153MnzBsKuzm7C+ofk4+HJkeqaupsycrkX+ycwTO+ET7Ylhaz53ecr8PD4ES9HJc9OpZgQ9/M1BJs7Gw08SwafOMha7DSQ683Mk4AY25WTt7Elbvicv4OgKn1nCgSHcqfN58h5JfTsOoBA6sSOIE89jJN0l9EZ4U/JBaM4RBsyEr7Ot+qQKQWVF2p/a4JJw5dtk3gLur9gEkRWmYIAVk1oEaowU6h/8/S717cf2thKLpqfSelrdMwZm3V6FAyXV/1VeczcpomDm31zDbwW+eshb+ko3NO+T4QByo4WAmKo5/HqeHPOHZPge7Ny/L0cbM/tmMlsRCa0cbwDVUkP65b9exCzPF30jV+LISCH7mKw+8OWA2wYIRPcwIOfzMniA+EGqETxFhiaJXB7OdFs88mfvznifCsNLfJUTJL3oOpiioeETXOUV9b7HW5K9c3KUda8ajZgYwuaYX8AkcvbmPM7j5GT3Qemp9rEL4v2jDCXlkcZsuuhTzm4rHLYj57MnaGzKqJuxps9P6WwkrujNtcnOQP1zbaZNScnzPgLDh8MHXz/QpXw1L6CGxwFG6UoQIbOCOg4/hxPcqH7VUdrwoIKNAkewp2zd96PHK5qersI5FXa90BXAikr4qQ42yY/+G8yxjaPQ0oKyfm7kw4OwB+LUlKLya6qI81JwqDtLxeAEMD7uZwZY4c=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: l3c4mk/bEq+51O4WmobtM2N3WocpuwkyKT+Pf8D4/3kc2eKrffI6ZxIABVrU/GOHbOJKkyvZ7rE6dUZfitpfmP/QGGYsd+W4dxa+bXeAQgTjKKHact05SIcFO3uyIyhtyOCam4kmYE73r6+QDtOsGWIvkCobGTj38UJtcKJgWp1FzWK9sN11uyOYhp5lR5br9SN/Pz+mWEn4hmmlGtZfHdY4GAG2VU00ttBiDiJoM9lNpAit1DNAuNRx95hXYHWj+oIoqGpCkTu1Ez9KxxfjUvp/vGw9zCG+XE8a2oLGlxBcyX8Iyp9yqPcn63G3yjhquj0NxUjXwDO/t5pM6jjIBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR3P278MB1586
X-CodeTwo-MessageID: 69e1abb3-9574-460c-968c-ff963bd0e179.20261214152938@de1-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 1
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZRH2EPF00000152.CHEP278.PROD.OUTLOOK.COM
X-MS-Office365-Filtering-Correlation-Id-Prvs:
 640f8cd2-d146-4c76-34d9-08df59f70fdc
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|36860700016|23010399003|1800799024|14060799003|82310400026|376014|35042699022|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 qryeVCIYX3FDSEWyZXtuCTisK66KNLkrNFs2OVTZtJ1XV3d/LFWHVn0vpHs3BiDDkOLehTnO0xLA7ilhstSRRuSl66Ok3oY3Q2NRRp6uZctLs5J+z1iOi1roqrRKmVKuplLyIsF42QlWa9Wfge0qorj+LJPFOGaonz5pX8Bq4eD9O0QFgSGY8uqIz6woULFAL+PiIaaQEUqo8bwG8cAy6hNEvoXVtCj41BzEET+pjedic6QIybX2ZPd2CgKAKrll4afulkhEKO+2AmKV8caQAb4lMjV8C1p9oqIflUy/2fr82rh0JMULgxg+DtJzMoHreQ06z/SFvfLIVId/az5KVa6SgLwtoZ0vGjeHakfMG65lMd0C9JlAQ1tRg5P3fuFbZ0NQUAnzeA0Dhw0suh9iSzkt1nLdFoMFBgTaRJKBSMKkLT78AIL1R/4frWG5GP3gyKuTDWQeAbUykB+thdCLv/+VfqwVDtArop/3CtcptwZ+cdeEi8Iy6lab6p7ygNmM35QYBdP3bHLW9w7V7ZcqxAh+4tG1yvcGTPOTFINTbeAMKG0f88AQpa9zQHajvXh+rF6vRPaIzxvBvYE4x4I3p0OTago0GNfU9zOJtLbE9bCe68pgH2GzStXXUs7MsdT30Sy3NtLuOsligMYQuTx1Q4Xet1yRStLIyqhYZ94QUMyVS6Gm/HQplspB3/9oXxNUQMEpCpi+7ZNAT4Vy4k5g2w==
X-Forefront-Antispam-Report-Untrusted:
 CIP:20.79.220.33;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:de1-emailsignatures-cloud.codetwo.com;PTR:de1-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(14060799003)(82310400026)(376014)(35042699022)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR4P278MB597919
X-SEPP-CCCVersion: 2026-11-17T09:39:28+01:00 93ee4c03
X-MS-Exchange-SkipListedInternetSender:
 ip=[40.93.85.50];domain=ZR1P278CU001.outbound.protection.outlook.com
X-MS-Exchange-ExternalOriginalInternetSender:
 ip=[40.93.85.50];domain=ZR1P278CU001.outbound.protection.outlook.com
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 GV1PEPF000006FA.CHEP278.PROD.OUTLOOK.COM
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	0285bcef-a973-424b-f356-08df59f7116b
X-SM-ruleversion: 2.1.0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|376014|35042699022|1800799024|10070799003|56012099006|5063699009|11063799006|261009223027099003|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261021123027099003|261022105027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IQQMxPh4T5FDjg+7AJRtYcjowDsEmyr2ajYGqhoGPenXyPv/7eOH+fNy4g+gKZWG/ENhJdswWwoQW78fpmW6P7DDbWZK2YC2yHY+RnraRwOPM/A1jfLgVih1qHHIQzyCy4E3zIYYokTCmi2efEnYuAzyu8T2yBB+kUg4vilJ9Q16oK/T8xhD0Isk2qFZz6Jr0BQNYJBNnUEeJm2PCkqU0ucgCZY4zzuiu87UxEFgE4UUu+x9cmOrbTiARDMP5UyBeCmLOa4jR1+3TlMl2bHBbE0MY7DPj2QzJ7E2hBZx7ZUjgk10pe1MU7KUSPCPPgVhMe8m/JRhzRAOImCH2MpccDRFXcxaRj4T7vi1ymKcHapFSnf+jRbpMnpCpgHLFkJyFjm8JjyrcXXWC4vrS7XHjHmnaIWEf7KzzXnQ5I6aNTO4HcaDkUeAHI86CadJvYUkj17ZzvnJZ5TToKf/fiNVNX9cfzl6Sh/uJSI5Jw6pkBCuhwSaYf36vzLUuPztbcSjJcUc/UoT1OIkJE6tgQ+qTVrxwwDOFSR3L802pfM3B0uYOztNJJlUZ4f7yBuxupYZfuz3FMmdbR2YpY8yTbVoD9u/I2ajPs8KewqO/U/MlWVMLfKPcj3ZG6XcU8Jy9qYSDcuGsN9CQfti+Ckry3jfw8Q5TNs0XgNRtejC9Vfm53rY08vlVIC1sGt84ZYTO24JPn4SBAmo/ttLntegSvRpw3J9C6lAHZbYMo3IonFjUgJ7iSgLWbLMdhxBAte9ZeCVbcXLa0i82IlIFLiZ3FW8CWX/WVoNSUys1mZlFH7GsnjQJEeE4T5kMfde4Cq+Ru/tU5guqAFgsQyhmg9JZ+E4qjE+A+A0PCUXe8IiSRkHGFfQKOlucX83xJuQ8uY4f2/z
X-Forefront-Antispam-Report:
	CIP:2a04:d480:4400:11:f816:3eff:fe57:da56;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR1P278CU001.outbound.protection.outlook.com;PTR:mail-switzerlandnorthazlp17012050.outbound.protection.outlook.com;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(35042699022)(1800799024)(10070799003)(56012099006)(5063699009)(11063799006)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/vGGzlIUnMeZmLuqcmPgPvPemgRyH2bRvT2KhpoA1DD1o5qYBkTGgdbHtxbYTiz+/aoHs/bh5/vrLZbK8jIJqY0pyzUX2cJex1oJtwO2UQUk0pbAU3fh4PJwYFMQMmvZIZ+5MiBcnSOn2zA0V3Ketddz6Jp631B7Atshcd7mN57RqwrvDPYECWY4tVHDqn+5slyMJJ0xPhqTfjVpvW8jhAx3kufgm9Ma3FTanf7Jb1gAdwzY/X16tVueLdjsOIBwZC613GfqwIKyIFK8/f4BI/I5WRCd2Y0WZz6VyQczvqPudecxRdIxCyzfYw8qITMc8UJfUKVCwYSQQimhDXglceNGXVC6pUejv8avCq084D5R8ryTispPzWMZSyFKi+OQzYnz2ARgEGLj5hPyz45eEBiw5zAjWHJKTjI6pXyeu+NzaBC63My0DODb40kCm5I6
X-OriginatorOrg: duagon.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:29:46.4983
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34f9775e-f829-4526-cc75-08df59f715b3
X-MS-Exchange-CrossTenant-Id: e5e7e96e-8a28-45d6-9093-a40dd5b51a57
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5e7e96e-8a28-45d6-9093-a40dd5b51a57;Ip=[2a04:d480:4400:11:f816:3eff:fe57:da56];Helo=[sy-deliver01.de.seppmail.cloud]
X-MS-Exchange-CrossTenant-AuthSource: GV1PEPF000006FA.CHEP278.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR1P278MB1277

Implement the ethtool operations. The link settings and autonegotiation
restart are delegated to phylink. Driver information and message level
are handled by the driver.

Reviewed-by: Filip Jensen <dev-Felipe.Jensen@duagon.com>
Signed-off-by: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@dua=
gon.com>
---
 .../net/ethernet/men/z87/men_z87_ethtool.c    | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_ethtool.c

diff --git a/drivers/net/ethernet/men/z87/men_z87_ethtool.c b/drivers/net/e=
thernet/men/z87/men_z87_ethtool.c
new file mode 100644
index 000000000000..fbb1d0fd44a0
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_ethtool.c
@@ -0,0 +1,63 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#include <linux/ethtool.h>
+
+#include "men_z87_main.h"
+
+static void z87_ethtool_get_drvinfo(struct net_device *dev,
+				    struct ethtool_drvinfo *info)
+{
+	strscpy(info->driver, KBUILD_MODNAME, sizeof(info->driver));
+}
+
+static u32 z87_ethtool_get_msglevel(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	return READ_ONCE(np->msg_enable);
+}
+
+static void z87_ethtool_set_msglevel(struct net_device *dev, u32 v)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	WRITE_ONCE(np->msg_enable, v);
+}
+
+static int z87_get_link_ksettings(struct net_device *dev,
+				  struct ethtool_link_ksettings *cmd)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	return phylink_ethtool_ksettings_get(np->phy.phylink, cmd);
+}
+
+static int z87_set_link_ksettings(struct net_device *dev,
+				  const struct ethtool_link_ksettings *cmd)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	return phylink_ethtool_ksettings_set(np->phy.phylink, cmd);
+}
+
+static int z87_nway_reset(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	return phylink_ethtool_nway_reset(np->phy.phylink);
+}
+
+const struct ethtool_ops men_z87_ethtool_ops =3D {
+	.get_drvinfo		=3D z87_ethtool_get_drvinfo,
+	.get_link_ksettings	=3D z87_get_link_ksettings,
+	.set_link_ksettings	=3D z87_set_link_ksettings,
+	.nway_reset		=3D z87_nway_reset,
+	.get_link		=3D ethtool_op_get_link,
+	.get_msglevel		=3D z87_ethtool_get_msglevel,
+	.set_msglevel		=3D z87_ethtool_set_msglevel,
+};
--=20
2.56.1

