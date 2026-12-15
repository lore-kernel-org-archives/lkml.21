Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351164;
	b=s+/01Rktemgfmp2/uYu7CuM/4hxnSAYuHfP4WGylenT0cEO0wuddY+cayG0DKgzZOcwm
	 LTU6oys0sCjXW+wR1HCQrUG0NIABaRp35dX7kQpZAge0CK6kg+5yl1wPUoW2kotqKrD9x
	 lQqowsPs4NRBieGvxq/jZnVKGpjhBXw0PUnorl2sV+ZrAaMIMt12og/x5vqvZuicVqOmX
	 nVVEMi4Cnmx+2k4zKlPbkybqM/puPrA+Zzgylcjb/y6QbgNrYBRhzc4aiv012HzDdUWWa
	 /ce+uNnmQqUKA8k/SrQHU7JjVZM0yWpjbDi+6MBfx/DXMDfV1dO5j0Foo+gY29y11vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w6bcIumFXxRIBlAJsWLRbc54Z/HjW1siAaVX/lUaZTQ=;
	b=PHikcV3ZyGk4xno1DbX0X+0bGGjNrmwTDAZBWxMjqKRxBfphJ6FN2CWF3nNSpyhxpCc+
	 Ticr8pCV6QfsUYICEyUxXzdefKQqHjcnqekZ3GVmAx1fZ5B9Fw3duPSs+6hAfR9J70l78
	 B+zjKe800Nmj9zgLL+O7atjhNu+darkJiwPALMN30AbNqDSfAgDejBk+t/FNGDYX+DvXr
	 uts0Pyf2CrV7hG/NtOviDRZIDP0fS66tu+uFMFGlnOHEVEsQkEzh94AHIWCnpVwQ4hW/o
	 FyJZbS5+5nKRybzn2nhJ50MHUf1miEo6rWjqSN6UX/fUUvxYk5uYK/qrWN63pyJ7BTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GCPUnKQV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CHs3feXu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E471606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E471606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GCPUnKQV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CHs3feXu
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD24jq2573052
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:12:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w6bcIumFXxRIBlAJsWLRbc54Z/HjW1siAaVX/lUaZTQ=; b=GCPUnKQVXaDm/q0R
	DtvL7AiJcDgYd3PPePrfzscUggUBSStZRM9BZx6mbQJEWP5J1iaBPma/RD4qjYY8
	eB/qytICLHgS+J0o2E5CdeppChGJPIe6xWC9KGaY60WWlAYN359/ldkvltEY0877
	3wCfNGM8UC7C69xKvXw92h4qi09r+0/uSdmYiS/3OQBm1iyRpFUPAY0tgQQPmcIb
	8DMxdTuPqDOT4ei0rmP3IYbIRUebw/jpv73WhICenN3h8yn98+oGDg1qQKvhgC91
	NkqMeNfERPWl8BSSOnmI/TDsg9bVIT8qYxnf7K3pHv8GTZjRkIC5w1yUcHIEepzC
	lSvG+g==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42v5x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:12:43 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so56066e0c.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797351162; x=1797955962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w6bcIumFXxRIBlAJsWLRbc54Z/HjW1siAaVX/lUaZTQ=;
        b=CHs3feXu3yEM3tDPcdW6UEwXQudeq/lGNZFwoNR7Eg40TvL87pykbL9Tc0APSrTpRY
         A/LXtocMCZbU2PdBG6eWsAsPUepickzqHv4SK4BXdjiaTCKdZlMXJcHCzNyc2gIXqx5n
         mjFPqq+9UU85onUcu8cQiXBnYqM5otQ/L1cCpt9S3eeEz8fwOMs5lftYFjYpl9ROCdx8
         /3042/nxpcV6hwD5O7ouL+f7RK9HP9N/lxL0B0U13hhjohf73+SC3VLysTaDYPaJt7cm
         +LOuJTzhMYd+eHVla0mF5Am8xYyiiSQ5FzUEbXdmFzI4hHQwV8pSbrvZKP4frQ52vc1j
         A1Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351162; x=1797955962;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w6bcIumFXxRIBlAJsWLRbc54Z/HjW1siAaVX/lUaZTQ=;
        b=w00rSAhHFZ4KD1mWVo2effTyV3haJGTKwvJlE49A0MTSrOrQxHHlyjUxUx2a+fcRL1
         k76EUbJkFmSKuZy8fdUYfHIwW4/+S8lIijA5uuAQJWLxGpJ6Y7E0P7SLSkcnvNMTUOLU
         qlVYNFA7JvoZJxmS+o3aDDn48e92zzMrpcQutQaB6/4x8j7RI0JaaIXAkpKwd4/xBhOG
         BgcHlbzmfNFrX80u/tQxDgCiqsO6vhnMezwhGThcS7trlNcoVVZWHNbsMeRVJf26jqCT
         Y+zNdsjOle08ahUlM1fh2F9l/Lhzx+LzZ/QlE3OST2tVfQYvhEzw1jznRTLGKjxAbgcx
         61Rg==
X-Forwarded-Encrypted: i=1; AL+hErFsJfEsFkshhdoQZ6Nvfb7xX6CLaBnHO+SBlnPNCA/X4sqYIZSYmjO6mF0t4wbfrWJVDQ3l8Jd8HHOKsVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0Q7Vm/rhhoPaIEPNMbNuOhE0AU5ofES89siJUHyQjG+rwWF9E
	tZOJzopm3TOnJnjvyd7F02FCpC9467in9P5BfvXfJaMIxoyoKGB9j3Ow9HM0QQPNrwn3KSktYn6
	hZ24RDzpXuv2w+c/AmuLDhHDahiWcXy5t+1CPGEdBiVyrrnQH5VSRZFSuKtcvcla0eXV+jJSFUL
	Y=
X-Gm-Gg: AZFdTZc04Zgp0cJy719Hwk3y+kn0r4tGcj8zv+b67dyLMbaJi6SKru7Rs+DemX8mdnj
	b8sDHZtJm598mU5lV9YSmk6XY6LLbhuYr6phJiH/lTTs0uEPHaOHpI826ANBU6Ihg+O0tvrp55R
	46fFjrEHHoMQR8JUfHT7LFSPSFxEBmqY4PzqVAHXmLRupMAruJlwj+M+4wM6KeymPE6yuKSMvvl
	iFM6JnS4xd1wdfwSwgPGyKn4u48zBhz41xjlLni5FlU/W47j1RMw74HDbhRzgHTDkZFa/4FmKyO
	ZjoMqVX6QDVMnMLp351+S5EqCZfYZfVjYK7NrEpDgthCiNu4cfJ0e5X9fEUzEEQWk5kH8dcxwfS
	/QO9H1Tcpt5DLDvpYZ/3ThUiMxcBZTOnx8bXeDE2fL9t4v/abvGBLPsRT1BWWNXBXZfrOgm0=
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr80107e0c.5.1797351162027;
        Tue, 15 Dec 2026 08:12:42 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr80041e0c.5.1797351161491;
        Tue, 15 Dec 2026 08:12:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565791edb3sm79780766b.87.2026.12.15.08.12.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:12:40 -0800 (PST)
Message-ID: <14d4e897-99ef-45fa-abce-43cfd9f18621@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:12:38 +0100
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
Subject: Re: [PATCH] remoteproc: qcom: guard against toc_size underflow in
 qcom_minidump()
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261215155959.95913-1-hujt25@mail2.sysu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215155959.95913-1-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2166fb cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XE7e8kCW_PgF7xvh2ewA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: fTrlusFBksYVJuBivleNq8K_t5do0I8u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX+E2UHdNBPGsl
 sx4vudUUT1qL1thqczQIrEK0m65iJueD200OE8/Vdq5qs9cg6UD2MHw8uG5sebWrowbEYcdsqrs
 wE2kck48cDk59qADSKxFyuIMf/MgW1DnCSFE26TpvfH03q6o8FubDzesvkFebFwINbJl1/5evTU
 EZ6Z0+UgmB29dFFGf4Pu/bm+6vJ6R6SjiC5Ekm3FutCO/jBKmkr7MQR9Ungbkut7vGR3oMByVCJ
 TzN2O31yulh5I1tuhyor+pwb6DbFS9dvzHGiw1a4gGo+X5i5vzud/d5/MofMevkQElD20q8qmmK
 j8EGuKQb1BsAXkYzNtKLLR7X1/Myk4i3YmbpbM3rlfK0kPKkdfBakhMXujkn8CMjoUUqe2B/h+f
 sjLMGu7i654yIrDkrh8ELGygTrURApakyChznuTUglQjoWOHAaZErUpqmkcBIgXGe9iaOAh2ttj
 LIBYQuD2yg851hl/hbQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX1PnjILN2mrT8
 RCIktWVSgiBXb7yb1qDTNS/JJ4f7dFjTNe3dodNS0E8pgy8b5Czt34HN/foUkWeKf/SbxEkORmR
 LvBHVvgBn2h0YuuBKixnk9z5BG1oz58=
X-Proofpoint-GUID: fTrlusFBksYVJuBivleNq8K_t5do0I8u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150064

On 12/15/26 4:59 PM, Juntao Hu wrote:
> In qcom_minidump(), toc->status is read and num_ss is computed from
> (toc_size - offsetof(struct minidump_global_toc, subsystems)) without
> verifying that toc_size is at least
> offsetof(struct minidump_global_toc, subsystems).
> 
> If the SMEM item returned by qcom_smem_get() is smaller than the TOC
> header, the unsigned size_t subtraction underflows to a huge value,
> bypassing the subsequent minidump_id >= num_ss check and causing an
> out-of-bounds read on toc->subsystems[minidump_id].
> 
> Reject SMEM items smaller than offsetof(struct minidump_global_toc,
> subsystems) before accessing toc->status or computing num_ss.
> 
> Fixes: 743cfae79d24 ("remoteproc: qcom: Fix minidump out-of-bounds access on subsystems array")
> Cc: stable@vger.kernel.org
> Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
