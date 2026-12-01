Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129531;
	b=oyLByr0GzGtCt9u7GF8YprARji8eFPwzUoYYbuVJe5Z6QExuOCgteozSK/PaaA8U8NKD
	 z0XvEcwQnwt2aAPthMm55nXg3KYj92WWlrelmWoxEa3lnfDdpPreT80rsGFt6kbK8kY2R
	 5SbjzTOvqA7c2KRV/Rj5R/ekY71QHwaP35YpnsBr3urxrTZGxrBtS/VxO9ynQOtEz+FRy
	 SOOCrqEoCSLx/RbLsdeuFfhUNzkrXUZfayrXiZj0x4PyIZe0PXRDn0ViZP31qi1v+H2gi
	 8ig8vvLZY+WTbnW+C3DWh7Wn6ZOLFo7rAnKhXOM3y5gOAEmFsjSgtbDHqtkC/XqQ+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129531;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=;
	b=DuutTi7WhVaaa86aLaBOjCQIAah5aL2Nl0IxHfFtqdadjI+ZkWNsyLi5UmnmPFzPNA53
	 aJR7Cz8aPEgBajDaWTrlcRs8iTYcOsVOHnTVLoq3duSe0dWtRMAKfDFKNcNEnXXRxiSmk
	 MDEx8EfPbvYm1BoP0l0PaUmfHKs49FvcJq+uMxluHRtyWo1K1FgMEI1CNCJ81WzQcDbhO
	 N1CwonlDMtDicl2eEqMIZCuJKwZ4kagvOFl2FTl73HocYXXUc1t5D9K82Wg5brdX7a1Pe
	 e2XqC3e6AFJIGGzmUZfqW6LybT3J6pMDHXedKt6zUuorY45Zj91W+nU8o2SzZYmG6mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="JR/2Vh9a";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=adPrYf2u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E498606A339
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E498606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JR/2Vh9a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=adPrYf2u
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQUkE2127904
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:52:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=; b=JR/2Vh9aDVz1Po+1
	PCx77awCUvdappWvwsW48tOM/QdGQLw236o/YiG1B4kpbO0xhXv65dU/XB7zjLdE
	bzY8aOc6dRjJyYJWZag/USxyG2dfEQkVeaQLyXfOhphoOUZdXP4Ax/9Ad2rp9HFl
	V5WkMTs0aHS/mnik19Jb0kGW9LfNipsE2NoaNkgWvDaQfFCuxsDMmXMrSFku0Mj+
	lZe8qI0fI7snNa47EkHCRIK6OwbPDcZ1F/ySpTTBVE5YCHfWmYog5yYt+/zbx1hf
	Z3juFDt3dqP4S1hVEhMuVNV4I8k3bl9QF9OvevB1J8zEAa4OKB56hgIq+2QdQCVa
	Jlp6eQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke32syh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:52:08 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc0ae52207so411716137.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129528; x=1796734328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=;
        b=adPrYf2u/64vz+fZxc1HJ0tegGlURaDivIb9rleCDSETgDlGgwMQdai5ZKtqOlyxwf
         eACh/d4at4m4KhmKKK/x3urVdmLpRSUs2XeSh78qg9MptRBMsdP8/sNrBDrYwTW6EchL
         O4aff3BIyLpcL70CP8oRa0dRnvlHXJSQ8gBNOVYrYTkGCjIuE0CTnDkWloaB0hj4WZko
         nv8vmJ5OxSaJuGMNvUMElu237hU8Lwi5lEbfg1ddLONHWj4HbA75S7WqDBZ4psaGLIsk
         TnKU8RNm5RzxHxYDOUPQsfCE8XetgB/d7FB3vkR+IlGqVZDW8fLmVugvg6BumXmxHVpN
         epFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129528; x=1796734328;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=;
        b=h62fCZrCLKnuA6tFbNLmGY6Rfzc0ZBSHrOZPFRRm7eSWYEU4KhRaIRl10NrfpU+AJj
         yflq1Kq7CTv016C/w9ACTi66+LV5zE8oyi2h+Xy2y899s1TtmZ7a7c8InTaNeuDjQUjI
         58GQt9pWB4d873C7skBrROx/jHJi+kCNZPQIogWi4/VQKaHiYaotfMAwE0jpX05fuR+/
         7ln5dw7iklOF3jFMp8IJayeQpqQw8nQiemb9Z5JJ4zm0RQClTNXh2DM/I77NL2bkfsff
         F4OarMATdc730rtTt6gWTlpf3SxPGmdiRwoCBkFMl03CDWvvs8HiOCrZME2M2p1UVUdm
         IPPQ==
X-Forwarded-Encrypted: i=1; AL+hErHW8V2O2jmrlu+vVwIVlDCN3mcjeVUOxTQTBsII+ufqMhkyheSqQAQ3vKQBdsD67YrHeQWSC7OONe2P1oI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FC0DKinZFlt4O+KlH4sEkpCDnICt590Zz590H9rOKsm4f/poU
	YYWPNbleuKQZgWPUafSGV1FX2AjMGxDnfEiVXq9WQA8aM4hoGB3Da6MwYSVOPhtf668fndIMEte
	Fql7qgkEhtf4TBb1MZRJz+pDeJ1D84lUpPM2+4UXF9/w8hGMyNFMx6gOxN6mjfoML84w=
X-Gm-Gg: AZFdTZcyPpSuKOlN6f4vXQiMZ08bYAfudqlvR9Mx+hZMQTNdGfbn8otb/8mFIx3LkUp
	oCusFrTPDb++G8PqfxBWNG1LuLThot4VhSMlAj30QpRjdQcYgP+zStvSPQnHg1taaldpe8KqACL
	TkRSX5t5wVkWQ30xODidIrlX518eHBZd75SSnhmSS+Ec4Qul2GeZqnh4hrP8VrgR2EsbrrA5/mH
	uoi11E209Hags3PvvZIx8Sfk4JSREkFZEK7y2N3NReTTg2XsLTA2N5tGT0ZSPfvlCRltRk9m0Du
	I5dV3RMV3qMkzBEMsaPT3fu6DEURCeHpwTMOYE+g/0ol+dEk9YlF5R1DVcyxxXm6pgschso7Njk
	XjnWfPKYuIrzW/9KDtwm2ieYSDEAv5F8z+IZgrEUUV2lwuHUoC4ArO2zSgp4rQ+8ptdCMhw==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25521692e0c.1.1796129528193;
        Tue, 01 Dec 2026 04:52:08 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25521672e0c.1.1796129527739;
        Tue, 01 Dec 2026 04:52:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea6e29sm1232693566b.43.2026.12.01.04.52.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:52:07 -0800 (PST)
Message-ID: <bda97e0c-2fe8-449e-9c73-1951c03fcc13@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:52:05 +0100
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
Subject: Re: [PATCH 2/7] arm64: dts: qcom: glymur-crd: enable WCD9378 headset
 codec
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-3-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-3-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: PUn1jMBfQjCDVIEFj-YT9gkCLfOIC94d
X-Proofpoint-GUID: PUn1jMBfQjCDVIEFj-YT9gkCLfOIC94d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX1o36k78pwZrw
 yRLeP5oXnIe+vXZdRwrPPzfqs08StnTcmm3nVHF1Cu7DOrJtu6vyCJF+cQIROqiwi9vsB7zFM5n
 bYd0vQj7DE96m4M8ORVk4PTw5htfGE79VYsjvo7dJ7M0mshcpHU9yti0CjE5Yzj7PG9ksPqHBoW
 S2MlVo6iXE2G3M3xMvDRf3Ln9FFqgP4t12cALXbDJglv0MMXbl6BOj2IWCzZC4RcyUwOajaipVq
 HOP7Smnd7TvGaesGKRVyPVvoqo17YGeC+T0ry6Cc7j34Do6pchyQGuMGh72MYjqsA5mmDBBGYKz
 hmOlEdhOEgHrPSP0+anK7uvJftPqPAU5K4Hw95h7ed2aYpEZRBml/U2LyI0zKeWIf60qgTwGrRk
 v0nF4KmJmiB9vhgS6l6jH8Hm7e/gNeLyYhssNL2/HF1/ibXR6AEpHrlX0ktuYCcY4iMq29s9hlJ
 vr9a+k7p+HU1BZM+jsw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX0cW8GkLc95pw
 8nRiyi4M9ZKsc+2lAOHu2j9fynNbowzk6YVf1DVW43Tce4y5kX2RFjMga7NIGNRk43BRFQBAHKl
 Sp8F99ns1jswzrmHzI4osrsdKyXHq18=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ec2f8 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=DS-4lZ_gFZ0KjRYaRKEA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Enable the WCD9378 SDCA-compliant headset codec on SoundWire.  swr2
> is the SDCA primary and swr1 is a DATA-only multi-master dependent
> (lanes 2/3); the WCD Playback and WCD Capture DAI links run through
> the LPASS RX/TX macros.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---

[...]

> +		wcd-playback-dai-link {
> +			link-name = "WCD Playback";
> +
> +			cpu {
> +				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_0>;
> +			};
> +
> +			codec {
> +				sound-dai = <&wcd9378c 0>, <&swr2 0>, <&lpass_rxmacro 0>;
> +			};
> +
> +			platform {
> +				sound-dai = <&q6apm>;
> +			};
> +		};
> +
> +		wcd-capture-dai-link {
> +			link-name = "WCD Capture";

'c'apture < 'p'layback

[...]

> +&swr2 {
> +	qcom,multi-master-mode = "primary";
> +	qcom,multi-master-peer = <&swr1 5>;
> +	num-lanes = <2>;
> +
> +	status = "okay";
> +
> +	wcd9378c: codec@3,0 {
> +		compatible = "sdw20217011000";
> +		reg = <0 3>;

The unit address suggests <3 0>, but I assume 'reg' carries the
actually-correct value

> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&wcd_default>;
> +
> +		qcom,sdca-compliant;
> +
> +		qcom,port-mapping = <2 2 3 4 5 6 7 8>;
> +
> +		reset-gpios = <&tlmm 191 GPIO_ACTIVE_LOW>;
> +
> +		vdd-buck-supply = <&vreg_l15b0>;
> +		vdd-rxtx-supply = <&vreg_l15b0>;
> +		vdd-io-supply = <&vreg_l18b0>;
> +		vdd-mic-bias-supply = <&vreg_bob1_e0>;
> +
> +		#sound-dai-cells = <1>;
> +	};
> +};
> +
>  &remoteproc_soccp {
>  	firmware-name = "qcom/glymur/soccp.mbn",
>  			"qcom/glymur/soccp_dtb.mbn";
> @@ -961,6 +1034,14 @@ wcn_wlan_bt_en: wcn-wlan-bt-en-state {
>  		bias-disable;
>  	};
>  
> +	wcd_default: wcd-reset-n-active-state {
> +		pins = "gpio191";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +		output-low;

Drop output-low, the driver will do this for you

Konrad
