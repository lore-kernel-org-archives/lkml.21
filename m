Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796308651;
	b=0V6TvHC1v0n/mefBr1G/2SpleOg7WQ+vB0VWuXZNtcmnc3HhK7JHZq/QSVBC9lDaYOTt
	 HEScywiqM5Geh0YBaR/Wy+ovdSnni3huJmPh3UQ+8gcjW4BlvxowAJMb/p2TmFvbDVN0L
	 hegFEg57Gt21ftt62ol0l4PTTaP6StILTaNvZspXShbC/k3LpK61RYUX6v6aSZ3r+pkv8
	 znqlhWVuEBmpc8UwYpaIVNs5Qv6jW4ZWgDP3b9eDxOGcHZpOyyEJEV6AZHUNXg0Nz5+9f
	 4r1a1qmCWveyn/P6+qAXCJoi03J0F+K8n7VNbXzXlgZV2tUwSgYwk3Cf5ubitJPy2+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308651;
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
	bh=0aCoK6QLlN4yCWgmbnac0TtdjPScLuFpPTAzE+L1RHI=;
	b=FM1zrD3kmuSSaVDuE5zX//0KjqT7+nMlu/o7eR4cR5UgcIxDCPGnd8+LgN+W+n5rVqIm
	 iiXvfap87GkoPeafTkTb8DwY0Dpx6VlyEGIJM1esrRWgSdTV13BU1aByfFppHljAxFmg+
	 B8YEmEuQsku11kxF4wzbFcZZSE4TYPCjZcmH7GXhBxg7w/BuBSZy2ov+cNr9cbp/WL/W2
	 qBnIn6ZR0M1SIv5yroSnOju6lbqBPnZvBVHnRhSlFgqPvDBABwkYc2EYhP3W9lpdexxeE
	 rqTt8UUePdevTZJVqT1EN82UMFpNmtgnkXi/Ze0a68lZS29mdH6PGzge/nHiHr/TcYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=KBDdfxOA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.9
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010009.outbound.protection.outlook.com [52.101.69.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D70606A32D;
	Thu,  3 Dec 2026 14:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=KBDdfxOA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cOl1LA2lwwUClXDmWfK+y9eZSKO3SUWtzmq94iplNFAoMnlTpjV5I34Om9tBvhZ7nI7iQfi8YYOh9TWqgD2PuzqnccqZcJBaMJ8SDKOEY+u62IUnJUfAG7l3WPhcss37HFJD0ANq3hZGiyWyKj6vGBzG9K4dISOUz0ZCdRCTKxPUOO/UgHZRTZc2zwTYugfy/LQP4hOrGe/HSH5AAY8ndH90Sgd84a4SzcW9DakBb3mJaXl9qRQOU336nOOq0EAxx1/FPtFgtAImnneD3oBorQm6YfLQZ5JpV8NpNSBOAadtJcKxhU9PYARgNvBMZ2dGA791kqtXPHRXX5G1alBlkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0aCoK6QLlN4yCWgmbnac0TtdjPScLuFpPTAzE+L1RHI=;
 b=u19RR8/M/893U66L2CjAfHn2dP2Pf7EwItpoWXYReoEuRk2WoiUkW73xLHdwnouwm52uWCMCw1/PVD5YtXCHk+rDWOWQPSy3n7KUFu08ko0hxJp5rx3Hl67cp1/ib4BaxcNHQg2LXsZz/yq9qe6uM/eTxUcm/46Y5Lhtjl7Od39gFkNpwqLpmo5vECJNZEDclD5acm25/i8L9pHe+4EQVQHXMAfBRJXL3EgRDSvDVWyUOeOflUrQXCTTUpdUDTf9mapbTpp/AXkc7s5wiBMScpQjdp5m9YPFfUdI6oGioD1WgxrMuamoc0PTOLudmAav9PnTY+q2xMY8Mvkk0xF1ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=posteo.net smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0aCoK6QLlN4yCWgmbnac0TtdjPScLuFpPTAzE+L1RHI=;
 b=KBDdfxOAY9mxRT+khaPdGp0NQKIV670V/txh05CMp4oOD6y3NuPprNu8+UyJDAg0PuD+8ege75cSlo/7NqyjZG7dT1EGmsnGgitb/BtsCj4WaXGw0Gua79aGKTyWlW4oNM8s4CClsgxWLy9vUtGuu5gIqRmBtuwyNZeETInf0TgIt+/qBHfCOBwwjCwM0/wxMYo7BEjLZY3oimNtnzUFV3ySKFNQ0uZh4yb7CeKHpaeSKW2Q2kuRiCG5jxvstJ1vJWXDqdonWALG6ZTp69RDTHwecklea5fKIijuiGQoXX//DGkAaTV0+sqF0PSD53yMJyWI0Y7zZwyIkjRcm2CHMw==
Received: from PAZP264CA0051.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1fc::11)
 by GV2PR10MB9822.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:308::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 14:37:22 +0000
Received: from MAD0EPF000008C2.eurprd05.prod.outlook.com
 (2603:10a6:102:1fc:cafe::46) by PAZP264CA0051.outlook.office365.com
 (2603:10a6:102:1fc::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 14:37:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C2.mail.protection.outlook.com (10.167.241.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Thu, 3 Dec 2026 14:37:21 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 15:38:27 +0100
Received: from [10.48.86.79] (10.48.86.79) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 15:37:20 +0100
Message-ID: <ca3099ab-e1b7-49f9-9919-d54f2e78d83f@foss.st.com>
Date: Thu, 3 Dec 2026 15:37:18 +0100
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
Subject: Re: [PATCH v2] arm64: dts: st: add thermal zones on stm32mp251
To: Mateusz Nowicki <mateusz.nowicki@posteo.net>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Valentin Caron
	<valentin.caron@foss.st.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	<devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261009093709.19907-1-mateusz.nowicki@posteo.net>
Content-Language: en-US
From: Alexandre TORGUE <alexandre.torgue@foss.st.com>
In-Reply-To: <20261009093709.19907-1-mateusz.nowicki@posteo.net>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C2:EE_|GV2PR10MB9822:EE_
X-MS-Office365-Filtering-Correlation-Id: cb470a77-5138-42c0-c20c-08df514af075
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|56012099006|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261026121527099003|261026140227099003|261021121427099003|10067099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	6x2a7igdWDIqoVUvrMADvgdptimecan/OrhT+qp54RPY/us8uYWAiYxuVna75joK4el5oAE4fs1VY2KqJbLH5tgkx1lXRmNgiXSS+DorHR8Fb9RxzGXz1pMjRE93tHLGoxe2VrBeLqs401eRD4D9th1USV8B+1s9omYmI62U+MpYIJM/HwziFKEzrGHG2U3ZGfldKUvUTF5Rdm1v7qukA+C1PPIjc1cqBXUkwuwsZZ3yJntfyhMcZ5pUVADNuiJXG+I9Gz4ZvEN3kEoehsB+OqS3vrGovsFF2rMerf31OKXXG1Z/WL7xZMuJRW6lypnTFsjg1yR021w3gvvJAiui+3gPLvNT3Kp5DKFjHwab4o8MYzqy7dWJlE9M3wrLI6XslJuyrovB7L2pBaYvmhscoaN023HufEIQnXpm3KMB6YBvCU92e4R98qw+6N9HeCkySqhZvnDpzK1d0KejjU2HVuXV6Xo3F96qA/cDNVHuG8CiI8Bj5etkMegdebH8gGJ1y2zanqG8PBOc95yk6Wb1RBcUxgYQeLbaeYDvWDwpPpMDPadJpOFZhzPX3XL99XYPnNsGjvWIx24p+/XMsoLrGpj8reZgareK3UoQfMGLSlTrRI2TeCERvcpyFHEnCuwKinQMbm868lFrp1RjjS4nCingBRHlhD6hFPIfsriH2Fc=
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261021121427099003)(10067099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	eBD0mRmCuyBtAWX9o33nGxmAQG+I+s1KTphrqaDLQoDZJXciYP3UuE/w7QwmfNoZW+9MfNbtW4rONxatlSGHFjnVUs1oQsnYW9HL9ZEYfm+Jza09SXeXS7OvV/xYhiU9qZqK63io3XRYpj5Nz5qaRsSzPvxEpoU9J+Z1eecs8ZYMdzdL2Gx1BQu3Rpdmvcb0xc0VqrJJLZx9En+SzyHXlOYLEM6PlM00K2ssSLPcZ/ZOHJ0m4q/YU8XGeu1fk5DUrqJw7MwriRhrZVhcRmW2JeeRGjTJPgUryvleva8j/WHy2H9bjhO3KgX8mgeGjCJvYYrv9BdKbjWXA0hVqbWWfQOxMbl4Zc4Azz7bS48L8CjK4DqO4KOtYEOi8zPsax0sGLmQSuMpt3k1pUAOFqG+2atWsRRh/OnRX5BDZvpnU6FfGAv24Rgk3XZN90SKjV6Y
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:37:21.2510
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cb470a77-5138-42c0-c20c-08df514af075
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C2.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB9822

Hi

On 10/9/26 11:37, Mateusz Nowicki wrote:
> Add a CPU and a SoC thermal zone for the two DTS sensors. The sensors
> have no interrupt, so both zones are polled.
> 
> Each zone has a critical trip point at 122 C (Tj max 125 C minus
> 3 C sensor tolerance).
> 
> Signed-off-by: Mateusz Nowicki <mateusz.nowicki@posteo.net>
> ---
> Changes in v2:
> - Set critical trip to 122 C with 1 C hysteresis (Tj max minus sensor
>    tolerance), as suggested by Patrick
> - Add polling-delay-passive, the sensors have no interrupt
> 
> Link to v1: https://lore.kernel.org/r/20261004121200.64034-1-mateusz.nowicki@posteo.net/
> 
>   arch/arm64/boot/dts/st/stm32mp251.dtsi | 30 ++++++++++++++++++++++++++
>   1 file changed, 30 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/st/stm32mp251.dtsi b/arch/arm64/boot/dts/st/stm32mp251.dtsi
> index b624f998b87c..da75e02f7c8f 100644
> --- a/arch/arm64/boot/dts/st/stm32mp251.dtsi
> +++ b/arch/arm64/boot/dts/st/stm32mp251.dtsi
> @@ -158,6 +158,36 @@ RET_PD: power-domain-retention {
>   		};
>   	};
>   
> +	thermal-zones {
> +		cpu-thermal {
> +			polling-delay-passive = <250>;
> +			polling-delay = <1000>;
> +			thermal-sensors = <&dts 1>;
> +
> +			trips {
> +				cpu-crit {
> +					temperature = <122000>;
> +					hysteresis = <1000>;
> +					type = "critical";
> +				};
> +			};
> +		};
> +
> +		soc-thermal {
> +			polling-delay-passive = <250>;
> +			polling-delay = <1000>;
> +			thermal-sensors = <&dts 0>;
> +
> +			trips {
> +				soc-crit {
> +					temperature = <122000>;
> +					hysteresis = <1000>;
> +					type = "critical";
> +				};
> +			};
> +		};
> +	};
> +
>   	timer {
>   		compatible = "arm,armv8-timer";
>   		interrupt-parent = <&intc>;
> 
> base-commit: f831584128ac2a36fb4fa62fe106793d08c2dbf1

Applied on stm32-next.

regards
Alex
