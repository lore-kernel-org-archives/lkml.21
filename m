Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373124;
	b=jYxQOB1Tsh7Hvb/r6lr3MwBcWyMLW2GDhIBNjrm3wGmw/EYeZySLLTZV81Yn5zxI6vGS
	 9bTGZpfDU5HPS0GgKKJcdusCU08695794kvBpmhjnEbta99d+2WrL+B2K1Dgaw2Xx4spg
	 jzKHodP8NqPS+KcZ5vutUqos/ZMnOcwyRg3j6Kj/a2Q9LfPnHA2KhykEyB1Sl+/wAeQix
	 mzweO0Nv0s2ISFH0gpFU8BTZKCqsIM9KXOoe8EvC54nMWE8G6xnFH3G5TuefcxVzPquiD
	 ngMOn022SnA2o5gwaczGqdigtxKU18RK3lJjGqqS362CA81R+7yTfZuSRK0UCAwMDtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373124;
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
	bh=esNrt1OPrP+fC2HIyeXl8Ftapu5h3um5JIcDIAOl0j8=;
	b=DjUZlwqAWg8J/5Edvw9KwkxX0bvxI+ZyS8L+EWaShKz6gsdGlDEmEXvnAaeQaFpAeB8M
	 3xabE/8HiQt1+GNYaxOhu6SYG/SmfbKxIuPwok8k6G48U6TCllVLyTDZKeocdufRDlH0Q
	 fN2YDqjP67pBLj0e3b+VIYoyzGMUThxt1+1L/X89H56rOSNL9I0m+bgvDf6bIuqg8+gy/
	 sc4nzBhAQEFNSWarBbxwl3WGBuVdCZNv38UxgcCekO2BxFrzPiRI0ZBGqPJ9FrFNcO6ZP
	 aCtPkdYPYPgy1LcXRJf2PGsuNd8731HK6CEfAIPAukOe8QH1baUrVU4htQeSRhwpVZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gLKCDcu9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.26
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013026.outbound.protection.outlook.com [40.107.159.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882E6606A322;
	Fri,  4 Dec 2026 08:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gLKCDcu9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ePwpiswSDlNYTJ8YwsbSHHt5gT8qn/BjHstXyaw667H4k5Lm5jymC1zNFzUKlkpYq+dDH9BJV4Hprj9awGmjnlNmZ2GXDcNQWcYb96aG0XJT2FP52XYVOoRNgCHlDMhWkW83qR2ny0MHhMCbTD7K0/0TFKnM0Ii3gizG/JfykJ75nMMfJkzgCn3pCM05Ox6RakSJcBH83r/xFXkpTjwuB5yc33oZv7h5pJ4tgq2xUwTan5Qu9Tu01t7KfOsK8Ixev+gm7gvEBtssCc+TChLairQA8QkH7ykRIpijqmgU8Fn/2fPqQqMjgJZ0Y/rZUgg6SPYLZ3q3MnARnx9WMY6tqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=esNrt1OPrP+fC2HIyeXl8Ftapu5h3um5JIcDIAOl0j8=;
 b=ggrTn7p0QLBDHX/Ij7jpHyn3JPADEjcIcNBQ8Q5Rn7owNhNUjgVvo9n33wpgd84/3Jac2HXjsdGbus3dnmiUdEynp973Y/U3j+F4NvhxyUKVsXL5zbH4JtNpk+pi44utACSMXalYg5T8ohHohoggyHLrSj5OdmPcRSxQ4QGLhLX1Erycu+MQf0P7zh72WtZ1RlUP457OJVT9rD500LeiU6iWZvzQ5n8Ko36VhZwLL0fGLd9iK7FRXAT1I4lHgU5yL+X90qFtuW+paF6vYcSJBN5OD9EOffdayy6/ht+WTMbOUDpz1OdzhgG27h3dQazfmF1AgLjTaLXjdEhYiA1Ykg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=esNrt1OPrP+fC2HIyeXl8Ftapu5h3um5JIcDIAOl0j8=;
 b=gLKCDcu9l3c1O0UCJelVBMDBrSftOMSkblSHQhZsklN43oR7rfwDbqZWP9/bB56cVYLH/1mLjEIkaYkOhl9O4G1+QTB3NUg4jHPDcpCQ7cX3/YQ4JRMKjoDwrCoWGY3vMb+RXRBRV1Y5cgg0bIVFsv0vRAEdXBjF6Uh3GwdrUCSyC0xaU3cUXN5AYYgB9hHIDs5CniQMge30q+kQ7hTe/oqhYYBpLU/rLZMZRO+b2pR0dFaABUPg89/cGaslJQnBVL6FhVrWpkY2I3JP4wVgM1St7DhLmaXZgoirA39GFgIN3t66ek5H0yGsE/JuVRU0ZeDcVBXOpJ1XxuMs+citmg==
Received: from DUZP191CA0042.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:4f8::6) by
 AS4PR10MB5318.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:4b8::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 08:31:54 +0000
Received: from DB1PEPF000509E7.eurprd03.prod.outlook.com
 (2603:10a6:10:4f8:cafe::97) by DUZP191CA0042.outlook.office365.com
 (2603:10a6:10:4f8::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 08:31:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509E7.mail.protection.outlook.com (10.167.242.57) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 08:31:53 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 09:33:14 +0100
Received: from [10.48.86.79] (10.48.86.79) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 09:31:52 +0100
Message-ID: <3538e97e-ec11-4dbe-96e4-3fce6b7c58fa@foss.st.com>
Date: Fri, 4 Dec 2026 09:31:52 +0100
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
Subject: Re: [PATCH] arm64: dts: st: add optee interrupt on stm32mp211
To: <gabriel.fernandez@foss.st.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>
CC: <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261008080738.21355-1-gabriel.fernandez@foss.st.com>
Content-Language: en-US
From: Alexandre TORGUE <alexandre.torgue@foss.st.com>
In-Reply-To: <20261008080738.21355-1-gabriel.fernandez@foss.st.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E7:EE_|AS4PR10MB5318:EE_
X-MS-Office365-Filtering-Correlation-Id: d7638005-e2ba-4706-53ea-08df51e10d37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|56012099006|261102123227099003|10067099003|261021121427099003|22082099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	cQJ8joabiVa4UarJ2AWZd+59IxNPo9bKaPXxmYSLNrN2Dzn5qAxpYVlg4pHm5dsGAHDy/lQjtUJVJlTgVktUjTOvf6mxKEzmiFN/fE2lSydxmqYoCxN2yWO2UegcE98cv5nbz5lVH3L9MYCYAlyNwDZY3PUGhlrs1k6jh8Gw4Or7KT+jR1w0/iAQtVb4VPTmt4rOxFoU96y/JQ7Vi0AYvsPaVJfJiSmfZrz56W6EuhbSenD+rJICSlInVUOmFhZCMrM7gaLNQ2cXKm5OyEsZ1QKO3I+7HcDMxAxCRFr61uUllTnubhM5hVb01Z0JNLK5eEk/AFkkc187ExU0RmiLXHijdtHmx+co3v3NxBPzG/OZu6m6e7P1MrINAYQGffHlUQa/ex2UjJ0K/dBfJuD1dnjUX9m80LvV0FPxyq9/FYzOOetjG6ESuJdNbwZy1eEsx8zDKn80/EtD2tx6e5iCZfx848nGGE26i5kLQGTxElGbSSZpHPZjM9pgP1G2ouk1sqweRYiyGpAiqJCcxLLpkQ77JBOHxHtY6omb5ULBduYKGLmFy9iAy3nypxxY0tXKAgk1k3mvvO6si+eS7Uy2re/zLfQ3+b3QV03sAwqqXuQB9jwTnhHXEvYMNOdq+FlAiUNOwKH0VLD9Z6gDDQKLZqyh3C16ESFEQcUG9+eOG+1kqh/DKK4NcrtMpbcOFk7T3jYgkOUeJCtMJegoBqA8Ww==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(56012099006)(261102123227099003)(10067099003)(261021121427099003)(22082099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xJPXg1vGUniF37mVQ4VNti26qFmApE5x0p4PPtY1BqmjTww8y6X0ysb4XKWP6SY60sd3jWm6qWTxSO1N1N5T6HNdnQItSJqZRd5DugT/Mje5P40pDtn5mpNSjHjqKz67SU05o4W7+JUrM/QoOxhb1K+8jxJZCYCk190xHkfoBH3qRGB54p83IMIifGErJeYVe/2w7tyP8UgqR7eaElHj/uuBnOzdNZXrk+Krca7XUOOr1s0h/7QF7o2hWRl8yjW5NiqfrEhXSdy8A9cdMnEo95itdnrNE2u7sT920hqwNdjGlomyPv4e0AFKqVPR0+CQOb7PD2cZmW4H41phnqjIAvcidOQgaaG2KaVkzFUTRhmXBza081dIy/qzBqZ4gnogHaTlz3RcdueA1W+U7Wtp3p5P9gtP1+ZJyVCoqundh6NrhJO0+rYAmEqFRB5K/EuL
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:31:53.9991
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d7638005-e2ba-4706-53ea-08df51e10d37
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509E7.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5318

Hi Gabi

On 10/8/26 10:07, gabriel.fernandez@foss.st.com wrote:
> From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> 
> Describe the secure-world notification interrupt of the OP-TEE node
> by adding interrupt-parent and interrupts properties.
> OP-TEE uses the GIC PPI 15 (level low) as asynchronous notification
> to the non-secure OS.
> 
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> ---
>   arch/arm64/boot/dts/st/stm32mp211.dtsi | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/st/stm32mp211.dtsi b/arch/arm64/boot/dts/st/stm32mp211.dtsi
> index 4bfd58b26b51..11929bf00ecd 100644
> --- a/arch/arm64/boot/dts/st/stm32mp211.dtsi
> +++ b/arch/arm64/boot/dts/st/stm32mp211.dtsi
> @@ -50,6 +50,8 @@ firmware {
>   		optee {
>   			compatible = "linaro,optee-tz";
>   			method = "smc";
> +			interrupt-parent = <&intc>;
> +			interrupts = <GIC_PPI 15 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_LOW)>;
>   		};
>   
>   		scmi: scmi {
> 
> base-commit: f831584128ac2a36fb4fa62fe106793d08c2dbf1

Applied on stm32-next.

Alex
