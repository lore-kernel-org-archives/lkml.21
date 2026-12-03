Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306548;
	b=4QR80H0X/DBlXGk8dDeY5D+a/L4+8l/g241BH4N9oLE3Q2/6OHLGXRX6P3xoC7mbS7xn
	 wTp9wpsY06UMz2y9UtYDQNCqJpnZct8iGY7sjK2jMVlW8eUmKDIkzjtBhvnD1h3ytt+Fj
	 HGPciZ8vLW+HEIwunmSJ3Rex6+PU94DRq+FXlSgt80WiSDagC9uLmEeLpI6MKsP15eojE
	 7et/PZDwRx4MPkXQ4b3r1495tdAVTZzVVy5wQLzX0xrmGczAzatQO9GPjYR28fO4Tusg/
	 hnUQAM/Ak6sEoKQzKvxGJSFPCKyKxI5uE/UXrlmyWDDZhdj33NymZeP9a9QUlS1vWzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xUB3pwOnoBU2yc4kBSXZWxZvrFCRSc0oLaoQnsgZ0II=;
	b=imLvOdpaYnmhwM9PAXVoDPQZCjoY5dvAUT9oN4bflHvrfq0S9vqXL0Ffm4biAQ0dCrBG
	 dyt3C5kOONg1JuBrjulRijW1UrZeFulFLyxku+qNATFGo8i65f7biFkLld9QwD1p3Dvyq
	 a7Q1rcPZ8ONXjqFeCzRCXiCPFUoM6aLrw+0vnow2PSQvS7+iyClVRAFbZEQ/MCefvW6t1
	 pFhHciuak9Re8+QJ8Ztpa+U5Q+1DNoohLWklbeRHt0IV33JRXMMBySKfZEjTSxg5kIbFl
	 hbPh7iPW1rziZx8sLWSlFzFrUCfRSfGC1LbFd4TIuXMPZCqsbghW+rdUXrdWZtLuMvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o80VSo4Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ya9Vvm9K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381DE606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 381DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o80VSo4Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ya9Vvm9K
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmNkT4187718
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:02:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xUB3pwOnoBU2yc4kBSXZWxZvrFCRSc0oLaoQnsgZ0II=; b=o80VSo4YtPi1p//C
	J8fMQJOT7JfeditmTsFtWPiQqB230R3Y+d77uci2kwVr2uOOA0HafCV3FdnARmfS
	WEFGMvidPlf4rq7cHD6lyMjbuXNjd7Ap5GQ9VNNUViUWRCRmDRs5V6fiuZ+eJD/J
	IigYvaKd+IADqhaxRMSHruafCcjmN/SJI58G1Ug9CLmEaHvu4h2B6ZOdILwK8q0a
	N/PNa6qd/2sQFFELDPTokpnEdK0UXGuIXoad/s12xNNjBQVWYogsQklDu7GQRlZj
	04MxlZoxGCOenCG+Yka3HCxaXTN6OsEfuWzHXrDgqM+yElQN9+aXv2MDplkhqerx
	SafQXQ==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5s5hu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:02:27 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-7ffe90b2cfdso5281746a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306546; x=1796911346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xUB3pwOnoBU2yc4kBSXZWxZvrFCRSc0oLaoQnsgZ0II=;
        b=Ya9Vvm9Ka46gMGM/HOfWeUxaD4p9x/HRxUoXRRfxoUOnmfiAZIUqL6sQqlZWaJoUeK
         2cv0R+fyA6vqLcO2ElExuXEs+H6Du2wFq69mKQZVOUGx0gIwmhZTjqOGGn3LnOLBUk5h
         DbcSi6KW3ZqNPB8xMsNwtyO1vj0+vPaUrA1ElHlyuhgUSiH6Oqsn/nXJh1CMZ/MUIWKa
         TwOu8NnuC2QUyi+cBxuZysCO2cNJ8IQJXXyLOD0KV8154AnPFl8nmMWmD5oUQnGtblh0
         ops9AcltrVXv8gnuPb4cI9jSpCwgOt40CxWvvWF+EPm49PAXF2vVXRXJFA3lk7b1xizI
         waPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306546; x=1796911346;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xUB3pwOnoBU2yc4kBSXZWxZvrFCRSc0oLaoQnsgZ0II=;
        b=NE2n3Rm5KuYIyDc+8U0TITVA2ILu/mkuZmY7WUxoiosgcv3/ogREiEI+l6mZJQNfFT
         XIS2GwrSSyQUPDavedsN5io7wwWpYTAWD6fmt2nmUTNeyqC4uAPhDemo1BueWFvF5+An
         cbIfXb3SCp+3thGqCCtN+3XbINREuYZ2lhF1nPqYThLO/NJufqDMhfXZ7Pjs27l38r2J
         0klr7GZbF+xAZWFoYB9SY1pZM02tfJxoRtrDeeGCW5IQtLe08wCZYW7LUqIm4Tmpi5aZ
         1mhevZLlLvpqWcAgIeDz+XROF0Vr45P0HDGtiIIqWNBKLi/JJhOpByoX6KvtNJcJVOQt
         HgQw==
X-Forwarded-Encrypted: i=1; AL+hErGKW7Qf6B0RH9+I8xbqk3gtVPKxplIiwyJeCl4MckOe+I3Oo2EeKo87GnH1LPov1wRcbN7ifePKaxe54Nc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ig2Qhf6YSgx0sFVemXv6rIMjBCIsxYcLoZ/lT3KsA5SIpUCms
	h3Cnxt7N7qtr25bhK9h78Tqfjx4HL4UulrBcSUuolBziTzX8sxemiMr+qgdS/zwQpNS/7MCa7cE
	9+sC8laGcnmx2pmlqfaJllKDTJuURrSCHUM0XmfISJvffeuW8/EQHKhT/pTWrDgotdsw=
X-Gm-Gg: AZFdTZf75bdl61/K3Mw/tvD8n7eb7wVjnMcBsWyDPo6z6R7FAWY8JLAIQcVgq7s9yYN
	iu2Qu9HnTucrXfSAntqPC4uFtYOTmtpr8eZ7zPESu/h8jsuNzzYz0KJDoW09hF/HD2kzTIEKERP
	hzu7rn1/GZZ9BVzF1T4fVexkzKOlMmSHi3H84S4+sF/DZMXczjiVrScs2RpdMSNbEL+jcwboX5w
	ZssjyJMDh92xldkwazlENqi5LC1q/irjbQs2RvWWO+mA0ZmTACAikiH+megw13at+swov0QhBrm
	xaECJDlOpZjMtsyKRpSJmrSNYut+a64wkTRA0UGk8KcyQKvl+qG4h3/Zfdcrov+A+0Ll1BUSTZ8
	y0hXn6GE+BODpY0BOOBFrG0Dv+1UYAHY8HhQ/AKr3/Hgd+U/GlKclJr33uQKT9gyfAyQNNw==
X-Received: by 2002:a05:6820:a28d:10b0:71a:c9f5:2e01 with SMTP id 006d021491bc7-71be2c21729mr1615028eaf.2.1796306546389;
        Thu, 03 Dec 2026 06:02:26 -0800 (PST)
X-Received: by 2002:a05:6820:a28d:10b0:71a:c9f5:2e01 with SMTP id 006d021491bc7-71be2c21729mr1614854eaf.2.1796306544532;
        Thu, 03 Dec 2026 06:02:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1463462166b.23.2026.12.03.06.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:02:23 -0800 (PST)
Message-ID: <c6bb1f59-9da1-4782-9791-0ebc1b722a16@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:02:21 +0100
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
Subject: Re: [PATCH v9 06/11] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: _eZMx7-b5C7gblGyrdVpzI7GWNpBEsHw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX6G+pPEV3XGnY
 mNIChZsJuIFh67M3f9Xo43IR3/afQX119oAA00uZ9H+3GbFVOJw61SyhT93kLAOCSlK18OnT/Zr
 nocznYxZzzuAlU/zRAbNWI+vxd77DVyaPnJ0oE3dTyF7udsvTuac62exs4Ashzpa/gM94QMfd3/
 638875/O57qLFGIUwha2jjV6pmISiFar7uXIzpchdm/2gE2NvBPACDoKx3cLdHZDumPiOZAqy1W
 27FaEAnLDrXkVnzjpTor2+JRn+A6OgX6I/R+qDU7SF0v1qDokVw5yvI7WaDwCiyYw0prHpq+wHa
 gY58sykw5fduF2eGG87um6KtdaqrJv/EdN0O03xghn9qEfizgGLe8xtBkOG9d2p5Gqber3/Dyv6
 Y4T91/d+ty6iq5kM3IYuWqhNXKldgQBACHyRj+zUXYeMDCanxhgL+xmWvPcVhFgITQZJlx29mu/
 GSwoWwD0lCsnxZ1ev9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX2VeaM40nHx6+
 4JQuw7cCvaELBSOd+XZsKYuK3/8hOlaqshxOT9N7oedNNl1ysxnJEWcwNRcocVWkLB0IhIPCcfw
 aJv3ALJXJpS29LtWidnzHlWdaXSfyJg=
X-Proofpoint-ORIG-GUID: _eZMx7-b5C7gblGyrdVpzI7GWNpBEsHw
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b117673 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=JlmL0V_uTdHqst6myCQA:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Describe the SDHCI ICE register region and clock, and enable CQE support
> for the IPQ5210 SDHCI controller.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
[...]

> +		sdhc_ice: crypto@7808000 {
> +			compatible = "qcom,ipq5210-inline-crypto-engine",
> +				     "qcom,inline-crypto-engine";
> +			reg = <0x0 0x07808000 0x0 0x2000>;
> +
> +			clocks = <&gcc GCC_SDCC1_ICE_CORE_CLK>,
> +				 <&gcc GCC_SDCC1_AHB_CLK>;
> +			clock-names = "core",
> +				      "iface";
>  
>  			status = "disabled";

There's no harm in keeping it enabled by default, please do that

Konrad
