Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.186.127
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798721090;
	b=autjz/a7afLuEdY04DHd4EC1jTcCx/vVSBh80xQePsnuTNMq5a9eY2U93rmTrKvm6Jpi
	 IjZwtLGMblLWq0H0oIQCIh9PRdAxv8HGjgW/Xhu30/ebJ4xLKwHxdGauDhMY0XzRf6san
	 ueNJ5pQ0wxGm0DaqXC1WRNKYH4L+/rFcS4oePWp/HHQjStkJpC/bYK1Gc5pHDGP/Rhp7r
	 TO3CLu0rVWAt2T/jOjbvCpHXfHMdr/0GD4Da1bssp3c3ZCRY3bfAn8vRLi0Yghr2LIlHP
	 DSBd3miY/GkqlKAwrZrTtVOYxpj8x06Zhkt2U4Z2r/jCC0yCjOcEBv5PwVhJ1Eqg1nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721090;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 Authentication-Results-Original:Received:DKIM-Signature:
	 Authentication-Results-Original:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=VNSHmieX+y2egjBYcagGRtA/x2/iCTMwHcRuHcjxKdI=;
	b=38P1BKrjm2hhN8Cp9OkInmd5K7aeEaQGOyKfHo1x/lUyVHcnpd3WAJqNWT4e6jiVH2C6
	 bRBYUgZ4efkVBECa3u892JyU8YIbosv07hEUWN/LfRx9pBn7ntOHlOme4u/unzI4PVgpH
	 19mUgRYWbuNWjgeioBK/+c+hd3u+pMDMwdbeO4TCIDIWzJgqEPNuss1UUHY1Oq72pMNMw
	 jdWIuazEGR69Fu8VSsszsPCIwPfqyoTqbrk0fOwH5ipqr+K+JEGCYMDj29hscDP556YAi
	 bGkoyCSlsVZk8uUys+RMttuTpTcSCmXa9zN7ohX3oHyoF+6zErY2JRfMKPz2qvWacmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cern.ch;
	spf=pass smtp.mailfrom=cern.ch;
	dkim=pass header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256 header.s=selector1 header.b=XSua8TVQ;
	dkim=pass header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256 header.s=selector1 header.b=XSua8TVQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.186.127
Received: from ZRAP278CU002.outbound.protection.outlook.com (mail-switzerlandnorthazon11020127.outbound.protection.outlook.com [52.101.186.127])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1111A606A31F;
	Thu, 31 Dec 2026 12:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1111A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cern.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cern.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256 header.s=selector1 header.b=XSua8TVQ;
	dkim=pass (1024-bit key) header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256 header.s=selector1 header.b=XSua8TVQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eMdPlBBNBeezcO93r7eql4naMRUybwSYufc9orDycEuvBpl0Cqrs81HSJ7Q+EHQ/ymQWRW4Zz5o734yXAQ6VmWj8v0Y4CuSfeqoc2T+6USHb4oOR6TaEQ9xC2oylgKarHfvWrb65IvDdeBYbLggwUsI0iG6587e1l4RHFTd6uAW+ovb3mMq9/k9l/VaciKy92CAWwMZtZ1BQaQ78CY++0vAqbRXS9ct/kf0lGXSGx7XF3ZlhtPzVJAKfUWFHvuVUG2joP2K5iTi1tjjVGdzK1wDcnYV/+Z/M3dOwJNDvhQ3k2hLzf5lhn5FH2WC6l6/lAu77ujvbeItPFUr6BnkqUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VNSHmieX+y2egjBYcagGRtA/x2/iCTMwHcRuHcjxKdI=;
 b=KsEomIiaqXWbOCtvX4T5a5UX4R4tcuUglevxqrNml+0ckNOsJLAvDnbPFl1PnSWUk9UyHU3VGfsEydz8Qfc+DMZhzosxlusii18Jt+/RVS+guOFLPp44YIDzzzX2EUQrNXly3sTGRJk7qs9H1/1ZVYJMck/nysHZwyh50aaoimyV7Z9EzAbx2ldcQeT7XsfPb12CuVb9MjY/OrTHJweNgnXjAAyzppVF9t1M5o9gjmDHK/R79uqVMvp0IlB9YSWzdsY1iM4Vh5baX0K5NtNCEnSDa7yAgHpqyjexKJoC4RgNzk1a8qQ8Xm4e7PaBInyyGy+tLQH/y4bqeNqaQ2Ksgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 20.208.138.155) smtp.rcpttodomain=kernel.org smtp.mailfrom=cern.ch;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=cern.ch;
 dkim=pass (signature was verified) header.d=cern.ch; arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cern.ch; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VNSHmieX+y2egjBYcagGRtA/x2/iCTMwHcRuHcjxKdI=;
 b=XSua8TVQZvSdEjrvfJQU+ADf07EAoCB7jkjZ0iF0Q+wdOu5qSWvnEMHprMrjfHvvSy1VsvCyZwcEfA22TnXABQ5U2SUKAeZcMepatam7NLYKXQ9NjgENTxQQzXwwXbKoKtKXROtr4zabZW2I+wLnVA0+Hof5bJrh82NBV8D4VWg=
Received: from AS4P195CA0017.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:5d6::8)
 by ZR0P278MB1721.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:a4::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 12:44:45 +0000
Received: from AM2PEPF00070CF9.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d6:cafe::54) by AS4P195CA0017.outlook.office365.com
 (2603:10a6:20b:5d6::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 12:44:45 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 20.208.138.155)
 smtp.mailfrom=cern.ch; dkim=pass (signature was verified)
 header.d=cern.ch;dmarc=pass action=none header.from=cern.ch;
Received-SPF: Pass (protection.outlook.com: domain of cern.ch designates
 20.208.138.155 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.208.138.155; helo=mx3.crn.activeguard.cloud; pr=C
Received: from mx3.crn.activeguard.cloud (20.208.138.155) by
 AM2PEPF00070CF9.mail.protection.outlook.com (10.167.242.11) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.804.2
 via Frontend Transport; Thu, 31 Dec 2026 12:44:43 +0000
Authentication-Results-Original: auth.opendkim.xorlab.com;	dkim=pass (1024-bit
 key; unprotected) header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256
 header.s=selector1 header.b=XSua8TVQ
Received: from ZR1P278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazlp17012050.outbound.protection.outlook.com [40.93.85.50])
	by mx3.crn.activeguard.cloud (Postfix) with ESMTPS id 2A1B182B7D;
	Thu, 31 Dec 2026 13:44:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cern.ch; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VNSHmieX+y2egjBYcagGRtA/x2/iCTMwHcRuHcjxKdI=;
 b=XSua8TVQZvSdEjrvfJQU+ADf07EAoCB7jkjZ0iF0Q+wdOu5qSWvnEMHprMrjfHvvSy1VsvCyZwcEfA22TnXABQ5U2SUKAeZcMepatam7NLYKXQ9NjgENTxQQzXwwXbKoKtKXROtr4zabZW2I+wLnVA0+Hof5bJrh82NBV8D4VWg=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=cern.ch;
Received: from GVAP278MB917105.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:710:10a::17) by ZR5P278MB2020.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:ad::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 12:44:41 +0000
Received: from GVAP278MB917105.CHEP278.PROD.OUTLOOK.COM
 ([fe80::901:b4ee:ebca:d11c]) by GVAP278MB917105.CHEP278.PROD.OUTLOOK.COM
 ([fe80::901:b4ee:ebca:d11c%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 12:44:41 +0000
Message-ID: <344277f0-a60b-4e8a-9a89-f7d9a9bd7dc7@cern.ch>
Date: Thu, 31 Dec 2026 09:44:32 -0300
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: qcom: x1e80100-medion-sprchrgd-14-s1: Enable
 PWM backlight
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 ggo@tuxedocomputers.com
References: <20261130-arm64-for-7-5-v1-1-c67eb7f42a47@cern.ch>
 <axNG73XE-r2u8bY7@zenbook>
Content-Language: en-US
From: Fernando Monticelli <Fernando.Monticelli@cern.ch>
In-Reply-To: <axNG73XE-r2u8bY7@zenbook>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SCYP152CA0034.LAMP152.PROD.OUTLOOK.COM
 (2603:10d6:300:143::26) To GVAP278MB917105.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:710:10a::17)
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
	GVAP278MB917105:EE_|ZR5P278MB2020:EE_|AM2PEPF00070CF9:EE_|ZR0P278MB1721:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ad0eee7-f94f-4c0c-7e17-08df673bd84a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|786006|10070799003|261223233116899003|7416014|376014|19092799006|1800799024|11063799006|4143699003|56012099006|22082099003|18002099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 SqXZLIvmrgFSU0VgHFNlxIU5BXArlV0wyPHeR0sjOaoFPinWZ3eZw1bd41uxYkT+vQo4v9uKv431JLZoR8SbCfPMYA4eLORbRZ4SJwcIaYtvVK5a+SwGLv092X0MdQyqcazwBTuZFa6QX69+vsS/8lDXkR/90TEK5LkUnggU2FCrVCyzNGVhe9oM4I5j6DSCNTmNNFSahmg7hcsQux/TXXYXtf/ATgv2YhCY1Sswxwnmy359jzyirWIpUkWSQG/f8OIaWupzubzEYmUlfznjeoOaMbaGPDo4cLI1uRwP9D3rvXAW7blPFlbsaFWhjkkl+rS+wZIbhDqKXj3XCx6aaTVDe3QJ367CU946LXOlutknTAwQCZPT+fpal/zl8e9flbrOnZH71eXCaBqZSQcMG2ngToTwRS6EAk8Z2KN/+QvIT0XGp4AUVDDB0fBxL83lGVrkPCvbVWtGqIfN6xNV2zWL8AtnMrgP97rJ4oxA9w1ynJPeOEw49wxI1/DQHKOex1j+mCQrtNCe0J7xr7lZSEbEBSkE11+mJVnAhdmrsZ5KZx6exS0Hn7HBH5wDspLtirkIZ8VS7Aat0SglJSDPrt4/YfqFooedYssFvmGuuJM5jge0+BynGYo/PPOvGdHHTW36D1A8fkfjj6UTCVZLXGgT/Bx2VzjlY0zNmXp087M=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVAP278MB917105.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(786006)(10070799003)(261223233116899003)(7416014)(376014)(19092799006)(1800799024)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(261021123027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 dbx0lyl63LqD1G+/8q3apRN78lbOfZ+IJQi7QK4Z6PYSj9r4MOMfHsMOVWz8J5bt3K0pIzlDbpkaoofYXzwACLawnsJZ5ml3mF0jN7tuhj3mqta1UxXKVN7nizaPTs1bK6PJQ9h8nPKFWRG+Fug/A1uYeP/yeU+yTNAvQ3/kSzW+4vqh/1PgG0iAku0xgpUuhRdD+0TvUK2eFX3j5UjMLf8k8nCAsPxUYvZwbDVJd5qcYsiE6Rqql4DQn7YLx59xVLDK3L8zI8t9K+2Q4YWdlCWnyYOLaQEAA7CFz0DXxC5wb1yc0K/QLzBdfkQF9Y6NnhJBYsVhSHO4gbcpIqP8yg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR5P278MB2020
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AM2PEPF00070CF9.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	f42f3b87-6bfc-4980-21cd-08df673bd69c
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|19092799006|1800799024|35042699022|7416014|14060799003|786006|376014|261223233116899003|82310400026|22082099003|18002099003|10067099003|261026121527099003|261021123027099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	b25u1rQuxYX+MWn0T0iIX5pWpwtK/M4ldheOR4ff4fz7XQEFSxAqg8nYW0tFP1prgBCfHyvV5cZ8KoA3pALEefCpsUSIHKw/w0FOmuKVhIqn/mE0QtWofOZtA4akAIR0RuskBDta1GCsqIBrrXTNFlydiz4XDybUEhVrZbdXqGDRahkj5smxdEf22DjaZFZIcSUiePEBhxbSIoDez79hxUvobSG+walZe91TKpmNDBAShYxwFOZkwMTYB1OU0mhDIDUUeum16zw1/FjuMsUO7wQUox8ZR2PWYPuMvoFF05k+CpNpuWDOHGmhy6O0OKlhDEoJMQDajynzXVF0qnosv0Ujcc4JtmRIYX3gB0eA7nkZwU83vkQJ3IhQc3FxuR+P0oQW56Su27/4PDIucYXt6DtG2psMUgy1bPDl+PCcFzh8GJOWMYWrRqa17DUtzEfe1Og9v386GX3aVoYP4v84VtM7wI01xrpZ8m1847iahoBe+SjMu/k8blIlppl4FriF4LfWE1btqwmThLe35/IXa261GLIzNI62+P3RK7DUrhXbVkkVW8pQW2KlMuoB9EBeexRv/u2VL4/Umpk5SgQCNVUwPh77isyP42TAA/xVMpK2+vijzQyjoKjtlWi9Qv3ZfA4bXMveTT09ebOcg7Vrojn6aW64yJyqHDAv8FISYJijzYZJuD9QTGesj//HB2QtICzsqQFE1jL4hiXPJJaO3g==
X-Forefront-Antispam-Report:
	CIP:20.208.138.155;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:mx3.crn.activeguard.cloud;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(19092799006)(1800799024)(35042699022)(7416014)(14060799003)(786006)(376014)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(261026121527099003)(261021123027099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VXa6iIG69xvl9cv3Bci/ueGEVca1aqiVxqxEPMhhH+FgcLCq9NuMMLqMW3PDaOi33q8CjYULgwY8Gu7T4DJbDDA6G3P5e9l6Tq84R23MOIR6XV2w8i2SLp7Ty/ooTOmkt5PtXlEOsN1DASRvh5V9mfDL67zjigO0ESMQuLVmvO5s/DjUc3K+12AW8LYiW6ydIez4xfy3SzZPClLwx2rF5Xigl1Vah/bx1P2aWk7BYCF9//tts1SPcGdadUF4E2TMdiQvX2FTtxaRmpjnOrDzQ74XARTN2l/BR89D9QsQ0E72j8ge2nbL75VYpQznwUAayTBiE5wSZCoijzsM8doX9Y5E9GntAH2+ZLHcd81jg/fSILKrC8G+ajqvJjmJVEP1eNGlkI880r1N5Y5Kqpq+Q4F/OCdhi/9dxYGMe1lCl9WLgqOlc/ox4vgpJyLB8hit
X-OriginatorOrg: cern.ch
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 12:44:43.8530
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ad0eee7-f94f-4c0c-7e17-08df673bd84a
X-MS-Exchange-CrossTenant-Id: c80d3499-4a40-4a8c-986e-abce017d6b19
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=c80d3499-4a40-4a8c-986e-abce017d6b19;Ip=[20.208.138.155];Helo=[mx3.crn.activeguard.cloud]
X-MS-Exchange-CrossTenant-AuthSource:
	AM2PEPF00070CF9.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR0P278MB1721

Thanks Bjorn,

Sorry for the delay!. I hadn't seen Sérgio's patch.

I tested the merged version (d23b4f82786d, pm8550 gpio8 / func1) on my 
Medion SPRCHRGD 14 S1 (X1E78100, BIOS 1.04, panel CSOT MNE007ZA3-2,
same EDID as in that thread), and it works here.
In fact brightness follows the requested level normally (not inverted).

For the record, on this unit the panel PWM can also be reached on pm8550 
gpio9 through the DTEST1 line (qcom,dtest = <0 0>, <0 0>, <0 0>,<1 1> 
and function "dtest1"),
which is what my patch used; gpio9 with func1 does not work. Since 
gpio8/func1 works, I don't think an incremental change is needed for the 
routing. Please drop my patch.

Thanks, and happy holidays!

   Cheers,
      Fer

