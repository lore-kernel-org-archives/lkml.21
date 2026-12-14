Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259429;
	b=2SUsrQdsJetuGaxzxDZwQmfosCZq+TcPOCy1ucSQdjaSyR81BM/VFN/FqACOSbPVHGgr
	 17LBJTfwvjvHWeRlfgDxebRdm5ZxZi+rxBkiiKnJUztxwrq5Um28zbkSzcnjTPAYJDBs3
	 jNL0OKsta7cARqNlGekNjFeQSVxG5kLeNxK9zoWKoHEAxFO5Kaqls4cG2Li60fLulhZ/f
	 dKtPCCbbRZFz5XrdLS/Axf2Kb0Oj4wpceDDG3/lX2nvcky+YrXf9Yb0C1V9Bks+pvrtVL
	 HVCOyMXx3whmHGl56R8ulPj3zqcZeXwIFIAStzytojxvgsjGy+AZTuFhJiXTiABrmrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259429;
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
	bh=6VUaxUws3tEN5RiSpaisv0S5qoNbv8Tz6SV830tZQeE=;
	b=cONZl3GMenZumUaMTub2M30ydcckpTRCJwsJgXLXpDb5zeHWr5Ag+BQYTIWlQF/mZFid
	 6tZvKF5m65tRpP2bOF/V/eIyv4dQavEZPYHeRMUMDL/TWFcCKaOR8Hb/ahsojXLUqebB6
	 uZl6biLao6C9etfc+KFP0T0e9fqqPbfiRub+GVv76T0UtGazICDCCgC7oXbYIRFdwd6Gq
	 xOd89cR1LnElNbWkhKY2IPFvz/TJ4ZqIXmTtvixiNSDs80T5x1Pq255Dg/5QhNqWLD/Jg
	 rHB12O+UBh6aukcZBr56f7RvjR3y4hOTGYKr4OWpSGlWlGSOBnWJyNo0XKtKUcFMotg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=KL+te1Xg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.41
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013041.outbound.protection.outlook.com [40.107.159.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19528606A336;
	Mon, 14 Dec 2026 14:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19528606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=KL+te1Xg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NRP9I6NOGGsdvXxPyymjUCJUakqQ6F3nl7eCVC0LwjzNS106AJ69i68J92t/1j66U9iwsfq8QnTTJfNxOJtNe4LiMNUvTp3JQ0yfHoHsQ+ohbu3P/YJffLnLgXNuHGomxL/B49U1wMPhmYspd/ITHdkgHRElzF8s0+FIIgd8onJkTkqVBq8Ng0X2o0W9zRh4YtBf9imH+uGg/izxfvA5WavGLSzSO/i2/tVpG33H8h2AT0ac0aPmsrH7ZZaudwzrKXJEWxiT/tOM6NDOtsUObCOUUEpfmZbO5P1t/vtTOOPYgR+ij1sZbJyjEXyQnTTBvL8MiS/0A4+vJJZ9mJS0gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6VUaxUws3tEN5RiSpaisv0S5qoNbv8Tz6SV830tZQeE=;
 b=rmZWJSz3UyPR+VSJwWUE0LSFOgod0oD/I3YV0yzve3gkpAfUf6RdFUqWOgTqknntGiiWC03Zvaya9sEHWgh0vwgYrFLOV0hVZmDHS+kOJrjKh4JF2QlPjlFqHXVsn4D2QC0wEEvvyFDXAWqA/7rxH1Tme4Ondg/HNw1IdM4uwa2EjdI9tFFwPof/XoS4ttIGZgWlgjMVltU/6AF6Df0Zh5CgBOKt0SU9w6CWt2t5HAM0JmpoQd7mQamfc8PovbTNtJYOxQXYm1OPeOQYAbqA+7ayVXGxTxeH8+jLYmYYQxQvc+AWSZ2vEA5hUhU9g3oIRB89QDoFRHz+tJg/G/gc5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=reject sp=reject pct=100) action=oreject
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6VUaxUws3tEN5RiSpaisv0S5qoNbv8Tz6SV830tZQeE=;
 b=KL+te1XgzEEt35uPdZt148lhfcjcRjhaiug6auPeAHzrbL4TFQpGJ/d0Fy+0XgrCguW0n387LKysbOy/8TMRwMzyLw40Y1m4sjY2nLLpxj8hdcDerebf0S6lkWFZDYsmu/HZ9yFqaavX6szflyJhcETkSlLeG5HnZmk8OUKH45RIAD7WOooaDkd1rHw40s7DMhgM2mnAp0VYKxo+xkG8u5PbrD7YRk+2ZXoCgKb2Vs1/+LWSfeXwI9ZEPte0GR/8/qaTJvC0/r4p0AymyBjhCfPgHPxKuGlVHXDrijAUJWHaYErMhADTYgSx0NLHIwm4nYRwkqJeOUZQ3Rq2DIakmQ==
Received: from VI5PEPF00000934.AUTP296.PROD.OUTLOOK.COM (2603:10a6:808:1::82e)
 by PA1PR10MB8407.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:442::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Mon, 14 Dec
 2026 14:43:44 +0000
Received: from AM7PEPF00000052.EURPRD83.prod.outlook.com
 (2603:10a6:20f:fff8::216) by VI5PEPF00000934.outlook.office365.com
 (2603:10a6:808:1::82e) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 14:43:44 +0000
X-MS-Exchange-Authentication-Results: spf=fail (sender IP is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM7PEPF00000052.mail.protection.outlook.com (10.167.242.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Mon, 14 Dec 2026 14:43:42 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 15:45:03 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 15:43:40 +0100
Message-ID: <4d12b26a-1f5c-42e8-888f-4506c7b17e8f@foss.st.com>
Date: Mon, 14 Dec 2026 15:43:38 +0100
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
Subject: Re: [PATCH v7 02/10] dt-bindings: arm: stm32: allow TAMP nvram child
 node for syscon
To: Rob Herring <robh@kernel.org>
CC: Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	"Alexandre Torgue" <alexandre.torgue@foss.st.com>, Christophe Roullier
	<christophe.roullier@foss.st.com>, Srinivas Kandagatla <srini@kernel.org>,
	Russell King <linux@armlinux.org.uk>, Simeon Marijon
	<simeon.marijon@foss.st.com>, <linux-stm32@st-md-mailman.stormreply.com>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
 <20261208-upstream_nvram_reworked-v7-2-d525bdd0b66b@foss.st.com>
 <20261210204919.GA1880963-robh@kernel.org>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261210204919.GA1880963-robh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM7PEPF00000052:EE_|PA1PR10MB8407:EE_
X-MS-Office365-Filtering-Correlation-Id: d29b43a0-d541-4354-51f3-08df59f0a628
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|6133799003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	nRr/72cbJLXj07QZrQWq6nRw0kEm90IvARnO1GMIUpn9An4i54WF6Ox9pvLt0eaHAreDq/XgCV+wh0dBIvTN+HRbBRT7FV46SPmxMlsCOmC0USBvu+QaJCgR9uwM3g7YRwHj4uzrY8ke5g66C6YvbOSW+6Y7eF9Cp9S9tnxTAY0NcmRQTeq9R2KZ6N2eCwd65y1v8X1VOMQLRDvdMpPgvcLQdXjuWfdaV/9VQ+PI9FGKKXdlwHXwBAaUCs3I7BNHi67GyW7DoqmQvgTCHD9hATxCXQMxfKNg+85DnC80KH+SrTXsV/WwI8s89WbkvlmWIS6s4l6BNIdN8sC35kcrfy/CAMJUVyiieaYg+Uu+pPZ2Aw8H0sftsJcqzITNQEQet10611+qf/KeTmzYf2JBi1DlJIiTC76BhUF1ukCITwscezdx3wA/r5OHzQRM87inlDlAdXiaO1YUFTcVNTPz/FPxL2YjiC7IadXBtNUBLtD9Cjz0tAjQujca5vAWNpo0zu2PllbqJ8ug8RfcjCFZZ8Jg1wQH+JaWrI+dAhei+cp/82Gvq19ySXQ7ZsqfHIFB5Cf3qcVvLR1+AkB03PGMVKOh7+pkNibMn2gTjzP4Mrxkzgw+y8Dqqijlxd4szol6SWms4NzLCUKJOBUkHg7v7j2qDXUqHVDH+hQ8rPYItB4=
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BF8FetGYAAV1q039Vd6z8KgUQyo6eBF7DpxnsPcsOVnwaMRAC/Kx+q+lVsBlKk/8gU/JNRFxNxNL86Pcd7lrN3YCXxuhjD5ETV7w7ZHCbXuINOSi1AXgPThNXBvcVE4xGIAxucx/69mvRdm4QMGkj/U7QFU2404x50XIln/TiwwigyY3oO9uS4p2y4yW/ma1/TSzHsU1PL3mkuxf4z9fy+1Jy2KJGK5ftZBQNQx09xYynuqBJyfQaAm1eHGQghhV7OiM7FWEEu0ns4HiYJ8To5DCcr0WEojEhKVltwdZkE2m5FWce0oAy1sl87p6W1T4Pxco/Tt1DjBHXK9YOwlRW904TrMVZ2Y2TUEv5qn/CBiF0xRli+NHkgwD9W8J41RotOj+nFDWmtloGe/sTTj+0IZ2oe9Uc/CpfonuLc+NJ5shdXe6bbNAb/U5eokANjwy
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:43:42.3813
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d29b43a0-d541-4354-51f3-08df59f0a628
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM7PEPF00000052.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8407



On 12/10/26 21:49, Rob Herring wrote:
> On Tue, Dec 08, 2026 at 03:13:20PM +0100, Patrice Chotard wrote:
>> The STM32 TAMP node (compatible "st,stm32-tamp", "syscon", "simple-mfd")
>> exposes its backup registers through an nvram child node described by
>> nvmem/st,stm32-tamp-nvram.yaml. That requires the TAMP node to carry
>> "#address-cells", "#size-cells", "ranges" and an "nvram@..." child.
>>
>> st,stm32-syscon.yaml uses "additionalProperties: false" and disallowed
>> these properties for the TAMP variant, so wiring the nvram provider into
>> the DTSI made "make dtbs_check" fail on every STM32MP TAMP node:
>>
>>   tamp@46010000 (st,stm32-tamp): 'nvram@46010100', 'ranges' do not match
>>   any of the regexes: '^phy@2[48]00$', '^pinctrl-[0-9]+$'
>>
>> Allow "#address-cells", "#size-cells", "ranges" and the nvram child on
>> the TAMP node, without making them required since the nvram child is
>> optional. The other syscon variants stay strict: "ranges" and the nvram
>> child are only allowed on TAMP, and the addressing properties only on
>> TAMP and on the STM32MP23/25 syscfg, which keep requiring them.
>> "#size-cells" may be 1 or 2: the STM32MP21 soc bus uses two size cells
>> while the other STM32MP SoCs use one.
>>
>> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
>> ---
>>  .../bindings/arm/stm32/st,stm32-syscon.yaml        | 37 ++++++++++++++++++++--
>>  1 file changed, 34 insertions(+), 3 deletions(-)
>>
>> diff --git a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
>> index a559f8b03b84..b1fed82540f8 100644
>> --- a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
>> +++ b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
>> @@ -43,13 +43,19 @@ properties:
>>      const: 1
>>  
>>    "#size-cells":
>> -    const: 1
>> +    enum: [1, 2]
> 
> You have more than 2^32 worth of nvram? Use ranges to go from 2 
> parent cells to 1 cell.

Hi Rob

right, i will use ranges.

> 
>> +
>> +  ranges: true
>>  
>>  patternProperties:
>>    "^phy@2[48]00$":
>>      type: object
>>      $ref: /schemas/phy/st,stm32-usb2phy.yaml
>>  
>> +  "^nvram@[0-9a-f]+$":
>> +    type: object
>> +    $ref: /schemas/nvmem/st,stm32-tamp-nvram.yaml
>> +
>>  required:
>>    - compatible
>>    - reg
>> @@ -76,6 +82,9 @@ allOf:
>>                - st,stm32mp23-syscfg
>>                - st,stm32mp25-syscfg
>>      then:
>> +      properties:
>> +        "#size-cells":
>> +          const: 1
>>        required:
>>          - "#address-cells"
>>          - "#clock-cells"
>> @@ -84,11 +93,33 @@ allOf:
>>          - phy@2800
>>      else:
>>        properties:
>> -        '#address-cells': false
>>          '#clock-cells': false
>> -        '#size-cells': false
>>          phy@2400: false
>>          phy@2800: false
>> +  - if:
>> +      properties:
>> +        compatible:
>> +          not:
>> +            contains:
>> +              const: st,stm32-tamp
>> +    then:
>> +      properties:
>> +        ranges: false
> 
> Are the phy nodes MMIO? If so, then 'ranges' should have been present 
> there.

The registers are MMIO, but they belong to SYSCFG and the PHY driver reaches
them only through the SYSCFG syscon regmap. ranges isn't required for the driver.

Nevertheless, adding "ranges = <0x0 0x44230000 0x10000>" in syscfg' snode describes
the hardware completely. If you prefer, i can add the ranges property ? 

Let me know

Thanks
Patrice


> 
> Rob

