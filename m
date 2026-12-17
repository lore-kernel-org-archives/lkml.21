Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506546;
	b=hy/QhjKK6e6GejEv4lZtx5Q9RjmvGN5wV4tO+it0uC4lezSDsZPwN3Fh1LtOEHWp+asO
	 Ss6Ii4yB1gq8bux1n5HQfmNVHxil0210PPnGnevxvlTvBtvHlqOkdEjg85GhQCQ0Am5gE
	 wlFpJkS2gLH4BVWbXqo+fbXiK6fBPnKbrMrbzatnK8lnl5AVpOO6zz5WCCNUi8c5E3m9D
	 9niIvY5jeLklGgFxSHLcgjO9QexCothj+q3rT+N97LvXC5dp70M6+xkPVw+7c26XdtmT7
	 DOFI5zmQYBNrqpzzVo2UrLT2A75za80WJMamD3q46nx8MPCKqyJFKBtS362hKC7Z4Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506546;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2hALhI/AyvXEelheZ1H3/gDfwOuZBVUCsXytISqdOao=;
	b=R1JPXWF9Yw5N2d5Jvdi75ntvz98Gu/yXIMcWohRwwtJHvZENFDgIijeXqHySaPkBvXs8
	 1kP/XNxqXSJXv1/L//AWweSjqcBz2oJS1wfwIDEcqyFqe7A3JXPlmyz7UfXbJwHcy/2Hn
	 E2ClmBEb3RoTxsITbv+D7MiY2LtQXXAJOi3Dwb4fKWGJvzkeycb7Jfxu6zXNDFvom+/wE
	 6Kkw66uet0CG5YnL3SZOQ2RJG4xMIclHlICF6s6iIyCqxfBFAlQIp7sHCKc8w6QkuvNfg
	 gL+YU8r+wxSDU8eJ4v3FMVHqsnMAEDp8P6crGPww+8vrqIcW+S6BTRz8/+WlACGHjBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mibku5CT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4t0DOMt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16A9606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16A9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mibku5CT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4t0DOMt
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBB1Qk2339415
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:22:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2hALhI/AyvXEelheZ1H3/gDfwOuZBVUCsXytISqdOao=; b=mibku5CTFu+odyGE
	9LDXK2DeA9NHQam26/hpgThYTxB9z+eTOkLULO9mB2J8Fa9YIyT4FEF52m9d2xvt
	eupJaXaCu6C6iNuj5rJ7gbBehuGSysUSBpLMAiCgsxKssSCLS3xeyAvpJrnxmd9F
	bpO0SK0cTX6nvMGjhpBjpuAPFxoKLkCwp7oP6+64rauNUAGsiZpazXFxnfqP3hCt
	i2jlQrqGWg7WYKzFUV3zB3Rk2zNLsVRzpgLcAaEq/Weoon3Wt8CfmeGIKTyoe2gZ
	yPPWo7lVjS8xbMIP/X5BFn/5fBLZ9YN/fVaNeK9gWzK00F9mFTHR5pfwxnoXd7VP
	AKML9g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjbth-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:22:25 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ece5baa1eso1455681cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506544; x=1798111344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2hALhI/AyvXEelheZ1H3/gDfwOuZBVUCsXytISqdOao=;
        b=T4t0DOMtdG2Fa2rsUUWLXT9K5ZhHnh1+cE7v/aN5Nvo1v8FIFflZo0GjT3qV+xJXN0
         UQJfy18mcREWjTHyfgHV03fqwaOdFHkaSULg5NHmkZAePOdRj5ISEkILIpzoozfDfoy0
         wQIM/pSlDiArlcPO93WjnDjByaaSzQjRtccRXdvvPkK6j88lqq3/wQt3BbThcJ2aqqZg
         qU7Ron/zs0ApQBY8Cqz2HxDlZVwbNYQEXGW8zC6rZzgFIdAyqER6ZGqvR7nuLySRARKY
         lia450M0n+1Ezz85mAsbK7QYav3co6MpnMPZxtpQF8YCq32lHdDAZtsTUrwdpO8IdqQF
         4Wcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506544; x=1798111344;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2hALhI/AyvXEelheZ1H3/gDfwOuZBVUCsXytISqdOao=;
        b=bS2JGvc/YC4u/0xINTJVXDQ9Hw2nIFuOkBVVonqordx7TBfyno18bApT10i+onLwSQ
         Jq//dfMTApBX2CipC1S1SJnOLwkVVPluMfFX90zDT6XblUwicO+M0Wy/ep89pIN+Qsvc
         Qaz6tV3PQcBTJ5hNQxTTl3YeeaQkA48M6H+ivZ+yvY5hJijrXJKAJ1ebMm90Y86aP6DP
         vD8WRwQNwiN3njf2ayIf7drJexN6YGl0Fsudge4jEVBOUJUL6jRurumWWCHrDdRxoVo1
         lztfOMKRfzPnWQaZnnIWJz+I8S14AaWEWxNJBgn4ZvDKNntKjnDmVIn8w0gxA+2Lqubu
         q9Hg==
X-Forwarded-Encrypted: i=1; AL+hErHZRVD8HzPli3w6JSvnZRinNtTBUNB7mnzy6QHPMRsMo29dkbFSRswA+iA8l3Yl1kQd2XkhEE3EuUI9J8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsbTilJJt1FXt5Sp+XOa1HbQvbFppDdIREzfib2IAP2Nk3rHHd
	u8B15lCzB58rFQFUaNYrAhOCoiMDPc5aCfZfmlSb6qaFswtCyl8czePVth5cSaq8rCn1HANvA2M
	s/pumgel+dDdwsfgjA65lgyotsVJAqGoCRrMnRECkRXEu61MrRLc2qJ5ye//mzxK7ib4=
X-Gm-Gg: AZFdTZdMlNvCq2GRf7dxU89aYSF5JXX0J4rojTVdNImVezVoaOG+4KnMtoQgG0Zvkfn
	T+xJ8v47vI2Bs7EquBJSUTiJi7CAcBzjW8FocJJjSXB4CGn2czrLxeUMBHQmOOaCyhWBWwO0zjV
	wF39m3f5vHIkYG9Kd2JF9nOfCaFp3a6m0nXNhDqSMGlmFbAY7JYNQd0I1Ps6ZveQ1UyGDaFJqzJ
	7Fm5w6q4nSEMfWguGeSlDojWIkPRINBxtclf5gxvP/QOuI22X9+06TZXzkLr2wbqCEKMsdrocfY
	2S4rEr1bpr7HoEt4OWRPp3DW3VXPbIpgmEays3ZJ9mctIiYRqhRKy/NtUAE9Y/bkNSmNF2jyM7h
	CwaLeQo2zs8rB6iSmq/UhZLQmH7qSxOa8e3nMBtvdmir3bp7Jph87m/YP8eUbwx9GXmBJxFcaGY
	LK2benog==
X-Received: by 2002:ac8:650d:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-56050a4a54fmr23235521cf.3.1797506543720;
        Thu, 17 Dec 2026 03:22:23 -0800 (PST)
X-Received: by 2002:ac8:650d:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-56050a4a54fmr23234991cf.3.1797506543181;
        Thu, 17 Dec 2026 03:22:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fa90f3d4sm2102913a12.1.2026.12.17.03.22.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:22:22 -0800 (PST)
Message-ID: <2ab3a3d4-1b2b-4db4-9879-46141f2bd6de@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:22:20 +0100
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
Subject: Re: [PATCH v2 4/6] interconnect: qcom: add MSM8998 interconnect
 provider
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
 <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX6Z9CnzEHbnNl
 As4Hk7NhRFiyA77YZ+/D7rfGkPzP3rfvV5SuZ5C1DwwqGbiAtv925K7AHoF2h4mqEoCVm+PDYRO
 2Y6CItQza5MFnFMU3Fefnt/Sknn1v/s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX5n1vSq/a6fcS
 y/yD9YJLu+mYlarMT5k6rNll4w/M3olIuhEUbhSnW+k1CAKeDEh4SE8v5//aKvKDJu7gjj0QiD/
 ytScK1IlxJhhwk1c9IFIYKGmuxNK55gRDTBrgmKFdVtR+eehd6b2+rxNmW9q+3mp8wo127O66MA
 /8EWMsh2jwP67nwNGP0LDip3VkxyQ7dpggacH0f9HR9ib8tMDWPmbX0NsFEzsG7NDUtoyDBVxxf
 G6n7y/OfloSRYwqBnwZhdjYlBP1knDdYRRaLuUsVSXufhoC2HnVX1OIjHAIAB6HzhMZjosB0PNg
 kOZ9qx+7tL12I3hETb5zgY2c9n1cnhGT7Pv01mHIiaW0Nofsbu5kW70HjrQoUPTAoVEg5p7w171
 +EokSYr81eEfzETDG/sB0+xuU/Owa8LnHmYZRpQaIyK2vD1QfRl/zImILPS/2rJ3sFv/c1eKgEC
 XeeXy48Y2vpXcZJDeig==
X-Proofpoint-ORIG-GUID: GWyvGkF640Kq_qL2HL-QLlPAOHYg72rP
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23c5f1 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=to9PWu2TfOAR31G0D60A:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: GWyvGkF640Kq_qL2HL-QLlPAOHYg72rP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045

On 12/17/26 4:13 AM, Dmitry Baryshkov wrote:
> From: Konrad Dybcio <konrad.dybcio@linaro.org>
> 
> Add the complete MSM8998 SMD RPM interconnect topology, including all NoC
> providers, global graph IDs, local onecell binding IDs, QoS configuration,
> and RPM clock resources.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> [db: add the vendor bandwidth coefficients and the CPU route to PCIe]
> Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
[...]

> +static struct qcom_icc_node mas_crypto = {
> +	.name = "master_crypto_c0",
> +	.id = MSM8998_MASTER_CRYPTO_C0,
> +	.buswidth = 650,

LLM points out that this is highly unlikely.. although downstream
insists this is the case..

Konrad
