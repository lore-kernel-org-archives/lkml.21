Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242551;
	b=XO1b94Jo7Sfksl5G7oeFaD+QE+lLVVTNH1R2mg19IejLDk9oOuyVYd1vcE09sILwGir8
	 xaNXk2Q/Z58xh6LtEC6JEmJDdEQDE/QPOwJ/KZ0T9KmjCHF4eT3uIjc372swT8Pqx42N/
	 gL1hqUyly7hHsAQEF4RH0bVn+ugOUyQwFkK9hju1Wts6f6Ik0Wkjr8vKLU+durRK4svIs
	 /Loc21QGtH/OXyXkzSgIswux2ToKn48/xa/9E9n+xiH3PCHAEK5M0t4rVtiCOjL8WL/Wo
	 YPknMKUSUP5hc21k8oQYY7STm6IoW6t9lP802HY7R/3w/W5X9OE4GwxI9QTquQgJ+Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BQoZnFs5tsbZZOSnvn1MCR2iXuGj13EbM2oZPoRicds=;
	b=Cm/26UAV0xWlpHiS1wvGM+w2ZHToUUoKR0pK4rD6XQAIJor3zmYl/GcWrcprvWkffndF
	 S1FyCl/jjyOT8uwAj/Gl93VQ92Kenx3WKrclb+1TLUmgnICJbJeNBwVhfV56G5d1lHa0O
	 879lD5xDauQzUm0jQgzU1TWMk8krbHUpNtlodxi7Kk9cQepHEe1vtmBZIisNKfAJzvIlS
	 4PPS+I1ePUlH4YSqC63YkN5KCxCq1QpEMDR+2DQcPuwiEjgjp/cooKXgXL78syyBIJ+8X
	 EKTPlQRHNpID435zGyIFF+fphNK46dWeF4zAD2F5yuytmlx6eUlFlIn0+mIlGd+jT8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXfXpVsO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nc9KITnY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64077606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64077606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXfXpVsO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nc9KITnY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V9cD681535
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:02:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BQoZnFs5tsbZZOSnvn1MCR2iXuGj13EbM2oZPoRicds=; b=SXfXpVsOwVDPQ/DW
	chabqXLyj9p5mE5ygs7kdVc9XPGOKZpvv9iZydHBbsmG1lB1nx50LVdA0QwwbmUD
	VjwJKk2R0aErc5UxIUsFO6zB4rTVZjK2Z4WCN2aQ5YATGMZRslLBSi68DWXSiR0D
	031PtOIx0jpfzMKL9Pgpp3YO06E4KCrorB0ysuQUh6yzeW84WJQ8FGjpblVsmBf/
	8x6OsMCtZV1X3+ZC7dquuvIICKtmSSklojayZfKK3cQsZVvYYLCwVMhTwPTP3VlH
	n906PwTGcT6mvklbbEk7iKLMocYVV4+Hd/UzZwrkeU6FR5aCXYA3HnbiZMPd7FTL
	eA8i1g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkwe7j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:02:30 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso4988371cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242549; x=1797847349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQoZnFs5tsbZZOSnvn1MCR2iXuGj13EbM2oZPoRicds=;
        b=Nc9KITnYYtYb5to83lf+bhm7L6Kvu8cIHaJ+mstioGaJXhtwJn19ZmDkq6AJm2EzIW
         LbN/DfZjRJuhwJAPIuQKDgBa1D1lfEaKR3E4E1exL6wxrXZrW9PWQwFoU0UdNBiTxXON
         lTKMclcqD/2t0MgCQgHiaDTkgVWOryqW/ko4u6RgHpjK8mhQM2QNVOtY5xF+Ked4FRl1
         cYoOZLNvdnv+YkpmxCWE4syLU++P5dxpOr3itwFtpzruM6BhBG9umuKcRTpA2rj7XBUU
         +cK2kg/Ql6854w/5nicPa7r6lki97p61nM2xUxvUQjSi4VLWNS4Qfu9SCMaRtTjzkGXq
         H96Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242549; x=1797847349;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQoZnFs5tsbZZOSnvn1MCR2iXuGj13EbM2oZPoRicds=;
        b=ee0xMTBRZLhF2yHl/OkLb7CQdLIznh/OFhL3PlM5RhVN8IP0V+cy9tFNDLpEi4bMYk
         ckzKIl2WOUfaCS6Xd4aYuzY1cKu3vgomb0Y/k1OGNNgIgmsgj4SGl9a+QMUBJqHIiKuq
         iYlkRcKiiErdFlTldR8BCBbixDQx2kNPXoJ4kNf3df3UJus3LnKDeVR/YnaBXQXeqcYQ
         ynzxDCe/xYwgbrrzvea0LNm39JdU0gRRidspK6BcIrian5a6ZuSDIRtI2d/J8cFmNHK/
         VYdaNQGbvDI+h9F9QCQ8e1BTvAByB610bbjTokxnUtQVlOckCkocQGVDDEnFGLtDsXCK
         0l2Q==
X-Forwarded-Encrypted: i=1; AL+hErH5hlKpxxjTEPXusvR4zY92Ao/XGEecbAhX0CZyYNZ/FV+fM4rWS18t2A5kjGplRh0nBEG9kxTTDpPamLM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VWhUJH5OLFH6uYPkuatxZwBkVUw4nuZrP2cbMTFT3O5uQMoUR
	iyQPWSsXGTFlVjxZXMI/rJSA/B24rYjzLBsT6bq5ktL8vsOQxK2UrE0wsSyho970esBKpFzo++K
	KGebdj9MKQqaOtPY75r/ajSgfM6NyjM94xJe0c0MDEWOpFDZ8sb1/F5KRcTkIaJH/Htk=
X-Gm-Gg: AZFdTZep0ehUZr41V/RtySAoi3ccP+uTmojP5l9RL4Nd1059p/SSWHvbT4beRyO+5+w
	YGQ1UCLO/XqEe86K0zjKHwQ0GQuOe5T1qun9JETkDUSSt994tOCREnbwLiNDLgV8/Svg7MTdRMU
	xSoyK99EU/OwZyzjgma8qMeP6zaUZ5d/bPnIbJN9cbgTcaxFPV3k0yGS48rhf1GjhQNa65BjbyI
	7ice8XeYl56MW7G1VcpW8QRI57gjUuPa1R9s25chYjDB3HhZQX9haE1XHW3ghSj4r0hVRNjpMDh
	8jmyMuLHPYBwqq2M4u2257/bUFuEJ2DUsM/57t3ZVsrvQY78NI5uWzJP//5gb59p/QQHg/FmAY7
	RVSS/d3POkQpDXARnLAwcofa4kMEP3gLR16wn+s/1Nif6pMDFjfogF/uEFFE9KZn1b4yfcqg=
X-Received: by 2002:ac8:5399:0:b0:55f:142a:f097 with SMTP id d75a77b69052e-55f142af1d3mr87634821cf.2.1797242549454;
        Mon, 14 Dec 2026 02:02:29 -0800 (PST)
X-Received: by 2002:ac8:5399:0:b0:55f:142a:f097 with SMTP id d75a77b69052e-55f142af1d3mr87633911cf.2.1797242548792;
        Mon, 14 Dec 2026 02:02:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fe33bsm160346966b.74.2026.12.14.02.02.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:02:26 -0800 (PST)
Message-ID: <20269823-5068-4004-991c-91e4a5474229@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:02:25 +0100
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
Subject: Re: [PATCH 2/2] interconnect: qcom: Add Camano interconnect provider
 driver
To: Aditya Choudhury <mail@inferno0230.in>, Georgi Djakov
 <djakov@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
 <20261214-camano-icc-v1-2-c033a3a011a0@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-icc-v1-2-c033a3a011a0@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfXxjsBUAjKu9g6
 p99shxisX/d9OT4ooYCQPegmAOKLsnme/WPryFZxtWGjAAROlfE72HZxHyYBUORwk5SJ7/Z3k5v
 yZ3N4sBjwM7SBxXycBO+BFeSgcJBoZ0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX/jkP7zHcKi9G
 Xadw8D9rxzIE29tgLufNyOkw+3oBCTP+MoyThFDOo+cYfeIddioaPtqpD9EtehxfJW0/JcUf/pt
 n3RHQzoubvmDzKPRWrFCupYX+TZdg7i6ZUGlpcInWhyEUTpztoOVIBaA1PIzWTTzNiXZ4qcxM2K
 3vAA1ugUm2a8tJoQ2qAV99ICYzAl88SQaeZEsEXXUdL34KDBnruYz/9dQztFreytS41EvnadduZ
 VIyhExzMOfa3ZARgwaqEvyU48BAQRV2tMfCke5715o7wdLRh+bn6LqLbZ4iyQ3dO1eTFv5VmEMG
 yEg+l/OyWzu/Di9bvSsybeQM5JHYTC0Jfh+MivlKVyHHtpLlW/ve2vV34zm/QCsJQ85ja1gJ1D8
 0wJkLsKrERL/AkWvLtgRdnN8UKAVa2Ddv2FXUDIkOeXy8ykwFQQIc6fWhyQ1iqrHvNr6rCBggGF
 kvn2EPm4UUEtSu32myQ==
X-Proofpoint-GUID: sVHwgKdoyuv9kmQuvgmdn_mqdxuzezoh
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1fbeb6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gN-umZZ3Gd26RqN6yI4A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: sVHwgKdoyuv9kmQuvgmdn_mqdxuzezoh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140039

On 12/14/26 8:46 AM, Aditya Choudhury wrote:
> Add driver for the Qualcomm interconnect buses found in Camano based
> platforms. The topology consists of several NoCs that are controlled by
> a remote processor that collects the aggregated bandwidth for each
> master-slave pairs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

[...]

> +static struct qcom_icc_node qhm_qup1;
> +static struct qcom_icc_node xm_sdc1;
> +static struct qcom_icc_node xm_ufs_mem;
> +static struct qcom_icc_node xm_usb3_0;
> +static struct qcom_icc_node qns_a1noc_snoc;
> +static struct qcom_icc_node qhm_qdss_bam;
> +static struct qcom_icc_node qhm_qspi;
> +static struct qcom_icc_node qhm_qup0;
> +static struct qcom_icc_node qnm_cnoc_datapath;

You don't need all these forward-declarations. Check some of the
recent drivers in the same directory.

[...]


> +static const struct qcom_icc_desc camano_system_noc = {
> +	.config = &camano_system_noc_regmap_config,
> +	.nodes = system_noc_nodes,
> +	.num_nodes = ARRAY_SIZE(system_noc_nodes),
> +	.bcms = system_noc_bcms,
> +	.num_bcms = ARRAY_SIZE(system_noc_bcms),
> +};
> +
> +static const struct of_device_id qnoc_of_match[] = {
> +	{ .compatible = "qcom,camano-aggre1-noc",
> +	  .data = &camano_aggre1_noc},

Please unwrap these lines and keep a space before the '}' char

AI findings:
- Missing .qos_requires_clocks = true
- max_register off by one (the value is inclusive)
- qhs_sdc1 is not bound to any BCM - please recheck the downstream
  driver

Konrad
