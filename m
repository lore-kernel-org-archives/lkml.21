Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730127;
	b=AHjI+fJ0MDBixMpS/46c5XoXcdmhaK9iyyk+PyDcWSrBGlyybAUNZew9koPBmlaOhHYd
	 ZrmwF8m6gUje7/OAy1jq2ZAgMWRpu7dzogEP3U2TJMRClVRef7LQtcqIQVyxKiyr1EUma
	 U+8Go9VkeCx0/dS8fKWojIsa3vK6533ctAPRQHdoMwWEb5JZ+DRh50pWsan8Nxu1dPbK3
	 XzONKsaa7wjHxjiiPKi/ooKJAJuyCgRIiBhvjw8kBbg5lW7QiqvVls+YqdpuRoIc/i0JS
	 rzEP14vJ8KU/mWA+3/KWSYpIUhKmoFJFCkySrvt1ArFxTGC1BPgY8g4f4+p8SODNjbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0UDF8nLPqi2cM/0kfMxDpm5ywLJuAZl07QbKGMCrAJY=;
	b=1bOb5MkVcvsdmYexEkoD9xvv2Exe2browRaQ3/30FVfNay4hTD9B+AWZKkCNa13Lr4At
	 eoNxwYgXgpFK08PVC8sgvdWdXA/R9YGrs8oJjECBXIB1ObqhymNNnxmsLXApJplAUifBV
	 NersF3KwWDVX/NG1Z8ZqeSHG5zS/MlfiyACPz8JEyvOJToIZvEwDyXlqdJC7SIyNpE8br
	 YwgPUtbw/vhrwNCzz4+GkAi4F9+IbvMAYep7XQUUGztflWfFqpR5yIuzNc5nJ/Mcb+kD0
	 x8PJRVDnxjcdXPsCZOq8VuUvzKvS0+lg1JHzfC/xeCJSHYar5peoZcNcEolT8Br4GCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l64uBdfY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cm3i8Pfe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EBE606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76EBE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l64uBdfY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cm3i8Pfe
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BRrYg1539054
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:42:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0UDF8nLPqi2cM/0kfMxDpm5ywLJuAZl07QbKGMCrAJY=; b=l64uBdfYU2KUUQOR
	kp5zmhmROX/fXYCgmqnmQV7cadaI36Djyq1LQZ+QzGAOxeLeq9IakoZOYRFcxu+j
	QiKdkcGZFlqizVBN5e2449JPSVGFgFdC9SLe30Xe7oR1eu+ouJwtcilKqeYpXXyX
	n6gfT/znOEnoRA4xmljqUidX+u5cJgiziMByNN9SP5FD3JepWInL7jbuxBFZe4gs
	aV6+nSC+bVa8EOJE9PIE+KnJHA/RzsXikPLDu5gptIgWnvdBvjg0lB0Hqp1xQzTD
	gW4S6/K/HRctRHgQNfpgfqDGUId/nNlNe1lEXuxvRF6Z+IKPYO8sAn90ZPfgYsYD
	yiLQWQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjqpg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:42:06 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso3066672b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796730126; x=1797334926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0UDF8nLPqi2cM/0kfMxDpm5ywLJuAZl07QbKGMCrAJY=;
        b=cm3i8Pfe/D8SdYwuIB+afYa7dG0UV+/qdXHvV1pCPwuStW9QYnbk0TtAjqwjpLOXz7
         d5L62bFDvNSu07yvZhxYZHApdoTVHP9LZLgWiCe6e5Q54sAQTwn5iUluaJ5p0MZfcLQV
         +3YrXBuDliK0WLk5KwoWOSC9RGMPUVnehrLQQCLe9MnGs5bCGUDEjXurdc2DDJzNvhWk
         k4ws+5d9nFc+rrqkNZUchD6nMnbEP1EsOg7TH2AlaT5ZkEomhS1zVYYA7ZXerptb94TR
         MlKWF0lE0ziVjBwSde3gK3yg4IbgaSK+hAGYWyRNkjLyURlRN9oqKREQgbZ+01MnO1bi
         I/lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730126; x=1797334926;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0UDF8nLPqi2cM/0kfMxDpm5ywLJuAZl07QbKGMCrAJY=;
        b=W0L/sIcsoxD6H7GopbHB8bkyGUkp2IeMlaQ2s9jijpzoXTkPK163PvhGdH/zUDCEvo
         +8nnNlLrCBsHRAZnuiFT8y6Sa38zcvzQTrWSXKsbK4YLyuh6LkjiSaecYtO0RZNXwNuD
         keHvBEpedcp99ByDnvz+WhklMb/aIfeIaiwWwTXGCe7BlkNf6OHozVnW4MAvm/mmVwZN
         vwsdXG12VpTvz/gnKik3FqTYPpAatylrOLO5dhtMx+3FmarBYYH/mV6qzWuvOmYFB8Fu
         vD6xcuV9fz1ktj65omnD2PiZ6YkijVsWur2IZPkQ63idrVWzExubcM2vQi7MI7kymDJg
         q59Q==
X-Forwarded-Encrypted: i=1; AL+hErGSKjo1385o7kIuYBneDb1HIiiEcbrhqM9TOOC4DD+Ih0N4hejQ2R75YSRlxHSI0K47Fv47Tg9OIaTAXkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzYK74MR+4vUBP0Ups9WqCiB8szwftdtA8t1TFye8YsQ8OrhfJ
	cFecKsG0jucpPvDbBwAcd7yvunATHGzy3VnzYKUhS7hkRwmx843nzdEDdV9mccpdSd8BzmUndEp
	p8F26iiZr95dYB84iFTnnu6lfVN+sFLBbaD8dKuxrgQ41S1Jy2bNFVGmel49lkY/FboDlvT67SS
	E=
X-Gm-Gg: AZFdTZdP1SbLRFK3n8TIOFBOdFg06gN3OLJYHQ0TizNKcJQOBVtDFdNKQGRU9QxpxCW
	9HdLD17sEhyPtmygYpD/JtDnKQAwPhUrLulWoeg/4GEleD92wm/aYIkzMH9R1oAF+9sti1LFFnZ
	8AdiKkZlpBcL205Qy+g2q5WLMkpsO9V//iiKZFpTRElg875Nxix2NcfikLkUPUegHzxH9t0EGqS
	TN/8XuPfh9ae5FwCO5cRMzn8CQyYmCpiLB5Y0KpzlrFqB9bWwybaw7fhib165KzUS3NL3ZFsK6o
	iWJC8Jt3654qLNcuYvA+ZtbsmHZLAxLMEAcKfud8tsX1Xt8pyg3F5zRBcWtLpI7XireEBDmuXc7
	ClBU9ONVr3Q8Q4HhtqkkWHUHu8jL8sPo2AURP9gdQCU+GpK8266SIj62y7qi2CcL/rZXtxAM4a5
	g=
X-Received: by 2002:a17:90b:1843:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b5e054cad6mr12227944a91.2.1796730125815;
        Tue, 08 Dec 2026 03:42:05 -0800 (PST)
X-Received: by 2002:a17:90b:1843:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b5e054cad6mr12227924a91.2.1796730125267;
        Tue, 08 Dec 2026 03:42:05 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f846e2fsm1820677a91.3.2026.12.08.03.42.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:42:04 -0800 (PST)
Message-ID: <525936a3-60c2-4dc0-acfb-3edfc7820eff@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 17:12:00 +0530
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
Subject: Re: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: rkGwGIEjXsalhj6I0Q9ZU65twq3DKNp7
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17ed0e cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=cLPPZ3JT43K8JVzKFdkA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOSBTYWx0ZWRfX33q9oBbKr6u1
 7zjX3+o5k23l9nkO8MCn8AjJPjJ/iAdqy5vZwEmUirwcKiX4LJ8P3fGlqYYEu53psT/X0r5vR3q
 lFv1/UZ5gnSo/jMN4H6RLzx9zUs0qes=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOSBTYWx0ZWRfX97YR7emCIloD
 16FLouYYfPJWWhApS95C0JCFenMHj9KjrBclKiLOlW89ypTi+gJ/DJvrZu6h1GWf0ezfBoN+675
 cgSDj3KWqqNFBiTbJba+SYTm6C6/R6wMhcdO6CYAWncOzVXv9JjbocJnpFEVJaRy+EDYa10vJe5
 tZupw4G1xNKf4z3k6vEwfhHjIgVUcRhoQ4Nrcf3H7XNYvVWBGp7WhX1EH00pY/Do8/Tj+X0EyHg
 RTIdtJZcd4p+xMNwnaVj1zxvAXJve39b4525sj88kiDtc+GXLZBgGZLwMTX7bFiPePfmcIPCakT
 Qdak1Os/Z9SYi+4zvZQnLNPf89Fy2QoKmt8GfqUVXvdLWkYz6g/vf5QmH+csde4h84/BfDBq0DD
 /WPza0r044ylj3LC6/OEycZJOUZhREl4IiRPrBxYWWx4DxCT+ianYPOSU/RGXMTkWaXh/qOCizh
 ASZo3DY74qwcbpQPDAg==
X-Proofpoint-ORIG-GUID: rkGwGIEjXsalhj6I0Q9ZU65twq3DKNp7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080039



On 08-12-2026 15:53, Wenmeng Liu wrote:
> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
> pin state, and add the CAM1 reset pin state, so that camera module
> overlays can reference them.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
> index 561d16b64213e180a375b1f73a7590a827f60909..86f1f86d633b5d9aba1e0638694c0fd8a88ae50d 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
> @@ -221,6 +221,21 @@ pmic_glink_ss2_con_sbu_in: endpoint {
>  		};
>  	};
>  
> +	vreg_cam1_3p3: regulator-cam1-3p3 {
> +		compatible = "regulator-fixed";
> +
> +		regulator-name = "VREG_CAM1_3P3";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		startup-delay-us = <1000>;
> +
> +		gpio = <&tlmm 19 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +
> +		pinctrl-0 = <&cam1_reg_en>;
> +		pinctrl-names = "default";
> +	};
> +
>  	vreg_nvme: regulator-nvme {
>  		compatible = "regulator-fixed";
>  
> @@ -1251,6 +1266,20 @@ right_tweeter: speaker@0,1 {
>  };
>  
>  &tlmm {
> +	cam_reset1_default: cam-reset1-default-state {
> +		pins = "gpio110";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +
> +	cam1_reg_en: cam1-reg-en-state {
> +		pins = "gpio19";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +

Can we keep the entries sorted by the pin idx?

Rest looks good.
>  	ec_int_n_default: ec-int-n-state {
>  		pins = "gpio66";
>  		function = "gpio";
> 


-- 
Regards,
Nihal Kumar Gupta

