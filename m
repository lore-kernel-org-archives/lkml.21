Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130196;
	b=weNZASrlo1eGYQOSAg7pJ2xcapP0CY9spAwBTh1z5fiaiQ/t4KT8ljbAv6p/Fh+Uhc5h
	 HFhQK07iKpyuMGiJPKw4xFNnjgO1exPm6JIZVnRU79BReWJeISH60zxymgKIVUNczkBkG
	 H2YQAHbSkEm8gGvTA9ch7zXO//PUu95GdO0PgFz6pClDnMpI3bwoVHbChh0303fxIba3Y
	 zMzyAIz5BsTVKkhZhYuSkyivKsPk7asKiZC9KfmlodXtBOligzd2zwYPeByS60fsWFGQ/
	 /DxizBVTcI2Rlz6qAXbQ+Y7qPOe8HdchwZM8UFWdsmLUWuU0BzAFzVEC0Y4IvvUAgXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=;
	b=sIojKL+3tLsfFyNaOwrq7R9zEot8xGdWQu87IOtQVQj9P3FhLXEAqR/xiBIe/9/O82su
	 Dg7PFgNEkT+i/8X+LR3zN6heoJZRHDUYyIKOWuA+iLlI4eAXIQCHpdKWFaumpRMbL0LOg
	 frLSgJoBEvAnE4fPZY7dVhuo3t9Nbt9JjdAuUSMdxt9sKRix2JOSaMBxkLW5UHJiW+jH6
	 bryKbh6DRA6C4Hl9yLO0ivpU03vScImmvyt3fZbPdZCK50iDX62Xv6r13N9DeRdCcDIMo
	 7zGHSBCHBwZF7Kq8A/TXMo4zsv+Qm1oyjbEd6EHx39OZ5SPksKPYCZ6yNK0n6dUJBoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOcBs8jA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CtJPOwMZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53655606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53655606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOcBs8jA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CtJPOwMZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1hNi1722773
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 13:03:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=; b=eOcBs8jAGw4M2pzb
	TOm9LxjUqzlHfohDztxvPnYYTRrEIVgjeTA1xFdLrF+P/CiQXIig89+UqCysS+Yb
	ZUWJ05iS8g5CQGldj9Q87o+2I3JEUDKOsc7LaMBVB55B5Xe7ml9d8+ILxgf9Wfc9
	E0pbMwoyQerHHhNgLkAkjnkYM++P7B++LNgobJhNrgG3p1+WBNv9M13zAb78MZvx
	23fjSjmQSOwjhBFx1aMDX+z0hPLwNJJE3SugTcD37qgtPeS7MOB02Tcu1VethZsq
	D/ghTUIc23oZcFwiOq6n4GKIxY3pVBevXmRwi8i8uPdmEmpmWxDiU+YTdrXWNvLz
	drbVbA==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkdgs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:03:14 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71ae7623db7so308968eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796130194; x=1796734994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=;
        b=CtJPOwMZsRD/0YeDRJQH+R3XaHoZsftyrzC8/Ej2QoJTeK9+pxS0CgGVz9Id14A/m3
         Y6M1tqs11P3qu3i7v9UbnYL7SAVdQBcnMa5w3l4qhSlDovLWySGZP5pmG3QPplcFyu0H
         7Xp20Xa/aKnXNsgAcwR2owjdmJ/Gzk1okvfUQ316MnReDlcRohFrGe/xr1orxUji4WSA
         mUqC9Q3wSSerpMxWKzWXch0Lf+7ryXOvD68LOkeD/rn1XRXGq4FzECehWH5gl7PWnXH+
         7C2y2nMrfR+N/6HXZFDfZ7q5oVbABO1i6vXQhNYAr+BY+UkG/mGJiWF+ec1Gcc3kzKsk
         /bCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130194; x=1796734994;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DPoMVDSeXs97HMZGwgRCLcQM74XtjyOBcbYHHGNi7Pw=;
        b=zxgPu2r/CIukjv5BZ/P7xxE79S7lDEKkVYT66x2QqnTigk3uLWNWo+dvaYeBWqk5ov
         mtFWHMwv60SAI3cHKy0YeJ9Ceee3e/HhEwhKKLLFB/AtXiVshjKZUZl9rB2mncLFYw43
         hLoAn+vOpU4J/+e6g9zeQawsITN9eF3OnaMee0hLXXYTrH/jA6LdHmDpRub4BfskGqCa
         9JPiZ4jEcWdEXAJJfOLjto6UkVS8r5WJbYry3oUrLfreWu6d8jOAwbDBRVUXo2IAy3gQ
         oe25AkS01LcWFhpj2FxWpkqR73RrE7ZKWlfaNmkqsHFoi68E+kK3MNZcWdV2SAYndl1U
         LvuQ==
X-Forwarded-Encrypted: i=1; AL+hErFjyl7slzrefxTLavbtnnQNIf6bshfBwDPqWEYngRMAjLUGd8at203t92zjXmr9r7BITQTlc3sRk+CAp+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2ENh7bb0iBrgWKF5G43eI7k6udjm/ASTShFQKlAoqxrzhmL1w
	e/ViTVvZ5AnYlc76Eb9kh2g9Fg2FLQ0Lg3evfQEhKGgIeUgwJlqlwK9mxybozL12/0ODYXs5qQ5
	Kk9fzu6p4coT7Wox5n7jJWdpT8fei2WbGg0XOYUwJi1zBudXsjV3CZSsubktRFula/7xATWziVL
	M=
X-Gm-Gg: AZFdTZfj8A3jDD5wJ+Ay9hE6HwdspfcTg014piKGlWfAfze5A3ea6k8Xy9oo2M8KCqI
	H1IOEDnlq+frW++a8psHeDBPl7rmfSY6EO+aW+E9Vf8qWUz4d4Vst6Qg7+k8jMVMkZu86m/iijA
	gOYTpBNTj6gSOhJSUdstDzbfVisNnq8sEEW000jmWhsZSFxfFA8Q26vo3FJf4SnD4r38cxC3ctx
	tARFgNHT+2sQP4wDZhTx8jBBvYygsSS125S3TUGMkYdWgnrQFcPzFpuob5tUV2TdJIo/yNDI+Va
	iWpHDhanOQgkPo8DvXWqlqpJlu7XS6Z3Yb/kpY55OjmlJG9+feTYfF+6Y/8YBON0KtCa+dfSLLr
	K93LDIQA2pFAKlH8kwB0TrTBQ6VBNGExlWlE1riYH9ZoQW0xIBfpMP79VfBkx05mZHhIWog==
X-Received: by 2002:a05:6820:3404:10b0:71a:c9f5:2e01 with SMTP id 006d021491bc7-71b39379408mr36809226eaf.2.1796130193424;
        Tue, 01 Dec 2026 05:03:13 -0800 (PST)
X-Received: by 2002:a05:6820:3404:10b0:71a:c9f5:2e01 with SMTP id 006d021491bc7-71b39379408mr36809151eaf.2.1796130192761;
        Tue, 01 Dec 2026 05:03:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm14780595a12.3.2026.12.01.05.03.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:03:11 -0800 (PST)
Message-ID: <6e93821d-b095-4f1c-ab0e-b9d1f66c64e6@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:03:09 +0100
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
Subject: Re: [PATCH 1/7] arm64: dts: qcom: glymur: add LPASS macros and RX/TX
 SoundWire
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-2-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-2-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec592 cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=yTDt9wlbDo4IZDgJe-EA:9 a=QEXdDO2ut3YA:10
 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX4oYLKe8e9XRu
 7E2hKn5bPQH/w8Cm0tV1/LAGkXU/zXrqPtlYcG1UGeSsQRG9Ru7Tn0N4PB3+97JeOafXtiWEA7F
 kIAzgjZoyDHaXJ5X6XqE0CuZvz0b9Us=
X-Proofpoint-GUID: Y4rYLalpw4JOeokM4RZaPl3cp8FGNCVH
X-Proofpoint-ORIG-GUID: Y4rYLalpw4JOeokM4RZaPl3cp8FGNCVH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX5iecyGZY+kTy
 nqZmQ7kCs2dLxr0Jsf77U6dZO/obAM6srfOrjp0x8xpvraw5REppn7QzvMrY3EVtsVhbLJKik2p
 d+3MclmKkLV+A2FBevPro0vstC7wXukyMAKslO7PapJlrliHeOj2lBblviKSrRySH8IeweAjfQo
 sSMuQvAenGk/vge8YCCScJmiTqA+QpQUUxdm/FFvyzFm/mOjEZpy4fvVpULH9iKQVo2M94FzHsk
 1yJH+8pL90po0Q/1WWinmN2oQjmRluJHCwK1/AaKPUCA65J30HPGpJCSe1eUe39R/RsL4HZPhXJ
 Tm1tpZTKsXIToro/cfN+VLBu5D7QLgEInrOKgl/ZllhnCn8luUvIUBB+yUWI5leCKeV398IW3cE
 mX2ArR8mQLhxvkXk63thCwQc9YbSD/NYnBqtTggHbSN7Tm9ILuk5PvL5GQdxzgU4158ZCG5CT8A
 vb+4I2e/MQIbQPF3iwg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010051

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Add the LPASS pieces needed to bring up analog audio on Glymur:
> lpass_rxmacro and lpass_txmacro codec nodes, lpass_audiocc and
> lpasscc clock controllers for the SoundWire RX/TX CGCR resets, and
> the swr1 (RX) and swr2 (TX) SoundWire controllers (disabled by
> default).  The swr2 port-shaping arrays describe the WCD9378 slave
> topology shared by all Glymur-based laptops.  Boards enable swr1/swr2
> and wire the WCD9378 codec on top.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur.dtsi | 100 +++++++++++++++++++++++++++
>  1 file changed, 100 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
> index 165dfa11f17f..e3bba14bf36c 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -9,6 +9,7 @@
>  #include <dt-bindings/clock/qcom,glymur-gcc.h>
>  #include <dt-bindings/clock/qcom,glymur-gpucc.h>
>  #include <dt-bindings/clock/qcom,glymur-tcsr.h>
> +#include <dt-bindings/clock/qcom,glymur-lpasscc.h>
>  #include <dt-bindings/clock/qcom,glymur-videocc.h>
>  #include <dt-bindings/clock/qcom,kaanapali-gxclkctl.h>
>  #include <dt-bindings/clock/qcom,rpmh.h>
> @@ -4669,6 +4670,73 @@ q6prmcc: clock-controller {
>  			};
>  		};
>  
> +		lpass_rxmacro: codec@6a70000 {
> +			compatible = "qcom,glymur-lpass-rx-macro", "qcom,sm8550-lpass-rx-macro";
> +			reg = <0 0x06a70000 0 0x1000>;

Please match the style of other nodes - 0x0 for zeroes in reg,
one compatible a line

[...]

> +		swr2: soundwire@7630000 {
> +			compatible = "qcom,soundwire-v3.1.0";
> +			reg = <0 0x07630000 0 0x10000>;
> +			interrupts = <GIC_SPI 761 IRQ_TYPE_LEVEL_HIGH>;

My robot claims this should be <&pdc 16 IRQ_TYPE_LEVEL_HIGH> in case
we need to wake up the system

Konrad
