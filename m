Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913671;
	b=RMVvML/W8Q1gE8aPWkXqLHceOOzEaPTcSS1K0LYk21ct3R0SDerTY1ac8Ztp3pIX3fV1
	 XIw9fsToMIFCf8d9BRHkpt81bANTPUYxqpojZl1hhHD0j69xa33ARl2khMTgV5zy68kf6
	 7hJV/xuJkDIPVZLAZSvNgiZbVQMYX7VnrWf/tRdMBT1xffmDuS43pwc0v3fTvMQ1On/xr
	 CO0tQfnqj11/16/VekN28Y9N8bI4FjHtov8467zmiboZtsTBo/LEGu7Ul47nPTG9Qe2lU
	 mgb7V+wzff7KzAImntBFMw7KYVaOwv97mt78N7+BnY0ISJKpwR0SMw18eXxM4veSDEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913671;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Message-ID:Date:
	 MIME-Version:User-Agent:Reply-To:Subject:To:Cc:References:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=aDfAzBKkyggWomqw/aY/igVF7EeeQoTSDkcinEk85gg=;
	b=aA8kVOo8tvBHXsC58VGEKjkdw/FBYyKhUgDpOogKzCykLNaBAsvIPQvGv0gM+Ot7N92J
	 wXvg9JA/gbVr2JFJ5/X6n7EYK4kPzvIyYzSRKcyY0hjlW7ppZLgixOGqxEXQPFFuqwjAF
	 gAfjZ2nEJFGOjhzzJIDvjY+oQ/GrJ1zCN7yptkcQoPTRQ3dB+BXXOoQz8y5FTI1FJOjG2
	 pIEFgyOsHjna4yCPVMQk2sH8Xy8ke/tM57dOjb5kvkJ0Ehr6KsZVl6A0PNJ1GrxLTu7Iv
	 hjYo1AI1B7Le9RmqR9WH6ZzffYrjbzIX30tob6SuCuL+Bizawz+Im/gXfqCwVC7+IrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9481C606A31A;
	Thu, 10 Dec 2026 14:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9481C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1796913627te750d991
X-QQ-Originating-IP: jm1GEUkosC2n+s4/wKa5eHFPJu2L5PSMPykckQ8ZbGc=
Received: from [127.0.0.1] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 10 Dec 2026 22:40:24 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 11844946607687347940
EX-QQ-RecipientCnt: 11
Message-ID: <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
Date: Thu, 10 Dec 2026 22:40:24 +0800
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
Subject: Re: [PATCH] arm64: dts: qcom: sc8280xp: add missing Iris IOMMU SID
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dragon@radxa.com
References: <20261030-sc8280xp-iris-iommu-v1-1-1e3fb8562b3d@radxa.com>
 <e1d97fe8-3af1-4429-978e-9f2ce59e87b1@oss.qualcomm.com>
 <A31EF798FBEB36C7+17454013-501a-429a-8918-1087baefd339@radxa.com>
 <8771620c-3ef4-4d8e-8c7b-cfc7681753c4@oss.qualcomm.com>
From: Xilin Wu <sophon@radxa.com>
Organization: Radxa Computer (Shenzhen) Co., Ltd
In-Reply-To: <8771620c-3ef4-4d8e-8c7b-cfc7681753c4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OQNQM5UP8StMUhPdpvicxNpjxubueZFV0VxH66/td86ZrJppEhKkKJZl
	Q7AD5LHNPME22uQWIgxVvocw9KBhedVVfou+qd1fH7JmiyoYhKG2bz36M+B3mtw/411RNlK
	i6mzdgNm1JpY0lnatR8hK2aicvki0bNYFLDpkyJuhYlGr87anw/pufYh36mQUb6X3fpECuT
	9egfX0Q59t3lPh7R56lZYPedGbh27ZHzaB5db5DDJ38kvXcFwGEGhsFWuM0p1MyOfUKNpm3
	EOxaCaJrfQCnMC07AqTYG/AA9M8gI9SncNNH2zJjAemn/vdbd5jnt3DaQYU3tbl44NY/mOp
	YnTfYqIp3UQubmwO3oHb8pU7dGoj4LhF287Nseccktz9b+pv5Riw7DGaSUzngg6ObTqbm4B
	WHwHbkQsHZcZZ9GBgvUcLmj4QuWiocte5mLihgiUGPQpCXiwvn/NqVxZyytuFEtXbI6XOtx
	Rb6zpA5JxPv0MLBf+ZtRWM1qgIvo3WXNq+T0W/62XHRd1NY8iZ1DSHpwbQg0SJNf+XsirI7
	d3ToRoJ38mEpqEBFZRm8CY+d6682Eta32qG5H8P0sKUWAu7/HCWgydW3qWEOoWLT4cYU0EU
	q+7QQHQ/6klbWyTjoTxYdg+YHnbxOKLvjbVy46hyeJOiMvgwaIIVjsrNC9vr8lHFZVqnXp2
	3mFaQBGMzFgnXc4OvbzTsoN9lV8jqFCu1y3Jt+hQfkWjXVv6+0SxUpxnCRn2LRv5Ciajumg
	/iYJIN5zAjaUkAdJc0yFm6MwpN1Uw1jdZKTWg5X0jDPoFyA/kJ+YRKuccIgcdtCaW5HzfIK
	kBJnJklkNMOdUp4yiJgo/zRVa2n8Q/XzrkxQZV3PrGIfRFyy33xWO5YXcMZ4FMxPHn7/JDD
	M5FUcvYmHvo2KX0arb2nZXTlduECXJo85AAy0bquy38Tu1a/SBvz2gh35R0xuFNEfdAkjua
	1lbPVX+KAP5Wp7pjiBxFO6Dkm4+Vkx6BTlQJRv1VW+zYAxqLH8iaW8szJwvywsdqUh4Yrib
	pnpzMwR4SylmGdM+gNl+SqRv7DcXd4AXodpgzCpftUItpez71RmWWo3Z3dqTOw6+JuD0uiw
	+BGmdKtzzyM
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

On 11/27/2026 10:21 PM, Konrad Dybcio wrote:
> On 11/27/26 9:31 AM, Xilin Wu wrote:
>> On 10/30/2026 8:54 PM, Konrad Dybcio wrote:
>>> On 10/29/26 5:14 PM, Xilin Wu wrote:
>>>> The Iris VPU on SC8280XP can issue memory transactions using stream ID
>>>> 0x2a07. With only the 0x2a00 SID described in the IOMMU list, those
>>>> transactions are not attached to the Iris IOMMU domain and can trigger a
>>>> non-secure SMMU global fault during video decode.
>>>>
>>>> This was observed while decoding H.264, where the faulting address fell
>>>> inside a DPB buffer mapped for the Iris device.
>>>>
>>>> Add the missing 0x2a07 stream ID so both Iris access paths are mapped by
>>>> the SMMU.
>>>>
>>>> Note that the issue was observed using Gen2 HFI firmware.
>>>>
>>>> Signed-off-by: Xilin Wu <sophon@radxa.com>
>>>> ---
>>>
>>> Any chance you're running into this?
>>>
>>> https://lore.kernel.org/linux-arm-msm/20260926-vpu_iommu_iova_handling-v5-0-0322ca5dc10c@oss.qualcomm.com/
>>>
>>> Konrad
>>
>> Sorry for the late reply. But I don't think so. That series is about context faults on the non-pixel stream when an IOVA lands below 0x25800000. What I see is an unidentified stream fault for SID 0x2a07, at an IOVA well above that boundary. This is from the TZ log, captured with a minidump:
>>
>>    SMMU:>> 0x15000000 NonSec Global Fault: NSGFSR=0x80000002, NSGFAR0=0xcfc03000, NSGFSYNR0=0x2, NSGFSYNR1=0x2a072a07, NSCR0=0x280406
>>    Fatal Error type: TZBSP_ERR_FATAL_SMMU_FAULT
>>
>> 0x2a07 is the VPU's non-secure pixel stream, the counterpart of 0x1947 on SM8550. The Gen1 firmware sends all non-secure traffic through 0x2a00, but the Gen2 firmware puts pixel traffic on 0x2a07. No SMR covers that stream today, so TZ resets the SoC.
> 
> 0x2a00 is the video non-protected stream
> 0x2a07 is the video non-protected pixel stream
> 
> I believe the subnodes patch will solve your issue too (and also
> guard against the iova limitations)
> 

You are right. I tried it on top of v7: with 0x2a00 in a non-pixel 
subnode (with the iommu-ranges restriction) and 0x2a07 in a pixel 
subnode, the Gen2 firmware decodes fine on Dragon Q8B and the SoC no 
longer resets.

One question before I send it: SC8280XP still has the 
"qcom,sm8250-venus" fallback, and Venus binds it when Iris is not 
enabled. Venus does not handle the subnodes, so it would lose its IOMMU. 
Is it OK to convert SC8280XP now (and drop the flat-list v2), or should 
it wait until it is moved off Venus, as the v7 cover letter suggests for 
VPU2x?

-- 
Best regards,
Xilin Wu <sophon@radxa.com>

