Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138973;
	b=vmvgQ8ParvD+dyHARqu2iAo4ALdEQG/yZJBVDkVKS1PvR4U3re4I/CFY578YHMbaFtci
	 cEOcCByGW5yNITDiGGNqSTxCTlkHslx30LFp3/lp71JhhmSZddma5VB1ySmEu3jyq2amd
	 vhhlGfdhl47BSEvqSKJP3xaPHSkevQFRg5qsgs/8Ir8dWTjtBNAEGP2uNfHRXlr7M5xgV
	 /23xHV93pmyyfO4cK3vybXGUNmpy1aGkP1jGrG6wPRhifW0dkHU42La+NAEl8bploNGRW
	 Itu+fmG0G8TaSsT537L6lZsOJHLghKxMjqQcyEKD7WHme6BZxmPE5VpVkV8MqP5gVdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138973;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=;
	b=KuLTvkD9klKeeitOrCj8WOtBMqEaYUzPbzDyR6Qnw0Ur1kje4eiB01shWHkZx9qsf8x7
	 R7nMti8eg1caZQ3oIThLEo6iw7O3/Qrbtdh7bMTT8lXT+bAb+U+FvY4JgN3ep65QTAdF9
	 NSAPGayFkbUC0g7xlnEhc/3AwtKg0JK0DbEiCGmrsl2pdT3JdaDeFcgsAO2Twu+6ZVmjS
	 aUpUrgVshRqUlrMAWe+h9osjm3ei3F72Crk3hNxOQzGUUW3xD83yOJBCmmnj9oKyYoklv
	 eoPPRzAuwiaZ9OdwTZ01tWKvlrr3/w2E9v/9l/aXm2NziAMY/xe6zKMNnchy2tnMdUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lciMmx8i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFWo2FNP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65966606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65966606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lciMmx8i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFWo2FNP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6hEp1996641
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 15:29:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=; b=lciMmx8iIe/lvSDu
	dmB1y+pelZ7FLb0epaO3ZBGsFyTeO2SghcuiqYXpZQ6D+H+YyQ/ozZX8w4y5yfaJ
	LGrr1NWPkL+3XtyIar/KpfKN4C/nEz+KDxSBVFXU1sD4H11s9NJjoOwaVabQ3vKb
	h8B+S650Elga1UrY+FvkINkRBjT4xIpnCTRJJTC+pir/VmKmVd8TcnIzbgirqDN7
	G1jwQzNMGZKZNgC+hSGWBJjmfYkTkzNdq3P8rPjE867cV+FpY07t2U5Ti8RcrI0w
	s/uKFXpomwKWvetels1uAJgtEYCYWOjssKFxCWWf5OkFP45DaxHvfNCXRUlolwbC
	dEn5MA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkyev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:29:31 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ac448cbeso104432eec.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796138971; x=1796743771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=;
        b=GFWo2FNPFb8evjJ0hZY1MzHCJPWkQq7v4cTVgQQvZk7Ud1+BODkIDGZkw7vtdl6qst
         40JqWTVS+pKOw69EulSt3/9SMjMJ0HR2tTtM9pVwnB5tdr2HEr+eAuFy7dtaNuwGiSUz
         q6LIpJK4peOVEIgePSHqdpgND4/nLKRbmeLkSBTgNp+Ex3Phf3zO/0YnLf3ts4s8kXwE
         mJ2nocusloSIDcvqf8yF2USGdYQDCz5VrtpPrljp+Jc/GUpYCbUhoxi6RaL/Ew1HgwWg
         WGK5xN4Wk1NFFctEUgFPyJHw0UsaTRuGKSBRNKv3oRNon32qhSQLK9CCrHxLBf6rkE6x
         QiIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138971; x=1796743771;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+k5IcstV32kygMq3H60loQimai1iGxbehHAisxXKKk=;
        b=uBbGI1Ts98fOZz5MxubSnMlEiO2wXT2ox//xB1gFYXNbgI+90cVyjca6cISEhfbujX
         umXaHWzcMccCLrXvk2c+imYwNx95RyVMiBNt8JU0GzUVexqcYr8PKneSd/o9+q9MfIlz
         /NfDfsBy/yE7XiZIIjdw/+qgaNzDcVi+H+8Ayw9MqpjVMXrVdduNm++uoncM7YKpndVO
         t13yFWvf85aOjbEJLIJNwkO8hUhPyD+kHH5YF7dBuJXTirnBFYn67iymlv2LvAo4y4ku
         6FZx08RCWUAfmh5xZYEvBtLSdoSWyataQCNqpfhIKXPJu+L8I9CfvvwGRx1LxEc6Cp1/
         1gsw==
X-Forwarded-Encrypted: i=1; AL+hErE1vpWbtPSNYg2hRI/ZqcfeGGFiajPTpuSKx6LZBlVJ/Gt7B36EYhjUiH+HPpzW/AsfeU4HDe/lpFTJwxw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HkKnLWseQMaatEtqdNdMw3OUN7lDBjI37jXJK7mo5d0hBxEYh
	w6DEbz1dKEyFuZ6GvMlN9TbLF7uLTFcrVpzLI4HYwiG9DwpeJcFuq5iTHlay1kbz4prQYqVNAv2
	DCgpEtQHjDygKvi6ynKl8dMwlHW+I6gUnvccwRIZCrnSmLwv25yA2xoRsBu7bKWRqN/0=
X-Gm-Gg: AZFdTZd/4dc3LQVcxT9mYIoa0K9XRvPEKjOz/l0iyHqnEGrNrFqB7gsfUO/Ie300JV2
	oXBBLIq1jorSFnB6vOzo5d09Yrp2IO4CpCduN8uBQ3/tYAGcinKjGD2j7NJj71o9M+G+YIiwbdt
	ACNKJVPcBpacPuqSB62Rh9OJBdFPhXyl14cnai+Ld7ctnxs/RSySUGchS0XV9WoJH38C8P5EjMH
	TY/ZHUfEDQ9h/c6pwFHF6qNkWQYYYHu0X+C7b1nv7V8YZ2rL8iCDFMd1AX5Vy72rf7KjFdwRm6D
	ys4MJAuvHhPU7R0pCTtsg93h2YLXaOuGrYb1o1rOPCmb9ihiCGTiO4lX9ZohjPG7afTvckIJ5G8
	tup3gihNgzS+I3vQj6FErx3erzvWVSwT/g+nmzUrXQ3eD1cQww3rl+oj5EqmnBwcpqXqnjHGXyA
	ZbBzKJCN8byTSHZS4r02KWamFf7aeF6tTQDBE=
X-Received: by 2002:a05:7022:7f12:b0:1b4:fc41:3b2f with SMTP id a92af1059eb24-1b5568a1b89mr51902886c88.2.1796138970457;
        Tue, 01 Dec 2026 07:29:30 -0800 (PST)
X-Received: by 2002:a05:7022:7f12:b0:1b4:fc41:3b2f with SMTP id a92af1059eb24-1b5568a1b89mr51902795c88.2.1796138969551;
        Tue, 01 Dec 2026 07:29:29 -0800 (PST)
Received: from [10.110.62.177] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm86463837c88.8.2026.12.01.07.29.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:29:29 -0800 (PST)
Message-ID: <32426ce2-baf0-4b3e-be11-ca7fa382123c@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 07:29:26 -0800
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
Subject: Re: [PATCH v3 3/3] media: iris: Use firmware reported count for
 output buffers
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
 <20261125-fix_dec_seek-v3-3-66c9889def2a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261125-fix_dec_seek-v3-3-66c9889def2a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ee7db cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9EQrpMpjZpN_LU763MwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXx/TLDV0eiF8n
 wS9/PwUJvf0CmyvJNEqMZUVJU6EwmbI73CW2LAa2IAZF4xvAxtBJP5H1kF3wmc5WXMBi7SlCHiR
 GvgCvJAHGooMtAy0PjVV2LVciiM3QEA=
X-Proofpoint-GUID: IXoZNABBTivvZiEnpndT91iqHb4W6dp7
X-Proofpoint-ORIG-GUID: IXoZNABBTivvZiEnpndT91iqHb4W6dp7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX8I4NVACghEt/
 hHqkLKYhYQeKExelJmeLccSnE9AGbwOmLZlnuMUNumJS4v8khTTiHOZZDYHSWHXKquwqjT8M7tI
 Lnj/BuyDoYIPgzuIkqXW8SEsXCTkHwy/EEaOtNc7+sw0OjWiVlzwbHaeCTW0aS6rGZPM0LyGb32
 9OEWyFG9bw2W9FEFTtFC0yGh0wnNu4+G7XFEIe2MstIVAh98TsAaYgcO3fwXUlXKKJMID4fymOw
 vCN/gQ0bWp4YA+K538NbxCgrFa1UhHokuAns2OxnxzEyTklDa/cyHBApbP+pvKZrB9SYbBYf/vM
 tej9iSuZy/UQ5KRdf+XFnw9MuCcGbIccyL9+Cc8jsEzkaSy9egzlUbFyqVrUiIALysb6eoDXhLy
 6mBgbdWTLB7hcKMVjRYqrqKIUkbNTlj/zMwAvw5cSPLMArGHNkDU/TET60KxR+0xWp6MECWBDK3
 /aU8YgFi6qI5zkCej3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061


On 11/24/2026 9:40 PM, Vishnu Reddy wrote:
> Once the firmware reports its minimum output buffer count, the driver
> still caps it to 4 for VP9 and AV1. After a seek, the output buffer
> count can be lower than the minimum required by the firmware for VP9
> streams. This causes the firmware to report insufficient output buffers
> and the seek operation can fail. Use the firmware reported minimum count
> without capping it.

The commit message needs rewording: ".. the driver caps it at 4 for VP9 and AV1."
"The output buffer count can be greater than".
Current logic chooses min in case of split mode.

> Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 10 ++--------
>   1 file changed, 2 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index a8170e5fa9e6..57467c952f42 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -2375,14 +2375,8 @@ static int output_min_count(struct iris_inst *inst)
>   	int output_min_count = 4;
>   
>   	/* fw_min_count > 0 indicates reconfig event has already arrived */
> -	if (inst->fw_min_count) {
> -		if (iris_split_mode_enabled(inst) &&
> -		    (inst->codec == V4L2_PIX_FMT_VP9 ||
> -		     inst->codec == V4L2_PIX_FMT_AV1))
> -			return min_t(u32, 4, inst->fw_min_count);
> -		else
> -			return inst->fw_min_count;
> -	}
> +	if (inst->fw_min_count)
> +		return inst->fw_min_count;
>   
>   	if (inst->codec == V4L2_PIX_FMT_VP9)
>   		output_min_count = 9;
>
