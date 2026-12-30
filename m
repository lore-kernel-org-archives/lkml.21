Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617944;
	b=VuBhAo3KhK22WNFqOOSVJeREdw7y7hjcSnbAWFvqJARvfG7q2F4Yl6XZ3j+w0QMDtJwX
	 L58Q74c/W6ew4cjDQalJy9H1H/x5vJCKHpQCJqu8T0QAyZ+4OKgSk4iTdHB6bzzDXBwxb
	 VYdHCaPrGhulc4qTcc6NNouOiATSim+vFdhMF0woFkqqQwfNdz7Nh9fnTPd9kdOZOvpmx
	 EkR4e3P9LrJhqqQsRsJm4zIDt9asdXOVtkhVYtMrENAH0Ky2n3eqcfHXpz2paWs5bEXdB
	 MJ3vkAA14wy2UmIhM6dH0Oq06y3g/nTjByrVxA41sEBGpkqMhL/CfBzEiV3omIueHGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617944;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:User-Agent:
	 Reply-To:Subject:To:Cc:References:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=zNt8mp8Wnge4Fdg8ozuMG+8KG0PLsK3kRunqlKBY4ww=;
	b=fkGc7Oeo3jKcp7ukHCyTZNcovNr8Tu1C3PDY4t8iBlq3/4k3N45LrqeShPRcT7fofD9b
	 RgKAIlIw+ITzldHDJT5DSUpdu8ioMUr7+7G5B/0+f5Zh7iWv35LxC2o/mE8s7kQaHmSuE
	 6c9es3sbY8Yaly6ZRkroz+FTuWrif1Yfnoa4qBESsotKVlitDK6fSAQY1F3yg0qb3X9ou
	 Wv934qU7f3yYPFq8LO1uzNDzh9HGD5lkRkLEpcxou5nemSTjm6ke0wVtyYmY4sL55URPI
	 LheMw097EwmAjN0ne1+76U4Kk1Vj+D2YkCscdfvjm47VAjq/3APueKjZf/bEY8P+gKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91C0606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B91C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: esmtpsz16t1798617936t50a6e79b
X-QQ-Originating-IP: kyPESMmtlJ6mh6X54I+vlmebewVveiJhs6GPUhCLu/o=
Received: from [127.0.0.1] ( [180.159.160.209])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 16:05:33 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16618426309341093138
Message-ID: <AD59514E4A24C994+09648fe1-862b-4ed3-8eed-db6464fbb1df@radxa.com>
Date: Wed, 30 Dec 2026 16:05:33 +0800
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
Reply-To: sophon@radxa.com
Subject: Re: [PATCH] arm64: dts: qcom: sc8280xp: Flatten usb controller nodes
To: Manivannan Sadhasivam <mani@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Qiang Yu <qiang.yu@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20260507-sc8280xp-flatten-dwc3-v1-1-b18be56bebba@radxa.com>
 <2cb32deb-4266-416a-8db7-1b3b46b52162@oss.qualcomm.com>
 <843419F943CDE487+c183d00a-3967-4ba7-b6fe-fc50749701b9@radxa.com>
 <b461c125-947b-4e06-b502-abb354e0cba6@oss.qualcomm.com>
 <c1bf749c-46d7-446b-8a32-12da14d474eb@oss.qualcomm.com>
 <ukhwwxnpukzhoo34z5cgb65a45qn4zed6missgyy5jr5dlwpi2@2wzmdk5ep7g4>
From: Xilin Wu <sophon@radxa.com>
Organization: Radxa Computer (Shenzhen) Co., Ltd
In-Reply-To: <ukhwwxnpukzhoo34z5cgb65a45qn4zed6missgyy5jr5dlwpi2@2wzmdk5ep7g4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NF1kaor9IQyEkOr9rrKTGypx5EqXqQI9cPkExt8T5KxxOnibRzXqOQXZ
	3RwzWcnfiDwlnnBkF0buBnmUyPa9k3RXP6KZXKLj7QuDq6t+0sSZqhDwmwZLkANmDpz+QZS
	RM2wpva7SkiXUd/VCZgTZMly04I/cviRNprdqyFxkjlT30FpiZgDXcD6CYxd5znsCtnXHX1
	rUL/KzJzver0CV+NGh1og+XF468xCbYC0Gn25//a7A2igdGxOszld9NdyTPkxGaOeuNYYeG
	iD5kf2OYJcEqrnkNMw9kMCknCha6A7RSYDAjCpsc5uj+ypjgGLN74QqDjhA1yLLx/Jb89KP
	jo8nPen4Bd+gPTZa+w/ZPf+VReb5OoBazbtEEfJ+PEYJSM7DuOh9MYfnK3ty2WF2e1V0Vcv
	XbtA4q0SGk7WIC1kqPbPku9b8tBPUjRkU9oPk2bo9VYP310bmE6eWJEBCaRlmw3UYbojus8
	e6/agmU+J9kLnUImLyFcVA01ChEgujB4GQC3yWsKZyV5JDVHqsOkbC/Wl4abDXV9/hBcX7h
	z1MpLO58qBM6W2A9wOp5YRlWLDrywKZjycpSEw9hozXQfKS23P+GvimY56URwR9yd48FnRn
	w0DcuPSdGjKl4VdSi1u+bqsa8K+C+HgC40eYWRl0lINPmHR2ui7EladuXhUuZa5SY0SzskT
	ahMYymPKY55YHYIeJvqlZHWFR1KNYVqwmldRuDpl3Z22iNDfd320K8DOxw7HcWGrsjKBG+v
	7q5zWjxYwwHwtW1iLPQYMX8HYtHbcSsU4vUG2vecK1rOroxyh8RDXGydmGtkpIb8hNHyo16
	8jjsyBHpyl1UQlkAIfawLrUH8F//JP0O6V/9FRSV90yM/bKPKrQXw91EJClzTm9Ak4OR1pc
	7aa1D9jLt9FGkk7YywJ/KDtba5JLUXVYx+SkV3RZrm2XvK4EbB0reai/1GaH9rA7vwb7cyy
	KB82ajdS4gX48r4S+uztCIs9bU97axIVb5bZ43aRFpK9sBmkdd/rECDAcsqxBUvGkrNHkOe
	42dZ25Mk29mB+0JyxncZDl4SepWTecWQWfhfvlr3/gus1xSy8Kd4V3CjwdFxw=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

On 9/1/2026 9:23 PM, Manivannan Sadhasivam wrote:
> On Mon, Jul 20, 2026 at 12:07:06PM +0200, Konrad Dybcio wrote:
>> On 7/1/26 6:12 PM, Konrad Dybcio wrote:
>>> On 7/1/26 6:04 PM, Xilin Wu wrote:
>>>> On 7/1/2026 11:10 PM, Konrad Dybcio wrote:
>>>>> On 5/7/26 4:29 PM, Xilin Wu wrote:
>>>>>> Flatten usb controller nodes and update to using latest bindings
>>>>>> and flattened driver approach.
>>>>>>
>>>>>> Signed-off-by: Xilin Wu <sophon@radxa.com>
>>>>>> ---
>>>>>
>>>>> I tested this on a CRD and an x13s, both work fine across suspend.
>>>>>
>>>>> Turned out in my local experiments I made a typo in the name of the
>>>>> interrupt that was carried over to the big node..
>>>>>
>>>>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>>> Tested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> # X13s, CRD8280
>>>>>
>>>>> Konrad
>>>>>
>>>>
>>>> Unfortunately as I mentioned on IRC [1], this actually causes random NoC timeout on reboot, which seems to be related to pcie.
>>>>
>>>> [1] https://oftc.catirclogs.org/linux-msm/2026-06-11#35405057;
>>>
>>> Ah, you mentioned this:
>>>
>>> https://gist.github.com/strongtz/50bbd71a9f41d0d1aa9849b8cf1dce21
>>>
>>> This is an attempt to read CONFIG_SPACE+0x0.. I don't really know..
>>
>> Could you try adding something like this
>>
>> diff --git a/drivers/pci/access.c b/drivers/pci/access.c
>> index b123da16b63b..5e08cb239e78 100644
>> --- a/drivers/pci/access.c
>> +++ b/drivers/pci/access.c
>> @@ -43,6 +43,7 @@ int noinline pci_bus_read_config_##size \
>>          if (PCI_##size##_BAD)                                           \
>>                  return PCIBIOS_BAD_REGISTER_NUMBER;                     \
>>                                                                          \
>> +       dev_err(&bus->dev, "Reading configspace+0x%x as %s\n", pos, #size); \
>>          pci_lock_config(flags);                                         \
>>          res = bus->ops->read(bus, devfn, pos, len, &data);              \
>>          if (res)
>>
>> (perhaps with a WARN_ON(1) to get a stack trace and only print for the
>> crashing reg)?
>>
> 
> We've seen these kind of late access causing NoC crash on S2R enabled platforms
> before, but only during system suspend, not reboot. Due to various reasons,
> kernel tries to mask the PCIe device's MSIs very late during the suspend cycle.
> If the PCIe bus resources like ICC is disabled at that point, the config access
> will cause the NoC crash.
> 
> But here, the crash seems to be happening in the reboot (shutdown) path. We
> don't have the shutdown handler in the pcie-qcom driver. So the PCIe controller
> driver is not disabling any resources here. Since the crash is being caused due
> to this USB patch, I would assume that the USB driver ends up disabling an
> unvoted shared PCIe resource in the shutdown path, causing the crash.
> 
> We need to find out which resource is being left unvoted by the PCIe controller
> here.

Hi Mani,

You were right about the missing vote for a shared resource. I finally 
tracked this down to VREG_L9D, which powers the PCIe QREF blocks and is 
shared with the USB0 PHYs.

With the flattened USB controller nodes, the dwc3-qcom shutdown handler 
can disable this regulator before PCIe is shut down. If a PCIe link is 
in ASPM L1.2 at that point, it can no longer exit L1.2, resulting in a 
completion timeout and a fatal SError.

I've posted a fix for this [1] and will follow up with a v2 of the USB 
flattening patch.

Thanks for pointing me in the right direction!

[1] 
https://lore.kernel.org/all/20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com/

-- 
Best regards,
Xilin Wu <sophon@radxa.com>

