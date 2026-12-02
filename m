Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209659;
	b=m9ni5JrWiKeczRAUqssvY87vEZkAPGj0ckFVtldgyt//ubyrlLIFjXVj4c5A3r7LONtD
	 7k8WtQSJOj0rCM3fpGNCcp4ezf1b25Cq3VDp/TDvu/GjPEardwTM+FVwGNK4+rfwGpag9
	 vv6pXualZxgU2eMY9sJx7CqXpMZeXx0VfsGzMzgNK7DAeqBWrcdeiKTdi55BDEZGzurp/
	 UxGnGJVekDDYu7FO0uJOyfaamOYdrMgBXI0NQVYrypesnDedJUggXKQtWzJDpOT4oMSf6
	 Ho23zU67ThANMqbiAbu7DhlZyVIsrR6cG6jDERW6hb8PuH6LPhY+H35EodNJAgIK7tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
	b=k1sQvFZUKwtZt4EgUxOTcA8grcZchWkuTOrrgHs5yWF6Aj5bRPYq9umwxOak/eM1pw5x
	 IvGqZ3hiR3C5BSSsjxaGI0TEamsHg43h09OuMS5c5IiRjLDz2Z6mJ6Rf049svHBUYYDPF
	 zUK70BOHEj2nA1hT384XfwxfjsVDFQRtS5p3soFZBi1VOI4lHiuCYvl5Q51lWr8U6RRyM
	 9/q2D8y/rh3VzpykW8/i5QBb7poTwt+WbSpzu+ApT2VL2rYNjnDwDcZDO7C51gVOf/XE+
	 PKGcFRcIAo1MJfKQtr8AiTuVqtO2luPp1zygJ9HUn/yk5mqNJbkrT4CZmJ6YLDAHFuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oBx15SaW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qu3KUzjA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82DC606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82DC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oBx15SaW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qu3KUzjA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p3SO854650
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:07:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=; b=oBx15SaWDdABfNZJ
	HO9sWzXk2nC0PQNGBzDpM1n0r0UWl4lkMHwRDeLdOCNcOoL1cAeOTRWfTBmi3He+
	Kht3WQGqOrIFg1enrXWkOM16P4JDLlaAEYwpkGlB5040dk0+ZAY+A0k+kv1rfhIG
	mwGy38KP49E/MS0D6VGCfZ+y9GLZC1+NGiSOZJoZsfLaoesAIF1U/TqyOFYHbrXN
	fYwCcF+is3/LoLBGC+7QNi30I9jOukPOVHYyEvLM2Fjp1Z/+zyJHeWqz38eLTvki
	zj98eNut0r8Uh/lMLY3QkYqhAxMZxjHh+GcB6mxyO1W5PeSQOVSHR0bhxqJ9weAJ
	FpaIuw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kybb46-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:07:36 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55df0f1283dso56346681cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209656; x=1796814456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
        b=Qu3KUzjAcMYc8Hlz8drwQa3/yzqO7gLFqiBXUC3Mk9+7Euij/6i/hjHdOr2Nye4PZ8
         MZKflZay+m9mr9eoQablqxeneTaksSkb2rDAb38PgmeMOBIpLFLEtTjEf2ItM+AgRNO3
         xsSDmbnjymEc2BKmnOxIkiL5C5HyVIKfOOYlKP55SxTI2fDMHHFWRXrl0IC44KaqDAti
         iQODDHcY0GpANNUjWUq38V9ytENx9S7yjHgpOfsQiYoEqZEFfweHTrXTqcyf3UPjc7De
         F0UT5YAuGhJhV+Pod9lpAkEsJeZmIPmcZYAfOmNGroSmvdv343j52tLYf6xkJPeUeaDp
         eyhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209656; x=1796814456;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
        b=M9SHaEN6/0iXTCB9rtz3EOIxptCqu6wyhAir8ahyAxqO4YyznaPJXBm1uz0AfxsL5j
         EG1YFT70/myh9vGbFlFaWSc0v86/FYg8Io8RBlS6zte/Aqjac5qSYyzg/Pyo3dXjvByR
         p6HpTCvnek5CjUNRHIRJE9S2uZjt0RMbUy4PcATnCBSbzp/9PcN8J/nB8f7EVZ0V2nUK
         ajvqhlXFcCwu7DLRjk7HNd21jisEp5t9Ekwcw7OmY1w0aPB6ib8+YqtsF2EFDZRM10e6
         8j6DNjpoxPHU/kIf7gD7duMWkIk/9z+Fyg+b/a8w95dbNX4QxsLjiTOyshtSpvLRGa2q
         g0cw==
X-Forwarded-Encrypted: i=1; AL+hErFpqQ0/4D7YGGuPr57Two/QuMlq46JukIw1VSS9+2ycWTYaFkhQyoD7Eiyujwl4km0+4u5/z0hCx1u21h0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RvZy5yeObwpM2d6OceG4iIoytT/ld/+LuVHctNYpxhzs2u2hz
	30Kfn0TkgDP27HgsXLL0q+MD1oKEb0sVdxWvoooOcjvNA7psyzr02r7FqwmtDmLXmSmSA+BQZyt
	6a1pddhh92R01iiJhkuKDorIXn57P8TMV1swb2CVfqgwbEpSnnLF0Zisfw8vGIGDz7BI=
X-Gm-Gg: AZFdTZdqLUmXchqK2SHs3akPfNvM9FNGPHYsvdJRyul3xBbXqJy/U6dfz3liDzDdmsS
	itniWr0s7G3jjsDiVGKMWqi5Ww4lNCaT5s2k7NCEkQ4tWBYyxgYy/dQ3HzCD/KvUKJVfYPhS4Om
	tKCmeCmBzOKLwejhPrVcD0/vjFgn9MLYU0AQPsIxGgTLFwCR6t1n/YRj1jxDg5LhbNqef64m3ua
	2CaDoLPwwVTSRj7a9JtmungRtl4ZtwsLFVNlQZMyRMOapt9/H2z3ZgacjXNoWB1sLIulTbqwG+P
	uBZjihATwL3unlcC0S/Qme7vyv0Oo1cwBc0oNAwaGzYROwbwn3pFHnfnwkwcb0EW8MA5hU6JWMo
	LVUy+82sGZjj8DyNGiEonPwWMbMCoEREtWiesfc3iYBpA3EfV0SO38YEuvDdZmyyWYXHK3DQ67e
	HGQrhYAYzwefnbGvImNdzDZ1C7LrBakA4NP9hT
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id d75a77b69052e-55d76ac6dc1mr784257111cf.67.1796209655835;
        Wed, 02 Dec 2026 03:07:35 -0800 (PST)
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id d75a77b69052e-55d76ac6dc1mr784256571cf.67.1796209655330;
        Wed, 02 Dec 2026 03:07:35 -0800 (PST)
Received: from [10.111.164.109] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm342719056d6.45.2026.12.02.03.07.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:07:34 -0800 (PST)
Message-ID: <6b9d0449-102c-4373-81eb-68abc87122d1@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 19:07:25 +0800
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
Subject: Re: [PATCH v8 16/23] arm64: dts: qcom: sm8750-qrd: Enable S5KJN1
 camera sensor
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-16-a07210023c55@oss.qualcomm.com>
 <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0ffbf8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Gt2iTHt2idzIfhRJ4fgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfXxXGti6mRzxXo
 TGo89bdqLohLpJTF7PAyqb2oa1hamGq6Hwv31SGAm3KS+eeYKcximVzxkNzH7IF8uYVvgW21I0/
 lyawh1MRmwR2kLNFWZTwvc8KXX8PIhU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX3Y+PoCGjCq58
 YE6F875paapVHTTUlm1TDfJlclYLcGGqG8YLA4CO+cwh60arWPGinVYhfegnIEURFi1Oso2rvIG
 oG3Zh0smGOBHHch/fotVPHmb5JklMoh59g3YPw/rrRanoa8IRkf2jar1aS7MfMyylo4H/cwEFKQ
 Be6UfK8MXZn1DtLvuV35h3HusqMGR3r2ybJx+lbHumARNzo2z4xHVRDY/Vd3YZdJ5Fl4ZLjtSFz
 VVV1FhKeK2A68RhbPvxPD+DiDDbKTZL+Gv3UbjOc2aNMvaXrBQW/8L6xAb8j+5BcNKjNH/6wdua
 /b9wFRLt2dTHWDBWSEirsSRsx2BKLeoL8DuNBfR/9K8O9g7cpsCt2dVXpG2CDzwuEmUccIDwbzG
 wmGEqw2aEK/JTr9ZIMztr4sPBMHmRsFGTZfCIcBkeir2aXWo+iWLOxzdBkb1CbPvmZjI2eRLNHo
 Mt184PF3FPoN0uEDpXg==
X-Proofpoint-ORIG-GUID: 0j1B4PkhFRjOEAc1-QBf5hyfTP-nHiFD
X-Proofpoint-GUID: 0j1B4PkhFRjOEAc1-QBf5hyfTP-nHiFD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020044

Hi Vladimir,

On 12/2/2026 6:56 PM, Vladimir Zapolskiy wrote:
> On 12/2/26 11:59, Wenmeng Liu wrote:
>> Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 QRD board. The S5KJN1
>> camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
>> connects to CSIPHY3 over a 4-lane D-PHY link.
>>
>> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
>> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/sm8750-qrd.dts | 71 +++++++++++++++++++++++ 
>> ++++++++++
>>   1 file changed, 71 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts b/arch/arm64/ 
>> boot/dts/qcom/sm8750-qrd.dts
>> index 
>> 75927e1f7b9ab0316781c64dbcc82d3394c414f6..020652e2b892e5dffaf79bffa139c1f997256f7d 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
>> +++ b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
>> @@ -7,6 +7,7 @@
>>   #include <dt-bindings/gpio/gpio.h>
>>   #include <dt-bindings/leds/common.h>
>> +#include <dt-bindings/media/video-interfaces.h>
>>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>   #include "sm8750.dtsi"
>>   #include "pm8010.dtsi"
>> @@ -858,6 +859,69 @@ vreg_l7n_3p3: ldo7 {
>>       };
>>   };
>> +&camss {
>> +    status = "okay";
>> +};
>> +
>> +&camss_csiphy3_in_port {
>> +    camss_csiphy3_in_ep: endpoint {
>> +        data-lanes = <1 2 3 4>;
>> +        remote-endpoint = <&csiphy3_out_ep>;
>> +    };
>> +};
>> +
>> +&cci1 {
>> +    status = "okay";
>> +};
>> +
>> +&cci1_i2c0 {
>> +    camera@56 {
>> +        compatible = "samsung,s5kjn1";
>> +        reg = <0x56>;
>> +
>> +        reset-gpios = <&tlmm 109 GPIO_ACTIVE_LOW>;
>> +        pinctrl-0 = <&cam_mclk3_default &cam3_reset_default>;
>> +        pinctrl-names = "default";
>> +
>> +        clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
>> +        assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
>> +        assigned-clock-rates = <24000000>;
>> +
>> +        vdda-supply = <&vreg_l4m_2p8>;
>> +        vddd-supply = <&vreg_l2m_1p056>;
>> +        vddio-supply = <&vreg_l5m_1p8>;
>> +
>> +        port {
>> +            s5kjn1_out_ep: endpoint {
>> +                data-lanes = <1 2 3 4>;
> 
> Drop 'data-lanes' property, the sensor does not support any other 
> configuration.
> 
I wanted to keep it for better extensibility, but for now, I think it's 
better to remove it. Will do it.

Thanks,
Wenmeng
>> +                link-frequencies = /bits/ 64 <700000000>;
>> +                remote-endpoint = <&csiphy3_in_ep>;
>> +            };
>> +        };
>> +    };
>> +};
>> +
>> +&csiphy3 {
>> +    vdda-0p9-supply = <&vreg_l1f_0p88>;
>> +    vdda-1p2-supply = <&vreg_l3g_1p2>;
>> +
>> +    status = "okay";
>> +};
>> +
>> +&csiphy3_in_port {
>> +    csiphy3_in_ep: endpoint {
>> +        bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
>> +        data-lanes = <1 2 3 4>;
>> +        remote-endpoint = <&s5kjn1_out_ep>;
>> +    };
>> +};
>> +
>> +&csiphy3_out_port {
>> +    csiphy3_out_ep: endpoint {
>> +        remote-endpoint = <&camss_csiphy3_in_ep>;
>> +    };
>> +};
>> +
>>   &gpu {
>>       status = "okay";
>>   };
>> @@ -1081,6 +1145,13 @@ &tlmm {
>>       /* reserved for secure world */
>>       gpio-reserved-ranges = <36 4>, <74 1>;
>> +    cam3_reset_default: cam3-reset-default-state {
>> +        pins = "gpio109";
>> +        function = "gpio";
>> +        drive-strength = <2>;
>> +        bias-disable;
>> +    };
>> +
>>       sdc2_card_det_n: sd-card-det-n-state {
>>           pins = "gpio55";
>>           function = "gpio";
>>
> 

