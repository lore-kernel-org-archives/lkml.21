Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647259;
	b=EZCL+sh3hkdEX2/g4Mno59w1tVbRDjV2bqWpkhLoewhtTMm9z/So08vG8mxMMU+ivKuV
	 PWTg51mr4v4O/s62une+Wn81pfMJ5EHQYm3g4D1neW2kUWr0A3pWdt51N7W6YK55H/u/T
	 4hpCxHq1lV+3iMkC9eEEJTwgEmHT860HPbM9TSmubIKeRSeMhTmNI8PG3rc4KhrMjgayl
	 kDuF+FKbhl0+TIiVkuXIuNSzmw/m5f/6qslLj3umB823A97vyH/9fG4RkQ8G4RNH3F0Fk
	 +6fLG9OjhS4HTceZ3KuT3BIz1LxQ/FVCkZVhxDIjMqHpB5RRCir+d/IlHsBNJKquchw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NfzB1o6jDNPS2wscCqLKBczJUKrXhxfDYEefWttwQDk=;
	b=aD/oz/Ibxb+KM92z5nsCP9HjZO0xF78rWTN0p2ZNwmxX8eg/YfoUL+U0cKdmcEbSFyBk
	 3SQ0LxC3QaTZtvsiq2FpGTiLgsQXed3QqC2t4hKxM18VCT28oiDeT3O8iN6MqpvJ6OGeN
	 ofzV9yJ/hpJaiyYlFCWCQ38XN+JOVH7jDFiZlYDOybTtPCXee5yFy4EwzvzJKjzE/67oA
	 dLpW3njeq0QwogDBgpBGjSTdV+/P65DEs5wm9HvcERfjxiv2XnrJhB3gBG6jO6DswOsDb
	 VEqdl4FS0pBmiH7esDs+vgcDBd1q6M9gt+5Met9iVMa/h8h3Ka0m9646Qpkxa7afIJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="L1U/ZXHZ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AyG+O4By;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D52C606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D52C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L1U/ZXHZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AyG+O4By
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AsF2l2889265
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 12:40:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NfzB1o6jDNPS2wscCqLKBczJUKrXhxfDYEefWttwQDk=; b=L1U/ZXHZj/himbI2
	DnkGVO6/MFxc6S8rEE9bcZgEsSONMdjJztUfGvPBUd75LV8MCG7/DFe7Of6qVbvY
	1/4F7584uxzz4BD15JwqHkT65R3BHePR8epyr62ZDy86wasZ2wCHgZRjEZxMIa6o
	X3YdvTUf1x2eP90uyIn2RVdh9lyxPJ3iKn3Hi8CYNefsEVOcKz5EWK9rqs9L9R6r
	2O40T4R0P6gVNrzbRAV3vMh9boivXi6ArLAUz5LQRCRxSKKdWdAuCFguyS9jrssf
	1AgfVtI4fVMxDXtEKigKje2lb7V8l7lKsI2+qiR1RLn3OEfk9NRxDEMIRiM6MZDk
	LBcRaA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf40cbm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:40:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536540909e5so6167381cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647257; x=1797252057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NfzB1o6jDNPS2wscCqLKBczJUKrXhxfDYEefWttwQDk=;
        b=AyG+O4ByHlB/qNIqbXkYkZz+GgU5bHy16XRO/GkwCcp9fCrN8dfkecmg56h1vvNLau
         MaNaz8/L/C5cHV7R9eeQxpQ8Uscs4IGeDWl91UNpfpGktW5QSeakrg3+QDqPzgfSH6ZO
         w8OPy+xizmvpodYOwlI/Aa3LvPlJvdHPc+Ygyv9O3uI0cDHEzrLw/NMFjZv/3ZbPrHC1
         N8XV0sJOjilACr6Stf+k5VyYp9+lc/XFdwupe95IsQUGkG4HpxhQsSFH1usi1daT6zFp
         s3KlZfp9DXnCgNhtj1sWNnZ0vsENVZgRJArfOAO5rKZyvdaDDE/R6JFtU2s3yHrvXqST
         O/xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647257; x=1797252057;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NfzB1o6jDNPS2wscCqLKBczJUKrXhxfDYEefWttwQDk=;
        b=YrMZkV312B1gndlRqzD7VbCAkWxN63pUq5wZX5oVijwxlHyG8U410eukeXqnPOeXUI
         poM2SIWc6NgMN9mJBJgM+uBRgJwHt28G6zZZa02W7i7i3d6C6EzJeKe5PDbB3FGCMg+D
         bLFOXjP3m3vFk4GcQOhRqOU3NvoQXnfeN9CX3PGRsw00xDKMe/7v8oDYD+QZIdA1aQ8D
         vYBmuaY455yPP9q+hIad6xeb08a9p5DMp+Z9MD0SvZIGK19Id1cdqwPdo9hLKXGSUxsV
         15DCaPsKAjAakdiVXQ6u7D11s7cPTVPref6CMslWmrgo4gKE+RIGQBX9PWo8bq7PIWv6
         FhQA==
X-Forwarded-Encrypted: i=1; AL+hErG2fxtkb347ADaRDXJERHiHiw3f2ceqjrX7LuIklwV4oVzNfN0lSPSioR9anIoo0Bn2uABroW6mehOcfOQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OthnrURX8uSMmcCCXhHpezbtv5lnNoRHRUjyMGPwit3yixvRi
	pfxMJ7OX11Tj8RZVWMdrthw1Nkq69tSeVvavFeyXv82UJ8gfD3DXgRrEFue0Ln084sjf4aYnBmv
	hx+M/wctMn85UnZDUck2xW4BSrlFWXOq6ISTD/0FVMVDQ1k9LV9AhiGg281cEnDALrnY=
X-Gm-Gg: AZFdTZe/6PFatdMgEKRl8tH1zaP2GkjKMR25aXwwnKPLneoIw4cR402JJBH9rsBOfxe
	uGfZ5c+t+Gw4BjUHn6y5sS/wAty49LPsyg6SD/cJPsFFQ7MugvLuY69Yg7h2XfJi8Z577xXIo7y
	zyAbdn5zPlm0xpBGtRWfIAUJjbHq6lInEOOs0GrhFltxvzPWZGu7Xbfo9D09xVPkcxVMTP5LsKl
	/j2tVqIZWrfuK39ruMImRIqlU6cAKNEQATSKMIpexCDGkiFuUwqsYzRIclaeYWTUaSQ6tWywL2Y
	xdomiWwux7oGm/oxEHVwoeYzmqAucpX7k+JiAeKBepTQu0XrsK3/wNyDU3Poe5qarrRReZ/VWGX
	kQrv8g7yj9sAjtdcnIxJ75FYom/b7VjQztTlJYH1H1WS0eTYp5/tUMoqBrTWCduaDbBQSOQ==
X-Received: by 2002:a05:622a:a6d7:b0:55c:ce7f:400d with SMTP id d75a77b69052e-55e4629a6d9mr136798991cf.3.1796647257364;
        Mon, 07 Dec 2026 04:40:57 -0800 (PST)
X-Received: by 2002:a05:622a:a6d7:b0:55c:ce7f:400d with SMTP id d75a77b69052e-55e4629a6d9mr136798561cf.3.1796647256884;
        Mon, 07 Dec 2026 04:40:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ad28csm34091081fa.28.2026.12.07.04.40.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:40:56 -0800 (PST)
Message-ID: <37af4f85-5710-4bbb-bb91-7c97a3a5f457@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:40:53 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: Add Razer Edge 5G
To: me@fromdisposition.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-razer-edge-v1-0-7cc9274057ab@fromdisposition.org>
 <20261130-razer-edge-v1-3-7cc9274057ab@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-razer-edge-v1-3-7cc9274057ab@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 9aLmKtrIVxTRp6igOsd4thZ9oLBStbZ5
X-Proofpoint-GUID: 9aLmKtrIVxTRp6igOsd4thZ9oLBStbZ5
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16a95a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Tt5JBQAfAAAA:8 a=-s-oYBwnygbMJL1DcsAA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX9I4NQMzmo19M
 Zh8kvTqvpsKKwgXRqy2N6cgBHrbiz7EGkmCHiSvpS/H82V7ZhL0O8EE1Uqg9EPR/wavJAfH8AYw
 i7iAJETw0ycJYRpeo2G6WaW+94RJ/mg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX/GrKeG9+YqbE
 C4aFF28cuaJtl5DqRD8hOPrZJ41FS4WFowE+Woed/MyBLqdynYILlKOFTWxCj9Ebnp23vwERccY
 5zrljZrQ0tSqbROnmMhVsczi9xLgtJF2iJ+diPrGcYfgDZFaZT2J9Nhr/SBWHy/cSxP/MzABHze
 o+pSsfjJrs3mFC7jM6aR3Z2gUtgg6P9xMiJ6EUulUvq4lnsaIPy17qccm2MPGz68Nw7VBpmPkEP
 HX+/LEDgWnQMPf174mNlZzAc2JEZg9SWPqXItE8NGFlUm4tJNpoplFgmSuIajAkUb/qxGwE7XGi
 KbJ61NsmgWjcrMoaIJiW2EMjk726/8ESQQd0kCEvUAit1alCWEVVCULudQVyQXLHUNA5V4jcpeo
 xOh9ie66L050Gpy3FOXBY6VYRTukqbC9mQe3pPNVeoBKeN/vMz4ISR4pK/95YaVFQP3R4RGv8IT
 ADc1k0Xng5CFpdyAaRg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070040

On 11/30/26 6:59 AM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> The Razer Edge 5G (codename nicole) is a handheld game console based on
> the Snapdragon G3x Gen 1 (SM8350), with a 6.8" 1080x2400 Visionox
> VTDR6130 AMOLED panel, a WCN6855 for Wi-Fi and Bluetooth and a Quectel
> RM510Q-GL 5G module on PCIe1.

[...]

> +#include "sm8350-razer-nicole.dtsi"
> +
> +/ {
> +	model = "Razer Edge 5G";
> +	compatible = "razer,nicole-5g", "qcom,sm8350";
> +
> +	thermal-zones {
> +		qtm-n-thermal {
> +			thermal-sensors = <&pmk8350_adc_tm 4>;
> +		};
> +
> +		qtm-w-thermal {
> +			thermal-sensors = <&pmk8350_adc_tm 3>;
> +		};
> +	};

Please only perform overrides via &label references

[...]




> +&pmk8350_rtc {
> +	nvmem-cells = <&rtc_offset>;
> +	nvmem-cell-names = "offset";
> +
> +	status = "okay";
> +};
> +
> +&pmk8350_sdam_2 {
> +	rtc_offset: rtc-offset@bc {
> +		reg = <0xbc 0x4>;
> +	};
> +};

Are you sure this is a free piece of SDAM that doesn't hold any other
important data?

[...]

> +&tlmm {
> +	gpio-reserved-ranges = <56 4>; /* QUP SE14, owned by the secure world */

Do we know if that's e.g. the fp scanner?

Konrad
