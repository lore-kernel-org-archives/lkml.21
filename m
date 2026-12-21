Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861269;
	b=fe7axd2kJjJMYH95OaYgbzQEjgLjq2YQQri0H64yetekSbahaQ1gnFSDITyzpniFfBL+
	 gDFoNxwWTebd+D/EviPA8A+2hyJ1EAtXWDQ6Y4hzQ+ZJ3s3NYuV85HBZLjddIE7XN58dg
	 b4DGwHD0/WsImT88xy7YrNLTaRP34oTrm9w5HMMUgTRTTPqGSCqFsz5WEM9LjvtGG32A8
	 R3EDzAcq+pNGrlxMlJGzmcTsVjMhJO0TfshCANXX/6k3aYb3Yq1bzE6ZJwJeap2wa0FRv
	 U9Ck7T1F54p2hUD5Dem3j3rKqN+xYL8UkRGigabRI/dD8Clj4of7HDgJs9d+4LnZYgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
	b=o5jHOQcaVcjQ7Ph10XBrL1psy0RY+uahNpalfK5/OQBtFSBybUMLqzkPGKicSEH0AYKb
	 ysWnaJrux+YxAyRO7lfATGTWLVoQz79qRtE931XDMvkDiyrWG+qfH1+ci1eh6o4UQUe9T
	 jnpcU5px2nMeFyNxqftF33EoFDND6K5liccUuc8LiiIVPhXR/MlEv9/CTDPpFn3atybVW
	 ZMGfZBB1vqu94zDLMe1YB/pAQUX6CKuADWfyN5b+aZjXtbsp00nYSx7BGQ2q21PExjSJY
	 PFlIvn7+sS7biwuKtvr1IufUgnmJD4VuDsOEl58a1t7OMuq3NDEZ0nBo+JpwyX5hH1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9o5nOkd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OzEUMsdy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E2E606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E2E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9o5nOkd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OzEUMsdy
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV6aj345725
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=; b=U9o5nOkdZ5Pp4oAA
	Nur4ZMj61sfgykR71N01QezABPKdxiDiYe/QvcHUIU2VjQah9b7BItwG2X2NHaS9
	ryDzGthkgCQNLCcIw8s+cmT7n5LCFE1CqayqBeMuiMJ7NvjZ8x8cqX8C+p5B+WG0
	/x/VDy9kzucwtC2Zy46xZ2zNT7S5twsEMtHDRTkpBNL9ZQ4wLRppkCpCxKZqj608
	v58Ji+aogt4eVm0yDz4DAyLCZoQ3NiWqrbkII//RqAygFH0Xw23NHlNcZJmgjlCw
	OIqA2aX7DK3F/fvu8r/gGqsYuyNrIJFDpSB/yTMFtSYTCzCVyBbrGXPeeqNHhJ9+
	gjkh4w==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0jdm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:54:28 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1a52f8cd1so175684e0c.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861267; x=1798466067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
        b=OzEUMsdyWJkWAoFcrB5t9kRx5vBouCLTfMQDbUblGOTLCa60OOugaEb8E+T3YZiVfg
         4FM3qleimz8GPdNAXFC8kcMumP3/ZiBXXqX6C22Bb1qhXvxRxCKnFmdvUWYjuSTM8SrO
         XtfeKhBHcx9Lj0iKKpcMBskULIK+xKobkN5cWKSD8UfYuuVMLWPqRXf7rzPfM7uvPLl4
         KyJUb8Ot1idY34fYW3nTKs2elu5+BJlVof9N93bOEX+xj3GehzZXn+xkTUbPopi+WPqY
         KiTD+pwBJy6D9mCs+TE0+j5XWkz+YKkGGwCGISwwKkDD+INpyDvh4mdYPTjJa1RYfFkR
         O1hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861267; x=1798466067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvWRFIwQwCjBb8HfKF0cW15IrWvh5GKQOrJpJnO94fM=;
        b=ng8KP4O6rDxsy0FF8aIFAKSGvja6UjEFU3a0sY9/LK+OMAF9ThjyEHf2SXp+fekibr
         IMFUFkC7WplKxg3W6avsBIIHm9VXBhScY2UJdyz2emg5PArbTdD+gSTS7vvKLpY6Uo2O
         AGVCpUxzQN87RMCyOHr9dfD0WgxXGNc++BCqtcw46mFyI6SysH+ibQz69eowCgILNaHg
         pjd2iQFwnGPmXRSD65rzS8Mx08toZKb//pXsU73lBue+uVD8DlXOdleJk66pXGtb+XwG
         mVb9e11dBkx40SalsDYZQAgb3frlL89NsshlRQequpYAIhSFhJs6L7jFzhMusMvb921C
         KMrA==
X-Forwarded-Encrypted: i=1; AL+hErHBv4v5wOROMZ0rvXigeabwzKzObUfv4eccYksW1IrWEPa4cTK2SMLKMOt1cv7b98LQk/U+PhET96wt0lI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOjj0suzXUe2bTA6lyDBldcU9fB1U39kMAnCnzASjjqxHT8uL1
	4zn+SXFvp456u6Ky5b6ePcN8q2sw+CM+TnedN/p2Kzf8gs1AiTsBoebAE2k6418NFiLrZuuuR4b
	Xa9nK9jc2LZ6TtZJW4dkOWu9Y8MozvkZEBFaldvitRIBfA+ETAjfRKwY/BMSes12KTAs=
X-Gm-Gg: AZFdTZfgI6qY+eiS4YfK2xUtCXjyVOqd2OmgMnVNskWLn9x5hkNxzdL0nTXFM+iAP5J
	fgfbbcnR/ZnlLUoW8eJTCxfCZrIA0RFu1zOWVm8SjyTB1x3q01aYLpSakZhzzKU/OIqKksgK2Ey
	ZweDPSHqm8+iR8k9GEQ4EE5KvXPqe1SDfzFxSoBQkUWu5dZ4uPaaKooXYkZ+2ynKbf+6X5Wl+cG
	q1qXO/18AJEqWVC4xJnNMNkKldv3SY5oQpPebFlA3lU1o7x6oxUtSJfS+XqLFe3LiemJ/e/1ViP
	nCRtxl2VwfFjxn2A+zqHA4ZKilJjmYRw7sYZQ5liW1s+IYCINXYju3VCsiiylOJzoB6p+4ux056
	SpK3+mjr/XUHgedZg1onNf+pAfBjskhAYoGpz6KLaD79qSDFxtgQx+errKyd1T8OkHzDmVQzeeN
	v1cp+XyA==
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1658285e0c.2.1797861267131;
        Mon, 21 Dec 2026 05:54:27 -0800 (PST)
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1658252e0c.2.1797861266679;
        Mon, 21 Dec 2026 05:54:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca67esm174012066b.26.2026.12.21.05.54.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:54:25 -0800 (PST)
Message-ID: <0813f42d-5cd9-4e30-9216-dc5765da00ef@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:54:21 +0100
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
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: Luca Weiss <luca.weiss@fairphone.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
 <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXy7DPrEtA969h
 9UHVoZLBLC3HTyCjejvL65BhxiOwFvk3ZIw6JsOh6t5rCcYcFLj60bVgLKxRKnYD/ypWkRe+SHc
 mcodz1G/S9s3boI0mS4uDz42RuDlAqtQMn28WIy+yIGJIs9JOfOMiDfQ2tHf8B+zQ/mgHHKB9L7
 vjVAHH3cqDPyFxUh0DCdQBsg7pOY6CqDe2I7+jcr175bcWH2DbeKx4e34JlD3PyTzfKPtxXNpjf
 trC+IELcpje/XuSSVzw8C7W04F/9bFIE7TnJfGnwo9J+cqyOivHCA98snDLi5BQkwCXZ3a3t+Oo
 MLGB4cgcEAxreuXxmeoY4RdpkeQ6tuCQktLiGcTVJDfx/iAsTj3foIK/Y3FRrzg1IOOIF9xT0+U
 nzPK6ym3t+3DIgdexcbs/lyPrROGiRZHoHSOlku3F9wyG6AW7xlBo857yQRs8ZTFg90vIfOSsXl
 +PEUixzREyBsw6f8CUQ==
X-Proofpoint-ORIG-GUID: Ofnmsp5Dn9PpkueUHGFAG_rT0EllirC6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX8XbJO5mSm6K5
 NNQZsendbwUlvscgVVX0zjNMP6OnDaXwQatNT2lr+BAUqc2zaFFKGUEV2xEx4PTTNP2RLjHI521
 x5vogFT+IuhZkM/f8Q5D3qUlOl68A9E=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b292f94 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=6H0WHjuAAAAA:8 a=h8cxa7mbKYcinOmVvBwA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: Ofnmsp5Dn9PpkueUHGFAG_rT0EllirC6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

On 12/21/26 2:03 PM, Luca Weiss wrote:
> On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
>> On 12/21/26 1:32 PM, Luca Weiss wrote:
>>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>>>>> function 2).
>>>>>
>>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>>> ---
>>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>>  1 file changed, 10 insertions(+)
>>>>>
>>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> index 565752af2204..b846af3f5ec3 100644
>>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>>  			status = "disabled";
>>>>>  		};
>>>>>  
>>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>>> +			compatible = "qcom,spmi-clkdiv";
>>>>> +			reg = <0x5e00>;
>>>>> +			#clock-cells = <1>;
>>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>>>> +			clock-names = "xo";
>>>>
>>>> I think we can skip the -names here in bindings
>>>>
>>>>> +			qcom,num-clkdivs = <1>;
>>>>
>>>> This should be a hardware fact (# of instances of this block)
>>>
>>> Are you suggesting to update the bindings and driver? Both are a
>>> requirement by bindings+driver currently.
>>
>> We can surely drop the -names requirement (as it doesn't impact
>> anyone) and use index-based lookup (since there's only one input
>> clk that's trivial)
>>
>> For the other property, it seems like there are no in-tree users
>> of this anyway, so perhaps we should just add another compatible
>> (pmk8350-spmi-clkdiv or what have you) and not require it there.
> 
> Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
> DIV_CLK2 0x5c00), I think it would even be reasonable to have two
> devicetree nodes for it, as it's probably just hardware copy-paste. And
> I'm guessing they're just completely indepent clocks with no need to
> manage two clocks from within the same driver.

Indeed it seems like an exact copy

> Or otherwise have it like the PMIC GPIO driver, a one-line compatible
> entry that defines the number of GPIOs on a given PMIC. We could have
> the same here.

I can't really decide here.. maybe it's 51/49 for separate nodes..
unless someone else has some meaningful argument

> Most PMICs seem to have DIV_CLK1 only also.

Yeah I was surprised to see that too

Konrad
