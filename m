Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999668;
	b=O/bjoOXKZQ5a6wQLf/Tq59mjAVDmeK005KR876kIWSDogueLOx+/qe5JeHeRhy6+3Un0
	 IWq5Vr5EO6PcCv9UYGLDbBhZkUxgNyvrYFrJH7GWR5SUW5qrTGnvFOVARLUeg1Zh2Cjn8
	 MTOw9SAt+b+AZjpxJVmKGX7RpUATTt2+UMxPRB7TB0Um29OmKj+hzMsASyklaFYEii8Pz
	 gFACBucJKDNBIZ6zSgQ/l3IoobXrxz09tho7/CRS3GRRJPpVcKFGHn+QsbXZ172w8PBQ7
	 SRNC47kDnboE+2hUIdFrg3hY9SJEJcHZt9k6m0NeegsMbbz4GpD+4BtPD+yx8oQcrmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
	b=RhlswIwidEb11RgjpfZvSRXb7xOVOOyvd2uJGY16LV7HB8ismbINYb+C/mXN0NpdwDfh
	 NXJ2XGo71TW8rDXPTTP6WDCwubrmwUah6FBImRCw4vTwCXUM3H9bLdsE+lp+/Tabz4KUp
	 osRT+Yu3obncrK2XulpqNOt+meiiPRDajBS3ldw65/J90EFs5oRSSsxyTm93qb6WLK16Q
	 mSTvTcIizUi8rRWNPiW1KkhOkXwiGPlOzJEguR4OsS/GQi4X0e4jCVnwurboXmKe7wvJd
	 +uEhzuk1zlp5+FhjLXzVvP9VDCinGdz2DuCiMzUfkSM5lfIlQerOyUcNBO/0lxmHlQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aGFKzSsj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DTOYmjOO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84117606A680
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84117606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aGFKzSsj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DTOYmjOO
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRQ52956569
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:34:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=; b=aGFKzSsjBv9p0zyi
	9NKQpIyvrvs0xvzeDM6Vw7UQOyJiqKryRODTi5cc35nAR4kJGD7C0EGhdiQ0GouX
	6d7Q/+RFAR9HLOvbHWkXgz052ehSSaFHYKVTe3jM65JWqfibcaTm/SZv1Eygg4Yw
	01HRkc3yc2vZ+Tr0ZK0ZXDeCtSw/1T1Vpt13gO/qcL9Sr/XGX4kDk52f5tBlllDx
	ZRVrDrSBj4RK5ia15wM2YCBxju6iQTA0jxRkewkEZ3i2X0jB7ouXFzLDI+0kYwYg
	CSLGbdpl14djofQdyxzuevCdEYg/vF7ykH/MCheYtu+imvrXs5CaPsQNdUM+6tBs
	vt36Kg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw3bga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:34:26 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so29302137.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999666; x=1797604466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
        b=DTOYmjOOjHLtvpJX5Nj4MPNxxevxLuKdAwBJQQQpT1JrfH5E+TTcheYvU9ccHyps0k
         4viUg9B5mL4R4cEUzgslncE3MmWfqkpzGEo5sVBjaQtD9xNLPJr6wrm10GnEwMPc5EgT
         lR8b2jBPD0OQxln1S+93O7SHiP10Cvj8be7mR3aq67ere4t+sp+irbXfEVFzTMWj0d3c
         tzIA/xfQqiGXZzCnyPt1w7ZiOSkP01LL58tKv70NrDG2pAXHsWHhhdrXJvgC0wOUdN6P
         lRs+uhQDRaK+DN6kw5QOrNmJki00pfHmScF+FtwCk8bWs3avDHht7eQQ7s2N4Fh8i0bz
         a8Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999666; x=1797604466;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsczPvYB+qNx9bG5c52jlhry3Eyt5u1iYuLwXRNLdvY=;
        b=exo8uzCiudIiAKbroVUf+dBKHmCKEQ8ZGBdtypCH2jNNpbtx9lrBjCbme0dL0RE8He
         biVs8ADFq7v05eP7ePGIxFX1UNW1/auLkisMaaFDHeo5LiPTxw0ryfT2GsJx5rsTVzyn
         f8EIuc04xvDWLjezipJUVGhewqh80iJQMO12JdYrTChv/a4DsG217sVqGW7EOrZcucw4
         e/cAdjnFsEWA+M2Xvymf5RG4jwJx5i7ZJNbgvgEeWwB2mUnViFITylXLa1A6JrxEwMos
         FbaHMx1MM72xhfrXgPRnOPlSkn/PQlluGWm2UOrtO31D6TcfI5TwPI0/uQw+wMxQ+b18
         p4kQ==
X-Forwarded-Encrypted: i=1; AL+hErE6AFF75ijhXXsSageHBoDdfO1OIazb2myV643HhxAIf66Bmien9p+kTrZ20Qr2xbeejDSH0+4V3QBgai0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0OKvNb2DkReAqHDH1LA/bm5AiQyrXIC5X1pIa4mhKDwLKkHmY
	/yQLQyAvwDqRIRFBW/ozbJMMpP4Py538fVJaiMktspcUvYzPFi7rabTCq7+KBxAIitzLcKDPKAz
	xyuIZwH3WOGuhB3sM9LWBA/3I2tEMDJIjALfHfoj02Stg6zBFsa4J/64R3wxVnZjVQ2A=
X-Gm-Gg: AZFdTZerT9xmMcKuuXa2VprjzFadtj5bwnFhf2sheuvF3PtauqqpOh6UzOOqMO41HGP
	qM9yodhuPxheHh0sgZK6hww3O6p0RqF0iKytcA6XkM7ODzflDtk7dmhdHH53e8lB1L7RdlWspwt
	SFRfVkAiHAakauPigTzwZvsbUwvW8FQ8i+Py9AcQP2SvDS75P5p45li9ZUCHpqr/DcqU3lwLlm1
	D1JgtJhXi+GVsVZdJkZUme8CW4oNkCS470rBg6+tB0F+j5P/RWFxLFSgm1J78d7iL/moczuDDN9
	AYxrMWh4wrveXZyD6l84TQjSJ+hcLM1MYs1b/QdlP8/kJM42J7uUCwdztaLajzKFiQ15czOHZx5
	0I1EwOY+wwDm5c39m1NfQvbXtG4FsJXOFWvHxsWXAkB+pBPPgZ96fkbA7HZvWh9Squeox5I8=
X-Received: by 2002:a05:6102:a15c:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db72d4307fmr1538561137.1.1796999665625;
        Fri, 11 Dec 2026 06:34:25 -0800 (PST)
X-Received: by 2002:a05:6102:a15c:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db72d4307fmr1538515137.1.1796999664988;
        Fri, 11 Dec 2026 06:34:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a389basm569968e87.48.2026.12.11.06.34.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:34:24 -0800 (PST)
Message-ID: <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:34:20 +0100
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
Subject: Re: [PATCH RFC 2/3] dt-bindings: i2c: qcom-cci: Document Nord
 compatible
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-i2c@vger.kernel.org, vikram.sharma@oss.qualcomm.com,
        nihal.gupta@oss.qualcomm.com, vtumati@quicinc.com,
        bryan.odonoghue@linaro.org
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX+6Xjw/3u/+/f
 wk9XKABiLa+R7h4lwnSPMJaITM9gnrVZPhbnl9oWw8p72JplmKYjk+3AwqeADnSQtzWwsi3O7XD
 aIrePUHdqqimWtioofqUtR2GmxKNEGTsSe/aW7PPdHUyXbzW+X9S7j8b7TXxur04NYeI1AahfUY
 GtLX54QqKlCN8q0HOG5P9Jks1sLCJNqxzs75fDWDc8ajepo5BHzACw6M7Ujx+ZoovZLFQ6MgTpH
 IaBS6CC6cLo/kvmDUK/V7Fzm6nTvHJA31IrVXxVoJOfVmQ+TE5r6YKR3BL4/olo5T4m2DjrxfQ/
 4PEooWvw3QX+Qw9Be1ktEVNXvrKAts70EwHxVsRmoQiYuib83VhuZqGsSALwD8h+v1jtKrI3hPw
 gi5jEO7IKvksXjs1Hx9yvkoxhoLYGUMDumoqN5cVurcApTU33AfLGiKM/wijNoqBOmQlm3ob9fA
 i7mKzZLOmehGn3N9D4g==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c09f2 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gNKNBjcraVyFTjPa_3kA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: aPwMMLQApWqUJtyXCEFyf0JbmwOZ0Nxd
X-Proofpoint-GUID: aPwMMLQApWqUJtyXCEFyf0JbmwOZ0Nxd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXzewrTR6/sxVJ
 Mtj6Mc0Jkf5C9nyfx5fIJcFOpQtV62gMRooq4ViZuYElqal5EhvikhYYQYtivvRtna2HAjJkOka
 FZFRqFG4byqqcwmJcyYqatZ1th8xJaw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

On 11/5/26 12:11 PM, Wenmeng Liu wrote:
> Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
> is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
> and the CCU output mux must select the CCI before any transfer can
> take place.

[...]

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,nord-cci
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: Camera subsystem top AHB clock, needed by the CCI
> +                register interface and to access the CCU output mux
> +            - description: CCI core clock
> +            - description: AHB clock of the CCU wrapper the CCI sits in

It's sort of my fault for not paying more attention to this discussion
earlier, but I wasn't aware that skipping CCU impacts bindings.

I see there's 5 CCI hosts and a CCU next to it, all wrapped into
the "CCU wrapper".

Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
AFTER all the CCIs' address ranges..

Then, CCU and CCI are mutually exclusive, but in my reading of the
doc there is a usecase (gpio control) that the legacy CCI is still
useful for.. do we know if that is consumed anywhere in the real
world?

Konrad
