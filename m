Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203903;
	b=yVGsWFrm+Zhw46oQJfJqpgQ4SeNbRohtoe9nswQ7GgFmlh8MP4prqa9kgk/YuTSwIrzJ
	 VA+dZJaWLUKa/fgFmDCRS2d6xlBGRia7ba/RYecY5iDzJKGvp1784rVeOmRuy5QFtF28C
	 ppwIRW4eMuyL9S/hUAZY/z2zeRZbh9yPby4SJa1WzZQDRyNPHZ2H83beCo4OYSTDBXyEC
	 +CxXxnhHAfpXm9kAPtsSL2fgx7VhGQN8Ecl46RT3UFQ2VjG5jbQ+v58lIZHQO91vj2N+2
	 fXsEyrhA8wxVGoHP1xNnBPogNviPqk9M99uq5aotF4RQwLJRs+MPKZSklj2QiLUhBiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203903;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=;
	b=D6Z7eQmFiK6vMzygh21udNOpaepdNy8JkBEvqWaOOjP2/WR43lb4/JpOvmgynjwuMWvl
	 IcyuYtVsnvXbY7aPesk7Lyw70lkY1CCfNRM88hdhoxRNkGenA74nD4AENBsYERV2NAwp/
	 jxnHzNCuTwJCafdvrHG/v3J/3xBifahaPQiTEG2ev9IklnXFtlB6Efm0lvA9kp34RdsPo
	 Mwd3fssgpFJkpGpQPZvdyHuAHJETFodFA/+7fjpAMMDIA8tYegeFLFdlgWq+3+6d+VtOO
	 ZKyalGj8TPkCDCUhdJzczHYSvEsVj3KmDfM8Ji4fIuqag/IBhIQpQqgFxk/OcVMSRcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QQAe0/Tg";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="C/88HpUr";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198FA606A332
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 198FA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQAe0/Tg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C/88HpUr
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pBYb3684823
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 09:31:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=; b=QQAe0/TgvNbZNRH7
	MStMkO0BBY1dHgMV7vAFHQC4jIiJDUW9o3OewKFKP0xHgsIOHVyHc2pZgIG/8HDK
	YfZLZ437iB3JznR6U7Nah2l06esY6GPwi/la8CwyT7frURBw/b3jiDZn8+fc1FXw
	SDfdo/ewuvQ6Aa8fCFSeyCECKWKcb5D49KcgDyb5vOzNTYZN2NC/OGszs41BXCph
	fhBfiicLY/Ivqp4z1oxL1f5QoV1iapNQH2RonSG10wklhmJpDhZAYsK6BhFMtbtW
	ffHREb3MbhMpgevYyQxI7LpIrO5Q8gsXpXmkJvVHvYLoTOWrqMcIjOxiBplfeqNk
	OeHI5Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1aur7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:31:41 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f1f1f2ecfso124687385a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796203901; x=1796808701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=;
        b=C/88HpUryykhNI8fvugtiDIfdCSUvH9TVdoTOwouoi0MqzYdA2AbXunkoYcyk9iHIq
         xCckcX0ktNBRawCuYVCYSMzaUIkAEeGQkxuSMKdQi4DWAANXzncgwMukS7p9rUgHXKXs
         Eyvrf2CcqkeiWImsmkqfWHE0ci4dZWIoCLfhB4GRxMr18pCU4vn9blrpLZkL2pS6fZZu
         AZxRCdlyVV/s5LP+DZSGCMkQLWdJ6dH6YldW/tK4MFjQtVR2mZYNviiO75mShuRXU4ax
         irYKZxIq/ZOGlAzSIoP8LbeJEliEL/+dKVVM6mQ7atv+Hal+MHv7ym2tHdLg0VgLTziP
         7YoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203901; x=1796808701;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=;
        b=rF0HfHEr0VML9J7MmslA4dQCFZboMCDu9aj1CeAHg76k++Z5eMXtQlKeXn6E6nEeXQ
         J/mSAv7YyAGzWskAGBUJVj9eOEPjox7bfYfr7ZFi0ixya/NntakJnmLY8jWNWUDhO1sq
         Zzl7iK2gwOApe6bFov5AoyFM1spDn0C9EyuarHiQkoh5TUjDL+ZYuZrP8dE8lyn/xp7s
         0ky0CATvb5UuXpBHN3GHlIjz7WiFmE7t3zbyiNOXcHi5EUwsbnZ80+MTJgIqj0+3VBGI
         eN9YCW7HIZcmf5Lt+5dqOJx7OlNRXwXRvYaz9/omwhmpOCAzOTf5oKmvcJ9IwWJ8CK98
         cP3w==
X-Forwarded-Encrypted: i=1; AL+hErHRTzv6C8b4MiHSUflY1HoDLm4fWs3rgKokzqkLBdiLbXIfoNlzOZdhITf2Zphtz8u/FBe3srPiOkSiga4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uTI05FxviagL0RbhBhPMfJKcotuz1FA79UmWAbi4So4Zscmid
	6AtO++J385kjLdH7AlAIsJW6prJBSMhoASLsh9rb89nIkVCr28ORBI61a9Hhg5vwIx++JBH5Qx4
	b4/2q/tlQ5d+PlYSOdyMzuTFV+2IIwS1y3ydfknJXQi3OgcanQw+tV+bcnHXZL/rapVM=
X-Gm-Gg: AZFdTZcHlcV+N5gFMHTDAlAdN4HY6wNkvVXutXi9OgLOQah27r+pwmgn/0ceBxkhEGJ
	xFHcF74k8TYtpNvk4QJcvfMehtZv/Qa9MgKXj/U5FE2nZS1ABdb48Gsn7ocD/cDKox6/GQ14OME
	BALOqmlA3mI72yDJ7EB0FwkbT/LsTbaEBrosavmjXT/SSH/XP4qPlu+GI3cmFRGJCbSPtzSRb6k
	SN2/t17xud89j4ldC10QiX9/jrsdrowS+/TXS3WjYUT3htiVKcEbm01mKxcdVzRdqMunvIffXFq
	5d6Ykfo1pyqdXCmWG0rotQoP7sHfZoa1op4LSZeMcKM87x7V7S43J8e30iJpjwEYfRMRdPZTU3c
	xeNaMXDiQNBqJkN6eTsbb6OHlldjfdOQKiLUQnVJvsYI+V7c46Wb43yuCDZ5QYfdZIorgcg==
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr6234449485a.5.1796203901391;
        Wed, 02 Dec 2026 01:31:41 -0800 (PST)
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr6234444585a.5.1796203900968;
        Wed, 02 Dec 2026 01:31:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm349959166b.26.2026.12.02.01.31.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:31:40 -0800 (PST)
Message-ID: <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:31:36 +0100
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
Subject: Re: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker
 protection VI feedback
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6oNE4GVml_hOsfjvVMYRn_WQ99CYj_dC
X-Proofpoint-ORIG-GUID: 6oNE4GVml_hOsfjvVMYRn_WQ99CYj_dC
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fe57e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=7ERdoP64vwSu8KGZOMAA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfXz2Nz/AgkhL5A
 T+9f5fZcQawqwvxP7yZgGG84NmuuSvV138PG/X4ikgSVkE576oZVg0WeCMgfKFHhmXw8JIR6MIr
 1d6XntVp1Wh5ekmrY8/Yb5N0dTykT5uOsIkGBhfRRURZt6Le1NVCPWLwNeTlc9ittZvu5bLIT88
 vARMFQI2rRvk9fKjv+jiJyrL8ZnhfeupXepCMYlZu7qDLGm/jru65YIVE9JvKdlmkQRlH+ekS7D
 n5RSKXRrVqQ28oj9k81oPL+PpJFTRVnhJUUtT8B4br47DqtmXYbgOZ8hHqcTHgICoym7p25xw5L
 /LNAM2ZvS+nKG6NXfGBDaF2nFD4OJEU4tA1kuzHbvBp/1ZE6BJhrO65cFwXymFt7y5mKRtGXJov
 J6EgcT5DayFA6VNQe3tHnu+RmmCddtAokQjIQK6RWAqJLAEkJj73xeTtdcmqrzX1RcigPEDWM1x
 XB3f3vpMoVDvSwhRbfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX9O+ETwTV+b+0
 RVbBgtNaAuu46xkRqES2iGcBYD8EmHyu9+NP2oG5+IEXrNHxIz3aSYH5cvSGOxQMPVg0YQWtiCo
 4BzFF1f24B73sgoWA4ItNK8fpVQ0rtk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020037

On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
> Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
> ports and the WSA macro VI capture DAI to the WSA Playback link, for
> speaker protection. The speakers now expose two DAIs, so give them a
> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
> 
> The VI sense master ports (10 and 11) are picked up from the VISENSE
> slot of the per-speaker qcom,port-mapping, which differs from the
> mahua-t14s Gen 7 layout (12/13).
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---
>  .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> index 93c7e3a02041..c5fb20ef9f1c 100644
> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> @@ -477,8 +477,20 @@ cpu {
>  				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
>  			};
>  
> +			/*
> +			 * WSA SPKR playback-side codec DAIs plus the WSA
> +			 * speaker-protection VI capture-side DAIs. One MM1
> +			 * playback open brings up both chains via the
> +			 * machine driver's multi_direction_codecs flag;
> +			 * the SP<->SP_VI control link in the tplg handles
> +			 * the DSP-side pairing.
> +			 */

Other DTs didn't get this comment, so I think we could shed
it from here as well

Konrad
