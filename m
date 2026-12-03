Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796309664;
	b=4HcktrQVNjvjZtOmZxDxR/1JokVC+Giv8bCV0JSrZgD20KD5comH5XCx4KiwlDjLycA0
	 qFqE2eHthzL7Ovjq7rEzPHu3Ark1KV3Ue5MUgFx41TdZgk4L8mO3l6A3kSZZ/Mx6TJGzg
	 3RpjSX38PdqLOlJT7DHOHqCQNHWGn5dloRb701aw+ZZP2bNI17O68u1ikSXRZYvPn14A1
	 nCNhDLQTz5BzBeL5Kpr+qR1+qRegbCqIReRRX8qQT8ucViEo97cH9LTLbN6vlWiz7GC9n
	 A2vKFHp5JJTLRwfwqBtQbrk0KUA/+FLxLYDfShR+NpxRm3xw86AnY+46gL2BT2bnnxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309664;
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
	bh=HtqAY4/slFqfXSaXYRoukuJ4KnNOCuPZsNBoauFmI0U=;
	b=FG9PVlFdOlwjtMsNDNTepgq6iy7DZakF8AhjGQXfepk7U8By6PuNv+LUNI6K3i+gbtVj
	 QNstb9/M+FymXuGKYhsEMnjzGCRj+Lv8m1x6r8O7SregphZf6oHmTuKoLmP8tamSiU89d
	 zzCh3uUIVSBoaFVUoVGIgVA7I+6XFw4VYhR1JGS73n9s79s3mwr+yswno5g/RNmBBowV9
	 gVR27WDPIsiMLHc2Flgb/RPf6mcA3yHuTha/s9IX3/mn29a02phDeSDJJU3P4omPNn5Gf
	 yrhp7eyURouDcbu7A/SuBEDqf+GDTtAuQhLA2IzvYrjJruUeHPddKAnUmzgoS7I109A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iNcYRxH1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.66
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012066.outbound.protection.outlook.com [52.101.66.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA85606A322;
	Thu,  3 Dec 2026 14:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA85606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iNcYRxH1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cwiI7MaGtNu/sylHnzz6KQ2XROn4q+vSxVmTvzpK03PizF2zpMJ1T/8DpdJVNaVQEx/bupZ7Gfe8M/vVlFH/zClv3YqQJE+6WGYDfMe5ZXAqClEjFdtpcYpBJddJRMvc4HizYh06MVz4ymHrhjb5pg8LF7FDxv+FGHnIUzmFzr2Be5g6R2AFhBSnAGzVEEjM5O3oQLJxKW9n6ae9yAyBBgh/9b/W+ameerNbcX6urLPJg7pFKm8NWC4O6uIqexagjLRBDK5kMCCP9RHjMqB2hy2CS47br0pW5WBLwdE9oJvBkEeHMmdvRiP60Dt/6VuhagVBrPd84GZmvjvZ7uiTgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HtqAY4/slFqfXSaXYRoukuJ4KnNOCuPZsNBoauFmI0U=;
 b=hIS8t1ctZuaHkbTZkv+dP73g+/MdfU8sVw72h547QCn+x0EzZVCzTJk/7T5vbGWL29HoTSMXmX/L99Q8xmT4ZxVRhrKuGhELX9Se2Wx+9HEWlWce+ZgQpqiHobk/YvxGyQ0oGYn9K8gLnQ1TT6W7prMgcGjnZHg78kGh91oLEHZWryHZigvs/zRnyMMcHs+VKTw32+Jf4fVSDVvyFmLYmBMnyH6Esaa61c61eqUOrPAMDhHwiv0Hh9xTTuZO5feuIBeSFRVaJJ+GGCjquIhGwS36Zm0IkhV/9nqV4zSEeFgnLCPSMdF1Gd3cxNlfGnbzhTajIXm+tVLKZkDK6jJ4mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=amarulasolutions.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HtqAY4/slFqfXSaXYRoukuJ4KnNOCuPZsNBoauFmI0U=;
 b=iNcYRxH1fVR7Ndu/WC86djlcK2VsyTUm2pW8mBdYEejX8JW+hn1MNV0EYB5WrYugcplieV1FQBR4qOvV9mIQizS1hNS1HohL4vruwQGvCX7XSxLrbMzEYeKg9qPPxEtxQCMDSHIL7ledLB1mCmZCBoPt6Qb4PWKBifrJuJ8qxEK/FtcJHbKhiASYyvMlNuXlBNxrik1d1SRC7gr+OJZU3onmZTWwyVYRKrPhb5evLCQNOpT2yHzTDCYfaS9TBVSqSiA8om5bWGdXZp1Edm66tYhf4j6lCu/Sp9MGzxEhNIPrtpEx+uqlN6uyXh7U2xM9ZVqhe7FVHBhFpQrREpf9ng==
Received: from CPBP307CA0023.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::12) by
 DUZPR10MB8170.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:4ad::18) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 14:54:18 +0000
Received: from CPH1EPF00000526.eurprd05.prod.outlook.com
 (2603:10a6:380:2:cafe::81) by CPBP307CA0023.outlook.office365.com
 (2603:10a6:380:2::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Thu, 3
 Dec 2026 14:54:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF00000526.mail.protection.outlook.com (10.167.241.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 14:54:18 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 15:55:38 +0100
Received: from [10.48.86.79] (10.48.86.79) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 15:54:17 +0100
Message-ID: <43dc06a1-a9b4-4da8-9697-557a60aa6116@foss.st.com>
Date: Thu, 3 Dec 2026 15:54:16 +0100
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
Subject: Re: [PATCH] arm64: dts: st: add boot phase tags for Engicam
 MicroGEA-STM32MP257D-RMM
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	<linux-kernel@vger.kernel.org>
CC: <linux-amarula@amarulasolutions.com>, <michael@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Rob Herring <robh@kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-stm32@st-md-mailman.stormreply.com>
References: <20261107141353.2228391-1-dario.binacchi@amarulasolutions.com>
Content-Language: en-US
From: Alexandre TORGUE <alexandre.torgue@foss.st.com>
In-Reply-To: <20261107141353.2228391-1-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000526:EE_|DUZPR10MB8170:EE_
X-MS-Office365-Filtering-Correlation-Id: 4aaad884-4160-4e3e-22f5-08df514d4eab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|7416014|82310400026|376014|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	+xqcnj9qpgeiukDxxV8WNMyOQldcxHsXon8IToIGT4XObegAg6zQb9UQjLxLlohAIwMP8RTfql4vArKCp9LI7NybVFSOVunW6zvtHNElOOS1EcTmyx3Lwt8+ILVqIKnFC78I2oqkEKspfehFakZjenkcX3YeIq8PKxjELRdFwfojAGRRn7rgsDMf1o0UO0lsgNWmqOu7RSzprni9jroQ6shVNkH59rFo8dNsgMkCCWDv/tyPQR6LS2AsRR2HnRL6rgZBZYFPyQTICgbYNWuR1xjHuguP9C04ptg49FTCLpCtSIvDrpi9+R2j5ezC8lNySm5ELsOJjsI1n3/nm7hP0bNEv3okyoNe1pvZ2tFoRBRw24Tab2BXiCZt9pdhwI/Cw9UfW3oXGRC0izN7fUfsmBP64jqOVeiYvkTXwTRSUk8CQQoBIeDabpFao7FPGydZ+qVhZ78+SZ+XRKrXEWVzKM7AOXlNwnLrpfA5JWBQRdZ85BpGwokintJ4LEXisGPlQ59VOqtTrXZineK0GKfQv07ztJM+QTXPQ2hbqRm1+xXT+EdqN5jdIToub0piB92imQXgqJQGx+A7psUv6g3U++oVSjs+tsJy4WuVc3WZ9jeZxWbZpzRfqSRnP1SZRxmUizpc4BtsvTmdsN2cyZ9nyL5CogJSFECyQHSNvlyIIwHwGcNYFimX18z2CfenxIbo7RHI+3AHG5hS+CPVYgwuFA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(7416014)(82310400026)(376014)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cwRTdaaUY6SiOfqHGh3RtQKjWK0lBzhyeL5h9v6ab84EWDoG1JDigkaCCM0OBv4+ASU+lQYDwsB4WtSBnkua0EoqqIoFCUe/ad1kdj94L7eikuknmc9kK0k1R59LWP7iqjfvT7bDA9KtcLwuLzv/VUnDN7yB3a0aNbQLg2jFN8+Nxa/az/jT/qxfLsJXZ0eY5i2Ngckqkvzw9HTIjpuL6E/ow3u6Wv7vkDvhVMjiAxN5iMMpXzu9eoBMxqiMWa6OZjg4MfCSuk0bZGYrb7NCHy779kblZg5tXRgXUKaIqkrMflq/edV71l37ZIPGqNDkEA1HkmEvLeZrYmKG4p6vT8MHMQbDPZLpTwgQrQqDEs6yWXngJE+ZbzgEcWtM5NUP66z29h25iB4ZX6OVwynvvGGZdAkhhpoZ+3sWsN1lM1E7feV6OhpVpn2m5xLZGQPd
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:54:18.3065
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4aaad884-4160-4e3e-22f5-08df514d4eab
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF00000526.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR10MB8170

Hi Dario

On 11/7/26 15:13, Dario Binacchi wrote:
> Add the bootph-all tag to the nodes used by the bootloader during the
> early stages of bootup.
> 
> This includes the console UART with its pins and the display controller,
> used for the splash screen.
> 
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> 
> ---
> 
>   .../dts/st/stm32mp257d-engicam-microgea-rmm.dts | 17 +++++++++++++++++
>   1 file changed, 17 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/st/stm32mp257d-engicam-microgea-rmm.dts b/arch/arm64/boot/dts/st/stm32mp257d-engicam-microgea-rmm.dts
> index 96b7cb6b5bc1..4495b168fdaf 100644
> --- a/arch/arm64/boot/dts/st/stm32mp257d-engicam-microgea-rmm.dts
> +++ b/arch/arm64/boot/dts/st/stm32mp257d-engicam-microgea-rmm.dts
> @@ -163,6 +163,10 @@ sgtl5000_rx_endpoint: endpoint@1 {
>   	};
>   };
>   
> +&ltdc {
> +	bootph-all;
> +};
> +
>   &m_can1 {
>   	pinctrl-names = "default", "sleep";
>   	pinctrl-0 = <&m_can1_pins_a>;
> @@ -269,7 +273,20 @@ &usart2 {
>   	pinctrl-0 = <&usart2_pins_a>;
>   	pinctrl-1 = <&usart2_idle_pins_a>;
>   	pinctrl-2 = <&usart2_sleep_pins_a>;
> +	bootph-all;
>   	/delete-property/ dmas;
>   	/delete-property/ dma-names;
>   	status = "okay";
>   };
> +
> +&usart2_pins_a {
> +	bootph-all;
> +
> +	pins1 {
> +		bootph-all;
> +	};
> +
> +	pins2 {
> +		bootph-all;
> +	};
> +};
> ---
> base-commit: d48723711bae9b8cdc56719c448ba42fef28cbee
> branch: stm32mp257d-rmm-bootph
> 

Applied on stm32-next.

Regards
Alex
