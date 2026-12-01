Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.97
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796106405;
	b=ZyIVjnwxU5tZsHj8ncLSSUoclGZsM9mWftLqhC4ppGS/hPV8MUPSufSYmPqBJpORX082
	 QI2I3Z/Ge50yd+Z7wNewoNKpMI3uWa8QmzFYd3S7p2vPkY/D555WOecTGtzwo0CnodGHd
	 SmdNFuJjtyNJGTsrSU5P8/rlRCZI4uiCW2C1+Whc2V4mJ+DzkCLWCTK7G1F9KYIbxx6TS
	 Q40YLJCxMX5Cw4KkRfRoNkdMndtJP9MVyDod2xTRBprf9F2Ygs9/GlKruLUVMfm9C4QXl
	 Q29OiEVlWxW05UIlwi3nOyPymf8YmmkDlz6Nt1bXfcNNys7InR5gNlk8Bj2dHFiBfaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106405;
	h=DMARC-Filter:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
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
	bh=nhHQrkZmO55fTpX7Wbly8JCRGHs1c2OYVpFwKQmUTxA=;
	b=vbg211qUpZJYNbCMm1JC2Hb0+yX0zgz1OnUiumfcRtv1TvRsYtVSNhb+t8oVhlAXWrO+
	 OXDv31j6Jyumd0QnZ7u9USJyjYvcvQeeASA/AcDvrsYqvXcWI3OYVuGOUXBa8qh8Oi7yA
	 Eg9EH/j2v3snqSN3klYMwuriinofrOn/bR30kFpq/oLNiBZVkoRPxooF5N+0G8EyGQUEI
	 gm7uj1TMYbtA967MMbL1VgOxtgUXYnLY/GqIomXF5cUX14FI1h4hRxp+uClRZuakjVt/S
	 3U2aTUc9hCQ1C0W3xkYXfD64asNPuiKnR4drfV7bSYc44lqd8OG5PR/jK6wcEJOMhQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.97
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022097.outbound.protection.outlook.com [52.101.126.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F9A606A320;
	Tue,  1 Dec 2026 06:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96F9A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rWmKS0eOv24rVHH6e0H27nQYtLjTONjiJ7pM8z7r2nEKnE6Aoa/mKkmIKXwcSCdgFiAi9MhJTMDz+HvlFvGmWsBaSWCRTvWnVFHr1HLevKy/i7cqFz3wVNgJUM5AH69z3hnY2PJYw6R3jquCx6EB9OMnsRapz+aS1nvfUbkHOBAMsyXbBrhdmffClJuC5PlmfNrVrkADBwv/XjuSCXGsNZXZFIUPbh3gxlfIAgRGkFRyIV1WpJeDktGuG1QDgCSdRqsS8rY6oruVxozAfNC+ETyAuoXJZ418/1b1CwiNBQpZ6+JjJWidmjSWgB37KppbmzJX+VcKT5gngEn0T4UorA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nhHQrkZmO55fTpX7Wbly8JCRGHs1c2OYVpFwKQmUTxA=;
 b=Z5VsKgrlOCUGoIXg1c52aXCk6MFHLDjakU0H2TDoL2X/4LRpuJCqc6xMrKckST+wzFEFSEOpxSvnjXSMOp3zLIsoMtZqe8ntn76YiwhsWYzWxk/yT5Zj5/a37s9hCg6WQYYPNBi3EUK000JXpsZkOZDnrtMvnrH1emaPu6fZmhyCWtkdc5wDyeqVSYsex3Szpq+Ofhl6bGHoOMf+cdZetIqMHFDZwWTsE+kC0+sF+MFnUCCqzdHXSYI9rE/mT/dY33fQ+prfUMV+yAVFBzOs4Ezs42Nsxcqd1YFowSn3l7GbbZyo5MCQ9rmW8KGkkQDZtuDZ9PsEQi9+ZC6lC3mydg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SI1PR02CA0016.apcprd02.prod.outlook.com (2603:1096:4:1f4::17)
 by KUXPR06MB9011.apcprd06.prod.outlook.com (2603:1096:d10:67::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.8; Tue, 1 Dec 2026
 06:26:39 +0000
Received: from OSA0EPF000000C9.apcprd02.prod.outlook.com
 (2603:1096:4:1f4:cafe::19) by SI1PR02CA0016.outlook.office365.com
 (2603:1096:4:1f4::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 06:26:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 OSA0EPF000000C9.mail.protection.outlook.com (10.167.240.55) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 06:26:38 +0000
Received: from gary-System-Product-Name (unknown [172.16.66.27])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id B08BD427EFD4;
	Tue,  1 Dec 2026 14:26:37 +0800 (CST)
Date: Tue, 1 Dec 2026 14:26:36 +0800
From: Gary Yang <gary.yang@cixtech.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	fugang.duan@cixtech.com, Luo.Liu@cixtech.com,
	cix-kernel-upstream@cixtech.com, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
Message-ID: <aw5onCnHUMBH0ZFy@gary-System-Product-Name>
References: <20261201051629.3862739-1-gary.yang@cixtech.com>
 <20261201051629.3862739-2-gary.yang@cixtech.com>
 <16cdba69-e29c-44b0-a20a-ae7bb7060cbb@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <16cdba69-e29c-44b0-a20a-ae7bb7060cbb@kernel.org>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSA0EPF000000C9:EE_|KUXPR06MB9011:EE_
X-MS-Office365-Filtering-Correlation-Id: 557b8f91-0c36-4361-fafc-08df4f740ea5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|376014|1800799024|23010399003|82310400026|10067099003|56012099006|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	41079jM8lt2oR5u8SfCT8ynD0jlBy5xFCun9I/vcZM3fLKHQMsrs8JSkIxlakEgwcnDtXjR5+1bo3eDJnk8f+O9yXuoizgoTQgRc4o028bT2eWE2N8e+sEYwYP26zbKABUMT5Y7AmvOadWOu6gPl+6tnkHuMGdq0FU4i/OwvkMS+sDXlNhWZSJ0J4X0p27Gp9yqLvuQj+BsoSb6QiKxt+RVfNQkfjH8QfoNsAmylv6uiiKZ3eOj8fvYFPKgGca8ltOSsYQLseTJVYBiQUGqk6THjBnfZaE11GV6g2p6pPVMHcQaDOMzicgtetMjwy/t6v1NTAbBbz6oQKfHgIMPfkgM9JQnJYGrtEm5Cxz4JZPmXcedHMT82jHs5dYpD8QhmVbi7473KBNtwnEmYMIPoArNL2mzKXEu5WoESy2Gly5XpKv4/JkqJNW3IbNAWptALUrHp2BkAFfG1nCpDl4uhu98lwGujhT+Yl2p7aJB+3usHU+hRE8JZ4gQU9vYJyh/MkzOzpqA2L9WpBJBbqniDuhsRkCEc0aPIHl/ctuy3Si2xpk9YNoHIkT+59BOk9usjqDax9Ky/IvGlkJribfhPIUdL37c236wqBrkcG65qxZpc6Vr01fxMa3Bqjj2XKYLf+q84oZqUQlF0OMG31yIU/0aALP0XXELOx3xd9mfhOycmsOAJB/h5FZJzJgVlrSIu7Rcesfk7SbWr6bxRNQ0bJA==
X-Forefront-Antispam-Report:
	CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(1800799024)(23010399003)(82310400026)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	SuB2hx3Sso8qdPOBZa89jnV7ATKpnjMMjfKXLmzoJPVEezo1Wd5aqC+5CpC3ZmYe0fNPDrNwAHhg/xRqB9cg7ibCU2w+02P3fH7XKhWI/AI5Zle87LHF7qEPuGsFto6E/a7btM4tKgWw3/tE1K9akktlU6M6x4lWG1UMM1kK/d4XrY1S6ctr1MMO0/gDSaNPbwbUMhOlv2Vgf574CnRA5fSyz1sAHE8Y5Px96+7NLOecbpxz8EtcV2o4gENp4lrutV+wRHAdq7JkvXkiNnZ6pgtFGyjov+EvV1/gUslBtsmrf/duCRStrrm7jqjZAUqXjrgxHpcQ2gLbdUcYrO10LBnFp5WXQdCkwFx7kt246kTtSb8CTONHo2bEUnvPocXQLj3kfV1gIltmm3ftdo1EKzQrYGAk/4xKWNdEx7zxtaIW0hAJFmO+Tzxc4vs+aUrV
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:26:38.8365
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 557b8f91-0c36-4361-fafc-08df4f740ea5
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource:
	OSA0EPF000000C9.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR06MB9011

On 2026-12-01 06:53, Krzysztof Kozlowski wrote:

hi Krzysztof:

I'm glad to see your comments!

> EXTERNAL EMAIL
> 
> On 01/12/2026 06:16, Gary Yang wrote:
> > Document the USB/DP combo PHY of the CIX Sky1 SoC. One PHY instance
> > provides one SuperSpeedPlus USB lane and up to four DisplayPort lanes of
> > a USB Type-C port; consumers select the part they need with a PHY type
> > cell, using PHY_TYPE_USB3 or PHY_TYPE_DP.
> >
> 
> I was just reviewing v5 and then I see v6. slow down and allow people to
> review your code.
> 

Since sashiko was introduced, I’ve been unsure how to handle its comments
properly. I worry it will keep commenting indefinitely, but also that
ignoring its comments means my patches won’t get reviewed promptly. I’ve
read the sashiko docs but found no official kernel community guidance on this. 
Please bear with me if I’ve done anything wrong, thanks.

Best Regards
Gary

> Best regards,
> Krzysztof
> 
