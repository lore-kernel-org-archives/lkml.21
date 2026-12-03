Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306525;
	b=K/5EWBkn7+/dB1n2ezdJ6MbuSMxwhsalBxNmMyewmVB+1SXamltanIq1+YxMclQjQU0/
	 K3ntpEm138V92QWB05lOsJpb9r3PsiA+GgvSq9EjdQHzPRUUkoa86Bx5XZCHHl+b9dZ6G
	 cCypBnvdBCL270NvhLPeysd59wPP0RjmTqdG9rXuPD+DDjKcPXQ6PwyxLlCGYdJn3fO14
	 JAFGt6yHCsX3q4uN/BRBP5h2zTAT+E/rmpanHu1xMl0PFGBhq8qIh0P5pK3mZkhRpOpJX
	 SxVLXYchXGMWlQZizFHCOaH3kyL9fAWNSGXzcSWBG1KQPfEKNNGHOW3sGrhRY0AH9IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Rl1SOnR2tg6jZxoOE6jIK0SqZZURH9pHX97g6wLfvhg=;
	b=YK5jTMnMBXBWZ9vi2ObY0t/scMre0bT++60hxmP9CoW7w4n/MaGcmhN7uvpIoATitLbj
	 njd8ChBTRP/fRu8CpkOh9ceS4unNkFzRynQ4+Arcv/3rmOfKIwwzaF5xnWC0S7doBejau
	 GL5QOh2RhZ5t74Gr19hf/lNmnPlJ5mEK39btwhnzF0YTM5DUvUCBe+i8zw28Bhu+GHeSg
	 VaJ0uUPonJdigVcsuC/23w62O61xKxOL/4ggZawyM9rG8kFF+JYhwaHSOSqcpVenYcpI2
	 BiRvODuWNxKiSqZ70ymor/otgh2mLoBZa4UFA4SZ6haRciGFQVKLozTTvOSBD6vswoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKvySVMQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zz0wETvC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DFA606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DFA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKvySVMQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zz0wETvC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmONM3557460
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:02:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rl1SOnR2tg6jZxoOE6jIK0SqZZURH9pHX97g6wLfvhg=; b=UKvySVMQLye1xK/g
	9WRsF/MSV4nqVQzQX1DxxVCGDv6UE8dWXMb73SEOaSCe1ZneDeD75qYIfpA6TDK1
	tcHvLxwQzIajnCJzwMtC55x+zpmbfxFSw6paOClA8jyPSZr8z3VFEMD6Q54b6lBS
	8fY7hjyj4HU0ap+PZpomHwVIXfQ1uxYZwRRT3qMI2BGPfR6RAoWFT7fO9sqKePu6
	nEl1CH2zyaQ2F4+mWaBIpOPFeaf/kek8pv32sQc7TK3VeHKbslVuAEDbdrOqQsL+
	oy8vwPUu6R7r19yETMzZjzlBoy/9VaNcgcK+fYCQK9txnpM9hHz/L/9o7SN4++Ej
	QGRakA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41swc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:02:03 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-77f133855b9so564281137.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306522; x=1796911322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rl1SOnR2tg6jZxoOE6jIK0SqZZURH9pHX97g6wLfvhg=;
        b=Zz0wETvCJWddF8JUafN57cw3g+8Ag5iIPxKgX1mGeINUswjShvrbMLk7slxxe9EVdf
         YkjTKAQNdWhcnL6Rv5CYaoANQo/Zbb9SKADeiav0gJuVeHu88iC7GLzQCVT0w/pG8ucp
         2cjqUlA/Ru9LpyxyWNlDQ6QX6NYC2yC0jUC9SeSz0qBU2Tvh7/qi/dZlefM3MtbI/tQZ
         IT6rIAhaeV72KyhgXY+BLYsmGgd3ss0ufxMCQUOZNS93jWsXKj/Qu79hS1evCQavV6FL
         /4PHsuagJJ+khJCLd11hzHPP5ALMX9267qWsKa3qCXKB52fmV9mkt8GtDXOu6epnfy16
         fQQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306522; x=1796911322;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl1SOnR2tg6jZxoOE6jIK0SqZZURH9pHX97g6wLfvhg=;
        b=IvIu/MjTlYBDfcwY2Xz0loWUoErkbj6hnkKKff/RwRFDgPoF4v0FexkrYQ1LD5Oxhi
         vdXKzVSOjNkFBcZO6MYfnpfAu5OC/wV742mEsxwWgzqVsFcXyhpsWATGmZSQ6t1mhdrg
         ACYKxYahGj5xFsF5a+LfxL5AXZyrqFLOPbvnv6swPCjh2AWvUz7bW2pVk25BvmrxOKqf
         rV6bVmfp56uRnjNhM6aMUA1yj5oz+Q4ZzxvWndJn/j86es01BpdShJlVNfey4X4ZokSZ
         xFU2jzB7Drkn66QAA7rMQOrhxtz7PsVrdBQNTeYkfjf7l96QFgKlyiOnSix8Fi9rZVSe
         /pjg==
X-Forwarded-Encrypted: i=1; AL+hErGU+pTaeG/Dq46l7pvOU2l/1w6ptqiwz6FUsHJVJFscBobmulhPrfi7y6WsVZ03kpcOb6Od9WzNqXbOaI4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+732ciUMgEbunySZiS2UhV9cDb0m88vSr/Ylt5wuEwhoJ6a9l5
	D8DC8ZqkGw256zmHvcwlg0ismn/C0GxzXhWtb2jxPZ7Z71l4OPrEzZTvIM3Ogxj0CZnhY/YWonn
	nLU7H6QQr63edFXBfs/bh9bm4tmHaJafRdK4SighHyZd36wyT/MvQ5PAopBd7bzLepiY=
X-Gm-Gg: AZFdTZfcF9fbdxhJ7Fa8sKeJleRm/5lI7si+EaBMi1hJ3dzBTJTJylBZ8JJJrMgrJd7
	OcpI7gAeFR7mrHYLRtDAm+ls3lO27rl7V3Yxnis+YoSUYUMsAkMRLqm0Gsn+1fst1qB096myGtz
	UAjLSjhiqrQry9HSYdqsB2/PqxdhssIBaOkd+Sn7oRJIrmjYviWpTWovHtwteiiQIQB4ASNBVQP
	qdT36Ta3O+9ME6/0veyMi+3DSOeWT4UbhRlqcc/lnD/R/RvPTQmP3Smowe9ifdMK+QHaJ78KztX
	5F7NxqOzOKK6doY/3wiEtR9hWrdOkjw0fiUKSLzBfIiVy1bLylx1Z35y3ScmCSM0CHCuxC4Tql0
	c6ICwSBHGMCrcmL/aqahZRqIKVR2ZVrLz5cxx07P1Pxvah8HlholFnhpgw8GaLYYJvNqOnw==
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1393068e0c.4.1796306521860;
        Thu, 03 Dec 2026 06:02:01 -0800 (PST)
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1392959e0c.4.1796306521219;
        Thu, 03 Dec 2026 06:02:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010a6sm1484616666b.7.2026.12.03.06.01.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:02:00 -0800 (PST)
Message-ID: <cd7ac742-3493-401d-848a-774a6dabd916@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:01:57 +0100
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
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b11765b cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=mjI6SPazyOQnTACZClsA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX41Z2nAzfUi/Q
 qcsYUWelcRcv8WY/ckRXYsgOOnAwfbqh546lm8V74e+KrOcxBpTYxoozYjPEikQmCusWVE6yDfM
 PQG/llXgqXWKSpiy8MfTFoGiUO9LR1htKNfrhbzsS0BlXsYtf75PUIE7t57PB2HJtF/AiMybxsh
 QfjO2NQct1q5cU+0G6Tuz/cvnwGoh1r6UvONOx28jVH+qbQq9lmPWWNg+BeMjvw9eXoSJVahQPa
 VPmWWf4HKDwmFCMXMb1dUqeYoZ28QJJpX7GB1eqbDdrjKATFSqrrMHXUx+MpXfFwJ7SIlPSHxcK
 MUBFgQ4qy3e2yVBExmu06CpWALPKRu83uKpYGWez1b3k7tAtCYIcOPRgjG15ifwZbg8Zy9YIDQr
 kfGXNzvYqdYUpT72X9gYY4PxkI2BFuk1PDr4MOZc2zR2ucZZhHecvlKWVrDpln2qJ5FgTqTh5rr
 EkMWSzX18U98lsKXIeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX5zdXbLR1ExKk
 Jkt+3lsYC8LCnTj3bDeU7eZ2et0YJKCv08lPvh2jE5zGeJvxNVsY9COEDOwKEq/0oAn+t4nBAoU
 burALUGDPhcG8QWGmD4tVNIF2H8W6DQ=
X-Proofpoint-GUID: EZo_H6j2V-2FpRJsizhqt9uW1fDHqHhG
X-Proofpoint-ORIG-GUID: EZo_H6j2V-2FpRJsizhqt9uW1fDHqHhG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Describe the SDHCI ICE register region and clock, and enable CQE support
> for the IPQ5210 SDHCI controller.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts |  4 ++++
>  arch/arm64/boot/dts/qcom/ipq5210.dtsi       | 26 ++++++++++++++++++++++++++
>  2 files changed, 30 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> index 43cdb981a4ba..aa8b37d837ec 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> @@ -22,3 +22,7 @@ &sdhc {
>  
>  	status = "okay";
>  };
> +
> +&sdhc_ice {
> +	status = "okay";
> +};
> diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> index f3d688fded80..267255d2980a 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> @@ -164,6 +164,14 @@ opp-1416000000 {
>  		};
>  	};
>  
> +	sdhc_opp_table_300mhz: opp-table-300mhz {

Please put the opp table node inside the ice node, as a child, so
that it's clear where it belongs and doesn't pollute the global
namespace

Konrad
