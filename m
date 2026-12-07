Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796631840;
	b=WgmjNj57Qh6Y1Beq8iqZOi/3j5mTq1HriY/r8mHaQeRNzU0YuCxGWSzoCSvJuXMYguSU
	 ySOPTu3FDWraXIybtGfsbgFXH/fgwqAjwPCO5qJtolw1zVhItwDGhBtK5U7dySf2XfYGu
	 bUhOtuHWalCVCSEY8HWhQJ8xKkQr6+Ny+IuDFSMndLdVGoER5Wv4KB3Xmk9vomji+Pgtf
	 uR5N8OaY5kIv+wu8PVZK+VkmDIpMCWf19yn2i+7gXE9ANzFbElBktZFEn+a85pwh1JnXm
	 V00nyrcSJNfthLns6nhODstsj2jw4anrrtUBqG+GOeGqD5W84BbDjudlx15pJm9IOXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631840;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=2VlnIuNHoXsSOWVsEKuwXNitsx52Ad4lmyXXuunj9OM=;
	b=Ji5SKtjEeU/JS6LGDafzMPwfyRprtzhW5RjGXqa+OiIBa2FW9uIcNV3/QVqN0g5yyrM1
	 I4Aqhhl7njI/s3rDpe0OOlVR+DUBzwAZqp4jyHP6deaIXn+pWww6MDffwLzqOlHXbC0ID
	 TJSjn4DqR5hlwDnAMxLGSY7GuzItZxeX0wxXQyL2kglY/63H0Zzqv9NHQRX4gyw6oHPPq
	 JofERWxR51u78mG1NOkQU58IVAkqr8ppTcU8IhkUlzsnH7XNSzGz2hn0BJp0drkDMASfO
	 Gc/NBI/RCh+pOOyZ89jvc9pUnYH3QnIJRMk7a+e59KtaDOyzGH+besyajmR6ElySnZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=NH9ZLnvV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.47
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013047.outbound.protection.outlook.com [52.101.72.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACEA606A31F;
	Mon,  7 Dec 2026 08:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ACEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=NH9ZLnvV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F9Its9AJxfkthYeipFwtMBGbif4d90ez1ZzcuidWKbUzqEIekdAgV9V2Rh56OoGb1sVw32g12Wk+9OgEEIe98J9XTugrTKif0wJ0FTOl5sZtnP2ICuZBn0fhlFROaMMJGwOvaZTYlQlaI3P828j9VsTsFs5N53c43I2oVWaOlg0wtRAtlZ7dspSVEVVcR0DiqfHMWKOE2tRpQVgMRkA2o2RNrFr/OVKz/LUw09SuXPE15X305E/F3jpntHb1f/sIpEGvlJEEaBiQui60JM+do/3PBJfQigm4538YPQj6tCgqWVfNRnISU1l/HLl+UmHQxWYnBuyazuNt9rW/PhfOqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2VlnIuNHoXsSOWVsEKuwXNitsx52Ad4lmyXXuunj9OM=;
 b=QhJgur2JOdYVFKjpiaG2qtFVsiIKcor4kZaeLjpi6mh7NIS7ab+F2I2J/jpf0XvOnndJwI4giVcSM40g5KJzS3Zksnzqjh56s6mXrSuMBBNz0CPfsqHoX1BDP3uL3X54Arz1wovVo9H4SRR7DHTBD4qkPLkK+xcQ2sNR3qLc6NG9W6zfuwOhDQKLhUpE0Fo7qJnZCPXY5oqlfDroyOvFQm2jbZwyCKO/KrqUeFt5pS45qIyseLaU1BL3njPzzaF4aKnqCZf7UnrvyHUYq0l5sPlH7EGPwGasTf5J4Ii7X0wDeabGC8JOo6cFfqPV3AQqhnlBkoTKqL0GGYPGYPvgMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=bootlin.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2VlnIuNHoXsSOWVsEKuwXNitsx52Ad4lmyXXuunj9OM=;
 b=NH9ZLnvVvbVBpKtJt7rp+cPEruB0h+uWBVzhkJbFEKoBiMofBpptKfxJ22I5HDUBqoEG1Qf/zNamV5eaJPZpTDdXdNzcn+gA05kKQg78BJPWZt/eAeRF44Um0rePNx/Y5RG5ORQ5TYfp+H4v/Us0J5+Bf8JesOyeWo3Bo0Hy2Ui0V2i6EmHzfWvAYQ3H6HQEOCdwP/Y9YTOLe7nDKXiWOhK1sgIgByoBSFvkA8yJWJrmZ/jmH7fNfzjyAde4NZ4d6Mnm16z+iqaRPZsZQtQJzASLMV0xhskEE6boP1XJV0HyE+QW2IPRGhisCG+BNk8tjMgkevNNVU3XbgXBsUADsQ==
Received: from PR1P264CA0153.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:346::16)
 by AS8PR10MB7043.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5aa::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 08:23:54 +0000
Received: from MAD0EPF000008BF.eurprd04.prod.outlook.com
 (2603:10a6:102:346:cafe::2c) by PR1P264CA0153.outlook.office365.com
 (2603:10a6:102:346::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 08:23:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008BF.mail.protection.outlook.com (10.167.241.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Mon, 7 Dec 2026 08:23:54 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 09:25:02 +0100
Received: from [10.48.87.222] (10.48.87.222) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 09:23:52 +0100
Message-ID: <6198ce5f-f25c-4d69-9fdd-f0d2faa28805@foss.st.com>
Date: Mon, 7 Dec 2026 09:23:52 +0100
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
Subject: Re: [Linux-stm32] [PATCH] arm64: dts: st: fix ethernet2 PHY reset
 deassert delay on stm32mp257f-ev1
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	"Alexandre Torgue" <alexandre.torgue@foss.st.com>, Christophe Roullier
	<christophe.roullier@foss.st.com>, Marek Vasut <marex@denx.de>, Andrew Lunn
	<andrew@lunn.ch>
CC: =?UTF-8?Q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
	<thomas.petazzoni@bootlin.com>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261206085434.77855-1-maxime.chevallier@bootlin.com>
Content-Language: en-US
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
In-Reply-To: <20261206085434.77855-1-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008BF:EE_|AS8PR10MB7043:EE_
X-MS-Office365-Filtering-Correlation-Id: 7acfcde7-1037-44d2-5eea-08df543b6e66
X-LD-Processed: 75e027c9-20d5-47d5-b82f-77d7cd041e8f,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|82310400026|23010399003|36860700016|7416014|376014|1800799024|11063799006|6133799003|18002099003|22082099003|13003099007|10067099003|56012099006|261022075727099003|261022105027099003|261021135927099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
 JFUvngpJ0s4E0ik8VMWmMwnei2ew28GCzooBgPPT78ugC7aPV3fNWRI4Flcq4gZUhd13IcMSpUeWNndYbyr2x0tF8YPacx/Lz8QhgSOHSXYcUtvbJAGgagbuFkvs4R3Iz8YXW5VL4JO1bknLj8bOU+FOuejANP6WJHIwbODgs1VPBujHzEdBGR0vEVvcd3Q6KCfg2oUWmsCI5rRppBuaKx9tScD8ZDWu4Q2WHiEU4H5mjb5cyo6S5/z5OT3j7ImcUTgpvnvIo7twvWdh+L6ePRpREv04k4Xs4sGjm50reAguNtkjjzFon1yV4kv7GSmBgWUPQIQErCVnsynI1GWskhd/SsvY30TKv+m2mEGYMw1jH5YsBRT0iuzLpxxj8CWrc2Jm9fouQ0pzRppmIgdfIPYs/IpbbWYC3ms/mVhtwCnXnw82RIzD8u4+f7weWMnoNSOPz0+Xj8nAH3WwIAySX6gFl+RJ5xd/2iE5UvjyAx8e9ybm5Fr2lZNSZt0byQ2i89NCOshJIxFK3r8XmL/Rzq+hD8jHaYfcW7+WtJkzvASN9DNzZP61MsMFKYwRfxIp1syvnlaKn78puKHkmnf3IaCA50aSGZz/LE4mr6cjROTSNykXnIFMCbaqpJdQDmtfuz8Nf5mTOZpq0s/VbQ62MHkT9V2Uz0qdgCD/wRsJMkVq6Jcla5SYub11lEES3438aTyaY+GiXRQftI6/EB8taw==
X-Forefront-Antispam-Report:
 CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(7416014)(376014)(1800799024)(11063799006)(6133799003)(18002099003)(22082099003)(13003099007)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261021135927099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 hR4+tZATSlzDGRvdmTWpNfjmYdNRr6qlzoKXmgPMP2Ec1/xJO/0swjUHiS4nUxrqkLiI4p8y77zF0tTQbu8mBrCytebw0OD6Eba9ILmUdaqq3uwAiC7bo9m6q6jZfdTvrf/h9IqHxz3Y8rx+Zp+JwP0nZG3Lobcq5iVO7fJYbUKZZyzJw3bA8VTP6/0hpuZgEcrZkL9D6rCTYWQmf+vmJShdLmD5oU+lZWmx1CC9OYr23H7Ze6+9xdPlJJkGDMK9Sshh7646tq+j24ck91EXvr8cHVhX/bxBiIH/2bXpJJm241yTpDjQ6KftWsDLaV+7c2FOFU3X1Ul7QA4d4RV95FU137y78HfttPWbBaJhQ8awEPykDR01N/wyis/73Zujnqpgv9JuhZl2bFKQT2P9lcCC752QtxXUiiK1iqwqY4wwfT478miERG9zPTCry43p
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:23:54.0803
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7acfcde7-1037-44d2-5eea-08df543b6e66
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008BF.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7043

Hi Maxime,

On 12/6/26 09:54, Maxime Chevallier wrote:
> The 2 network interfaces on the stm32mp257f EV1 devkit have the same
> characteristics. It's the same kind of MAC, and the same Realtek
> RTL8211F PHY is used.
> 
> However ethernet1's PHY has a reset deassert delay of 80ms, whereas the
> one on ethernet2 has only 300 microseconds, which is way too short.
> The PHY needs more time to come out of reset.
> 
> This causes some bad register values to be read at PHY bringup,
> especially the PHY capabilities appear corrupted.
> 
> ethernet2's PHY reports 1000BaseX support, and no EEE available, whereas
> it can do EEE but can't do fiber.
> 
> Bump the deassert delay to 80ms, like on ethernet1.
> 
> The value comes purely from the ethernet1 configuration, not from
> datasheets. Looking at other DT files for boards with a similar PHY,
> it's always in the order of 50 to 100ms, so this sounds about right and
> is enough to get reliable readings from the PHY after reset.
> 
> This has been found while trying to test EEE on stm32mp2 while
> implementing kselftests for this feature.
> 
> Fixes: e0fc47d897fb ("arm64: dts: st: enable Ethernet2 on stm32mp257f-ev1 board")
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Thanks for your patch.

Indeed, we encountered the same issue and addressed it downstream with 
the same reset deassert value 
(https://github.com/STMicroelectronics/linux/commit/af7fe513a951d9f05fb6e46f3fdf2724b6c0f137).

Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>

> ---
>   arch/arm64/boot/dts/st/stm32mp257f-ev1.dts | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts b/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
> index 782b4bb843ee..ddcda503cbb3 100644
> --- a/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
> +++ b/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
> @@ -224,7 +224,7 @@ phy0_eth2: ethernet-phy@1 {
>   			compatible = "ethernet-phy-id001c.c916";
>   			reg = <1>;
>   			reset-assert-us = <10000>;
> -			reset-deassert-us = <300>;
> +			reset-deassert-us = <80000>;
>   			reset-gpios = <&gpiog 6 GPIO_ACTIVE_LOW>;
>   		};
>   	};

