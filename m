Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856356;
	b=bGL8ylkgQr9DaTKPcneeu7YOULzNlfHWvEQ+/6lv6OLMya4J4/RNeLGgyk2DRXtpmIMk
	 31gXUUI6Hc8oF5t/gEGzo6Gr3JynE3Azcq/eK3C4mlrWch9iBqmvzNzAFsbKlOG1/NmJk
	 L5avXbexODzfgPyGFghfeERwpH/grvDQIepIj2OfY3LRNJ3vXG6u75ZsOqvBOQ/2n09Vm
	 gR4Fa08XdW85d67OjaOwqS/HKzoNKAGxXsBEuNgm1dQkmH79J4ss/HpOo3bn3lRqXSsN0
	 id7uzsSxwSkhTF2KRiSl8OVCgDKfmU/3cEgCigta/eEzhE/jh8QmWk30D/VWeQNwBog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
	b=Psd2ErLNuP1oGW4hTJrJrXsbXQZb51XttPabGRllwrlTkdg5qV7Usg2WL9X3w9/vJmmm
	 /W3Ev9sIelGfuJl9vKliWdEEf6V6/bYSdJQBIGvBbsycuxBxXZkBys1kr1zGqC39Gy8KM
	 PSs6j6XEpqhzgi3GLlsQ3AVdk5Ibi/d8mCt9LLzLYaynp/btKOneW/1/X7zF4FbxHToZb
	 alXargLf/1mND0nC02mmnIP80WxHA046ZiWrvk3qs3o4mU3y4GkUqHu+RBXzg7MmlIeK/
	 upyAzcZybls8V1610skyGLgKo+CJpIMJT4cBVtqKZ4U4O+iAT1rb9UJaGAUW6mknxGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Dt/FVnuG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WnY73Hww;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF67606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF67606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dt/FVnuG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WnY73Hww
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV3pt3247341
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:32:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=; b=Dt/FVnuG/iup11OU
	hcxrBmu+j7ZWW9p7/nKwftRaG7lDHoq4fY+jMJlaaX9wVolXv1+51DnQff+19NMw
	udlctOjHwPxuuVzFpDNvppGP8nrjNEenzbXBr4kSvWEbLC/xSKLOZmmqOOKCcDgS
	QdVmKfj10/STW+qzPoZzmc46SJdluwZLhhOpMcEsvxwsHh75pdwpP3L0opgzBKE7
	iQbzkuSgt7cJtQGWf4bat4L0bHKmp3vJRQRR8uAhz2XwV5s0RDYWTblF4bFalxj4
	3PogfhwzOtkOJeVgCM2x3duIjHgXiGvvm5ANaqUsz6hIcJma6gvwuARYeKBad+vj
	bKx35Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1897aa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:32:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94ca150e6f0so99761485a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856353; x=1798461153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
        b=WnY73Hww6gSmXV1pBLLRIAnIpjTj4zFWBqar+vm6Trhp63dyhditNkhMnOIIaqkBUp
         /aBv1rJke4jSIfdkvr5YrHnHmuckA5nLHspV9CU9ICIHZFwqcQxluS1kgy3Zcl1McZLV
         8dWj4UiGhal/7Jj/0kgW47mng7SLQZGQG0Dd6fOnTYRdVVtXrgUolV6NypEzGcRFBHZx
         MyV2Qjazur4oX8RU3avA+8ggqvj63+EUO0z0VwwWTNE2UZ143hNRY8XXnbYDQvucvqqX
         rBy1Uz3wdSE7byCK0QiKgVWQteo4ycm5Ic1DmewXh7uegJGpFC9Fidz2GYSW/lA7Vjth
         wYcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856353; x=1798461153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ftkyeCXcKTyX1z/gQsdmpTFVy0/51ZCjV9bgvKWgLTE=;
        b=odscCdmJmMEJBSlwLKtXo7NpMrt7HbgY9e4Fptne4woAYPFB8+bL8jM3x6Mo7HhUdq
         Ef+IsNKKQMQrcWVEvryANHC/qqmX+dTnncwaqSxz3d7fazn4YjFUhVwUCi1B9jcolCRz
         sR1psA30XnWMnJwvUL2c/j36aDRICCOPMzUg9HlqJyrBQYgJg2xK2jRQKte4AGzNCUAe
         T+X12VrfDG4Rw8Gm6ZBpU7QSqMLD63JY3/53L1cx5bkfk6XgNfhJLWgKDJAHVGL9dW7A
         1juRNDNbbfZL9WYPaHFDXk7+pmqzozLAk/eTWD/9b+nqdnLWzBs5Qq9BcRjinnMcv41x
         HNKg==
X-Forwarded-Encrypted: i=1; AL+hErF8J5EKEtLXwliPC4Q8gOtSuLMjZDkhXrxDhHCsClgFw9wrLCssKrIxCZGVMDnNGHV5LmhCnJaVzZNBJ04=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgA/+xctgaMPsWdxhnB4nHE092OYagFETaMzOrdxv4NjZqr2ir
	1kOd6hIP+o3zvrK7Y5Sg4W3DD7Ui2wpG0PldnjuXpAgqrhwNYfSd4VaSy5qe2jS5WV3BsqL3pzp
	0WCRgIT+LbKsRvMFrh2BJha7Hk7lHgvZmG39T6gpx/dcc4+qSGGp+A1brrOXSGjiiF2Y=
X-Gm-Gg: AZFdTZe/YYbC/IAeiS7yx3KnSCHOGcnvmEa9nTD8X7gHCtT+Bmzxfcz8NzH83NTocs+
	CdTXDLvjFIYYnYxk6axJqMvGKVMIqaxTT9YWm0A9pX8mv+5WcRgQfGycn73k76nBvhbB7brwex8
	sqBq/k/dUdx3DkOwNf7av7P8lbGcM1AvIZ64s+LJ5mAeBOR0EKLaLv5kmxyKU6zEvmnxpb70S87
	xQDGuk6IsR4p4aTUdTla1DRvrroTMfraSZpFi+elxtQgQ7InWwORUeU8BnjJWZK9MAggh0ICcmk
	/zIOl0CW8oFIFv0MBX1/e34cQL+wVQWSDSzgqQy4Az+DnJucFnSkiKXnQhcgpXHeM4u7ulrnihR
	Sp6BE5npnBFuY7+nuomdChY7xSQCwuebmzNUIOSSsNYlTPM8d2aLtmRbcq6PhmClsKFxj++AuCH
	EFnRqAiQ==
X-Received: by 2002:a05:622a:5d0c:b0:560:79c9:dfef with SMTP id d75a77b69052e-56079c9e180mr81145051cf.2.1797856352919;
        Mon, 21 Dec 2026 04:32:32 -0800 (PST)
X-Received: by 2002:a05:622a:5d0c:b0:560:79c9:dfef with SMTP id d75a77b69052e-56079c9e180mr81144421cf.2.1797856352338;
        Mon, 21 Dec 2026 04:32:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f32f0sm172541066b.45.2026.12.21.04.32.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:32:31 -0800 (PST)
Message-ID: <f5b268dc-f88b-477d-b53d-4ab1d4a94a74@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:32:27 +0100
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
 <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: r5h_WRb6sk6Re_AsuzSQdolHIxLto3sC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX22PRc9kc+t5/
 +sXNfRZ2JK4hX253b4p9MrXggakS9MUWJ831chKXNaDI6H3Jpd05Hht7m2ahnXkJvJbarDOqZtI
 nPsOobc62/H5uIObngUFZFu6ckksUJo=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b291c62 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=6H0WHjuAAAAA:8 a=FearJ-wFB28NQ9P2VLgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: r5h_WRb6sk6Re_AsuzSQdolHIxLto3sC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX7Cx2AQ0bS4/O
 vuH6RebIFmiKAXeXrlt/qOPaWCL1DffuGdigOSr/kmn05fbygMQlUlVtht+Gf1SztKTPEozF5cS
 0rYIKA3PB98tdWAFedI6V51Ch8KzD5P4g4TFWDWZbIZNmj1Dkj9EYTSisEKVjvr40pW2A4w8TjX
 fcw369I2szhQAKbypCLEh8mLK/3SMSW3rNmowM1lx//1T8ppt7x9p0BQYYOBZ26f7KzXdyXxw6k
 bw74f+frcfWT5oFUQebFh5o8NGh0VdNJZxx97x2Wksfzlpa73DL5A6OXUarZLXuMoc+3JVmdA8P
 KxKZUkECtDihd2I0otO/Z+ZVn1YNMhhPJpmzDns03xqQjGrlEaywyGOPLDSWO1eCziy5b7js61D
 Je5Dl17Uc4KB4Tn+UMa+gitcpD/d8jJVLGK0w3utPJsWuJ9P6oDoMBKY3qiYwrfbXRp48NmbzP2
 U3ZF83N3lI4cFtkKCUA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031

On 12/21/26 1:31 PM, Konrad Dybcio wrote:
> On 12/21/26 1:29 PM, Konrad Dybcio wrote:
>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>>> function 2).
>>>
>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>> ---
>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>  1 file changed, 10 insertions(+)
>>>
>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> index 565752af2204..b846af3f5ec3 100644
>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>  			status = "disabled";
>>>  		};
>>>  
>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>> +			compatible = "qcom,spmi-clkdiv";
>>> +			reg = <0x5e00>;
>>> +			#clock-cells = <1>;
>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>> +			clock-names = "xo";
>>
>> I think we can skip the -names here in bindings
>>
>>> +			qcom,num-clkdivs = <1>;
>>
>> This should be a hardware fact (# of instances of this block)
> 
> Or put another way, we could do it like SDAM and have a number of
> node like this, perhaps

Oh, this series doesn't add it.. it's been in tree since 2017,
somehow..

Konrad
