Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.224.83.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891333;
	b=x7JG6Lkf4mKDminYQK7HbYlvbr5ojYR1VtX7fGo6S41Zs9Kg6oMGy2ng/MdtRayuME55
	 RRJ6oq9MMXiywI4ehXR3gWwEwK2AuIj8zDTuOgE5JnQr/QvRcG/yHPZ4GnqZzSvwFxDKL
	 lw/wWA0FfAbNQVm0Uqvo2IdoImeNSbC2wQ+hwHRsF7DmzRpxWsvDasbpr9oYIfHDAws0r
	 x7Og9Ze3ey/B9sLIKCZ8ML7t7im4GSWzZYr9lgEZWee4QYalIMb6teZ0isvGXk1PrpTgl
	 Oa0R7AFxoJGz1guxM0bhuEqiwCPYD6JEk7WjrASTWORxpdxzOOsqWI02dXuvBbfwZ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891333;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=IMuyLiZ6CmDkHf+w5AWJ2bU0JH350owINJI9NdV2yjc=;
	b=uXooWt2mgo39CGrEItDpYWdx/wsj+4lxUcag6F2rVZVfOPt8yVMRHVRO+R+8eNcvbfGQ
	 tG5BBqUdPT/70NHM0rQWR4Yff5x/1OYHyl8E/j0WiJK6Pw3zMb95iGaujhcxe0ZNt5ZtZ
	 GixYQpY8Kt8PngvJQs4wJQosxVDHuk3MTV96N1wZO741LSMEY4l6zSWlnBrECpHhbvkqB
	 OXlkv0AxFOaApQhZaaHtp4JpA1VT6/EUyjJjx7eD1fIM27/+/73m2hkfsIlVTWWpaNBoG
	 S30EjhqQusQxwrkd7vozrY8D3zbnQZTsYD0e4EzcMUHv1xGFS/9pKjhe/+2uHdL362Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MnaVyFtC;
	arc=none smtp.remote-ip=156.224.83.151
Received: from mail-m83151.xmail.ntesmail.com (mail-m83151.xmail.ntesmail.com [156.224.83.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF253606A683;
	Sat,  2 Jan 2027 12:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF253606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=MnaVyFtC
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7300d1743;
	Sat, 2 Jan 2027 20:01:59 +0800 (GMT+08:00)
Message-ID: <0a2e78c1-f6ae-4c15-8890-f217461f09f2@rock-chips.com>
Date: Sat, 2 Jan 2027 20:01:59 +0800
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
Subject: Re: [PATCH v2 1/2] dt-bindings: phy: rockchip: usbdp: Reference
 common PHY polarity properties
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Sandy Huang <hjc@rock-chips.com>,
 Zhang Yubing <yubing.zhang@rock-chips.com>,
 Frank Wang <frank.wang@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20270102022628.832120-1-damon.ding@rock-chips.com>
 <20270102022628.832120-2-damon.ding@rock-chips.com>
 <20270102-rare-agile-mosquito-e3fe3d@quoll>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20270102-rare-agile-mosquito-e3fe3d@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2d64730ba03a8kunmd7a0aefd2049c9
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSB5IVh4YGR8dGhpKHxlOGVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=MnaVyFtCXoN9GlhSudCenVTKN7rmbalibDjnQ1T0mh9iYRKznRhcu21keVelXqJEvYNBHBr/Mpf3CGnSvTZm21f6Ft/RFAjwAwAJJOmYo3o2EQFWHnnKG6weL4uhBYumUDJAczCzcNUilG1dWbIkxzyTQvdul4FjbLl48biQCJY=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=IMuyLiZ6CmDkHf+w5AWJ2bU0JH350owINJI9NdV2yjc=;
	h=date:mime-version:subject:message-id:from;

Hi Krzysztof,

On 1/2/2027 5:56 PM, Krzysztof Kozlowski wrote:
> On Sat, Jan 02, 2027 at 10:26:27AM +0800, Damon Ding wrote:
>> Reference phy-common-props.yaml so boards can describe DisplayPort TX
>> lane polarity using the generic tx-polarity and tx-polarity-names
>> properties.
> 
> But why? What exactly in the hardware are you describing? Does your
> hardware simply change the lanes instead?
> 

On this custom board, the routing from SoC TX to full-size DP connector
is:

SoC PHY TX       Full-size DP Connector
Lane0 TX+   ->   Lane1 RX-
Lane0 TX-   ->   Lane1 RX+
Lane1 TX+   ->   Lane0 RX-
Lane1 TX-   ->   Lane0 RX+

This design intentionally combines lane swap and P/N inversion to
validate both features at the same time.

>>
>> Use unevaluatedProperties: false so properties from the referenced
>> schema are accepted while unknown properties remain rejected, and
>> update the example accordingly.
> 
> Don't paste LLM reasoning here.
> 

Will drop in v3.

>>
>> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
>>
>> ---
>>
>> Changes in v2:
>> - Replace the vendor-specific rockchip,dp-lane-polarity-inverse
>>    property with the generic tx-polarity/tx-polarity-names properties
>>    by referencing phy-common-props.yaml. (Sashiko)
>> - Switch additionalProperties to unevaluatedProperties so properties
>>    provided by the referenced schema are allowed while unknown
>>    properties are still rejected.
>> - Update the example to include phy.h and use
>>    tx-polarity/tx-polarity-names.
>> ---
>>   .../devicetree/bindings/phy/phy-rockchip-usbdp.yaml       | 8 +++++++-
>>   1 file changed, 7 insertions(+), 1 deletion(-)
>>
>> diff --git a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> index 89efaf005a7b..5595582b43b6 100644
>> --- a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> +++ b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> @@ -10,6 +10,9 @@ maintainers:
>>     - Frank Wang <frank.wang@rock-chips.com>
>>     - Zhang Yubing <yubing.zhang@rock-chips.com>
>>   
>> +allOf:
>> +  - $ref: /schemas/phy/phy-common-props.yaml#
>> +
>>   properties:
>>     compatible:
>>       enum:
>> @@ -147,11 +150,12 @@ required:
>>     - reset-names
>>     - "#phy-cells"
>>   
>> -additionalProperties: false
>> +unevaluatedProperties: false
> 
> Your device does not allow rx polarity, so this should stay as was and
> list only applicable properties with :true.
> 

Yes, will fix in the next version.

>>   
>>   examples:
>>     - |
>>       #include <dt-bindings/clock/rockchip,rk3588-cru.h>
>> +    #include <dt-bindings/phy/phy.h>
>>       #include <dt-bindings/reset/rockchip,rk3588-cru.h>
>>   
>>       usbdp_phy0: phy@fed80000 {
>> @@ -173,4 +177,6 @@ examples:
>>         rockchip,usb-grf = <&usb_grf>;
>>         rockchip,usbdpphy-grf = <&usbdpphy0_grf>;
>>         rockchip,vo-grf = <&vo0_grf>;
>> +      tx-polarity = <PHY_POL_INVERT>;
>> +      tx-polarity-names = "dp";
>>       };
>> -- 
>> 2.34.1
>>
> 
> 

Best regards,
Damon

