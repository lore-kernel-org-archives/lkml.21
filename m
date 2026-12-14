Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252173;
	b=0oU4eDrj9/22LfM1TFG/u0PK/e1BeOG6imxFibh5LKtfWc9aaiCraESWQX1XTOiMhZu/
	 I/VSURjnJV4aa9+S0IQNUg3sthiwuZ0XiQy3QrHyI86cW4oL/oB3PG8u3MCOCXTKqZ9FR
	 XV4gi03PQ9ble8xA+4hz/dB1qI4wJKkYiOVwCfw2gtAREkYd4E5ibpfrxNUf5SNqfFaYa
	 8RKW3fcswkqjcMKmIayVHZqGremCKWw6PmProF6gn9SnUlmqhIl9xVt7j3wb6m1yDi0io
	 WXHcwhdCDaWhv9egbgdUc+8J3wk00rThAQCy0qYbcDrqwNmEnqEH5QydI7c/piFWj7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252173;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TW7Ns9JUuPwuuJ+3NOVVxAjv28gIkK0gnA63FuCpEgM=;
	b=nYZ5j868rI8E3lpd3p+bylyh6r6EHALcKhqVb/7u2egwrSc4zzju7VishX3IB6C6djmj
	 mXSYsrR4irzNbrlKUooIm8s0dGVjhzQEBDrRXi+H/QEyfbbEy6nvf/mVM/BQ+KCSfen/v
	 gpYDCcDB6TyBqxbAcsQjeXFucTFWXxIuvdffD8bu1gWj/Jd2fhOWpEga+zY/1dL2EqNen
	 9qdk2C4PBUuHLWYnif0pUHk96TaA/gYCBmQaXUfC/YWmTNwEVaMKVxVcx1ciWz2+218aX
	 w7nJ0Wt3RP1+icXa8t+W7Kr4jwJxzJhiP5Edvh0jfPD85Tz0k6DW6zjFvoNT+XWv99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kD+9uhqU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P+y3jMCE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89F0606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D89F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kD+9uhqU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P+y3jMCE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLqO802705
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:42:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TW7Ns9JUuPwuuJ+3NOVVxAjv28gIkK0gnA63FuCpEgM=; b=kD+9uhqUf5ndUskl
	ez96lMX9KqO1lSWB8n5wVwrA/8qmvXrv7Ed6kQ8NpfRTz5M3g/l3AoAbIZiHlpPh
	BKcYX0LFc5Cs6NINduNl/6poBAas4+QQ89QLg2/bC56abNY3MeVUaP84E70Jp2r8
	PjI/L6jHk81fbt6O208CNGa8tgqO8hg1vDPH6JjPS3662vQaET+BLTFH0pQgGt6C
	dcox/xXeadZL04gf2qD1XVOoCzspwxUW771fA2j6Pc8XcE3+ANn/dxHf3MRiIaXg
	NUrpnnYvrXU7PmtcZ9HGQrVYwhRXJFcgcHs5uLxLDGpid8AmkhIx/63bXSESzsAp
	MXIGEw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpgw67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:42:51 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eac84f7b7so2255491cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252170; x=1797856970; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TW7Ns9JUuPwuuJ+3NOVVxAjv28gIkK0gnA63FuCpEgM=;
        b=P+y3jMCECDO8GtvBKybj0R8rGDRgMk5/bH74BOgmxVQPMwodIr829i9QVfGJ9x5TqS
         TzwqM+PhSpMNT2wprwSLgPjxjWo1HRs5m6HPcwtTGQaOsB+0uybwXh7zkC9CoJjrM+tJ
         vvI3OIgvpAuHmqU3USoAvLl8n4Oo6e+f/3L98KFGYcwch+81J4LoXiC7GbtE3Z2TFM2I
         3B6KqT3LWKKk+BLlWH8M9/lajKi6k3qtXBef35hl6jvIkg97e+xYBDZjs+W96LkG+JS1
         nGZN6kaCuwoajh85Q2u1JfkaI4luVlU3tfdF6Y1y9S39Vd6IR8ppAtxEohHWJcZXduF7
         FomQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252170; x=1797856970;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TW7Ns9JUuPwuuJ+3NOVVxAjv28gIkK0gnA63FuCpEgM=;
        b=U/da3bxPSYvF/spKVhiRuDtEkOgNEGcoIq+4MC3IxLGDAxO1T9ebweqfTy4MWH5c2c
         92xFo9Ir/jgrPMOKb6YDFfnVqvvLqUtY8dviImfif1EbdYPgLqTQDpmaAzcWijPW30e3
         kcgoiWFZH9P3sriATu6By+UjwHinPVNfAAJrja80ffwxOClRTC+hm+AwYjvKN6U/dLsC
         aEiFlmufIj5qOT6+6ewgIR0zgxgnhiWhXJPYH4KevDIRV8mlxm7tS4FJyc8iZPzaTKcH
         SywIv5uJfIuTtpKt4h74zRx9ybXk6E3rScTfOFLUJOlx51VZS2K0Pllxslyj3F7wEmot
         4TcQ==
X-Forwarded-Encrypted: i=1; AL+hErG5TMMxWHH2vRKi55CpvA/QCI4We1OQScCelV5ak1Uc5InbXsHsrHLMP+BKIRmYbTG2/HUNojZGFYZ4W+w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nB/No8OWGKQD1q80G7+KpzLENn0jHi07qCtCUBUNrGM6p4qX0
	Yz+8RDP/krTgBfiTus/fsyywWOST75+UxE/tTHP2Gd1B8krveNor9YL4XflHSHG7zf75KzuU7Bg
	kyuqZV27Ypx8H8JLxNXMXEVD0GcGX1sUWNSdooJUXxqm85jU3h0GwgETz3NTNe8fnKIo=
X-Gm-Gg: AZFdTZc9CBxMhfsQFkrvp2OlR7RgMPBekY9SUztvVobPzeVSsK7Ns8PFkXdD1Vk9bQE
	ikMgJEEGafflbPBsCTmWS7a0dGKVfypiz0t4jGzofA7I9G8BYRABz3KSubG+Z3E5JOqo2nVDQ5l
	P/CZDHzIMLQXZT6KRo6OtimPqapNNAdic3oAzcJfRVvchRO+cNGbvrtJqe/3/nxqFAEYv3eeA5f
	DmoLeMa3GfjRbNHHyacPhLiqdZ5ERFH3TQenqgC9pECSvCZxcacvdxKTHsFc7q9Bq1t0AVrNcKU
	tTLgi1UgoZ6QRMRAO5XY2s6tahv+NhaRLspibZGO/+DJTVAy2XKzwRKeLkoVfkdfzcefLgfe5eR
	R8grEwkGMhuSYM8pNW9RpYFEFt2X6gIBGjWLVTXdAb4secfRdwRVZ3USuiwnIFtmdN8gm4x8=
X-Received: by 2002:a05:622a:a8c3:20b0:55e:d23e:834f with SMTP id d75a77b69052e-560279ec443mr21397391cf.4.1797252170190;
        Mon, 14 Dec 2026 04:42:50 -0800 (PST)
X-Received: by 2002:a05:622a:a8c3:20b0:55e:d23e:834f with SMTP id d75a77b69052e-560279ec443mr21396901cf.4.1797252169732;
        Mon, 14 Dec 2026 04:42:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331dcsm2116998a12.18.2026.12.14.04.42.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:42:48 -0800 (PST)
Message-ID: <f1868d07-906f-41d3-a2cb-bba7f66f1c76@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:42:45 +0100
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
Subject: Re: [PATCH] clk: qcom: gcc-ipq5018: fix swapped MDIO clocks and
 resets
To: George Moussalem <george.moussalem@outlook.com>,
        =?UTF-8?Q?Dav=C3=AD=C3=B0_Steinn_Geirsson?= <david@dsg.is>,
        Jie Luo <jie.luo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112155801.610730-1-david@dsg.is>
 <LV2PR19MB7970413DF8BA90E631C5D6CD349D7C2@LV2PR19MB797041.namprd19.prod.outlook.com>
 <b586f418-a8e0-4502-9372-ed15d559305d@oss.qualcomm.com>
 <pYqXqvnKWNe70XfoCIw5qXcD5To1lzTA1BYdwXz72HfWGIGQZN6IENgVQxGr7Z0ueVHYs_kl6W5q18m70V1jj2F_nInBNewja7Ui7ks38es=@dsg.is>
 <LV2PR19MB797041C0715177372AFC317B5F9D452@LV2PR19MB797041.namprd19.prod.outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <LV2PR19MB797041C0715177372AFC317B5F9D452@LV2PR19MB797041.namprd19.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX3RSk7IPUlKJf
 COu+dYS38WAWTlEaMhWlc5MNM6XZ3ddQYZa/txIJjN+dJ+8BgVsaG9s8hM6AgcUVDcpqzQCEj/o
 KasguHTCu4dAtc8ElQQQNto2mFbgOCHg41bg7Dl0o4ie/tjHBE3bhnGJbIhetWfF1tuQy2GICae
 YPB18m4VL7jMWvulbKljejxcfTpoxdNm4UL5hQnWpEuza1bpMhqodCYrqCyyGJKOoeXTr4rK0Df
 0l8fDa2z8oWxhCuY0Zf+wjhp/hvgvCL7LrQ5I0USZRvnYwYMFBz5bWaVsryxlJ27KVXs9m2xSUQ
 b1vOOQatdmt/rJ4rSFnmObF7qjGS1wt8ATg61SH4cpxKqcCBsMnfTIbUBt3wUwBBmixBk+X/SaC
 xeg6LKCVL+XntXweI0nTK+jYxPty9bS7TUbQdKg4p0uvrPcTwZoc7pocYfU+xX1EOFUKPDRFgiS
 4qGx33cIDt90e0JJjMQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fe44b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=5jx55Q95V1mk8Mb48jQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: XGfntGiK-zFKIB-VgvBDpe87T6SQ41HR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX2msol2V9/tw1
 4dd481aMh1askRUAVbsZwADpeeHdB/b5N8F42jXtrLp72IKb61Yq18qxcC79M60c9NT1jxmGui3
 ZbiejcoGNADyPMR8jnEWhn76LJRGf7k=
X-Proofpoint-GUID: XGfntGiK-zFKIB-VgvBDpe87T6SQ41HR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 11/23/26 5:57 AM, George Moussalem wrote:
> On 11/17/26 19:05, Davíð Steinn Geirsson wrote:
[...]

>>>>>  	[GCC_GMAC1_SYS_ARES] = { 0x68438, 1 },
>>>>>  	[GCC_IMEM_BCR] = { 0x0e000, 0 },
>>>>>  	[GCC_LPASS_BCR] = { 0x2e000, 0 },
>>>>> -	[GCC_MDIO0_BCR] = { 0x58000, 0 },
>>>>> -	[GCC_MDIO1_BCR] = { 0x58010, 0 },
>>>>> +	[GCC_MDIO0_BCR] = { 0x58010, 0 },
>>>>> +	[GCC_MDIO1_BCR] = { 0x58000, 0 },
>>>>>  	[GCC_MPM_BCR] = { 0x2c000, 0 },
>>>>>  	[GCC_PCIE0_BCR] = { 0x75004, 0 },
>>>>>  	[GCC_PCIE0_LINK_DOWN_BCR] = { 0x750a8, 0 },
>>>
>>> The GCC driver is correct here. GCC_MDIO0_AHB_CLK (0x58004) and
>>> GCC_MDIO1_AHB_CLK (0x58014), along with the matching BCRs, follow the
>>> IPQ5018 hardware register definitions. What is wrong is the clock
>>> assignment in ipq5018.dtsi: the MDIO controller at 0x88000 is clocked
>>> by GCC_MDIO1_AHB_CLK, and the controller at 0x90000 is clocked by
>>> GCC_MDIO0_AHB_CLK.
>>>
>>>
>>> Please drop this change and fix the DTS instead, for example:
>>
>> Understood, will do. I'll be traveling for a conference the rest of the week, so I'll prepare and submit the v2 sometime next week. If George or someone else wants to submit before then, that's also fine by me. :)
>>
>> Thanks,
>> Davíð
>>
>>
> 
> should the labels of the controllers be swapped too to align them to the
> clock names? Else you would have &mdio0 with the GCC_MDIO1_AHB_CLK assigned.
> If yes, it will require changes to board files that reference these
> labels too.

Docs call 0x88000 and 0x90000 "MDIO_GEPHY" and "MDIO_EXT" respectively
so I would assume the labels were mistaken indeed

Konrad
