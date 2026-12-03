Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315518;
	b=ssJUoiQQgIRs1P5dZhfTaQMCZ2nSOVau4P+/3AmT98cEDMeh7/tubin0lG0XVrT+2zPL
	 QOHh935XbM2mZM4dlNnzOtU/Llen+9GqPLtO/HA/50VM9TfwfwodEKDJgNVvAZWpfBHj1
	 R8Vh0gxHw2k8pd7FhJj/8ylQChdVkbdGWdPTd0D5UkH85gmH8K75FDoiAp0UvyfagezOi
	 ynIIIQ6qD+hR/b8WhC7P4fPsjeXqVEml8N4kVjxt4FauSq0CMDNS0PStIR0eBYOIQD3gF
	 r18qwTq7e+++gqddRaRDaQG0Sr/qE5dJfG5h8wSZLmBZ3LuXVxfTnjrjBEc7LvJoyCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315518;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=fzsq370Ztd9RSwRt53ObOPkM/vyXyicMuqV7oFX/FGg=;
	b=kdTFslYJhsVZ82hyq2fFvN3MvNR2LmcAmBYtTRkPrMyUkPQB609CcKsd8JyZ6jtF5QCd
	 X8IPE2gzBjAcAq78lgiL0rDJPfTtMvN3O0j4VMjB4prPdrTU19J0tQO+fi5NvEBzkZrYb
	 BzBZ1Sjc0Mp5a/nYcXsMTHNPGiwAo8azzb0GmmMHypg0XAmnbWBBRqadud0wP9aasev/P
	 YOzCdjr5R+IKZnFEqglx/mAhVvK2TpiNYh+ZJhTJmu6csAt6flkpvGnC11fw8879JEW8F
	 WbcC2LCzMejVKG73x0cnHgMQCThKGsjrhLtNWwNArpxnuRQRb/vy6RwyvK6yzahVagQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=bqOS5frm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.11
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013011.outbound.protection.outlook.com [40.107.159.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7AA606A337;
	Thu,  3 Dec 2026 16:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE7AA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=bqOS5frm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EAdP5rRMfpn1+xD+A8bCcKRr7uwctgCFKppvnTUS3FIxsiUJlypDnji3r9ah/aUEFiP9bMiRwmLaT7xLk6EG0e6UAw/GrOMNsb9y7pZV+rsFRsNBUz4mlXFz1Yf+fer8Kb6CLjsex+T7bO1Ry0EfkNjeoULaG/vxV3kt4oRrwZInAnMNs3Mtv2iISKW5F+yxXu/RA0gDlZeqeRY5Z9PuxcLbI7mSHtYGCYsBwbCg905yY4teLqZUgTgsop3ofEKO3y4G1qydUlJcCmfZrosvMnt+2MYf2olN1MtWytFw7fBb7ORnYJ9kRWIUeltwRroEPLdGBcG2/SFuB5L1jngdfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fzsq370Ztd9RSwRt53ObOPkM/vyXyicMuqV7oFX/FGg=;
 b=Irgn1XflRPdbV5pekggohZCbk9zSg0G3MB4KTNTdb9kfaS1igqXr0ub8rAug1tVHaTkyOFMAaFNJF6BwA+GEeFqPNfKHOR2Mee4bWdKFP2X5Nba/+avKbjBTbQQf1s7vNHs396ZaT2yRkVb62d/IWa/CTpI5ev+rw2cFjttdXduVLl7Na8UzUT1bsft9UJN9ivh83n81lrNS+rmZJvylV4pDjs3hv3Lb3aDYwsmF2VYJjCUU9pXkykLGXJcJY1/jHNETgtjfKwyhzX9dJx9U1Lg4KnDeiVBzGtER2PyL11hFjeL172QEejs3ny2ScM2Vmx8zzQd3Ff7UVPwjvt2O0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fzsq370Ztd9RSwRt53ObOPkM/vyXyicMuqV7oFX/FGg=;
 b=bqOS5frmFPd/LwmdkSTf3b5sIml2QLx7c3K6GsdJaLGI3H1KzPnUcz1JFSSYVGSmoCq6h0SDVeluab7jqNYGX+qPLOaHGXT3Bg2bkXIUjrwUOwzOjgRHBDl7QxINktynyHdfGbFKbzdVdUIEfOivCZFm2c4SvaG6vYl/Y65dD+sLhQE3ReSLE7j+KUD7ikjeDMPUGfHopx++OPy0zpCwKFHJnRQdQmOOtMDX3cDjos1wrecYd0sdlmi2IE7FLBl7OX9W3E/FNcA/fdYhHE0tqbqsUrUNBHYQj0Zu70VSwVhGBDD+WEtpX/a0XALBcygPQq4qOn8KvxX0wJoU//a1Gg==
Received: from AS9PR05CA0010.eurprd05.prod.outlook.com (2603:10a6:20b:488::15)
 by DB8PR10MB3132.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:fa::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 16:31:54 +0000
Received: from AMS1EPF0000009C.eurprd02.prod.outlook.com
 (2603:10a6:20b:488:cafe::8c) by AS9PR05CA0010.outlook.office365.com
 (2603:10a6:20b:488::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 16:31:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF0000009C.mail.protection.outlook.com (10.167.242.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 16:31:53 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 17:33:13 +0100
Received: from [10.48.86.79] (10.48.86.79) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 17:31:52 +0100
Message-ID: <7d34d95b-7714-42ee-b61f-8eaf34b73946@foss.st.com>
Date: Thu, 3 Dec 2026 17:31:51 +0100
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
Subject: Re: [PATCH 0/3] arm64: dts: st: add gpio-delay for imx335 sensor
 control on stm32mp2x
To: Alain Volmat <alain.volmat@foss.st.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>
CC: <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261116-stm32mp-imx335-fix-v1-0-01f538260f00@foss.st.com>
Content-Language: en-US
From: Alexandre TORGUE <alexandre.torgue@foss.st.com>
In-Reply-To: <20261116-stm32mp-imx335-fix-v1-0-01f538260f00@foss.st.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF0000009C:EE_|DB8PR10MB3132:EE_
X-MS-Office365-Filtering-Correlation-Id: 266d4bd1-ac8a-4ff6-0f0e-08df515af0b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	vXwHJ1FMb0PdbNyZgmLsJeYJaRjsluuVcb/1vRZ2Xa0e6yEChUi15NGOilL7EqHJNW1VbuTRaVUjL5rh20lciZ5sdlPo78lbu3NZadGamPJevC1nIXaftEC6vLEn/6S5643gBica8NrQ2NIOVdROHeOM7sRcU9TKrMKq2bIoXjyn/jVnw+IGfOUGviZlP0Ri+FN9CSk1qyIQsiEkUEhqa3Ke/t7TYZBcauMalK2nHtD99XgHKjvTrv7WoGICPSTvVqaN6rqawBjorfUKc+EHlVPvZohygbfNMqrkNJ9dIhuF7DrGwmr3noSmoD8KC5svtE/2gFQ1Mm4DoG2xWnhR92+ZPGARfp6B93Pbx5ofSZGgXfVv59vJpH9PdzAxVgZGOYIUlxqjYy30lQpI17D0foHUKD555H6HdXGRsEXIyPuvTjK3X6zWjXqnD7uMal1/pmpzydSF/tux+81bPBWVjYO/gZz/vDbXhNfloQx5y7ZMI3/D2F65BViE7Yjy/jm6Tx/6bDwZF8iYKrl7SEI+mIElh/+RwhE+u/FGOAB6nE/fXhctGoR8bsb9/Ak4G2q3MOMxjJb+RCOpv4x8Iy6wjVDsJN+GmX6sn20laOrUnXHvdVleKXnTh0tjuRw9f01S8GMnAEejBEJbJ/H8WawiRPUnRSTaT2op30Qrfq68tWB0jVu0T5er0XIXYI+E6LVC7TJEY2gMy8fXs/ss2YEauw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Od4CgoIt/0vBfx98EggAEaMBqa9UYRmHT1MOw8C8/ITaXHBBiR87ei5sCxx3+0Qdfur3AG6bUm6F4IWStnJJNxZlpKvYmEpkVtwnjH1BObsBPnStH55Qx+OWeUa8njBsKjUywbTZKxIdDjsHAfC7+UYAB8B1E/wm+IbnCV6fpvS5j07P7MKdThQEF6/sioAAdy3jCVZOKeklaloBc9dnX6bnKbcYAekNvPkLGYgn6dFUr1+JVXMlH6FNGtgfBrbJdg6q0I6bNF3AUoovgKpp/ER58jYWwFb1FAz7//ntRQgqtXeGrNFQa3QaSXKzjPR2Q+5EsUj10EmxYI6quIsq1Z/zffTHfBgzk3J7jQhYYPQz1P1GOIs8Yb0XQ52pGFhcCcfQ/47izR8fRl4eytYa/sf2jWBc4L/Km644tVAvgfuFBMR7NXh/lfsmW1+oApBc
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:31:53.6389
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 266d4bd1-ac8a-4ff6-0f0e-08df515af0b6
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF0000009C.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3132

Salut Alain

On 11/16/26 11:31, Alain Volmat wrote:
> The IMX335 sensor used on stm32mp2x boards has its reset line connected
> to an RC, leading to the need for an additional delay when controlling
> the sensor.
> Add a gpio-delay node for this reset line in order to cop with that.
> 
> Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
> ---
> Alain Volmat (3):
>        arm64: dts: st: add delay on imx335 reset gpio on stm32mp257f-dk
>        arm64: dts: st: add delay on imx335 reset gpio on stm32mp257f-ev1
>        arm64: dts: st: add delay on imx335 reset gpio on stm32mp235f-dk
> 
>   arch/arm64/boot/dts/st/stm32mp235f-dk.dts  | 9 ++++++++-
>   arch/arm64/boot/dts/st/stm32mp257f-dk.dts  | 9 ++++++++-
>   arch/arm64/boot/dts/st/stm32mp257f-ev1.dts | 9 ++++++++-
>   3 files changed, 24 insertions(+), 3 deletions(-)
> ---
> base-commit: 3cebbcae3ae383e63f62cd033a2b14a9140e0eb9
> change-id: 20261112-stm32mp-imx335-fix-e3ec6c41486d
> 
> Best regards,
> --
> Alain Volmat <alain.volmat@foss.st.com>
> 

Applied on stm32-next.

Regards
Alex
