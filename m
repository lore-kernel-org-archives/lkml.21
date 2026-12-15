Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797342783;
	b=2zVlKpXw1Dx7xLvUlV948mtqyTByph2Yx1Vg1wpeCyhPlIBDoJKASRpEGNaXm67n2Mt1
	 Qb/4lI5eNn/lg+U6bF0i5wCFwNl7MqOVeqkSUwbxzQIfZpszIn7Sahr1CW8EnqYMU9BN0
	 ZHHVlZopPI8FhlbmyA5PC7Qz53O5/rmhdhgLfyZcRD2+tCR1t6NEMTXXUJM2V23iMsxwq
	 DYim+8SOiT71T70xxJaKYB3419e21AmMJwMDiWHZPAOrtdTPRgyQQfUwbPB79OgDiPf0q
	 QvYFdUiq+vixW3Y1p/Xuo29fL9WqCKvOYxntkKVRxvDWkF/9fdYnTvd4qpu8LrL/yig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342783;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dIU7xbNNtnCDC8P5OBKbrwHlj0iXK9zJ+AnHTtVvTFM=;
	b=ZGZ7I61tgeqy4XmU+qmJlkpH18URxqzOjMUx4gX9kFYsnA1ljefSuhvIHMpBLo15Mepu
	 PTO1xQvJNUPqigh1M4nvDomfmkUAViBMjEPSTio7LRTA2WxAdTi9JwsYe+ElOzyzQIRgO
	 +m/SgRWJWPYSpCdVIRhTMn3HF8xmvAQVCEY9hke6q5qInHoBSisTYbQaRMjgoRRCRpdWN
	 1D6rKYF9OLuND7UJOrldGXtmRv1BhkKPZh9mDucJQUq1dmRxMjm6WPby2XfRu9HUOcNMH
	 scfL/S0wKVMIYoIvc9DS7uDIRn4N8t4pldub3/u/4SkVPUszvP5P5bc3cutDKzlxX5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=BjGza3B2;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=fPavYDFn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205E5606A31D;
	Tue, 15 Dec 2026 13:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=BjGza3B2;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=fPavYDFn
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0lCX1145773;
	Tue, 15 Dec 2026 07:52:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=dIU7xbNNtnCDC
	8P5OBKbrwHlj0iXK9zJ+AnHTtVvTFM=; b=BjGza3B2ymlMZOQc2JucWxP62MzIa
	wpUyFUvF7PuhDqhy2GH2Kk9KaU3awjASPxP8kkxFsZHY7UdiJ91q4CC/Y4VjzXOf
	cvoXYB5xj2U786rTxBwESu+Z7pqUjvrlTSQHfxkTdCiIWlGmXwfd+W1jk4mFhgau
	JjkcR7t6UNdaFMB+sK2Ku3sAEIjI225YCcy/tKPvNrQqI7tS6fGSF998nI+wmw+C
	soq17hjnuqoId3e/hnvSIeqOOjsb/F8d5c2GNcC/88DLe/+aajaCi0VOj6tTJLxs
	ZF/PPZ9qK3OYSahGyKOXWnFdRusk9+tA8+Ogwc7XClkFjC9oJFfw7jQGQ==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010013.outbound.protection.outlook.com [52.101.56.13])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jk2gxhbnv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:52:52 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cRVdv+XbwlQ8LHq2x0p6/DVUO3gsszLAXhzD0/EglbH17Le4I2BaPe1PTPsBf+/sT1MDycQa4zMxP5OQptkRtpOxR2lKc6tAo65DowGEap5yUEFiJGcXNI4xDpVCGDWuJPCcvJ2W5AOG25bP4OyMEMy/CDK/e9anPrh34JSpLw7slhsR/bTuiA2UufsBQmml1Lndeve1ygDuzE+Hxq8oFlpWgqoZ/Q74Nn/a+wyE2x1n1ErRN2oq1+oUR0Yp7lpgr/3uCqo7NmLRY6lknDL/xR0rrlVj4b/IrMcgyL7JVwRbYSf0UcTNTD3TXdA1sVsJjY6PAS26fWEGLrLB5q4KYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dIU7xbNNtnCDC8P5OBKbrwHlj0iXK9zJ+AnHTtVvTFM=;
 b=EoOuoMFn1fWDXdTKVxs+8hvALVZcj9vAT1yfyDPaA+iydIYCqqylB/WUUaUPDjZVdH4Yc/V5LLuTW7PgyOpB/hGWqB89ifmTCE8ZS0uD5t0SQdaAuRPhfV18xn+HN+CXF0p7ZOwFjOaH7b163jZGdkdnoNDy8lofqyJE8eoMy6urFoJ4foonEMWaJclWiXbBsaPsK5n9vArb7Lqj0vPxrk5G7wie+F2IMvRiPUtqAHtR66o9QeIyP7PCXzc+r3NfAZg14jUeRl3ZuhSJdZH8M8rJ+np0eRE4MNVNphtxmvXGOL/QBWAU1Cmgkfpod0mWwbGUUzo4tMqF24TVCmGlXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dIU7xbNNtnCDC8P5OBKbrwHlj0iXK9zJ+AnHTtVvTFM=;
 b=fPavYDFnwOgZmH8Y6RsWlidjp8vkyJN1Mg3Km75UAKDsWrQ7K6gu1itxiC8FjT96z0AWamk1bBDYUEtUXUHWGC2kdxFqKsoiWzFgYhDfJ1xTrchBWEHGGyYK03Xh7Gzg3grsqAg4298uZiUBW47Nj3o5QiCrqKbV32XLJqFpF+0=
Received: from CYZPR02CA0006.namprd02.prod.outlook.com (2603:10b6:930:a1::6)
 by SJ0PR10MB5719.namprd10.prod.outlook.com (2603:10b6:a03:3ee::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 13:52:48 +0000
Received: from PH2PEPF00048919.namprd05.prod.outlook.com
 (2603:10b6:930:a1:cafe::1e) by CYZPR02CA0006.outlook.office365.com
 (2603:10b6:930:a1::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 13:52:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 PH2PEPF00048919.mail.protection.outlook.com (10.167.243.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 13:52:42 +0000
Received: from DFLE202.ent.ti.com (10.64.6.60) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 07:51:53 -0600
Received: from DFLE206.ent.ti.com (10.64.6.64) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 07:51:53 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 07:51:53 -0600
Received: from moteen-ubuntu-desk.dhcp.ti.com (moteen-ubuntu-desk.dhcp.ti.com [10.24.50.20])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFDplQm2482685;
	Tue, 15 Dec 2026 07:51:48 -0600
From: Moteen Shah <m-shah@ti.com>
To: <conor+dt@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <nm@ti.com>, <ssantosh@kernel.org>
CC: <u-kumar1@ti.com>, <gehariprasath@ti.com>, <m-shah@ti.com>,
        <vigneshr@ti.com>, <afd@ti.com>, <a-limaye@ti.com>,
        <y-abhilashchandra@ti.com>, <johan@kernel.org>, <kees@kernel.org>,
        <jm@ti.com>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH v5 0/4] soc: ti: Add TDA54 SCM configuration syscon support
Date: Tue, 15 Dec 2026 19:21:43 +0530
Message-ID: <20261215135147.1094419-1-m-shah@ti.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: PH2PEPF00048919:EE_|SJ0PR10MB5719:EE_
X-MS-Office365-Filtering-Correlation-Id: ad9b0b43-36bf-4fc0-35c7-08df5ab2b0c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|56012099006|261009223027099003|6133799003|261009221227099003|13003099007|18002099003|261102130727099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261022075727099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	O8maECDhniGoLT9MQVgdKfAIBgI6xQuZ4Xx5ILjSuKM5V+QjyLNcuqA8wgZAIAS/btvKj3ZHLykbxKjHc6cYw9McFVbW1ejteUoT8VRxSVOav4uUOq3dc4/bn7tRhp7KRoFnYLowbnEzIeKtQUdJjoHBc5tmJJu0c1H14dznNkwz2FjFvk08vupi11qzNgE/QvNlzd5fb5sJCLSfBZXiYGdP6tEv8hnyUp8VqqCjD7BNll1BUFVhEqO5FPD2KGVwfm29qe1I7uiyyWmxmag4+xXIDV8VCUw0QWGlzRuku5U1izBHp2Ivxjc3uaKDiK6rBke9/OsyNy2lLuWWLg8oKaUfRdTWCM+OaZB+yQwQdUTucM+42aIcEqoOqIS4dgX/VpJBWqdJ4LlxU9Xmu3z7sL1hNBRdTCm5Tj0GHIITvuAVWPuXekO3ITSDl86SpLM9B2xrsFH2zNVRI7R/O0UlG7d87teu14DL7G1yq1O4CmNOJsSEWMAGzBcOJRbDK9Bn+3in9rEL+4YWVPumT0U9Z5bPO0uUIyF7ISCjI4O5RegQsJZSdUqlrjF1PsjAK6PBtJJ1fHyERPSyKUJQHthzTPfYFIeRHt5co/w7pz/D2Y5mgdswIS6z9cxYmN9SKi2gBGWv04KS0flVgssD68YIlg==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(261009223027099003)(6133799003)(261009221227099003)(13003099007)(18002099003)(261102130727099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bc2vEufRyfvxvagZl2A+8B0bfKe5w0UNp8eI2rRDxOB2Wl6nQLci82rlkAUA4XoE5BGyXlMFUQrKXgcrFrk2/LyGrBwZhk0Z8Ai8OdRpQtC4fNUMVjOUzhlwW4cqhqQY64VZ+g+jV/wmh3CLE5KVkAZS9Dj/XFUHkBzhGnnRKJofTGH0hGssIpWQLd6w3QaX3pxSLsCGeVxHqYclfb6oGb7Wr1EYJlVsK2cRlHPapKzLIRoIXy+vV8bjDMklu0aPrPTQHXiUKMK3CYlw9FofudekKtg4V4Uwn/2qX6cwVEIlbb1Hk2TzWe97j3/cArP/4MZUThNLVBs6FvITZPryDJmsioAAvjysA3OpMye1MWx7omfJil93yIXdd1Uqn8fRopWqA2v0SIA3E1xu42qlNvyvmuNvfUiJvuWoEhnonjoTEsyqgAztVPN9utCCaKAf
X-Exchange-RoutingPolicyChecked:
	gUMKlteyk2IxtB1DJXv69pyYsqlZuOzL4mdVoMVCUCEl2d/CkZZzUIyw+OdfZdtPXBUM8CojvJ0pbiYrqzotFnoYxBR4mm6IOkCbULmv6Tz/+49Ihhgn7UdY+Do1gEuFppqG9ZPLXm6fUrCAEY83z/oziJPUqoSmuWFVb4O1QsooeenjPG0EawkO03EBvnpAZ7p7clVrkECZ438QLKdvWnlmRm4NlojbL5VlP4jqSsifcz8Udw1rvdVRF23NsQhOSI0ICZ7SW6DcL7btDOj1bi3kFHJtTuYsmh7ucNqgW+pMeaA9vvf5WCWmNCmOTuCOlRhlEbCKmaVUR6yF2FcJ5Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:52:42.5246
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ad9b0b43-36bf-4fc0-35c7-08df5ab2b0c6
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH2PEPF00048919.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5719
X-Proofpoint-ORIG-GUID: gTRceAu9K_lGnun2SozrspVBtBUEMi8H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX1c0m4isUseeK
 mI9UvHA078AYjiH6aOK8XJJOtPsg2JYH+44rzTsnulz3HSMsqtRxJ5YdVsFTiWj+nm9t8uEMsoX
 rDcDUkrm+/9bJ7Tu9YmBze6h3p5/j1MW3wzbb75+vSxaIU6VO1IRI64SKdyOGZd6Fhy8WZrESkQ
 TFTpwccvGa6lUjsm2qcPPmgAJtbmHsXtEOIM9piZhnzpvI1yufwd3K78SqfXtnQnYYkMx0GWqqk
 bCXa2Qkf5798UYB6llktH9IgMVcoJzXbaFabxMIc1Yr/8QwJWMEASnt1q1ixkWUe+FHV1e3ytLe
 YZx9NVs3d4X/UApIpZ+z6D+J96PNrTlXsygXXXiKA+KD1HKX2xU1ncDgH0rjhRUQSXhHIThum8f
 3vQPewQbTPU9SY1KiBXaduk9wmXj3yi6EHkgZmvHUh1B8OQGfKMnwBvoZWKTvtRe4twiEsuGROj
 zs9wmPVYIemOUylqtXA==
X-Authority-Analysis: v=2.4 cv=M/jYuCws c=1 sm=1 tr=0 ts=6b214634 cx=c_pps
 a=dfvQMip10+6xT43tUf6YKQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=7y3KO6g2dfQOjJIsyT0A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX/NYKUwlClk3u
 AbYho0Q5p//ME2CFkicHsKal4tMJfVApa0fQ3lIUqBK/GxLIe9LX4nETgqDew+v3xoEdvrfV4/i
 3bBwr2WwMa0Iu1bD1p2X160YXbLca38=
X-Proofpoint-GUID: gTRceAu9K_lGnun2SozrspVBtBUEMi8H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 impostorscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 bulkscore=0 adultscore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

This series adds support for the TDA54 SCM configuration region in the MCU
domain. The region is shared by several peripherals, so it is exposed as a
syscon regmap for other drivers to look up by phandle.

Patch 1 adds the device tree binding for ti,tda54-mcu-scm-conf. The node
describes the 0x4000 byte proxy window visible to the host, and
ti,unclaimed-write-access marks the proxy-0 window.

Patch 2 converts the SoC attributes, revision string, and registered SoC device
in k3-socinfo to device-managed cleanup.

Patch 3 splits the SoC decode and registration logic out of
k3_chipinfo_probe() into devm_k3_socinfo_register() and exports it, so drivers
that read the JTAG ID through another access path can reuse the common K3 SoC
identification logic. It adds the public header declaring the helper.

Patch 4 adds the TDA54 SCM configuration driver. It provides proxy-aware
register access with SCM unlock and claim handling, publishes the regmap
through syscon, and registers TDA54 SoC information through the helper from
patch 3. The option defaults to m on ARCH_K3.

Changelog:

Changes since v4:
Link to v4: https://lore.kernel.org/all/20261112091027.1601122-1-m-shah@ti.com/
- Drop ti,proxy-id and describe only the proxy window visible to the host in
  reg, as suggested by Krzysztof. Add ti,unclaimed-write-access to mark the
  proxy-0 window, and update the driver accordingly.
- Limit the regmap to the proxy window through max_register and skip the claim
  for registers above the claimable block, which have no claim bit.
- Use devm_kzalloc_obj() for the SoC attributes in k3-socinfo.
- Rename the exported helper to devm_k3_socinfo_register().

Changes since v3:
Link to v3: https://lore.kernel.org/all/20261112081047.1550471-1-m-shah@ti.com/
- Add the missing k3-socinfo public header to the helper patch.

Changes since v2:
Link to v2: https://lore.kernel.org/all/20261027083700.1964371-1-m-shah@ti.com/
- Split the k3-socinfo device-managed cleanup changes from the exported SoC
  registration helper into separate patches.

Changes in v1:
Link to v1: https://lore.kernel.org/all/20261019080736.944127-1-m-shah@ti.com/
- No changes to the device tree binding patch.
- Use devm-managed allocation for the SoC attributes and revision string in
  k3-socinfo, and simplify the cleanup of the registered SoC device.
- Enable fast_io for the TDA54 SCM configuration regmap.

Moteen Shah (4):
  dt-bindings: soc: ti: Document the ti,tda54-mcu-scm-conf
  soc: ti: k3-socinfo: Use device managed allocations and unregistration
  soc: ti: k3-socinfo: Export SoC registration helper
  soc: ti: Add TDA54 SCM configuration syscon support

 .../soc/ti/ti,tda54-mcu-scm-conf.yaml         |  93 ++++++++
 drivers/soc/ti/Kconfig                        |  16 ++
 drivers/soc/ti/Makefile                       |   1 +
 drivers/soc/ti/k3-socinfo.c                   | 111 +++++----
 drivers/soc/ti/tda54-mcu-sysconf.c            | 214 ++++++++++++++++++
 include/linux/soc/ti/k3-socinfo.h             |  11 +
 6 files changed, 403 insertions(+), 43 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/soc/ti/ti,tda54-mcu-scm-conf.yaml
 create mode 100644 drivers/soc/ti/tda54-mcu-sysconf.c
 create mode 100644 include/linux/soc/ti/k3-socinfo.h

-- 
2.34.1

